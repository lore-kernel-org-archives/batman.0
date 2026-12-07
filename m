Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610D1606A32F
	for <batman@archiver.kernel.org>; Mon,  7 Dec 2026 19:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=XUqa4fmP
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 09D6281900
	for <batman@archiver.kernel.org>; Mon, 07 Dec 2026 20:07:14 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796670434;
 b=DxZzfMDN343G1wgB+k63yYmYapDvqPnKa4ZlW34cy+5LQ/90tAe7o8wmXTyRYQXDJgO6b
 +dotoM8WomAd4VTlHUqsxJXRHvzne8ld9F+TG8mpTncoLiImr7hcdwXp7ZyrmcWGPh293m/
 HdHwLy4PMsBj3ZQ/+F/rIKMYcQGlqf4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796670434; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=vBTlDQnP/To7CjvGYN45+Fa4KFHVJm2xjDYaPB5lEIE=;
 b=01cLZUuA0+rtHqhRNpS2T6/Gdy+y0cIMBJBxIex+2Z9NJWC+Jwvup44U7PztXJ5kweAhq
 Ljl+RTahK/huuWdEzMsk9SfRJQqYpH6T7kj/u4Wo80KWGfdM4ErDeQPLdmoHw94Vv+8vU5o
 F9YJQ4MIkK409SiOZ3wdIYjPT2ZRC3c=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 7E8F3841FA
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 07 Dec 2026 20:05:30 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796670340;
	b=iA5vmUiw7G6gmXTRAopDKeOyDy33Ne8/Vi5kNU57VGZb3+hKhE8m7RmgnMeedCtWDDkzjF
	dM/p44p9zgA+Q+So73yWBSc57C7J4aI7VNtsq8IFP2eWWSI+2RixuMeYh9u9NKQ/vyLA3J
	XLiWl3YcL8UPFqlRk6VCwNqgxHBd+54=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796670340;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vBTlDQnP/To7CjvGYN45+Fa4KFHVJm2xjDYaPB5lEIE=;
	b=xPWE5BFZt0MgDzwdb9ull/sQXhBhumQfQ08QIDKRO/x9kjS2eV09lCF9DAkLxtQQNmtH4G
	Ak28jQTseQmasxRob8U5Ze2cwCk+nB3w3YAdNGSL79NXnTAsN3H8v5Ew0pItKCbqTPzJZB
	Z6EjpxxJ7GvvPuRVk/ZkyuVZAa1Xoo4=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=XUqa4fmP;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 0527D21EA8;
	Mon, 07 Dec 2026 19:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796670330;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vBTlDQnP/To7CjvGYN45+Fa4KFHVJm2xjDYaPB5lEIE=;
	b=XUqa4fmP03kq21+sWRAYXr+s4qkEikBGnHr1K3gMFav6dqkRr0XnN+CZaYe/RjsX8M1PFl
	9gjoPYrvR7zwcgPwNa9L80ZdgU/s1fflCgqMDzMJC0mYeaYJczubC3swkyw0Uoh4aF7OH6
	nZFdzebkOhFdNMw+MFBu4aKIBqLYfeQ=
From: Sven Eckelmann <sven@narfation.org>
Date: Mon, 07 Dec 2026 20:05:15 +0100
Subject: [PATCH batadv 3/3] batman-adv: dat: limit fallback requirement to
 broadcast ARP requests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261207-shashiko-follow-up-2026-12-06-v1-3-b70552d81128@narfation.org>
References: 
 <20261207-shashiko-follow-up-2026-12-06-v1-0-b70552d81128@narfation.org>
In-Reply-To: 
 <20261207-shashiko-follow-up-2026-12-06-v1-0-b70552d81128@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1584; i=sven@narfation.org;
 h=from:subject:message-id; bh=zboafl4lDaewr8xu91ojaXED0/gjQT/X/6uF115ko0I=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnizAVyE0+05PRl3T863fxl5RQVgzvhM0PbDfjXphnz2
 +R0JL7qKGVhEONikBVTZNlzJf/8Zva38p+nfTwKM4eVCWQIAxenAExk5lSG/yHzpTZHuT7nbXW8
 zJxWWvVZxfuzolTo7ucGnh+9ZVwNLjMyvHlR1KI1Z2KKg/P+VYXxayKPPfz00GzO1J1cEqczZaz
 qGAE=
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: BVYJC4B6HYOYBQ4EK53O2M5XFDAKBRC6
X-Message-ID-Hash: BVYJC4B6HYOYBQ4EK53O2M5XFDAKBRC6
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/BVYJC4B6HYOYBQ4EK53O2M5XFDAKBRC6/>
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

The kernel-doc of batadv_dat_snoop_outgoing_arp_request() requires that
the message is enqueued as fallback when true is returned. Only one of the
two callers in batadv_interface_tx() does this:

* The broadcast path delays the ARP request and still sends it.
* The unicast path drops the ARP request.

Limit the requirement in the kernel-doc to broadcast requests.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206163954.1957972-1-sw%40simonwunderlich.de?part=15
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/distributed-arp-table.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index d7cb921a..5c713fcd 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -1235,8 +1235,8 @@ batadv_dat_arp_create_reply(struct batadv_priv *bat_priv, __be32 ip_src,
  * invalid afterwards and has to be reacquired.
  *
  * Return: %true if the request was answered locally, needs no DAT answer or
- * has been sent to the dht candidates, %false otherwise. In case of a positive
- * return value the message has to be enqueued to permit the fallback.
+ * has been sent to the dht candidates, %false otherwise. A broadcast request
+ * must still be sent with a delay as fallback when %true is returned.
  */
 bool batadv_dat_snoop_outgoing_arp_request(struct batadv_priv *bat_priv,
 					   struct sk_buff *skb)

-- 
2.47.3

