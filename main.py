#!/usr/bin/env python3

import json
import os
import sys
import subprocess
from pathlib import Path

class CISControl:
    """
    Représente un contrôle CIS chargé depuis le fichier controls.json.

    Contient les informations nécessaires à l'exécution :
    - Identifiant du contrôle
    - Niveau de sécurité
    - Description
    - Script associé
    - Résultat attendu
    """

    def __init__(self, id, level, name, command, expected):
        self.id = id
        self.level = level
        self.name = name
        self.command = command
        self.expected = expected

class ControlResult:
    """
    Représente le résultat d'un contrôle CIS.

    Contient l'identifiant du contrôle ainsi que son statu final (PASS ou FAIL).
    """

    def __init__(self, id, status):
        self.id = id
        self.status = status

class AuditEngine:
    """
    Représente le moteur principal de l'audit.

    Gère le chargement des contrôles, leur exécution, l'analyse des résultat, le calcul de conformité,
    la génération du rapport d'audit et son affichage.
    """

    def __init__(self, security_level):
        self.security_level = security_level
        self.controls = []
        self.controls_by_id = {}
        self.raw_results = []
        self.results = []
        self.score = 0
        self.total_controls = 0
        self.percentage = 0.0
        self.base_dir = Path(__file__).resolve().parent
        self.controls_file = self.base_dir / "controls.json"
        self.report_file = self.base_dir / "audit_report.html"

    def loadControl(self):
        """
        Charge les contrôles CIS depuis le fichier JSON correspondant et crée les objets CISControl correspondants.
        """

        try:
            with open(self.controls_file, "r", encoding="utf-8") as f:
                controls_data = json.load(f)
        except FileNotFoundError:
            print(f"ERREUR fichier introuvable : {self.controls_file}")
            sys.exit(1)
        except UnicodeDecodeError as e:
            print(f"ERREUR encodage JSON : {e}")
            sys.exit(1)
        except json.JSONDecodeError as e:
            print(f"ERREUR JSON : {e}")
            sys.exit(1)
        for item in controls_data:
            level = int(item["level"])
            if self.security_level == 1:
                keep = (level == 1)
            else:
                keep = (level in [1, 2])
            if not keep:
                continue
            control = CISControl(id=item["id"], level=level, name=item["name"], command=item["command"], expected=item["expected"].strip())
            self.controls.append(control)
            self.controls_by_id[control.id] = control

    def executeControl(self):
        """
        Exécute le script associé à chaque contrôle CIS.
        """

        for control in self.controls:
            script_path = self.base_dir / "scripts" / control.command
            if not script_path.exists():
                self.raw_results.append({"id": control.id, "output": "ERREUR script introuvable"})
                continue
            try:
                completed = subprocess.run([str(script_path)], capture_output=True, text=True, timeout=300)
                output = completed.stdout.strip()
                if not output:
                    output = completed.stderr.strip()
                self.raw_results.append({"id": control.id, "output": output})
            except subprocess.TimeoutExpired:
                self.raw_results.append({"id": control.id, "output": "Délais expiré"})
            except Exception as e:
                self.raw_results.append({ "id": control.id, "output": f"ERREUR {str(e)}"})

    def analyzeResult(self):
        """
        Compare le résultat obtenu de chaque script avec celui attendu et détermine le résultat de l'analyse.
        """

        for item in self.raw_results:
            output = item["output"].strip()
            if output == "PASS":
                result = "PASS"
            elif output == "FAIL":
                result = "FAIL"
            else:
                result = output
            self.results.append(ControlResult(item["id"], result))

    def calculateScore(self):
        """
        Calcul le score de conformité en fonction des résultats de l'analyse de chaque contrôle CIS.
        """

        passed = 0
        total = len(self.results)
        for result in self.results:
            control = self.controls_by_id[result.id]
            if result.status == control.expected:
                passed += 1
        self.score = passed
        self.total_controls = total

        # On s'assure de ne pas diviser par zéro.
        if total > 0:
            self.percentage = round((passed / total) * 100, 2)
        else:
            self.percentage = 0.0

    def generateReport(self):
        """
        Génère le rapport au format HTML et l'enregistre sur le disque.
        """

        html = []
        html.append("""
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">

<title>Rapport d'audit CIS</title>

<style>
body {font-family: Arial, sans-serif; margin: 40px;}
table {border-collapse: collapse; width: 100%; margin-bottom: 30px;}
th, td {border: 1px solid black; padding: 8px; text-align: left;}
th {background-color: #dddddd;}
.pass {background-color: #c8f7c5;}
.fail {background-color: #f7c5c5;}
</style>
</head>
<body>

<h1>Rapport d'audit CIS pour Ubuntu 24.04</h1>
""")
        html.append(f"<h2>Niveau de sécurité {self.security_level}</h2>")
        html.append("<h2>Sommaire de conformité</h2>")
        html.append(f"""
<table>
<tr>
<th>Critère</th>
<th>Valeur</th>
</tr>

<tr>
<td>Niveau de sécurité</td>
<td>{self.security_level}</td>
</tr>

<tr>
<td>Contrôles réussis</td>
<td>{self.score}/{self.total_controls}</td>
</tr>

<tr>
<td>Pourcentage de conformité</td>
<td>{self.percentage}%</td>
</tr>

</table>
""")
        html.append("<h2>Résultats détaillés</h2>")
        html.append("""
<table>
<tr>
<th>ID</th>
<th>Nom</th>
<th>Niveau</th>
<th>Attendu</th>
<th>Résultat</th>
</tr>
""")

        result_lookup = {r.id: r for r in self.results}
        for control in self.controls:
            result = result_lookup.get(control.id)
            if result is None:
                result_value = "Inconnu"
            else:
                result_value = result.status
            row_class = ""
            if result_value in ["PASS", "FAIL"]:
                if result_value == control.expected:
                    row_class = "pass"
                else:
                    row_class = "fail"
            html.append(f"""
<tr class="{row_class}">
<td>{control.id}</td>
<td>{control.name}</td>
<td>{control.level}</td>
<td>{control.expected}</td>
<td>{result_value}</td>
</tr>
""")
        html.append("</table>")
        html.append("""
</body>
</html>
""")
        # Enregistrement du rapport HTML sur le disque.
        try:
            with open(self.report_file, "w", encoding="utf-8") as f:
                f.write("".join(html))
        except OSError as e:
            print(f"ERREUR impossible d'écrire le rapport : {e}")

    def displayReport(self):
        """
        Affiche le rapport dans le navigateur Chromium.

        Pour que l'ouverture automatique fonctionne correctement, il a fallu installer Chromium en dehors de Snap et lancer l'ouverture du fichier en tant qu'utilisateur (et non root).
        """

        report_path = self.report_file.resolve()
        user = subprocess.check_output(["loginctl", "list-users", "--no-legend"], text=True).split()[1]
        username = subprocess.check_output(["id", "-un", user], text=True).strip()
        subprocess.Popen(["sudo", "-u", username, "env", "XDG_RUNTIME_DIR=/run/user/" + user, f"WAYLAND_DISPLAY={os.environ.get('WAYLAND_DISPLAY', 'wayland-0')}", f"DISPLAY={os.environ.get('DISPLAY', ':0')}", "chromium-browser", "--password-store=basic", str(report_path)], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)

def get_security_level():
    """
    Permet la sélection du niveau de sécurité de l'audit.
    """

    while True:
        print()
        print("Sélectionner le niveau de sécurité CIS désiré :")
        print("1 - Level 1")
        print("2 - Level 2")
        print()
        choice = input("Choix (1 ou 2) : ").strip()
        if choice in ["1", "2"]:
            return int(choice)
        print("Choix invalide.")

def main():
    """
    Fonction principale du logiciel.
    """

    # Vérification que le lancement est fait en tant qu'administrateur (root).
    if os.geteuid() != 0:
        print()
        print("ERREUR ce logiciel doit être exécuté en tant qu'administrateur (root).")
        print()
        print("Exemple:")
        print("sudo python3 main.py")
        sys.exit(1)

    # Demande du niveau de sécurité de l'audit.
    security_level = get_security_level()

    # Envoi du niveau de sécurité saisi à l'instance de la classe AuditEngine.
    engine = AuditEngine(security_level)

    #Exécution séquentielle du logiciel pour effectuer l'audit et messages à l'utilisateur.
    print("\nChargement des contrôles...")
    engine.loadControl()
    print(f"{len(engine.controls)} contrôles chargés.")

    print("\nExécution des contrôles...")
    engine.executeControl()

    print("Analyse des résultats...")
    engine.analyzeResult()

    print("Calcul du score...")
    engine.calculateScore()

    print("Generation du rapport...")
    engine.generateReport()

    print(f"Conformité: " f"{engine.score}/{engine.total_controls} " f"({engine.percentage}%)")

    print("\nOuverture du rapport...")
    engine.displayReport()

if __name__ == "__main__":
    main()