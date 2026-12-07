Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2C5606A31D
	for <batman@archiver.kernel.org>; Mon,  7 Dec 2026 19:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=S+T0L1qi
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id E3E8B841FA
	for <batman@archiver.kernel.org>; Mon, 07 Dec 2026 20:06:13 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796670373;
 b=aNPfr3pFu5/yrly+AYkrrlhsoAysYHxAruiCqQcQwHsZwjdRISMppUVZ3+v8cnlphn+Ii
 wgOQtKiQSYw3N84RXsKVxMSvYjnhjrW12/cEuErH9UoYl/izB0Hwl612Wq2Vbw7z8x1Vdkw
 P3eqXwNIfIlq8JZ3/+EchWQQvqOGHCA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796670373; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=9VcBlSthjpX5wrytSvNXSqZJmKAhWC1jekve8yS4oXI=;
 b=GRD/t+r0VQcnTlQk4768RLaAMfr8SnE0YMfzE5H2iIt7tJE1GqUWNqRhyr/6TY3X7BRAS
 5RloDpaShc6tUWv5ueW3+LSOLLtFmFbzVxXYWt60afNTz25aqdm2nsyrxzUq5NRzyJoemN+
 /qRfgOp6ZEWxrCnynzKLgjIyolJjLxw=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id EB88681E09
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 07 Dec 2026 20:05:25 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796670336;
	b=BvMUDe2ccgDMx6FOyEeBDb6JtA8svdo+Cx8CyR9mWrWYImCUKTR5xNCP0Z2cKf3cedZzPu
	KmNqihl/Bz9WkbCCHbx4zhyTsv6+ps/rywNFr7drHQ4INf7b6FcwSoWz5qnTeoguKtZtmp
	hJEVBKjLSb8jj5m4eobhwAHj4itSYDc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796670336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9VcBlSthjpX5wrytSvNXSqZJmKAhWC1jekve8yS4oXI=;
	b=0nEA0FjgcGYJptaIJUk3o9Q4gEG44GgmuPtUV+n99wn97SrlmPKsLK8FZfC1ZTgbqfEv+U
	QiSHs/HgnqN3YqrCpkad7JKZ01T4Nv17tD0I61zL31CIRjb18tA/PKFAyIaKdxhDe+jK8k
	XA8sPnY1x3G+pZ2E/t/99LSJfmeQqeA=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=S+T0L1qi;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 81A3521D7A;
	Mon, 07 Dec 2026 19:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796670325;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9VcBlSthjpX5wrytSvNXSqZJmKAhWC1jekve8yS4oXI=;
	b=S+T0L1qiaLxGNzzsiffbooPsAFzzz7QiKtm4htV5/KLArxfSvcsI6znQdA0lQliebj7f+c
	NV4RaWbg7wFf6zG/HEnJXxMRY/sfxXylCH8psImdXamvX4RZfVXt3SE4JyVs6PakD/Bz3D
	rGVx/bzumw2DQ1gdk81iACHw+GFYstU=
From: Sven Eckelmann <sven@narfation.org>
Date: Mon, 07 Dec 2026 20:05:13 +0100
Subject: [PATCH batadv 1/3] batman-adv: tt: name TT response limit in check
 of response for other node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261207-shashiko-follow-up-2026-12-06-v1-1-b70552d81128@narfation.org>
References: 
 <20261207-shashiko-follow-up-2026-12-06-v1-0-b70552d81128@narfation.org>
In-Reply-To: 
 <20261207-shashiko-follow-up-2026-12-06-v1-0-b70552d81128@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1795; i=sven@narfation.org;
 h=from:subject:message-id; bh=ku24rj7Ti9OuRhlJ+oGgL/Hy21KXseijtrcdX2iaAeI=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnizPkffFTPH3S7qPak9ERhh5jgBuldAWfWLQ6TePopi
 537otuzjlIWBjEuBlkxRZY9V/LPb2Z/K/952sejMHNYmUCGMHBxCsBE1K4yMuzk9PfZe4Zzl/Eq
 7ej8aV/sNvtKcrbNuDnr3HyD04n3Hnxm+CtSnrv7wJGKLhstpkWHzwloez2JFDZh3/8v1Ots0b/
 dwYwA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 3Z2DROS6GSKKZVPMXHCB6OVZYYAWFQ76
X-Message-ID-Hash: 3Z2DROS6GSKKZVPMXHCB6OVZYYAWFQ76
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/3Z2DROS6GSKKZVPMXHCB6OVZYYAWFQ76/>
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

batadv_send_other_tt_response() compares the response size against
batadv_tt_transmit_size_max(). This is the minimum of packet_size_max and
the size which fits in the 16 bit wide tvlv_len of the unicast TVLV packet.

The comment above the check and the log message still only name the packet
size. They are wrong when packet_size_max is larger than the TVLV limit.

Refer to the maximum TT response size instead. The log message now uses the
same wording as the messages for the local table.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206163954.1957972-1-sw%40simonwunderlich.de?part=6
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 15386014..30fd5d21 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -4113,13 +4113,13 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 						    req_dst_orig_node);
 	}
 
-	/* Don't send the response, if larger than fragmented packet. */
+	/* Don't send the response if it exceeds the maximum TT response size */
 	tt_len = sizeof(struct batadv_unicast_tvlv_packet);
 	tt_len += sizeof(struct batadv_tvlv_hdr);
 	tt_len += tvlv_len;
 	if (tt_len > batadv_tt_transmit_size_max(bat_priv)) {
 		net_ratelimited_function(batadv_info, bat_priv->mesh_iface,
-					 "Ignoring TT_REQUEST from %pM; Response size exceeds max packet size.\n",
+					 "Ignoring TT_REQUEST from %pM; Response size exceeds maximum table response size.\n",
 					 res_dst_orig_node->orig);
 		goto out;
 	}

-- 
2.47.3

