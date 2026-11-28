Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C666A606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=dIBdMd9b
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id E7B308430A
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:33:02 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876382;
 b=IyYy2yrhbONYRDC2YIbwkj/Tys1rlRYF3dOsRZEAHt8oY5ekdDRQWNHtSTVqH+6lu+wwg
 Ob6BdS8ivt9aRn0W4dERv5Ozjxnc4/bw5aphSoHEWbUOORMLzyfK8ACzZwk8lOTe9+IY4rY
 /xoRaVdiezU13455Y58CkIWgAXl8XX4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876382; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=aSL2MapMMGEj88K7XH+KEGZCss87X+aqAIFjE8dh/7M=;
 b=zrYZPsVlpom2xcSm1HT6sf5E79UAOotdwpg7NtD316Fgwucy6JAcOL5By2gQIlz8YUw5u
 xQoOhUlr1+HqDvQYohoSMqizY/mt8AJGICTYyjAsTW3e5LBedXvXrlofkcWhBr/qne25gBg
 Yx+UDLF6Y0RD/AsP4BaZng3G9K/ryy4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 47353810A5
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:32:45 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876375;
	b=vnUZ/Hrovbo5Lh9EzPGiV4mLVG7T3OYNp6A+C0mODWpPBOrWIGfpo9sw6KtSerdTvJdjtX
	P6W14aJBebNYJGpoJtvRoSpxpSBHZdOlOECmrPJ5iF9uWzxDz/GrAzhIfDZg69jdSD62+x
	ss39/Zwf2TccieBniqK7iv9BY/m/WCs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876375;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=aSL2MapMMGEj88K7XH+KEGZCss87X+aqAIFjE8dh/7M=;
	b=v1QB6jFPpe0OqoPYx/tpEhWdxJNkwYkXo1/e4YHKZm8L9ipDfqdGPVjkOCeKF3i4Iah5X7
	UrDtQ4XsdQhBARFaaqyrpdzDe10+kRCXk0NEdKfdyhVQJN2tu2Z/HECWXRelWgQbkee9MN
	FO2Os8vGdUSLl7LURGbck6ImLdw/bPw=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=dIBdMd9b;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 39DF91FEB6;
	Sat, 28 Nov 2026 14:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876364;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=aSL2MapMMGEj88K7XH+KEGZCss87X+aqAIFjE8dh/7M=;
	b=dIBdMd9bcluJoeEcu0NoRucOHf0zE/fkMHV1kn9Rq8GlZYqwIJ04RUgwj1C0zfScTkBzEW
	SuImIy9WJfg5MExL2EfN9Rjvi+lvlOnpe+Fl1XZ6BHFfbTvFAsiaofBItR2VniYUwTPNIL
	0iosI7dXYzLMjRGgU1UHfyWq9IM7Xag=
From: Sven Eckelmann <sven@narfation.org>
Subject: [PATCH batadv 0/9] batman-adv: random kernel-doc cleanups
 2026-11-28
Date: Sat, 28 Nov 2026 15:32:35 +0100
Message-Id: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAATmCmsC/yWMQQqDMBBFryKz7kCTRdBepXSRTEZNW6LMJCKId
 2/abj68D+8doCyJFW7dAcJb0rTkBubSAc0+T4wpNgZ7tc4Y2+MrLoRjlTKzIL3Z57oqkhuiDb1
 xbaC5q/CY9l/3DsEXHzd4/H+t4clUvlE4zw+xOnoHgQAAAA==
X-Change-ID: 20261128-kdoc-further-cleanups-c69d2b8162b8
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2514; i=sven@narfation.org;
 h=from:subject:message-id; bh=c0MWrNM3fNp2ZH2DyrSlRPBhG71BDL7tF4k5qiUDJTI=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlcz1iNGy/1BrmmCQgJWX4J2xqxUG8Tj5uCwpJQowMCF
 2TfZ+3qKGVhEONikBVTZNlzJf/8Zva38p+nfTwKM4eVCWQIAxenAEzkkBvDf/8//4323T+UffQA
 Q5XSvibNd0snZ14Mct8jNzet6Faq8AtGhh/WRde4HxlPXM28+ljfnf8HGD4X8UibStbpTZyay3N
 hHQ8A
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: PDK4CJBYAQA4UMXGNDGFOD5Q4EM75QEL
X-Message-ID-Hash: PDK4CJBYAQA4UMXGNDGFOD5Q4EM75QEL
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/PDK4CJBYAQA4UMXGNDGFOD5Q4EM75QEL/>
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

While going through the Sashiko kernel-doc reports [1], a couple of other
problems were noticed. Unfortunately, this escalated quickly again...

[1] https://lore.kernel.org/r/20261125-sashiko-kdoc-2026-11-24-v2-0-d26231bfcbd3@narfation.org

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
Sven Eckelmann (9):
      batman-adv: fix typos in kernel-doc
      batman-adv: correct kernel-doc of return values
      batman-adv: correct kernel-doc of function parameters
      batman-adv: correct function descriptions in kernel-doc
      batman-adv: correct kernel-doc of structs and netlink attributes
      batman-adv: tp_meter: correct initial RTO in comment
      batman-adv: don't mention lists in kernel-doc of release functions
      batman-adv: document skb ownership in kernel-doc
      batman-adv: document locking requirements in kernel-doc

 include/uapi/linux/batman_adv.h        | 13 ++++-----
 net/batman-adv/bat_iv_ogm.c            | 31 ++++++++++++---------
 net/batman-adv/bat_v.c                 |  5 ++--
 net/batman-adv/bat_v_elp.c             |  8 +++---
 net/batman-adv/bat_v_ogm.c             |  4 ++-
 net/batman-adv/bridge_loop_avoidance.c | 32 ++++++++++-----------
 net/batman-adv/distributed-arp-table.c | 30 ++++++++++----------
 net/batman-adv/fragmentation.c         |  6 ++--
 net/batman-adv/fragmentation.h         |  2 ++
 net/batman-adv/gateway_client.c        |  4 +--
 net/batman-adv/hard-interface.c        | 22 +++++++++------
 net/batman-adv/hash.h                  |  2 +-
 net/batman-adv/main.c                  |  2 +-
 net/batman-adv/mesh-interface.c        |  6 ++--
 net/batman-adv/multicast.c             | 34 +++++++++++++++--------
 net/batman-adv/multicast_forw.c        | 15 ++++------
 net/batman-adv/originator.c            | 27 +++++++++---------
 net/batman-adv/routing.c               |  2 +-
 net/batman-adv/send.c                  | 32 ++++++++-------------
 net/batman-adv/send.h                  |  4 +++
 net/batman-adv/tp_meter.c              | 33 ++++++++++++----------
 net/batman-adv/translation-table.c     | 51 +++++++++++++++++++---------------
 net/batman-adv/tvlv.c                  | 10 +++----
 net/batman-adv/types.h                 | 38 ++++++++++++++-----------
 24 files changed, 225 insertions(+), 188 deletions(-)
---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261128-kdoc-further-cleanups-c69d2b8162b8

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

