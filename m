Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E24606A31A
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 12:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=MrBByfr5
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 0872E8132F
	for <batman@archiver.kernel.org>; Sat, 26 Dec 2026 13:40:42 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1798288842;
 b=nCMEF1lbqiAJaL9DdE1B0ZcAHar6RjxNFeeeK61sVsaX+hGknHsJlbS/vLSvEcJMypu5B
 jBOREXaV7YPOiOoQZ/t9vkecHuBoMXYlzY1qNlRIPircschRmLfnIPmXhgdA/Ah6sYqIjYf
 zN3bbTkX/xSMxgENHewY2W2oj1tG+BQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1798288842; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Sf4yM7zrAz1uIrzgEOtE0A5D0I6wcIO6MYg6nE7wvxU=;
 b=TnDG1Auztpcu8ef9Xalc8N/ghUI3xbuHOeCTuapdrKTelwzpaW/FxHg95Tdw3qXArlx/Q
 wsLLF/XPjTiCIbjPcc+opB7SHz0FL8LfhLchqBqYJU3yQpg998E195hDfl/+NYnjPE6acPV
 yTCicH0M0AEnXLKHyA/RpnDxoriXz1w=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass header.from=mailbox.org policy.dmarc=reject
Authentication-Results: open-mesh.org; dkim=pass header.d=mailbox.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=mailbox.org policy.dmarc=reject
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org
 [IPv6:2001:67c:2050:0:465::103])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 49D9480728
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 26 Dec 2026 13:40:08 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1798288819;
	b=o9CKrftf8B/3JxmPZRJFjEq2S3S3Ip7IY/o4QvgY4eF9tf+n0NerF+zLa4D7M59J6CGsRZ
	cIPwNqR/UWINGDHZCQh0CabodBMJJO0WN0jhaeuzOPU8Xbf9zLXOq88gOOZ1nHwW4DVPKd
	rOlVFh/XPfm3AuDr8jpBRJbGynr2g7I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1798288819;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sf4yM7zrAz1uIrzgEOtE0A5D0I6wcIO6MYg6nE7wvxU=;
	b=C3E22dwtAiIbPnbmtqhj5APMNnoqJmP9q7kDAPZtj5xLKs3uimNO2Gw3rFmNz4GDuIrfYn
	M8PQtKVvRpKBHFAsfV91QKz92+EHopAn9RQ1sQiJoUe6o1EFJhnQEYnm0k+sR+toWDK8+D
	MgkFRIE5uLJYB+lnGDio4KtFako9g4Y=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b=MrBByfr5;
	spf=pass (diktynna.open-mesh.org: domain of marek.lindner@mailbox.org
 designates 2001:67c:2050:0:465::103 as permitted sender)
 smtp.mailfrom=marek.lindner@mailbox.org;
	dmarc=pass (policy=reject) header.from=mailbox.org
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jxMcx3j6QzKmKQ;
	Sat, 26 Dec 2026 13:40:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812;
	t=1798288801;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sf4yM7zrAz1uIrzgEOtE0A5D0I6wcIO6MYg6nE7wvxU=;
	b=MrBByfr5tN9BVUe+QTL7c/yV+oaUionth0llzWd8tRDjGoGu8pbbtsHRg0xRz8vvh1REVu
	E1YGdzH1e1gm/faphDng4F+MwKKDR7T9OhNO+bzAsBO8lLtxmKwGWLBocqyTLvgGHhyT8h
	Y9jtBIeVCUSaA87/CmRBTc6bC8/mjMmPnwV5IhK0KrjpWf0k4uZiaDLKvyisnfzyiwR+WI
	oEuMD6radLwUBh5amoiaw3hX6lX6i5SkNvyreNWa7DmZGvdY9XJENDZBe9Y3t7UjV9V4QW
	FTSDBBCMQPG+Xstumk6Z8qmIto7feQNgRIxr/BUQCDo4pFxyb4nvQij5dvPYew==
From: Marek Lindner <marek.lindner@mailbox.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: b.a.t.m.a.n@lists.open-mesh.org, sw@simonwunderlich.de,
 antonio@mandelbit.com, sven@narfation.org, linus.luessing@c0d3.blue,
 Andrey <norn@parahub.io>
Subject: Re: [PATCH batadv] batman-adv: keep state consistent when suppressing
 protocol broadcasts
Date: Sat, 26 Dec 2026 13:39:54 +0100
Message-ID: <7119459.44csPzL39Z@voltaire>
In-Reply-To: <adcafbac-0a50-c000-7665-ca3c9b33ca8a@parahub.io>
References: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io>
 <17827302.uLZWGnKmhe@voltaire>
 <adcafbac-0a50-c000-7665-ca3c9b33ca8a@parahub.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-MBO-RS-ID: 37306fde0d669b9d1ca
X-MBO-RS-META: zk1hexemxn9p6scxr3ppd8mn39yqpest
Message-ID-Hash: AOCLD2VOIQLE2ZHUNCPGUUWLB324TUKY
X-Message-ID-Hash: AOCLD2VOIQLE2ZHUNCPGUUWLB324TUKY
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/AOCLD2VOIQLE2ZHUNCPGUUWLB324TUKY/>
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

On Saturday, 26 December 2026 09:16:29 CET Andrey wrote:
> So the 200 seconds come from this commit, and the patch that started this
> thread fixes them. The short loop does not come from the commit, which only
> hides it in some cases. With two neighbors on every interface, the stable
> branch has the short loop as well, without any patch.
> 
> These are two issues, then. With the patch the short loop can appear again,
> as you said. I have no patch for that one.
> 
> If you agree, please take the patch as it is.

I agree we should apply the broadcast suppression fix first. 

@Sven: Any objection to applying the "batman-adv: keep state consistent when 
suppressing protocol broadcasts" as-is?


> I withdraw the other two proposals. With two neighbors on every interface
> they loop as well, so they do not solve the second issue.

Can you please still post your proposals (even both)? We might use these 
suggestions as starting point and improve them?

Is your AI agent able to identify which patch introduced the loop? That might 
also help.

Cheers,
Marek



