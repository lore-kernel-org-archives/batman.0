Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF25606A32F
	for <batman@archiver.kernel.org>; Sat, 19 Dec 2026 10:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=TfCSwxDi
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id DA4178084B
	for <batman@archiver.kernel.org>; Sat, 19 Dec 2026 11:31:38 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797676298;
 b=fRMn6HzCzsELiibb2oeXvtQZJvNZqwwfUNryKp0+o7ponKqYsrMsK/gaCArCHv3ViVln1
 QNCw6pU8On+dHEa5OZsRo3CKRrMd8iAYuF4C16h0rgDFJ//v1aabpSDx2uDHhr9Qe0KmzCB
 b9hqBOQA1TGFjf9unCwOV3woNyhXSLQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797676298; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=q/150hOwUidwr1gESaz7xIXx1B82XwmmK/Zc/5qi4xo=;
 b=WqcM5hbeW+U7wKvTlyEKUpSibtioAiOZYsv1T+dycxD82SfslKcP8oDN7v3BCvE1JUGev
 H46Z6XC+4vC8O1COdx4FFZ0xMFSjOJNwjWOYYtobzuDNrGp0QGWSK/GBocUvo+qyep8BvZ/
 zGFP0o81cwWmBDZg80x7UJy+DjZ9HX0=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 2F93781233
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 19 Dec 2026 11:31:15 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797676285;
	b=sj4q1zmmWCLTywsmmqYXc42an6Zs+9lAYGJSiSfF+BG8iSby/6A2l1YERLcc2+3/3fgJ0k
	3v24dysG7V0O9cb3fZIAW0AW9Dw9SSEWQkmIUCQCJeINGAkleIG05nOnUPI7HqigPwi9vx
	0pK6SaKkjfzq8Fj+ImjZvdqRZT3WBzg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797676285;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q/150hOwUidwr1gESaz7xIXx1B82XwmmK/Zc/5qi4xo=;
	b=IpzLGtHwp7FuiO0NDZzwL4qte32N12nEsu5NoaT3pOuN/2m8iFJyhKzgZZVmXDQCde+AoV
	GD+cZIhMsdS9yBIHNa7CGce+UFomlGQQnECiwm3C7n2lQcH+/TOqG4mWUMXHD8hjoLPlsW
	VPN6FFpoGcSrc42tmt2o31VKSgyau0s=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=TfCSwxDi;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id E6C8B2026D;
	Sat, 19 Dec 2026 10:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797676274;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=q/150hOwUidwr1gESaz7xIXx1B82XwmmK/Zc/5qi4xo=;
	b=TfCSwxDiM8b9GzOWZrlsqkdaNW+hN5548mEyr+r+EzdcGFBeihqSdeLEFi5lm8p+uI99N+
	8txilbK6pkaZXlBoxojgcwrXe2sWFzXXDJ5GfI82Qll3OEpaAbb/bKYTZ6MLG22QkU3267
	8zrQuc+SZxBpgrUMlYIb+8ZPaFimqaE=
From: Sven Eckelmann <sven@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org, Andrey <norn@parahub.io>
Cc: Marek Lindner <marek.lindner@mailbox.org>, sw@simonwunderlich.de,
 antonio@mandelbit.com
Subject: Re: [PATCH] batman-adv: bat_v: replace a router without metric for
 the
 interface
Date: Sat, 19 Dec 2026 11:31:10 +0100
Message-ID: <4427937.aeNJFYEL58@sven-desktop>
In-Reply-To: <6102397.8uLHfb51uz@voltaire>
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
 <6102397.8uLHfb51uz@voltaire>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart4434547.44csPzL39Z";
 micalg="pgp-sha512"; protocol="application/pgp-signature"
Message-ID-Hash: SQNQRPSU7T3MMYMUPBPI5NSGZBPHWINR
X-Message-ID-Hash: SQNQRPSU7T3MMYMUPBPI5NSGZBPHWINR
X-MailFrom: sven@narfation.org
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/SQNQRPSU7T3MMYMUPBPI5NSGZBPHWINR/>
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

--nextPart4434547.44csPzL39Z
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Sven Eckelmann <sven@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org, Andrey <norn@parahub.io>
Date: Sat, 19 Dec 2026 11:31:10 +0100
Message-ID: <4427937.aeNJFYEL58@sven-desktop>
In-Reply-To: <6102397.8uLHfb51uz@voltaire>
MIME-Version: 1.0

On Saturday, 19 December 2026 05:10:52 CET Marek Lindner wrote:
> Your problem description is somewhat confusing. The first half of your message 
> talks about re-broadcast suppression while the proposed fix does not modify the 
> re-broadcast suppression at all.

I have to agree that the text is the usual LLM wall-of-text. I have tried to 
simpify it (unfortunately not a lot by length - only in context you need to 
have to track) but explicitly don't answer the questions asked by Marek. They 
are still open. It is to be decided (by persons interested in B.A.T.M.A.N. V) 
whether it is better to have a fix in batadv_v_ogm_route_update() or in 
batadv_v_ogm_process()+batadv_v_ogm_process_per_outif(). From here on, the 
rest is just the "simplified" commit message attempt:


An OGM is processed once per outgoing interface. This creates or updates
the sending neighbor's metric for this interface (batadv_neigh_ifinfo). It
also decides whether the OGM is forwarded on this interface.

The rebroadcast avoidance skips an outgoing interface when the sending
neighbor is the only neighbor on it. Forwarding the OGM there would only
echo it back to the sender. batadv_hardif_no_broadcast() reports this case
as BATADV_HARDIF_BCAST_DUPFWD, or as BATADV_HARDIF_BCAST_DUPORIG when the
sender is also the originator.

The skip also leaves out the metric. No batadv_neigh_ifinfo is created for
this neighbor and this interface.

batadv_find_best_neighbor() can still select such a neighbor as router for
the interface. batadv_v_neigh_cmp() returns 0 (equal throughput) when an
ifinfo is missing. A neighbor only replaces the current best one when it is
better. If the neighbor without ifinfo is iterated first, it stays the best
one. This happens when batadv_purge_orig_node() recalculates the routes,
for example after another hard interface was removed.

While the router stays the only neighbor on the interface, received OGMs
cannot replace it:

 batadv_v_ogm_process()
 OGM from the router
 \-batadv_hardif_no_broadcast()
   interface is skipped, no ifinfo is created

 batadv_v_ogm_process()
 OGM from another neighbor
 \-batadv_v_ogm_process_per_outif()
   |-batadv_v_ogm_route_update()
   | router has no ifinfo, gives up
   |
   \-batadv_v_ogm_forward()
     OGM is not from the router, not forwarded

The OGMs of the originator are then not forwarded on the interface.

Seen with four nodes, a - b - c - d in a line plus a faster link b - d.
After b's interface towards d is removed, b stops forwarding a's OGMs
towards c. c receives none of them for ~200 seconds (BATADV_PURGE_TIMEOUT)
and cannot reach a in that time. It ends when b purges the stale neighbor
entry.

Let a neighbor with a metric replace a router without one. When the router
has a metric, the throughput and sequence number checks stay as they are.


Regards,
	Sven
--nextPart4434547.44csPzL39Z
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCayZc7gAKCRBND3cr0xT1
y3oDAPoDEtrX0igRc3bhuks1PvCQSFebDg7OtsyWZ4DNEzyGDwD+JFvmgo3g6IaK
oF2AWyNXdjOfFQ/ca4B51p7dHT1w5wM=
=FT3i
-----END PGP SIGNATURE-----

--nextPart4434547.44csPzL39Z--



