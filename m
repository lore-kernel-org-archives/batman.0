Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7879606A31A
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 17:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=TLSL80FP
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 7FC4181218
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 18:07:55 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1798304875;
 b=ddXWGQzFN9Q2b+Dvd9UF9jkjKwlLbDyP0Z+CSbdteuajG3LaQPotsCsCps0mYaFm04a+t
 lIVgutN4V6/OuOIDr5pm6MX3HV6kcvgWfV0Vifn7oAKotpe1QcW1BQtIg+fvCtZazPfcVuD
 E+OyTiJhM23VdMYiix45ABEGg0xdh0Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1798304875; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=d1215mIDKNGgpCIT43vY9jmJqaIPO4Mb2Hk6t46d1no=;
 b=uLEoGC2d1K1FmxA9pNS1ofzwAKpbJzSgTYJt8jfSa7FZo2OHkcMJ8YRGeX1V7s6HRBD2/
 R7EyEOKMw9ZrQzAcedyl36UJ25ceuui1JVKr9AUBxdcW/C1LkkTNHRokTRBqrl1wlZHRIz9
 qXQ+GUg1emk+9Hbwf9pUsLy5DLU00K8=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 923AB80CDB
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 26 Dec 2026 18:07:22 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1798304852;
	b=IaBzh+s2gMq7rU+EcPMkXKGeMRrLDziEthAPwIKz/W3nQzTxW5t8uXLKIfMxuMkskNa3Tk
	t6vZU49joxK0KBCf9MVGby2w4qZK8ZIPKyzYijIpUCTJtZ2uThUP0X0HUe/0LxzhnC8Rbl
	Q36taR5zkjVOcxd5auvbuNCnrAIneXk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1798304852;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=d1215mIDKNGgpCIT43vY9jmJqaIPO4Mb2Hk6t46d1no=;
	b=vCTiOofsRo8xMIMHLnmi8D8bnlPyrfOXS7iu9MwfwnRn+JlUPkAmbrJVxK8mSpBxVydP/F
	0aVe1w/jVbnUM2k9nTTUe0DJks0a5I8J90Mg5k/GStCP79WBvspvQ/eKvLLzbXSQBPwq7g
	ot98HUORzkjrTvw2+r3CrKC/+BgWcV4=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=TLSL80FP;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id B1AE574C864;
	Sat, 26 Dec 2026 17:07:21 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1798304842; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=d1215mIDKNGgpCIT43vY9jmJqaIPO4Mb2Hk6t46d1no=;
	b=TLSL80FPlJEUCzQeGfdWNQurMQJAh0lPHOKdHiEEltD9h8D5NEFuHOP1NdKFxT7mH4VcH2
	AFrUtfCmp4aiQ2ZqtoucECyWYYNHoQQnOYWSRKbyEbD6qycHdZcvRHv10nQvDE2gP7TK9u
	bZRXvqJY8AiQsOLA87zzvjMe+Z+TVRWSnxzwViUzO/CaWmGJ3NSMfRAnpKb07HMLuVBWdi
	XqkKjGuGhg/YkLNuIP+O6ZIg6dkFHKGuU2fTOGd+9Ax8fBw0qZB/yJMPdNa/G6YYJIeQt+
	gqbCTSH3gsh7RKJlX+beky4mnI2GYx+N+tbS+H0wuQWB9MshdYOSi4JpWsLsDg==
From: "Andrey" <norn@parahub.io>
Content-Type: text/plain; charset="utf-8"
Date: Sat, 26 Dec 2026 17:07:21 +0000
Cc: marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com,
 sven@narfation.org, linus.luessing@c0d3.blue
To: b.a.t.m.a.n@lists.open-mesh.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <ec3fe730-6524-6404-570a-4690eaa43f18@parahub.io>
Subject: [RFC PATCH batadv] =?utf-8?q?batman-adv=3A?==?utf-8?q?_bat=5Fv=3A?=
 skip
 the route update for suppressed OGMs
User-Agent: SOGoMail 5.12.14
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
Message-ID-Hash: 3UIIDX6RPOTEESLDITHSTADBLKKIWDTF
X-Message-ID-Hash: 3UIIDX6RPOTEESLDITHSTADBLKKIWDTF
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/3UIIDX6RPOTEESLDITHSTADBLKKIWDTF/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrey Perliev <norn@parahub.io>

Since "batman-adv: keep state consistent when suppressing protocol
broadcasts", an OGM updates the route for an interface even when it is =
not
forwarded there. When the only neighbor on this interface sent the OGM,
this neighbor can become the next hop for packets received from it.

  A - U
  |   |
  O - B

For the interface towards A, U can select A as next hop to O. When the
interface between A and O is removed on both nodes, A sends the packets=
 for
O to U. U sends them back to A until the TTL expires. This lasts about =
5
seconds.

Move the suppression check back before the processing. For a suppressed
OGM, only update the metric, not the route. A neighbor which already is=
 the
router stays the router.

This does not cover all cases. batadv=5Fpurge=5Forig=5Fnode() can still=
 select
the neighbor. And with more than one neighbor on an interface, nothing =
is
suppressed and the loop stays.

Sashiko reported the loop for the patch named above. It was reproduced =
in
virtual machines, and this change was tested there.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/3a140f8f-2549-ac0c-77ac-5152fa42=
efc9%40parahub.io?part=3D1
Signed-off-by: Andrey Perliev <norn@parahub.io>
---
RFC, not meant to be applied as it is. This is the first of two ideas f=
or
the loop, as Marek asked. The second one is "batman-adv: bat=5Fv: drop =
the
metric for suppressed OGMs".
A third idea covers more cases: "batman-adv: wait for a newer OGM when =
the
router was purged".

It applies to main and stable, on top of "batman-adv: keep state consis=
tent
when suppressing protocol broadcasts". The example from that patch stil=
l
works (6 of 6 tests).

Longest outage between A and O, and number of rings that loop:

                                      with that patch  and this one
  nothing happened before             10 s,  0 of 8    0.4 s, 0 of 8
  link A - O was slower before         5 s,  8 of 8    0.7 s, 0 of 8
  U and B lost an interface before     5 s,  5 of 11     5 s, 6 of 8
  two neighbors on every interface     6 s,  8 of 8      6 s, 8 of 8

With bonding, packets use both of two equal ways again, as before that
patch. When a node on one of them dies, half of the packets are lost fo=
r
200 seconds, also as before.

The AI assistant (Claude) wrote the change and ran the tests. I can jud=
ge
the results, but not the code.

 net/batman-adv/bat=5Fv=5Fogm.c | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/net/batman-adv/bat=5Fv=5Fogm.c b/net/batman-adv/bat=5Fv=5F=
ogm.c
index af11cc09..2a741780 100644
--- a/net/batman-adv/bat=5Fv=5Fogm.c
+++ b/net/batman-adv/bat=5Fv=5Fogm.c
@@ -951,16 +951,6 @@ static void batadv=5Fv=5Fogm=5Fprocess(const struc=
t sk=5Fbuff *skb, int ogm=5Foffset,
 		if (!kref=5Fget=5Funless=5Fzero(&hard=5Fiface->refcount))
 			continue;
=20
-		forward =3D batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(bat=5Fpriv, eth=
hdr,
-							 ogm=5Fpacket, orig=5Fnode,
-							 neigh=5Fnode,
-							 if=5Fincoming,
-							 hard=5Fiface);
-		if (!forward) {
-			batadv=5Fhardif=5Fput(hard=5Fiface);
-			continue;
-		}
-
 		ret =3D batadv=5Fhardif=5Fno=5Fbroadcast(hard=5Fiface,
 						 ogm=5Fpacket->orig,
 						 hardif=5Fneigh->orig);
@@ -986,12 +976,27 @@ static void batadv=5Fv=5Fogm=5Fprocess(const stru=
ct sk=5Fbuff *skb, int ogm=5Foffset,
 				   ogm=5Fpacket->orig, hard=5Fiface->net=5Fdev->name,
 				   type);
=20
+			/* Only keep the metric up to date. The only neighbor
+			 * on this interface must not become the router for
+			 * its own packets.
+			 */
+			batadv=5Fv=5Fogm=5Fmetric=5Fupdate(bat=5Fpriv, ogm=5Fpacket,
+						   orig=5Fnode, neigh=5Fnode,
+						   if=5Fincoming, hard=5Fiface);
+
 			batadv=5Fhardif=5Fput(hard=5Fiface);
 			continue;
 		}
=20
-		batadv=5Fv=5Fogm=5Fforward(bat=5Fpriv, ogm=5Fpacket, orig=5Fnode,
-				     neigh=5Fnode, if=5Fincoming, hard=5Fiface);
+		forward =3D batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(bat=5Fpriv, eth=
hdr,
+							 ogm=5Fpacket, orig=5Fnode,
+							 neigh=5Fnode,
+							 if=5Fincoming,
+							 hard=5Fiface);
+		if (forward)
+			batadv=5Fv=5Fogm=5Fforward(bat=5Fpriv, ogm=5Fpacket, orig=5Fnode,
+					     neigh=5Fnode, if=5Fincoming,
+					     hard=5Fiface);
=20
 		batadv=5Fhardif=5Fput(hard=5Fiface);
 	}


