Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1614606A322
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ps0LaeUS
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 3CD8D85A9B
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:45:59 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575559;
 b=mSBCgMH0PuohHPh0RIppUn1O7sw29w+tdNm7iHz8IhiP26qgjC7m2dzJDCL8cg29Wz5ID
 ULNObZrEH283Kk6KD23pifpLz6p4Groy8yAx804cr4KQZZnLmTVvHAk8gIDl4sRf7BrNVXu
 vR57sNdUaZqpUCOcWCLa9LV7CIj8kYM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575559; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=jedCa4LErrVCXzLJezawS4BvB02+dybAfaebETStMNk=;
 b=rca1LasSaoKM2xnwI990gwMVN6yEv+9K3qkk6y77a/shjCyyNL3eqWgE/vOTLnjgOSXw2
 pRMtn8Xaa4n41yRJIGbT5zJQbsB1wx18u3ae+DA6Kpy9AliUICO44YDNZTkWkX4psx5yA/W
 m7Wp5Y5e6Xal4UjJPvI8M3Qcf4hDRBQ=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 8098B8454A
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:39:59 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575209;
	b=qibSFPtdcxD9qhw8ihwOzm5VL5M4nFO5IJ1r6Pm1oggVPuHp0FF8mcoyE3BesJMZWLcO9D
	NHzVuhRNjbJFs17pe19CBBV7sJFYTqgKpq+O16GI5MNhRu2hv6PAu9z8IRiVp8hlR7HBEs
	jikfcR1elLo1oU+7/tPoXs5lIDve0VY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jedCa4LErrVCXzLJezawS4BvB02+dybAfaebETStMNk=;
	b=ya/qyplPxGhAxnFkGkQz1GZVSI7aVkc7LKpx/8BmSoDB3r86emgBAgEFJ8yb5dgz3KfGV1
	EdiThfOqKGQbXLYtssmNMjXjWS1ZBbOfPxz+vw2BtT4Q4EiuwXXiqB4SRxg6IxlYCYnyUA
	hekrLQuTUD2HkLnii4MhiKnUtZeRZYU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=ps0LaeUS;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300Fa272fFf8092f7DFc00a5aa0eB.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id ECB8DFA116;
	Sun, 06 Dec 2026 17:39:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jedCa4LErrVCXzLJezawS4BvB02+dybAfaebETStMNk=;
	b=ps0LaeUS5PBHDDsFGBfui93npVfFLJ4geFsZsVCNbn12oHuG50tiVSDOojNEsyiGO2IwK5
	NM+1G+LNMBKz0rFbai1MtkkV3ibaJ6BSB7dGdfG9kYD2xRiRBV3GSmIfyz+yvskfWIVV5F
	7h/BObQ1zIqnLn7HwkTA9VgxDB7MipfcEkF5LVq45nd8UXrDkBrIi04r4MERt8H+bxehIu
	T297y+oGDqNS3v6x+y3h63/IEwGp8q27rrUEeV0LKkbdMArjgPvN5ZcSNim6nt/bKjdccN
	9kp7Xhgpl8kkLDmonBm+S5uAsG3C4m/FTwDrdUxJ6aNn6QA4iKU+9wjSxfwl5A==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 04/15] batman-adv: tt: fix return value of
 batadv_tt_init
Date: Sun,  6 Dec 2026 17:39:43 +0100
Message-ID: <20261206163954.1957972-5-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: AR4ALSXKW5VBCHYI7O4AGO742BJXNMAP
X-Message-ID-Hash: AR4ALSXKW5VBCHYI7O4AGO742BJXNMAP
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/AR4ALSXKW5VBCHYI7O4AGO742BJXNMAP/>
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

The kernel-doc document a return value of 0 on success - which the code
contradicts because it returns a 1 on success. This doesn't change the
overall behavior because batadv_mesh_init() only checks for negative error
values to detect problems.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 37ccd5464dda..49e60cc0e475 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -5342,7 +5342,7 @@ int batadv_tt_init(struct batadv_priv *bat_priv)
 	queue_delayed_work(batadv_event_workqueue, &bat_priv->tt.work,
 			   msecs_to_jiffies(BATADV_TT_WORK_PERIOD));
 
-	return 1;
+	return 0;
 }
 
 /**
-- 
2.47.3

