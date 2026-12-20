Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE73606A31A
	for <batman@archiver.kernel.org>; Sun, 20 Dec 2026 07:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=0j22cV4M
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 8B50181C2E
	for <batman@archiver.kernel.org>; Sun, 20 Dec 2026 08:11:30 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797750690;
 b=AnTz/TeELnOtLwIHls0DeGaZy+5KHnHPcs6s74sZ0EffbYfqDrcZ9BBOlxjVgM0T+A3lG
 azrh6fG9Gil/X2KfgtTxE74kdVwhzULMK+XY315zmsCWU70AfSwXS+k4VUl3crE3kyTW6aq
 PrpN2IQrKI45WHlB9oyMlOFdv7fID1Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797750690; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=2/DNAR9JuOonZw66nAQEYUn6OOiUyogTgW9KkJo3YIA=;
 b=qMmPLosX+ToNUmPRdc4Kvnvl/X+PohxwXm1eIpKAMkXH94NUj3BOSay8lYsoziZGxYhep
 mr3U1BYwacm1ejulSgh7GWHSMsXRZpMTRqyPBmRJi1Ypu06ZMPbjB3hT6XCNhDImL2t1TLd
 N7gNmQiEWqNdAqRsVkfMHn+uOJcSBUA=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 7287B83F69
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 20 Dec 2026 08:11:05 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797750675;
	b=nEhAc5I1+FQPu5Nc2lhu/bwEyuF3o/va5/Zgd8USAzF+5HnxRlx/rhpRG07PxbYnjArFFr
	yqEom8R56w8CHRrg5jk+xH74StpHOz/S+YZiDRZHkra//Or8KMfK1XLRM7FzhPDcyxiEiP
	qV8RSYAj/YqwdDBx1tpGMBRBLosThb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797750675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2/DNAR9JuOonZw66nAQEYUn6OOiUyogTgW9KkJo3YIA=;
	b=hzuKxzhmrtQZ6OHm7bCA1I8r8u6SHvvauSkAHdjX1A6c9tw/8RME9zYKgMAwVoOwVYfPoo
	JxcyD5pnyfnzwf9U+9nk95xYcyeT8JdxKj6n7hgCdvYes3K5JTSOaVgUkZjVbf+D8iN+tT
	9PA8zoP0cEMwjd1K3oj3K3bTc0iZx7Y=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=0j22cV4M;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id A5B6E2067E;
	Sun, 20 Dec 2026 07:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797750663;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2/DNAR9JuOonZw66nAQEYUn6OOiUyogTgW9KkJo3YIA=;
	b=0j22cV4MXiwYY32boYcvfiJ7sT2gbrbkrXEw3hQt5wlEgFkSckdOq3OswMnKgvClk6tW+5
	dmrWlWqZXlZnrgvVo3n98UqtY4Wp+xPvxeG6oYnvPo+Io63kUwah9oktdbTZbjVUNW0jit
	5q38SzPrFblwWzE3cGav2B/3TM9C5MM=
From: Sven Eckelmann <sven@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org, Andrey <norn@parahub.io>,
 Marek Lindner <marek.lindner@mailbox.org>
Cc: sw@simonwunderlich.de, antonio@mandelbit.com,
 Linus =?UTF-8?B?TMO8c3Npbmc=?= <linus.luessing@c0d3.blue>
Subject: Re: [PATCH] batman-adv: bat_v: replace a router without metric for
 the
 interface
Date: Sun, 20 Dec 2026 08:10:58 +0100
Message-ID: <7495323.DvuYhMxLoT@sven-desktop>
In-Reply-To: <7517665.WbyNdk4fJJ@voltaire>
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
 <4427937.aeNJFYEL58@sven-desktop> <7517665.WbyNdk4fJJ@voltaire>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart7772398.lOV4Wx5bFT";
 micalg="pgp-sha512"; protocol="application/pgp-signature"
Message-ID-Hash: ZTZ4G533CUEEGRCDEA7KRAKG7TGFLYUM
X-Message-ID-Hash: ZTZ4G533CUEEGRCDEA7KRAKG7TGFLYUM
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/ZTZ4G533CUEEGRCDEA7KRAKG7TGFLYUM/>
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

--nextPart7772398.lOV4Wx5bFT
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 20 Dec 2026 08:10:58 +0100
Message-ID: <7495323.DvuYhMxLoT@sven-desktop>
In-Reply-To: <7517665.WbyNdk4fJJ@voltaire>
MIME-Version: 1.0

On Sunday, 20 December 2026 06:53:12 CET Marek Lindner wrote:
[...]
> IMHO this is the real issue that should be addressed.
> 
> The broadcast suppression is meant to reduce the packets sent over the wire / 
> wireless and not leave internal structures in an inconsistent state. As far as 
> I can judge from the debug logs, generally the suppression works as intended.
> 
> Rough outline of the new suppression handling:
> 
> in batadv_v_ogm_process()
>  - netdev_for_each_lower_private_rcu()
>    - batadv_v_ogm_process_per_outif() [remove batadv_v_ogm_forward()]
>    - batadv_hardif_no_broadcast()
>    - if BATADV_HARDIF_BCAST_OK && forward = true invoke batadv_v_ogm_forward()

[...]
> @Sven: Do you agree this approach would resolve the issue reported by Andrey?

Yes, sounds a little bit like what I had in mind:


/* batadv_v_ogm_process_per_outif(): return the route_update() result instead of forwarding */

/* batadv_v_ogm_process(), per hard_iface */
forward = batadv_v_ogm_process_per_outif(..., hard_iface);
if (forward) {
        ret = batadv_hardif_no_broadcast(hard_iface, ogm_packet->orig,
                                         hardif_neigh->orig);
        if (ret == BATADV_HARDIF_BCAST_OK)
                batadv_v_ogm_forward(..., hard_iface);
        else
                /* existing debug message */
}



Of course, the actual implementation has to be fleshed out and checked.

Regards,
	Sven
--nextPart7772398.lOV4Wx5bFT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCayd/ggAKCRBND3cr0xT1
ywnqAQC0mngJWwNpzM6skDBxLYYZEJKHe5ux8oJSLB4jHuty/gD+Jgntpy8FaBTn
znlhf2qQfn8nU+F9tF5k7nn1Z5uEOQw=
=xt1z
-----END PGP SIGNATURE-----

--nextPart7772398.lOV4Wx5bFT--



