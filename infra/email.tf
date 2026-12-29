# Le domaine n'envoie aucun e-mail : ces enregistrements demandent aux serveurs
# destinataires de rejeter tout message qui prétend venir de rcloudh.com.
# À adapter AVANT d'ajouter une messagerie sur le domaine.

resource "cloudflare_dns_record" "spf" {
  zone_id = var.zone_id
  name    = var.domain
  type    = "TXT"
  content = "\"v=spf1 -all\""
  ttl     = 1
}

resource "cloudflare_dns_record" "dmarc" {
  zone_id = var.zone_id
  name    = "_dmarc.${var.domain}"
  type    = "TXT"
  content = "\"v=DMARC1; p=reject; sp=reject\""
  ttl     = 1
}

resource "cloudflare_dns_record" "dkim_vide" {
  zone_id = var.zone_id
  name    = "*._domainkey.${var.domain}"
  type    = "TXT"
  content = "\"v=DKIM1; p=\""
  ttl     = 1
}
