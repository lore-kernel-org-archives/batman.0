Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A446606A31C
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 17:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=d9rQOJUS
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 8D2E3843B7
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 18:02:43 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795971763;
 b=mBoUgo2HnLQWvVJRON5v8S7Sm8y0c7Hpk7rgsQXu3eKlRNEHXV1qgqCZAXCohdGoTxBSv
 iXhXg4Lq4NVD25P668VCdF2xj+dQrvwzqCRMjARKLkgu7IslfCthv1DDZHEZGEhZ/lAS4Qd
 8ONHj9lCb6SzW7yFSqpXp2ndaEcg4SM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795971763; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=pvpIVpJ0mXuZQsnj3N5nrmxptiKqIZVIYEHsdBR94gM=;
 b=HKLZwYBAsJUN0jrY6gE2cifOhHco9r/2k5vnpljGkCMrpv1f3yY65j4xw0PwkoL9OQzzF
 24sunmRCOEUJj3IBNqHDs8sLH89fk1/ltrMzN+pc2TgXCgQKpCe8tZmAAjRypam0ta3wOdh
 tDiqygEOS5wAw+kWlzvbI8Kd01MQNH8=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 334738255E
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 18:02:25 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795971755;
	b=kzlIhTod3/h6DrQ798ITO1j7p4nFvE6ghBqBuiZdcQcYhNxlFU6/9DiS3OgF/dByFXUivT
	KxhMQQ92vXuDBxODL+tg5jq6KJzJkNdEnlytUBAezyun1Cs31YV9ylwnX8L/hSQqpgVjc4
	QcvPQNArepoozJKhFAt5EdtfgWUOaIM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795971755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=pvpIVpJ0mXuZQsnj3N5nrmxptiKqIZVIYEHsdBR94gM=;
	b=EoptMZJZif2ZAyBYUaBimgdUKbuUOz0JU2MBYZnmKmOizKH9ZbueS2oBkurLsUAkfHzD4j
	1cb6okb2APbLhHQyUinzlaM+87X+roUKcMNNkepKJnpy+V+cjIv9kcAa92mkIRBzUt7Qzh
	we1c9ef96IOWS9Tvur0C/Ao8Dj0FV9Q=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=d9rQOJUS;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 0DDAB20324;
	Sun, 29 Nov 2026 17:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795971744;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=pvpIVpJ0mXuZQsnj3N5nrmxptiKqIZVIYEHsdBR94gM=;
	b=d9rQOJUSsIppOHrXOklWkaXrbobHzpuc1DvKgIAdTBo+cnSj6fKWiOsVYzvhSVvDlKopJO
	aKUtl4dWq6rOz4IQqOg1FTCkmmEJwZjD64nUraSlLzMik+TQjr7D0nKe9/nxHtwBFP20h/
	yE49xfBlbMNRYK+uEfzk5hVNpAtyfBs=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 29 Nov 2026 18:01:57 +0100
Subject: [PATCH batadv v2] batman-adv: bla: delete only the claim which was
 looked up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-bla-del-claim-exact-v2-1-f3f87a814bef@narfation.org>
X-B4-Tracking: v=1; b=H4sIAIRaDGsC/32OTQ6CMBCFr0JmbQ1TENSV9zAspmUKNQimrQ2Gc
 HcL7l2+l+/9LODZWfZwzRZwHK2305iEPGSgexo7FrZNGmQuK0R5Fmog0fIg9ED2KXgmHYSqS1N
 cMMdTXUBKvhwbO++td1AUqI3Q/Hz/Vg/WYavcyN76MLnPPh9x5/8uRRQoSm2K3GCpaqxuIzlDI
 b0+Tq6DZl3XLx1YPvTUAAAA
X-Change-ID: 20261128-bla-del-claim-exact-b74f39101573
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10127; i=sven@narfation.org;
 h=from:subject:message-id; bh=IjfZtauUxwxeI65GsBZMHrDCLyq/OxqO4KMzcwrPrnk=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNk8Ua13nz5d/sxwzcyeVafZD1ol9tuLbru2X//wt12Nr
 f8yjfredpSyMIhxMciKKbLsuZJ/fjP7W/nP0z4ehZnDygQyhIGLUwAm4n2b4b+7vML/Zy3K3Y9M
 loXm+nNIlpquyoiUXM2kkFH3OnCadDsjw6eZ22+Xu96eptjH2pb/yYKdwefXtYCkX50OJVNmPpR
 zZAcA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: UODYMRAV6LKGAQVADSWJXKDFZQBBYZ5M
X-Message-ID-Hash: UODYMRAV6LKGAQVADSWJXKDFZQBBYZ5M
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/UODYMRAV6LKGAQVADSWJXKDFZQBBYZ5M/>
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

batadv_bla_unclaim() only sends the UNCLAIM frame when it removed the
claim. The frame only contains the key. Sent for an already removed
claim, it would delete the new claim with the same key on the other
backbone gateways.

batadv_handle_unclaim() is now only used for received UNCLAIM frames. It
no longer sends an UNCLAIM frame for an own claim. This never happened
for a received frame because batadv_check_claim_group() already rejects
claim frames from ourselves. The UNCLAIM frame for a timed out or roamed
own claim is sent by batadv_bla_unclaim() instead.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260831135117.574836-1-sw%40simonwunderlich.de?part=8
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
Changes in v2:
- avoid sending unclaim when the hash was not unlinked (because it already
  has a newer claim with same key)
  https://sashiko.dev/#/patchset/20261128-bla-del-claim-exact-v1-1-4cf30f14b716%40narfation.org
- Link to v1: https://patch.msgid.link/20261128-bla-del-claim-exact-v1-1-4cf30f14b716@narfation.org
---
 net/batman-adv/bridge_loop_avoidance.c | 120 ++++++++++++++++++++++-----------
 1 file changed, 82 insertions(+), 38 deletions(-)

diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 3da070a0..09a4d5a4 100644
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
@@ -808,41 +830,33 @@ batadv_bla_claim_get_backbone_gw(struct batadv_bla_claim *claim)
 /**
  * batadv_bla_del_claim() - delete a claim from the claim hash
  * @bat_priv: the bat priv with all the mesh interface information
- * @mac: mac address of the claim to be removed
- * @vid: VLAN id for the claim to be removed
+ * @claim: the claim to be removed
+ *
+ * Only this claim object is removed. A claim which was added with the same
+ * key after @claim was removed by another context stays in the hash.
+ *
+ * Return: true if @claim was removed from the claim hash, false if it was
+ * already removed by another context
  */
-static void batadv_bla_del_claim(struct batadv_priv *bat_priv,
-				 const u8 *mac, const unsigned short vid)
+static bool batadv_bla_del_claim(struct batadv_priv *bat_priv,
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
+		return false;
 
 	/* reference from the hash is gone */
-	claim_removed_entry = hlist_entry(claim_removed_node,
-					  struct batadv_bla_claim, hash_entry);
-	batadv_claim_put(claim_removed_entry);
-
-free_claim:
-	/* don't need the reference from hash_find() anymore */
 	batadv_claim_put(claim);
+
+	return true;
 }
 
 /**
@@ -940,10 +954,37 @@ static bool batadv_handle_request(struct batadv_priv *bat_priv,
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
+	/* The UNCLAIM frame only contains the key. It must not be sent for an
+	 * already removed claim because it would delete a new claim with the
+	 * same key on the other backbone gateways.
+	 */
+	if (!batadv_bla_del_claim(bat_priv, claim))
+		return;
+
+	/* announce the removal if it is our own */
+	if (primary_if && batadv_compare_eth(backbone_addr,
+					     primary_if->net_dev->dev_addr))
+		batadv_bla_send_claim(bat_priv, claim->key.addr,
+				      claim->key.vid,
+				      BATADV_CLAIM_TYPE_UNCLAIM);
+}
+
 /**
  * batadv_handle_unclaim() - check for UNCLAIM frame
  * @bat_priv: the bat priv with all the mesh interface information
- * @primary_if: the primary hard interface of this batman mesh interface
  * @backbone_addr: originator address of the backbone (Ethernet source)
  * @claim_addr: Client to be unclaimed (ARP sender HW MAC)
  * @vid: the VLAN ID of the frame
@@ -951,22 +992,26 @@ static bool batadv_handle_request(struct batadv_priv *bat_priv,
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
 
@@ -1213,8 +1258,8 @@ static bool batadv_bla_process_claim(struct batadv_priv *bat_priv,
 			return true;
 		break;
 	case BATADV_CLAIM_TYPE_UNCLAIM:
-		if (batadv_handle_unclaim(bat_priv, primary_if,
-					  ethhdr->h_source, hw_src, vid))
+		if (batadv_handle_unclaim(bat_priv, ethhdr->h_source, hw_src,
+					  vid))
 			return true;
 		break;
 
@@ -1366,9 +1411,8 @@ static void batadv_bla_purge_claims(struct batadv_priv *bat_priv,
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
@@ -2157,9 +2201,9 @@ bool batadv_bla_tx(struct batadv_priv *bat_priv, struct sk_buff *skb,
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

