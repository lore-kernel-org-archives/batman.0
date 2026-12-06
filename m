Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A1B606A31F
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=rL4BSFFS
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 3673D85470
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:42:45 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575365;
 b=OgRl01Ea0T2ysriBdc5NIlp4KxlCt3kpCFZEZvroE18c7f4VPNp8ZQtwrCwRzaVpOE8e1
 BH2t/61lcRs2rByt9rMXNRFXKncEeRW6zivzA0fIEYvoKvk7lF7gy5DZQLFOLn+a7sjOxpj
 sE8oFjtvW2IHinwxogjPHkFpbZPEo2Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575365; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=O6Jomsg/c7m65EVQoiKftMat4t/KV0MwM4/HeV63Tp0=;
 b=sCWzCN9njURkWQF0Gpb+aQGoC1KdFQmuZ/gcePo+wTh3QkzYXcR84rCit3uMSo0N9CL8t
 SV5SqqnDIek/0CDEMJ+SO+gm/dKjHuKKrkNr36NOxZXTZxSVS4P2iKwMRh+z0cYftNcTuk4
 iaNsF0mc/QU0YlX3IditgUZcivfAaZ8=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 805BA8430A
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:39:56 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575206;
	b=SmbYMGcHKsIakAIhi/bfnOlBi61xQl47H3k//wqx1toTkLR+eBVbI6mbRK3zFO1x0RRSCF
	J/Hg0s52AB8x9UqXOaCTwcAsbBTNr4AvrpJt2arcv6XOkkNKfCEcd5dOKSZvcoCpO91DXL
	1cN5IqsBHK4hltj45jbM67sivGs2Fj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=O6Jomsg/c7m65EVQoiKftMat4t/KV0MwM4/HeV63Tp0=;
	b=Un4AmKHMRAeEYLcbhMDL2TKMR8aDvNEiF6Cqxoc/L3QqoHQHwZClLxj/4aj0409ibNTRBT
	T0y5tX6DOo0XARbR9T3hx9kVURxcB9sLsfcPPFhcAPqFB59S2GAuSiK3ObjBCakiWuEH75
	/TkUFuWGxnGlQUkA3og5Q0iejisKTlI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=rL4BSFFS;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300FA272Fff8092f7DFC00A5aA0eB.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 660F2FA004;
	Sun, 06 Dec 2026 17:39:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=O6Jomsg/c7m65EVQoiKftMat4t/KV0MwM4/HeV63Tp0=;
	b=rL4BSFFSIq34K9UC+ho8zVhB+l58jtuIl+Xycm0+tzrH93M2ZRCr8T3yDaTZg7IpHEMeSt
	R03RrL72myOVtUBV2UZSk9SADb2C6McYhIh7tgxsTgTHtXizADvdYRdy1sTTZ8PsUBDsY2
	B75/++IpzaQ8EavBLF3xhwNsrGesdlF6a5f79TG7BJjD0Bs5W/yAi2M2shlxDAEUP4nLZ3
	QZFT1V0iuwC8137ABNWVaazc2ME32K5StZIkhR7mKfBUo8edIxSvmcYNIekkSA62FYLBVQ
	TUg+FO7xLvqxgip7Y/VOozTrvasrFf8co8cpbPq41uG+3BskkeZOk11Ugiggfw==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 00/15] pull request for net-next: batman-adv
 2026-12-06
Date: Sun,  6 Dec 2026 17:39:39 +0100
Message-ID: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: YOZAO34LEUPI7E46PRTDMTF5U4X7HZRO
X-Message-ID-Hash: YOZAO34LEUPI7E46PRTDMTF5U4X7HZRO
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/YOZAO34LEUPI7E46PRTDMTF5U4X7HZRO/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear net maintainers,

here is another cleanup pull request of batman-adv to go into net-next.

Please pull or let me know of any problem!

Thank you,
      Simon

The following changes since commit a859ae9d28de739ad791a5f83482808665d706f9:

  batman-adv: tt: drop ADD+DEL events of never announced clients (2026-11-20 08:33:06 +0100)

are available in the Git repository at:

  https://git.open-mesh.org/batadv.git tags/batadv-next-pullrequest-20261206

for you to fetch changes up to a450dfb628572d6f87ad95220943b2fe7af950ca:

  batman-adv: correct kernel-doc of return values (2026-12-06 17:02:23 +0100)

----------------------------------------------------------------
This cleanup patchset includes the following patches, all by
Sven Eckelmann:

- "batman-adv: tt: drop ADD+DEL events of never announced clients"
  reverted (from last pull request, issues with roaming clients)

- remove unused debug log setup declarations

- tt: don't allocate for updates of queued local changes

- tt: fix return value of batadv_tt_init

- tt: commit sync flags of local entries with their ADD

- tt: limit response for other node to single TVLV size

- tvlv: don't send unicast TVLV with truncated length

- bat_v: don't compare throughput of neighbors by subtraction

- kernel doc fixes and clarifications (7 patches)

----------------------------------------------------------------
Sven Eckelmann (15):
      Revert "batman-adv: tt: drop ADD+DEL events of never announced clients"
      batman-adv: remove unused debug log setup declarations
      batman-adv: tt: don't allocate for updates of queued local changes
      batman-adv: tt: fix return value of batadv_tt_init
      batman-adv: tt: commit sync flags of local entries with their ADD
      batman-adv: tt: limit response for other node to single TVLV size
      batman-adv: tvlv: don't send unicast TVLV with truncated length
      batman-adv: bat_v: don't compare throughput of neighbors by subtraction
      batman-adv: mcast: document rtr want lists in want_lists_lock
      batman-adv: tt: sync requirements of unhash helpers for local entries
      batman-adv: tt: clarify uncounted state of new local entries
      batman-adv: tt: mention purge of pending clients as concurrent removal
      batman-adv: unify kernel-doc about refcount of returned objects
      batman-adv: fix typos in kernel-doc
      batman-adv: correct kernel-doc of return values

 net/batman-adv/bat_iv_ogm.c            |  15 +-
 net/batman-adv/bat_v.c                 |  10 +-
 net/batman-adv/bat_v_elp.c             |   4 +-
 net/batman-adv/bridge_loop_avoidance.c |  14 +-
 net/batman-adv/distributed-arp-table.c |  13 +-
 net/batman-adv/hard-interface.c        |   2 +-
 net/batman-adv/hash.h                  |   2 +-
 net/batman-adv/log.h                   |  18 --
 net/batman-adv/main.c                  |   2 +-
 net/batman-adv/mesh-interface.c        |   4 +-
 net/batman-adv/multicast.c             |   6 +-
 net/batman-adv/multicast_forw.c        |   9 +-
 net/batman-adv/originator.c            |  29 ++--
 net/batman-adv/routing.c               |   5 +-
 net/batman-adv/send.c                  |  12 +-
 net/batman-adv/tp_meter.c              |   4 +-
 net/batman-adv/translation-table.c     | 301 +++++++++++++++------------------
 net/batman-adv/tvlv.c                  |  11 +-
 net/batman-adv/types.h                 |  17 +-
 19 files changed, 217 insertions(+), 261 deletions(-)
