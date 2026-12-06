Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C78606A330
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=klYzMBws
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 781AA8561D
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:43:15 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575395;
 b=JLydkjIVq4+btYoQwYOmv4GIAapINGzm4iL+whiLQsq400gi9nPT1M/NpFNbEkL9bOjsM
 4DpFMQ7B3hfUP0cy4CmXN5B8M8WvJOVplH9zjpCK2DPrLF0j+meFSHYrcUfYFCr0V3gpFuy
 V3VLLz8JLO6E4HLID+syoPaFYFjw/VU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575395; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=PBnTA1vwPADI3loeObcsF4BI0/x9w2Xl8UGIHxXE9Eo=;
 b=ar5jftEukHdERIA/U7jqITAspZ4vIvoqADDqp9GjiTrI2gIchxhIxqiZ4fQs83wi1nlV6
 XW5QMpxHylIOR5+bJJ2uOvw/1Y9D94KKBPd1jIe3qGgD3OWO7aWBt/xkxr2O4qa3gPqyOc1
 VbIkSJqzjmsF4So/hXTLa+tNiffM+1c=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 33659844F0
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:39:57 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575207;
	b=qCP50pPK0LLlGRobqZG6UpJX4h6KqK2PC6S17ktxFKtASbsDbClNTHd5VwCibCyiI4lRt1
	pVjypBO38cKXrsdPwJ+YgfGbxMaDJ/EVJOhyliD2lD4UumWCjC5+zbpQg2MWHE0hR4/ug7
	rdrUErWSJtCndGi5E7DslF0ZoJB2JBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PBnTA1vwPADI3loeObcsF4BI0/x9w2Xl8UGIHxXE9Eo=;
	b=E0d16SIUkkPUcTyNI02tBKrC2aWrIWFuO7xIDM+qEqh78KZtBduacLBR9qrf1o63mQ+QND
	MQEjJb1qRU+DnrZ8vb4zcS91jjM0RVEqdw/Lfs9EIBcswpZ6WlAlLEH1Jo4vJTmaLrRNqj
	BVZGIQYNSBMcU36pOmwfNTb9fk4Rld4=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=klYzMBws;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300Fa272FfF8092F7DFc00a5aa0Eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 28CD8FA0B2;
	Sun, 06 Dec 2026 17:39:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PBnTA1vwPADI3loeObcsF4BI0/x9w2Xl8UGIHxXE9Eo=;
	b=klYzMBwsiwgzbY5tMcgXHC9gOA4X1YBKa8T+ZSNYdVGedW9tOVqmFyx48lfnevqq4u8IH4
	kWP6nF+5giRK/JuxfNenXa8KdNn3Tg4Ff8RoU9wa6ERX7Hoow2OSrvQcK1E803EwC95CfD
	JS90Gs/SIYE237JMjDV8nTB287WGMUvM2hhea3qya+bZ1PhcWfgb0g+9B0De0TVlVceg8e
	L89q9jeWC7NmLEv4vKD7as0jrPYQbHIwhDd8IpiiWzn1o1I9c/gDNz0hIra8pIHw3u3TeB
	hBXBSbEhRPbwTdG1aAfwNqmxVarAA00sxL2wz0VpAjVBufbbDDHypxMXKBWoCg==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 01/15] Revert "batman-adv: tt: drop ADD+DEL events of
 never announced clients"
Date: Sun,  6 Dec 2026 17:39:40 +0100
Message-ID: <20261206163954.1957972-2-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 34I3FIVHST3N4HTWGD7LKQQGS3BMJFAN
X-Message-ID-Hash: 34I3FIVHST3N4HTWGD7LKQQGS3BMJFAN
X-MailFrom: sw@simonwunderlich.de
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/34I3FIVHST3N4HTWGD7LKQQGS3BMJFAN/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sven Eckelmann <sven@narfation.org>

This reverts commit a859ae9d28de739ad791a5f83482808665d706f9.

The reverted commit assumed that the other nodes never heard about a
client whose initial ADD is still queued. This is wrong for a roamed
client. The previous originator already got a ROAMING_ADV when the local
entry was inserted:

 Node A                                 Node C (previous originator)
 batadv_tt_local_add()
 |-queues the initial ADD of X
 \-batadv_tt_local_add_roam()
   \-batadv_send_roam_adv()
                                        global X->A with
                                        BATADV_TT_CLIENT_ROAM
 batadv_tt_local_remove()
 \-batadv_tt_local_remove_entry()
   |-sets BATADV_TT_CLIENT_ROAM
   | (only when roaming)
   \-batadv_tt_local_set_pending()
     Initial ADD is cancelled.
     Entry is unhashed right away.
     No DEL is announced.

Cancelling the ADD has two effects for such a client:

* The BATADV_TT_CLIENT_ROAM mark of the local entry is lost together
  with the entry. batadv_tt_local_client_is_roaming() no longer finds
  it. batadv_check_unicast_ttvn() then delivers unicast packets for the
  client locally instead of rerouting them until the next commit.

* Node C never receives a DEL for X. If X->A on C still carries
  BATADV_TT_CLIENT_ROAM, the stale global entry is only removed after
  BATADV_TT_CLIENT_ROAM_TIMEOUT (600 seconds).

Avoiding this requires a lot more special corner case handling and still
doesn't completely solve the problem. The minimal TVLV TT changelist space
benefits of a cancelled ADD+DEL is by far outweighted by the additional
work required and the potential desync between the nodes.

A DEL should therefore only replace an ADD but not drop the announcements
of both operations.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-1-sw%40simonwunderlich.de?part=15
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 119 +++++++----------------------
 net/batman-adv/types.h             |   7 --
 2 files changed, 26 insertions(+), 100 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index c17cfee6ff84..998c7f285e1d 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -651,20 +651,13 @@ static u16 batadv_tt_flags_get(struct batadv_tt_common_entry *common)
 }
 
 /**
- * batadv_tt_local_event() - store a local TT event (ADD/DEL) with given flags
+ * __batadv_tt_local_event() - store a local TT event (ADD/DEL) with given flags
  * @bat_priv: the bat priv with all the mesh interface information
  * @common: the TT entry involved in the event
  * @flags: flags of the TT entry combined with the event flags
- * @initial_add: whether the ADD is the first one of a client which was never
- *  announced to the other nodes
- * @cancelled: set to true if a DEL cancelled the initial ADD of the client and
- *  to false otherwise (optional)
  *
  * Only a single change per client is queued. It describes the latest state of
- * the client and a new event therefore replaces an already queued one. The
- * only exception is a DEL for a client whose initial ADD is still queued. The
- * other nodes don't need to know anything about such a client and the ADD is
- * cancelled instead.
+ * the client and a new event therefore replaces an already queued one.
  *
  * The other nodes only learn about the modification of a local entry through
  * the queued change. The caller must therefore not modify the entry in a way
@@ -676,12 +669,12 @@ static u16 batadv_tt_flags_get(struct batadv_tt_common_entry *common)
  * The caller must hold the flags_lock of @common. The events of an entry are
  * then queued in the same order in which its flags were modified.
  *
- * Return: true if the event was stored (or cancelled a queued ADD), false if
- * the memory for it could not be allocated.
+ * Return: true if the event was stored, false if the memory for it could not
+ * be allocated.
  */
-static bool batadv_tt_local_event(struct batadv_priv *bat_priv,
-				  const struct batadv_tt_common_entry *common,
-				  u8 flags, bool initial_add, bool *cancelled)
+static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
+				    const struct batadv_tt_common_entry *common,
+				    u8 flags)
 	__must_hold(&common->flags_lock)
 {
 	struct batadv_tt_change_node *tt_change_node;
@@ -692,9 +685,6 @@ static bool batadv_tt_local_event(struct batadv_priv *bat_priv,
 
 	lockdep_assert_held(&common->flags_lock);
 
-	if (cancelled)
-		*cancelled = false;
-
 	tt_change_node = kmem_cache_alloc(batadv_tt_change_cache, GFP_ATOMIC);
 	if (!tt_change_node)
 		return false;
@@ -714,7 +704,6 @@ static bool batadv_tt_local_event(struct batadv_priv *bat_priv,
 		flags &= ~BATADV_TT_CLIENT_ROAM;
 
 	tt_change_node->change.flags = flags;
-	tt_change_node->initial_add = initial_add && !del_op_requested;
 
 	/* check for ADD+DEL, DEL+ADD, ADD+ADD or DEL+DEL events */
 	spin_lock_bh(&bat_priv->tt.changes_list_lock);
@@ -727,31 +716,12 @@ static bool batadv_tt_local_event(struct batadv_priv *bat_priv,
 		if (entry->change.vid != tt_change_node->change.vid)
 			continue;
 
-		if (del_op_requested && entry->initial_add) {
-			/* ADD+DEL of a client which was never announced (e.g.
-			 * roaming of a client still in the NEW state) have no
-			 * effect and can be removed.
-			 */
-			list_del(&entry->list);
-			kmem_cache_free(batadv_tt_change_cache, entry);
-			changes--;
-			if (cancelled)
-				*cancelled = true;
-		} else {
-			/* the other nodes may know the client with different
-			 * flags. A DEL+ADD must therefore still announce the
-			 * current flags and an ADD+DEL must still remove the
-			 * client. ADD+ADD and DEL+DEL only update the flags.
-			 *
-			 * The queued change keeps its initial_add state. An
-			 * ADD which only updates the flags of a still queued
-			 * initial ADD stays cancellable. But an ADD queued
-			 * after the initial ADD was committed (and before the
-			 * entry left the NEW state) must not become
-			 * cancellable.
-			 */
-			entry->change.flags = flags;
-		}
+		/* the other nodes may know the client with different
+		 * flags. A DEL+ADD must therefore still announce the
+		 * current flags and an ADD+DEL must still remove the
+		 * client. ADD+ADD and DEL+DEL only update the flags
+		 */
+		entry->change.flags = flags;
 
 		kmem_cache_free(batadv_tt_change_cache, tt_change_node);
 		goto update_changes;
@@ -1093,10 +1063,6 @@ batadv_tt_local_refresh_needed(struct batadv_tt_local_entry *tt_local,
  * updated. An ADD event is queued when @announce is set, the pending removal
  * was cancelled or a flag announced to the other nodes was modified.
  *
- * @announce is only set for an entry which is just being inserted. Its ADD is
- * therefore the initial ADD of a client which was never announced to the other
- * nodes.
- *
  * The entry is left untouched when the ADD event could not be queued. The
  * other nodes would otherwise never be informed about the new state. An already
  * hashed entry is simply refreshed again when the next packet of the client is
@@ -1117,7 +1083,6 @@ batadv_tt_local_refresh_locked(struct batadv_priv *bat_priv,
 {
 	struct batadv_tt_common_entry *common = &tt_local->common;
 	struct batadv_hashtable *hash = bat_priv->tt.local_hash;
-	bool initial_add = announce;
 	bool readded = false;
 	bool roamed = false;
 	u8 remote_flags;
@@ -1166,8 +1131,7 @@ batadv_tt_local_refresh_locked(struct batadv_priv *bat_priv,
 		 * without a queued change which commits/announces it
 		 */
 		if (announce &&
-		    !batadv_tt_local_event(bat_priv, common, flags,
-					   initial_add, NULL))
+		    !__batadv_tt_local_event(bat_priv, common, flags))
 			return false;
 
 		common->flags = flags;
@@ -1919,11 +1883,6 @@ static void batadv_tt_local_unhash(struct batadv_priv *bat_priv,
  * retry it. Such an entry is marked as del_unqueued instead. It stays in the
  * local table until batadv_tt_local_purge_list() was able to queue its DEL.
  *
- * A client whose initial ADD is still queued was never announced to the other
- * nodes. Its DEL cancels the ADD and the entry is removed from the local table
- * right away. The caller has to drop the hash reference of the entry after it
- * released the flags_lock.
- *
  * The caller must hold the flags_lock of @tt_local_entry and must not have
  * released it since it checked that the entry has to be removed. Both the
  * queue-then-mark order and this single flags_lock section are required.
@@ -1932,11 +1891,8 @@ static void batadv_tt_local_unhash(struct batadv_priv *bat_priv,
  * must have ensured that the entry is still part of the local table. A DEL for
  * an entry which was already purged could otherwise cancel the ADD of a new
  * entry for the same client.
- *
- * Return: true if the entry was removed from the local table instead of being
- * marked as pending, false otherwise.
  */
-static bool
+static void
 batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
 			    struct batadv_tt_local_entry *tt_local_entry,
 			    u16 flags, const char *message)
@@ -1944,7 +1900,6 @@ batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
 {
 	struct batadv_tt_common_entry *common = &tt_local_entry->common;
 	struct batadv_hashtable *hash = bat_priv->tt.local_hash;
-	bool cancelled;
 	bool queued;
 	u32 i;
 
@@ -1952,13 +1907,8 @@ batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
 	lockdep_assert_held(&hash->list_locks[i]);
 	lockdep_assert_held(&common->flags_lock);
 
-	queued = batadv_tt_local_event(bat_priv, common, common->flags | flags,
-				       false, &cancelled);
-	if (cancelled) {
-		/* the entry was never announced */
-		batadv_tt_local_unhash(bat_priv, tt_local_entry, message);
-		return true;
-	}
+	queued = __batadv_tt_local_event(bat_priv, common,
+					 common->flags | flags);
 
 	/* a failed attempt must not hide the still queued DEL of an already
 	 * pending entry
@@ -1974,8 +1924,6 @@ batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
 		   "Local tt entry (%pM, vid: %d) pending to be removed: %s\n",
 		   tt_local_entry->common.key.addr,
 		   batadv_print_vid(tt_local_entry->common.key.vid), message);
-
-	return false;
 }
 
 /**
@@ -1992,9 +1940,6 @@ batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
  * also applies to an entry which still carries BATADV_TT_CLIENT_NEW because its
  * ADD might already have been taken for the next ttvn.
  *
- * Only an entry whose initial ADD is still queued is removed from the local
- * table immediately. Nothing was announced about it to the other nodes.
- *
  * An entry which was already removed from the local table after it was looked
  * up is ignored and BATADV_NO_FLAGS is stored in @curr_flags.
  *
@@ -2011,7 +1956,6 @@ batadv_tt_local_remove_entry(struct batadv_priv *bat_priv,
 	spinlock_t *list_lock; /* protects write access to the hash lists */
 	struct batadv_tt_common_entry *common = &tt_local_entry->common;
 	struct batadv_hashtable *hash = bat_priv->tt.local_hash;
-	bool unhashed = false;
 	u16 flags;
 	u32 i;
 
@@ -2040,15 +1984,11 @@ batadv_tt_local_remove_entry(struct batadv_priv *bat_priv,
 		if (roaming)
 			flags |= BATADV_TT_CLIENT_ROAM;
 
-		unhashed = batadv_tt_local_set_pending(bat_priv, tt_local_entry,
-						       flags, message);
+		batadv_tt_local_set_pending(bat_priv, tt_local_entry, flags,
+					    message);
 	}
 
 	spin_unlock_bh(list_lock);
-
-	/* drop reference of removed hash entry */
-	if (unhashed)
-		batadv_tt_local_entry_put(tt_local_entry);
 }
 
 /**
@@ -2097,8 +2037,6 @@ static void batadv_tt_local_purge_list(struct batadv_priv *bat_priv,
 
 	hlist_for_each_entry_safe(tt_common_entry, node_tmp, head,
 				  hash_entry) {
-		bool unhashed = false;
-
 		tt_local_entry = container_of(tt_common_entry,
 					      struct batadv_tt_local_entry,
 					      common);
@@ -2108,10 +2046,10 @@ static void batadv_tt_local_purge_list(struct batadv_priv *bat_priv,
 			if (tt_local_entry->common.flags & BATADV_TT_CLIENT_PENDING) {
 				/* but its removal must still be announced */
 				if (tt_local_entry->del_unqueued)
-					unhashed = batadv_tt_local_set_pending(bat_priv,
-									       tt_local_entry,
-									       BATADV_TT_CLIENT_DEL,
-									       "requeued");
+					batadv_tt_local_set_pending(bat_priv,
+								    tt_local_entry,
+								    BATADV_TT_CLIENT_DEL,
+								    "requeued");
 				break;
 			}
 
@@ -2122,15 +2060,10 @@ static void batadv_tt_local_purge_list(struct batadv_priv *bat_priv,
 						  timeout))
 				break;
 
-			unhashed = batadv_tt_local_set_pending(bat_priv,
-							       tt_local_entry,
-							       BATADV_TT_CLIENT_DEL,
-							       "timed out");
+			batadv_tt_local_set_pending(bat_priv, tt_local_entry,
+						    BATADV_TT_CLIENT_DEL,
+						    "timed out");
 		}
-
-		/* drop reference of removed hash entry */
-		if (unhashed)
-			batadv_tt_local_entry_put(tt_local_entry);
 	}
 }
 
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index 0a2db6583c11..d443143f190b 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -2005,13 +2005,6 @@ struct batadv_tt_change_node {
 
 	/** @change: holds the actual translation table diff data */
 	struct batadv_tvlv_tt_change change;
-
-	/**
-	 * @initial_add: the change is the initial ADD of a client which was
-	 *  never announced to the other nodes. A DEL of this client cancels
-	 *  the change instead of being queued
-	 */
-	bool initial_add:1;
 };
 
 /**
-- 
2.47.3

