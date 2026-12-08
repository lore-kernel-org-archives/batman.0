Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F045606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 08:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpWYg3QG
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 1C28481569
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 09:50:29 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796719829;
 b=mBBDGSpwWScEg8rs7rxzgPnQq+C4cnxWEH4Q6Kz5e+75BGC05LOZGAk/9pHM/Lsxp1x04
 9+OULItpmGYw4VP5HoQ1p4MM/aYXgPR7p01R5ZQKfDE7v39MEvZmZL3PouLN3FTgeQv08o5
 AO68IoJWp43jP92y02SFK96bMh10m5E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796719829; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=a+wlDTFz+Zw8LepWjXvKBBG90faQDzFuDnTdTc1NPTY=;
 b=JeHv2SGrthjXtNHb3jRfXzh2p08/AttYwcIJA3ZPJFFUF0MapeKlybmuzfArvwPL6zHx8
 O6HQNB5K3Jlc6tWYzMiPZWgcxocY1nW0a5LNrMuS50ZiTT/Cb6cTbtxi7nr3N4egxu4Ep/q
 JJhoFbY5WyzCCIcF1bvNoM2BzytW1VM=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: open-mesh.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 3743781490
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 09:50:10 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796719821;
	b=JT/b9/Mf/uKD00MF7eitP6QZwZ/5U/+6Aq7yU6Z1Py8XLsbXjVX22JAl3UsIm13fqiYf5Q
	IzcoB22/QeKRK3RCtTO92T9OuHtYM1KKUSieWOUhDcZBlPqij6DjnEys5p7HT9Y40Lwnky
	HCaEnQb4Hd+MDfED7ZyZlO1vFyktz6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796719821;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a+wlDTFz+Zw8LepWjXvKBBG90faQDzFuDnTdTc1NPTY=;
	b=dYvE2r+AZDFd2MUrOC0iwYqpeYey0PlW8JSz24YbU7acqh/YX9vE3J+k/RM2HEB3rChwXo
	aym41YQr7zYItZawsUqp/R64HhAOF1m7Dvuk8d/CTjx2af8EdtSQpb+PBsaNVB57zY2HTV
	aOKUc0+RI096QiEEW0L2LP3NjLudUzw=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hpWYg3QG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (diktynna.open-mesh.org: domain of
 patchwork-bot+netdevbpf@kernel.org designates 172.105.4.254 as permitted
 sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 339A7623CA;
	Tue,  8 Dec 2026 08:50:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCC3E1F0092B;
	Tue,  8 Dec 2026 08:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719808;
	bh=a+wlDTFz+Zw8LepWjXvKBBG90faQDzFuDnTdTc1NPTY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hpWYg3QGeVitF/Y7pY/Dd/PVNp/3rDTMidt4QecyBB2gaLmYzzvV15N7P7F4zz2N0
	 QjwzpqAYVjr0dHN3FdsH2Lw2/DdTxbRGq0ZO4T6ko+6yqu1M7VixzT4kWiIXL+b4/y
	 bekjuYzBpXVctnNYy7cjtZLVLwUxdfRdj4tUcx2T71VsOut8ux+D7ojuC8aPKaxVdt
	 qwiI63iK7DJSWCJe7cjdz34Hk9jcSvhqOHKqI73DvKJ3zgVSlgCom22+kP9cCfbLTV
	 YlBq1RLP0zxqsuL5xcgnhW8X8J3xVBGGv43Qgnaaonxr4St8GmbtFT8Iv1RlwOYqdx
	 qWARQfytxJm3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3DF23924A7C;
	Tue,  8 Dec 2026 08:50:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next 01/15] Revert "batman-adv: tt: drop ADD+DEL
 events of
 never announced clients"
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179671980765.572336.1984646538792859193.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 08:50:07 +0000
References: <20261206163954.1957972-2-sw@simonwunderlich.de>
In-Reply-To: <20261206163954.1957972-2-sw@simonwunderlich.de>
To: Simon Wunderlich <sw@simonwunderlich.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 b.a.t.m.a.n@lists.open-mesh.org, sven@narfation.org, sashiko-bot@kernel.org
Message-ID-Hash: LKRPPO3Z3CTI6JEK4ALO7UW577VMOO7Z
X-Message-ID-Hash: LKRPPO3Z3CTI6JEK4ALO7UW577VMOO7Z
X-MailFrom: patchwork-bot+netdevbpf@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-b.a.t.m.a.n.lists.open-mesh.org-0;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-1;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-2;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-3; emergency; member-moderation
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/LKRPPO3Z3CTI6JEK4ALO7UW577VMOO7Z/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Sven Eckelmann <sven@narfation.org>:

On Sun,  6 Dec 2026 17:39:40 +0100 you wrote:
> From: Sven Eckelmann <sven@narfation.org>
> 
> This reverts commit a859ae9d28de739ad791a5f83482808665d706f9.
> 
> The reverted commit assumed that the other nodes never heard about a
> client whose initial ADD is still queued. This is wrong for a roamed
> client. The previous originator already got a ROAMING_ADV when the local
> entry was inserted:
> 
> [...]

Here is the summary with links:
  - [net-next,01/15] Revert "batman-adv: tt: drop ADD+DEL events of never announced clients"
    https://git.kernel.org/netdev/net-next/c/13b9ce09ce6f
  - [net-next,02/15] batman-adv: remove unused debug log setup declarations
    https://git.kernel.org/netdev/net-next/c/f825b25e79c3
  - [net-next,03/15] batman-adv: tt: don't allocate for updates of queued local changes
    https://git.kernel.org/netdev/net-next/c/2625a04e8b8f
  - [net-next,04/15] batman-adv: tt: fix return value of batadv_tt_init
    https://git.kernel.org/netdev/net-next/c/0d5f9b5aa492
  - [net-next,05/15] batman-adv: tt: commit sync flags of local entries with their ADD
    https://git.kernel.org/netdev/net-next/c/6045a2214b1f
  - [net-next,06/15] batman-adv: tt: limit response for other node to single TVLV size
    https://git.kernel.org/netdev/net-next/c/9fcba998a587
  - [net-next,07/15] batman-adv: tvlv: don't send unicast TVLV with truncated length
    https://git.kernel.org/netdev/net-next/c/85076dd71aeb
  - [net-next,08/15] batman-adv: bat_v: don't compare throughput of neighbors by subtraction
    https://git.kernel.org/netdev/net-next/c/67e12091cf8d
  - [net-next,09/15] batman-adv: mcast: document rtr want lists in want_lists_lock
    https://git.kernel.org/netdev/net-next/c/8aa43c24f21a
  - [net-next,10/15] batman-adv: tt: sync requirements of unhash helpers for local entries
    https://git.kernel.org/netdev/net-next/c/94fe57c741e4
  - [net-next,11/15] batman-adv: tt: clarify uncounted state of new local entries
    https://git.kernel.org/netdev/net-next/c/e242408d6cf5
  - [net-next,12/15] batman-adv: tt: mention purge of pending clients as concurrent removal
    https://git.kernel.org/netdev/net-next/c/ffde92c2e049
  - [net-next,13/15] batman-adv: unify kernel-doc about refcount of returned objects
    https://git.kernel.org/netdev/net-next/c/b75e67c0272e
  - [net-next,14/15] batman-adv: fix typos in kernel-doc
    https://git.kernel.org/netdev/net-next/c/6be09aeedc43
  - [net-next,15/15] batman-adv: correct kernel-doc of return values
    https://git.kernel.org/netdev/net-next/c/a450dfb62857

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


