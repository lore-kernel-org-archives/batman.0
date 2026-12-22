Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35319606A31A
	for <batman@archiver.kernel.org>; Tue, 22 Dec 2026 13:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=LGHLCBFu
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id CB9B6805C0
	for <batman@archiver.kernel.org>; Tue, 22 Dec 2026 14:31:40 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797946300;
 b=NpGY8Kk1egj5URvv6Q8YvvbF/YEjWTMpj/C1qwjHhxUsI+WVOV2QXTDq33/ay8DP7qT/O
 edcT7uE0DhsnGqvHTAsaaW5PMmxmibLwuFrowTe1svpnPe/eqFaMJi6zq2lE/iWDvP8kh9t
 FtVvNN/QUug00iV/RuDfM08qBI/5HPA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797946300; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Lt/I6rLRMO9LeXbZRYOV0H8dpocDb+yn5MwelqkJDv8=;
 b=SwX+17wcpq7Xjd5PXLMZKaU8lgdRqt6UFjb5OUGuWTCBT47o8EQMnEF7lX7uegQmg8klv
 tNnnnmrhntb4V7daiTi/mAmfSkxv6yybJt3gmCrFNwvcgUmyUHi23UdLB+/DXVl6H+Cc64e
 0Ak7CCajmlKFwBiNEofBdMTYM3Pl6kY=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id B4D75808FB
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 22 Dec 2026 14:31:13 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797946284;
	b=UsS32nNlfzDLne1Csn7yciz65IY9z6qapDT1kpH2Mfl1cyzsX0cV1MXIPvJc5VOZlCz9S2
	XfSDadjFmnpr9t/yWOPbs5GalE5iY8llv0OJ82jb0jaSBUyCZMOM/bGIkNV3i1Al9Tb8Kd
	JQ2adwAxVN8G3NlKXdppb2RasdygYqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797946284;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lt/I6rLRMO9LeXbZRYOV0H8dpocDb+yn5MwelqkJDv8=;
	b=ebtUPU8ICK5jcxDRmuUViQ4J1p+ciP/cLH2aLbax8mye4psNJYkhcLAdpuU/BQbsaGQBFL
	EmjUJ+k82SY7F5fxkhWMEZEObVQcDZqn+rlzFl19J+++vZCYH3LcZAUDoGGYgNBKa5KfSj
	9u3LH3PaiyhJgTRknLtgBH3ADjLb/Qo=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=LGHLCBFu;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 49EE468EA16;
	Tue, 22 Dec 2026 13:31:12 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1797946272; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Lt/I6rLRMO9LeXbZRYOV0H8dpocDb+yn5MwelqkJDv8=;
	b=LGHLCBFuZD1INCyNOT36nEQ4e+j28pSGwElpFYfiGANkrdxHt+QdCSb6de+QMECQdY1QLu
	mWntukr2xuem6rjGUcHcv1Z43BXnl5X3vL4qzqUdxSOsqFXmBBPH6pFkfxr/B4AVs9NMt0
	TJh+KpzaNDCGSUveGeWZ8XGiBxr5cY6Zxl7WhdpjDYXckhlDpzZtNTigQ/+lFMYLHs6yld
	auo196G6LX+DlHjd0nTW7aTK81z9qNguzxcSvWmo7PgqOsjMojeRbDdAkXVAi0DjhGLfx5
	htyivtmRhpCwTif6Vst6qmpbPu+FmGqaSL+Kq1TxcawoT9nBy9IVzx30XQVFBQ==
From: "Andrey" <norn@parahub.io>
In-Reply-To: <5617662.FMhQkTaH9n@voltaire>
Content-Type: text/plain; charset="utf-8"
References: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io>
 <5617662.FMhQkTaH9n@voltaire>
Date: Tue, 22 Dec 2026 13:31:12 +0000
Cc: b.a.t.m.a.n@lists.open-mesh.org, sw@simonwunderlich.de,
 antonio@mandelbit.com, sven@narfation.org, linus.luessing@c0d3.blue
To: "Marek Lindner" <marek.lindner@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <a9cfd165-fbf9-7606-4f3e-da0ec0d21d18@parahub.io>
Subject: =?utf-8?q?Re=3A?= [PATCH batadv] =?utf-8?q?batman-adv=3A?= keep state
 consistent when suppressing protocol broadcasts
User-Agent: SOGoMail 5.12.14
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
Message-ID-Hash: OGUYWYZMI5QSVW2XZWMVEK2JBCZXQ3BY
X-Message-ID-Hash: OGUYWYZMI5QSVW2XZWMVEK2JBCZXQ3BY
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/OGUYWYZMI5QSVW2XZWMVEK2JBCZXQ3BY/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 22 December 2026 12:26:44 CET Marek Lindner wrote:
> - traffic should never loop (for example, A believes the best path to=
 B is
> via O while O believes the best path to B is via A)

With this patch it can loop. Sashiko reported it, and the tests confirm=
 it:
https://sashiko.dev/#/patchset/3a140f8f-2549-ac0c-77ac-5152fa42efc9@par=
ahub.io?part=3D1

  A - U
  |   |
  O - B

When the interface between A and O is removed on both nodes, A sends pa=
ckets
for O to U, and U sends them back to A until the TTL expires. This last=
s 4 to
6 seconds. It happens, for example, when the link between A and O was s=
lower
before.

> Comparing the patch with current code isn't that meaningful because t=
he
> broadcast suppression impacted the routing finding aspect of the prot=
ocol.

You are right. The AI assistant has now also tested a module without an=
y OGM
suppression, in the same virtual ring. It loops there too, for 4 to 5 s=
econds.
So the loop comes from the protocol, and the suppression prevents it,
unintentionally: the only neighbor on an interface does not get into th=
e
table for this interface, so packets do not go back to where they came =
from.

My bug is the exception. After an interface is removed, this neighbor i=
s
selected anyway, and nothing replaces it.

> Can you share more details of about this proposal, perhaps the AI gen=
erated
> patch? It is not 100% clear what your suggestion entails.

It is this change to the unmodified code, instead of the patch I sent:

--- a/net/batman-adv/bat=5Fv=5Fogm.c
+++ b/net/batman-adv/bat=5Fv=5Fogm.c
@@ -979,6 +979,11 @@ static void batadv=5Fv=5Fogm=5Fprocess(const struc=
t sk=5Fbuff *skb, int ogm=5Foffset,
 				   ogm=5Fpacket->orig, hard=5Fiface->net=5Fdev->name,
 				   type);

+			/* nobody there needs the OGM, but keep the metric */
+			batadv=5Fv=5Fogm=5Fmetric=5Fupdate(bat=5Fpriv, ogm=5Fpacket,
+						   orig=5Fnode, neigh=5Fnode,
+						   if=5Fincoming, hard=5Fiface);
+
 			batadv=5Fhardif=5Fput(hard=5Fiface);
 			continue;
 		}

But I do not recommend it anymore. It can loop as well, when U and B ha=
ve
lost another interface before (5 of 7 rings).

> In either case, faster convergence in certain scenarios are unrelated=
 to
> this particular bugfix.

Agreed. For me this is only about the loop. I see two ways:

1. The patch I sent stays as it is. It fixes my bug. A ring can loop fo=
r a
   few seconds, as it does without suppression.

2. My first patch with one addition, the diff is below. It fixes my bug=
 too,
   and nothing looped in the same tests. A neighbor with a metric repla=
ces a
   router without one. When an OGM is suppressed, the neighbor loses it=
s old
   metric for this interface.

With bonding, 1 uses only one of two equal ways, as without suppression=
.
2 uses both, as today, but when a node on one of them dies, half of the
packets are lost for 200 seconds, also as today.

Judging by the results I would take the second, but you know the protoc=
ol.
Which one do you prefer?

Regards,
Andrey

(Drafted with the assistant, as before.)

The diff for 2, for stable and main:

--- a/net/batman-adv/bat=5Fv=5Fogm.c
+++ b/net/batman-adv/bat=5Fv=5Fogm.c
@@ -756,19 +756,26 @@ static bool batadv=5Fv=5Fogm=5Froute=5Fupdate(str=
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
+		/* The router can lack a metric for this outgoing interface.
+		 * Its OGMs are not processed for an interface as long as it is
+		 * the only neighbor there. Any neighbor with a metric is a
+		 * better choice.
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
@@ -865,6 +872,31 @@ batadv=5Fv=5Fogm=5Faggr=5Fpacket(int buff=5Fpos, i=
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
@@ -979,6 +1011,8 @@ static void batadv=5Fv=5Fogm=5Fprocess(const struc=
t sk=5Fbuff *skb, int ogm=5Foffset,
 				   ogm=5Fpacket->orig, hard=5Fiface->net=5Fdev->name,
 				   type);
=20
+			batadv=5Fv=5Fogm=5Fmetric=5Fremove(neigh=5Fnode, hard=5Fiface);
+
 			batadv=5Fhardif=5Fput(hard=5Fiface);
 			continue;
 		}

