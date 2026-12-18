Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71293606A334
	for <batman@archiver.kernel.org>; Fri, 18 Dec 2026 10:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=J7OjUcHe
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id DF26081908
	for <batman@archiver.kernel.org>; Fri, 18 Dec 2026 11:21:21 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797589281;
 b=RIYtIUHhqVzn1VQKPKT8e6Bb/tmvilW3PCHIbmrcmZw/wNp0kVOUUjTdzVQ9MEagSLeaF
 GedUNheBjMCSbIa2GcJ7NxV2GxqyLLUyQmWRN3+59I47nhtnp8x5bYBmEqEYmR0uK5gtbBy
 DRWZDA07SG/dovGxvAcbhdHlyNUVtmk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797589281; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=QZMM6R0DiG/iiRvYqmOQgGpq23+zO7pfZIFnAskbVtE=;
 b=XDxEpV8s2NuF2iRaFi+DegAltTGXnX0TBDIdRGyPjmtY8B03Pucnf3plHUKlcUegvpOQw
 3Xo2JQflv4zuVF5WxFGMXi1rFCIS9bsEmOH5lADWLQAAK1jGobboka3IBP9ArYjuLsPFtfY
 fOTGZlUZBmOGMHEUeEkiwnHe5rTGCBo=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 05351802F1
	for <b.a.t.m.a.n@lists.open-mesh.org>; Fri, 18 Dec 2026 11:09:00 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797588551;
	b=PVmFPJOR/vFMopO3/sLtXg9/gF3f3q7UH+rVIvm4y9fPnSlmym6Wrhk39sEzuXJjp+eMWV
	rE3/EfPMYyqQHpVO8r/GOsSR6JTLFOOCEoRfnzN0itXjJ0y8UYQOJ3WMeS7r1T5iXkkG+y
	fzN81QotHA/oVEYFfUs1aD6cxV4kONk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797588551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=QZMM6R0DiG/iiRvYqmOQgGpq23+zO7pfZIFnAskbVtE=;
	b=r3FdKmILGgReHeaD+bhXeUXI0R30kt6P/XI5Vs3VK9WkM2Gzd3rPPiqsfUHyGedttQEgqo
	2RQFlsjea0mqny35suSO6rAHl35S+da2GvC320DEbGzhRsA/M0jRECROYbC4W2NzGFDKki
	CJf15DHIY7KFZUPRxaCEoda1nqFoZcw=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=J7OjUcHe;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 311231F06F6;
	Fri, 18 Dec 2026 10:08:59 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1797588539; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=QZMM6R0DiG/iiRvYqmOQgGpq23+zO7pfZIFnAskbVtE=;
	b=J7OjUcHeJlZYwH5Jc3ms10zDpE7VVRgPIKpUEgKQl9X8G92/zktFEvH7bCR46bGOBXaFQj
	Dg8NPFjuuODrn1l6q9wYm7HDBNQ1pPAIlD/rbISQprBf9uSzqDmRtm4b8D2z2KPvH86ZS4
	Xaz/kE0EwppGdv5r0V9Y3E/YRCM/TZUyMZO7b55SHMVx7gG1+Ei0aAtjNC8CPxN8Ma/Iyk
	W9U3j5KFAGxHuWi1uGLy6VUBWj/gvMSwXh/hquvMxtmyOnGvFo3DKVAg+0ddGv8nRgqVtx
	6paCnVYq9KvWmw6gJi8RL54hukTHL/KAvz2e+59kQbjmh6tjBkrxanoimPnTaw==
From: "Andrey" <norn@parahub.io>
Content-Type: text/plain; charset="utf-8"
Date: Fri, 18 Dec 2026 10:08:58 +0000
Cc: marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com,
 sven@narfation.org
To: b.a.t.m.a.n@lists.open-mesh.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
Subject: [PATCH] =?utf-8?q?batman-adv=3A?==?utf-8?q?_bat=5Fv=3A?= replace a
 router
 without metric for the interface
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
Message-ID-Hash: DDRKOTKN7PHT7IDLSY2OZ6I7JUDSZLGF
X-Message-ID-Hash: DDRKOTKN7PHT7IDLSY2OZ6I7JUDSZLGF
X-Mailman-Approved-At: Fri, 18 Dec 2026 11:21:06 +0100
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/DDRKOTKN7PHT7IDLSY2OZ6I7JUDSZLGF/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrey Perliev <norn@parahub.io>

OGMs received from the only neighbor on a hard interface are not proces=
sed
for that interface as outgoing interface: batadv=5Fhardif=5Fno=5Fbroadc=
ast()
reports BATADV=5FHARDIF=5FBCAST=5FDUPFWD. This neighbor therefore never=
 gets a
batadv=5Fneigh=5Fifinfo for that interface.

batadv=5Ffind=5Fbest=5Fneighbor() can still select such a neighbor as r=
outer for
this outgoing interface. batadv=5Fv=5Fneigh=5Fcmp() returns 0 when an i=
finfo is
missing, so whichever neighbor is iterated first stays the best one. Th=
is
happens when batadv=5Fpurge=5Forig=5Fnode() recalculates the routes, fo=
r example
after another hard interface was removed from the mesh.

>From then on batadv=5Fv=5Fogm=5Froute=5Fupdate() never replaces this ro=
uter,
because it gives up when the router has no ifinfo for the outgoing
interface. batadv=5Fv=5Fogm=5Fforward() only forwards OGMs received fro=
m the
router, and those are never processed for this interface. The originato=
r
is no longer forwarded on the interface until the stale neighbor entry =
is
purged after BATADV=5FPURGE=5FTIMEOUT.

Seen with four nodes, a - b - c - d in a line plus a faster link b - d.
After b's interface towards d is removed, b stops forwarding a's OGMs
towards c: c receives none of them for 202 seconds and cannot reach a i=
n
that time.

Let a neighbor with a metric replace a router without one. The throughp=
ut
and sequence number comparison stays as it is whenever the router has a
metric.

The problem was found and this change was written with an AI coding
assistant (Claude by Anthropic) while investigating route loss in a
deployed B.A.T.M.A.N. V mesh. Testing is described below.

Fixes: a00797d8fa8f ("batman-adv: Simple (re)broadcast avoidance")
Signed-off-by: Andrey Perliev <norn@parahub.io>
---
Notes, not for the commit message:

Testing
- Reproducer below: four network namespaces. Debian 13, kernel
  6.12.122, batman-adv main at 154c101 built out of tree.
  Without this change, 3 of 3 runs: c receives none of a's OGMs after
  the interface removal (202 s until it recovers in a longer run) and
  ping c -> a fails. With it, 3 of 3 runs: c keeps receiving a's OGMs
  and the ping works.
- The same change on batman-adv 2025.4 as shipped in OpenWrt 25.12.6
  (kernel 6.12.112), in a virtual four-node mesh: interface removal,
  interface removal and re-add, and repeated failover between a wired
  and a wireless path. No regression seen.
- Not tested on real radios with this change.
- checkpatch.pl --strict: clean; the Fixes id check needs a batman-adv
  tree.

The fix could also go into batadv=5Ffind=5Fbest=5Fneighbor(), so that a
neighbor without ifinfo for the outgoing interface is never chosen in
the first place. This change sits where the stale router blocks the
recovery; the reproducer shows the problem either way.

Reproducer (run as root, the batman=5Fadv module loaded):

#!/bin/sh
# Four nodes, B.A.T.M.A.N. V: a - b - c - d in a line plus a faster b -=
 d link.
# c's interface towards b, and b's towards c, each have a single neighb=
or.
# Removing b's interface towards d makes b recompute its routes; afterw=
ards
# b should keep forwarding a's OGMs towards c.
ns() { ip netns exec "$@"; }
for n in a b c d; do ip netns del $n 2>/dev/null; ip netns add $n; done
link() { ip link add "$2" netns "$1" type veth peer name "$4" netns "$3=
"; }
link a ab b ba; link b bc c cb; link c cd d dc; link b bd d db
i=3D1
for n in a b c d; do
	ns $n batctl meshif bat0 interface create routing=5Falgo BATMAN=5FV
	for dev in $(ns $n ls /sys/class/net | grep -E '^[abcd][abcd]$'); do
		ns $n ip link set "$dev" up
		ns $n batctl meshif bat0 interface -M add "$dev"
		ns $n batctl hardif "$dev" throughput=5Foverride 150mbit
	done
	ns $n ip link set bat0 up
	ns $n ip addr add 10.0.0.$i/24 dev bat0
	i=3D$((i + 1))
done
ns b batctl hardif bd throughput=5Foverride 500mbit
ns d batctl hardif db throughput=5Foverride 500mbit
sleep 20
A=3D$(ns a cat /sys/class/net/ab/address)
seen() { ns c batctl o -H | awk -v o=3D"$A" '{x =3D ($1 =3D=3D "*") ? $=
2 : $1; s =3D ($1 =3D=3D "*") ? $3 : $2} x =3D=3D o {sub(/s$/, "", s); =
print s; exit}'; }
echo "before: c last heard a's OGM $(seen)s ago"
ns b batctl meshif bat0 interface -M del bd
for t in 5 10 15 20; do
	sleep 5
	echo "${t}s after removing b's interface to d: c last heard a $(seen)s=
 ago"
done
ns c ping -c 3 -W 1 10.0.0.1 >/dev/null 2>&1 && echo "ping c -> a: ok" =
|| echo "ping c -> a: FAILED"
for n in a b c d; do ip netns del $n; done

 net/batman-adv/bat=5Fv=5Fogm.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/net/batman-adv/bat=5Fv=5Fogm.c b/net/batman-adv/bat=5Fv=5F=
ogm.c
index 108bb14..10806f1 100644
--- a/net/batman-adv/bat=5Fv=5Fogm.c
+++ b/net/batman-adv/bat=5Fv=5Fogm.c
@@ -762,19 +762,26 @@ static bool batadv=5Fv=5Fogm=5Froute=5Fupdate(str=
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
+		/* A router without metric for this outgoing interface never
+		 * gets one: its OGMs are not processed for an interface on
+		 * which it is the only neighbor. Any neighbor with a metric
+		 * is a better choice.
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
--=20
2.43.0

