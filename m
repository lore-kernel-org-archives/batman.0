Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599F9606A329
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 17:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=GPuLyh7X
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id E014D844F1
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 18:57:13 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795975033;
 b=cFyMHAeFcuGRBVINV6vMm0r6lmcDF72UWn8xzN8Bqyy1NwiQrAQVcx71Vl9cJmaFdy0tC
 uSc5flURfueX0E7vGzzvlfF3AuEEy8X+2Kq404NLqwcnteZ/fIoLC1rIXj0EpOrFbviRss1
 tmlX4zmPTyF354xWrrsSPY2uXRfpb2I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795975033; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=QmabjCsc+wWYAIFj4lESO0prUGwfil096Apo6t3O0zM=;
 b=fQ1HgPS4evBHIyAdD8R3UVa0Hl0LVrbbt43VmqSWxoxow0MiBdvLqa64BephSrQvQluzm
 dbiRFAltBTcmL6B3rweLgI3iFCN4ysOcyn1zMoJkM6jmNrKsYVWDU0AI3OigYq/UoL4tOhx
 iHp2b/rSC0vHQatUuJx105TGjp3KEjE=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 2A96B84220
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 18:56:29 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795974999;
	b=qHYaAKiUcamsh2dhS16SWoOE8cM1MoBlvoapHXBAb/iwheaemTvr3EWognkip+/6Lf6tat
	AoC7G04e//0YI+sq2MsL/+NfMv23GG+2v/yOTrr21PIbNxUjbLAVfW+rcW7JsdIbhUPnzP
	dIPk5I+gxIZSjawwcg7owmG4oclXz3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795974999;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QmabjCsc+wWYAIFj4lESO0prUGwfil096Apo6t3O0zM=;
	b=Yyqg3K0uPB4jVo4rzngDDcEZdKky9rdGiXIpLle2zu2yd3TrE0K3bFpwtb2Wnn+dMBamxm
	V0FW6vss4tEaypqBciBCs8d0J3BKHr0ZF+iEuCPauGtnVPW/BuyWmat/PiLfw9a90AYrg+
	3UPZc1Rv3+QOS2W+fFgzurOFcDz7iFU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=GPuLyh7X;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id C6D8D204D3;
	Sun, 29 Nov 2026 17:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795974988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QmabjCsc+wWYAIFj4lESO0prUGwfil096Apo6t3O0zM=;
	b=GPuLyh7XDYQdWrUeya1vx+qWaJWn4F8XjG1jCQ4M97MMsFrQa2QsHZoHYEvDq/cOHeIERG
	totlshxQFUjllrHTBXd7SPuQzQb/OcWCsnptkLJ1s4An4yYLVUqBIswwpRliwmFt5B1WC8
	bufV5f+oOOoVjhtOYZdb3DDQFrsY6e0=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 29 Nov 2026 18:56:23 +0100
Subject: [PATCH batadv 1/2] batman-adv: tt: tighten over-explaining
 kernel-doc and comments
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-kdoc-less-rumbabbeln-v1-1-df77471e3c34@narfation.org>
References: <20261129-kdoc-less-rumbabbeln-v1-0-df77471e3c34@narfation.org>
In-Reply-To: <20261129-kdoc-less-rumbabbeln-v1-0-df77471e3c34@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7264; i=sven@narfation.org;
 h=from:subject:message-id; bh=qU5wqnfcKy1Ipu+7TduoRK8/whdA2tQ+h/1ngGVg+9g=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNk86e7S1q0VDKtZb/OnvAt+WbG6481fTme2R7lJE+c+6
 hBNOprYUcrCIMbFICumyLLnSv75zexv5T9P+3gUZg4rE8gQBi5OAZjIljuMDCtqOL8dPdaatPQl
 06rWfSbzTpsbXQpnCl+0OPXRvNasdgZGhnm9iQ+3SkXduc4nzb217vgvlhz+IwqVeVzvNrEd7Uj
 JYgMA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: T6YWN7WKMJOJKPVDVC3BJULMEMTW6IHW
X-Message-ID-Hash: T6YWN7WKMJOJKPVDVC3BJULMEMTW6IHW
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/T6YWN7WKMJOJKPVDVC3BJULMEMTW6IHW/>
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

Some kernel-doc descriptions and one comment of the translation table
repeat the summary line or list the steps of the function body. Others
duplicate reasoning which is already given next to the code or in the
kernel-doc of the called helper.

Drop these parts. The locking rules, the race descriptions and the
information for the caller are kept.

The description of batadv_tt_local_reserve() also said that the reservation
is dropped again when the table doesn't fit. But the counters are never
modified in this case.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 48 ++++++++++++--------------------------
 1 file changed, 15 insertions(+), 33 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index e08bf88b..cb16382f 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -338,10 +338,8 @@ static int batadv_tt_local_transmit_size_max(struct batadv_priv *bat_priv)
  * @num_entries: number of local TT entries to reserve
  * @table_size: stores the resulting worst case table size in bytes
  *
- * Add the requested number of VLANs and local TT entries to the reservation
- * counters and check whether the local translation table would then still fit
- * in a single full table response. The reservation is dropped again when it
- * would not.
+ * The reservation is only granted when the local translation table still fits
+ * in a single full table response.
  *
  * The reservation has to happen before the related object is allocated. This
  * way two parallel allocations cannot both observe enough room for themselves
@@ -1258,11 +1256,8 @@ batadv_tt_local_refresh_locked(struct batadv_priv *bat_priv,
  *  any)
  * @roamed_back: set to true when the client returned to its original location
  *
- * See batadv_tt_local_refresh_locked() for the actual refresh. The hash bucket
- * list_lock is only taken when the entry has to be modified or announced.
- *
- * An entry whose modification could not be announced stays in its previous
- * state. The refresh is then retried with the next packet of the client.
+ * The hash bucket list_lock is only taken when the entry has to be modified or
+ * announced.
  *
  * Return: 0 if the entry was refreshed, -ENOENT if the entry is no longer part
  * of the local table, -ENOMEM if the required ADD event could not be queued.
@@ -1416,10 +1411,8 @@ bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
 			tt_local = NULL;
 		} else if (err) {
 			/* The entry is still in its previous state (e.g.
-			 * pending to be removed). The caller must not treat
-			 * the client as added and the roaming is handled
-			 * together with the refresh which is retried with the
-			 * next packet of the client.
+			 * pending to be removed). The refresh and the roaming
+			 * are retried with the next packet of the client.
 			 */
 			goto out;
 		}
@@ -2214,9 +2207,6 @@ static void batadv_tt_local_purge(struct batadv_priv *bat_priv,
 /**
  * batadv_tt_local_table_free() - release the local translation table
  * @bat_priv: the bat priv with all the mesh interface information
- *
- * Drop every entry of the local TT hash, free their references and finally
- * release the hashtable itself.
  */
 static void batadv_tt_local_table_free(struct batadv_priv *bat_priv)
 {
@@ -2281,8 +2271,6 @@ static int batadv_tt_global_init(struct batadv_priv *bat_priv)
 /**
  * batadv_tt_changes_list_free() - drop all pending local TT changes
  * @bat_priv: the bat priv with all the mesh interface information
- *
- * Discard every queued local TT change and reset the pending change counter.
  */
 static void batadv_tt_changes_list_free(struct batadv_priv *bat_priv)
 {
@@ -3258,8 +3246,7 @@ static bool batadv_tt_global_to_purge(struct batadv_tt_global_entry *tt_global,
  * batadv_tt_global_purge() - purge expired global translation table entries
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Iterate over the global translation table and drop every entry that the
- * roaming or temporary timer has expired for.
+ * An entry is expired when its roaming or temporary timer has elapsed.
  */
 static void batadv_tt_global_purge(struct batadv_priv *bat_priv)
 {
@@ -3303,9 +3290,6 @@ static void batadv_tt_global_purge(struct batadv_priv *bat_priv)
 /**
  * batadv_tt_global_table_free() - release the global translation table
  * @bat_priv: the bat priv with all the mesh interface information
- *
- * Drop every entry of the global TT hash, free their references and finally
- * release the hashtable itself.
  */
 static void batadv_tt_global_table_free(struct batadv_priv *bat_priv)
 {
@@ -4338,9 +4322,8 @@ static bool batadv_send_tt_response(struct batadv_priv *bat_priv,
  * @tt_num_changes: number of entries in @tt_change
  * @ttvn: TTVN of @orig_node corresponding to @tt_change
  *
- * Walk @tt_change and add/remove the announced clients in the global TT.
- * Abort early without marking the @orig_node TT as initialized if adding
- * an entry fails, so that the next TT request can re-sync the full table.
+ * The TT of @orig_node is not marked as initialized when adding an entry
+ * fails. The next TT request can then re-sync the full table.
  */
 static void _batadv_tt_update_changes(struct batadv_priv *bat_priv,
 				      struct batadv_orig_node *orig_node,
@@ -4789,10 +4772,9 @@ batadv_tt_local_unhash_pending(struct batadv_priv *bat_priv,
  * refresh and removal. The client of a committed DEL can therefore be detected
  * again after the change set was taken. Its entry is then no longer
  * BATADV_TT_CLIENT_PENDING or it was marked for removal again without a queued
- * DEL (del_unqueued). Such an entry must stay hashed because its ADD is queued
- * for a later ttvn. But the other nodes remove the client with the new ttvn.
- * The entry is therefore brought back into the BATADV_TT_CLIENT_NEW state and
- * is not counted as part of the local table until its ADD is committed.
+ * DEL (&batadv_tt_local_entry.del_unqueued). Such an entry stays hashed for its
+ * ADD which is queued for a later ttvn. It is brought back into the
+ * %BATADV_TT_CLIENT_NEW state.
  *
  * The caller must hold tt->commit_lock. It is the one which took @change from
  * the queued changes of the new ttvn.
@@ -4881,9 +4863,9 @@ batadv_tt_local_commit_change(struct batadv_priv *bat_priv,
  *  clients
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Iterate over the local TT and physically remove every entry that has been
- * marked as BATADV_TT_CLIENT_PENDING and whose DEL was queued. An entry which
- * still waits for its DEL (del_unqueued) stays in the local table.
+ * Only an entry which is marked as %BATADV_TT_CLIENT_PENDING and whose DEL was
+ * queued is removed. An entry which still waits for its DEL
+ * (&batadv_tt_local_entry.del_unqueued) stays in the local table.
  *
  * The caller must hold tt->commit_lock and has to commit the queued changes
  * right away. The DEL of each removed entry is still queued because no commit

-- 
2.47.3

