Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B5A606A680
	for <batman@archiver.kernel.org>; Tue, 22 Dec 2026 11:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=tFQdji7P
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 6E6F381F2D
	for <batman@archiver.kernel.org>; Tue, 22 Dec 2026 12:27:20 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797938840;
 b=nqybWnMo6ZyEBCYRNa5Uyb/nS+9R0FSxgrRIapOlQ69Ud9XGYoC8i+f2EM8KVid6Qz1vJ
 UZIBdXZhPc0sCUBNQ4M8BSZ6IZSrS3qc2dK/GRyzY8k2liPqrly7xhLp8JRd3g+eLjhoove
 OstAggZmaesdMyagSm09YByjSVe44WE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797938840; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=e2Zmvn0VYfBdzWsd9j3utluSYxRdZPQSR2b/IWOTEcs=;
 b=i0r5MNkIAS6RT13XI1FzoBl8mFrVGk93jAlkbRE1pq0pD6KmVbh15N9J5SFo6Eg/YGums
 rJDT/fKPoZsEzmkwFUttyL3v4i3Yq1PkOqlZRdQhvHXpsjm6H+QW8gG/zE8Y4fPfA4gMN6M
 OKZUvbCLaz2ctxaUoh4eMvYFv7yO2tY=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass header.from=mailbox.org policy.dmarc=reject
Authentication-Results: open-mesh.org; dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=mailbox.org policy.dmarc=reject
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 010B4809AA
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 22 Dec 2026 12:26:54 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797938825;
	b=eZNsmWW8YzE1pH74EOR4F5hZRWlxrR5gPLiKIU6nP1ITNQdGWB0psjmtgIWFON6s++XdH7
	6E8s5PMmIZ4VFY6IX+G6eShPXvAJZxxteW/eLRx9/lNPnSRooNcraVTYkrWViLFrMHUCkw
	ZPto6Q3r1n6llXdQFsMzcw4IrTWlygE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797938825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e2Zmvn0VYfBdzWsd9j3utluSYxRdZPQSR2b/IWOTEcs=;
	b=2luK4CaO2dWsNK9Ba60nBCQf8c3iVxi1MaDDrbDmfHXB317x15wPLGJtU0b0IlD5NQqiFB
	1jwNvKyFEut6aonTNaxIXUd578NDdFgp1UXNOjn69BXh4G4okpiktcdtH6NoF68z5aQlpC
	PrP6Teb31Q6sSekSvm8yCSVsiQ5VjSE=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b=tFQdji7P;
	spf=pass (diktynna.open-mesh.org: domain of marek.lindner@mailbox.org
 designates 2001:67c:2050:0:465::102 as permitted sender)
 smtp.mailfrom=marek.lindner@mailbox.org;
	dmarc=pass (policy=reject) header.from=mailbox.org
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jttBM1pVtzKm48;
	Tue, 22 Dec 2026 12:26:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812;
	t=1797938811;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e2Zmvn0VYfBdzWsd9j3utluSYxRdZPQSR2b/IWOTEcs=;
	b=tFQdji7PJplWC19Vtl3SldBod2euw/AXWIqIVFWEvfEKaLZemgRErlzVVKgT2iuh9RlaYv
	mBiinFU6oggP1/aGOoPNaIwJt5VPtVDTB4bTKsYgTqYbtGMpJKJhxWFjHGPSoOAAx7SeIg
	upQ79QZCchzXWGPZmOnM6hvdE6fLuCGKHRjIwXeZZEy0qeoOX2tqI6iJGgcviUwbTtA+HR
	WHoBb7UNIqps0fO2KX0UDGGaLhsKfJtyujLltt/EFGGG3Qp44DHS3vM82OM0jOf8JSzlbj
	J50RIkwBuj5Qa9XKxliIs7Rz+1rbvs/XDdixiNB8cQj2GmqtZsrZEty4V98psA==
From: Marek Lindner <marek.lindner@mailbox.org>
To: b.a.t.m.a.n@lists.open-mesh.org, Andrey <norn@parahub.io>
Cc: sw@simonwunderlich.de, antonio@mandelbit.com, sven@narfation.org,
 linus.luessing@c0d3.blue
Subject: Re: [PATCH batadv] batman-adv: keep state consistent when suppressing
 protocol broadcasts
Date: Tue, 22 Dec 2026 12:26:44 +0100
Message-ID: <5617662.FMhQkTaH9n@voltaire>
In-Reply-To: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io>
References: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-MBO-RS-META: 6zw1r3rsyb9d644h9s7eow7h9brpaxu6
X-MBO-RS-ID: 40901b8799ac14b067a
Message-ID-Hash: 2EJ7VFITA5IJYM2JTA7BVDBKXPSV6NKS
X-Message-ID-Hash: 2EJ7VFITA5IJYM2JTA7BVDBKXPSV6NKS
X-MailFrom: marek.lindner@mailbox.org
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/2EJ7VFITA5IJYM2JTA7BVDBKXPSV6NKS/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 22 December 2026 09:55:31 CET Andrey wrote:
> One side effect I would like you to judge. In a ring of four nodes, every
> interface has one neighbor:
> 
>   A - U
>   |    |
>   O - B
> 
> When the interface between A and O is removed on both nodes, packets from A
> to O, or from O to A, are lost for 7 to 9 seconds. With the unmodified
> module it is less than one second. Until now, U told A about its path to O
> via B. With this patch it usually does not, because A's own path is as good.

In such a closed loop setup with all equal links, the following objectives 
need to be considered:

- traffic should never loop (for example, A believes the best path to B is via O 
while O believes the best path to B is via A)
- how often does the network topology change and what cost for rapid 
convergence are you willing to accept

Comparing the patch with current code isn't that meaningful because the 
broadcast suppression impacted the routing finding aspect of the protocol. Yes, 
some scenarios may have unintentionally behaved differently but what does that 
really tell us?


> If a suppressed interface only gets the metric update, without the route
> update, the ring stays fast and the example above works too. I can send that
> form instead, if you prefer.

Can you share more details of about this proposal, perhaps the AI generated 
patch? It is not 100% clear what your suggestion entails.

In either case, faster convergence in certain scenarios are unrelated to this 
particular bugfix. There isn't a need for stable submissions either. 

Cheers,
Marek



