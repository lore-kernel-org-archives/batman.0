Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E83C606A33D
	for <batman@archiver.kernel.org>; Sat, 19 Dec 2026 15:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=QhP2soxP
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 17F3781C42
	for <batman@archiver.kernel.org>; Sat, 19 Dec 2026 16:52:38 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797695558;
 b=F0Zv+0wgpbgzBbj6WdtBwY/mAUgOs1k0sRI/19j+fVgyI1uqKY6o2m0dihoPX+pk03/jb
 KF1pBuGJ4NMctZgGYWn6IPw4zhKjuGI1JbOBnPxo+fYDrEQiLXeeau8fgke27AcX00U5/mP
 523h4n46R9S0/PEL04MMZVuWJXRgb9Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797695558; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=fwpGhUH43QBNYp8X9h1DD8IO/RG2y8F5+9mcNiHqJog=;
 b=fbVrQpny9KzWY0FE3oV07iAKIop4bdHtsP460SCRtz19Nw4+oPFj3K9jE9734ANusLUZV
 RerqBqDlx8BionoLDO+TE+EQ7Dk3/gYasacnVtsudx/fjxFwKs+vB/hQxhuMu67BakMFGL3
 vwnqOmU1jAPnVv+XL5W5rO3OO5bis1E=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 51B2181523
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 19 Dec 2026 16:50:09 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797695419;
	b=wouiQnkl5cZlOm8M+cfwaGeWtkqm47uEueoSauH4n4QaJ7vHYnxqLn6Es5kmjh1QzP8npj
	a76dvvvthLO7fmPafxhe/WQw6Robh37XldB0XDA9b1hhn4sCqqZlX3ABCNFY51ONHsM8vO
	bTHZwxwXFOrlKO4v/F7U4Y3yxxxsPAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797695419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fwpGhUH43QBNYp8X9h1DD8IO/RG2y8F5+9mcNiHqJog=;
	b=WLW/JcB9QKWAqvkMBPZ88XmyXUZF9/18KgB7KrHWb9SnJQN1CRcrVmL29y9KGomnMXZqQT
	8llrzFbM/3wIcub0Gjjb7RlmjctTFsGD8SzRDewRJqa0QlgQ4tYs1W1CflHPaMbM33MsLG
	kH9gxssEaru12iPMnjCVE+J96SZ2YLU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=QhP2soxP;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id CDA1272F4F4;
	Sat, 19 Dec 2026 15:50:07 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1797695408; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fwpGhUH43QBNYp8X9h1DD8IO/RG2y8F5+9mcNiHqJog=;
	b=QhP2soxP0bFLZi4+8oLClONw6xBNzwiN2iTRmYtITTcYhK+7oOm36J5DWshE1jikP1C0O+
	/kqF+lIz2wjSHKfI5bMWqYB7b1Edn7w345wvYHk65TSnpzQk2QIugkdqbGTRhfPLm3utQv
	8UGrIfEmIovKIlkm2cDnyTgYfQhx8Rn1R8pRe9QKCRE5N4LozK5qmNXt8ZifByc9ptZulD
	xQAbbWG4vGvqjEXm878vQ41rkO3UUkdRFo1ZSrcxrT6ucBzFcXGfcWK4tlN9KizNoS/w33
	4iWdP1b6vAs6YIwW/u0tapIHiAq8xdjUEfHWR37H+forYWXhiqPP+QX7ZcPIqA==
From: "Andrey" <norn@parahub.io>
In-Reply-To: <6102397.8uLHfb51uz@voltaire>
Content-Type: text/plain; charset="utf-8"
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
 <6102397.8uLHfb51uz@voltaire>
Date: Sat, 19 Dec 2026 15:50:07 +0000
Cc: b.a.t.m.a.n@lists.open-mesh.org, sw@simonwunderlich.de,
 antonio@mandelbit.com, sven@narfation.org
To: "Marek Lindner" <marek.lindner@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <714e7029-0ba7-cd0d-7ce4-12a5cca900eb@parahub.io>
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
Message-ID-Hash: WOJMPELZOUQJUW2DWKYSBQ2M4HCEUNBE
X-Message-ID-Hash: WOJMPELZOUQJUW2DWKYSBQ2M4HCEUNBE
X-Mailman-Approved-At: Sat, 19 Dec 2026 16:52:24 +0100
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/WOJMPELZOUQJUW2DWKYSBQ2M4HCEUNBE/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Saturday, 19 December 2026 05:10:52 CET Marek Lindner wrote:
> Your problem description is somewhat confusing. The first half of you=
r message
> talks about re-broadcast suppression while the proposed fix does not =
modify the
> re-broadcast suppression at all.

You are right, and thanks for reading it closely. Sven has rewritten it
in his mail, thank you Sven. v2 will use his text, with the mainline
Fixes tag that the batman-adv AGENTS.md asks for, not the batman-adv id
I mentioned to Sven:

Fixes: 3111beed0d59 ("batman-adv: Simple (re)broadcast avoidance")

Where the fix should go, batadv=5Fv=5Fogm=5Froute=5Fupdate() or
batadv=5Fv=5Fogm=5Fprocess() with batadv=5Fv=5Fogm=5Fprocess=5Fper=5Fou=
tif(), is for you
to decide. I can do v2 either way and rerun the test, and will send it
once that is settled.

> Let's focus on your test scenario which (if I understand correctly) l=
ooks like
> this:
>
> A - B - C - D
>        \ =5F=5F=5F /
>
> Everything is working as expected until the direct link between B & D=
 is
> severed.

Yes, links A - B, B - C, C - D and B - D. One difference: the link does
not fail. B's interface towards D is removed from bat0 ("batctl meshif
bat0 interface -M del bd", as in the v1 script). I did not test a link
failure.

> At this point, B stops forwarding OGMs emitted from A to C ?

Yes. B still receives A's OGMs directly from A, but does not forward
them towards C. Without bd, C gets them only through B. So C hears
nothing from A until B purges the stale neighbor entry, after
BATADV=5FPURGE=5FTIMEOUT. A ping from C to A, 12 s after the removal,
failed.

> If you do have an understanding of the problem (assuming this isn't a=
ll AI
> slop) can you describe in your own words, why the re-broadcast suppre=
ssion
> would be causing B to not forward A's OGMs to C?

The bug was found by an AI coding assistant, while it tested mesh over
the cable on a virtual copy of my setup. The analysis is its work too,
as v1 said, and it also drafted this reply, except the paragraph below.
Sven's description in his mail matches what the logs below show.

In my own words, why I care: I am building a universal mesh network for
parahub.io, and I have built a test setup in my house. I want the
routers to run the mesh over the cable instead of the radio, for better
performance, and this bug is on my way.

The firmware is open: https://github.com/parahub-io/parahub-mesh

> If you still have the test setup at your fingertips, can you please s=
hare the
> relevant debug logs?

Below, from B only. Setup: the namespace script from v1 on batman-adv
main (154c1017), built with CONFIG=5FBATMAN=5FADV=5FDEBUG and
CONFIG=5FBATMAN=5FADV=5FTRACING, "batctl meshif bat0 loglevel batman ro=
utes"
on B, read from the batadv=5Fdbg trace event. The interfaces are named
after their link, so B has ba, bc and bd. MAC addresses are replaced by
node.interface, so a.ab is A's interface towards B. The "Searching and
updating originator entry" lines are left out.

Unmodified module. Before the removal, B forwards A's OGM on bc. The
copy that comes back from C (over B - D - C, TTL 47) is suppressed for
bc. After the removal, B no longer forwards on bc:

281.827236 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 3225494814, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
281.827346 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
281.827385 Forwarding OGM2 packet on bc: throughput 1323, ttl 49, recei=
ved via ba
281.827418 Forwarding OGM2 packet on bd: throughput 1323, ttl 49, recei=
ved via ba
...
281.931325 Received OGM2 packet via NB: c.cb, IF: bc [b.bc] (from OG: a=
.ab, seqno 3225494814, throughput 1029, TTL 47, V 15, tvlv=5Flen 28)
281.931411 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
281.931427 OGM2 packet from a.ab on bc suppressed: single neighbor is s=
ource
...
282.211333 Interface deactivated: bd
282.211682 Removing interface: bd
282.212207 router/ifinfo purge: originator a.ab, iface: bd
282.212332 neighbor purge: originator a.ab, neighbor: d.db, iface: bd
282.212422 neighbor/ifinfo purge: neighbor a.ab, iface: bd
282.212626 Changing route towards: a.ab (now via c.cb - was via a.ab)
282.212751 batadv=5Fpurge=5Foutstanding=5Fpackets(): bd
...
282.759362 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 3225494815, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
282.759500 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
...
283.807701 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 3225494816, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
283.807900 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
...

The route change line does not say for which outgoing interface it is.
The same test with two debug lines added (diff at the end) shows that,
and the refused replacement on every following OGM:

465.932254 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 1600405829, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
465.932390 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
465.932434 Forwarding OGM2 packet on bc: throughput 1323, ttl 49, recei=
ved via ba
465.932471 Forwarding OGM2 packet on bd: throughput 1323, ttl 49, recei=
ved via ba
...
466.419925 Interface deactivated: bd
466.421662 Removing interface: bd
466.423922 router/ifinfo purge: originator a.ab, iface: bd
466.424032 neighbor purge: originator a.ab, neighbor: d.db, iface: bd
466.424048 neighbor/ifinfo purge: neighbor a.ab, iface: bd
466.424125 Changing route towards: a.ab (now via c.cb - was via a.ab) [=
outgoing bc]
466.424209 batadv=5Fpurge=5Foutstanding=5Fpackets(): bd
...
466.991980 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 1600405830, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
466.992210 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
466.992429 Not replacing router c.cb towards a.ab [outgoing bc]: router=
 has no metric, a.ab has one
...
468.028200 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 1600405831, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
468.028302 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
468.028346 Not replacing router c.cb towards a.ab [outgoing bc]: router=
 has no metric, a.ab has one
...

With the patch, the same wrong pick still happens, but the next OGM of =
A
replaces it and B forwards on bc again:

512.408032 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 3144015174, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
512.408075 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
512.408090 Forwarding OGM2 packet on bc: throughput 1323, ttl 49, recei=
ved via ba
512.408104 Forwarding OGM2 packet on bd: throughput 1323, ttl 49, recei=
ved via ba
...
512.747123 Interface deactivated: bd
512.748897 Removing interface: bd
512.753198 router/ifinfo purge: originator a.ab, iface: bd
512.753212 neighbor purge: originator a.ab, neighbor: d.db, iface: bd
512.753291 neighbor/ifinfo purge: neighbor a.ab, iface: bd
512.753406 Changing route towards: a.ab (now via c.cb - was via a.ab)
512.753454 batadv=5Fpurge=5Foutstanding=5Fpackets(): bd
...
513.376178 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 3144015175, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
513.376250 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
513.376271 Changing route towards: a.ab (now via a.ab - was via c.cb)
513.376284 Forwarding OGM2 packet on bc: throughput 1323, ttl 49, recei=
ved via ba
...
514.428315 Received OGM2 packet via NB: a.ab, IF: ba [b.ba] (from OG: a=
.ab, seqno 3144015176, throughput 4294967295, TTL 50, V 15, tvlv=5Flen =
28)
514.428422 OGM2 packet from a.ab on ba suppressed: single neighbor is o=
riginator
514.428471 Forwarding OGM2 packet on bc: throughput 1323, ttl 49, recei=
ved via ba
...

The debug lines used for the second log, not part of the patch:

--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -95,9 +95,10 @@
 	/* route changed */
 	} else if (neigh=5Fnode && curr=5Frouter) {
 		batadv=5Fdbg(BATADV=5FDBG=5FROUTES, bat=5Fpriv,
-			   "Changing route towards: %pM (now via %pM - was via %pM)\n",
+			   "Changing route towards: %pM (now via %pM - was via %pM) [outgoi=
ng %s]\n",
 			   orig=5Fnode->orig, neigh=5Fnode->addr,
-			   curr=5Frouter->addr);
+			   curr=5Frouter->addr,
+			   recv=5Fif =3D=3D BATADV=5FIF=5FDEFAULT ? "default" : recv=5Fif->=
net=5Fdev->name);
 	}
=20
 	/* decrease refcount of previous best neighbor */
--- a/net/batman-adv/bat=5Fv=5Fogm.c
+++ b/net/batman-adv/bat=5Fv=5Fogm.c
@@ -763,8 +763,15 @@
 		neigh=5Fifinfo =3D batadv=5Fneigh=5Fifinfo=5Fget(neigh=5Fnode, if=5F=
outgoing);
=20
 		/* if these are not allocated, something is wrong. */
-		if (!router=5Fifinfo || !neigh=5Fifinfo)
+		if (!router=5Fifinfo || !neigh=5Fifinfo) {
+			if (!router=5Fifinfo && neigh=5Fifinfo)
+				batadv=5Fdbg(BATADV=5FDBG=5FROUTES, bat=5Fpriv,
+					   "Not replacing router %pM towards %pM [outgoing %s]: router ha=
s no metric, %pM has one\n",
+					   router->addr, orig=5Fnode->orig,
+					   if=5Foutgoing->net=5Fdev->name,
+					   neigh=5Fnode->addr);
 			goto out;
+		}
=20
 		neigh=5Flast=5Fseqno =3D neigh=5Fifinfo->bat=5Fv.last=5Fseqno;
 		router=5Flast=5Fseqno =3D router=5Fifinfo->bat=5Fv.last=5Fseqno;

Regards,
Andrey

