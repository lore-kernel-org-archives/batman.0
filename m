Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608B4606A31A
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 17:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=D5se4jzx
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 030A081669
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 18:09:01 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1798304941;
 b=Yt6TuYIKfMVEh6NG4D5dmL1Zj/tG6pfmIYh35y1vbAYQtcJdlVZtrRwpP3WPWcf/6g67X
 9cNAPinx/aJ9xCGBW/Ar7MqrjhrQ2VtZkVusztaPUqCfndNxuOetUrgWonZ43/tIY2Cos36
 y5YtymNJVMO+yIfPnVJGp4PQ0BHhBq0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1798304941; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=HqrQgcB/JbFFJzGTBh0BfLR37HYEmdDhNviX1rJ2BvU=;
 b=zr1/DtMmkN7vNJ5OTNpWOfZndsmzu6jjVIseBE8qn2AG+uwnAxdgy9FH+LwKetXU6kvK6
 PvIp5XvJWCBAP4ienAdE7ivSSAxBvaHR7fxFuFbDrqo6cVti6eyNpqeE39SVAlnEOE/iawL
 +od6vCj5aB88N2MKzJwwZtohvlg7ns4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 66F6381BA5
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 26 Dec 2026 18:07:52 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1798304872;
	b=QomHp4dWRQZFaltW7NZAelCigMu/wjoSdiZVZjtfHv2rEKUi8S6CC3tOy+78qIwH+Nus2p
	TnhGuencgZ/ihtmxXXG9zlubGMyWGm5LknfaVq8KbD3Bb5BrqIvSUw4mbQzLQDVAhzoxSy
	OSf/6pIcWp4tM1hKwSsURhYWosQjWzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1798304872;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=HqrQgcB/JbFFJzGTBh0BfLR37HYEmdDhNviX1rJ2BvU=;
	b=1j4Agfr9qODxHnB88rNT0IJwLB9vgylyXu5Q3MeEi87w8kWRPh0V4VvhI9CAwC56Zaw3+s
	jRoGsp3CHRYZGlqlY/i1Sjo9nDZxWQl6ScuGifoNEzUzthHUaw0klLH0S4r44X87J7cTYu
	Y9zLTAY4ZbhL83puTCZqS/TX/04Rgvs=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=D5se4jzx;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id CC68674B746;
	Sat, 26 Dec 2026 17:07:51 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1798304872; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=HqrQgcB/JbFFJzGTBh0BfLR37HYEmdDhNviX1rJ2BvU=;
	b=D5se4jzxvcvMTwJe0B9qBZp583tdwAiujHRJwsQRWEtat0lcGD0mhIvdpnb3N4JFusP7f3
	3b62BkrtcIp+klY7zEtgVoIDnLzUJBYqchjjJ8U+CuH3rstnfFUGVcW8OW0jDdlniX9luI
	fYp0q1n7PM30dVQ56VfhoXLF4vQtrECEmdLuwvIhwQ1CMbAWU5tjTVu1VLsk5ySlRtYTig
	ptkDE/nEoVF/X2iY4sxkiIYzNjrjqbRrlugsmx0XfhxFuF/iWVtrpa8gxQfO4lzLQ6q2G4
	x+fX6QeyHo6kJWjBZ/3BYLix0rCWPEqwox1Vtol9LCtRmFJhMg/QNleWVYlzjQ==
From: "Andrey" <norn@parahub.io>
Content-Type: text/plain; charset="utf-8"
Date: Sat, 26 Dec 2026 17:07:51 +0000
Cc: marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com,
 sven@narfation.org, linus.luessing@c0d3.blue
To: b.a.t.m.a.n@lists.open-mesh.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <aa07fb10-b205-6101-5a74-71dad1bb41b2@parahub.io>
Subject: [RFC PATCH batadv] =?utf-8?q?batman-adv=3A?= wait for a newer OGM
 when the
 router was purged
User-Agent: SOGoMail 5.12.14
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
Message-ID-Hash: IMDJGP55AW7JTGKXFY3OBBV2OBV6OG2T
X-Message-ID-Hash: IMDJGP55AW7JTGKXFY3OBBV2OBV6OG2T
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/IMDJGP55AW7JTGKXFY3OBBV2OBV6OG2T/>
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

When an interface is removed or a neighbor times out,
batadv=5Fpurge=5Forig=5Fnode() selects a new router from the remaining =
neighbors.
Their metrics can be outdated, and their path to the originator can lea=
d
back through this node.

  A - U
  |   |
  O - B

A loses its interface to O and selects U, while U still uses A. Packets=
 for
O go back and forth between A and U until the TTL expires. With
B.A.T.M.A.N. V, this ends after about 5 seconds, when the OGMs via B ar=
e
BATADV=5FOGM=5FMAX=5FORIGDIFF ahead.

Only remove a router whose neighbor was purged, and select no other. Th=
e
next OGM does this. In B.A.T.M.A.N. V, an OGM with an already known
sequence number no longer sets a missing router: the neighbor can have =
it
from this node.

Keep the TT entries when a route is removed. Otherwise, the clients of =
the
originator are unknown for some more seconds after the new route was fo=
und.
The entries are still removed when the originator times out.

The cost: there is no route until the next new OGM, for up to one secon=
d,
even if another neighbor has a good path. A gateway client can switch t=
o
another gateway in this time.

Sashiko reported the loop for "batman-adv: keep state consistent when
suppressing protocol broadcasts", but it also happens without that patc=
h.
It was reproduced in virtual machines, and this change was tested there=
.

Fixes: 9323158ef9f4 ("batman-adv: OGMv2 - implement originators logic")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/3a140f8f-2549-ac0c-77ac-5152fa42=
efc9%40parahub.io?part=3D1
Signed-off-by: Andrey Perliev <norn@parahub.io>
---
RFC, not meant to be applied as it is. This is a third idea for the loo=
p,
in addition to the two which Marek asked for: "batman-adv: bat=5Fv: ski=
p the
route update for suppressed OGMs" and "batman-adv: bat=5Fv: drop the me=
tric
for suppressed OGMs".

It is for the stable branch, on top of "batman-adv: keep state consiste=
nt
when suppressing protocol broadcasts". The example from that patch stil=
l
works (6 of 6 tests). It also works with this patch alone (6 of 6).

Random meshes with 12 nodes. An interface on a used path was removed 32
times and added again 4 times:

                              loops      lost packets   longest outage
  unmodified                  16 of 36       12 %       > 30 s
  with that patch             15 of 36        7 %          5 s
  that patch + first idea     15 of 36        6 %          5 s
  that patch + second idea    14 of 36        6 %          5 s
  that patch + this one        0 of 36        5 %          5 s
  this one alone (adapted)     0 of 36        4 %          5 s

In the ring above, nothing loops either, also with two neighbors on eve=
ry
interface. The connection is back after at most 6 seconds. In a triangl=
e,
the switch takes up to 1.5 seconds instead of 0.4.

Two known gaps:

- When an interface is removed and added again within a fraction of a
  second, its new table can still take a known OGM. Packets can then lo=
op
  until the next OGM.
- B.A.T.M.A.N. IV uses the same purge code, but its handling of known O=
GMs
  is unchanged. Nothing looped there in a few tests.

The TT part can become a patch of its own. Real hardware was not tested=
.

The AI assistant (Claude) wrote the change and ran the tests. I can jud=
ge
the results, but not the code.

 net/batman-adv/bat=5Fv=5Fogm.c  | 10 ++++++-
 net/batman-adv/originator.c | 53 +++++++++++++++----------------------
 net/batman-adv/routing.c    |  2 --
 3 files changed, 31 insertions(+), 34 deletions(-)

diff --git a/net/batman-adv/bat=5Fv=5Fogm.c b/net/batman-adv/bat=5Fv=5F=
ogm.c
index af11cc09..3b7bdff7 100644
--- a/net/batman-adv/bat=5Fv=5Fogm.c
+++ b/net/batman-adv/bat=5Fv=5Fogm.c
@@ -692,6 +692,7 @@ static int batadv=5Fv=5Fogm=5Fmetric=5Fupdate(struc=
t batadv=5Fpriv *bat=5Fpriv,
  * @ogm2: OGM2 structure
  * @orig=5Fnode: Originator structure for which the OGM has been recei=
ved
  * @neigh=5Fnode: the neigh=5Fnode through which the OGM has been rece=
ived
+ * @seqno=5Fage: 1 if the OGM is new, 0 if it is not new but valid
  * @if=5Fincoming: the interface where this packet was received
  * @if=5Foutgoing: the interface for which the packet should be consid=
ered
  *
@@ -702,6 +703,7 @@ static bool batadv=5Fv=5Fogm=5Froute=5Fupdate(struc=
t batadv=5Fpriv *bat=5Fpriv,
 				      const struct batadv=5Fogm2=5Fpacket *ogm2,
 				      struct batadv=5Forig=5Fnode *orig=5Fnode,
 				      struct batadv=5Fneigh=5Fnode *neigh=5Fnode,
+				      int seqno=5Fage,
 				      struct batadv=5Fhard=5Fiface *if=5Fincoming,
 				      struct batadv=5Fhard=5Fiface *if=5Foutgoing)
 {
@@ -771,6 +773,12 @@ static bool batadv=5Fv=5Fogm=5Froute=5Fupdate(stru=
ct batadv=5Fpriv *bat=5Fpriv,
 			goto out;
 	}
=20
+	/* Without a router, only a new OGM is safe. The neighbor can have an
+	 * already known one from this node.
+	 */
+	if (!router && seqno=5Fage =3D=3D 0)
+		goto out;
+
 	batadv=5Fupdate=5Froute(bat=5Fpriv, orig=5Fnode, if=5Foutgoing, neigh=
=5Fnode);
 out:
 	batadv=5Fneigh=5Fnode=5Fput(router);
@@ -823,7 +831,7 @@ batadv=5Fv=5Fogm=5Fprocess=5Fper=5Foutif(struct bat=
adv=5Fpriv *bat=5Fpriv,
=20
 	/* if the metric update went through, update routes if needed */
 	return batadv=5Fv=5Fogm=5Froute=5Fupdate(bat=5Fpriv, ethhdr, ogm2, or=
ig=5Fnode,
-					 neigh=5Fnode, if=5Fincoming,
+					 neigh=5Fnode, seqno=5Fage, if=5Fincoming,
 					 if=5Foutgoing);
 }
=20
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index f06583ef..33c18086 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -1161,38 +1161,40 @@ batadv=5Fpurge=5Forig=5Fneighbors(struct batadv=
=5Fpriv *bat=5Fpriv,
 }
=20
 /**
- * batadv=5Ffind=5Fbest=5Fneighbor() - finds the best neighbor after p=
urging
+ * batadv=5Fpurge=5Forig=5Frouter() - remove the router if its neighbo=
r was purged
  * @bat=5Fpriv: the bat priv with all the mesh interface information
  * @orig=5Fnode: orig node which is to be checked
- * @if=5Foutgoing: the interface for which the metric should be compar=
ed
+ * @if=5Foutgoing: the interface for which the router should be checke=
d
  *
- * Return: the current best neighbor, with refcount increased.
+ * No other neighbor is selected here. Its metric can be outdated, and=
 its path
+ * can lead back through this node. The next OGM selects the new route=
r.
  */
-static struct batadv=5Fneigh=5Fnode *
-batadv=5Ffind=5Fbest=5Fneighbor(struct batadv=5Fpriv *bat=5Fpriv,
-			  struct batadv=5Forig=5Fnode *orig=5Fnode,
-			  struct batadv=5Fhard=5Fiface *if=5Foutgoing)
+static void batadv=5Fpurge=5Forig=5Frouter(struct batadv=5Fpriv *bat=5F=
priv,
+				     struct batadv=5Forig=5Fnode *orig=5Fnode,
+				     struct batadv=5Fhard=5Fiface *if=5Foutgoing)
 {
-	struct batadv=5Falgo=5Fops *bao =3D bat=5Fpriv->algo=5Fops;
-	struct batadv=5Fneigh=5Fnode *best =3D NULL;
+	struct batadv=5Fneigh=5Fnode *router;
 	struct batadv=5Fneigh=5Fnode *neigh;
+	bool purged =3D true;
+
+	router =3D batadv=5Forig=5Frouter=5Fget(orig=5Fnode, if=5Foutgoing);
+	if (!router)
+		return;
=20
 	rcu=5Fread=5Flock();
 	hlist=5Ffor=5Feach=5Fentry=5Frcu(neigh, &orig=5Fnode->neigh=5Flist, l=
ist) {
-		if (best && (bao->neigh.cmp(neigh, if=5Foutgoing, best,
-					    if=5Foutgoing) <=3D 0))
-			continue;
-
-		if (!kref=5Fget=5Funless=5Fzero(&neigh->refcount))
+		if (neigh !=3D router)
 			continue;
=20
-		batadv=5Fneigh=5Fnode=5Fput(best);
-
-		best =3D neigh;
+		purged =3D false;
+		break;
 	}
 	rcu=5Fread=5Funlock();
=20
-	return best;
+	if (purged)
+		batadv=5Fupdate=5Froute(bat=5Fpriv, orig=5Fnode, if=5Foutgoing, NULL=
);
+
+	batadv=5Fneigh=5Fnode=5Fput(router);
 }
=20
 /**
@@ -1208,7 +1210,6 @@ batadv=5Ffind=5Fbest=5Fneighbor(struct batadv=5Fp=
riv *bat=5Fpriv,
 static bool batadv=5Fpurge=5Forig=5Fnode(struct batadv=5Fpriv *bat=5Fp=
riv,
 				   struct batadv=5Forig=5Fnode *orig=5Fnode)
 {
-	struct batadv=5Fneigh=5Fnode *best=5Fneigh=5Fnode;
 	struct batadv=5Fhard=5Fiface *hard=5Fiface;
 	struct list=5Fhead *iter;
 	bool changed=5Fifinfo;
@@ -1229,11 +1230,7 @@ static bool batadv=5Fpurge=5Forig=5Fnode(struct =
batadv=5Fpriv *bat=5Fpriv,
 		return false;
=20
 	/* first for NULL ... */
-	best=5Fneigh=5Fnode =3D batadv=5Ffind=5Fbest=5Fneighbor(bat=5Fpriv, o=
rig=5Fnode,
-						    BATADV=5FIF=5FDEFAULT);
-	batadv=5Fupdate=5Froute(bat=5Fpriv, orig=5Fnode, BATADV=5FIF=5FDEFAUL=
T,
-			    best=5Fneigh=5Fnode);
-	batadv=5Fneigh=5Fnode=5Fput(best=5Fneigh=5Fnode);
+	batadv=5Fpurge=5Forig=5Frouter(bat=5Fpriv, orig=5Fnode, BATADV=5FIF=5F=
DEFAULT);
=20
 	/* ... then for all other interfaces. */
 	rcu=5Fread=5Flock();
@@ -1244,13 +1241,7 @@ static bool batadv=5Fpurge=5Forig=5Fnode(struct =
batadv=5Fpriv *bat=5Fpriv,
 		if (!kref=5Fget=5Funless=5Fzero(&hard=5Fiface->refcount))
 			continue;
=20
-		best=5Fneigh=5Fnode =3D batadv=5Ffind=5Fbest=5Fneighbor(bat=5Fpriv,
-							    orig=5Fnode,
-							    hard=5Fiface);
-		batadv=5Fupdate=5Froute(bat=5Fpriv, orig=5Fnode, hard=5Fiface,
-				    best=5Fneigh=5Fnode);
-		batadv=5Fneigh=5Fnode=5Fput(best=5Fneigh=5Fnode);
-
+		batadv=5Fpurge=5Forig=5Frouter(bat=5Fpriv, orig=5Fnode, hard=5Fiface=
);
 		batadv=5Fhardif=5Fput(hard=5Fiface);
 	}
 	rcu=5Fread=5Funlock();
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index 6442f5d0..c6be18fa 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -84,8 +84,6 @@ static void =5Fbatadv=5Fupdate=5Froute(struct batadv=5F=
priv *bat=5Fpriv,
 	if (curr=5Frouter && !neigh=5Fnode) {
 		batadv=5Fdbg(BATADV=5FDBG=5FROUTES, bat=5Fpriv,
 			   "Deleting route towards: %pM\n", orig=5Fnode->orig);
-		batadv=5Ftt=5Fglobal=5Fdel=5Forig(bat=5Fpriv, orig=5Fnode, -1,
-					  "Deleted route towards originator");
=20
 	/* route added */
 	} else if (!curr=5Frouter && neigh=5Fnode) {


