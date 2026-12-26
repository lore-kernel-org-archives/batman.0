Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63544606A31A
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 08:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=jj+W4d1M
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 04F6880338
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 09:17:04 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1798273024;
 b=uCP2Y+FuKmS7+EvXYjPFzeenM6vFvx1bJwh9BTKQTqgsKpK3wlsN4CkUAJ+5OR5aL8BwX
 18eRUY7OAjEA722bHLTsK1bgPhB8JC9mRfzB4bmUJGY5bFgeL4K8tuoErC0WYvlYQNPpMIl
 Wek5nBtcUhPaSz6oAKXtG6iaPNonAa4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1798273024; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=1tM465DqatZ/HzMyU6blJxMq1zHzz244XMbGkueckHc=;
 b=Ci/g1v8PlieDtLop0g7UXNpP46TntMcZFMAwI19D2Kf0CpUuBU4+PvhDdNqGAgc0NJJUx
 93TjPsuIH4+U1kGuf53Mb2OLbuGuhS3P3HsAlaJJp4OCb3x3Fg/ow3BsovrCfLWefE+DCvu
 F3CT6/q2+26rAj2KYFNNTTMPp/EWlX8=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass header.from=parahub.io policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=parahub.io;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=parahub.io policy.dmarc=none
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id BE92E81864
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 26 Dec 2026 09:16:31 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1798273001;
	b=FmfsmLNjv/wnD+laqRlKBPsjEq4QGfg+k8blhfKldqLjDN093CAOUYde2kKDnkM97gZCWw
	xBWz8sN4CMZE1oNWcdt8tVj4f20kzMcyU3nBtulT8tQqA4RVKfe/je0GFRK3Ss+h5C1ADg
	rkymdBxlQ4eAkfOsspiLR6g34+vy4Mc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1798273001;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1tM465DqatZ/HzMyU6blJxMq1zHzz244XMbGkueckHc=;
	b=ghZIs1iUcZHUODfMv5x9zI6/qn6llQXXMgSRt4ty96NbF/YWSFmE4toeXAmuBHGLug5/dF
	yK6KbfNmSZXSvMCpgihQEiZSJ0pFfUKod8HZ4pzv+/XTC1HK1/+SXpg7GXMh4wiBr45hGK
	h7YMOUtZE45BbBj4FDTwyZiJhGExnvs=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=parahub.io header.s=dkim header.b=jj+W4d1M;
	spf=pass (diktynna.open-mesh.org: domain of norn@parahub.io designates
 144.76.137.108 as permitted sender) smtp.mailfrom=norn@parahub.io;
	dmarc=pass (policy=none) header.from=parahub.io
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 34E51460595;
	Sat, 26 Dec 2026 08:16:30 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1798272990; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1tM465DqatZ/HzMyU6blJxMq1zHzz244XMbGkueckHc=;
	b=jj+W4d1MkyjMZc88mgsw9KxzDjTpJKJ6NADFEdyMqQQckueNLzUZrfDAW5fhgXen+kgeFu
	iz5Egbhq8cW+3k7u5UEqsGWLlUXSkFOgxHGLIv5PNignkOiSDSAdAGqrtChVHTB9FeemFa
	VlfUNLYjXQh1xFWXPBBk8DHhkmaj2NDn6bx3M29vgK4ObBKQYoCoN5AlXAzACu+twsWNuI
	ndtp/fzC15uVkhcuDlGYFJ+Wut/KedKrAlA5iS1LdLg9sGuwrU+secyR7UqwIKxtqzOm6j
	E5VsUeCsxml46hDNOkmDNIPWHg0uNtpRUUzin2LN3/njFdn7K74aQrKLalZeNA==
From: "Andrey" <norn@parahub.io>
In-Reply-To: <17827302.uLZWGnKmhe@voltaire>
Content-Type: text/plain; charset="utf-8"
References: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io>
 <5617662.FMhQkTaH9n@voltaire>
 <a9cfd165-fbf9-7606-4f3e-da0ec0d21d18@parahub.io>
 <17827302.uLZWGnKmhe@voltaire>
Date: Sat, 26 Dec 2026 08:16:29 +0000
Cc: b.a.t.m.a.n@lists.open-mesh.org, sw@simonwunderlich.de,
 antonio@mandelbit.com, sven@narfation.org, linus.luessing@c0d3.blue
To: "Marek Lindner" <marek.lindner@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <adcafbac-0a50-c000-7665-ca3c9b33ca8a@parahub.io>
Subject: =?utf-8?q?Re=3A?= [PATCH batadv] =?utf-8?q?batman-adv=3A?= keep state
 consistent when suppressing protocol broadcasts
User-Agent: SOGoMail 5.12.14
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
Message-ID-Hash: 2PMCFF5RYCXZRHJQ4ZXNU74YY23KUIA6
X-Message-ID-Hash: 2PMCFF5RYCXZRHJQ4ZXNU74YY23KUIA6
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/2PMCFF5RYCXZRHJQ4ZXNU74YY23KUIA6/>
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

On Saturday, 26 December 2026 03:01:46 CET Marek Lindner wrote:
> If both issues are meant to be addressed as the same time, we'd first=
 have
> to confirm the loop issue was introduced with the same commit (Fixes:
> 3111beed0d59 ("batman-adv: Simple (re)broadcast avoidance")
>
> Is that the case?

No, the loop of 4 to 6 seconds is older than this commit. The AI assist=
ant
built batman-adv without and with it (40b384052672 and a00797d8fa8f in
batman-adv.git, on Linux 4.9) and ran the same tests in virtual machine=
s:

                               without the commit   with the commit
  example in my patch          works                C cannot reach A fo=
r 200 s
  ring from my last mail       loops for 4-6 s      no loop
  same ring, after U and B     loops for 4-6 s      loops for 200 s
  have lost another interface

At least four test networks each, always with the same result.

So the 200 seconds come from this commit, and the patch that started th=
is
thread fixes them. The short loop does not come from the commit, which =
only
hides it in some cases. With two neighbors on every interface, the stab=
le
branch has the short loop as well, without any patch.

These are two issues, then. With the patch the short loop can appear ag=
ain,
as you said. I have no patch for that one.

If you agree, please take the patch as it is.

> Please send a separate RFC patch with description to the mailing list=
. We'll
> review it then.

I withdraw the other two proposals. With two neighbors on every interfa=
ce
they loop as well, so they do not solve the second issue.

Thank you for looking at this over the holidays.

Regards,
Andrey

(Drafted with the assistant, as before.)

