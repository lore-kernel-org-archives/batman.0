Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D20606A323
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 11:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=IR1/KCZJ
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 6D5D8844E9
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 12:29:27 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795951767;
 b=iYrIv8MoE/2h0ECOfzut0sbAEDDKCRATb9G2T3ShVPhepyG8Yi7X4qE+2bPZ5J0co0mNi
 1+m/UreabJLZLeNmXQO4WMcyqKVPYPa5Lio5Vs7Hd65Fi/mS0r9JBUaD6DnvNuiF1/CZXOV
 YLgcalUmfdkYqqWzmQTnY/1a7Z/7FDM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795951767; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=dCMT+K1BgnQfg7ajWZ9zSRBzsoGppjTPwacurD5tuJA=;
 b=wwtbAXzSyye72PD4sESQUfqxwVw1x4jgnpPMpnGYtJprSX9yxlzAHs6f/m967hOiKtS35
 fNN3UwabmLprZcoSroaEhczfh7HBbZFuGPTYuU66GmsB2FHs7lD1HOggpXezidVmnzKPig6
 SlHr3nBBDR7+uv2AXWnX0CDimxMKZQE=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 7E925841D6
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 12:28:03 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795951693;
	b=tzYJYLx+asB4vfGALkf/jLN9o9bO0GFsw31tspi9suBxiGYcjxnURnK4dVhhOPh0xyWb5v
	62WO7CqATzi6KwZQrHrf8Vj+3TZsl/Dd7B940xWgCO1/QlN5/rFaLNenpCk+4cw8b7Jhh3
	RNp9ox0UwPD+ZCSOY5X9m3OA7HmxLlw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795951693;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dCMT+K1BgnQfg7ajWZ9zSRBzsoGppjTPwacurD5tuJA=;
	b=c8mo18iA2xmVA3GF2GX+RPqKHfPc+ah8BcLJAUrx6ClpBuLHtAGq6cpb9oZSgjVlejTdx0
	J7cg3nuvtu4ATctV3ZCsD09foJJKlXcbaEZBt1vGEQDlPx3hk8k7wLwksKlBVwCSCOsHpZ
	roYkDWLbkpFrNm4KFpv4UyxyIcpq7Aw=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b="IR1/KCZJ";
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id EE37E204D3
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 11:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795951678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dCMT+K1BgnQfg7ajWZ9zSRBzsoGppjTPwacurD5tuJA=;
	b=IR1/KCZJY1jXv5dPYx0N5N5lfWfKmz9yX8IwnzHGHvOvuHdHt6SrwIcSaTv6Mz9bI23rjt
	Dg4kadolicJ2vIYpcCVwWCiQocomi3owScwiBRFRaqp3hTvVCBqWt2RYifw5qawEpCjurR
	53usIb66pSgDBO2faYEL2TbdRnbkLC0=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 29 Nov 2026 12:27:35 +0100
Subject: [PATCH batadv 2/2] batman-adv: limit softirq processing in
 originator purge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-hash-walk-bh-v1-2-5a54cffac7f9@narfation.org>
References: <20261129-hash-walk-bh-v1-0-5a54cffac7f9@narfation.org>
In-Reply-To: <20261129-hash-walk-bh-v1-0-5a54cffac7f9@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5651; i=sven@narfation.org;
 h=from:subject:message-id; bh=Fs01QqOmUaNSUJWyv3H5l1ovC2CrZWBZozqMIWexZdk=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNk8POris6RlunrOnpLaaeUgx/ty22VD1QlLLCU9zx4rU
 G1oYPjQUcrCIMbFICumyLLnSv75zexv5T9P+3gUZg4rE8gQBi5OAZiIuykjw3Ux8zVzXk+u5N6z
 VidZ6EDggn1HmhVumQQvrQrd93bFjx5Ghh4nr60tdxUcHN6rpe8Jn8WxaM0Lj+IZwvr2kgLuQu3
 f2QA=
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: MVBPUTAGWAD7CCHEN3NKSLAIJEB5UBYW
X-Message-ID-Hash: MVBPUTAGWAD7CCHEN3NKSLAIJEB5UBYW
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/MVBPUTAGWAD7CCHEN3NKSLAIJEB5UBYW/>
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

batadv_purge_orig_ref() takes the lock of each non-empty bucket of the
originator hash with spin_lock_bh(). Each spin_unlock_bh() processes the
pending softirqs in the context of the caller. With a lot of pending
softirq work, the worker is mostly busy with the softirqs and not with the
purge.

The bottom halves cannot simply stay disabled for the whole walk like for
the other hash walks. A purged originator needs a walk over the global
translation table in batadv_tt_global_del_orig(). The section would become
too long when many originators time out at once.

Disable the bottom halves for the walk and take the bucket locks with
spin_lock(). But re-enable them after a budget of 64 non-empty buckets and
call cond_resched(). The pending softirqs are then processed and other
tasks get a chance to run.

A purged originator uses up the remaining budget. The same happens when
neighbors or interface data of an originator were purged. Its routes are
then updated and each deleted route also needs a walk over the global
translation table. The section then ends directly after the bucket. It
cannot end before the purge. The decision to purge is made under the bucket
lock and the purge has to be done under the same lock.

The longest section is therefore up to 63 buckets in which nothing was
purged, followed by one bucket with its walks over the global translation
table. Before this change, it was one bucket with its walks. The check of
an originator from which nothing is purged does not walk another hash.

Suggested-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/originator.c | 40 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 4 deletions(-)

diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index 15adf6e0..5dbb52f5 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -23,6 +23,7 @@
 #include <linux/netlink.h>
 #include <linux/rculist.h>
 #include <linux/rcupdate.h>
+#include <linux/sched.h>
 #include <linux/skbuff.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -44,6 +45,11 @@
 /* hash class keys */
 static struct lock_class_key batadv_orig_hash_lock_class_key;
 
+/* non-empty buckets which batadv_purge_orig_ref() handles before it lets
+ * pending softirqs and other tasks run
+ */
+#define BATADV_ORIG_PURGE_BUDGET 64
+
 /**
  * batadv_orig_hash_find() - Find and return originator from orig_hash
  * @bat_priv: the bat priv with all the mesh interface information
@@ -1215,6 +1221,8 @@ batadv_find_best_neighbor(struct batadv_priv *bat_priv,
  * batadv_purge_orig_node() - purges obsolete information from an orig_node
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: orig node which is to be checked
+ * @work: work counter of the hash walk, the budget is used up when the routes
+ *  of the orig_node have to be updated
  *
  * This function checks if the orig_node or substructures of it have become
  * obsolete, and purges this information if that's the case.
@@ -1222,7 +1230,8 @@ batadv_find_best_neighbor(struct batadv_priv *bat_priv,
  * Return: true if the orig_node is to be removed, false otherwise.
  */
 static bool batadv_purge_orig_node(struct batadv_priv *bat_priv,
-				   struct batadv_orig_node *orig_node)
+				   struct batadv_orig_node *orig_node,
+				   u32 *work)
 {
 	struct batadv_neigh_node *best_neigh_node;
 	struct batadv_hard_iface *hard_iface;
@@ -1246,6 +1255,9 @@ static bool batadv_purge_orig_node(struct batadv_priv *bat_priv,
 	if (!changed_ifinfo && !changed_neigh)
 		return false;
 
+	/* each deleted route walks over the complete global TT */
+	*work = BATADV_ORIG_PURGE_BUDGET;
+
 	/* first for NULL ... */
 	best_neigh_node = batadv_find_best_neighbor(bat_priv, orig_node,
 						    BATADV_IF_DEFAULT);
@@ -1287,11 +1299,17 @@ void batadv_purge_orig_ref(struct batadv_priv *bat_priv)
 	struct batadv_orig_node *orig_node;
 	struct hlist_node *node_tmp;
 	struct hlist_head *head;
+	u32 work = 0;
 	u32 i;
 
 	if (!hash)
 		return;
 
+	/* Do not process pending softirqs after each bucket. They are only
+	 * processed when the budget is used up.
+	 */
+	local_bh_disable();
+
 	/* for all origins... */
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
@@ -1299,10 +1317,11 @@ void batadv_purge_orig_ref(struct batadv_priv *bat_priv)
 			continue;
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(orig_node, node_tmp,
 					  head, hash_entry) {
-			if (batadv_purge_orig_node(bat_priv, orig_node)) {
+			if (batadv_purge_orig_node(bat_priv, orig_node,
+						   &work)) {
 				batadv_gw_node_delete(bat_priv, orig_node);
 				hlist_del_rcu(&orig_node->hash_entry);
 				atomic_inc(&hash->generation);
@@ -1310,14 +1329,27 @@ void batadv_purge_orig_ref(struct batadv_priv *bat_priv)
 							  orig_node, -1,
 							  "originator timed out");
 				batadv_orig_node_put(orig_node);
+
+				/* the complete global TT was walked */
+				work = BATADV_ORIG_PURGE_BUDGET;
 				continue;
 			}
 
 			batadv_frag_purge_orig(orig_node,
 					       batadv_frag_check_entry);
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
+
+		work++;
+		if (work < BATADV_ORIG_PURGE_BUDGET)
+			continue;
+
+		local_bh_enable();
+		cond_resched();
+		local_bh_disable();
+		work = 0;
 	}
+	local_bh_enable();
 
 	batadv_gw_election(bat_priv);
 }

-- 
2.47.3

