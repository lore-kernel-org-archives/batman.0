Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E504A606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 19:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=IZN8AaWE
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 583828439B
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 20:35:29 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795894529;
 b=FjWWQuazIzLiJ7+RgA13C+GZy306/L/46MAFC+iZF4wRqNEOZ6+0HPX7SAjQzmSQYJS7P
 hGJ4Pz0d6Z8wHBGn9qSwnO+id100RNJlpqJ2mzjuB50qYIbax4L1aTIORbYasNpIoBA1ReH
 ClsbKZJDUvK+g0nl6kdjBcBmSZ2Nud4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795894529; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=wrQ4IuAaM8PQIOULi3DXd0CIpSS5I7gZI/buWyd679Y=;
 b=NrQtVTQ5cqVw1kCq7NUNP/qiiss/ZMprY1ejJD08PMThs/aOVmT4Lfll/iDuERRfMTWgz
 +ISKVbhNR7g4g1PBWULf2PMg5TxsRuOmTc87zKQGZAvvO5rYZEioYquPkDD+qFB9GnWpYgt
 Wgo4lhJLVDh9JSWNSwOWtsoLEyU1qAA=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id CC7E480C85
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 20:35:10 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795894520;
	b=RX9IFTKGwQyoGBXOdGaR8gZ0BSlm+EvATDiHR/OwD+UQc70AP3Va5gaT3rv+PNPgp8z7Ky
	QnjradfV6ecBvMvfeQgrPDwwMyTBin0uLMm5WAWq6oRwhSYnH7GkPKE9RiJ+nVgoi6TGou
	er1SX33u0rj5+qp5gcFwYO6clRDFc+k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795894520;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=wrQ4IuAaM8PQIOULi3DXd0CIpSS5I7gZI/buWyd679Y=;
	b=V7AijfFVX+QFtG7S9J4P7Gbk5NoxVyseweVrstlxxIFckeXaB736iuoamV1/bV1S+h8G2g
	UChMcKQSZFgWzgjkLbhlRI4dhHgzGwB4Mc/ze87RHsj8A6GFlNMuAv9jK/TGSvQCuA6Fl8
	WROWYdAWCglMjRN8atDvG4dQlWh9cBI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=IZN8AaWE;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 630A02027F;
	Sat, 28 Nov 2026 19:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795894509;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wrQ4IuAaM8PQIOULi3DXd0CIpSS5I7gZI/buWyd679Y=;
	b=IZN8AaWEcuEtKEgyHSy3697rfl3Srxfs+aFtZJ0wGhhAT/DJLt/20c3CQ6JO1fAiYLtrvv
	DOQlhv0fYHSjEyrFap8qo+Z9HfDTaat4Wvek6t2AfWl+TJq1bYszbqjeHoGNHEMIrDPCFA
	NAa2fkF4yHtpKqitxkTy+UaiqrVDWNs=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 20:35:06 +0100
Subject: [PATCH batadv] batman-adv: bla: purge backbone gws when primary
 interface changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261128-bla-primary-if-change-purge-v1-1-abcfa1a6cd19@narfation.org>
X-B4-Tracking: v=1; b=H4sIAOksC2sC/y2M3QrCMAxGX2Xk2sBSmTpfRbxI20wjOku6DWXs3
 Vd/bj44H4czQxZTyXCsZjCZNOuzL0CbCsKV+4ugxsLgarcjcgf0d8Zk+mB7o3b4l9JoZZuW45b
 2LdXBQykkk05f3/oJPA8cJzj//jz6m4Thk4ZlWQEsFb3RhwAAAA==
X-Change-ID: 20261128-bla-primary-if-change-purge-59ad317910cb
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4175; i=sven@narfation.org;
 h=from:subject:message-id; bh=9nBVCIhzORG7IE59gmCLg2Dl4A5VZ67nJIuVlEteoSA=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNncOq+PqBfEZByo+u69KeKNk8KNK9tvv+HavYxLv3E2v
 3l90q4/HaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJTPvCyPBZbo76+0rlSczd
 1avP+9sXxOXuP9jypeu0Hh/j7k6RvnSG/ymPNHa/UrbrFZx7SeSodW+Gbw3X+Tt2PV3hh2PPey/
 PZAEA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: TROZUHTHRS5JWG3ODK2VCZXQSFXF2BPD
X-Message-ID-Hash: TROZUHTHRS5JWG3ODK2VCZXQSFXF2BPD
X-MailFrom: sven@narfation.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-b.a.t.m.a.n.lists.open-mesh.org-0;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-1;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-2;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-3; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/TROZUHTHRS5JWG3ODK2VCZXQSFXF2BPD/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The backbone gateways are hashed by their originator address and VLAN. When
another hard interface becomes the primary interface,
batadv_bla_update_orig_address() writes the new address into the own
backbone gateways. But they stay in the hash bucket of the old address:

 batadv_primary_if_select()
 \-batadv_primary_if_update_addr()
   \-batadv_bla_update_orig_address()
     Overwrites backbone_gw->key.orig.
     Entry is still in the bucket of the old address.

 batadv_bla_get_backbone_gw()
 |-batadv_backbone_hash_find()
 | Searches the bucket of the new address.
 | Own backbone gateway is not found.
 \-creates a second own backbone gateway for the VLAN

The claims stay attached to the old entry. batadv_bla_periodic_work() only
compares the address. It refreshes both entries and announces both with
different CRCs. None of them times out.

Purge all claims and backbone gateways when the primary interface is
replaced by another one. This is already done when the MAC address of the
primary interface changes. The state is learned again afterwards.

Fixes: a9ce0dc43e2c ("batman-adv: add basic bridge loop avoidance code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-53a0ac79-041c-4a05-b32d-74588d8a2260
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bridge_loop_avoidance.c | 47 ++++++++++------------------------
 1 file changed, 13 insertions(+), 34 deletions(-)

diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 3da070a0..3c6b223c 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -1378,59 +1378,38 @@ static void batadv_bla_purge_claims(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_bla_update_orig_address() - Update the backbone gateways when the own
+ * batadv_bla_update_orig_address() - Purge the bla state when the own
  *  originator address changes
  * @bat_priv: the bat priv with all the mesh interface information
  * @primary_if: the new selected primary_if
  * @oldif: the old primary interface, may be NULL
+ *
+ * The own backbone gateways are hashed by the originator address. They can't
+ * be kept when another interface becomes the primary interface. All claims and
+ * backbone gateways are dropped and have to be learned again.
  */
 void batadv_bla_update_orig_address(struct batadv_priv *bat_priv,
 				    struct batadv_hard_iface *primary_if,
 				    struct batadv_hard_iface *oldif)
 {
-	struct batadv_bla_backbone_gw *backbone_gw;
-	struct batadv_hashtable *hash;
-	struct hlist_head *head;
+	bool purge = false;
 	__be16 group;
-	int i;
 
 	/* reset bridge loop avoidance group id */
 	group = htons(crc16(0, primary_if->net_dev->dev_addr, ETH_ALEN));
 	bat_priv->bla.claim_dest.group = group;
 
-	/* purge everything when bridge loop avoidance is turned off */
+	if (oldif != primary_if)
+		purge = true;
+
 	if (!READ_ONCE(bat_priv->bridge_loop_avoidance))
-		oldif = NULL;
+		purge = true;
 
-	if (!oldif) {
-		batadv_bla_purge_claims(bat_priv, NULL, 1);
-		batadv_bla_purge_backbone_gw(bat_priv, 1);
-		return;
-	}
-
-	hash = bat_priv->bla.backbone_hash;
-	if (!hash)
+	if (!purge)
 		return;
 
-	for (i = 0; i < hash->size; i++) {
-		head = &hash->table[i];
-
-		rcu_read_lock();
-		hlist_for_each_entry_rcu(backbone_gw, head, hash_entry) {
-			/* own orig still holds the old value. */
-			if (!batadv_compare_eth(backbone_gw->key.orig,
-						oldif->net_dev->dev_addr))
-				continue;
-
-			ether_addr_copy(backbone_gw->key.orig,
-					primary_if->net_dev->dev_addr);
-			/* send an announce frame so others will ask for our
-			 * claims and update their tables.
-			 */
-			batadv_bla_send_announce(bat_priv, backbone_gw);
-		}
-		rcu_read_unlock();
-	}
+	batadv_bla_purge_claims(bat_priv, NULL, 1);
+	batadv_bla_purge_backbone_gw(bat_priv, 1);
 }
 
 /**

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261128-bla-primary-if-change-purge-59ad317910cb

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

