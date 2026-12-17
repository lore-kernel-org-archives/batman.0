Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95DB606A323
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 12:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=j4un9Uwu
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 820BB817A0
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 13:23:10 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797510190;
 b=xO88rLowH5YysmyLbL63saWCBTWiXNOuMCnTqVcmgwwOI3BbZCgIwSPxhdK5v9RZEm+Dq
 ++q0TcpdH+cFXKAeERJJUA3n8NbZA//DLzf9YM2Bb4ljpFWSReo/HDNj9JIuxa48SU26cKi
 WVCziPy6B4Ki4V2HKeIM+OqY9bHRhhE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797510190; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=4Ev6j5Ci2CfDKtOKXJm8om9+4UiI00ovd76ehTw9H+8=;
 b=HvysN1ytdFclaMJ21TcyEHD1q/sVOZ2WTCt7abWh4Fh7ra5UALqpO+OqXL8stO62rASYx
 fAyq9p8wGna6bcQoRThg4BhLjjR4JkXFQU2YPY0QMg26dDcoUu5/NjDWBk9ZTvN1SAOrax5
 L5XOpqB5SSoBum30/LlwDcSMhm5euy0=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 17D5284938
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 13:20:24 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797510034;
	b=FH6ORHjlSJr7p76c/32aYMNZz5kJScYIlL0stGBCXwwXnop9DgyU4DKxPZjw/C9PsXplqI
	g4QTW4a9DEOrlorMgifiUSHuOSVznVc4Ne+MAbnjtyCl8gx8B2B4/BM5pAYaBmHMasQ5HK
	pEFvu2Dy67GW1e2k5Yj1iA0UxHBbzvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797510034;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Ev6j5Ci2CfDKtOKXJm8om9+4UiI00ovd76ehTw9H+8=;
	b=aXo52HhxbCMKwmf49o1Yju0x3+Na/qtc6qfA+rFjyaOMyxwIA9mlzdHedJjOkpW+7otcov
	eauwe40fpmt2WXrWt+ibOGvZKZ1GarAeFjublu2ucc8pzLtnTrGftsdeNjvy88bSj+5I1Q
	Tuhap82HCB6nyXDKSCw55KdzddwS/F4=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=j4un9Uwu;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 97444200C5;
	Thu, 17 Dec 2026 12:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797510023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4Ev6j5Ci2CfDKtOKXJm8om9+4UiI00ovd76ehTw9H+8=;
	b=j4un9Uwu5SEAB7u9btkCLLDT6PN/uH9OJm8iGF+6mxni91LSvopympJuuxlDjG6eG2mVM5
	xiKDAMqmV1efMR/nMTc9IyoZbW+DyLprycDqdiELrfNAn//o4c65P+C0T5sY1MeqjU2ZXl
	7Rkx04wMJYbhk7dHXrUEoI0GKfpdYUg=
From: Sven Eckelmann <sven@narfation.org>
Date: Thu, 17 Dec 2026 13:19:36 +0100
Subject: [PATCH batadv v2 6/6] batman-adv: tt: limit kept changes by the TT
 response size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261217-tt-fallback-overfull-tvlv-v2-6-dc0e7e9f1e51@narfation.org>
References: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
In-Reply-To: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4874; i=sven@narfation.org;
 h=from:subject:message-id; bh=t7PnelFiC8us3PsrhG7CtTwM0NWBKq5R4Ys8xyC0Vfg=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnKl0NkT6T+NN/vWLa2YfaCa51fp5ZyTLtYtEfj8J9Nf
 1M7iuNYO0pZGMS4GGTFFFn2XMk/v5n9rfznaR+PwsxhZQIZwsDFKQATOXWG4Z/agk9rSp5sZm0V
 qp7wK5z7YHWvbDnXjFfCq6t2ai1U4Fdn+F9xJPPIr9OWR46c07gqNvN7195Go6V/1v2+52Hh+s3
 l7VYGAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: OWH4UGVH4RCTVGB7QPIPTP3XQONA4DBP
X-Message-ID-Hash: OWH4UGVH4RCTVGB7QPIPTP3XQONA4DBP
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/OWH4UGVH4RCTVGB7QPIPTP3XQONA4DBP/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

batadv_tt_tvlv_container_update() compares the changes with the MTU of the
mesh interface. The kept changes are sent in a TT response. The mesh MTU is
the wrong limit for them:

- With fragmentation on hard interfaces with a 1500 MTU, the mesh MTU is
  1500 by default. A TT response can carry a TT TVLV of 20136 bytes. But
  changes above 1500 bytes are dropped, and the other nodes have to request
  the full table.
- The mesh MTU ignores the unicast TVLV header, the TVLV header, the TT
  data header and the VLAN headers. Changes which pass it can still be too
  large for a TT response. They are kept, but only the full table is sent.

Limit the TT TVLV with the changes to what fits in a TT response instead.
Changes which don't fit are dropped right away. A failed allocation of the
TT TVLV with the changes is handled the same way.

The TT container without changes is not limited further. The TTVN and the
CRCs must always be announced.

The mesh MTU check also limited the changes in the OGM. The other nodes
forward the OGM on their own hard interfaces, whose MTUs are unknown.
batadv_tt_ogm_tvlv_max() therefore now limits the OGM to the mesh MTU. The
whole OGM has to fit in it, not only the changes.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 53 ++++++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 16 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index a5319ddd..c5389424 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1647,12 +1647,18 @@ batadv_tt_prepare_tvlv_local_data(struct batadv_priv *bat_priv,
  * can be registered at any time when their feature is built. Their maximum size
  * is therefore always kept free.
  *
+ * The other nodes forward the OGM on their own hard interfaces, whose MTUs are
+ * unknown. The OGM is therefore also limited by the mesh MTU. The mesh MTU is
+ * at most 1500 bytes unless the user raised it.
+ *
  * Return: maximum size of the TT TVLV in an OGM
  */
 static int batadv_tt_ogm_tvlv_max(struct batadv_priv *bat_priv)
 {
+	int mesh_mtu = READ_ONCE(bat_priv->mesh_iface->mtu);
 	int tvlv_max = READ_ONCE(bat_priv->ogm_size_max);
 
+	tvlv_max = min(tvlv_max, mesh_mtu);
 	tvlv_max -= max(sizeof(struct batadv_ogm_packet),
 			sizeof(struct batadv_ogm2_packet));
 	tvlv_max = min_t(int, tvlv_max, U16_MAX);
@@ -1695,37 +1701,52 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 	bool drop_changes = false;
 	size_t tt_extra_len = 0;
 	int tt_change_len = 0;
+	u16 tvlv_len = 0;
 	int tt_diff_len;
-	u16 tvlv_len;
+	int tvlv_max;
 	int ret;
 
 	lockdep_assert_held(&bat_priv->tt.commit_lock);
 
 	tt_diff_len = batadv_tt_len(tt_diff_entries_num);
 
-	/* if we have too many changes for one packet don't send any
-	 * and wait for the tt table request so we can reply with the full
-	 * (fragmented) table.
-	 *
-	 * The local change history should still be cleaned up so the next
-	 * TT round can start again with a clean state.
-	 */
-	if (tt_diff_len > bat_priv->mesh_iface->mtu) {
-		tt_diff_len = 0;
-		tt_diff_entries_num = 0;
-		drop_changes = true;
+	if (tt_diff_entries_num > 0) {
+		tvlv_max = batadv_tt_response_tvlv_max(bat_priv);
+		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv, &tt_data,
+							     &tt_change,
+							     &tt_diff_len,
+							     tvlv_max);
+		if (!tvlv_len) {
+			/* if we have too many changes for one TT response (or
+			 * no memory for them) don't send any and wait for the
+			 * tt table request so we can reply with the full table.
+			 *
+			 * The local change history should still be cleaned up
+			 * so the next TT round can start again with a clean
+			 * state.
+			 */
+			tt_diff_len = 0;
+			tt_diff_entries_num = 0;
+			drop_changes = true;
+		}
 	}
 
-	tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv, &tt_data,
-						     &tt_change, &tt_diff_len,
-						     U16_MAX);
+	/* only the changes have to fit in a TT response. The TTVN and the CRCs
+	 * are announced in any case
+	 */
+	if (!tvlv_len)
+		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv, &tt_data,
+							     &tt_change,
+							     &tt_diff_len,
+							     U16_MAX);
+
 	if (!tvlv_len) {
 		/* the changes are lost and the other nodes have to request the
 		 * full table. Don't answer TT requests for the new TTVN with
 		 * the stale changeset of the previous TTVN. Without changes, the
 		 * TTVN was not incremented and the last changeset is still valid
 		 */
-		if (drop_changes || tt_diff_entries_num > 0) {
+		if (drop_changes) {
 			list_for_each_entry_safe(entry, safe, changes_list,
 						 list) {
 				list_del(&entry->list);

-- 
2.47.3

