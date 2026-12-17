Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DE5606A31D
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 12:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=floNCEzZ
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 2DE0F8495A
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 13:22:41 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797510161;
 b=PBm2zT1SVb6W/r+M6cyD9uM9u9ZtUWcrjwO5oV/4DqlIOYGSR/EMcaKCtlCtYcNse+Nu4
 +RzycNQnS5MsPCq289ldzu63n2fM2woiTk/4iUN/eXP8sPtwSFUmFwCc6qOunM50MjLcB9X
 raAKywoH45jNWwpDE5T2GnsdBnL6RdM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797510161; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=wjub1YMhzqmydW9XhtCwnr+xRPrs0Tba5IGHyFZHAzE=;
 b=hSNbvJcF14KFj/Eud5dyz0UYUFdqRyZIjZXRLtstdYoM0ftgECTEUK66Cs8Qo8b5pBKYW
 8KGXeMmrNDqTPhD7I/kreibuYxM9K+WBUPUNK3ms1wXsPgb+O2kLj8wVUVVJ6MU7oqgjeP/
 bfxVZTR5Dif1QR5gnSr4yX1HqqjlEGY=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 35B158495C
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 13:20:13 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797510023;
	b=bNjAnCXvM8J7njx97piVTfhCDgNmO95BciM/ovWc/0zDjXsGeaGS7aZmSSrMlxo8Dk1oI9
	AsDcNP8weNc7rA1Gv5IsIDeU4BzweiZmGCHxZ2WgknDEiA+6i2D0Z0OYJisyRMTUnyT8Fo
	RPAnmUdPaAHKijOuGUhAWDXGTAOz6u4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797510023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wjub1YMhzqmydW9XhtCwnr+xRPrs0Tba5IGHyFZHAzE=;
	b=y6+WR+8hYvotNug7Gt9MxaDD5UZjylJ/XbL7RurasgzraiY4hv94b2p7C9hZBwLrtbWsA2
	x4ByqwXthgMqLde0FO65dX3B3R4ZNnxfXqT4p2an0aDpmrEopfTZSnFX1VuT40TB7DEbD6
	OxKXV/kg2dDRhDJM/Bcp3nMWWCTVAGI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=floNCEzZ;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id A6DEF21DB2;
	Thu, 17 Dec 2026 12:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797510012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wjub1YMhzqmydW9XhtCwnr+xRPrs0Tba5IGHyFZHAzE=;
	b=floNCEzZbdF5eeuIEm6PYMNcQkyeuFAsIzgq/yhUndSHqupjz0R666Rw1H8j8Ysldjtp+7
	amqynS0m8jkpv6Ze445h45kEfZd4wGpS9V0NFf8OsX/cjHfGOf7laCoB8kYNaSqHV/omGa
	JVcTKPRMCgfU4hSjj0QoKSNab2dE3Xg=
From: Sven Eckelmann <sven@narfation.org>
Date: Thu, 17 Dec 2026 13:19:35 +0100
Subject: [PATCH batadv v2 5/6] batman-adv: tt: avoid oversized TT responses
 for local changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261217-tt-fallback-overfull-tvlv-v2-5-dc0e7e9f1e51@narfation.org>
References: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
In-Reply-To: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5156; i=sven@narfation.org;
 h=from:subject:message-id; bh=7Q7sTKtTwdexg18bXNXWLGjr5a/fbnFTD3MqWXzETkA=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnKl0O+r1zGsU3knY7SM6eNFR+Vmnl7s37VSlfumsPC7
 CISZvK2o5SFQYyLQVZMkWXPlfzzm9nfyn+e9vEozBxWJpAhDFycAjCRKd8YGVo/8b00mng9onvy
 2Z9Wm557nDrZ9b5lJ5sgp5PHAcNMiZcMv5jeXlLrTGF6fe/ExOuvBSQOuD+fFK0/pXlCzsaIHV9
 4+ZkA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 6E2D5XKRYS66IZXRJSLZEE6NCKR7GHHQ
X-Message-ID-Hash: 6E2D5XKRYS66IZXRJSLZEE6NCKR7GHHQ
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/6E2D5XKRYS66IZXRJSLZEE6NCKR7GHHQ/>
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

A TT response is a single unicast TVLV packet. It must fit in
batadv_tt_transmit_size_max(). The full table is already limited to it when
local entries are added.

The reservation of the local entries also limits the changes of a TT round
to it. But the limit can shrink. batadv_tt_local_resize_to_mtu() then
queues DELs for entries which were reserved for the old limit.

batadv_tt_tvlv_container_update() only compares the changes with the MTU of
the mesh interface. It ignores the unicast TVLV header, the TVLV header,
the TT data header and the VLAN headers. The kept changeset can therefore
produce a TT response which doesn't fit.

Example with 2 VLANs and a hard interface MTU of 1500. Fragmentation gets
disabled, so packet_size_max drops from 20160 to 1500.
batadv_tt_local_resize_to_mtu() purges e.g. 122 of 243 local entries:

 batadv_tt_tvlv_container_update()
 |-122 changes (1464 bytes) pass the check against the mesh MTU (1468)
 \-changes are kept for TT responses

 batadv_send_my_tt_response()
 |-batadv_tt_prepare_tvlv_local_data()
 | TT TVLV with 2 VLAN headers is 1484 bytes
 \-batadv_tvlv_unicast_send()
   \-batadv_send_skb_to_orig()
     TT response is 1508 bytes > packet_size_max (1500)
     packet is too large for the hard interface

The other nodes keep sending the same TT request. They only resync when the
TTVN changes again.

The limit can also shrink after the changes were kept, e.g. when
fragmentation is disabled. If the local table still fits, no new TT round
replaces the kept changes.

Check the kept changes against the TT response limit before they are sent.
Send the full table when they don't fit or when the allocation of the TT
TVLV with the changes fails.

Fixes: e1bf0c14096f ("batman-adv: tvlv - convert tt data sent within OGMs")
Fixes: 7ea7b4a14275 ("batman-adv: make the TT CRC logic VLAN specific")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ca3ee971-2b2a-44c6-baca-30b9d85f1424
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 45 ++++++++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 6b9f79b7..a5319ddd 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -331,6 +331,23 @@ static int batadv_tt_transmit_size_max(struct batadv_priv *bat_priv)
 	return min(packet_size_max, tvlv_size_max);
 }
 
+/**
+ * batadv_tt_response_tvlv_max() - get the maximum size of the TT TVLV in a TT
+ *  response
+ * @bat_priv: the bat priv with all the mesh interface information
+ *
+ * Return: maximum size of the TT TVLV in a TT response
+ */
+static int batadv_tt_response_tvlv_max(struct batadv_priv *bat_priv)
+{
+	int tvlv_max = batadv_tt_transmit_size_max(bat_priv);
+
+	tvlv_max -= sizeof(struct batadv_unicast_tvlv_packet);
+	tvlv_max -= sizeof(struct batadv_tvlv_hdr);
+
+	return tvlv_max;
+}
+
 /**
  * batadv_tt_local_reserve() - reserve room in the transmittable local table
  * @bat_priv: the bat priv with all the mesh interface information
@@ -4239,6 +4256,7 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 				       struct batadv_tvlv_tt_data *tt_data,
 				       const u8 *req_src)
 {
+	int tvlv_max = batadv_tt_response_tvlv_max(bat_priv);
 	struct batadv_tvlv_tt_data *tvlv_tt_data = NULL;
 	struct batadv_hard_iface *primary_if = NULL;
 	struct batadv_tvlv_tt_change *tt_change;
@@ -4286,19 +4304,28 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv,
 							     &tvlv_tt_data,
 							     &tt_change,
-							     &tt_len, U16_MAX);
-		if (!tt_len || !tvlv_len)
-			goto unlock;
+							     &tt_len, tvlv_max);
 
 		/* Copy the last orig_node's OGM buffer */
-		memcpy(tt_change, bat_priv->tt.last_changeset,
-		       bat_priv->tt.last_changeset_len);
+		if (tvlv_len)
+			memcpy(tt_change, bat_priv->tt.last_changeset,
+			       bat_priv->tt.last_changeset_len);
 		spin_unlock_bh(&bat_priv->tt.last_changeset_lock);
-	} else {
+
+		/* the kept changes might not fit, e.g. because the limit
+		 * shrank (or no memory for them)
+		 */
+		if (!tvlv_len)
+			full_table = true;
+	}
+
+	if (full_table) {
 		req_ttvn = (u8)atomic_read(&bat_priv->tt.vn);
 
 		/* allocate the tvlv, put the tt_data and all the tt_vlan_data
-		 * in the initial part
+		 * in the initial part. batadv_tt_local_reserve() and
+		 * batadv_tt_local_resize_to_mtu() keep the full table within
+		 * the limit
 		 */
 		tt_len = -1;
 		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv,
@@ -4332,10 +4359,6 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 				 req_src, BATADV_TVLV_TT, 1, tvlv_tt_data,
 				 tvlv_len);
 
-	goto out;
-
-unlock:
-	spin_unlock_bh(&bat_priv->tt.last_changeset_lock);
 out:
 	spin_unlock_bh(&bat_priv->tt.commit_lock);
 	batadv_orig_node_put(orig_node);

-- 
2.47.3

