Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABDE606A31C
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 11:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=ayZBc61x
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 7E19A84183
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 12:28:56 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795951736;
 b=jBGzz1tGoFw5/SD2hfJDHvyoxWSQaIHJMzh5XFgCE7AYHEDHNmKXcfLhLUEyeSCWay22b
 u1w+ehJq8DsB1Fk+17DA0Z6DpZXg3YSRq4Ixdv//pS+sgYZduxVVYQPHy9O+lIn1RIRQh1x
 Z1sGV339pGoqYUPvw9AlqCRpk4YisHE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795951736; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Avw8sfmxuM8Dvq1L2lbrr04mVmIzSOPLCnamcwO/L2Y=;
 b=M89iTepP+Bbd/42r+vpyh/QZ+epa+sxEBJXkPScWEuI8CBWD+vmQJ1sHfEO/exrV7M/HO
 Yq0Q7Po/bDFqxNkBLrYMxIpaZItJCAuyKvl/odd2a2Bvt1p1B+HYlhrqSiZZbU/D8U+6r1G
 BVf1GniQ4+YTxCRvfcESuDM+XUhmAzQ=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id A242B83F03
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 12:27:55 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795951685;
	b=J3SSKbuGeFj0GoSgRZvS6JhQRObzUlvlGyFIEV8N7Wdy+32mnxoOEBTYFLm4Phs8hC04mo
	xd0l7YOGRH8S1svqEm2ujMiAUCn78aOYntWotwrCZwKHoC7EIB/LAbpioPt7LlzN76GOMb
	XmDpCcbHYOFgrBDTat+nodHxrQj771o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795951685;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Avw8sfmxuM8Dvq1L2lbrr04mVmIzSOPLCnamcwO/L2Y=;
	b=isi6ZtpOrpcucmoC0mRQMUQdLtZV8xg3oTxZJCFuK0ghSIg1hKk/OT2E5zY9jAZnlN59CZ
	aL7dz0wF7YMNEgAwJjBa6r2cVXrzxFubym5Iu5orar0dHikC5MdNhS5yk9BVemWWG6X+8T
	N0kHctbiPvVeXlpI9X/taVshIuWlx80=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=ayZBc61x;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 266DC20324
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 11:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795951675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Avw8sfmxuM8Dvq1L2lbrr04mVmIzSOPLCnamcwO/L2Y=;
	b=ayZBc61xHX2w0sCoBJvgBRg4PV0Sa/9Yt0XiUiKZZci3UYQwCT/0cu3yMMFEeHfudkbF30
	Yb7Y4DSV7/Ih6aZSawG3EyxLiy6ISX/LraTGa+dzBeHDawSq6fOINezyYdSMT1DCChFuut
	YYkTn62SIwXjwg5awD6CG0orVM1cweA=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 29 Nov 2026 12:27:34 +0100
Subject: [PATCH batadv 1/2] batman-adv: disable bottom halves only once per
 hash walk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-hash-walk-bh-v1-1-5a54cffac7f9@narfation.org>
References: <20261129-hash-walk-bh-v1-0-5a54cffac7f9@narfation.org>
In-Reply-To: <20261129-hash-walk-bh-v1-0-5a54cffac7f9@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12160; i=sven@narfation.org;
 h=from:subject:message-id; bh=UzugCVGEqldqYTOO7GzdYB9VEsNkG/wt1mXkApbh1cA=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNk8POohne0SF7mvvNq/jydJ7vYvtaMOGw9939jVsVGsY
 0GXRGxJRykLgxgXg6yYIsueK/nnN7O/lf887eNRmDmsTCBDGLg4BWAigrkM/ws5jTpab6112V4Q
 2HV14fqVCYZPrsl7blfXfP2ySjnudAkjw/T9bkU7tr1uW66nyPMs2vixrcO/6oTPDo79OQuTWn8
 u5wQA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: AFN5FRTX46NRY24YCFJ4OBPMEVJ7M7CP
X-Message-ID-Hash: AFN5FRTX46NRY24YCFJ4OBPMEVJ7M7CP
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/AFN5FRTX46NRY24YCFJ4OBPMEVJ7M7CP/>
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

The functions which walk over a complete hash take the lock of each bucket
with spin_lock_bh(). Each spin_unlock_bh() enables the bottom halves again
and processes the pending softirqs in the context of the caller. With a lot
of pending softirq work, a walk over the 1024 buckets of a hash can
therefore process softirqs up to 1024 times:

 batadv_tt_purge()
 \-batadv_tt_local_purge()
   |-spin_lock_bh()
   |-spin_unlock_bh()
   | \-do_softirq()
   |   \-net_rx_action()
   |     Receives packets for up to 2 ms.
   |-spin_lock_bh()
   |-spin_unlock_bh()
   | \-do_softirq()
   |   \-net_rx_action()
   ...

The worker is then mostly busy with the softirqs and not with its own work.
The other work items of bat_events have to wait for it. syzkaller reported
workqueue lockups with such a worker as the busy task on the CPU.

Disable the bottom halves once for the whole walk and take the bucket locks
with spin_lock(). The pending softirqs are then only processed once at the
end of the walk.

batadv_iv_ogm_slide_own_bcast_window() has the same problem for each
originator. It walks over the originator hash and takes the ogm_cnt_lock of
each originator with spin_lock_bh(). It is changed in the same way.

The price is a longer section with disabled bottom halves. The softirqs of
this CPU now have to wait for the whole walk and not only for a single
bucket. Without PREEMPT_RT, the walk can also no longer be preempted
between two buckets. The length of the walk depends on the number of
entries, and these are learned from the other nodes of the mesh. But the
work per entry is small in the changed functions and none of them starts
another hash walk for an entry. batadv_purge_orig_ref() does this and is
therefore changed separately.

batadv_bla_purge_backbone_gw() is not changed. It has to sleep in
disable_work_sync() after it removed a backbone gateway from a bucket. The
bottom halves can therefore not stay disabled for its walk. But its hash
only has 32 buckets. The pending softirqs are processed at most 32 times
per walk, plus once for each purged backbone gateway.

Suggested-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c            |  8 +++++--
 net/batman-adv/bridge_loop_avoidance.c |  8 +++++--
 net/batman-adv/distributed-arp-table.c |  8 +++++--
 net/batman-adv/originator.c            |  8 +++++--
 net/batman-adv/translation-table.c     | 43 ++++++++++++++++++++++++----------
 5 files changed, 55 insertions(+), 20 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 7b47c253..84de9323 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -10,6 +10,7 @@
 #include <linux/atomic.h>
 #include <linux/bitmap.h>
 #include <linux/bitops.h>
+#include <linux/bottom_half.h>
 #include <linux/bug.h>
 #include <linux/byteorder/generic.h>
 #include <linux/cache.h>
@@ -864,6 +865,8 @@ batadv_iv_ogm_slide_own_bcast_window(struct batadv_hard_iface *hard_iface)
 	u32 i;
 	u8 *w;
 
+	/* do not process pending softirqs after each originator */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 
@@ -875,17 +878,18 @@ batadv_iv_ogm_slide_own_bcast_window(struct batadv_hard_iface *hard_iface)
 				if (orig_ifinfo->if_outgoing != hard_iface)
 					continue;
 
-				spin_lock_bh(&orig_node->bat_iv.ogm_cnt_lock);
+				spin_lock(&orig_node->bat_iv.ogm_cnt_lock);
 				word = orig_ifinfo->bat_iv.bcast_own;
 				batadv_bit_get_packet(bat_priv, word, 1, 0);
 				w = &orig_ifinfo->bat_iv.bcast_own_sum;
 				*w = bitmap_weight(word,
 						   BATADV_TQ_LOCAL_WINDOW_SIZE);
-				spin_unlock_bh(&orig_node->bat_iv.ogm_cnt_lock);
+				spin_unlock(&orig_node->bat_iv.ogm_cnt_lock);
 			}
 		}
 		rcu_read_unlock();
 	}
+	local_bh_enable();
 }
 
 /**
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 3da070a0..80f74023 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -8,6 +8,7 @@
 #include "main.h"
 
 #include <linux/atomic.h>
+#include <linux/bottom_half.h>
 #include <linux/bug.h>
 #include <linux/byteorder/generic.h>
 #include <linux/compiler.h>
@@ -310,11 +311,13 @@ batadv_bla_del_backbone_claims(struct batadv_bla_backbone_gw *backbone_gw)
 	if (!hash)
 		return;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(claim, node_tmp,
 					  head, hash_entry) {
 			if (claim->backbone_gw != backbone_gw)
@@ -324,8 +327,9 @@ batadv_bla_del_backbone_claims(struct batadv_bla_backbone_gw *backbone_gw)
 			atomic_inc(&hash->generation);
 			batadv_claim_put(claim);
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 }
 
 /**
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index a6145383..cdb49783 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -9,6 +9,7 @@
 
 #include <linux/atomic.h>
 #include <linux/bitops.h>
+#include <linux/bottom_half.h>
 #include <linux/bug.h>
 #include <linux/byteorder/generic.h>
 #include <linux/compiler.h>
@@ -234,11 +235,13 @@ static void __batadv_dat_purge(struct batadv_priv *bat_priv,
 	if (!bat_priv->dat.hash)
 		return;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < bat_priv->dat.hash->size; i++) {
 		head = &bat_priv->dat.hash->table[i];
 		list_lock = &bat_priv->dat.hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(dat_entry, node_tmp, head,
 					  hash_entry) {
 			/* if a helper function has been passed as parameter,
@@ -251,8 +254,9 @@ static void __batadv_dat_purge(struct batadv_priv *bat_priv,
 			atomic_inc(&bat_priv->dat.hash->generation);
 			batadv_dat_entry_put(dat_entry);
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 }
 
 /**
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index 25a3f78a..15adf6e0 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -8,6 +8,7 @@
 #include "main.h"
 
 #include <linux/atomic.h>
+#include <linux/bottom_half.h>
 #include <linux/container_of.h>
 #include <linux/err.h>
 #include <linux/errno.h>
@@ -929,18 +930,21 @@ void batadv_originator_free(struct batadv_priv *bat_priv)
 
 	bat_priv->orig_hash = NULL;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(orig_node, node_tmp,
 					  head, hash_entry) {
 			hlist_del_rcu(&orig_node->hash_entry);
 			batadv_orig_node_put(orig_node);
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 
 	batadv_hash_destroy(hash);
 }
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index e08bf88b..8b71bdda 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -9,6 +9,7 @@
 
 #include <linux/atomic.h>
 #include <linux/bitops.h>
+#include <linux/bottom_half.h>
 #include <linux/bug.h>
 #include <linux/build_bug.h>
 #include <linux/byteorder/generic.h>
@@ -2201,14 +2202,17 @@ static void batadv_tt_local_purge(struct batadv_priv *bat_priv,
 	struct hlist_head *head;
 	u32 i;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		batadv_tt_local_purge_list(bat_priv, head, timeout);
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 }
 
 /**
@@ -2233,11 +2237,13 @@ static void batadv_tt_local_table_free(struct batadv_priv *bat_priv)
 
 	hash = bat_priv->tt.local_hash;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(tt_common_entry, node_tmp,
 					  head, hash_entry) {
 			hlist_del_init_rcu(&tt_common_entry->hash_entry);
@@ -2247,8 +2253,9 @@ static void batadv_tt_local_table_free(struct batadv_priv *bat_priv)
 
 			batadv_tt_local_entry_put(tt_local);
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 
 	batadv_hash_destroy(hash);
 
@@ -3187,11 +3194,13 @@ void batadv_tt_global_del_orig(struct batadv_priv *bat_priv,
 	if (!hash)
 		return;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(tt_common_entry, safe,
 					  head, hash_entry) {
 			/* remove only matching entries */
@@ -3216,8 +3225,9 @@ void batadv_tt_global_del_orig(struct batadv_priv *bat_priv,
 				batadv_tt_global_entry_put(tt_global);
 			}
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 	clear_bit(BATADV_ORIG_CAPA_HAS_TT, &orig_node->capa_initialized);
 }
 
@@ -3272,11 +3282,13 @@ static void batadv_tt_global_purge(struct batadv_priv *bat_priv)
 	char *msg = NULL;
 	u32 i;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(tt_common, node_tmp, head,
 					  hash_entry) {
 			tt_global = container_of(tt_common,
@@ -3296,8 +3308,9 @@ static void batadv_tt_global_purge(struct batadv_priv *bat_priv)
 
 			batadv_tt_global_entry_put(tt_global);
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 }
 
 /**
@@ -3322,11 +3335,13 @@ static void batadv_tt_global_table_free(struct batadv_priv *bat_priv)
 
 	hash = bat_priv->tt.global_hash;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(tt_common_entry, node_tmp,
 					  head, hash_entry) {
 			hlist_del_rcu(&tt_common_entry->hash_entry);
@@ -3335,8 +3350,9 @@ static void batadv_tt_global_table_free(struct batadv_priv *bat_priv)
 						 common);
 			batadv_tt_global_entry_put(tt_global);
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 
 	batadv_hash_destroy(hash);
 
@@ -4906,11 +4922,13 @@ static void batadv_tt_local_purge_pending_clients(struct batadv_priv *bat_priv)
 	if (!hash)
 		return;
 
+	/* do not process pending softirqs after each bucket */
+	local_bh_disable();
 	for (i = 0; i < hash->size; i++) {
 		head = &hash->table[i];
 		list_lock = &hash->list_locks[i];
 
-		spin_lock_bh(list_lock);
+		spin_lock(list_lock);
 		hlist_for_each_entry_safe(tt_common, node_tmp, head,
 					  hash_entry) {
 			bool unhashed;
@@ -4928,8 +4946,9 @@ static void batadv_tt_local_purge_pending_clients(struct batadv_priv *bat_priv)
 
 			batadv_tt_local_entry_put(tt_local);
 		}
-		spin_unlock_bh(list_lock);
+		spin_unlock(list_lock);
 	}
+	local_bh_enable();
 }
 
 /**

-- 
2.47.3

