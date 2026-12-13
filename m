Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9810606A327
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 18:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=ab48Fsac
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 693ED84936
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 19:01:19 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797184879;
 b=xxyMy0qFVRKDFv1wm8CgDI7QsOVDspqTP+pSyCq5KIZofttZY/HCxEriMQAdEo4NlBY/5
 70QHsSy7DiT0BGBPIhi81OwqVLHuIsrVoNYSbUc7EC4tiVvU3BRLEjyOmaRNeiYrQyCL8CE
 VC36U8GW2OBRBwwJI8co45o+/Qe3n+E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797184879; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Eki/VpsbrGd1rWogI0QZsIzWMawa3zJXvTixDccO5Qo=;
 b=t5G9gaLnwnnZhDiJ1UUu8zMSyEaSZPXVwOhYUG6MVF3QbBe1885p+FjX7Kkt84O7T/rGO
 YWKC1hhF62pTHTSpcEB8ECTnSaA1zbowYDFh8CBG1NU6MxmJHQqCc226wytq3A3Iqhbu/64
 6puFbUurwTuDgOvvczwPULkCOINfrF4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 11DA9810EB
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 13 Dec 2026 19:00:53 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797184864;
	b=A0tlIp2dMVXLy7gqebg9Exw/kD91RCCRd+Yzq/JkzcdZ2JH4ctvWhqHj8HEkTgCIcZij2L
	v9BUvsGyeyN3bYHqd7m0xfff2YdKlhoyLYD8dTeoCC4QqUGDP6lraA3IK7NVXHl1BA3EVQ
	0LPY8w0h9HYWpEQWHsQGrn6OgYBRLh0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797184864;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Eki/VpsbrGd1rWogI0QZsIzWMawa3zJXvTixDccO5Qo=;
	b=pi1BXh4KamWCWt0+8Qb28AtcHHcUM72vzAakf1mF+Ee3wwvvkt/MeQhTMvlHQi7o72r0Pe
	NQPMO6GQr9ISDrgH5szxSn+91j0mkX4+Pp5qM0DCYmeDgDPggF95nW5ktLIIJV/mPeitfS
	XW+u8qsrg+8+idZ1zHO0DpW/Ue6Bz1o=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=ab48Fsac;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 029E11FFB5;
	Sun, 13 Dec 2026 18:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797184853;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Eki/VpsbrGd1rWogI0QZsIzWMawa3zJXvTixDccO5Qo=;
	b=ab48FsacQ2+cj8m4/U2M1SNkPcLotjmDEO5fdEGyOmr/rVE4qeJOSjvJF/iBt0sNItgePx
	4Cc5FlCJnds4M0+fV/mNwYYXt73xrgJA6qYaeUl/zZ1/FdmxQpogNvTmWBTXFRvaXr3STw
	JD3IY3+mzyo/boyoo4xdBJsvvRMy0GE=
From: Sven Eckelmann <sven@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH batadv] batman-adv: tt: avoid oversized OGM TVLVs for
 local
 changes
Date: Sun, 13 Dec 2026 19:00:51 +0100
Message-ID: <13598825.O9o76ZdvQC@sven-desktop>
In-Reply-To: 
 <20261213-tt-fallback-overfull-tvlv-v1-1-a6d883124213@narfation.org>
References: 
 <20261213-tt-fallback-overfull-tvlv-v1-1-a6d883124213@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart6626874.DvuYhMxLoT";
 micalg="pgp-sha512"; protocol="application/pgp-signature"
Message-ID-Hash: BQJM6TF6TRFMMF2BKZMF2NZCY4K7K3F4
X-Message-ID-Hash: BQJM6TF6TRFMMF2BKZMF2NZCY4K7K3F4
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/BQJM6TF6TRFMMF2BKZMF2NZCY4K7K3F4/>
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

--nextPart6626874.DvuYhMxLoT
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Sven Eckelmann <sven@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>
Date: Sun, 13 Dec 2026 19:00:51 +0100
Message-ID: <13598825.O9o76ZdvQC@sven-desktop>
MIME-Version: 1.0

On Sunday, 13 December 2026 18:22:15 CET Sven Eckelmann wrote:
[...]
> Let batadv_tt_prepare_tvlv_local_data() reject a TT TVLV which doesn't fit
> in the room left by the other OGM TVLV containers. It counts the VLANs
> under the VLAN list lock, so the check uses the real number of VLAN
> headers. If the changes don't fit, only announce the new TTVN. The other
> nodes then request the full table. A TT response only carries the TT TVLV
> and is limited by its own TVLV header.

As this doesn't work well when other components register containers (and then 
overflow the OGM again), I will have to find a different solution. Most likely 
rewrite the TVLV implementation... so much fun :(

Regards,
	Sven
--nextPart6626874.DvuYhMxLoT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCax7dUwAKCRBND3cr0xT1
y0+1AQDggiEt6xYU1qEmtrGKPb+qk1JNPN89n8ydcZHvy2AYbgD/U5ZE1hRR2yVG
HbUNICF8ShljaHqCcKaElTT91CYcAws=
=pmBu
-----END PGP SIGNATURE-----

--nextPart6626874.DvuYhMxLoT--



