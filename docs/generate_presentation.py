#!/usr/bin/env python3
"""Génère le PDF de présentation utilisateur de l'application Coupe du Monde 2026."""

from reportlab.lib.pagesizes import A4
from reportlab.lib.units import mm
from reportlab.lib import colors
from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
from reportlab.lib.enums import TA_CENTER, TA_LEFT
from reportlab.platypus import (
    BaseDocTemplate, PageTemplate, Frame, Paragraph, Spacer, Table, TableStyle,
    NextPageTemplate, PageBreak, ListFlowable, ListItem, Image, KeepTogether
)
from PIL import Image as PILImage

OUT = "Presentation-Utilisateur.pdf"

# Palette de marque
MAGENTA = colors.HexColor("#e6007e")
VIOLET = colors.HexColor("#6e2bd9")
BLEU = colors.HexColor("#0098db")
DARK = colors.HexColor("#14162b")
MUTED = colors.HexColor("#6b7185")
SURFACE = colors.HexColor("#f3f4fb")
OK = colors.HexColor("#00a35a")
GOLD = colors.HexColor("#f5b301")

PAGE_W, PAGE_H = A4


def lerp(c1, c2, t):
    return colors.Color(
        c1.red + (c2.red - c1.red) * t,
        c1.green + (c2.green - c1.green) * t,
        c1.blue + (c2.blue - c1.blue) * t,
    )


def gradient_band(canvas, x, y, w, h, steps=120):
    """Bande dégradée magenta -> violet -> bleu (horizontale)."""
    sw = w / steps
    for i in range(steps):
        t = i / (steps - 1)
        c = lerp(MAGENTA, VIOLET, t * 2) if t < 0.5 else lerp(VIOLET, BLEU, (t - 0.5) * 2)
        canvas.setFillColor(c)
        canvas.rect(x + i * sw, y, sw + 0.5, h, stroke=0, fill=1)


# ---------------------------------------------------------------- page painters

def draw_trophy(canvas, cx, top):
    """Trophée vectoriel blanc (les emojis ne sont pas rendus par Helvetica)."""
    canvas.saveState()
    canvas.setFillColor(colors.white)
    canvas.setStrokeColor(colors.white)
    canvas.setLineWidth(4)
    # coupe (bol qui s'évase)
    p = canvas.beginPath()
    p.moveTo(cx - 34, top)
    p.lineTo(cx + 34, top)
    p.lineTo(cx + 20, top - 40)
    p.lineTo(cx - 20, top - 40)
    p.close()
    canvas.drawPath(p, fill=1, stroke=0)
    # rebord
    canvas.ellipse(cx - 36, top - 6, cx + 36, top + 6, fill=1, stroke=0)
    # anses
    canvas.setLineWidth(4)
    canvas.arc(cx - 52, top - 30, cx - 24, top + 2, startAng=90, extent=180)
    canvas.arc(cx + 24, top - 30, cx + 52, top + 2, startAng=-90, extent=180)
    # pied
    canvas.rect(cx - 4, top - 60, 8, 22, fill=1, stroke=0)
    # socle
    p2 = canvas.beginPath()
    p2.moveTo(cx - 24, top - 60)
    p2.lineTo(cx + 24, top - 60)
    p2.lineTo(cx + 16, top - 72)
    p2.lineTo(cx - 16, top - 72)
    p2.close()
    canvas.drawPath(p2, fill=1, stroke=0)
    canvas.rect(cx - 26, top - 80, 52, 8, fill=1, stroke=0)
    canvas.restoreState()


def cover_page(canvas, doc):
    canvas.saveState()
    # fond
    canvas.setFillColor(DARK)
    canvas.rect(0, 0, PAGE_W, PAGE_H, fill=1, stroke=0)
    # grande bande dégradée
    gradient_band(canvas, 0, PAGE_H - 230, PAGE_W, 230)
    # trophée
    draw_trophy(canvas, PAGE_W / 2, PAGE_H - 120)
    # titre
    canvas.setFont("Helvetica-Bold", 40)
    canvas.setFillColor(colors.white)
    canvas.drawCentredString(PAGE_W / 2, PAGE_H / 2 + 30, "COUPE DU MONDE 2026")
    canvas.setFont("Helvetica-Bold", 20)
    canvas.setFillColor(colors.HexColor("#e9d5ff"))
    canvas.drawCentredString(PAGE_W / 2, PAGE_H / 2 - 5, "Simulateur de groupes & tableau final")
    # sous-titre
    canvas.setFont("Helvetica", 13)
    canvas.setFillColor(colors.HexColor("#b8bdd6"))
    canvas.drawCentredString(PAGE_W / 2, PAGE_H / 2 - 45, "Guide de l'utilisateur")
    # pied
    gradient_band(canvas, 0, 0, PAGE_W, 12)
    canvas.setFont("Helvetica", 9)
    canvas.setFillColor(colors.HexColor("#8a90ad"))
    canvas.drawCentredString(PAGE_W / 2, 30, "48 équipes  ·  12 groupes  ·  Canada · Mexique · États-Unis")
    canvas.restoreState()


def content_page(canvas, doc):
    canvas.saveState()
    # bandeau haut
    gradient_band(canvas, 0, PAGE_H - 8, PAGE_W, 8)
    canvas.setFont("Helvetica-Bold", 9)
    canvas.setFillColor(MUTED)
    canvas.drawString(20 * mm, PAGE_H - 16 * mm, "COUPE DU MONDE 2026 — Guide de l'utilisateur")
    # pied
    canvas.setFillColor(MUTED)
    canvas.setFont("Helvetica", 8)
    canvas.drawRightString(PAGE_W - 20 * mm, 12 * mm, f"Page {doc.page - 1}")
    canvas.setStrokeColor(colors.HexColor("#e7e8f2"))
    canvas.line(20 * mm, 16 * mm, PAGE_W - 20 * mm, 16 * mm)
    canvas.restoreState()


# ---------------------------------------------------------------- styles

styles = getSampleStyleSheet()
H1 = ParagraphStyle("H1", parent=styles["Heading1"], fontName="Helvetica-Bold",
                    fontSize=20, textColor=VIOLET, spaceAfter=4, spaceBefore=8)
H2 = ParagraphStyle("H2", parent=styles["Heading2"], fontName="Helvetica-Bold",
                    fontSize=13.5, textColor=DARK, spaceAfter=3, spaceBefore=10)
BODY = ParagraphStyle("Body", parent=styles["Normal"], fontName="Helvetica",
                      fontSize=10.5, textColor=DARK, leading=15, spaceAfter=6)
MUTED_P = ParagraphStyle("Muted", parent=BODY, textColor=MUTED, fontSize=9.5)
BULLET = ParagraphStyle("Bullet", parent=BODY, leftIndent=4, spaceAfter=3)
LEAD = ParagraphStyle("Lead", parent=BODY, fontSize=12, textColor=MUTED, leading=17, spaceAfter=10)


def chip(text, bg):
    return Paragraph(
        f'<font color="white"><b>{text}</b></font>',
        ParagraphStyle("chip", fontName="Helvetica-Bold", fontSize=9,
                       backColor=bg, borderPadding=(3, 6, 3, 6), textColor=colors.white))


def bullets(items):
    return ListFlowable(
        [ListItem(Paragraph(t, BULLET), leftIndent=12, value="•") for t in items],
        bulletType="bullet", start="•", bulletColor=MAGENTA, bulletFontSize=9,
    )


CAP = ParagraphStyle("Cap", fontName="Helvetica-Oblique", fontSize=8.5,
                     textColor=MUTED, alignment=TA_CENTER, spaceBefore=4)


def screenshot(path, caption, width_mm=170):
    """Capture d'écran encadrée + légende, mise à l'échelle sur la largeur."""
    pw, ph = PILImage.open(path).size
    w = width_mm * mm
    img = Image(path, width=w, height=w * ph / pw)
    framed = Table([[img]], colWidths=[w])
    framed.setStyle(TableStyle([
        ("BOX", (0, 0), (-1, -1), 0.75, colors.HexColor("#d7d9ea")),
        ("LEFTPADDING", (0, 0), (-1, -1), 0), ("RIGHTPADDING", (0, 0), (-1, -1), 0),
        ("TOPPADDING", (0, 0), (-1, -1), 0), ("BOTTOMPADDING", (0, 0), (-1, -1), 0),
    ]))
    return [framed, Paragraph(caption, CAP)]


def feature(title, lines):
    """Carte de fonctionnalité : titre + puces, encadrée, barre d'accent à gauche."""
    inner = [Paragraph(f'<font size="13" color="#6e2bd9"><b>{title}</b></font>', H2)]
    inner.append(bullets(lines))
    t = Table([[inner]], colWidths=[170 * mm])
    t.setStyle(TableStyle([
        ("BACKGROUND", (0, 0), (-1, -1), colors.white),
        ("BOX", (0, 0), (-1, -1), 0.75, colors.HexColor("#e7e8f2")),
        ("LINEBEFORE", (0, 0), (0, -1), 4, MAGENTA),
        ("LEFTPADDING", (0, 0), (-1, -1), 14),
        ("RIGHTPADDING", (0, 0), (-1, -1), 12),
        ("TOPPADDING", (0, 0), (-1, -1), 10),
        ("BOTTOMPADDING", (0, 0), (-1, -1), 10),
    ]))
    return t


# ---------------------------------------------------------------- document

def build():
    doc = BaseDocTemplate(OUT, pagesize=A4,
                          leftMargin=20 * mm, rightMargin=20 * mm,
                          topMargin=22 * mm, bottomMargin=20 * mm,
                          title="Coupe du Monde 2026 — Guide de l'utilisateur",
                          author="Application World Cup 2026")
    frame = Frame(doc.leftMargin, doc.bottomMargin,
                  doc.width, doc.height, id="main")
    doc.addPageTemplates([
        PageTemplate(id="Cover", frames=[frame], onPage=cover_page),
        PageTemplate(id="Content", frames=[frame], onPage=content_page),
    ])

    s = []
    # --- page de garde ---
    s.append(NextPageTemplate("Content"))
    s.append(PageBreak())

    # --- Bienvenue ---
    s.append(Paragraph("Bienvenue", H1))
    s.append(Paragraph(
        "Cette application vous permet de suivre la Coupe du Monde de la FIFA 2026, "
        "de consulter les classements et les matches, et surtout de <b>créer vos propres "
        "simulations</b> : qui finira premier de son groupe ? qui soulèvera le trophée ?",
        LEAD))
    s.append(Paragraph(
        "Le tournoi réunit <b>48 équipes</b> réparties en <b>12 groupes</b> (A à L). "
        "Les deux premiers de chaque groupe, ainsi que les huit meilleurs troisièmes, "
        "se qualifient pour la phase à élimination directe (Round of 32), jusqu'à la finale.",
        BODY))
    s.append(Spacer(1, 8))

    # --- Les pages de l'application ---
    s.append(Paragraph("Les fonctionnalités", H1))
    s.append(Spacer(1, 4))

    s.append(KeepTogether([
        feature("Groupes & classements", [
            "Visualisez les 12 groupes avec leurs 4 équipes et le classement en temps réel.",
            "<b>Glissez-déposez</b> les équipes dans un groupe pour simuler son classement final.",
            "Les 2 premiers (en vert) sont qualifiés ; le 3e (en or) peut l'être comme meilleur troisième.",
            "Dépliez « Voir les matches » pour consulter les rencontres du groupe.",
        ]),
        Spacer(1, 8),
        *screenshot("mockups/groupes.png",
                    "Page « Groupes » — classements, glisser-déposer, et groupe en simulation (cadre magenta)."),
    ]))
    s.append(PageBreak())

    s.append(KeepTogether([
        feature("Matchs du jour", [
            "Sélectionnez une date avec les flèches « ‹ › » (jour précédent / suivant).",
            "Utilisez « « » » pour sauter directement au tour précédent ou suivant.",
            "Les matches sont regroupés par groupe ; la page s'ouvre sur la date du jour.",
            "Les administrateurs peuvent saisir tous les scores puis « Enregistrer les résultats du jour ».",
        ]),
        Spacer(1, 8),
        *screenshot("mockups/jour.png",
                    "Page « Matchs du jour » — navigation par date/tour et saisie des scores (vue administrateur)."),
    ]))
    s.append(PageBreak())

    s.append(KeepTogether([
        feature("Tableau final", [
            "Suivez le tableau du Round of 32 jusqu'à la finale.",
            "Tant qu'un match n'est pas joué, son vainqueur s'affiche en « 1er Groupe A », « Vainqueur match 74 »…",
            "<b>Cliquez sur une équipe</b> pour la désigner gagnante : le tableau se complète automatiquement.",
            "Chaque tour dépend des classements de groupe et des résultats précédents.",
        ]),
        Spacer(1, 8),
        *screenshot("mockups/bracket.png",
                    "Page « Tableau final » — vainqueurs surlignés en vert, créneaux à venir en italique."),
    ]))
    s.append(PageBreak())

    s.append(feature("Simulations", [
        "Toute modification (classement de groupe, choix d'un vainqueur) lance une simulation.",
        "Un bandeau « Simulation en cours » apparaît ; <b>rien n'est enregistré</b>.",
        "Cliquez sur « Réinitialiser » pour revenir à l'état réel à tout moment.",
    ]))
    s.append(Spacer(1, 10))

    # --- Rôles / accès ---
    s.append(Paragraph("Qui peut faire quoi ?", H1))
    s.append(Spacer(1, 2))
    data = [
        ["Action", "Visiteur", "Administrateur"],
        ["Consulter groupes, classements, matches", "Oui", "Oui"],
        ["Naviguer dans le tableau final", "Oui", "Oui"],
        ["Effectuer des simulations", "Oui", "Oui"],
        ["Encoder / corriger les résultats", "—", "Oui"],
    ]
    tbl = Table(data, colWidths=[95 * mm, 35 * mm, 40 * mm])
    tbl.setStyle(TableStyle([
        ("BACKGROUND", (0, 0), (-1, 0), VIOLET),
        ("TEXTCOLOR", (0, 0), (-1, 0), colors.white),
        ("FONTNAME", (0, 0), (-1, 0), "Helvetica-Bold"),
        ("FONTSIZE", (0, 0), (-1, -1), 10),
        ("ALIGN", (1, 0), (-1, -1), "CENTER"),
        ("VALIGN", (0, 0), (-1, -1), "MIDDLE"),
        ("ROWBACKGROUNDS", (0, 1), (-1, -1), [colors.white, SURFACE]),
        ("GRID", (0, 0), (-1, -1), 0.5, colors.HexColor("#e7e8f2")),
        ("TEXTCOLOR", (2, 1), (2, -1), OK),
        ("FONTNAME", (2, 1), (2, -1), "Helvetica-Bold"),
        ("TOPPADDING", (0, 0), (-1, -1), 7),
        ("BOTTOMPADDING", (0, 0), (-1, -1), 7),
    ]))
    s.append(tbl)
    s.append(Spacer(1, 8))
    s.append(Paragraph(
        "Pour encoder des résultats, connectez-vous via le bouton <b>Connexion</b> "
        "(en haut à droite) avec un compte administrateur.", MUTED_P))
    s.append(Spacer(1, 12))

    # --- Astuces ---
    s.append(Paragraph("Astuces", H1))
    s.append(bullets([
        "Activez le <b>mode sombre</b> avec l'icône lune / soleil en haut à droite.",
        "Une simulation est <b>locale</b> : vous pouvez tester librement sans rien casser.",
        "Réordonnez un groupe puis ouvrez le <b>Tableau final</b> pour voir l'impact sur les confrontations.",
        "Sur la page <b>Matchs du jour</b>, les jours sans match sont automatiquement ignorés.",
    ]))
    s.append(Spacer(1, 16))

    # encart final
    note = Table([[Paragraph(
        '<b>Bon à savoir</b> — Les compositions des 12 groupes proviennent du tirage final '
        'officiel de la FIFA (5 décembre 2025). Le calendrier des dates est indicatif.',
        ParagraphStyle("note", parent=BODY, textColor=DARK))]], colWidths=[170 * mm])
    note.setStyle(TableStyle([
        ("BACKGROUND", (0, 0), (-1, -1), colors.HexColor("#f0e9ff")),
        ("BOX", (0, 0), (-1, -1), 0, colors.white),
        ("LINEBEFORE", (0, 0), (0, -1), 4, VIOLET),
        ("LEFTPADDING", (0, 0), (-1, -1), 12),
        ("RIGHTPADDING", (0, 0), (-1, -1), 12),
        ("TOPPADDING", (0, 0), (-1, -1), 10),
        ("BOTTOMPADDING", (0, 0), (-1, -1), 10),
    ]))
    s.append(note)

    doc.build(s)
    print(f"PDF généré : {OUT}")


if __name__ == "__main__":
    build()
