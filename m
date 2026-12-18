Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66EE606A6B0
	for <batman@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=YPfP2vxU
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 558468100A
	for <batman@archiver.kernel.org>; Fri, 18 Dec 2026 14:01:22 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797598882;
 b=eeAQcaHTcuWnD9g9wA9fYNHW/9myccg9xySNKv9Ci4wAlG+Sfy9BH/FY/sXmvP1FEBzzK
 EiJuEvs1kAmwT5c49ajoc3YTAq8MN2v+brfAE767NmbeVATE8eAi/vZEwtgpYuLsGrV0YNs
 4jE2Dq53d0kndM3CUstX/FdmNp+Urg4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797598882; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=qNtCFRXfN7jwrgBC4MAYmSt/0Uf5Dg1C7Zs6ZsFuGIE=;
 b=C5yl2DlIOG5eN9sxLg+0tIROl7R4TggrDPc+NYaudVHq/u+HXjnzPCNI0PcFcZuw2lTZp
 NjaUU5BUffdFG8BBd8JbjCOZG41qkoDPZVQI+6nFghdKLNHZAiks3k3jkj6zYuEULXVPRl5
 cnPTLtowdwmCqvhg88OfDQDrOzLtRh4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 8BB3C811E6
	for <b.a.t.m.a.n@lists.open-mesh.org>; Fri, 18 Dec 2026 14:01:06 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797598866;
	b=XKL/wJLX8m8xHB/weJbO3h0JzKfFb7c08eAxTLpOg64ACGFgomeDN2+vmeRZEycq69fxHe
	0Q3qLFaDvVpG9jDM9/SchCu4YC3fYOgbtwCS5y4c37mjpmkJWNsUT/Zgyvkr1a4tka3M6H
	tGXAYXnVwtezq9Shmcm3DVJWfspDryg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797598866;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qNtCFRXfN7jwrgBC4MAYmSt/0Uf5Dg1C7Zs6ZsFuGIE=;
	b=fzhsZlyLEUGHlK/e3cAZ5szicdRo7deyYPjlutOLyC2FIoQJVI2vgsc9rHNmNFxkGJjBH2
	jrViBYCMCisqGXXoeqLDOORmW+aiTgY63aj2KyH5iCUGe6Hau6KmCflfCL5IURHTPE6/a1
	NRaeJ05sD5ClwpzLLK3/r0g8qB/5Yks=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=YPfP2vxU;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 8135121112;
	Fri, 18 Dec 2026 13:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797598865;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qNtCFRXfN7jwrgBC4MAYmSt/0Uf5Dg1C7Zs6ZsFuGIE=;
	b=YPfP2vxULid6D0HY/VXuAK3/NEbYtFWOsUAE7mO9hv5PFrXG+PP/d8Ht9PrrvwxGqtRmpT
	0yMTOm2jgpE+T1fVzgLF/5AfrNmaO4QcAiF4Mp4oaafFReLPnUEE3WqbCLCJht0YUOelv2
	qxm94tA1CjviqqEHx0admPnF4f6fO7c=
From: Sven Eckelmann <sven@narfation.org>
To: Andrey <norn@parahub.io>,
 Linus =?UTF-8?B?TMO8c3Npbmc=?= <linus.luessing@c0d3.blue>
Cc: b.a.t.m.a.n@lists.open-mesh.org, marek.lindner@mailbox.org,
 sw@simonwunderlich.de, antonio@mandelbit.com
Subject: Re: [PATCH] batman-adv: bat_v: replace a router without metric for
 the
 interface
Date: Fri, 18 Dec 2026 14:01:02 +0100
Message-ID: <2288124.irdbgypaU6@ripper>
In-Reply-To: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart14158330.uLZWGnKmhe";
 micalg="pgp-sha512"; protocol="application/pgp-signature"
Message-ID-Hash: U66UURJP4S3XNUQR33XIODXEX56ZRBMU
X-Message-ID-Hash: U66UURJP4S3XNUQR33XIODXEX56ZRBMU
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/U66UURJP4S3XNUQR33XIODXEX56ZRBMU/>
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

--nextPart14158330.uLZWGnKmhe
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Sven Eckelmann <sven@narfation.org>
Date: Fri, 18 Dec 2026 14:01:02 +0100
Message-ID: <2288124.irdbgypaU6@ripper>
In-Reply-To: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
MIME-Version: 1.0

On Friday, 18 December 2026 11:08:58 CET Andrey wrote:
> The problem was found and this change was written with an AI coding
> assistant (Claude by Anthropic) while investigating route loss in a
> deployed B.A.T.M.A.N. V mesh.

There was Assisted-by in the past but this shouldn't be added anymore. So I 
guess this block about Claude should also not be here anymore. But it is good 
to know that it was found in an actual B.A.T.M.A.N. V setup and not only by an 
AI code review - which can make it relevant for a backport via the stable 
branch.

> Testing is described below.

And it would be extremely weird to have this "Testing is described below." in 
a commit which will then not have this test description. Please drop it and 
only leave the test description after the "---"



@Linus: please review this change. I can't assign it to you in patchwork - 
just assume that I did.

Regards,
	Sven

--nextPart14158330.uLZWGnKmhe
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCayUujgAKCRBND3cr0xT1
y3HNAP0aVL/9facweqW0Kuf6RdC4Kcjd/4qZeJIN3n0MU7YX9wEAqNCrzwbelJaF
eI/O3cQZmyXAWr6jyhR6KFYCxmHRUgs=
=DrJc
-----END PGP SIGNATURE-----

--nextPart14158330.uLZWGnKmhe--



