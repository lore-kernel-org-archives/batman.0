Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8294606A338
	for <batman@archiver.kernel.org>; Tue, 22 Dec 2026 03:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=G6WHrCAd
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 722DB820F9
	for <batman@archiver.kernel.org>; Tue, 22 Dec 2026 04:42:29 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797910949;
 b=DnWn0a4GOH6pTldr2VzjEdnGc2zrB/gJOs+5ejAXTp4tsePG7LLohawFt3desnWBoUTCx
 ff8lwe64vzxdXXSjl1Ax8VMF74CEjLWNfgz6B6sCgEqzEp8kHqJPf750r0mXPyv4Y4om5H/
 ySfQdHN5ODrCJMWi0Ukit46IIaNhZyI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797910949; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=9eIoWXsZDwVZBfnSlHkYy1sS1Z8MnULohs2Qyb9Lg1Y=;
 b=XWISrfGrG2TcuKHJaH+0UEXe2n6nT2C3IkZQGcTATz3G895FFnU9ZsdmZmBXJOSsLo/CW
 V1lRQY+ckEVqUuOzAFR9VPF8cYbAV6UAJgGkxk5WnZGWtfyd1/Da8seYDMyNwbOzJhXtmVM
 iF0isQKuagudxJtteqVY9wm2X+Bs5VM=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass header.from=mailbox.org policy.dmarc=reject
Authentication-Results: open-mesh.org; dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=mailbox.org policy.dmarc=reject
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id E3B50836EC
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 22 Dec 2026 04:42:04 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797910935;
	b=PlFhUCAHtFdyHk16oTVDh6L9BJxAZJK0lNcnU/O3UC9+r2Dnd8OuarEzYfNLIP4GAXQoEa
	s2eF4zmqJ2A2+fInXw6lVOr3KgxTnIppPmgA4uN9W0/CF1CYzzLQqZsq7rM2mdy6Oc9CyD
	lUcx1nOKSAUVAUA2QIDsI8yVhwuTgCQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797910935;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9eIoWXsZDwVZBfnSlHkYy1sS1Z8MnULohs2Qyb9Lg1Y=;
	b=Em5gxbeyaTtSeidXGWq/+CQRLiSS+MvLpKsVpFTouq28VK/YdE58UqAPWgrl6s0LftOzKB
	S+nglINBnu0wO1D+cXXfja1OuuMOlaw4mHXyk0S44KR7WammMZG0sB+q0p/5xO1M3mBiMr
	JxuoJreUWDND/ee0zVKifattlse9bwY=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b=G6WHrCAd;
	spf=pass (diktynna.open-mesh.org: domain of marek.lindner@mailbox.org
 designates 2001:67c:2050:0:465::102 as permitted sender)
 smtp.mailfrom=marek.lindner@mailbox.org;
	dmarc=pass (policy=reject) header.from=mailbox.org
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jtgsx6DsDzKp5q;
	Tue, 22 Dec 2026 04:41:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812;
	t=1797910917;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9eIoWXsZDwVZBfnSlHkYy1sS1Z8MnULohs2Qyb9Lg1Y=;
	b=G6WHrCAdeDww8uL9+4wFU/ERfJlVZkJfLoYRXmqS098VUl5Yx+2MwPa2rbsLsNCmnMTIJJ
	PtxTUfwQJLhUUfYEmbkRz2AEENYiJImX/jp57FNAB/talny6jL6DGpMH5LNVtjWsk5RO0e
	W+5qns+ipyoaW390LFHHxFsMqG0PsrpOQkYUEUQVqmVrp0eBd8pa4KDSIdSS4EpkNIfr+r
	kVrQBojbrGBI27lVNZkRrZipqZf18cwBtjOFuUSMSB5HMd+SkT1OaxVtLGIu1p0yKxFchN
	Ha3HZxIJ0tRzoNhqdRTldunAjVFnIBjc94F0ZVjUoqGh27IZEl3a0chQDuTcbw==
From: Marek Lindner <marek.lindner@mailbox.org>
To: Sven Eckelmann <sven@narfation.org>, b.a.t.m.a.n@lists.open-mesh.org
Cc: b.a.t.m.a.n@lists.open-mesh.org, sw@simonwunderlich.de,
 antonio@mandelbit.com,
 Linus =?UTF-8?B?TMO8c3Npbmc=?= <linus.luessing@c0d3.blue>,
 Andrey <norn@parahub.io>
Subject: Re: [PATCH] batman-adv: bat_v: replace a router without metric for
 the
 interface
Date: Tue, 22 Dec 2026 04:41:44 +0100
Message-ID: <10827241.gtipl9YmvM@voltaire>
In-Reply-To: <4f8ffd71-0cf5-be0e-5203-75b45f746b34@parahub.io>
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
 <7495323.DvuYhMxLoT@sven-desktop>
 <4f8ffd71-0cf5-be0e-5203-75b45f746b34@parahub.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-MBO-RS-ID: 3c7b579dfb1ddec311a
X-MBO-RS-META: trrrq3jho8r7jubpysi3f75oo6bag77f
Message-ID-Hash: TDK5OOONM7CTVTDCJMD4PXXUQLGZHIN7
X-Message-ID-Hash: TDK5OOONM7CTVTDCJMD4PXXUQLGZHIN7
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/TDK5OOONM7CTVTDCJMD4PXXUQLGZHIN7/>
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

On Monday, 21 December 2026 16:55:22 CET Andrey wrote:
> Thank you both. Marek, understood about the descriptions, and sorry for
> the time it took you. I will write it the way you suggested.

All good! We all started with a first patch at some point. :-)


> In my tests this resolves the issue. The AI assistant wrote the change
> in the form above and ran the tests. I cannot judge the code, only the
> results.

Feel free to send the patch to the list for review. Linus can weigh in at any 
point, no need to wait.

My suggestion for the patch wording (feel free to extend / modify):

batman-adv: keep state consistent when suppressing protocol broadcasts

The protocol broadcast suppression is intended to reduce unnecessary packets 
transmitted over wired and wireless networks. 

The current handling of broadcast suppression prevents protocol messages from 
being processed, leading to inconsistent internal states and divergent views 
of the network topology.

This patch ensures that protocol messages are always processed before applying 
broadcast suppression. 


> - The four-node test from v1: 3 of 3 runs fine. C keeps hearing A and
>   the ping works. The unmodified module fails.
> - Three rounds of removing and re-adding B's interface towards D, with a
>   ping between every pair of nodes: all pass. With the unmodified module
>   4 of 12 fail after each removal.
> - My own case, a tunnel over the house cable as an extra batman port
>   between two nodes of a four-node mesh, 3 of 3 runs each. When the
>   tunnel port is removed, a ping across the mesh keeps working. With the
>   unmodified module it fails. When a node's two radio ports are removed
>   and added again, the route returns to the tunnel within 10 s. With the
>   unmodified module it stays on the radio.

Thanks for testing & confirming the fix!


> One difference in B's log: with the change, C no longer sends A's OGMs
> back to B. Before, B received such a copy every second.

The broadcast suppression understands A's OGMs have arrived at C via B and 
therefore these OGMs do not need to be re-broadcasted towards B. 

In short: That is what we would expect when everything works as intended.


> Unless you would rather write it yourselves, I will send this as v2 once
> Linus has had a chance to answer, in the form Marek suggested.

Minor nitpick: I'd restart at "v1" because the code change is rather different 
and so is the subject. 

Cheers,
Marek




