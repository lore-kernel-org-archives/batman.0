Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C9F606A31D
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 17:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=s0TeAtgm
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id D1779848D6
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 18:37:59 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797183479;
 b=azdDVIxK40bTTuo2R5kYj7FZ28jCICd9xi7mplCGKR88K4KnWfCTwMiuTnAsb0XEwhbWB
 HlFE6V3kD3dGhcEGDsg6iok+V2D2L1bFMxby4C6IClgTKR8DeE7v++5OJQj439H3DRkK2xe
 XcxD88xvnbaYyHiosWLITsHFqV/Aujs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797183479; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=3vMf/dQ4yFXAYC4+/DXZFz610RODexOUon9J9617S9U=;
 b=R+uhWTx6AaKteWAU0C5D9hryF5xk5RlTrhQXdqc7vjRCtIc2zngYg9zdOj3A18/QZo7DM
 R6NYZuwIgJdVm2NXgTeBRCS5uUmZFKAdBNYTHLWIvkG5YVYn5DBZIhglHYrIBtXEu3vPFE1
 MHOhqMSVUksrf8BohPhdtqMPVTLXRnE=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id C03F8811A6
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 13 Dec 2026 18:37:35 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797183465;
	b=kJIykkCXl2hic8pQOQq5pO2n9iRPfcBsZAq5DPDjEFHA6HseV2TH27QCFDYBXiSOwr2YRw
	I9/AcCC5iJ6vbHgn2p3sWtahZ2We1VaJGE2I1pD3Io7tw6wvzutzJZFnKqY7o8cyvbiHYm
	gh+hK7pKrEuSTMgnusOe1A3QSU3WLCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797183465;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=3vMf/dQ4yFXAYC4+/DXZFz610RODexOUon9J9617S9U=;
	b=Bm/SGrSjs/5RlQlHsDTgiqmkgIbrP2xYSTsibTfZR9n0PI+cpckCIDEtWjeNfNWK6S7mYe
	RssEmfsa875JMtu7QUczQFuhdj+DNYhgAkDkRpffgtCEaUp+eLoHOIv3FNtcGTmLEdXuR/
	eHfl3iuE3H3+d8TQ7QK1pYsj3VFvQR8=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=s0TeAtgm;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 824F02067E;
	Sun, 13 Dec 2026 17:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797183453;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3vMf/dQ4yFXAYC4+/DXZFz610RODexOUon9J9617S9U=;
	b=s0TeAtgmNFsxZpYQstCAULKfwDyQf5Ovp5n2WfNJdFrSXnW9dHozmVGqYisdYfFmvUE2rn
	FhknXHuopBeNP95rPiriQ39u9w9VfkAfObtLdY/1hexFQcTgd6kijz5rWA9pTa5Kgzw3Wv
	LGaS3l0Py6byktxM8DkKs69WsrsohFs=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 13 Dec 2026 18:37:29 +0100
Subject: [PATCH batadv] batman-adv: bat_v: limit link throughput to avoid
 metric overflows
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261213-bat_v-throughput-overflow-v1-1-fe5ecedb78d1@narfation.org>
X-B4-Tracking: v=1; b=H4sIANjXHmsC/yWMWwrCMBAAr1L224UmShSvIlLSZtusSFM2D4XSu
 zfVzxmYWSGSMEW4NysIFY4c5grq1MDg7TwRsqsMutVGaXXG3qauYPIS8uSXnDAUkvEdPmi1da2
 5uJu+Gqj9IjTy9/d+QM2sK/D8+5j7Fw3pGMO27diYnsGFAAAA
X-Change-ID: 20261213-bat_v-throughput-overflow-a2ad064d8276
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2465; i=sven@narfation.org;
 h=from:subject:message-id; bh=JS7ftlkEHunIsqmrkGJ4ER98embOclhtkLSrN3lftjo=;
 b=kA0DAAoWTQ93K9MU9csByyZiAGse19qiYLpR6nKfBIXgLjke2pdeIbUZRX/cwyRuMvr5BM0+F
 Ih1BAAWCgAdFiEEvNRvz7MH7R/zlvHFTQ93K9MU9csFAmse19oACgkQTQ93K9MU9cugUAEAhjHP
 NwIV3IXJ296YA6Y6oi67yQ17JN0zopMAwXpOCaUBAP/4n05sK+kvbh3qyOqaACJtdGpwVm5+FXb
 zRSrEfg0B
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: TYWW2RZXNTQHWLDFQROIYZH65UAVLVZW
X-Message-ID-Hash: TYWW2RZXNTQHWLDFQROIYZH65UAVLVZW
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/TYWW2RZXNTQHWLDFQROIYZH65UAVLVZW/>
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

The link throughput of B.A.T.M.A.N. V is not limited. It comes from
cfg80211, ethtool or the throughput override of a hard interface. The
override accepts any u32 value. Too large values overflow several
calculations:

* the throughput EWMA shifts the value left by 13 bits in an unsigned
  long. On 32 bit systems, this overflows from 524288 (52 Gbit/s).
* batadv_v_forward_penalty() multiplies the path throughput by up to
  BATADV_TQ_MAX_VALUE in an u32. This overflows above 16843009
  (1.68 Tbit/s).
* the neighbor and originator dumps multiply the throughput by 100 in
  an u32 to report kbit/s.

The routing metric and the reported throughput are then wrong. For
example, a throughput override of 42949673 is reported as 4 kbit/s.

The path throughput is never above the link throughput. Limit the link
throughput before it is added to the EWMA so that all these calculations
stay in range.

Fixes: c833484e5f38 ("batman-adv: ELP - compute the metric based on the estimated throughput")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-b9d76b41-318c-4857-8d0c-fe83ada78304
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_v_elp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/batman-adv/bat_v_elp.c b/net/batman-adv/bat_v_elp.c
index 7558bf4d..cb9e0ecf 100644
--- a/net/batman-adv/bat_v_elp.c
+++ b/net/batman-adv/bat_v_elp.c
@@ -43,6 +43,15 @@
 #include "routing.h"
 #include "send.h"
 
+/* The throughput EWMA shifts the value by its precision (10) and its weight
+ * (8 -> 3) in an unsigned long. The hop penalty multiplies the path
+ * throughput, which is never above the link throughput, by
+ * BATADV_TQ_MAX_VALUE in an u32.
+ */
+#define BATADV_THROUGHPUT_LIMIT min_t(unsigned long,		\
+				      U32_MAX / BATADV_TQ_MAX_VALUE, \
+				      ULONG_MAX >> (10 + 3))
+
 /**
  * struct batadv_v_metric_queue_entry - list of hardif neighbors which require
  *  a metric update
@@ -213,6 +222,7 @@ batadv_v_elp_throughput_metric_update(struct batadv_hardif_neigh_node *neigh)
 	if (!valid)
 		return;
 
+	throughput = min_t(u32, throughput, BATADV_THROUGHPUT_LIMIT);
 	ewma_throughput_add(&neigh->bat_v.throughput, throughput);
 }
 

---
base-commit: 4ec82a48486e9355a7283b52a922006104fd61db
change-id: 20261213-bat_v-throughput-overflow-a2ad064d8276

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

