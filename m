Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFBC606A31A
	for <batman@archiver.kernel.org>; Thu, 10 Dec 2026 10:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6jZoiuQ
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 946A280711
	for <batman@archiver.kernel.org>; Thu, 10 Dec 2026 11:30:39 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796898639;
 b=bX0fuIrJ2gm9acb5MMX8/ef8/niSKWxxsvOQYd+cicq4SvHjfveepPxz5rSoG90/qn1gj
 J94VQkcRBzykj6IwESG53erEDI1sgYN7H+CAuJz+1xRv6NWqe3E/+FIiwoF3B3QlGEghCsp
 Py0OhN1Ph8KSDfFXIwzkKKUcxWRI0E0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796898639; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=oxOP64d1BChVLAQhfm+KVtKrRZ4665bnmAdLKmFg91Q=;
 b=MjOWk+XgHVjTwEe3rxram6sebRzlfUnXA8p1ysNY4j+jZUYNsI/v9kmq6EtUW83+DTre7
 4R2JqgoFxoH5tMdbu8sP57CKDEa6H5MX97/pEjDyZB43dMQmz7iIwTGSNz/se9cS9W67XZ/
 1GeTAzAmBvuHb9xZg0zPEIcf7hzwW9s=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass header.from=kernel.org policy.dmarc=quarantine
Authentication-Results: open-mesh.org; dkim=pass header.d=kernel.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=kernel.org policy.dmarc=quarantine
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 7C05A832C2
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 10 Dec 2026 11:30:28 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796898628;
	b=yFDfQDUew2O9qkKFFv8hlqgtaXA7L2YKrAuagSBQRY3ERnTFyKeKYSSJYBkQGsOLH7Pk5q
	WYoGI+xO57NJRl3uu+VFYPNkKZ0rw1R/mR10A+bLUqMxIKGUN+rhvtCK0bZNb2eMJgg/mW
	9DLU3v3TT8RelIGfkaF9OkpgYfhihpo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796898628;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oxOP64d1BChVLAQhfm+KVtKrRZ4665bnmAdLKmFg91Q=;
	b=kHOzswziVBPOfyNTwYnL4IWpDOUmBRd22C/nqrLzvo7li/rPzvYsdYjcavmGxcAUgnfRfI
	2YRJaxpneto4NtdcI1UdzEDbNnJsC6Kb8a2W/xKeLlKhMHX0KLYz3f6LRV0+XklCr3LDN8
	iTado2Wis8u+hsGMGjd9/GBleIutiEU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z6jZoiuQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (diktynna.open-mesh.org: domain of
 patchwork-bot+netdevbpf@kernel.org designates 2600:3c0a:e001:78e:0:1991:8:25
 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C89443943;
	Thu, 10 Dec 2026 10:30:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F1531F00A12;
	Thu, 10 Dec 2026 10:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898625;
	bh=oxOP64d1BChVLAQhfm+KVtKrRZ4665bnmAdLKmFg91Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Z6jZoiuQLOm5PB9pCX6seEnDbzbycDo4ilMPyJkR/3Pt1Tu3Pl73chymnE+BbpWbz
	 IVB3Nftin8d/l8Ohg/xufb4bC+NqSk6LEerPeXxtWFsgg7Fp0v8xthdsYXj9/hn3Zi
	 MF1uN6IZkotLoDxaR0MABPxeD8tgGy406nNV9ejwgKrB6+YISN01i7dTDYwPBexgbR
	 uQDka0hWrS+wNvVCY3hJMqEpZ9nxZZ05G0FeZ0JTswp4sPkWwnbKmf7sRG5gu2NMWF
	 rM/VcnhgfDRCsl6+/Q2njVOgcxZWnbipdxaZTaUBgFoEei3hNh+Oid7byf20elhJQt
	 qFagG5EbbkyeA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1CA413811950;
	Thu, 10 Dec 2026 10:30:25 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net 1/1] batman-adv: clear skbuff timestamp on send
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179689862366.3003581.4711943995894959467.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 10:30:23 +0000
References: <20261208065017.2848256-2-sw@simonwunderlich.de>
In-Reply-To: <20261208065017.2848256-2-sw@simonwunderlich.de>
To: Simon Wunderlich <sw@simonwunderlich.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 b.a.t.m.a.n@lists.open-mesh.org, sven@narfation.org, kpanic@ff3l.net
Message-ID-Hash: VNUCXIUYVXHWNP3S3JQHZBZPSOQLMGEX
X-Message-ID-Hash: VNUCXIUYVXHWNP3S3JQHZBZPSOQLMGEX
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/VNUCXIUYVXHWNP3S3JQHZBZPSOQLMGEX/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Sven Eckelmann <sven@narfation.org>:

On Tue,  8 Dec 2026 07:50:17 +0100 you wrote:
> From: Sven Eckelmann <sven@narfation.org>
> 
> When a packet is forwarded, it can contain a tstamp in CLOCK_REALTIME. But
> fq's scheduler expects a the CLOCK_MONOTONIC timestamp. If the timestamp
> wasn't reset, it will simply drop the packet (horizon_drops).
> 
> commit 8203e2d844d3 ("net: clear skb->tstamp in forwarding paths") already
> fixed this problem for the IPv(4|6) code base. A similar approach is taken
> here with the more skb_clear_tstamp() helper function.
> 
> [...]

Here is the summary with links:
  - [net,1/1] batman-adv: clear skbuff timestamp on send
    https://git.kernel.org/netdev/net/c/29430956eb57

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


