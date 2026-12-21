Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8918C606A337
	for <batman@archiver.kernel.org>; Mon, 21 Dec 2026 15:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=EdxuuO0w
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 29FA784955
	for <batman@archiver.kernel.org>; Mon, 21 Dec 2026 16:55:48 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797868548;
 b=gxsmrjLu5yCLKGtJcBby7pXmAe1b3T0qI9jY5yDOc+AdpLTyUB1VwfKGWpXss7H5gaKer
 MOAxCRlCdYwLqLQ/5k2mTTDp1+JyDQBQU5675sOnPKGVjJ5cXgL9ipN9I35W6pmogOt9zuL
 Llsb8Vn+hSPqVh5SMtjxiQlcFiB6/QU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797868548; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=1AIIHVvFD/cfAqaSL7fFbPcNS9hlAB4VM+HzhrhZ6NM=;
 b=Y+o3X43m4C0QhqQaczZSNO20bxZMNo/g70g6+gjr6EvECfdeArgBN+Dj1lDWmYh3ZZubo
 pSZ3PLouSkggZd8A1pYpenv9qYa2i4TxdMK/HaMjGOPGIJ1VW/6hRUVA9lWxuTvKnGyjrpU
 tcH7LqnR4+Zac5+noNYExiFj0NqYwJQ=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id AE08C80110
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 21 Dec 2026 16:55:23 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797868534;
	b=fJNwKP+dMomtBhEDBXbW76Zj2FzZH1mL5lYbvM7bTANGyIwPdvwCTgDZiNvSY/StHZgpw0
	qKHoCWH3XwMNmrAfrdalcWwt7DYCKW57+CBymMnhgi4w9qeNzOl1D4tYesx0i7nLSeCtiS
	bbbRlHR2PcjgIK+0900BxtTRb7splfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797868534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1AIIHVvFD/cfAqaSL7fFbPcNS9hlAB4VM+HzhrhZ6NM=;
	b=kkXV5hWlv1T99C0WrQSynJxLhensZURrm4J/VuOCT6jvAVpogZ/zjQEx5Ao8kJVohhmF0q
	Urf3PHxjSavqyBCDz64Q69eDqx6IxsKDS4rx8SR2GEtWJJRNvphXLERW3nXq3CeUdFnK0G
	qQXX0iODbgC7Xw3FWhTEVFtpJwFzFfk=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=EdxuuO0w;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 7A4DE706E29;
	Mon, 21 Dec 2026 15:55:22 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1797868523; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1AIIHVvFD/cfAqaSL7fFbPcNS9hlAB4VM+HzhrhZ6NM=;
	b=EdxuuO0waYKIo0edT9U0r1vDv6/ld/KJwJglU8lTS3qSC4qwgMMG0466ZsE1Efzn6GKcY0
	vjxWhKH6xv70wB/IL6vbihkoms+T6kS+PF1d39i63AlP3PyL1aUdp8P6c5/r6KOvWyCpxT
	PYRCswIP0RUWucxKntmGJdqRrW3oeniGvGbtwckma/Wx3aANNfkpyVVw9dUPPVSAFIyKLL
	FuZAms5YTv/nVcXdYGjeJ6rA87ATdbUe/FaQCi5fBONFLVmKlxrjsjGMQymh4xc+9noYht
	gRGnWI7S5D/Bube8y0QrcjQSVr4fTLNab75XWReEIAmEG0nOz/sARSY85GRkOg==
From: "Andrey" <norn@parahub.io>
In-Reply-To: <7495323.DvuYhMxLoT@sven-desktop>
Content-Type: text/plain; charset="utf-8"
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
 <4427937.aeNJFYEL58@sven-desktop> <7517665.WbyNdk4fJJ@voltaire>
 <7495323.DvuYhMxLoT@sven-desktop>
Date: Mon, 21 Dec 2026 15:55:22 +0000
Cc: b.a.t.m.a.n@lists.open-mesh.org,
 "Marek Lindner" <marek.lindner@mailbox.org>, sw@simonwunderlich.de,
 antonio@mandelbit.com,
 =?utf-8?q?Linus_L=C3=BCssing?= <linus.luessing@c0d3.blue>
To: "Sven Eckelmann" <sven@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <4f8ffd71-0cf5-be0e-5203-75b45f746b34@parahub.io>
Subject: =?utf-8?q?Re=3A?= [PATCH]
 =?utf-8?q?batman-adv=3A?==?utf-8?q?_bat=5Fv=3A?=
 replace a router without metric for the interface
User-Agent: SOGoMail 5.12.13
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
Message-ID-Hash: 6IBV7ZCWNGZUCQF4YPNHZDFYSZYV7H2J
X-Message-ID-Hash: 6IBV7ZCWNGZUCQF4YPNHZDFYSZYV7H2J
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/6IBV7ZCWNGZUCQF4YPNHZDFYSZYV7H2J/>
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

On Sunday, 20 December 2026 08:10:58 CET Sven Eckelmann wrote:
> /* batadv=5Fv=5Fogm=5Fprocess(), per hard=5Fiface */
> forward =3D batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(..., hard=5Fifac=
e);
> if (forward) {
>         ret =3D batadv=5Fhardif=5Fno=5Fbroadcast(hard=5Fiface, ogm=5F=
packet->orig,
>                                          hardif=5Fneigh->orig);
>         if (ret =3D=3D BATADV=5FHARDIF=5FBCAST=5FOK)
>                 batadv=5Fv=5Fogm=5Fforward(..., hard=5Fiface);
>         else
>                 /* existing debug message */
> }
[...]
> Of course, the actual implementation has to be fleshed out and checke=
d.

Thank you both. Marek, understood about the descriptions, and sorry for
the time it took you. I will write it the way you suggested.

In my tests this resolves the issue. The AI assistant wrote the change
in the form above and ran the tests. I cannot judge the code, only the
results. All in network namespaces, batman-adv main (154c1017),
Debian 13, kernel 6.12:

- The four-node test from v1: 3 of 3 runs fine. C keeps hearing A and
  the ping works. The unmodified module fails.
- Three rounds of removing and re-adding B's interface towards D, with =
a
  ping between every pair of nodes: all pass. With the unmodified modul=
e
  4 of 12 fail after each removal.
- My own case, a tunnel over the house cable as an extra batman port
  between two nodes of a four-node mesh, 3 of 3 runs each. When the
  tunnel port is removed, a ping across the mesh keeps working. With th=
e
  unmodified module it fails. When a node's two radio ports are removed
  and added again, the route returns to the tunnel within 10 s. With th=
e
  unmodified module it stays on the radio.

One difference in B's log: with the change, C no longer sends A's OGMs
back to B. Before, B received such a copy every second.

Unless you would rather write it yourselves, I will send this as v2 onc=
e
Linus has had a chance to answer, in the form Marek suggested.

Regards,
Andrey

(Drafted with the assistant, as before.)

