Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B39A60A2612
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=GvCKlNFC
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id D179485BBE
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:47:06 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575626;
 b=CFVlb/q8ipMN1ZP8ZBLEfxFQ+kR0vR53K0VN4oNElPPeUkrA4fIG2qoc26ogBKoGPyIwL
 2sFY7z50/uyIpThJ3r3TlerNdK3GaIWAyLOGNMckUb8RQX40TRMTAh/FgENYrlkTbzmSxDf
 2T6LQFKJ/yPK6QB7ONOZ3tGG253JfpY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575626; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Bn1YXzShuVklpXbM1i4vfIQVBxk4t3ovxE1PPbv4Hz4=;
 b=Pm76Fc8mqnJm5Q/F65EMuragjPIc1ocViz5W7cZ39jzaBmV/nv5HUuBI/ihS8OHv+Sidy
 L2oDJWXIn9elgFqX1tVpha8I0Fk0NzgJv1myHluYqqVcOi3DyfTtrM6KfHpN65A9vzw8qR7
 RoJu9PKhmUXRitTGZN7XyKSbU3kVqzs=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id A394884330
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:40:02 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575212;
	b=Fv+rsFXdn+flkMw6qRT7cbzKQQaKP+e3kpgWQYf1V9nwiwH7dnfVcPmdt4Nkt5Ubavm7h/
	sgzy11pC0/wM1G+sKsoOxsR6544kbhnHVtDEMIwNXrk5Fr3UCP26W9FzUFwtaqSpgzqSOL
	UWCSp4ofykc1oMFOpPFJdm5hShgivkM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Bn1YXzShuVklpXbM1i4vfIQVBxk4t3ovxE1PPbv4Hz4=;
	b=cvu6nsNkAIKEcdG/pZDQs3K5iREz5bGmLPLahfAE6bOf/hNupSxWsc6bMB7JQhYNzwmvXM
	yGNW+xoOtNrfUY6U0u1d8a7tLYXQL7hwKTS3GM+RKTFSWVKWwAF6ShBqICrH2G8QtvESie
	Q9paN1VtqdSRxeuxeLPg1tje23a6d2k=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=GvCKlNFC;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fA272FFf8092F7dFC00a5Aa0Eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 77738FA272;
	Sun, 06 Dec 2026 17:40:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bn1YXzShuVklpXbM1i4vfIQVBxk4t3ovxE1PPbv4Hz4=;
	b=GvCKlNFCA3e43KCCIvdJ1wolDE4XthgDzE81esifNuVjhEaJnGHI7WfNznA9h2f7jbtGdc
	VK/UTezS3yZDhoSlCO0YjPZTsmG5NLW2/DjybWx1yIH3/EmnqWu1zdM/WG2lkfxhQbkeQr
	SIDD6lFUuZJIfpe69oaQ61StYY34RnVmk/OYeeWZ859buKqbQdSFir097Sm0INcw3UNcbL
	GOwzHYBh/jWBjhQ3XsWP3FHvUhsc45nXp0vXBJNLxZNTZ1mmS6qwEkhVFQXnvLyBCmYi8c
	q8oAJ4lhOvO+kPnVPq/3+Q7mMIroFXK1PK+wjZP1oxtuZLFBHM4Q3VGoD35ngw==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 07/15] batman-adv: tvlv: don't send unicast TVLV with
 truncated length
Date: Sun,  6 Dec 2026 17:39:46 +0100
Message-ID: <20261206163954.1957972-8-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: I4RDE5PK3WCOKPHBWILHE45FYWQ5LHQV
X-Message-ID-Hash: I4RDE5PK3WCOKPHBWILHE45FYWQ5LHQV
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/I4RDE5PK3WCOKPHBWILHE45FYWQ5LHQV/>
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

The tvlv_len of a unicast TVLV packet covers the TVLV header and the TVLV
content. It is only 16 bit wide. batadv_tvlv_unicast_send() stores the sum
of both in it without a check. A content of more than 65531 bytes results
in a packet with a truncated tvlv_len.

The callers are expected to limit the content to a valid size. But a packet
which can't be parsed by the receiver must never be sent. Drop it in
batadv_tvlv_unicast_send() when a caller missed this limit.

Fixes: ef26157747d4 ("batman-adv: tvlv - basic infrastructure")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030135105.2555887-1-sw%40simonwunderlich.de?part=14
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/tvlv.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index aa8dbaa5ef78..f6cb4c889ad7 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -729,6 +729,9 @@ void batadv_tvlv_handler_unregister(struct batadv_priv *bat_priv,
  * @version: tvlv version
  * @tvlv_value: tvlv content
  * @tvlv_value_len: tvlv content length
+ *
+ * The packet is not sent when the tvlv header and the tvlv content don't fit
+ * in the 16 bit tvlv_len of the unicast tvlv packet.
  */
 void batadv_tvlv_unicast_send(struct batadv_priv *bat_priv, const u8 *src,
 			      const u8 *dst, u8 type, u8 version,
@@ -742,12 +745,14 @@ void batadv_tvlv_unicast_send(struct batadv_priv *bat_priv, const u8 *src,
 	unsigned int tvlv_len;
 	struct sk_buff *skb;
 
+	tvlv_len = sizeof(*tvlv_hdr) + tvlv_value_len;
+	if (tvlv_len > U16_MAX)
+		return;
+
 	orig_node = batadv_orig_hash_find(bat_priv, dst);
 	if (!orig_node)
 		return;
 
-	tvlv_len = sizeof(*tvlv_hdr) + tvlv_value_len;
-
 	skb = netdev_alloc_skb_ip_align(NULL, ETH_HLEN + hdr_len + tvlv_len);
 	if (!skb)
 		goto out;
-- 
2.47.3

