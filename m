Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7A4606A32D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=bnpHBCxv
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 6DA9F812B1
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:17:38 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750258;
 b=So8iPUuF6tcvUYTJiW3NxfvAIij3WUCqALNG7A5rGPy3nbB9QAlZfyYxSIdZUR+ocwTjx
 kbMO8hRAgW3+fJUxtlQdbacG1ZE3uwVzb6QRJn/eaueUtEqSWQZyWOUsAgFvrlSBXR30jOs
 UMaH8sL74fs8XzYcwTR0t3dF2bAo9Bw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750258; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=NhYamZzVgBffoxFmnhxK8JsjKUPgsopZCY7fU4AkFxM=;
 b=gWfLtuIdgWkYOfUljsWRp+aujxdtBcrhZRwbv6zlkneHwybDBBlByxS65HvwnINheO6CX
 A+mX0qLTglNa+IVl9+DXc+bp3+l6NSlzrYPjzCv/gYOyBwQoaXSGoW4SXCRp8/Bt5QYR3R3
 xn/+qCgYxIQBLDpdqGiCyKjBs7lfWuQ=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id D168B812B1
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:29 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750249;
	b=jfE6lw2U0i023EfILbKck2IqY+aCfaWa0y5qQUN+EXDXxe4cfrOvoq6VZMq0pZ2ay9f4cL
	dKkiIWbsmHQSprs/05FaI3yahPRKX4Z4hDLqTzdmnjzKqvVVPk8p+DUN5wAUzEFoVt+B2z
	50moe6T1nBNFSR5KNo3fn9ySIzhgSyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750249;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=NhYamZzVgBffoxFmnhxK8JsjKUPgsopZCY7fU4AkFxM=;
	b=pHBkFa5A+sW6F+JjzlCkrwZgkjReHe5YgaXFeMzM9edrN3ttwiGiXLm6WMhnZuw10k/GfO
	PYixYumUwSS+CfbQTVeBc4D40FFQbXCpJkD7nQINNyqWdUkLuca7BM6j6VumpFVt/Ye45V
	0T9PuZpzHhNWZfXleWKsXW6osAygZ88=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=bnpHBCxv;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id E0057203B7;
	Tue, 08 Dec 2026 17:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750249;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=NhYamZzVgBffoxFmnhxK8JsjKUPgsopZCY7fU4AkFxM=;
	b=bnpHBCxv62Wb8E8X01PbPI+7PUz4dvGP2vA7roN3mHenJF/xQ3zX9A3y7i4rb53mvzhn6P
	cXI1zwSrocRD2SujwPMCwvjnkpOjPWvMqx+mvdjc+QaiotKN9Ys4rnD9d9S1Dgvq+uhVYB
	mhDcmOHrSi4rS16ZvfMHnjFbFV01pjQ=
From: Sven Eckelmann <sven@narfation.org>
Subject: [PATCH batadv v2 00/11] batman-adv: fix kernel-doc highlight
Date: Tue, 08 Dec 2026 18:17:18 +0100
Message-Id: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJ47GGsC/2WPzQ7CIBCEX8XsWUyL9s+T72F64GcpqCkKlGiav
 ruUevOwh9nMfjM7g0dn0MN5N4PDaLyxYxJ0vwOh2TggMTJpoAWty5J25C6tINoM+pEmeCLrRih
 OGW35EdLV06Ey70y8AmeByQj9tvcTv6EIK+7ndPiaUmTY7KtNGx+s++Q+scyQHE2L5i86lqQgW
 LUVV/Ikuw4vI3OKhfTCwboB+mVZvuZE6uThAAAA
X-Change-ID: 20261129-kdoc-highlights-d67cfb2a28b3
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3893; i=sven@narfation.org;
 h=from:subject:message-id; bh=Xw2dcFcRBI+58Cvh+elxEv78ZAmeUnjjB4kvxZGsgRk=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1kuyfm2OfSkuUW28e8Y1MTGzxHOLpkzmeetpe0RRd
 /eStKJ7HaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJiFsy/FNbcIf3b+rBrTw1
 Ume1L76fIyIYZySsJRx40ib3zQsRjcWMDMs3f/H6Ia8QLiuRoVxhcvunjfGyfnWvaWueGF37y+k
 xiRkA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: TGJEYXC3JLIWPH4GDD3CQ2E4SDD6E4TE
X-Message-ID-Hash: TGJEYXC3JLIWPH4GDD3CQ2E4SDD6E4TE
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/TGJEYXC3JLIWPH4GDD3CQ2E4SDD6E4TE/>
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

The linux kernel-doc format actually provides highlighting for various
things like constants, structs, enums, members, ...
batman-adv mostly didn't use this feature but I've tried in the recent
patches to add them when changing existing kernel-doc.

Let us just change everything to keep everything in sync.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
Changes in v2:
- also mark constants NOTIFY_DONE, IFLA_INFO_DATA, U16_MAX
  https://sashiko.dev/#/patchset/20261207-kdoc-highlights-v1-0-e585bfd4d99e%40narfation.org?part=3
- avoid extra indentation in inline kernel-doc to not break restructured
  text generation:
  https://sashiko.dev/#/patchset/20261207-kdoc-highlights-v1-0-e585bfd4d99e%40narfation.org?part=10
- fix docutils warnings due to restructuredtext errors in some comments
- Link to v1: https://patch.msgid.link/20261207-kdoc-highlights-v1-0-e585bfd4d99e@narfation.org

---
Sven Eckelmann (11):
      batman-adv: use ReST lists for lists in kernel-doc
      batman-adv: mark type and function references in kernel-doc
      batman-adv: mark constants in kernel-doc
      batman-adv: mark true and false in kernel-doc
      batman-adv: mark parameter references in kernel-doc
      batman-adv: tt: fix misplaced colon in kernel-doc of dump helper
      batman-adv: move locking requirements to Context section of kernel-doc
      batman-adv: mcast: don't use kernel-doc marker for normal comments
      batman-adv: follow kernel-doc format for functions and macros
      batman-adv: align continuation lines of kernel-doc descriptions
      batman-adv: fix ReST markup in kernel-doc descriptions

 include/uapi/linux/batadv_packet.h     |  70 +++---
 include/uapi/linux/batman_adv.h        |  86 ++++----
 net/batman-adv/bat_algo.c              |  12 +-
 net/batman-adv/bat_iv_ogm.c            |  86 ++++----
 net/batman-adv/bat_v.c                 |  36 ++--
 net/batman-adv/bat_v_elp.c             |  11 +-
 net/batman-adv/bat_v_ogm.c             |  43 ++--
 net/batman-adv/bitarray.c              |   8 +-
 net/batman-adv/bitarray.h              |   7 +-
 net/batman-adv/bridge_loop_avoidance.c | 109 +++++-----
 net/batman-adv/bridge_loop_avoidance.h |   4 +-
 net/batman-adv/distributed-arp-table.c |  72 +++----
 net/batman-adv/distributed-arp-table.h |   2 +-
 net/batman-adv/fragmentation.c         |  31 +--
 net/batman-adv/fragmentation.h         |   4 +-
 net/batman-adv/gateway_client.c        |  29 ++-
 net/batman-adv/gateway_common.c        |   2 +-
 net/batman-adv/hard-interface.c        |  90 ++++----
 net/batman-adv/hard-interface.h        |  15 +-
 net/batman-adv/hash.c                  |   2 +-
 net/batman-adv/hash.h                  |  24 +--
 net/batman-adv/log.c                   |   3 +-
 net/batman-adv/main.c                  |  32 +--
 net/batman-adv/main.h                  |  33 +--
 net/batman-adv/mesh-interface.c        |  48 ++---
 net/batman-adv/multicast.c             | 240 +++++++++++----------
 net/batman-adv/multicast.h             |   6 +-
 net/batman-adv/multicast_forw.c        | 129 ++++++-----
 net/batman-adv/netlink.c               |  56 ++---
 net/batman-adv/originator.c            |  70 +++---
 net/batman-adv/routing.c               |  90 ++++----
 net/batman-adv/send.c                  |  84 ++++----
 net/batman-adv/send.h                  |   4 +-
 net/batman-adv/tp_meter.c              |  90 ++++----
 net/batman-adv/translation-table.c     | 383 +++++++++++++++++----------------
 net/batman-adv/tvlv.c                  |  63 +++---
 net/batman-adv/types.h                 | 311 +++++++++++++-------------
 37 files changed, 1211 insertions(+), 1174 deletions(-)
---
base-commit: f5bf4b5cfd327d3eaed40292b3c5a8f21c3dce56
change-id: 20261129-kdoc-highlights-d67cfb2a28b3

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

