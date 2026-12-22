Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DBB606A31A
	for <batman@archiver.kernel.org>; Tue, 22 Dec 2026 08:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=cbLPV0bh
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id ABC0E8494E
	for <batman@archiver.kernel.org>; Tue, 22 Dec 2026 09:55:59 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797929759;
 b=mLEtFUjkE0MMHrhQXuCH5p+s81Syql/xgAafBhihhfJ1qUduqRMjxPCT6Nwd0py/BdGU0
 n9kbwK+EMi1+I4356Xj7YU+H2hsZR/WtDoQzCpP5PXL15FafLxDTP5s8iZPyNwSysCdzKxb
 dyiZWOll7PQdfxX1AQqT7RsDksqR1oc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797929759; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Qm2Od2Ir/diCUDwU1v2VP9oinmgS6C6Ori1X12rIYBw=;
 b=t65ItuGdobAMtuffwe0EawAY0W5xJbwejNJJkiCByzSqPY8OhS0/UTi5SyudWbIOFc5Hg
 sfWbFAVP1E+QGNyNzy8A/3FUOHruSknShHsrUY3XFTi7yLokwmEW65hIn1OiUinLNJnSXlO
 sxa2X/061D76QNBKkBeEk2TmZ+3alZg=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id E768881903
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 22 Dec 2026 09:55:33 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797929744;
	b=pHPA2TDXYxhTxOxZFJU5ZblLYqBhVlRAX91TMtbx6JIopWaFapUWYlk1Wm/3okXdyGkGbH
	BnbN+2pGPH8qe7DoRwhb6Mtrb8fCtVl6uqTupfc4lC4h8Og+Tzwu7E0El0TsvKYi5xOAF/
	8gSd8Miml5Q34DuheIzskgQwQxV44wc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797929744;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=Qm2Od2Ir/diCUDwU1v2VP9oinmgS6C6Ori1X12rIYBw=;
	b=ZePNGmlqyI1oVh2gDpfYVsPlGXeu0KTPi/uTZ7hUz0/ZTYlmPrsntbvMP6qm/HTASrHi+H
	pXqymCcpid1gKrMPbMeUzyvBSHb4cRJDH+E15fFKZe+/5SLmGVk+wdxuXLxnL4ebS2klXH
	QeAOz+UFgfc05DV1MWjImD8wBhaTi0M=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=cbLPV0bh;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 26C3971D1E4;
	Tue, 22 Dec 2026 08:55:32 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1797929732; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=Qm2Od2Ir/diCUDwU1v2VP9oinmgS6C6Ori1X12rIYBw=;
	b=cbLPV0bhBvoTir22CLOknOa8iF/NIcKrplScFWTyaT2+PXRm5v2BNu+iwkEgLiAi1C7H7w
	0EfwJz7MVJ2+2ptnRg9C2/vRgkvqUYdO4L7jjaq7IxFOALJUqkdLZfcJNIof4iw5h57dZn
	b23pRkngQLgyyQnOLJzp9bNmxy5mCdQD+4ZOnMmWJV9S9d7S+vZnwma+dDu6XSUPoB0/P0
	whB+wdCkLkGWRHLUQnVeF8RMr0c3n5W8UzphIwOWg+rw+iXnyB1DvRypedwq6vGy7fFWjz
	MLGsjQJbmkixgt/7xy5lskO+9hsuUZMIWah3cmvB1JRwQkxcB8FjtMNdZ1d6UQ==
From: "Andrey" <norn@parahub.io>
Content-Type: text/plain; charset="utf-8"
Date: Tue, 22 Dec 2026 08:55:31 +0000
Cc: marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com,
 sven@narfation.org, linus.luessing@c0d3.blue
To: b.a.t.m.a.n@lists.open-mesh.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io>
Subject: [PATCH batadv] =?utf-8?q?batman-adv=3A?= keep state consistent when
 suppressing protocol broadcasts
User-Agent: SOGoMail 5.12.13
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
Message-ID-Hash: AKY67WG3ROURYMYEBNTSG5LZ6LLQZ7XG
X-Message-ID-Hash: AKY67WG3ROURYMYEBNTSG5LZ6LLQZ7XG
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/AKY67WG3ROURYMYEBNTSG5LZ6LLQZ7XG/>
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

The protocol broadcast suppression is intended to reduce unnecessary
packets transmitted over wired and wireless networks.

The current handling of broadcast suppression prevents protocol message=
s
from being processed, leading to inconsistent internal states and diver=
gent
views of the network topology.

For example, with four nodes:

  A - B - C - D
       \=5F=5F=5F=5F=5F/

C is the only neighbor on B's interface towards C. OGMs of A which B ge=
ts
back from C are not processed for this interface. B has no metric for C
there.

When B's interface towards D is removed, B selects C as next hop to A f=
or
this interface anyway. Packets from C to A are then sent back to C. B a=
lso
stops forwarding A's OGMs to C. C cannot reach A for 200 seconds, until=
 the
stale neighbor entry is purged (BATADV=5FPURGE=5FTIMEOUT).

Always process protocol messages before applying broadcast suppression.

The problem was found while testing a planned mesh setup in virtual
machines. The example above reproduces it on an unmodified kernel, usin=
g
network namespaces, and works with this change.

Fixes: 3111beed0d59 ("batman-adv: Simple (re)broadcast avoidance")
Suggested-by: Marek Lindner <marek.lindner@mailbox.org>
Suggested-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Andrey Perliev <norn@parahub.io>
---
One side effect I would like you to judge. In a ring of four nodes, eve=
ry
interface has one neighbor:

  A - U
  |   |
  O - B

When the interface between A and O is removed on both nodes, packets fr=
om A
to O, or from O to A, are lost for 7 to 9 seconds. With the unmodified
module it is less than one second. Until now, U told A about its path t=
o O
via B. With this patch it usually does not, because A's own path is as =
good.

If a suppressed interface only gets the metric update, without the rout=
e
update, the ring stays fast and the example above works too. I can send=
 that
form instead, if you prefer.

This is for the stable branch. It replaces my patch "batman-adv: bat=5F=
v:
replace a router without metric for the interface", which also has the
reproducer script:
https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.=
open-mesh.org/message/DDRKOTKN7PHT7IDLSY2OZ6I7JUDSZLGF/

The AI assistant (Claude) found the problem, wrote the change from Sven=
's
sketch and ran the tests. The description is Marek's wording plus the
example. I can judge the results, but not the code. Please review.

The tests from my last mail give the same results on stable as on main.=
 All
nodes were virtual. Real routers have not been tested yet.

 net/batman-adv/bat=5Fv=5Fogm.c | 34 ++++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/net/batman-adv/bat=5Fv=5Fogm.c b/net/batman-adv/bat=5Fv=5F=
ogm.c
index 70846c99..af11cc09 100644
--- a/net/batman-adv/bat=5Fv=5Fogm.c
+++ b/net/batman-adv/bat=5Fv=5Fogm.c
@@ -791,8 +791,10 @@ static bool batadv=5Fv=5Fogm=5Froute=5Fupdate(stru=
ct batadv=5Fpriv *bat=5Fpriv,
  * @neigh=5Fnode: the neigh=5Fnode through which the OGM has been rece=
ived
  * @if=5Fincoming: the interface where this packet was received
  * @if=5Foutgoing: the interface for which the packet should be consid=
ered
+ *
+ * Return: true if the packet should be forwarded, false otherwise
  */
-static void
+static bool
 batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(struct batadv=5Fpriv *bat=5Fp=
riv,
 			       const struct ethhdr *ethhdr,
 			       const struct batadv=5Fogm2=5Fpacket *ogm2,
@@ -802,7 +804,6 @@ batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(struct bat=
adv=5Fpriv *bat=5Fpriv,
 			       struct batadv=5Fhard=5Fiface *if=5Foutgoing)
 {
 	int seqno=5Fage;
-	bool forward;
=20
 	/* first, update the metric with according sanity checks */
 	seqno=5Fage =3D batadv=5Fv=5Fogm=5Fmetric=5Fupdate(bat=5Fpriv, ogm2, =
orig=5Fnode,
@@ -811,7 +812,7 @@ batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(struct bat=
adv=5Fpriv *bat=5Fpriv,
=20
 	/* outdated sequence numbers are to be discarded */
 	if (seqno=5Fage < 0)
-		return;
+		return false;
=20
 	/* only unknown & newer OGMs contain TVLVs we are interested in */
 	if (seqno=5Fage > 0 && if=5Foutgoing =3D=3D BATADV=5FIF=5FDEFAULT)
@@ -821,14 +822,9 @@ batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(struct ba=
tadv=5Fpriv *bat=5Fpriv,
 					       ntohs(ogm2->tvlv=5Flen));
=20
 	/* if the metric update went through, update routes if needed */
-	forward =3D batadv=5Fv=5Fogm=5Froute=5Fupdate(bat=5Fpriv, ethhdr, ogm=
2, orig=5Fnode,
-					    neigh=5Fnode, if=5Fincoming,
-					    if=5Foutgoing);
-
-	/* if the routes have been processed correctly, check and forward */
-	if (forward)
-		batadv=5Fv=5Fogm=5Fforward(bat=5Fpriv, ogm2, orig=5Fnode, neigh=5Fno=
de,
-				     if=5Fincoming, if=5Foutgoing);
+	return batadv=5Fv=5Fogm=5Froute=5Fupdate(bat=5Fpriv, ethhdr, ogm2, or=
ig=5Fnode,
+					 neigh=5Fnode, if=5Fincoming,
+					 if=5Foutgoing);
 }
=20
 /**
@@ -885,6 +881,7 @@ static void batadv=5Fv=5Fogm=5Fprocess(const struct=
 sk=5Fbuff *skb, int ogm=5Foffset,
 	u32 link=5Fthroughput;
 	u32 path=5Fthroughput;
 	u32 ogm=5Fthroughput;
+	bool forward;
 	int ret;
=20
 	ethhdr =3D eth=5Fhdr(skb);
@@ -954,6 +951,16 @@ static void batadv=5Fv=5Fogm=5Fprocess(const struc=
t sk=5Fbuff *skb, int ogm=5Foffset,
 		if (!kref=5Fget=5Funless=5Fzero(&hard=5Fiface->refcount))
 			continue;
=20
+		forward =3D batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(bat=5Fpriv, eth=
hdr,
+							 ogm=5Fpacket, orig=5Fnode,
+							 neigh=5Fnode,
+							 if=5Fincoming,
+							 hard=5Fiface);
+		if (!forward) {
+			batadv=5Fhardif=5Fput(hard=5Fiface);
+			continue;
+		}
+
 		ret =3D batadv=5Fhardif=5Fno=5Fbroadcast(hard=5Fiface,
 						 ogm=5Fpacket->orig,
 						 hardif=5Fneigh->orig);
@@ -983,9 +990,8 @@ static void batadv=5Fv=5Fogm=5Fprocess(const struct=
 sk=5Fbuff *skb, int ogm=5Foffset,
 			continue;
 		}
=20
-		batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(bat=5Fpriv, ethhdr, ogm=5Fp=
acket,
-					       orig=5Fnode, neigh=5Fnode,
-					       if=5Fincoming, hard=5Fiface);
+		batadv=5Fv=5Fogm=5Fforward(bat=5Fpriv, ogm=5Fpacket, orig=5Fnode,
+				     neigh=5Fnode, if=5Fincoming, hard=5Fiface);
=20
 		batadv=5Fhardif=5Fput(hard=5Fiface);
 	}

base-commit: f01dcf1853256f8b82b8bcf88a63037bc2822cd1

