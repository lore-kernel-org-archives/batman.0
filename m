Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB45606A321
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 21:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=drVM7l2A
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 7A779843A0
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 22:43:28 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795902208;
 b=DoDMEjih3LDLECkRs0CTJ32lRegMGbuH/h3OSk+lv9o7wDr8eQSEdSYkkAJIoeovl1u8E
 xmS+PKPwrtYwMPU8/Zwmf6ghscGZ1Rm9WdlktLHMD8rEvtaHTW8W5NfI9L3EB8N9ptIulJ5
 4CkIsabWEAyVAFNjy973S8Adi0/cd/I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795902208; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=YsILIr76ewKTPgUnM0noUBBOZ57UynlUOqppn4rdCG0=;
 b=idHpCLM6Ob/aYIoeyDBe4mqnNUuF5W0TocphX5LQEZpIHFJtuMJEq/flW/PC0AGPkndlU
 12ZxUb3xZ/6n4cfkO/SUqzKSsrCCXeRXvGq6XTnOZTbCvEJEJusUzIcllOVikVcLNi6YxHz
 CFJxatKWRwmcHF9rHM1TMvGbcf0UNMU=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 847E6815EC
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 22:43:11 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795902201;
	b=SzYAUAz3W9Efmxexhtggp7b7Y+H3zBk865antg3HATME7vddhYtFBCygiMX7+JjU8fuQqt
	bwp81uhKiho7bdTKeZS6IPldn68KBDZTuyAajs+eP0hObfGqBLrKPZZhXJaePIVWu3h1D7
	Y8C8z6L6hrEmn0yaXPcu59PJXULHSnI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795902201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=YsILIr76ewKTPgUnM0noUBBOZ57UynlUOqppn4rdCG0=;
	b=CFozsa5HGrtDNCF5VK8vu7jT30z7YCZ9w6e06hdGjf87UFEMKK7+k/qYQfLsNBly11HpRB
	4CCr2ca5tzifBeu5iM88ydLEnsqkz5lN2R7g27K+DY3nyaoxNu/IZODcJ7ZKFRSzQOVADO
	oL4D+WTOQci5uxPnl+gu++TaauFdudI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=drVM7l2A;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id B9EFA1FD43;
	Sat, 28 Nov 2026 21:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795902190;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=YsILIr76ewKTPgUnM0noUBBOZ57UynlUOqppn4rdCG0=;
	b=drVM7l2AgdQKuwVoAQIVUSI2BwvrwaLE2cIW8XSMZEGfVNKQjN5KqFmojPaafTn9k86bfH
	f9udDZWymsw1o7/jh8FFW+jKJ9mL2wr2tw9YKT/l6DWz2tQ+4L+Q4bvpnqeOmh/yR24mq6
	jcQx4BUtpFlM7RpSQ1FnElgcXxYrsCw=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 22:43:06 +0100
Subject: [PATCH batadv] batman-adv: bla: delete only the claim which was
 looked up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-bla-del-claim-exact-v1-1-4cf30f14b716@narfation.org>
X-B4-Tracking: v=1; b=H4sIAOlKC2sC/yWMQQ6CMBAAv0L27CZsUUC/Yjxs2wXXFDRtJSSEv
 1v1OJPMbJAkqiS4VBtEWTTpcy5AhwrcnedRUH1hMLVpiUyPNjB6CegC64Sysstou+PQnKmmU9d
 AKV9RBl1/1ytYzuwXuP19etuHuPxdwr5/ADuO32V/AAAA
X-Change-ID: 20261128-bla-del-claim-exact-b74f39101573
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9128; i=sven@narfation.org;
 h=from:subject:message-id; bh=tIRSHmC/6maFxiDimDzyqop1tjCL/bEgEzWIsZu1FWw=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNncXq/O6Uc/Zah/FLvUOTd3w6Pn29ceTDPaqsQ486OHM
 SNjkplyRykLgxgXg6yYIsueK/nnN7O/lf887eNRmDmsTCBDGLg4BWAiLpkM/wxq83wq7uo/eDPl
 aqTtuZ2//pjsSDp3QeLAgXM3Z945F6nByPDY3iZlrcZZ+95N/yrrynpE3s1cG8MiOnXBpZRzPKw
 1D5kB
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: NGP4JTOBSRXSJC5VWWTWTZPQBWZ236AH
X-Message-ID-Hash: NGP4JTOBSRXSJC5VWWTWTZPQBWZ236AH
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/NGP4JTOBSRXSJC5VWWTWTZPQBWZ236AH/>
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

batadv_bla_del_claim() searches the claim by its key and then removes
the first entry with this key from the hash. batadv_bla_purge_claims()
and batadv_bla_tx() decide on a claim which they already hold, but they
also remove it by its key. Another claim with the same key can be removed
when the original one was replaced in the meantime:

 CPU0 (bla work)              CPU1               CPU2
 batadv_bla_purge_claims()
 |-claim X timed out
 |                            removes claim X
 |                                               batadv_bla_add_claim()
 |                                               adds new claim Y
 |                                               with the same key
 \-batadv_handle_unclaim()
   \-batadv_bla_del_claim()
     Searches by key.
     Removes the new claim Y.

The new claim was neither timed out nor checked by the caller. It is
missing in the claim table until it is added again.

Let batadv_bla_del_claim() remove exactly the claim object of the caller,
like it is done for the TT entries. batadv_bla_purge_claims() and
batadv_bla_tx() hand over the claim they checked via the new
batadv_bla_unclaim(). Only batadv_handle_unclaim() still has to search
the claim because a received UNCLAIM frame only contains the key.

batadv_handle_unclaim() is now only used for received UNCLAIM frames. It
no longer sends an UNCLAIM frame for an own claim. This never happened
for a received frame because batadv_check_claim_group() already rejects
claim frames from ourselves. The UNCLAIM frame for a timed out or roamed
own claim is sent by batadv_bla_unclaim() instead.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260831135117.574836-1-sw%40simonwunderlich.de?part=8
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bridge_loop_avoidance.c | 108 ++++++++++++++++++++++-----------
 1 file changed, 71 insertions(+), 37 deletions(-)

diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 3da070a0..7e3624ca 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -141,6 +141,28 @@ static bool batadv_compare_claim(const struct hlist_node *node,
 	return true;
 }
 
+/**
+ * batadv_compare_claim_entry() - check if a hash node is a specific claim
+ * @node: list node of the claim stored in the bucket
+ * @data2: &batadv_bla_claim.key of the claim which is looked for
+ *
+ * Unlike batadv_compare_claim(), this only matches the very object which
+ * embeds the key passed as @data2 and not just any claim with the same key. It
+ * is meant for batadv_hash_remove() callers which must not unlink a claim they
+ * did not look up themselves.
+ *
+ * Return: true if @node belongs to the claim of @data2, false otherwise
+ */
+static bool batadv_compare_claim_entry(const struct hlist_node *node,
+				       const void *data2)
+{
+	const struct batadv_bla_claim *claim;
+
+	claim = container_of(data2, struct batadv_bla_claim, key);
+
+	return node == &claim->hash_entry;
+}
+
 /**
  * batadv_backbone_gw_release() - release backbone gw from lists and queue for
  *  free after rcu grace period
@@ -808,40 +830,27 @@ batadv_bla_claim_get_backbone_gw(struct batadv_bla_claim *claim)
 /**
  * batadv_bla_del_claim() - delete a claim from the claim hash
  * @bat_priv: the bat priv with all the mesh interface information
- * @mac: mac address of the claim to be removed
- * @vid: VLAN id for the claim to be removed
+ * @claim: the claim to be removed
+ *
+ * Only this claim object is removed. A claim which was added with the same
+ * key after @claim was removed by another context stays in the hash.
  */
 static void batadv_bla_del_claim(struct batadv_priv *bat_priv,
-				 const u8 *mac, const unsigned short vid)
+				 struct batadv_bla_claim *claim)
 {
-	struct batadv_bla_claim *claim_removed_entry;
 	struct hlist_node *claim_removed_node;
-	struct batadv_bla_claim_key claim_key;
-	struct batadv_bla_claim *claim;
-
-	ether_addr_copy(claim_key.addr, mac);
-	claim_key.vid = vid;
-	claim = batadv_claim_hash_find(bat_priv, &claim_key);
-	if (!claim)
-		return;
 
 	batadv_dbg(BATADV_DBG_BLA, bat_priv, "%s(): %pM, vid %d\n", __func__,
-		   mac, batadv_print_vid(vid));
+		   claim->key.addr, batadv_print_vid(claim->key.vid));
 
 	claim_removed_node = batadv_hash_remove(bat_priv->bla.claim_hash,
-						batadv_compare_claim,
+						batadv_compare_claim_entry,
 						batadv_choose_claim,
 						&claim->key);
 	if (!claim_removed_node)
-		goto free_claim;
+		return;
 
 	/* reference from the hash is gone */
-	claim_removed_entry = hlist_entry(claim_removed_node,
-					  struct batadv_bla_claim, hash_entry);
-	batadv_claim_put(claim_removed_entry);
-
-free_claim:
-	/* don't need the reference from hash_find() anymore */
 	batadv_claim_put(claim);
 }
 
@@ -940,10 +949,32 @@ static bool batadv_handle_request(struct batadv_priv *bat_priv,
 	return true;
 }
 
+/**
+ * batadv_bla_unclaim() - delete a claim and announce it when it is our own
+ * @bat_priv: the bat priv with all the mesh interface information
+ * @primary_if: the primary hard interface of this batman mesh interface, may
+ *  be NULL to suppress the UNCLAIM frame
+ * @backbone_addr: originator address of the backbone of the claim
+ * @claim: the claim to be removed
+ */
+static void batadv_bla_unclaim(struct batadv_priv *bat_priv,
+			       struct batadv_hard_iface *primary_if,
+			       const u8 *backbone_addr,
+			       struct batadv_bla_claim *claim)
+{
+	/* unclaim in any case if it is our own */
+	if (primary_if && batadv_compare_eth(backbone_addr,
+					     primary_if->net_dev->dev_addr))
+		batadv_bla_send_claim(bat_priv, claim->key.addr,
+				      claim->key.vid,
+				      BATADV_CLAIM_TYPE_UNCLAIM);
+
+	batadv_bla_del_claim(bat_priv, claim);
+}
+
 /**
  * batadv_handle_unclaim() - check for UNCLAIM frame
  * @bat_priv: the bat priv with all the mesh interface information
- * @primary_if: the primary hard interface of this batman mesh interface
  * @backbone_addr: originator address of the backbone (Ethernet source)
  * @claim_addr: Client to be unclaimed (ARP sender HW MAC)
  * @vid: the VLAN ID of the frame
@@ -951,22 +982,26 @@ static bool batadv_handle_request(struct batadv_priv *bat_priv,
  * Return: true if handled
  */
 static bool batadv_handle_unclaim(struct batadv_priv *bat_priv,
-				  struct batadv_hard_iface *primary_if,
 				  const u8 *backbone_addr, const u8 *claim_addr,
 				  unsigned short vid)
 {
-	/* unclaim in any case if it is our own */
-	if (primary_if && batadv_compare_eth(backbone_addr,
-					     primary_if->net_dev->dev_addr))
-		batadv_bla_send_claim(bat_priv, claim_addr, vid,
-				      BATADV_CLAIM_TYPE_UNCLAIM);
+	struct batadv_bla_claim_key claim_key;
+	struct batadv_bla_claim *claim;
 
 	/* this must be an UNCLAIM frame */
 	batadv_dbg(BATADV_DBG_BLA, bat_priv,
 		   "%s(): UNCLAIM %pM on vid %d (sent by %pM)...\n", __func__,
 		   claim_addr, batadv_print_vid(vid), backbone_addr);
 
-	batadv_bla_del_claim(bat_priv, claim_addr, vid);
+	ether_addr_copy(claim_key.addr, claim_addr);
+	claim_key.vid = vid;
+	claim = batadv_claim_hash_find(bat_priv, &claim_key);
+	if (!claim)
+		return true;
+
+	batadv_bla_del_claim(bat_priv, claim);
+	batadv_claim_put(claim);
+
 	return true;
 }
 
@@ -1213,8 +1248,8 @@ static bool batadv_bla_process_claim(struct batadv_priv *bat_priv,
 			return true;
 		break;
 	case BATADV_CLAIM_TYPE_UNCLAIM:
-		if (batadv_handle_unclaim(bat_priv, primary_if,
-					  ethhdr->h_source, hw_src, vid))
+		if (batadv_handle_unclaim(bat_priv, ethhdr->h_source, hw_src,
+					  vid))
 			return true;
 		break;
 
@@ -1366,9 +1401,8 @@ static void batadv_bla_purge_claims(struct batadv_priv *bat_priv,
 				   "%s(): %pM, vid %d\n", __func__,
 				   claim->key.addr, claim->key.vid);
 
-			batadv_handle_unclaim(bat_priv, primary_if,
-					      backbone_gw->key.orig,
-					      claim->key.addr, claim->key.vid);
+			batadv_bla_unclaim(bat_priv, primary_if,
+					   backbone_gw->key.orig, claim);
 skip:
 			batadv_backbone_gw_put(backbone_gw);
 			batadv_claim_put(claim);
@@ -2157,9 +2191,9 @@ bool batadv_bla_tx(struct batadv_priv *bat_priv, struct sk_buff *skb,
 			 */
 			batadv_dbg(BATADV_DBG_BLA, bat_priv, "%s(): Roaming client %pM detected. Unclaim it.\n",
 				   __func__, ethhdr->h_source);
-			batadv_handle_unclaim(bat_priv, primary_if,
-					      primary_if->net_dev->dev_addr,
-					      ethhdr->h_source, vid);
+			batadv_bla_unclaim(bat_priv, primary_if,
+					   primary_if->net_dev->dev_addr,
+					   claim);
 			goto allow;
 		} else {
 			batadv_dbg(BATADV_DBG_BLA, bat_priv, "%s(): Race for claim %pM detected. Drop packet.\n",

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261128-bla-del-claim-exact-b74f39101573

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

