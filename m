Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5799606A33A
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=jMCbc+gB
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 5E49F858E1
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:44:17 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575457;
 b=GU1Rd8OiGM6BkZxHHGbfZHW5YwuudY8Qx2Bv++Rcc4ZnCVcWPhTP6Tap2i7D68Mqi2/lv
 4qtJrWBvN0XVZrfVrPxA09yIH2th5d3QEFfTzNjOfuvk8LMu+X7WLcgHy6iN6PUBhF+RXar
 sSkAcpij45p0ab4o4Enzk51lNPY7UpA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575457; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=u716z6L0QPmvjGK2V1BWDqIw0EvlUQFQZ/zVJrh0pxo=;
 b=LstVjIqYCej412AAvV82weAGw9qyA36DgJJmb5CkKHaJdtYeW+q9fJfphRSJxh9q3F1+H
 ZegK2pyDEXmnjt4yqPIfV41f2XlrpSDFlbJ6ABqIazvzJx/ViaT/bD5SfUMGKGgF6thS6HI
 kNNlAVb7CrAHaQKxVH0TuP6AMlmqWfU=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id D67CA844DB
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:39:57 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575207;
	b=njYObdOoDlR/amzkb5xpbN/xesunC0SKcYjnXsBvBiyLwVCa6V5ioDo/mQaQkZUb8D8aPf
	ZMuAZ0t9bGIKWscl2kAkLWQSf/B74f0hzY3XqlGR2sq4vKcOVuBZQyvr5FZQzjwxR/hxwh
	Z0vrDnPOjvm7wBb3S++ekkC7UaTeA0Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u716z6L0QPmvjGK2V1BWDqIw0EvlUQFQZ/zVJrh0pxo=;
	b=k4OpALhXjfNYE4gnUwRym7GsGfrmvp8eb4eE+yDrAtIKyNTYi5z5446aRA4yeh6dJfK7Q4
	qocxNSWTOeyOXYqPXkeRSkUYFaDajPsIs6SAF7A4TTuT3nKwsNOl1VXiF7EusVz3SycVKe
	xuL9uwo5CFywUC9CJ2AG2++xdmq/fuA=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=jMCbc+gB;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fa272FFf8092f7dfc00a5AA0Eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 367F2FA114;
	Sun, 06 Dec 2026 17:39:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575197;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u716z6L0QPmvjGK2V1BWDqIw0EvlUQFQZ/zVJrh0pxo=;
	b=jMCbc+gBrcn84QCWCnlP2w9ONVIV4Xn8Glv4R0yYbfF7cEpW2P4NSQ6SVj5y+Qy4wsHErU
	+RVMzHzSW5zDaBDmxOPWEyz26WH+Ua6zb5Zi0xXffHG7uZxjxBArxcmoy2hv1I7lHEyR9t
	XZ4b8lmOJI3qUK6DJMS3hHV9jOslWM6aD0bVWKJ+S2876/tVrE87j9XXFZdrVFCz8AMqQW
	n9lF4kCGNKTJ0DbKWIoU5z2Oq2D4wyW9C7nlniTL2n/ga4e32l7k2k8DkbsKUn8Aeo5GBu
	p5BwP5k3zylQE7y8XKC3nx4wMdV3hermoh7692WRZYYwpJHpGVMexOe4SQPJXw==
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
Subject: [PATCH net-next 02/15] batman-adv: remove unused debug log setup
 declarations
Date: Sun,  6 Dec 2026 17:39:41 +0100
Message-ID: <20261206163954.1957972-3-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: QHVUBOK6JKKZHG2TZ7S7TJU7C7K56BT3
X-Message-ID-Hash: QHVUBOK6JKKZHG2TZ7S7TJU7C7K56BT3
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/QHVUBOK6JKKZHG2TZ7S7TJU7C7K56BT3/>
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

The commit aff6f5a68b92 ("batman-adv: Drop deprecated debugfs support")
removed batadv_debug_log_setup() and batadv_debug_log_cleanup(). Their
declarations and the inline stubs for !CONFIG_BATMAN_ADV_DEBUG were kept
in log.h. Nothing uses them anymore. Remove them.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/log.h | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/net/batman-adv/log.h b/net/batman-adv/log.h
index 9f3aed826dea..03a48d9ef889 100644
--- a/net/batman-adv/log.h
+++ b/net/batman-adv/log.h
@@ -14,24 +14,6 @@
 #include <linux/compiler.h>
 #include <linux/printk.h>
 
-#ifdef CONFIG_BATMAN_ADV_DEBUG
-
-int batadv_debug_log_setup(struct batadv_priv *bat_priv);
-void batadv_debug_log_cleanup(struct batadv_priv *bat_priv);
-
-#else
-
-static inline int batadv_debug_log_setup(struct batadv_priv *bat_priv)
-{
-	return 0;
-}
-
-static inline void batadv_debug_log_cleanup(struct batadv_priv *bat_priv)
-{
-}
-
-#endif
-
 /**
  * enum batadv_dbg_level - available log levels
  */
-- 
2.47.3

