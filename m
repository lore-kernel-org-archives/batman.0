Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664E5606A329
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 16:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=qGocTuLd
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id F1D8F8482C
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 17:30:12 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797179412;
 b=F79EeQghaGsTmx79iWzInHwCvbuCV+TCAm+36j0XKF1xV30wnfWNSusV3NSxc3yrnJeOF
 8ZZRLNXqLpDV6nlUlH4dW/PwATVEV+NN4/2jME4QGsnzsRGGlsouOC2LBGWuQ9eF/3Jg30u
 i7so2Adq5FSearPWzftxKetTb6aWcaY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797179412; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=37O3P8RwKxCAS2udxRoKvhnmCiTkmZNJWJhynNb70wM=;
 b=iKu2XOmgrjVW/u4NVWy5q+Nw796GjvoQKka5G5/5v/oGoUsnBX5miItqmmYUxAVY+ekVQ
 vwd+AR39tkgIDEAAlFXdeJyH1zMzDodfV6zwGMd3hD3nHBuqvmUKOgOrxYRxDwbUxKGQQ+i
 7KaCB96/CXgVJZcxiomTX+OF9Kk9r54=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id AB353800C4
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 13 Dec 2026 17:29:46 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797179396;
	b=BscHNHZPqESyoOe0Xrv36s80kimC4fFGZ+/I6f9rted6DuhSK5fL2H/888eBEnzvD1kygf
	kt0O8uS4l+ROgcNr/e4o/ISEdbw3PUolEGh+/47IcvzfXTwAnCmGLqxzwCwsy+jien8Ow2
	cQeTrX1ZUB1GsY4qbEkeOUeR8lM8Y7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797179396;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=37O3P8RwKxCAS2udxRoKvhnmCiTkmZNJWJhynNb70wM=;
	b=oRtUMmFH6YASQS/8IOgi3tNmdknJ0PevIyNyNYONudRVQF3w1cQMxwf/LAgHk0NOn+DDTS
	bMdt8UCRFU2xaTF9h1Ir5fCqgvG8nh3CcZl99UPou83O3T6Z7VZkzpBSixsttrwpn2xmRH
	nQlYp0uAp7cfktEDaSMvY67Av/atcoM=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=qGocTuLd;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id A91D71FFB5;
	Sun, 13 Dec 2026 16:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797179384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=37O3P8RwKxCAS2udxRoKvhnmCiTkmZNJWJhynNb70wM=;
	b=qGocTuLdz0SjZuOdJj05D+3fpq7cbmaE5fW94dMXFVW16u+qW+xXaC1NXP6sbbod0V2zd+
	Oi/K6PTjqMcJ+X/Je0Z3G5AhVc2/fpTqWJjew721yi3a61UHBH/Phhn5sAvyCi1U6YSiwr
	VfBNYkeEbleyvrb5sCIW5fZpreQ5cJs=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 13 Dec 2026 17:29:30 +0100
Subject: [PATCH batadv] batman-adv: tt: avoid inconsistent TT response for
 other node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-lock-other_tt_response-v1-1-4c6a1440d852@narfation.org>
X-B4-Tracking: v=1; b=H4sIAOnHHmsC/yWMQQrDIBAAvxL2XEEN9dCvlBLUrMm2RYO7CYWQv
 9c2xxmY2YGxEjLcuh0qbsRUcgNz6SDOPk+oaGwMVltnrOnVu8SXKjJjHUSGiryUzKh0Qhdsf9U
 xOWjxUjHR5z++Q/Dixw0ep+c1PDHK7wrH8QVMVbGjggAAAA==
X-Change-ID: 20261213-lock-other_tt_response-0fe6b2350cf6
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3849; i=sven@narfation.org;
 h=from:subject:message-id; bh=lAL9y+RUcbqhYQKKObk4QUCmg8FIgL8cp3Lo0I268FQ=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlyx7+2XjF9/iH+mXHq54jTTumBzOZePeuSFUI9b0V3z
 U2apbK2o5SFQYyLQVZMkWXPlfzzm9nfyn+e9vEozBxWJpAhDFycAjCRpI+MDKvXdVy32d20Qn1V
 cSEfO7syL8NaM92/Mxa/6/IWff9flIWR4UG4d4J3nabP4W7DnuXef9PNVV4/qlWd7+RoW1o5peY
 pGwA=
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: CHG5FFWGA3P5LKU7QT6BD25IMFEV5XGY
X-Message-ID-Hash: CHG5FFWGA3P5LKU7QT6BD25IMFEV5XGY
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/CHG5FFWGA3P5LKU7QT6BD25IMFEV5XGY/>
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

An intermediate node can answer a TT request on behalf of the requested
originator. It checks the TTVN and the CRCs of its copy of the
originator's global TT and then builds the response from it. This
happens without the tt_lock of the originator. An OGM or a TT response
of this originator can update the global TT in the meantime:

 CPU0 (TT request)                      CPU1 (OGM)
 batadv_send_other_tt_response()
 |-last_ttvn == req_ttvn (N)
 |-batadv_tt_global_check_crc()
 |                                      batadv_tt_update_orig()
 |                                      |-batadv_tt_update_changes()
 |                                      | tt_buff and last_ttvn are
 |                                      | now from TTVN N+1
 |                                      \-batadv_tt_global_update_crc()
 |-batadv_tt_prepare_tvlv_global_data()
 | copies the VLAN CRCs of TTVN N+1
 |-copies tt_buff of TTVN N+1
 \-stamps the response with TTVN N

The requester applies this response without a CRC check. Its global TT
then no longer matches the TTVN. It stays out of sync until a later CRC
mismatch triggers a new TT request.

The full table response is affected in the same way. It can contain a
partially replaced table when a full table response for the originator
is applied in parallel.

Hold the tt_lock of the originator from the TTVN check until the
response is built. batadv_send_my_tt_response() does the same with the
commit_lock for the local TT.

Fixes: cea194d90b11 ("batman-adv: improved client announcement mechanism")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-362d6705-c1c4-49ea-aba0-83644538c82e
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 30fd5d21..1a140056 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -4059,6 +4059,8 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 	if (!res_dst_orig_node)
 		goto out;
 
+	spin_lock_bh(&req_dst_orig_node->tt_lock);
+
 	orig_ttvn = READ_ONCE(req_dst_orig_node->last_ttvn);
 	req_ttvn = tt_data->ttvn;
 
@@ -4066,7 +4068,7 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 	if (orig_ttvn != req_ttvn ||
 	    !batadv_tt_global_check_crc(req_dst_orig_node, tt_data->vlan_data,
 					ntohs(tt_data->num_vlan)))
-		goto out;
+		goto unlock_tt;
 
 	/* If the full table has been explicitly requested */
 	if (tt_data->flags & BATADV_TT_FULL_TABLE ||
@@ -4103,7 +4105,7 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 							      &tt_change,
 							      &tt_len);
 		if (!tt_len)
-			goto out;
+			goto unlock_tt;
 
 		/* fill the rest of the tvlv with the real TT entries */
 		tvlv_len -= batadv_tt_tvlv_generate(bat_priv,
@@ -4113,6 +4115,8 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 						    req_dst_orig_node);
 	}
 
+	spin_unlock_bh(&req_dst_orig_node->tt_lock);
+
 	/* Don't send the response if it exceeds the maximum TT response size */
 	tt_len = sizeof(struct batadv_unicast_tvlv_packet);
 	tt_len += sizeof(struct batadv_tvlv_hdr);
@@ -4146,6 +4150,8 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 
 unlock:
 	spin_unlock_bh(&req_dst_orig_node->tt_buff_lock);
+unlock_tt:
+	spin_unlock_bh(&req_dst_orig_node->tt_lock);
 
 out:
 	batadv_orig_node_put(res_dst_orig_node);

---
base-commit: 1340213119cf98213bd82e6f57cce6786de6cc26
change-id: 20261213-lock-other_tt_response-0fe6b2350cf6

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

