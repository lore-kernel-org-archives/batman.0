Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18131606A32F
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 10:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpXToT06
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 7C8C2849BB
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 11:34:58 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796726098;
 b=QUHa+39du0809gq3LV/ufyrZjD4mU7+HzxbAKQV20fKZVTxgrF3GNwwImAm1Dv6oQHNWD
 rykj3vvKDjvM6hON5qBRV/0okqe5ocICf5Eri58Mej0PCY+uQrArj1cHafhUH0EqUnKAu1T
 BvAiiLdsQ2FKNcM4jy4IFZtsa164gMI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796726098; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
 b=XKMm4w3EX7h3F8dc6ZZU/6w3WTL4IMkbbLHkTC23oJzW7bqnFzNWZxIoZXtuP9PED1/xN
 VwtOn3gXy+bw8aMrQtb0U15tNIslBGFvRu2DpUz8r3FqPirvUNWzKeHHxt5lnIvGom/r3yW
 CmaF0UqS7O/xepL9WTAwoh8Te1NjJp4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=gmail.com;
 arc=pass;
 dmarc=pass header.from=gmail.com policy.dmarc=quarantine
Authentication-Results: open-mesh.org; dkim=pass header.d=gmail.com; arc=pass;
 dmarc=pass (Used From Domain Record) header.from=gmail.com
 policy.dmarc=quarantine
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 8795C8115F
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 11:07:57 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796724487;
	b=AgI6CCE9iJxJ4yRZ3/0s3uoravgOtFvzKl6y68CNdK8AmVQp1URQV9qeKhQpxINb5wO2Rt
	RXTweLDZXz08il2GZFtvstqSX4F9z05WM1/bn34j396WW9hLTo4wa/Nxbq5ZX2WTdrflgO
	h5xf/6t9gu6EpaXIEQARer0E6GpA9b4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796724487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
	b=e366M2YtWwWqMZm5gCVgIBtM8c9DQoEnXzn/qMJFscm3yuzVXqcYN/onl/8Aov5bYMKxjn
	RTNwGaLquZETXCLFiHgyZFD5T2OGQRACLthPcgndQ6HqUVPzIyWGxET2NEY7cCDd+QVdXZ
	UkLGVj+LNEde5JrlSBPvNJ7QZYuzsQw=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mpXToT06;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (diktynna.open-mesh.org: domain of krystianmkaniewski@gmail.com
 designates 2a00:1450:4864:20::62e as permitted sender)
 smtp.mailfrom=krystianmkaniewski@gmail.com
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c5578d07096so102333566b.1
        for <b.a.t.m.a.n@lists.open-mesh.org>;
 Tue, 08 Dec 2026 02:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724475; x=1797329275;
 darn=lists.open-mesh.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
        b=mpXToT06IHPyMr40L1ceMZ0+7IKBGiab5RnANPLEOh/fEhsTCnLqaTHuWA7rDu8+3o
         WdkZVvVYtF6sKhY8LBc0OYMcdkigzIYWEJ4KxoqjjEcFvBexE3CT4F9/AyhmAgGEwLr6
         t+kXPDXTMxIHRfroTZoArcp2n/+JGuDrGzXv2cZycVx7wWhjJwhDJB7sX+Y+5Azj8Wql
         8AyDZUr6frLrL+NOBWZgOx5+Av0UtJ1e1BjVxyQJ0y9O270xyYXp47AkwH+jkBL6/sKY
         FSB2rrr14WG6up0emup9UEA5BJzq/yy7F3dr6H9sQhensXcAmCnfj/FBpEpR/8Mm+T0R
         hzJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724475; x=1797329275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
        b=YR/D3m+GJv4DF2Nfw5StKspxguGTEsSngNMgNIHH2q6P4sZ04/x36xM+FGVBlKjL8B
         jXeouUuESnL2YPMQ+rXM7iK7CODxMGbgTrS4RqqpiV+7Z+QwlN3Oz8LCOObcqH41U6PD
         yCLexlRFhE5kwN6Ltyhlh6173cvkyevypFXuoQM8z9OoLSVXBUBY7qvtPxpur8P9DhNz
         gylB6yYCz6riuAvUd+s0onc2LA+kshT/ASP1h/PTqTECbxPsEfYaZZpfPdAJ68AzCWn1
         5ttgjWcKyeux0/YshWqfz+xNi9rgqoXc42pkNFkgrtX+LCNnvrjrogGQjYQpbnXB37EK
         kV/g==
X-Forwarded-Encrypted: i=1;
 AL+hErH8EsjDrq66i7TXBzU5vUz/5b6//3SnQbz5F1LqYgUaFad+OeJfAj+Ue+MGjz9pjFpmKKo2OJth2q4VkQ==@lists.open-mesh.org
X-Gm-Message-State: APuU4Z9nyF7nwhK8oyekSDlmQ44pmCEqp4FTNiswXZW2+q9VJEx0VnsI
	UiAjeGTUgRQndNyRtk1+c/geBrvHedJzR21yU0IRHgZ6H2u1H9qYJuwF
X-Gm-Gg: AZFdTZeuBlggOJn97wK+Y8Qiqd81syp9LfLh+N800fwNPCSctv1hXmovy2Naqpmj1a4
	3RaTr5DNkUhikGpekJfszFqDLZIBM8MrMA3tv1SDnsUwRUQxCsKg8wskWxkR3OlsoyTO9rqEq9G
	xvJ6PeFWr/4FjtJQgnm2c1qOacrwZe962d3XXpVASMWGSkHruE12PziS3swrm85BbvYNWeXNPOu
	u8GpK0qRUglfPsKNTXx13epENfKen02DTU0c0HsmNPZUKKNz7nbQhD6hvYaVoejLpFeWZsAycsS
	oxY+mIS1R8rdkJ2oJOrFvDfT+fy/oz5F8YR6zkfo2tvwAqkQDSCOhsUCyfaKcB75oiSlwP/XgHf
	TC2dYLPHuEkTcnzwXY/48WzYxk2iaICbua6ETm++TqQDIWu1IEBRSjaAEdIhS+pk1CDmb+PX+um
	CQge4OhuM5aH6RcH30cGSUE+h/8fhzSMLb14bct6tUGh/hktwlG6do4V/3NWaewLsjaYnag0Z6F
	MphmRNkXuVSKKd9Y/qCvDFAX+PV3ul0wE79jmsmpLIDzYEhuQjqcz2W3owI4ED1qRJ25ifap4FS
	kRiMaBGgpiafQsD/V4wbu3+n6Ns27YY4cp46Rtz/3GUBSH5uzxGlS4Hu9u1zwdD3MTbDdvYJqyL
	mZdJAtoFBEHyEe1Q2oKlmxZ0mFUE7gqLUXEKsrp3jYdzBj90Cz0fRjZ1GqCFUXdQR6WcYOthrDa
	LRKU5MJn5+OLqTu0Ze1WN6maDRYjeI2vE5ArIAa0aHMpPJkG92G+hhyqFSpMgbAg==
X-Received: by 2002:a17:907:96a4:b0:c2e:4397:7c82 with SMTP id
 a640c23a62f3a-c5576788aebmr166880366b.6.1796724475101;
        Tue, 08 Dec 2026 02:07:55 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl.
 [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b4013a8sm506420666b.56.2026.12.08.02.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:07:54 -0800 (PST)
Message-ID: <e90212c3-4c52-4c78-a91f-d9c2bc4db0aa@gmail.com>
Date: Tue, 8 Dec 2026 11:07:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [syzbot] [batman?] INFO: rcu detected stall in rtnl_newlink (5)
To: syzbot <syzbot+2e90866706ad999df132@syzkaller.appspotmail.com>,
 a@unstable.cc, antonio@mandelbit.com, b.a.t.m.a.n@lists.open-mesh.org,
 davem@davemloft.net, edumazet@google.com, horms@kernel.org, kuba@kernel.org,
 linux-kernel@vger.kernel.org, marek.lindner@mailbox.org,
 mareklindner@neomailbox.ch, netdev@vger.kernel.org, pabeni@redhat.com,
 sven@narfation.org, sw@simonwunderlich.de, syzkaller-bugs@googlegroups.com
References: <67fc8e73.050a0220.2970f9.03bf.GAE@google.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <67fc8e73.050a0220.2970f9.03bf.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-MailFrom: krystianmkaniewski@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-b.a.t.m.a.n.lists.open-mesh.org-0;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-1;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-2;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-3; emergency; member-moderation
Message-ID-Hash: B63UBZTQWWKDJPZ4KBWNOC4A2UITT2PX
X-Message-ID-Hash: B63UBZTQWWKDJPZ4KBWNOC4A2UITT2PX
X-Mailman-Approved-At: Tue, 08 Dec 2026 11:34:53 +0100
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/B63UBZTQWWKDJPZ4KBWNOC4A2UITT2PX/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

#syz fix: net/sched: taprio: do not replay missed entries in advance_sched()

It is a duplicate of already fixed issue.
-- 
Krystian Kaniewski
