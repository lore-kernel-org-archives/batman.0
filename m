Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9452F606A31A
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 17:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=D1UEVEBi
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 3B028844E8
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 18:08:25 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1798304905;
 b=NBhFIUEbw1JDiHDz/OLGGo2MqeFbUKtH33FehA9UJdzMb25+SfwUu1vHpEXcXXNye1An0
 2hB3f0Wx95VsJgLcUXXhPSRolsit4SWAu3Q+dxMUEU5s+d5qyNo6GbGeOgcbJiR9bQNymQ+
 AMC2v9rVCnhaIQMnzGJ2uPkO41dDUSo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1798304905; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=g2DewFPOX8vpNl1dL7AiyMNzoTz3/Xx7ELi3KSEiYTg=;
 b=akfdda4ZSOm9jWXuSlY7dd2cxm8nDrqAyq2LcM6A1/fAIsPoVFWJ65mHHu6rXkDzPyQRU
 Au+g/RyiNacYKycFEbYyvsxJ38tYY8Mv4lS8th/wNmAhBFPoWkAX4Wo9rWHYVoSkxCkY3Bn
 fl0y6i+XVf1UWoY/Wp3CpPMzjPyRP5E=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id A87DD84365
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 26 Dec 2026 18:07:35 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1798304866;
	b=0WFNgD51iyJSHUEOIINM643WZN8ahe5/V5cOr7OFuA4hTZAiqZ2eFE0cLzv3xgJt6BHcLW
	sTU8KrQYgiGsINqRPSRGFIvMpHF4gx4XHOihofkMeyNnDFcv0Xk69ETZSLIGE16WONfm2i
	5n5zksug3IYdZHhIureBFrvpSyE/QNA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1798304866;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=g2DewFPOX8vpNl1dL7AiyMNzoTz3/Xx7ELi3KSEiYTg=;
	b=392L1N29VKL0oWptnXJ1+sjdx0jscipQ9wkf0Mf0zSfbxtNG/fwZ6kdlSthzjmXJlRoeKM
	uDp5zcMb2Gvf0A4LXAKTSk4eLKxYSVkywMXbWQZCiK0KEaYHfmWoYAIrQUVX0TW25sU/GF
	wjnxhMB2jgQW1aedlC9tyGgUYhrUAns=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=D1UEVEBi;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 405A274C5A0;
	Sat, 26 Dec 2026 17:07:35 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1798304855; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=g2DewFPOX8vpNl1dL7AiyMNzoTz3/Xx7ELi3KSEiYTg=;
	b=D1UEVEBirMXPpHUP3KCgY4cISy+JftM83Oah25/UqNVf5Sv/wsAezJVHGuGsr8eXPiG/Ph
	u6mvIwcZLS05KB0u16kB+3/SRguFpwN3TNx6XkZDvrfcTdQYbcEUbTDGsIwXIC2fT2nWNb
	7W9bOybWmgADE8KwQ2Efz5BK223pFb9m5bWQYxcmCctjYa/ZhwE/kqQmeXODYhFEzldebz
	kjMWy5nLxLSnQjwx9PDZTlkcoYoKowdPgaKpPD0z3gJSRduqCeLFu6hD3/Wro8iDsXpfBu
	K8VXCQhgBRQHVVmw92UXg+O83I6Lx2oFj5CvFp//TsG3CR3eXaoapHe5MI6mVA==
From: "Andrey" <norn@parahub.io>
Content-Type: text/plain; charset="utf-8"
Date: Sat, 26 Dec 2026 17:07:35 +0000
Cc: marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com,
 sven@narfation.org, linus.luessing@c0d3.blue
To: b.a.t.m.a.n@lists.open-mesh.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <7e28b4e9-0b88-1e0e-4593-72abaff41a8d@parahub.io>
Subject: [RFC PATCH batadv] =?utf-8?q?batman-adv=3A?==?utf-8?q?_bat=5Fv=3A?=
 drop
 the metric for suppressed OGMs
User-Agent: SOGoMail 5.12.14
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
Message-ID-Hash: 2OJ35S7ST3KOVQSXTFLMIRWOXCHIU5MX
X-Message-ID-Hash: 2OJ35S7ST3KOVQSXTFLMIRWOXCHIU5MX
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/2OJ35S7ST3KOVQSXTFLMIRWOXCHIU5MX/>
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
OGM, remove the metric which its sender still has for the interface. A
router without metric is replaced by the next neighbor which has one.

This does not cover all cases. With more than one neighbor on an interf=
ace,
nothing is suppressed and the loop stays.

Sashiko reported the loop for the patch named above. It was reproduced =
in
virtual machines, and this change was tested there.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/3a140f8f-2549-ac0c-77ac-5152fa42=
efc9%40parahub.io?part=3D1
Signed-off-by: Andrey Perliev <norn@parahub.io>
---
RFC, not meant to be applied as it is. This is the second of two ideas =
for
the loop, as Marek asked. The first one is "batman-adv: bat=5Fv: skip t=
he
route update for suppressed OGMs".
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
  nothing happened before             10 s,  0 of 8    0.2 s, 0 of 8
  link A - O was slower before         5 s,  8 of 8    0.5 s, 0 of 8
  U and B lost an interface before     5 s,  5 of 11     1 s, 0 of 8
  two neighbors on every interface     6 s,  8 of 8      6 s, 8 of 8

With bonding, packets use both of two equal ways again, as before that
patch. When a node on one of them dies, half of the packets are lost fo=
r
200 seconds, also as before.

The AI assistant (Claude) wrote the change and ran the tests. I can jud=
ge
the results, but not the code.

 net/batman-adv/bat=5Fv=5Fogm.c | 75 ++++++++++++++++++++++++++--------=
----
 1 file changed, 52 insertions(+), 23 deletions(-)

diff --git a/net/batman-adv/bat=5Fv=5Fogm.c b/net/batman-adv/bat=5Fv=5F=
ogm.c
index af11cc09..3df7b7d4 100644
--- a/net/batman-adv/bat=5Fv=5Fogm.c
+++ b/net/batman-adv/bat=5Fv=5Fogm.c
@@ -756,19 +756,24 @@ static bool batadv=5Fv=5Fogm=5Froute=5Fupdate(str=
uct batadv=5Fpriv *bat=5Fpriv,
 		router=5Fifinfo =3D batadv=5Fneigh=5Fifinfo=5Fget(router, if=5Foutgo=
ing);
 		neigh=5Fifinfo =3D batadv=5Fneigh=5Fifinfo=5Fget(neigh=5Fnode, if=5F=
outgoing);
=20
-		/* if these are not allocated, something is wrong. */
-		if (!router=5Fifinfo || !neigh=5Fifinfo)
+		/* if this is not allocated, something is wrong. */
+		if (!neigh=5Fifinfo)
 			goto out;
=20
-		neigh=5Flast=5Fseqno =3D neigh=5Fifinfo->bat=5Fv.last=5Fseqno;
-		router=5Flast=5Fseqno =3D router=5Fifinfo->bat=5Fv.last=5Fseqno;
-		neigh=5Fseq=5Fdiff =3D neigh=5Flast=5Fseqno - router=5Flast=5Fseqno;
-		router=5Fthroughput =3D router=5Fifinfo->bat=5Fv.throughput;
-		neigh=5Fthroughput =3D neigh=5Fifinfo->bat=5Fv.throughput;
-
-		if (neigh=5Fseq=5Fdiff < BATADV=5FOGM=5FMAX=5FORIGDIFF &&
-		    router=5Fthroughput >=3D neigh=5Fthroughput)
-			goto out;
+		/* Suppressed OGMs leave no metric. A router without one is
+		 * replaced by any neighbor which has one.
+		 */
+		if (router=5Fifinfo) {
+			neigh=5Flast=5Fseqno =3D neigh=5Fifinfo->bat=5Fv.last=5Fseqno;
+			router=5Flast=5Fseqno =3D router=5Fifinfo->bat=5Fv.last=5Fseqno;
+			neigh=5Fseq=5Fdiff =3D neigh=5Flast=5Fseqno - router=5Flast=5Fseqno=
;
+			router=5Fthroughput =3D router=5Fifinfo->bat=5Fv.throughput;
+			neigh=5Fthroughput =3D neigh=5Fifinfo->bat=5Fv.throughput;
+
+			if (neigh=5Fseq=5Fdiff < BATADV=5FOGM=5FMAX=5FORIGDIFF &&
+			    router=5Fthroughput >=3D neigh=5Fthroughput)
+				goto out;
+		}
 	}
=20
 	batadv=5Fupdate=5Froute(bat=5Fpriv, orig=5Fnode, if=5Foutgoing, neigh=
=5Fnode);
@@ -861,6 +866,31 @@ batadv=5Fv=5Fogm=5Faggr=5Fpacket(int buff=5Fpos, i=
nt packet=5Flen,
 	return next=5Fbuff=5Fpos <=3D packet=5Flen;
 }
=20
+/**
+ * batadv=5Fv=5Fogm=5Fmetric=5Fremove() - remove the metric of a neigh=
bour
+ * @neigh=5Fnode: the neigh=5Fnode through which the OGM has been rece=
ived
+ * @if=5Foutgoing: the interface for which the metric should be remove=
d
+ *
+ * The metric would not be updated anymore, but still look valid.
+ */
+static void batadv=5Fv=5Fogm=5Fmetric=5Fremove(struct batadv=5Fneigh=5F=
node *neigh=5Fnode,
+				       struct batadv=5Fhard=5Fiface *if=5Foutgoing)
+{
+	struct batadv=5Fneigh=5Fifinfo *neigh=5Fifinfo;
+	struct hlist=5Fnode *node=5Ftmp;
+
+	spin=5Flock=5Fbh(&neigh=5Fnode->ifinfo=5Flock);
+	hlist=5Ffor=5Feach=5Fentry=5Fsafe(neigh=5Fifinfo, node=5Ftmp,
+				  &neigh=5Fnode->ifinfo=5Flist, list) {
+		if (neigh=5Fifinfo->if=5Foutgoing !=3D if=5Foutgoing)
+			continue;
+
+		hlist=5Fdel=5Frcu(&neigh=5Fifinfo->list);
+		batadv=5Fneigh=5Fifinfo=5Fput(neigh=5Fifinfo);
+	}
+	spin=5Funlock=5Fbh(&neigh=5Fnode->ifinfo=5Flock);
+}
+
 /**
  * batadv=5Fv=5Fogm=5Fprocess() - process an incoming batman v OGM
  * @skb: the skb containing the OGM
@@ -951,16 +981,6 @@ static void batadv=5Fv=5Fogm=5Fprocess(const struc=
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
@@ -986,12 +1006,21 @@ static void batadv=5Fv=5Fogm=5Fprocess(const str=
uct sk=5Fbuff *skb, int ogm=5Foffset,
 				   ogm=5Fpacket->orig, hard=5Fiface->net=5Fdev->name,
 				   type);
=20
+			batadv=5Fv=5Fogm=5Fmetric=5Fremove(neigh=5Fnode, hard=5Fiface);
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


