Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2688E606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 06:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=hsm+5tbS
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id BDF33848D4
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 07:51:09 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796712669;
 b=2h5VpuL9zSyF3I65RcXFDljR+SaPkEj4MxJv6GXW6pTR6ejRBAdZgHPVFNsO+mNEwzduq
 Ovr2KZFrRtsDyGesOKF01g+6kf2LUYhY+FnTZONo+sXzU7ojJdUfrTwdWm3y22iyGxIxu8K
 yDd8Fvukzhfs2BlBHSQw9Iz0oBSby4Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796712669; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=VKv17rKnLRnohhkwjJYku7asaklnWLNtVUsP+kthBcQ=;
 b=Jau7WNI6IXYzwnwMxtrxnDstcqPjmz8KRT8NVcnxpz9JmvTVtmodnyaasdx6TQ03bMW+G
 Lu0pGqILxMTH5+PjGj01H3n1l3yO85od48kkNJUFIg7sv0jyz4VR5tyv1FO5F8hbFrUAnIk
 1S2gHnuE/6bj5xZPkGeCOMV4c5W3o0k=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de
 [IPv6:2a01:4f8:c17:e8c0::1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id F3AA181698
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 07:50:21 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796712632;
	b=fyAGV03b7QmMCCbjeQod+9sCYJxszwTnPgJbCCBu0aeEKVcTePq2Ez/SMwBpXlw75okSHd
	wO4ABxYe0O2TJSzQd+Sp6n0FDvCIwOH5E7vUJErpCyXVH6S/udS8xcGyWSvz4VOGg36oSA
	oQadsOQXt0OwZTj9esbiqeLA2lrkuII=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796712632;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VKv17rKnLRnohhkwjJYku7asaklnWLNtVUsP+kthBcQ=;
	b=RrMye0xZFPicFnWC48jzfRWCnax7Y8vzbr9GvCJ1DGiLqfq1uDL9aos9l/q2tVRI8JJrQO
	/Z7QT/D533Dnb5158pHVnD0cG1evik5We6Qwi34zMMLxHswqnfFMalWtsxjPMQimwtJB2d
	EzzxiO8gfi5Jqjh0TTM1FrHFCr/6HiE=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=hsm+5tbS;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 2a01:4f8:c17:e8c0::1 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fA270D42809a8A1462Dc104a4c.dip0.t-ipconnect.de
 [IPv6:2003:fa:270d:4280:9a8a:1462:dc10:4a4c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 5877AFA0B2;
	Tue, 08 Dec 2026 07:50:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796712620;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VKv17rKnLRnohhkwjJYku7asaklnWLNtVUsP+kthBcQ=;
	b=hsm+5tbSBZ5WH2uiB2sriK5e3PlHZB8IKuEzNEH/POEvSb3KpyHW/i7Tqj9HHBnkYesZ4F
	oFcc1cIPmhYSPQDE3vo/mVVlvqkRofIw2158UqhwY69TOBAJxpPq7YtKVOFyIG4sMX92md
	n0bZDTBeMv7EOO9HxPgY69X3kMpGB/YkqSf7EmWtDUw/FFBdI9UESxuvWBsRf327K54UIQ
	teq979TDmdBOD5ACxTIAOR1xJQcWa35dCXXzdDmtYBJG9+XAytVSoFu1YAMR35qV5a0Qbm
	oJYzoEjA0x2Yf0LyaIelwHx7JCLfb732umcAdTaFmDRn5pkXelsfNu/coeyTFw==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	David Lutz <kpanic@ff3l.net>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net 1/1] batman-adv: clear skbuff timestamp on send
Date: Tue,  8 Dec 2026 07:50:17 +0100
Message-ID: <20261208065017.2848256-2-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208065017.2848256-1-sw@simonwunderlich.de>
References: <20261208065017.2848256-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: KE7AOH5VH5RTI4MJOZKXZJKPAM3DGDYK
X-Message-ID-Hash: KE7AOH5VH5RTI4MJOZKXZJKPAM3DGDYK
X-MailFrom: sw@simonwunderlich.de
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/KE7AOH5VH5RTI4MJOZKXZJKPAM3DGDYK/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sven Eckelmann <sven@narfation.org>

When a packet is forwarded, it can contain a tstamp in CLOCK_REALTIME. But
fq's scheduler expects a the CLOCK_MONOTONIC timestamp. If the timestamp
wasn't reset, it will simply drop the packet (horizon_drops).

commit 8203e2d844d3 ("net: clear skb->tstamp in forwarding paths") already
fixed this problem for the IPv(4|6) code base. A similar approach is taken
here with the more skb_clear_tstamp() helper function.

Fixes: fb420d5d91c1 ("tcp/fq: move back to CLOCK_MONOTONIC")
Reported-by: David Lutz <kpanic@ff3l.net>
Closes: https://www.open-mesh.org/issues/489
Tested-by: David Lutz <kpanic@ff3l.net>
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/send.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 929b6dd34c10..97d5e72a8b59 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -92,6 +92,7 @@ int batadv_send_skb_packet(struct sk_buff *skb,
 	skb->protocol = htons(ETH_P_BATMAN);
 
 	skb->dev = hard_iface->net_dev;
+	skb_clear_tstamp(skb);
 
 	/* dev_queue_xmit() returns a negative result on error.	 However on
 	 * congestion and traffic shaping, it drops and returns NET_XMIT_DROP
-- 
2.47.3

