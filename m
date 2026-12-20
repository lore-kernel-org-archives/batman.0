Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997FC606A31A
	for <batman@archiver.kernel.org>; Sun, 20 Dec 2026 04:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=FcH6ZRCs
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 2C6818132F
	for <batman@archiver.kernel.org>; Sun, 20 Dec 2026 05:53:09 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797742389;
 b=fQhQQA//C7z8yL4cYojujRJgFtSrHEXaJwd4jSd+4gShZ8rZNvfgPaERe8LaBwjR4kZPL
 loUlc7oGIw/ZOxqYjOCnidx4pUmBF2/iM7nWwXqK2ylgwlisoJVGm97zPVm4FEOe0NX1OCP
 iTwpNNUKRu0G+0uvVFOXMRcIU886Tx0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797742389; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=eLx6reWYNnA5MUwbxiw0bUzK+oc9qG9hW3nTD5t5bUQ=;
 b=hB+SgvDOLS490SBSwaAYOccpDi8TzhgM0SVV/40xx83WNAwS4drY6ScDxfeOujh0SUrVJ
 JQ1LP3KQgmTNMdXbUxE/pZnsOe7Al6uBJMvzFaxnNYhvnWWkUlXUkiTdFfCV6oNpsJ8Hs23
 inufetA3RXj8168lzcAJNVWbDrqVfyM=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass header.from=mailbox.org policy.dmarc=reject
Authentication-Results: open-mesh.org; dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=mailbox.org policy.dmarc=reject
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id F3E0080BA1
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 20 Dec 2026 05:52:44 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797742375;
	b=EYJjslUDXFMr4anZ46zb8fi8GhZpyWr3st+VHKF57G/hpo66Ug1jcnXjZaAdBtzBdGN5km
	uVX0xlNmLfO/LVH/Ntv5pmm6L9KO+EU65InAV/CQPpIR7JZTTGcCtwqNobQAUqz3MKM2bY
	gPUx2VxfRzaAiAYXbaCxrfrRELJEoBU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797742375;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eLx6reWYNnA5MUwbxiw0bUzK+oc9qG9hW3nTD5t5bUQ=;
	b=TyVAC/UoejK/2bKDBIfkXFovAvcoOcqklzg9DYUOBGuYLNkT43hfYDeYynklb5lESRfoHX
	xNfJjCEQMYnGxCg3pKdtUNjndfS3BTAQAMDPs4DkV+7MhdTa8MRVJK+gwczpfuIwCkCYuA
	5XViqzEwbdD38ND/9Er33RbGtHyED9M=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b=FcH6ZRCs;
	spf=pass (diktynna.open-mesh.org: domain of marek.lindner@mailbox.org
 designates 2001:67c:2050:0:465::101 as permitted sender)
 smtp.mailfrom=marek.lindner@mailbox.org;
	dmarc=pass (policy=reject) header.from=mailbox.org
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jsTXP2XnWz8vXQ;
	Sun, 20 Dec 2026 05:52:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812;
	t=1797742358;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eLx6reWYNnA5MUwbxiw0bUzK+oc9qG9hW3nTD5t5bUQ=;
	b=FcH6ZRCsDxbXObOmsGW8b3pWVhYYgbTeH0cYnKSkb35tumzHFAjiJiHyu4mPF+DKeBZEZq
	NN+qP0zRKQCguDA+cHJ7hyI+zRZ77ys7WYTs0P3AeDnDb3yZBFO+hL7haz+ym8h0Lphygi
	gFqujsGePFQuFgqUzZCuUiTcvrsO2YlxQVA5OgYbl3hPg22CYCwjB7YGjma2Wv5WUwRI2d
	acvd1XRnnes3worCW0IgNZ9xr7Xm/LAvc1JbIuYk6FxY9HxFmMyB2jxGVB/5IkV0mwpbna
	RWBMNGeaPhYeKcGqVgr9tLnz3Mrspj6A/3JS3sseFGMKzdRF3Yca1NRLYqSV3A==
From: Marek Lindner <marek.lindner@mailbox.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: b.a.t.m.a.n@lists.open-mesh.org, sw@simonwunderlich.de,
 antonio@mandelbit.com, sven@narfation.org, Andrey <norn@parahub.io>
Subject: Re: [PATCH] batman-adv: bat_v: replace a router without metric for
 the
 interface
Date: Sun, 20 Dec 2026 05:52:28 +0100
Message-ID: <5532737.pYTLVKaXyH@voltaire>
In-Reply-To: <714e7029-0ba7-cd0d-7ce4-12a5cca900eb@parahub.io>
References: <26773f50-ca4e-b202-5ccf-26ddfcec187d@parahub.io>
 <6102397.8uLHfb51uz@voltaire>
 <714e7029-0ba7-cd0d-7ce4-12a5cca900eb@parahub.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-MBO-RS-ID: dbe2cdd524dfaf16a24
X-MBO-RS-META: srhtiixnwzskhgro5ug5kn9fdhb54er5
Message-ID-Hash: ZECXED7FPKL5XYODZC7HXUQT3HWGMBP7
X-Message-ID-Hash: ZECXED7FPKL5XYODZC7HXUQT3HWGMBP7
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/ZECXED7FPKL5XYODZC7HXUQT3HWGMBP7/>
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

On Saturday, 19 December 2026 16:50:07 CET Andrey wrote:
> > If you do have an understanding of the problem (assuming this isn't all AI
> > slop) can you describe in your own words, why the re-broadcast suppression
> > would be causing B to not forward A's OGMs to C?
> 
> The bug was found by an AI coding assistant, while it tested mesh over
> the cable on a virtual copy of my setup. The analysis is its work too,
> as v1 said, and it also drafted this reply, except the paragraph below.

Thanks for confirming my impression. Your testing as well as your attempts to 
fix the problem are much appreciated. You may not be aware how misleading and 
time consuming AI generated patch descriptions can be. Nobody wants to work 
through this non-sense in their spare time. For the next time, can I suggest 
the following description:

"Hi, I am seeing problem X under the following conditions : 
<problem description>

<random AI agent> has proposed the attached fix which appears to be working in 
my setup but I have no idea why. Can somebody please review this change."

That'll help save us time.


> In my own words, why I care: I am building a universal mesh network for
> parahub.io, and I have built a test setup in my house. I want the
> routers to run the mesh over the cable instead of the radio, for better
> performance, and this bug is on my way.

Glad you found & reported this issue. I'll look into Sven's email and your 
debug logs before sharing my opinion on the issue. 

Cheers,
Marek



