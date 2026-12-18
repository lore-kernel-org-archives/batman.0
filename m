Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB554606A32D
	for <batman@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=PMa+OS8U
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 6789A802BB
	for <batman@archiver.kernel.org>; Fri, 18 Dec 2026 18:26:16 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797614776;
 b=VNMnKQISL6/hH98bAlgCJJ+EFvUWxj2nvTZo9sgss2qreCdpCtwgCwT7NTiB4HhDadTdz
 /cMA0oHGiW4H8IEEEcJP3unlKKaAY6xp+lxfk9iY/amwIdnbLJKgLCr5H87MMG6Y8DSXqkc
 ZeKexOxxc1l3z4pRYFCZgJWX273TKqE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797614776; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=+bScnRcP8LK1Z7xd1avR1M/V8HNTaa0+PcgUyFU0tJU=;
 b=THN0tqo1b6omKH8DVOVZ3dofA5wwuQZihj2wIytUJfR05hD3Hgr9On4IPoGvWPemoNlXF
 uOIb5O/JstD4hpTqBXAjb8YLKNr3E7AxHkYxCXQVOQPE9UYhOmvRrROMkvRVbFpFSB/l6lb
 dDty1vRU5XFgll3JLVhxn/Q1Ho2WRGY=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 1D577801DC
	for <b.a.t.m.a.n@lists.open-mesh.org>; Fri, 18 Dec 2026 16:00:35 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797606036;
	b=ILjaHcGKPYqWSd6BlQhd5jZ70lble77cyLbeeQeoQTgWJfKJcOeS3xFx36q3tJ46fjBx0P
	usFeyIz/II1XHb7EEKn0QAqi9ephr0J+0Nhwt9lJQAcuGat/8f2VvHdYnzQIIReHYIIpmf
	6NOu0ntijQQ9g1khLwwHDxum68is1Mk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797606036;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+bScnRcP8LK1Z7xd1avR1M/V8HNTaa0+PcgUyFU0tJU=;
	b=OE9f+8j+KINaRFxk2SgQqX3QAcbsJ/Te02XdkG68IQe20JNC0LoegGZXs5JAdYFjZqL9Pg
	HV2ZbNgGbsUZMGcDlkcuiPzL4F52cfMWnPcZqU/k4Lyew6VA+iL6kfUKhcRROk5eNvxb3x
	BFacc4PWW40FQl0QKEoM4cMr54B80J8=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=PMa+OS8U;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 06ADE7051D2;
	Fri, 18 Dec 2026 15:00:34 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1797606035; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+bScnRcP8LK1Z7xd1avR1M/V8HNTaa0+PcgUyFU0tJU=;
	b=PMa+OS8UfUutLqZpt1JWhPjbh322Jy1AE+xARTn6MH+G5ZHGTjHRhyD8lcvzChJIUOkE8C
	X/ir99ksbywSEZqi202foDqjuYBDtxOF/h13jsQN0kWN18gzZ9MAN8A8C03058D4SKjX4T
	HaEiHbiI+6f6iU0XRJWj4gQQiBLHTQufknW+lcikOp29/DelzmCvCqw5ht1qEF4MtHtcGJ
	Lv/pR2xBq48uMQ4zyp7IVQun55dzPGyQpDMlvANne/UMvgfKVtIM2mJNsRSd/mpRLVKfEo
	4wQcpgQYGu7qYu8ZgjSuKguV7o8VH9P7dHF1ma8uzqVh0HXBkw8FCU4vixm9hA==
From: "Andrey" <norn@parahub.io>
In-Reply-To: <2288124.irdbgypaU6@ripper>
Content-Type: text/plain; charset="utf-8"
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
 <2288124.irdbgypaU6@ripper>
Date: Fri, 18 Dec 2026 15:00:34 +0000
Cc: =?utf-8?q?Linus_L=C3=BCssing?= <linus.luessing@c0d3.blue>,
 b.a.t.m.a.n@lists.open-mesh.org, marek.lindner@mailbox.org,
 sw@simonwunderlich.de, antonio@mandelbit.com
To: "Sven Eckelmann" <sven@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <683bd53b-1e7b-1404-56c2-fa806f5c8862@parahub.io>
Subject: =?utf-8?q?Re=3A?= [PATCH]
 =?utf-8?q?batman-adv=3A?==?utf-8?q?_bat=5Fv=3A?=
 replace a router without metric for the interface
User-Agent: SOGoMail 5.12.13
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
X-MailFrom: norn@parahub.io
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-b.a.t.m.a.n.lists.open-mesh.org-0;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-1;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-2;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-3; emergency; member-moderation
Message-ID-Hash: HGLT77FF2VY5A5PGB6CPR67N7E34UBTK
X-Message-ID-Hash: HGLT77FF2VY5A5PGB6CPR67N7E34UBTK
X-Mailman-Approved-At: Fri, 18 Dec 2026 18:26:02 +0100
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/HGLT77FF2VY5A5PGB6CPR67N7E34UBTK/>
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

On Friday, 18 December 2026 14:01:02 CET Sven Eckelmann wrote:
> On Friday, 18 December 2026 11:08:58 CET Andrey wrote:
> > The problem was found and this change was written with an AI coding
> > assistant (Claude by Anthropic) while investigating route loss in a
> > deployed B.A.T.M.A.N. V mesh.
>
> There was Assisted-by in the past but this shouldn't be added anymore=
. So I
> guess this block about Claude should also not be here anymore. But it=
 is good
> to know that it was found in an actual B.A.T.M.A.N. V setup and not o=
nly by an
> AI code review - which can make it relevant for a backport via the st=
able
> branch.

Thanks, Sven. In v2 I will move the note about the assistant below the
"---", so the commit message no longer carries it.

I also have to correct my wording, since it matters for the backport
question: we did not see this on the live mesh. It came up while we
tested a planned change for our deployed mesh (a wired link added as a
hard interface next to the wireless ones) on a virtual copy of it, with
the same OpenWrt release, kernel 6.12 and batman-adv 2025.4 as on the
routers. Removing a hard interface there left a neighbor without some
originators for 202 seconds, and the namespace script reproduces it on
main. So it comes from running the module rather than from reading the
code, but I have no report from real radios.

> > Testing is described below.
>
> And it would be extremely weird to have this "Testing is described be=
low." in
> a commit which will then not have this test description. Please drop =
it and
> only leave the test description after the "---"

Agreed, that goes in v2 as well.

The review bot suggested the mainline id 3111beed0d59 for the Fixes tag=
.
I kept the batman-adv id, as the other patches here do; happy to switch
if you prefer the mainline one.

I will wait for Linus' review and then send v2 with everything together=
.

Thanks for the quick look,
Andrey

