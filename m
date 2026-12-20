Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A385C606A31A
	for <batman@archiver.kernel.org>; Sun, 20 Dec 2026 05:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kL2/Yoob
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 33E7F836EC
	for <batman@archiver.kernel.org>; Sun, 20 Dec 2026 06:53:54 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797746034;
 b=fSSPRKFOaVcGP6Fwi+JZNgFeVgIhwJE0SQqmOalIUaaLQJJD+onJNLpXXU3WPDfPpZqLU
 sLLvjA2Cl1kQhmjJSp4qYq5p6wOQWHfgAmdmfowRDb5RzOCwOUU/0FOuxItzxVRSnX4jotg
 f7W3hX2Bc+G+Wdv6CBL0NeVKftLlP64=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797746034; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=nFE8dsNTflUpOaMF8t6jgwHDiizBYeiiM3ID23d6oxI=;
 b=uF/yPjL7CSJnyq7TxBpjcFShRuPNjmqpHqTPG27qQcJqyzYOX3esnbpFzrhSXKXvxjw10
 RDggV2LJ3d2Dd2Ym7Hwf60Q1a0Jvz0A/BqDd8gsYJrqrwMTb2DX4/E4jXWNFfr082Vj7zi3
 WSHJQZASKckz5YWHHdU82Ot2g1UWtlo=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass header.from=mailbox.org policy.dmarc=reject
Authentication-Results: open-mesh.org; dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=mailbox.org policy.dmarc=reject
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 8CCC1817B1
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 20 Dec 2026 06:53:28 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797746019;
	b=ggjOYU+6cYn93TEEgHjNKZBW9+dORTcMULv/UotlWzlFFbNHHC/CHReR7x+4RNPOr9po06
	VO8Zauce0N+NmMx26MJ3+dBCA+Qb5TpFlh0OvXcyVHWVwWGRV22RFlP8HPEsqGnLQeghyx
	UHH0+Z20MSNJj3iRRFiCIoBYbmV3tSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797746019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nFE8dsNTflUpOaMF8t6jgwHDiizBYeiiM3ID23d6oxI=;
	b=MrL66AQYX9nwzeNlEDRglIv6NSu350PEYtKRhNvAazW+4Ei+wh7DeDgs8JnbNSE4A2fvwY
	3HTn6PPv/iojAUuw07vSnjmx1QGXEGGwduiFi5CSNqNppJoHrgneiatyUQZF7uf7e0nWCX
	K3w4pFJoIXWVLdMYxWcQTu0A8M358B8=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b="kL2/Yoob";
	spf=pass (diktynna.open-mesh.org: domain of marek.lindner@mailbox.org
 designates 80.241.56.171 as permitted sender)
 smtp.mailfrom=marek.lindner@mailbox.org;
	dmarc=pass (policy=reject) header.from=mailbox.org
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jsVtT04mFzMlbn;
	Sun, 20 Dec 2026 06:53:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812;
	t=1797746001;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nFE8dsNTflUpOaMF8t6jgwHDiizBYeiiM3ID23d6oxI=;
	b=kL2/Yoob3K/y6jcLtnHo+FwaunZEu2g5wHRJjMxR6ovoMxy/lW20zVvbZI6OtMxY4dk7ct
	2m0pIqV2O2WixbJ9qBUwqgrF4ElA9i1I5O27rAXrO85hDgGRqGX2Xiklc+h5yq1l0w+gH3
	v40KoAR/2CBf4Eh/XEX0iXV+8HYC6hAPwubiBcJfuPdR/ewhRASVMbj3I9fgRZX/PA4zcP
	jIZs6JJZ7hRj7ULInOXkyHEQ3Hx6RqO9bB+EvSyQHht1CFDiomdAXJWqHh5lfvVmf2QS8s
	DjAU9LckPeJas2wic9glKP8POzOm4HfRemcazZwrOhV0Itus/d6/68AuI6tzcg==
From: Marek Lindner <marek.lindner@mailbox.org>
To: b.a.t.m.a.n@lists.open-mesh.org, Andrey <norn@parahub.io>
Cc: sw@simonwunderlich.de, antonio@mandelbit.com,
 Sven Eckelmann <sven@narfation.org>,
 Linus =?UTF-8?B?TMO8c3Npbmc=?= <linus.luessing@c0d3.blue>
Subject: Re: [PATCH] batman-adv: bat_v: replace a router without metric for
 the
 interface
Date: Sun, 20 Dec 2026 06:53:12 +0100
Message-ID: <7517665.WbyNdk4fJJ@voltaire>
In-Reply-To: <4427937.aeNJFYEL58@sven-desktop>
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
 <6102397.8uLHfb51uz@voltaire> <4427937.aeNJFYEL58@sven-desktop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-MBO-RS-META: uyd7sxcxhwdh9owzos1rmgubpqhax1zu
X-MBO-RS-ID: 14a979acd29f879fddc
Message-ID-Hash: 4O3QCZA3VKE22PEV2PHJXT7ITGMMKEY6
X-Message-ID-Hash: 4O3QCZA3VKE22PEV2PHJXT7ITGMMKEY6
X-MailFrom: marek.lindner@mailbox.org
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/4O3QCZA3VKE22PEV2PHJXT7ITGMMKEY6/>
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

On Saturday, 19 December 2026 11:31:10 CET Sven Eckelmann wrote:
> The rebroadcast avoidance skips an outgoing interface when the sending
> neighbor is the only neighbor on it. Forwarding the OGM there would only
> echo it back to the sender. batadv_hardif_no_broadcast() reports this case
> as BATADV_HARDIF_BCAST_DUPFWD, or as BATADV_HARDIF_BCAST_DUPORIG when the
> sender is also the originator.
> 
> The skip also leaves out the metric. No batadv_neigh_ifinfo is created for
> this neighbor and this interface.

IMHO this is the real issue that should be addressed.

The broadcast suppression is meant to reduce the packets sent over the wire / 
wireless and not leave internal structures in an inconsistent state. As far as 
I can judge from the debug logs, generally the suppression works as intended.

Rough outline of the new suppression handling:

in batadv_v_ogm_process()
 - netdev_for_each_lower_private_rcu()
   - batadv_v_ogm_process_per_outif() [remove batadv_v_ogm_forward()]
   - batadv_hardif_no_broadcast()
   - if BATADV_HARDIF_BCAST_OK && forward = true invoke batadv_v_ogm_forward()

@Linus: Any objections or thoughts?

@Sven: Do you agree this approach would resolve the issue reported by Andrey?

Cheers,
Marek



