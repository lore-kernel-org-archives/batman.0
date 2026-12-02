Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B562F606A32A
	for <batman@archiver.kernel.org>; Wed,  2 Dec 2026 16:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPOG7hKq
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 12EA084235
	for <batman@archiver.kernel.org>; Wed, 02 Dec 2026 17:30:20 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796229020;
 b=YpBAMR386ACm3trLyPmDzHoNoFL+Cg4XUnF4TvuMbFHgg2akX69J80yXm2nRbRsZAmW4j
 nSNvkuwhkgWVWcCwgmnGpubPOUcGryuzoIWKMkNAq6I1c2hk4CRfv6EY55HbWsZ+kNuQNzw
 IQKR0AbFf1HuI9vzyQMseEkvhubWuS8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796229020; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=mIIQZbaoL92qM+iiNmgUanXqii0tEYjS7qwbj2iPIZk=;
 b=VdnUC5IdGU4wBON6Vn4ymoFc7HcikrFMC8lzBi1CYIyahZlOsR8QzU4l7fNvUMW6qFyWk
 f2ZzKXyqKytkeTm/oxlQEH69HqVkDBjUA8DTGVLsWGu1dFMAdvJERGaY08Q5Vqe9ZJAxHt8
 uQenNrcfNbkmzvqEAQuwVwgHcXMh69M=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: open-mesh.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 24386816D9
	for <b.a.t.m.a.n@lists.open-mesh.org>; Wed, 02 Dec 2026 17:30:10 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796229011;
	b=CRQU3tq2TN+BlvG6TMb8T9l0rPo0qSbFDGYoCmEaQ2/WjKGJW4FqBEnI20S0n6Gxs2tMUb
	t85jqDKXygz9UZz7DRwpe2n7zhuY6n4msk4Ay2s4FM+aLwldZlyJmoy8lQQoGbQ7/pMfg9
	/IPPE0SQDrOQKXUinBgV5zUbVe/juoE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796229011;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mIIQZbaoL92qM+iiNmgUanXqii0tEYjS7qwbj2iPIZk=;
	b=toYW1mckyRFJu8KwYutSa1ZGY1zg+dBP7nrczpohkx9z0ANlyd48DYAYOEP1v7AhD2vxSN
	vsAE5xsDXmFClOCIlx6uLzMCWVbfNjW2sB2n+W2H0FBziy1Nh9hp0LfjjDB8XNkRRsszRw
	3NAHyq5883Z+aahAg40qqiq9ZVAtiYk=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hPOG7hKq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (diktynna.open-mesh.org: domain of
 patchwork-bot+netdevbpf@kernel.org designates 2600:3c0a:e001:78e:0:1991:8:25
 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB58741A9C;
	Wed,  2 Dec 2026 16:30:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8671F00893;
	Wed,  2 Dec 2026 16:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229008;
	bh=mIIQZbaoL92qM+iiNmgUanXqii0tEYjS7qwbj2iPIZk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hPOG7hKqCwQjGHpblPPMw6srVxQFzYkvBrMaulQE427cE58Ma9Pf9ALLfKf5XKgrM
	 IQXRWAQ2/8xvF5dxb0RTiNUMuIHfYhgMOR3zhDFmEQ4K/CxTuihnQVVeU0HlRwmzIA
	 3Iy6CHaSe7CzTDQWvuK7EtnQZd861j8MZTokZbNP6u9K+NV6cbRSK+bu8DCyD1a01k
	 ARZ7B8ZX5t3wauJaV+BjOUB4JH5XSHhSPoNXbGiJ8VikhCSkZgSaOdWonWz3vOWqEO
	 s7K4d0TEgApB1t8cidb6/tplP2/ETS4Rc20oZfsQ9Ssp0EawPyUAg1hqvhAf6HT+r6
	 hlhjKcm/1IrJg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 719573808235;
	Wed,  2 Dec 2026 16:30:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next 01/15] batman-adv: document refcount of returned
 objects
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179622900725.2041121.14566902144003903113.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 16:30:07 +0000
References: <20261123171827.3294525-2-sw@simonwunderlich.de>
In-Reply-To: <20261123171827.3294525-2-sw@simonwunderlich.de>
To: Simon Wunderlich <sw@simonwunderlich.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 b.a.t.m.a.n@lists.open-mesh.org, sven@narfation.org
Message-ID-Hash: 36OIEWGXJOX3P2S3DZSSWAFGKPWHP7LA
X-Message-ID-Hash: 36OIEWGXJOX3P2S3DZSSWAFGKPWHP7LA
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/36OIEWGXJOX3P2S3DZSSWAFGKPWHP7LA/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Sven Eckelmann <sven@narfation.org>:

On Mon, 23 Nov 2026 18:18:13 +0100 you wrote:
> From: Sven Eckelmann <sven@narfation.org>
> 
> Callers of lookup, get and create functions have to know whether they own a
> reference to the returned object (and have to release it with the matching
> batadv_*_put() or dev_put()), or only borrow it. Some functions document
> this already (e.g. "(with increased refcnt)" or "The object is returned
> with refcounter increased by 1."), but many say nothing.
> 
> [...]

Here is the summary with links:
  - [net-next,01/15] batman-adv: document refcount of returned objects
    https://git.kernel.org/netdev/net-next/c/07b98ba7d5de
  - [net-next,02/15] batman-adv: mcast: use mla_lock also during mcast_free
    https://git.kernel.org/netdev/net-next/c/40852b3a0a7d
  - [net-next,03/15] batman-adv: mark functions inheriting critical sections
    https://git.kernel.org/netdev/net-next/c/142c790745e3
  - [net-next,04/15] batman-adv: bla: register own backbone gw when claiming for local node
    https://git.kernel.org/netdev/net-next/c/0994dfc159da
  - [net-next,05/15] batman-adv: tt: unhash local entries with hlist_del_init_rcu()
    https://git.kernel.org/netdev/net-next/c/32fea7fd5141
  - [net-next,06/15] batman-adv: tt: refresh local entry in single flags_lock section
    https://git.kernel.org/netdev/net-next/c/881e9e9ff306
  - [net-next,07/15] batman-adv: tt: don't remove unhashed local entries
    https://git.kernel.org/netdev/net-next/c/f4d8a1464ac3
  - [net-next,08/15] batman-adv: tt: don't queue local events for unhashed entries
    https://git.kernel.org/netdev/net-next/c/bd1773ed71f8
  - [net-next,09/15] batman-adv: tt: remove unannounced local entries via pending state
    https://git.kernel.org/netdev/net-next/c/f6a800719724
  - [net-next,10/15] batman-adv: tt: keep local entry unchanged when ADD can't be queued
    https://git.kernel.org/netdev/net-next/c/1e4f22cca7e4
  - [net-next,11/15] batman-adv: tt: requeue DEL of pending local entry after failed allocation
    https://git.kernel.org/netdev/net-next/c/1d9194a89aa0
  - [net-next,12/15] batman-adv: tt: extract removal of pending local entry
    https://git.kernel.org/netdev/net-next/c/be46d02c41a9
  - [net-next,13/15] batman-adv: tt: commit only the announced local changes
    https://git.kernel.org/netdev/net-next/c/37df5c237a09
  - [net-next,14/15] batman-adv: tt: avoid list_lock for unchanged local clients
    https://git.kernel.org/netdev/net-next/c/ec928f5e049a
  - [net-next,15/15] batman-adv: tt: drop ADD+DEL events of never announced clients
    https://git.kernel.org/netdev/net-next/c/a859ae9d28de

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


