Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F011B606A31C
	for <batman@archiver.kernel.org>; Mon,  7 Dec 2026 20:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=VvPSXgWz
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 73ABC80458
	for <batman@archiver.kernel.org>; Mon, 07 Dec 2026 21:08:40 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796674120;
 b=GVmJyMDu1v+dHLWffqd2yjAOqSamHKTpx1ZIz9y/Dsnf6jRH8vsWzXu8YxFzB7qJ2QlKm
 J8zFx8JUr3pJDBHRlM3YhkOwaCFj7HKY2ddGnX6RsRpAJLLnDSH1lNca8L9BOcwAxPkGcNO
 D/8Q2X1Gfj7lcyPKJiu7OKfEna93kiU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796674120; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=FiwZhVeKA/ApzMn1TPj40k65aaxukvkFyOybtH0+82k=;
 b=FuSAEmcHcluLuWyYVzPgYp5DyHjldReEtRzyYXluza2vjwPQ+uSnUtZvimC7t14hBpUFy
 aXXPt1T7VQ1VdJXilCQQ6j9i6khFjR0tPHene2ctfbeOeFVu7nnRlnjk60SRn/zCeC1A6xM
 298NscW5NIblz2sJD01vbBo4D6MOecE=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 0D8908074B
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 07 Dec 2026 21:08:31 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796674112;
	b=Sq/JBpvpNxL6L75rFOj4drwLwFVm28ipvyJf3Y+54enXl1eb8Trx61LukLDtrbFiv0QrdH
	Ag+bZCo0D97182B23QM0n7aHhfHwVYgCgBZ35YxgQPD/JUJVlRXYRspeDAlRDu3Azk471r
	ssIwAPQCOA+7Q7ZVaEjd4KMlkA5d1yk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796674112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=FiwZhVeKA/ApzMn1TPj40k65aaxukvkFyOybtH0+82k=;
	b=LQbABcKg+31EvA8x0qpL+B4QE7s9zAE/OQgeIjFz7ds2m/ZPFf0gZeogpVOLrBoveOfvSt
	qeeEdC2sreW90DxtdGYjboE1rw89ahSA3yqmxVBS0RFfxrb0/KfzCVGVUsNmfx5+P1NRkA
	/+GGHoabpIWla8ltLFNXimFLoxrb1YQ=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=VvPSXgWz;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id B7B881FD15;
	Mon, 07 Dec 2026 20:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796674110;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=FiwZhVeKA/ApzMn1TPj40k65aaxukvkFyOybtH0+82k=;
	b=VvPSXgWzC9NLB9sbpEqT3YW9MCXUVxAcM8y1KLL5JTTMdu2DHt06MG+/xzN/D9/nJz2xUc
	irXvS2TxZXRFiF3jvBtUqYSmo7PcDWmr3o42gkD0/GOTxd35Bv8RbX8QccldbbaAPoImqW
	y3t5rQ6zhln3MeoSwzSTDNO55DVZf/I=
From: Sven Eckelmann <sven@narfation.org>
Subject: [PATCH batadv 00/10] batman-adv: fix kernel-doc highlight
Date: Mon, 07 Dec 2026 21:08:05 +0100
Message-Id: <20261207-kdoc-highlights-v1-0-e585bfd4d99e@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACUSF2sC/y2NSw6CQBBEr0J67SROm+DnKobFfBqm1YBOD8SEc
 HdacFGLqryqmkEoMwncqhkyTSw89GrsoYKQXN+R4age8Ii1tXg1zzgEk7hLL1URE+tzaD06vPg
 TaOudqeXvtngH74qLEzR7LqN/UCi/uT+Z6TPqZdnxZllW239hg5AAAAA=
X-Change-ID: 20261129-kdoc-highlights-d67cfb2a28b3
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3293; i=sven@narfation.org;
 h=from:subject:message-id; bh=p3ATqTIfJnPbmTYnwLCM9IY+lv0/hdiGauscDqG+jdY=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNniQhbRcvtjW9oYt19h/5m6hY+DaRGftOqfC54+5qIZ0
 g5f+lZ1lLIwiHExyIopsuy5kn9+M/tb+c/TPh6FmcPKBDKEgYtTACZS8J7hn5Hz9nPb0uWW3qj/
 9mpF4DcnfVaB3nus7qd7Dtyb3NheeYbhr8DzzPS6Pg+JvnNXLi7as6q+k8koatqF3t9551Svn/T
 VZQUA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: J55QG7QWKHF47547PJ5F7ZWFPCVPDD5P
X-Message-ID-Hash: J55QG7QWKHF47547PJ5F7ZWFPCVPDD5P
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/J55QG7QWKHF47547PJ5F7ZWFPCVPDD5P/>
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
Sven Eckelmann (10):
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

 include/uapi/linux/batadv_packet.h     |  70 +++---
 include/uapi/linux/batman_adv.h        | 194 +++++++++--------
 net/batman-adv/bat_algo.c              |  12 +-
 net/batman-adv/bat_iv_ogm.c            |  86 ++++----
 net/batman-adv/bat_v.c                 |  36 +--
 net/batman-adv/bat_v_elp.c             |  11 +-
 net/batman-adv/bat_v_ogm.c             |  43 ++--
 net/batman-adv/bitarray.c              |   8 +-
 net/batman-adv/bitarray.h              |   7 +-
 net/batman-adv/bridge_loop_avoidance.c | 109 +++++-----
 net/batman-adv/bridge_loop_avoidance.h |   4 +-
 net/batman-adv/distributed-arp-table.c |  72 +++---
 net/batman-adv/distributed-arp-table.h |   2 +-
 net/batman-adv/fragmentation.c         |  31 +--
 net/batman-adv/fragmentation.h         |   4 +-
 net/batman-adv/gateway_client.c        |  29 ++-
 net/batman-adv/gateway_common.c        |   2 +-
 net/batman-adv/hard-interface.c        |  88 ++++----
 net/batman-adv/hard-interface.h        |  19 +-
 net/batman-adv/hash.c                  |   2 +-
 net/batman-adv/hash.h                  |  24 +-
 net/batman-adv/log.c                   |   3 +-
 net/batman-adv/main.c                  |  32 +--
 net/batman-adv/main.h                  |  37 ++--
 net/batman-adv/mesh-interface.c        |  46 ++--
 net/batman-adv/multicast.c             | 240 ++++++++++----------
 net/batman-adv/multicast.h             |  10 +-
 net/batman-adv/multicast_forw.c        | 129 ++++++-----
 net/batman-adv/netlink.c               |  60 ++---
 net/batman-adv/originator.c            |  70 +++---
 net/batman-adv/routing.c               |  90 ++++----
 net/batman-adv/send.c                  |  84 +++----
 net/batman-adv/send.h                  |   4 +-
 net/batman-adv/tp_meter.c              |  90 ++++----
 net/batman-adv/translation-table.c     | 381 ++++++++++++++++----------------
 net/batman-adv/tvlv.c                  |  61 +++---
 net/batman-adv/types.h                 | 386 +++++++++++++++++----------------
 37 files changed, 1324 insertions(+), 1252 deletions(-)
---
base-commit: f5bf4b5cfd327d3eaed40292b3c5a8f21c3dce56
change-id: 20261129-kdoc-highlights-d67cfb2a28b3

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

