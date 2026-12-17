Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514F0606A31D
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=tSFqAjCF
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id DFD0280E10
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 13:53:35 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797512015;
 b=aW2Vjv0S5XUBO5VAY3YiwVZcWsGlAbRWZTKw+k4cJk+ugU6Bo5wHmP8eOab4xjFM23da+
 kOLuK8LKlbPyMT6euA99AGirPlN/wYFJkv1q+CoFsDf138HdPv2ZXlavswpQW01jmBdha92
 5Z54I0y0+XrRvpv0FDVUWGkYocOwzas=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797512015; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=YR/lXjnEQdqfqbjSqN4ze6x3D5eTeWIvUzAJoMaOC04=;
 b=3VTMzOOyliFqd8BqwkIAhNHBqa6lVRJF+yUgWodEXU0SIOjDV0+ujMagOwP6mfpUzJrI9
 /YQoUp9UV0PhaJHVi7qmUsfmEfJsNQyYOCOm9i9pxW2FSOTjfYVWqrpmWnZOvb+LwEE8oQ+
 k+2hGvxYVKoqTbzSL/0Of+vbAQPK1RM=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 56F378155B
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 13:53:20 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797512001;
	b=odb0kJSqtoIu8U0To9DPpkuc7hP1NYCtKAtV6zuiyeB51j3sWs2e4hx53Aq3yROayA2R5K
	gF+gxR0kIiYRQSa2ZRL0mfRbKDF4utJ+tysHkuS1MGb7IWhLamZVue6Y3WL/n7ScmzUY35
	53YmxGfPjUyUhakleHlliy/d54lAgDM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797512001;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=YR/lXjnEQdqfqbjSqN4ze6x3D5eTeWIvUzAJoMaOC04=;
	b=hStEcT06Uv0iZs7ebq1bbpLmsFIi01J7/lzRdSRnlIsqbmxbAL8OA8uWJsT2ZOLiEZMVqe
	WJs+EuqHztjyQ0Qbld+Znd0oobKN/mU38qBNtu3cF96UiG3loyBowyYeHym+Tsia3fiWYZ
	gM6TuNQ9WxKgBGWK4ZJjb/b3FZzGLHg=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=tSFqAjCF;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 369D2202E2;
	Thu, 17 Dec 2026 12:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797512000;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=YR/lXjnEQdqfqbjSqN4ze6x3D5eTeWIvUzAJoMaOC04=;
	b=tSFqAjCFYzd/widMPn/s68VBwsLbA7fa21h47sL75IbGfQQ6i4JxR3K3ibEmlJ2voLlG/D
	0Owgcbj4jAHHExn4ODzECbZySIEZqEHk2cbOukHhVgc1OgnvjhbqCyhGWw5ydIZGtEiJ2M
	SkFK3tC/KkaV89vbAnDCc0BZFqsqnek=
From: Sven Eckelmann <sven@narfation.org>
Date: Thu, 17 Dec 2026 13:53:16 +0100
Subject: [PATCH batadv] batman-adv: dat: fix rx_bytes overcount for local
 ARP replies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-dat-rx-bytes-v1-1-e7e2ec36ef38@narfation.org>
X-B4-Tracking: v=1; b=H4sIADvbI2sC/yWMzQ6CMBAGX4V8ZzehxeLPqxAP/Vl1PaDpVgIhv
 LtVjzPJzArlLKw4NysyT6LyHCuYXYN49+ONSVJl2Nb2xpoDJV8ozxSWwkpt3HeOj64/GYeavDJ
 fZf7tBgRffJpw+Xt9hwfH8n1h2z54OGoyeAAAAA==
X-Change-ID: 20261217-dat-rx-bytes-0c435e856915
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1966; i=sven@narfation.org;
 h=from:subject:message-id; bh=PtJfrRmTO+kGvEgnQTSm6Mx4WyArwRKx+lYKkNJIft4=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnKt21+1Afrh9QxVUgH35y39+bfawKvV12W+DPXvTjjy
 vxt508WdZSyMIhxMciKKbLsuZJ/fjP7W/nP0z4ehZnDygQyhIGLUwAmcmcLw//6xdYen8/Zt2ec
 iz/xbelcP+29WmcD40q59uTGTs3X/vickeHa5PWiXwOYftzZIsOqkGcmcHi6qMuXVzFdkhztZ5y
 4xLgB
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: SWHXKOZZI4FJSQHPSHE5GNFITYBEUUCJ
X-Message-ID-Hash: SWHXKOZZI4FJSQHPSHE5GNFITYBEUUCJ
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/SWHXKOZZI4FJSQHPSHE5GNFITYBEUUCJ/>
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

DAT can answer an outgoing ARP request from its local cache. The generated
ARP reply is then passed to netif_rx() and counted in the RX statistics of
the mesh interface.

But rx_bytes is increased by the length of the ARP request and not of the
reply. batadv_interface_tx() does not pull the Ethernet header. The
skb->len of the request therefore already includes the Ethernet header and
the optional VLAN header. Both are added a second time. Any padding of the
request is counted too.

rx_bytes grows by 14 bytes too much for an untagged request and by 18 bytes
for a VLAN tagged one. For a request padded to 60 bytes, the error is 32
bytes.

Count the length of the generated reply instead. Like in
batadv_interface_rx(), skb_new->len + ETH_HLEN is the full frame length
after eth_type_trans().

Fixes: c384ea3ec930 ("batman-adv: Distributed ARP Table - add snooping functions for ARP messages")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-457342bd-a996-4d3d-b5cb-a9513a710659
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/distributed-arp-table.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index 5c713fcd..e59a26ab 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -1318,7 +1318,7 @@ bool batadv_dat_snoop_outgoing_arp_request(struct batadv_priv *bat_priv,
 
 		batadv_inc_counter(bat_priv, BATADV_CNT_RX);
 		batadv_add_counter(bat_priv, BATADV_CNT_RX_BYTES,
-				   skb->len + ETH_HLEN + hdr_size);
+				   skb_new->len + ETH_HLEN);
 
 		netif_rx(skb_new);
 		batadv_dbg(BATADV_DBG_DAT, bat_priv, "ARP request replied locally\n");

---
base-commit: 61e708e14d1e07c1cdd20923c17ffcfa5b71151b
change-id: 20261217-dat-rx-bytes-0c435e856915

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

