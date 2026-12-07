Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE949606A32D
	for <batman@archiver.kernel.org>; Mon,  7 Dec 2026 19:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=PWdBAhzI
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 467B981484
	for <batman@archiver.kernel.org>; Mon, 07 Dec 2026 20:06:44 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796670404;
 b=P4QZFGC5UnbJ5e2Kjd1LN4m6GhBlY4QAB4b54pqzqVAy7B0hWlhkHH3uIVP3n+bwL8Tsm
 eo4F3OkKd7EXvBdHlnHaJb3wFLtlrbLCVZ8Vq6Dasbj5IbXyKFgVEO4BlG/w06NPwvulr1M
 ZKjNADfCJc+PNtTqmwY9sui4vCCxEnk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796670404; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=KtVaq9zV2NroQeLNcgVJEJvf1GpVsuDAyB3TqsAyjsI=;
 b=3Udp5kzYIqw4+9IqoWYQ/LYm8Tpb3YO+XTYQOSWt0RULpWs58YDnADBWMat+J/nmC6asb
 H01szNw8zEscDg+N59Jy5Nu29fJ4Qt+txQd23gL42dyR/dM3kG+lGLWFKCRJ4Vbz7ZHvT45
 MaRaXB16wrpT4KRQVBa+yRkDeouea3M=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id DE73784173
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 07 Dec 2026 20:05:27 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796670337;
	b=EwzNLrOPkVLSABEuRWuvWbpiaD1+l4czUAA+fPaTQbUtP7mqoYr0ToYVxuUQKPnWrZ8/0h
	b4NCBQxRWXrqE1+SPpQ1Tzbgq+MGkbmLBm9XScGRLMq6eplXtr2nCRe6ZCK4QWeMzrIV83
	BOtKWEkP3Ao7U6fjFm9jgLehwFvOd74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796670337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KtVaq9zV2NroQeLNcgVJEJvf1GpVsuDAyB3TqsAyjsI=;
	b=IXcXL4ldFSSkIgDXbKmvQUGckrVyeHEu+i+LjScnduytw8gB9MI1Gq1cqN0r5JZw869rd/
	mbXOnvdAogKA4eIGZgCBoG6DGYw8Peap1F0aWPPa28Nus4B2UZE3xEzSL73/aEYgFP6Oqf
	YqMah5p5Gm83/Vfy/a4Ls/uaaUoe+U4=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=PWdBAhzI;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 8476C21E4A;
	Mon, 07 Dec 2026 19:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796670327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KtVaq9zV2NroQeLNcgVJEJvf1GpVsuDAyB3TqsAyjsI=;
	b=PWdBAhzIfFG7yH0KMkP9flIDa398aCzveN6WnoKXBs693ArQIKUslkgrozGQFI02cjSAkj
	q/yX2t4juU6Do495dBJSz2RC/OsJ2H8UJxQDGO8lN/orCxlVBG2onbhb290DYvAEwHFVqd
	ICoL5ZaXuwC7W4xS/uNtZBsN0F+vAdw=
From: Sven Eckelmann <sven@narfation.org>
Date: Mon, 07 Dec 2026 20:05:14 +0100
Subject: [PATCH batadv 2/3] batman-adv: bla: document missing primary
 interface in claim check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261207-shashiko-follow-up-2026-12-06-v1-2-b70552d81128@narfation.org>
References: 
 <20261207-shashiko-follow-up-2026-12-06-v1-0-b70552d81128@narfation.org>
In-Reply-To: 
 <20261207-shashiko-follow-up-2026-12-06-v1-0-b70552d81128@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1461; i=sven@narfation.org;
 h=from:subject:message-id; bh=9ZZ1FiOnB+8srvDceEiN+saJ9BBfM+lAs7nlHnZ/hn4=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnizPkJRUetuDsSv3X1ayqeEi1JPzol9crt1O7i91+ss
 mXZeos6SlkYxLgYZMUUWfZcyT+/mf2t/OdpH4/CzGFlAhnCwMUpABNZVMPIMJWr9cc/fbPtnltm
 K5if+GblkhH7k+3fv4Q2VZ+LPjOn72X4H/rDpVXhS4zqfDZBZeGu6Y++f/f8JyE6/cZzt+wDSwW
 5OAA=
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: YHHKQMDA3JDLP5ZMZ7DL5NJVRR7L6I6L
X-Message-ID-Hash: YHHKQMDA3JDLP5ZMZ7DL5NJVRR7L6I6L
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/YHHKQMDA3JDLP5ZMZ7DL5NJVRR7L6I6L/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

batadv_bla_check_claim() returns true when no primary interface is
selected. It does this before the claim is looked up. The kernel-doc of
the return value doesn't mention this case.

The false case also talks about the "device addr". But the checked address
is @addr and not the address of the device.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206163954.1957972-1-sw%40simonwunderlich.de?part=15
---
 net/batman-adv/bridge_loop_avoidance.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 7270b0b8..007df241 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -2580,8 +2580,9 @@ int batadv_bla_backbone_dump(struct sk_buff *msg, struct netlink_callback *cb)
  *
  * @addr is checked if this address is claimed by the local device itself.
  *
- * Return: %true if bla is disabled, the mac is not claimed or is claimed by the
- * device, %false if the device addr is already claimed by another gateway
+ * Return: %true if bla is disabled, no primary interface is selected, the mac
+ * is not claimed or is claimed by the device, %false if the mac is claimed by
+ * another gateway
  */
 bool batadv_bla_check_claim(struct batadv_priv *bat_priv,
 			    const u8 *addr, unsigned short vid)

-- 
2.47.3

