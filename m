Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8295606A32D
	for <batman@archiver.kernel.org>; Sat, 19 Dec 2026 04:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=YWpJ4j3p
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 80315817C3
	for <batman@archiver.kernel.org>; Sat, 19 Dec 2026 05:11:29 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797653489;
 b=LbTPqW6ggQ62WHavSkN0fkeh6qmv2l2qVQUZsWcKfqk8stEfs3dKjNk2FfRF7AwVk+QQE
 o5jJNZhaPh57CV5aImgPjZ0t+wknqJqIU/RfUS+VtgCDa9Ks7VLqf99LwjkEb0HMXuyhqVV
 y5GsaXZPBNaa5g/FyxlsUK8Rz69MVbg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797653489; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=ckdagr/1QTgd7DoOcQDtSzm74Awq506kHigtse12MAc=;
 b=y0FPgXNf5B+elShFlRO7pC3k1CB59SpYW/3fdfg/OcCecXxHZQOHORFVWHth0IPh8qZEn
 FcveABTeVkF67JiiOoHklc1WOQFKE0PEIRAK9Rk0vvBx/KZ8/DFX9UepMQFYapXPrtIdXN6
 Ih49c2Pd6e2UgCR8ZA3OLAsUyvL2c8c=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass header.from=mailbox.org policy.dmarc=reject
Authentication-Results: open-mesh.org; dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=mailbox.org policy.dmarc=reject
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org
 [IPv6:2001:67c:2050:0:465::103])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 602F180BE3
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 19 Dec 2026 05:11:04 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797653474;
	b=fORLn9H5KWfanlIDhzIJxnJkW0bX4O/txlPR+TLtiDkLqzNRzacWi+ImjERdhmSHoqe5fN
	42WvcOGq5vRgL29ViwlX1Q1Ey8ZDmGDuLPe+s3YUTpjq9D3QaaVdQFY9IgBnNCpLtt4r5y
	uPkajCbWrpIhcymkUOfJT9zOPSV/8Ig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797653474;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ckdagr/1QTgd7DoOcQDtSzm74Awq506kHigtse12MAc=;
	b=jQMpHsD+Ogf8JjpRko6RnsFA5HzHGfYG+KwmgcZoMzTqTaWvvMsna7FxgbIiqqT4Rm5drJ
	QxQmT9Wk5sOkzcgUDcKKgAXMap+j5ZOQx2vF+3LYe9UYNxRO66Hp7oN7OgNYI02z9Qlmf5
	KtxxKP06P7f1N3iJnbL/PIHs0Gshqk4=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b=YWpJ4j3p;
	spf=pass (diktynna.open-mesh.org: domain of marek.lindner@mailbox.org
 designates 2001:67c:2050:0:465::103 as permitted sender)
 smtp.mailfrom=marek.lindner@mailbox.org;
	dmarc=pass (policy=reject) header.from=mailbox.org
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jrrfs1lVCzKm4m;
	Sat, 19 Dec 2026 05:11:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812;
	t=1797653461;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ckdagr/1QTgd7DoOcQDtSzm74Awq506kHigtse12MAc=;
	b=YWpJ4j3pZDrGsL3Rm5hif2o/JZ8aZ/X7rRAVrUFQFRm9B6nCm9FJPJN+MSzOxsVTG9/Lja
	rtkLpEiH7m2xjQziQ/HyIsXOio44Wa8FbO2zKvCBOwwUnrWtfgs0sf8wwEAVGRHqFSpuh5
	roh+7g1uJmPhvkfrj+jQ8aHjhIUB+bAzMWYtkOohBDJzljZfagLu1UtWIqaXpceLMayd94
	n8FPz7Xem5W0yZJk/779HVIIhAcZWa34iQrnVyAb9WqJW5qDA5h+aBd9frknfByYA88DOn
	y/GvNQKTsopzARJtN41SGJuwPXXlyUUCy76Nj+HFjPwx2zsVF3+pLYm07wtENg==
From: Marek Lindner <marek.lindner@mailbox.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: sw@simonwunderlich.de, antonio@mandelbit.com, sven@narfation.org,
 Andrey <norn@parahub.io>
Subject: Re: [PATCH] batman-adv: bat_v: replace a router without metric for
 the
 interface
Date: Sat, 19 Dec 2026 05:10:52 +0100
Message-ID: <6102397.8uLHfb51uz@voltaire>
In-Reply-To: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-MBO-RS-ID: 444e0b569f4b3f41041
X-MBO-RS-META: 8gukzgwiw9ah9awm4fdqs4cbm7ywch46
Message-ID-Hash: HP3T2PHMB24MBTL6MGHNDY5K2T2DEKE3
X-Message-ID-Hash: HP3T2PHMB24MBTL6MGHNDY5K2T2DEKE3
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/HP3T2PHMB24MBTL6MGHNDY5K2T2DEKE3/>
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

On Friday, 18 December 2026 11:08:58 CET Andrey wrote:
> OGMs received from the only neighbor on a hard interface are not processed
> for that interface as outgoing interface: batadv_hardif_no_broadcast()
> reports BATADV_HARDIF_BCAST_DUPFWD. This neighbor therefore never gets a
> batadv_neigh_ifinfo for that interface.
> [..]
> Seen with four nodes, a - b - c - d in a line plus a faster link b - d.
> After b's interface towards d is removed, b stops forwarding a's OGMs
> towards c: c receives none of them for 202 seconds and cannot reach a in
> that time.

Your problem description is somewhat confusing. The first half of your message 
talks about re-broadcast suppression while the proposed fix does not modify the 
re-broadcast suppression at all.

Let's focus on your test scenario which (if I understand correctly) looks like 
this:

A - B - C - D
       \ ___ /

Everything is working as expected until the direct link between B & D is 
severed. 

At this point, B stops forwarding OGMs emitted from A to C ?

If you do have an understanding of the problem (assuming this isn't all AI 
slop) can you describe in your own words, why the re-broadcast suppression 
would be causing B to not forward A's OGMs to C?

If you still have the test setup at your fingertips, can you please share the 
relevant debug logs?

Cheers,
Marek



