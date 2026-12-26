Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF6F606A31A
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 17:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=ASNgafKQ
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 43853804CA
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 18:07:05 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1798304825;
 b=FiojiIfiMm80a2k370QNRqJaQP3ZjTcogOjau/xst33x61kBwpxYqRrdBZhQGlhOOwID5
 cReTb0WExTMiUJYX6dEpd6gPTmXhcPK5l0jCNEA6F7SPC2x7gs0dSSX/Y2xAX9vuQln6K50
 DnAUTNz5VInbwHoHFEFZYEMURx7yjkw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1798304825; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=rK+nTyhx6LG5s7kfDG07gr92YgFdgwAAww6XeEWCjNE=;
 b=kHLPKhfNY4yZuoMke9QlobIlygvkvCFnO/kOW7KhTW1rrm2YIEFrNMnDQLpxtIE/sXkko
 avSNDnbyBf8YYRRvdIW1eOz7Gj6icz2Q+x0L8OXF0aACq3eGn/rpZgeRcCYzDlks6itAz2C
 gj2yDDZHQDZrp9xc8r7GVYMnNPFXO/w=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 2D73E80407
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 26 Dec 2026 18:06:33 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1798304803;
	b=vIsTQxf+JPx/+D1T7JLmLjpR3jIdtfQOVv4HBCJGssvOXK0XOn0urz02WMlHDvJMS2IWC5
	K7f80dEOzsf73zH51f7Qhyr+LtIqqUfILpQgTmx1FNMyicg52cyImKPKjPt+Q1bGJyBihh
	zDnI0FrmaMZbRZseGGBCzUuA8EclF24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1798304803;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rK+nTyhx6LG5s7kfDG07gr92YgFdgwAAww6XeEWCjNE=;
	b=XoDvHc2f78fBnNIpperKQ2ZrvPTdFmgaVJY9XJ6vH4k/s6F0JLF35PsWs+M1Lyl4+13a/q
	lSaRTXaJbk1vMh+wYzgmuEgrOek51uhGV0UJ9T7Cz3FebGpi45cn4krzydLuytaswB4t4F
	dJNBubgW1vMFzndx28fm7yxMn2MI/Dc=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=ASNgafKQ;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 2019974C59A;
	Sat, 26 Dec 2026 17:06:32 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1798304792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=rK+nTyhx6LG5s7kfDG07gr92YgFdgwAAww6XeEWCjNE=;
	b=ASNgafKQ/Amw4vRD3FrqOTNMqvA+WekmuhKSyvAHjamIS4FfLGcM5rpi59yQqC5MsCOMHy
	ebPxlCkc06DRZxjPQGZCzWS9ym5vxbZFkY1nIeuz6JJluolLWS3cnW1u7BBI7TbB1P2Z6e
	SPADyj1ot+gbd4k83bxltsVzi6rVWKqV3mNo8VOjV6S3NMixF6VYtM05GMQU98qFtfpera
	cDf6Zd7AupmGLJJYrJZAEAijSqbVyDRt5Hh2AD+5tSL9LKxMOATisKcHSsDe3DySP2r4Ih
	MgLU+HSkQDbyLmCISADZtzy9JOaSzn/q6ek906lUAL69h1LPoXlzp5+flaHWXw==
From: "Andrey" <norn@parahub.io>
In-Reply-To: <7119459.44csPzL39Z@voltaire>
Content-Type: text/plain; charset="utf-8"
References: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io>
 <17827302.uLZWGnKmhe@voltaire>
 <adcafbac-0a50-c000-7665-ca3c9b33ca8a@parahub.io>
 <7119459.44csPzL39Z@voltaire>
Date: Sat, 26 Dec 2026 17:06:31 +0000
Cc: b.a.t.m.a.n@lists.open-mesh.org, sw@simonwunderlich.de,
 antonio@mandelbit.com, sven@narfation.org, linus.luessing@c0d3.blue
To: "Marek Lindner" <marek.lindner@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <fcaee3a1-36b9-5303-5102-350287fd0303@parahub.io>
Subject: =?utf-8?q?Re=3A?= [PATCH batadv] =?utf-8?q?batman-adv=3A?= keep state
 consistent when suppressing protocol broadcasts
User-Agent: SOGoMail 5.12.14
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
Message-ID-Hash: H6B5U6FYEE5CC6CFAQADYSL5GPF5FAZD
X-Message-ID-Hash: H6B5U6FYEE5CC6CFAQADYSL5GPF5FAZD
X-MailFrom: norn@parahub.io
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/H6B5U6FYEE5CC6CFAQADYSL5GPF5FAZD/>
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

On Saturday, 26 December 2026 13:39:54 CET Marek Lindner wrote:
> Is your AI agent able to identify which patch introduced the loop? Th=
at
> might also help.

The loop is as old as the route selection of B.A.T.M.A.N. V:

  9323158ef9f4 ("batman-adv: OGMv2 - implement originators logic")
  (667996ebeab4 in batman-adv.git)

The AI tested six versions in virtual machines, from January 2016 up to=
 the
one right before 3111beed0d59. All of them loop in the ring. (The two o=
ldest
ones needed a fix for a crash first.)

The loop starts in batadv=5Fpurge=5Forig=5Fnode(), when it selects a ne=
w router
based on outdated metrics. That code is older than B.A.T.M.A.N. V, and
B.A.T.M.A.N. IV loops in some rings as well, for about 2 seconds.

> Can you please still post your proposals (even both)? We might use th=
ese
> suggestions as starting point and improve them?

Yes, both follow as RFC patches, on top of the fix. They only help wher=
e an
interface has a single neighbor.

While looking for the origin, the AI found a third way, which changes
batadv=5Fpurge=5Forig=5Fnode() itself. I will send it as an RFC patch a=
s well.
With it, nothing looped in any test. In random meshes with 12 nodes, st=
able
looped in 16 of 36 cases. It also avoids the 200 seconds, even without =
the
fix.

Thank you for the quick answer.

Regards,
Andrey

(Drafted with the assistant, as before.)

