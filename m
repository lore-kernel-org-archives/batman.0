Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8F5606A31A
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 02:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=sokYtpPh
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 4569681086
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 03:02:36 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1798250556;
 b=tVUMrhUt/BSx1tJmg/VJZunZP+ySLn5LBqk48kJPTrOn/94eBUE/K3qV6WLk9KYGXiVqM
 EUMYAnHmvQEHQu2Iov3w9KJJlbCd05LcaPCoGs66m1c0+UOqhC3bZLaBUGzlfKHTrsAWv6D
 yFRErVzhFUQqpCiF1YkqOokTbZDcRc8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1798250556; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=deTdYlAiAZlbcUcG52Fs86TROL1inrbpK1QV102FQEM=;
 b=qXK+VLVYkrNxqactGuuuWyuEVUSbqFBzNUy79KahL80VZLWpawF6lmpyBcDLFzEB67dMR
 qw4xUJOSwIUVLiBg1B4vU0iV30SAmY4RnyjqEISOZJxCoEjyyJ6yaXNtsEFnbjxrgn/RpAp
 fLmMLb5+TQ1VLvgqoRAQd4VedBKvVsc=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass header.from=mailbox.org policy.dmarc=reject
Authentication-Results: open-mesh.org; dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=mailbox.org policy.dmarc=reject
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org
 [IPv6:2001:67c:2050:0:465::202])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 5BCAB810A3
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 26 Dec 2026 03:02:01 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1798250531;
	b=e4m3c09cshiwjgWoDSlJqOFb8TloFyUAZqJ40nWFQPCrwD1e4lSKrJI82y7TwjvkTNQsLk
	nc04LsaiTxclGIriZFXNpOiouMH2IuSwo+qjAnONc+QIEdgrHGwWIXEn/0c5q59Kjgsjdn
	VNgi5m4ftcDt0vLQpX9NyernOETUpNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1798250531;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=deTdYlAiAZlbcUcG52Fs86TROL1inrbpK1QV102FQEM=;
	b=frzwHqSLewd7MhXKXEb9hWCPqgdKHlvRm4E6/M+fD5ECr0fjfgG432zC/OcQyQR4ZQqYdy
	PtgkBtsiYf/uXs2sd1tgXnenJemDl9RvhBEc5lZD+oVkxqUVksUxWtU5orJAmYRuR9ccmK
	P7tDZFaUh9RpXnC2ZZ1N9liGhvUlwfY=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b=sokYtpPh;
	spf=pass (diktynna.open-mesh.org: domain of marek.lindner@mailbox.org
 designates 2001:67c:2050:0:465::202 as permitted sender)
 smtp.mailfrom=marek.lindner@mailbox.org;
	dmarc=pass (policy=reject) header.from=mailbox.org
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jx5Sd2S3mzMljs;
	Sat, 26 Dec 2026 03:01:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812;
	t=1798250513;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=deTdYlAiAZlbcUcG52Fs86TROL1inrbpK1QV102FQEM=;
	b=sokYtpPh0o4W4aYbOLPQB81yuEFqM4sxJZPK9xYIJmv3p2zB2YSuwTR3GdM+cxLl/CYuyT
	LUfl6TCXPaxEJ8Hk7uPtUxtDLmYn90wdJQGIKeMTBLfBJmA9z17mTAuiQAKYLC10WzxJS1
	pQzOhv6+E2Laxt9+pzfy9GALQNZh3gO+4p1HRRl/htG+BQVQvr6M1armaVxN68vzEKASEr
	mKP2dluz31LKf/R9YBn/mJLaqwcg9MQfOAXIy64ZRCNQBbsVSpMhoAzxEFsxm8hRJf+iyq
	vx02a6uRROZFSaQsx1dldf4uy2S4K1eOdIVxklAHdpCjE5gs/35NLshJEv0XGQ==
From: Marek Lindner <marek.lindner@mailbox.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: b.a.t.m.a.n@lists.open-mesh.org, sw@simonwunderlich.de,
 antonio@mandelbit.com, sven@narfation.org, linus.luessing@c0d3.blue,
 Andrey <norn@parahub.io>
Subject: Re: [PATCH batadv] batman-adv: keep state consistent when suppressing
 protocol broadcasts
Date: Sat, 26 Dec 2026 03:01:46 +0100
Message-ID: <17827302.uLZWGnKmhe@voltaire>
In-Reply-To: <a9cfd165-fbf9-7606-4f3e-da0ec0d21d18@parahub.io>
References: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io>
 <5617662.FMhQkTaH9n@voltaire>
 <a9cfd165-fbf9-7606-4f3e-da0ec0d21d18@parahub.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-MBO-RS-ID: 9806f022456008b5691
X-MBO-RS-META: g9afgdkagrtoi4wgt4xfxp9zttg7neuj
Message-ID-Hash: JKNGDRZUHPWBEPNIKLF2E57MKOB5EKO2
X-Message-ID-Hash: JKNGDRZUHPWBEPNIKLF2E57MKOB5EKO2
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/JKNGDRZUHPWBEPNIKLF2E57MKOB5EKO2/>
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

On Tuesday, 22 December 2026 14:31:12 CET Andrey wrote:
> With this patch it can loop. Sashiko reported it, and the tests confirm it:
> https://sashiko.dev/#/patchset/3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.
> io?part=1

The patch 'causes' the loop in the sense that the original / intended behavior 
is restored. 


> > Can you share more details of about this proposal, perhaps the AI
> > generated
> > patch? It is not 100% clear what your suggestion entails.
> 
> It is this change to the unmodified code, instead of the patch I sent:

Please send a separate RFC patch with description to the mailing list. We'll 
review it then. Sending snippets with a vague explanations around leaves too 
much room for guesswork. 


> 2. My first patch with one addition, the diff is below. It fixes my bug too,
> and nothing looped in the same tests. A neighbor with a metric replaces a
> router without one. When an OGM is suppressed, the neighbor loses its old
> metric for this interface.

Linux kernel maintainers prefer one patch to fix one specific issue. That makes 
triaging a lot more manageable in the long term. If both issues are meant to 
be addressed as the same time, we'd first have to confirm the loop issue was 
introduced with the same commit (Fixes: 3111beed0d59 ("batman-adv: Simple 
(re)broadcast avoidance")

Is that the case?

Cheers,
Marek




