Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBBC606A31D
	for <batman@archiver.kernel.org>; Tue, 15 Dec 2026 13:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t/OpiqcT
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id E4B888202E
	for <batman@archiver.kernel.org>; Tue, 15 Dec 2026 14:51:36 +0100 (CET)
ARC-Seal: i=3; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797342696;
 b=wCTTRw42cGGVSnBKt//jbqroJuocHuNH4L0pXRPxFvEc6kGrgh+JCm9Jv1xlzm+A2e9Ul
 r7nSL5WBdpE9DemDGK/4BaBf7Xe3zVw0w8FhDjEjePzrcjDyUULsoUJS1XGkB9zaX0frrRS
 YfgjKj/2+Qo06Q2t6DIH53Q6G9sviTw=
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797342696; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=PzPrsfNxEmlp+pFjhojHsIFjE41cqszacCPzWfkplrM=;
 b=3UHiRvsZcmpfJl2wa9nRpLVxpYVyfMSczUV7Zbq/QJrr/1rJFcIldrpdoQwYI/sK3kyfw
 Mnu479Rsow87lK/oJwD9dlRC18QkXgjMbVhZFtuGL5HEn5UsCBwUQ224xT+SIsFa1dpy/4G
 B4ycisATJnOnrOi1A1XOIyoih33OAIs=
ARC-Authentication-Results: i=3; open-mesh.org;
 dkim=pass header.d=Nvidia.com;
 arc=pass;
 dmarc=pass header.from=nvidia.com policy.dmarc=reject
Authentication-Results: open-mesh.org; dkim=pass header.d=Nvidia.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=nvidia.com policy.dmarc=reject
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azlp170120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c007::2])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 9A18F807FE
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 15 Dec 2026 10:14:11 +0100 (CET)
ARC-Seal: i=2; a=rsa-sha256; d=open-mesh.org; s=20121; cv=pass; t=1797326062;
	b=fnxxPROo5joRRHARvNAFb7IUryn4Q25Wx1GWQuShHmaOjPKfydHSZLv+JXviqepz80EVSB
	eUJztwv0pP1tKdLy1YKI4t32uAvzWlkZDEgGey43YFkTJgwzLdNfSFtiYkOi+ERUwPVusN
	fuB3MhkivolgW0vMe5DV+YbD46e2cuk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797326062;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PzPrsfNxEmlp+pFjhojHsIFjE41cqszacCPzWfkplrM=;
	b=YMyRu8jmnLmONL0gTioGTRu4DFRPlVCmHbzh/vOMPr7oIO6Ar3+yHONJgNYq+KHxU69HAL
	rRAh32bQxzdCzNaPGTVbKe7hb8Rk5pP9neH6fG2Ct/DG285wA/QPlz0QGRfBN3ym0zQp9S
	ZU+AASuEwIvBP6Lo+it6JfCECd8Qd7s=
ARC-Authentication-Results: i=2;
	diktynna.open-mesh.org;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="t/OpiqcT";
	spf=pass (diktynna.open-mesh.org: domain of tariqt@nvidia.com designates
 2a01:111:f403:c007::2 as permitted sender) smtp.mailfrom=tariqt@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oT5GpreuXgS5GLRWZk4WwE6N2Iph5LK3UpNxSRv2ET5ym6rQjJZWHV6cn4TSlH3TEaD8ZuWiipq+KaCdKC9QQtLWLGfkIutRwMzcZek8YNBcYQfB4tds9CD8IimA7+rXv4fYqHna1nVgfxxlz1pVT+hbpWpG36t5nRfbaQ5jBPkb1ub06I5itlJU8bzjGWARxfIqZMB+Tt/SLPLbIzu5rUg7K2zyvOFaskUb7zhfHpsM6rAyr66xOMsOIIQHjZuw58RTy4fwjnI1gC/Hm0cjqslUzHYmYZb071f9wK3LSkAP+O4vCWgSMwkPs/bBOAzZxN3kFAleG8bnIwhIr7pSsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PzPrsfNxEmlp+pFjhojHsIFjE41cqszacCPzWfkplrM=;
 b=sZg5tM87XbJl8uH6c7eoKemf3IlgVGAl/OhpwHDIaCdXpVYVmQ+pmbwlr7+QvAb1gWhqthRs3NbW3maRN1/7uCWeS4aHR1F3bz5tD0TKR+sWz7wIfU7h97ZbqE5OZm8BbgrxX6+dDr7zNdP37cKppCic5xdWEAgUPCUwf5UNp5iQ7Qxkaec/SsUWI10o8bLg2QXgNUQrgjvjro0O7RQg2I4+sWSoa+Y1WfdQn6VMTh/0wxeS9E4swKYuu1/uSkdmvMgSRUC97xegLque1CvJl1QE5dxuCvRmpFRaHOr8GE7uB4cyGpYE7q9Dcb2JsD+bemkR5NESIF8JlenPBEZWYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PzPrsfNxEmlp+pFjhojHsIFjE41cqszacCPzWfkplrM=;
 b=t/OpiqcTPn+Li5j3e6iuP1vs+WiAdQaWHc4Dv0YFzwHZb/HEoLay6/nYa8p60dg2h57KNzk2vV1wdjoz3u9btRjwrmEZplY+oNhXx3KPyyMaj7srdNanso8sAcqR94Zs96o4gnQQMzr180jbbfyGE8bmRdmKpEs39kkHlo9EA/UjDPQkJE1ZBjSEpe0yFLRu9KKH1z89LA1K9NpRFwqw2QE2LB/NbC1YoDuGVWl9dISWPeRAlEIZ1vLiQfZyJeDt+m7Q9lafOphO+xuv6jBc0Riob+nmbB11ZlcEjVG7Anzq8Jxm00kJFEZDV6t8FERxjd5UHxTC9HYamSegbzeJyg==
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by IA1PR12MB8335.namprd12.prod.outlook.com
 (2603:10b6:208:3fa::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 09:14:01 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 09:14:01 +0000
Message-ID: <66b14453-4ff6-4f7d-9a71-44829e428501@nvidia.com>
Date: Tue, 15 Dec 2026 11:13:43 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, Chuck Lever <cel@kernel.org>,
 Allison Henderson <achender@kernel.org>, Andy Moreton
 <andy.moreton@amd.com>, "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
 Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Elad Nachman <eladv6@gmail.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Ido Schimmel <idosch@nvidia.com>,
 Petr Machata <petrm@nvidia.com>,
 Steen Hegelund <Steen.Hegelund@microchip.com>,
 Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com,
 Jiri Pirko <jiri@resnulli.us>, Alex Austin <alex.austin@amd.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Arend van Spriel <arend.vanspriel@broadcom.com>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Alexandra Winter
 <wintera@linux.ibm.com>, Aswin Karuvally <aswin@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Varun Prakash <varun@chelsio.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Willem de Bruijn <willemb@google.com>,
 Marek Lindner <marek.lindner@mailbox.org>,
 Simon Wunderlich <sw@simonwunderlich.de>,
 Antonio Quartulli <antonio@mandelbit.com>,
 Sven Eckelmann <sven@narfation.org>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, Mat Martineau <martineau@kernel.org>,
 Geliang Tang <geliang@kernel.org>, Julian Anastasov <ja@ssi.bg>,
 Jamal Hadi Salim <jhs@mojatatu.com>,
 Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond
 <sidraya@linux.ibm.com>, Mahanta Jambigi <mjambigi@linux.ibm.com>,
 Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
 Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen
 <tung.quang.nguyen@est.tech>, Steffen Klassert
 <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Qingfang Deng <qingfang.deng@linux.dev>, Julian Braha
 <julianbraha@gmail.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 David Disseldorp <ddiss@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Ard Biesheuvel <ardb@kernel.org>, Tim Fuechsel <t.fuechsel@gmx.de>,
 Martin KaFai Lau <martin.lau@kernel.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Amery Hung <ameryhung@gmail.com>,
 Alyssa Ross <hi@alyssa.is>, linux-rdma@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-arm-kernel@lists.infradead.org,
 linux-net-drivers@amd.com, linux-stm32@st-md-mailman.stormreply.com,
 linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-nvme@lists.infradead.org,
 linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org,
 target-devel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-afs@lists.infradead.org, linux-nfs@vger.kernel.org,
 b.a.t.m.a.n@lists.open-mesh.org, bridge@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 mptcp@lists.linux.dev, lvs-devel@vger.kernel.org, rds-devel@oss.oracle.com,
 linux-sctp@vger.kernel.org, tipc-discussion@lists.sourceforge.net,
 ipsec@lists.linux.dev, linux-security-module@vger.kernel.org
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0026.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::13) To IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|IA1PR12MB8335:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f9ba212-ffd5-48fb-8686-08df5a8bc223
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
 BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|261022075727099003|261026121527099003|3023799007|18002099003|22082099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: 
 /t9fDc76DRg85v8X+EWz4hGx5Ae0bwLkGAgwkxgREBRw5nVj0KSDyBgT+CdzdddS9udZsXiKY2BGUqbapxSNjU4TK1b1Xe0bftnpKfc07tYuyH7bxQy0rAerZEML8uUBk8DwOIPuC5V2SFnCyKYbZK2psw1S6goXOqMOaVuFYtkeIdHbDzASqkADfsP/Qf6ErUfKa9EzAgyw0cHIlx5bK1Qv5Yk4Bg/oCAoM7PLVL/R1tvxOiPjvQJVOPdXupjqreU6mKleFD84bHOvXW3xEwq33wreXhLwYMlRW/skB7FA+qqlzJTP7LC8U1cUGFjfZLxTa49Z8OdATQpJn1hXSlFxtEr7wLrrYmctNV0nwcb9AkszRlB6r3gfTWmC4VudZV05jTBjIbgx/WO0xt+f+MoQO84Rf4nMBnPzLxRnsqSaoRwerx2vCUwidnHPI5j011C1xEi1hX99uHNTmcY//fQLmiRnnDthCZxnC9Att6aueHMGAlJZaU0ekgKlyQnc/HCZIHKcDOtYuG7D/HjzqbRuIseHsASxd9G5MpMzIJC5jj0QD3ihxb38kJasdngugKgs6iYGrJqu2csAODaLQRSzfFOYNP6d+HYZlT3SJa3spqZ7Sn2f7nCW5DwRnEn1K/fpuZEpTvynhYHSNfYhEVj9d6oV6fP03h5Jq2A4NUCo=
X-Forefront-Antispam-Report: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261022075727099003)(261026121527099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
 =?utf-8?B?RkFXaG5FMGFNMGl1ZjRZZ0tldGg2ZTRYWWJEYmFpMkY2RC9nVndBMnVhZVlM?=
 =?utf-8?B?RUVzZXd4a01GV1MvMTRrYVR2M3EzbDRGb1JpNWU3UmZPSmNXS3lxaWV2UEQw?=
 =?utf-8?B?NVU0OXgwRWJ0dHdFQkxCZmNhbnE4T2hURThPWHkrVG5TZzFwMk53OUcvcm1I?=
 =?utf-8?B?TnF4Tzh2UGh6Zjd3SmVLOVNzeExKS3M3UVRDVi96ZklRbS82UDdRS1k3WHBw?=
 =?utf-8?B?aTJzd2JaeVdIUXFYb0JFbnhBL2tVMU9iOTVOZzRFWHpwUjJrRitkSG80TDNu?=
 =?utf-8?B?aWlqOWVRcDZWNG45VE9QeFJyZnBRdEtwREhiWjhFTWpXQnJBZDU3SG1Fb2h1?=
 =?utf-8?B?VVNlR2wxSWVQMUtYQ1ZvdUlqdjA5WU5BOURuRHpJbVZJM2plM2p6RzB0ODJr?=
 =?utf-8?B?K1hwZFZaay8yTlJJNmFDSmNPTjhmQjRYdndWckQwSGdvU2EwUDdIWFp1UWtY?=
 =?utf-8?B?Uy95U043eVQ5UHNzR1JwNGlGNFJjSnUxck5FN1hEYWI4R3lTVlVoc29oQ3Az?=
 =?utf-8?B?RTh3NFFDdDBVQlJxa1lTdHVCeXIxYmJQRzUxZm1ONXN4N3czOUpsSmw5ejNt?=
 =?utf-8?B?cnRVbUFhQ0Zkc0wyVmNmNjE5QnA2WU9CSHF5b1ZqdGpSWXNwQWppWXRjYTJQ?=
 =?utf-8?B?amlzSnlhMW14VURubWgxd3l5OG5pL1M5a1o3aWJEWndDZ0ovWTVBQ2ZHK2FL?=
 =?utf-8?B?MDdjcHZtSjZadXhDWmw0bHplQ2NSR01PM3lVOVBwcnRPK21obzNxVEpiRzZh?=
 =?utf-8?B?LzRNblA1VGxGbkZLRFBFenVVNmJEU2ltUHNGcGkzSmxJandFdTZEZWVlM3JJ?=
 =?utf-8?B?UUZEY3piYUVtRTUzZGpFdWZqWmcvTlhWUGFXWm0rOGRYMU9MaE83RnZhOEM2?=
 =?utf-8?B?ZzFudDdYdkRxOWtjS3o3ZEVHOEcxcE4vVnZ5S2EwSnBpOTlzMGNjYjc5MHJk?=
 =?utf-8?B?a0c0dHNwLy8wWUxKRWdXZEZjOWJRaTNiS0c4b2FwaEw0YXVtYUNmMitnNlE4?=
 =?utf-8?B?cnBUK1dtQkpnaGpML1Jud3dFMWVFWlNVSkdobWNXem85dFVrWGRMaDl0YTNF?=
 =?utf-8?B?cElOQ1lPNi9lem5FU0ZwZmZsNXRreXpsQzRGUjNzQ294Q1VZTUo4TGlleWc1?=
 =?utf-8?B?RE9IUytpMXNnZnN6Mm5GME13ZlN5dFZ6SVB6MHZTZnpibUh1T3BPTC9lRm5I?=
 =?utf-8?B?cVlyQWVIRFZSSkx3QW80YUFpRHREQXNzR0VYNU9HNmI3cytrZmsvbkZzdlpP?=
 =?utf-8?B?d0VvcksrMFcxbldWak9uY0l2NHNqNmpsZWtmWTl1S1liWjZSazFGemFkaWEx?=
 =?utf-8?B?alFIeWZnYWR2NzNzSTBGd3lJRVBuRVR2R3YyUW52TUE0a053ZmMrTmtIbHBT?=
 =?utf-8?B?ckF1dHZ1SXUzdHUrTzh5SUNqaDZiVFA1K1RKRE9KcFEyVFZQNkJxVGx4empQ?=
 =?utf-8?B?YUY5akttSFhyaDFrQTNvU05RSmU5S0NjRjRma2FnNWJVTUxUdndLQkoycEdu?=
 =?utf-8?B?YzhNNXlORU1Ga2dOSXpvUUxBUE5TNzB3YWRhOGk0R0RnOVVPMkE2MUJhUzZz?=
 =?utf-8?B?RlNnNGRLN3R3ZW1CN3MzSUxsaHZCNzZNZ2lvd2c1VFhyY1N4NS9ObjVhTkxN?=
 =?utf-8?B?YnR5Zy94bU9YdVV4REdtdUxndkRlMnBMRkNGbWZJTFc4R01KS2VmdnY3ZTly?=
 =?utf-8?B?SFp4RjV6eXFYMnIvSVl4cmxpYVJLSHRwMGpRVlZEK0l2cVBkcWJ5b2xMc2Nn?=
 =?utf-8?B?amZPdG0zZGNiMFVxS1NBY1l2R2ZZOE1GRHlIaWcrZ21Cbi9RNHJSc3BNbTBw?=
 =?utf-8?B?MGhyM3hhemhkeVZTZlhOTU5XcXdPVzhKWnZIcUxrMjFvQzE4ZmNlejRPMTdu?=
 =?utf-8?B?dkZ1b3hTbjVYYzJyblVtNjNCWFFtblQyUFB0MDJNdHJHWm9SbVkxcVVndjBy?=
 =?utf-8?B?RnhQbWJYeGl2Q2VDTTZzSDg1d1NCUmd5bXVWcmUrTHd4WW1uMDdwSDAwcWN6?=
 =?utf-8?B?a1NqWUxTekdOdFBwZjRpYkVIUmErMzlRdUFPd3dQaU9uandoTWxPaU5xeThs?=
 =?utf-8?B?QkYzODVRMHhTcmo5ZWtjOEZ4RzJTVU53S1VRcXVhQ29lc2hHZU5RRHo1TGdJ?=
 =?utf-8?B?QmEvN2t3QUxRNzNkRlNEdmJoSFc1M0haL1RzL3VEUG16cmdtY3VHZVV2M3E4?=
 =?utf-8?B?MkxDOFJtUjdnMDhwWmVQTlhYanVEdXJidTBKTU5vSWVWYnd2ZzZUVkJnRXhz?=
 =?utf-8?B?Vk5leU5WcVBUdXErRC9ZQ2dzdlN4alVyOXpReVFncDZ3ZVlQZE5qTlJiazl6?=
 =?utf-8?B?dWJGcFBDWUZGdUkrMDhmV0hEVXprSVFMN0lHaEZ0WTJ6TnZiZHpjUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 7f9ba212-ffd5-48fb-8686-08df5a8bc223
X-MS-Exchange-CrossTenant-AuthSource: 
 IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:14:01.4717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 
 UtUcxlSjSEgzpGYM571MufQ4ypCmB+j10uSzQZlqsKwSps772L+1T8ZN2b7pEmZ+IRFm4X50lHMcEih99dYDnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8335
X-MailFrom: tariqt@nvidia.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-b.a.t.m.a.n.lists.open-mesh.org-0;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-1;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-2;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-3; emergency; member-moderation
Message-ID-Hash: DNB5E6M3DFIFQYNJPD4277FSLWCPN5BJ
X-Message-ID-Hash: DNB5E6M3DFIFQYNJPD4277FSLWCPN5BJ
X-Mailman-Approved-At: Tue, 15 Dec 2026 14:51:21 +0100
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/DNB5E6M3DFIFQYNJPD4277FSLWCPN5BJ/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 13/12/2026 16:24, Fernando Fernandez Mancera wrote:
> Historically, the IPv4 protocol has been linked to the core INET
> subsystem. Because shared infrastructure like the TCP/UDP engine,
> routing or INET hashtables live inside net/ipv4/, it has been impossible
> to compile a kernel with only IPv6 support.
> 
> This patch introduces the CONFIG_IPV4 Kconfig symbol, which is set to
> 'def_bool y' for now. This does not allow to completely disable the
> IPv4 stack yet but it lays the necessary build-system work for that
> goal.
> 
> In addition, multiple subsystems Kconfig symbols across networking
> features like tunnels, drivers and filesystems have been adjusted to
> depend on IPv4. Keep on mind that follow-up work is required to convert
> the Kconfig symbol to bool and remove the dependency on IPv4 where it
> makes sense.
> 

[..]

>   config MLX5_CORE_EN
>   	bool "Mellanox 5th generation network adapters (ConnectX series) Ethernet support"
> -	depends on NETDEVICES && ETHERNET && INET && PCI && MLX5_CORE
> +	depends on NETDEVICES && ETHERNET && INET && PCI && MLX5_CORE && IPV4

For the mlx5 part:
Acked-by: Tariq Toukan <tariqt@nvidia.com>

