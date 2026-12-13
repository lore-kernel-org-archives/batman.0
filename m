Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F724606A31D
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 18:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=I4XhUh9+
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 0A6B184936
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 19:14:04 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797185644;
 b=Fr9/yZ4mAe7aPZL4QqXdZFNENzQKBie5D6+DJK9pthOoqUe0Hb0O8CFCz7x3nq1lwgJ/A
 OdvcKS0JFa2OvS5k7Rz3h7/i9AJc1yxLmeg9hYoZOWdfqKhiKYP7k3rypJRJmst4gecNP+4
 ykmwfyFctJCT59p+fK53gPg9WZg0CHU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797185644; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=n9GZcuFE4YnPLfBB+8J+cCfsKr979H8NUD6tvPhgpxk=;
 b=mOMhP2HTomuhx88CT82ldWh5j/QAqpxbklfgerVSPpCe5XQWQleHLQUIDWlCmhBoh+yqf
 R402kLhhpgA95PNTS6TWZfg6M0fu17OzmNvwwsSE7xXE8vqH/NdRQWlPeeKXrbVSpR5aR1c
 8o/G+VtElVOhDx+82NoVyPutTk6iXq4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id B3C5D8219F
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 13 Dec 2026 19:13:50 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797185630;
	b=cP8shFDmDK0HOLyoA9yYdd2V/XNtxsHbLlUE1j4QZp4tvMErxd9zCHPdQTAD7N8I33S0bb
	zaRO1SRTbzQuhkvReCndXmTm+WboOtgammMWizA5g00WK8oz7RfmvczbLn/S5yryomovjY
	EuZsuVvzPLk92SUQZfW1DAwTJI15p74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797185630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=n9GZcuFE4YnPLfBB+8J+cCfsKr979H8NUD6tvPhgpxk=;
	b=QAtDDXGljSs0XWi959SgBBAeWdxbWHljPO0pvsZYdYY6naVMzbCLFZhTOHsUqUe5zhMp2A
	wSPl0lg11YWEtmSWyYHdNQ4HqMTml8+ZFKbySImLCI+rx2eV2IjovrgDRfgBLVqZD7i7mX
	7/ukQyP5N/ReNk4+cLTz/SKWn4eatkE=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=I4XhUh9+;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id A87501FE2D;
	Sun, 13 Dec 2026 18:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797185629;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=n9GZcuFE4YnPLfBB+8J+cCfsKr979H8NUD6tvPhgpxk=;
	b=I4XhUh9+xxNTfBaNxKJJjDR225fYGACCC3vPXGXhlvDDpwIDP2xNXfljIlFEWhug2WwR7v
	e9iKPopuWEL8LQHoRBtTbZkYoTIdVt8kKCvE3NikrUe41Ewvbb5mZPYw89xGN2paFggEY+
	fdQ+iYN7Lr3nksUkdYgcFhABOCOO6LQ=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 13 Dec 2026 19:13:47 +0100
Subject: [PATCH batadv] batman-adv: bat_v: annotate neigh_ifinfo throughput
 with READ/WRITE_ONCE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261213-bat_v-throughput-read_once-v1-1-489b62e35c96@narfation.org>
X-B4-Tracking: v=1; b=H4sIAFrgHmsC/yXMywrCMBCF4Vcps3bApHjBVxEpk2TajIuk5Eah9
 N2NuvwPnG+HzEk4w2PYIXGTLDH0UKcBrKewMIrrDfqsr0qrEQ2VqWHxKdbFr7VgYnJTDJaRL/e
 bc6MmY2bowJp4lu2HP6H/yDV4/fdczZtt+cpwHB/JjZ76hgAAAA==
X-Change-ID: 20261213-bat_v-throughput-read_once-e587dd32abbf
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5094; i=sven@narfation.org;
 h=from:subject:message-id; bh=pNolMSEYZg3S/JgF8URS04iiIA0wyFTie2hRyT7ugsE=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlyD6L7f0QEzpCq55hxTt/hycMVhWFHRVp6lh6UPs1zU
 DYxk3dfRykLgxgXg6yYIsueK/nnN7O/lf887eNRmDmsTCBDGLg4BWAitnMZGf6ecypeel9M9bp9
 /v/zS1ar52vPUL74Z6bbX6Wo9I2WsacZ/rv06BcuWWSjzLP1ms6hP4KpbXkFJV9vqa14vimQs/5
 8NgMA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: ILXOVFXLJH57GKDOZEJIUBW4G3S7ZFY7
X-Message-ID-Hash: ILXOVFXLJH57GKDOZEJIUBW4G3S7ZFY7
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/ILXOVFXLJH57GKDOZEJIUBW4G3S7ZFY7/>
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

The path throughput of a neighbor is updated by
batadv_v_ogm_metric_update() when an OGM2 is received. No lock protects it.
It is read at the same time without a lock, for example by
batadv_v_neigh_cmp() during a translation table lookup or by the GW
selection.

Use READ_ONCE/WRITE_ONCE for all these accesses. This prevents load and
store tearing and the related KCSAN reports.

batadv_v_neigh_is_sob() also read the throughput of the reference neighbor
twice to calculate one threshold. A concurrent update could then produce a
threshold which matches neither value. Read it only once.

Fixes: 9323158ef9f4 ("batman-adv: OGMv2 - implement originators logic")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4355fb43-c4ae-4196-800e-e61b69b81425
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_v.c     | 18 ++++++++++--------
 net/batman-adv/bat_v_ogm.c |  8 ++++----
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 291a7a13..5f325a6c 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -312,7 +312,7 @@ batadv_v_orig_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
 	if (!n_ifinfo)
 		return 0;
 
-	throughput = n_ifinfo->bat_v.throughput * 100;
+	throughput = READ_ONCE(n_ifinfo->bat_v.throughput) * 100;
 
 	batadv_neigh_ifinfo_put(n_ifinfo);
 
@@ -510,8 +510,8 @@ static int batadv_v_neigh_cmp(struct batadv_neigh_node *neigh1,
 	if (!ifinfo2)
 		goto err_ifinfo2;
 
-	throughput1 = ifinfo1->bat_v.throughput;
-	throughput2 = ifinfo2->bat_v.throughput;
+	throughput1 = READ_ONCE(ifinfo1->bat_v.throughput);
+	throughput2 = READ_ONCE(ifinfo2->bat_v.throughput);
 
 	if (throughput1 > throughput2)
 		ret = 1;
@@ -543,6 +543,7 @@ static bool batadv_v_neigh_is_sob(struct batadv_neigh_node *candidate,
 {
 	struct batadv_neigh_ifinfo *ifinfo_cand;
 	struct batadv_neigh_ifinfo *ifinfo_ref;
+	u32 ref_throughput;
 	bool ret = false;
 	u32 threshold;
 
@@ -554,10 +555,11 @@ static bool batadv_v_neigh_is_sob(struct batadv_neigh_node *candidate,
 	if (!ifinfo_ref)
 		goto err_ifinfo2;
 
-	threshold = ifinfo_ref->bat_v.throughput / 4;
-	threshold = ifinfo_ref->bat_v.throughput - threshold;
+	ref_throughput = READ_ONCE(ifinfo_ref->bat_v.throughput);
+	threshold = ref_throughput / 4;
+	threshold = ref_throughput - threshold;
 
-	ret = ifinfo_cand->bat_v.throughput > threshold;
+	ret = READ_ONCE(ifinfo_cand->bat_v.throughput) > threshold;
 
 	batadv_neigh_ifinfo_put(ifinfo_ref);
 err_ifinfo2:
@@ -606,7 +608,7 @@ static int batadv_v_gw_throughput_get(struct batadv_gw_node *gw_node, u32 *bw)
 	 * This gives us an approximation of the effective throughput that the
 	 * client can expect via this particular GW node
 	 */
-	*bw = router_ifinfo->bat_v.throughput;
+	*bw = READ_ONCE(router_ifinfo->bat_v.throughput);
 	*bw = min_t(u32, *bw, gw_node->bandwidth_down);
 
 	ret = 0;
@@ -771,7 +773,7 @@ static int batadv_v_gw_dump_entry(struct sk_buff *msg, u32 portid,
 	}
 
 	if (nla_put_u32(msg, BATADV_ATTR_THROUGHPUT,
-			router_ifinfo->bat_v.throughput)) {
+			READ_ONCE(router_ifinfo->bat_v.throughput))) {
 		genlmsg_cancel(msg, hdr);
 		goto out;
 	}
diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index 6e7eadc8..ebcbc7ec 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -592,7 +592,7 @@ static void batadv_v_ogm_forward(struct batadv_priv *bat_priv,
 
 	/* apply forward penalty */
 	ogm_forward = (struct batadv_ogm2_packet *)skb_buff;
-	ogm_forward->throughput = htonl(neigh_ifinfo->bat_v.throughput);
+	ogm_forward->throughput = htonl(READ_ONCE(neigh_ifinfo->bat_v.throughput));
 	ogm_forward->ttl--;
 
 	batadv_dbg(BATADV_DBG_BATMAN, bat_priv,
@@ -677,7 +677,7 @@ static int batadv_v_ogm_metric_update(struct batadv_priv *bat_priv,
 	path_throughput = batadv_v_forward_penalty(bat_priv, if_incoming,
 						   if_outgoing,
 						   ntohl(ogm2->throughput));
-	neigh_ifinfo->bat_v.throughput = path_throughput;
+	WRITE_ONCE(neigh_ifinfo->bat_v.throughput, path_throughput);
 	neigh_ifinfo->bat_v.last_seqno = ntohl(ogm2->seqno);
 	neigh_ifinfo->last_ttl = ogm2->ttl;
 
@@ -743,8 +743,8 @@ static void batadv_v_ogm_route_update(struct batadv_priv *bat_priv,
 		neigh_last_seqno = neigh_ifinfo->bat_v.last_seqno;
 		router_last_seqno = router_ifinfo->bat_v.last_seqno;
 		neigh_seq_diff = neigh_last_seqno - router_last_seqno;
-		router_throughput = router_ifinfo->bat_v.throughput;
-		neigh_throughput = neigh_ifinfo->bat_v.throughput;
+		router_throughput = READ_ONCE(router_ifinfo->bat_v.throughput);
+		neigh_throughput = READ_ONCE(neigh_ifinfo->bat_v.throughput);
 
 		if (neigh_seq_diff < BATADV_OGM_MAX_ORIGDIFF &&
 		    router_throughput >= neigh_throughput)

---
base-commit: 4e4d15692351ed03df83b1f382f679577d7f6ed6
change-id: 20261213-bat_v-throughput-read_once-e587dd32abbf

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

