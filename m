Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF18606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=aPy0+j21
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 3379284558
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:36:51 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876611;
 b=U7Jy5T98AwA3d2lZN8RtKPngtXwWaePSWET9xTghfuqxNcyWnPiHZcXWfVgbLPL1ceX34
 tAi7g4u2gG06ZQ2fxLEbd8GJcyf/A7RrUf5GRObhiSAkK++KYq6O6yMVK0FVsqLQLzw8TsS
 XgbZc/Kf0Kjv3sTPDkOX4ZLYFs8fI6Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876611; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=LmnpQwy1DrV4COkbpsS6OSUZnXxzzQB++2iywny3+Bc=;
 b=0JFs0Iw5OpcWsJoOHHxlHFdEpn4OJ65D4bNNMKnE6ivXzyw6Ktyoo5TTymlAzccYjWTgl
 zR0uFt3jmx6WKhm5NQhhY3pM0HF/k24yTIHWTIrPJyndFUU3R0n6RWTcFvXZZqlcQIQ+TSH
 Ilziv24pf6DHTTgzlEbIkDjLhCf00k0=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 3E31184326
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:33:10 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876400;
	b=Lh0JGAwykm466Lt6GHL98ujTbf++jfLIzvhDewv8VgnULxX4bL6GALeNjFvYja6mf+69P4
	APEY5dKZV4IbSacUzMi0Ky89xH8av8ANYtxiAGl9t410+9LR7Oh9XnhO7urG2gGrkEZSKo
	yHZfH5HMwrIizLyKKbbVEmaT4o6if7o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876400;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LmnpQwy1DrV4COkbpsS6OSUZnXxzzQB++2iywny3+Bc=;
	b=coRCbmz5klVwXGCwkceHc9s/g3GqpJf0wzpATU3YvkSjtRa2U37i2SpxyxB37NJ2SLq7K9
	d7LhM63Rhl2FlB4mUWOKDmEy6tSWoKGBXT4FKcKTmjOALC1P436NUCs94WVKCFvDGZcU2w
	ZbB7FEjk6v8F0JnljX8BmGyOxQlfS58=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=aPy0+j21;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id CBFA42049B;
	Sat, 28 Nov 2026 14:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876389;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LmnpQwy1DrV4COkbpsS6OSUZnXxzzQB++2iywny3+Bc=;
	b=aPy0+j21NVR5ODcBPShcEmQuSSNsBJoKsK3K2e+wgaDFDy2mK+jAWXIB+6jj2y3B8h2zwu
	WVZ9Y+9QZ+TOhNKkG6vDYFmcv+7ihdBjb9AGfuS+VGbO8vGpbh8i7xQKdeCJeb16o9AgRt
	jh/HOiBWNVvI+g81CGWq5advS1Bdkok=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 15:32:41 +0100
Subject: [PATCH batadv 6/9] batman-adv: tp_meter: correct initial RTO in
 comment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kdoc-further-cleanups-v1-6-625367a19853@narfation.org>
References: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
In-Reply-To: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=772; i=sven@narfation.org;
 h=from:subject:message-id; bh=vtP79Rn2GnkOFYSssltcjC0S1Jyg5Vp/hjlZS3YMaLA=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlcz9geSixTOlnpv/tA62/3xx/vbmyf5bL9xbekjj2ds
 wudfTeHd5SyMIhxMciKKbLsuZJ/fjP7W/nP0z4ehZnDygQyhIGLUwAmYniakeFuX0gwz4SizesF
 fvXcfel02MHJ5GCxAGPv/237ntcfyD3CyNDwcPJRqRz952+M2DlnKwoee7Py69GNAk+lDj58Y7k
 hUpoTAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: NIIAQYMR3AHHKGOIH3RTQAA4URSMLK4O
X-Message-ID-Hash: NIIAQYMR3AHHKGOIH3RTQAA4URSMLK4O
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/NIIAQYMR3AHHKGOIH3RTQAA4URSMLK4O/>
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

The comment says that the initial RTO is 3 seconds. But the code sets it
to 1 second. This is also the value from Section 2.1 of RFC 6298.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/tp_meter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index 714f7af4..a18d1173 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -1115,7 +1115,7 @@ void batadv_tp_start(struct batadv_priv *bat_priv, const u8 *dst,
 	 */
 	tp_vars->cc.ss_threshold = BATADV_TP_AWND;
 
-	/* RTO initial value is 3 seconds.
+	/* RTO initial value is 1 second.
 	 * Details in Section 2.1 of RFC6298
 	 */
 	WRITE_ONCE(tp_vars->cc.rto, 1000);

-- 
2.47.3

