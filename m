Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691B9606A31D
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 08:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y3y4fjdM
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 071C581218
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 09:14:28 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797495268;
 b=attS3k1isax9dphU999Ux1Khh59dlnZmNZ65Jj+o/UNQAKWhuMFSRI1v59/n9MN6wcF1n
 vb2BEnskTHwimPlT7N+0w3Rog5ETg8g3IZbXJIGY11gJGnDzpde3JBVAxzUpVHu5pC7rtIJ
 isva9DHygyl3TW6HqwqtyHysZaC+Yvc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797495268; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=krhkx6wY7zQ7pcXuHtj+Az1PP+rKbt0sLzyFT+gYxnI=;
 b=la1cIeh7wpk11608fFOdCTVwrEo3zsT09aDoMxjqPX+SJ+yft6swy2Yy7qHKUQAQnHJKL
 40nCbtPycNI6eOZM7vupBAyCmXG26XfzWFmJry2jyjvEejDCUyjQ3u5oLHk/FvEFXpiTle+
 yMc6fZKAOPG5OgsWSbUhmM2JueUrlIo=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=ibm.com;
 arc=pass;
 dmarc=pass header.from=linux.ibm.com policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=ibm.com; arc=pass;
 dmarc=pass (Used Org Domain Record) header.from=linux.ibm.com
 policy.dmarc=none
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com
 [148.163.158.5])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id A0DEF806CB
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 09:08:37 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797494918;
	b=m2UAouwUNLrUlocTgnS6IYZnZhYI89VdggmlpAdID5tt/m2Tjx+f7rouBA0bjfofj3Ujfn
	wrf22mL9EzQ64+G8YL6swY9U+VZpAxgSbwFjPErTFXsREwctkrWBZp7LGRxvzvOu0uG2ad
	M2EFj67eAICO5favXzAA5SefVKZCN5o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797494918;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=krhkx6wY7zQ7pcXuHtj+Az1PP+rKbt0sLzyFT+gYxnI=;
	b=2cj1UudDUrmrzGzO3082fgTkAXPPJjG8mc+BY6CJFk5ElfGYQWLeHxyGki9kquSLwEQHl/
	ts3BIhfAdGdZxV5YZxMWB1rEerFKMOdommB/R5xw84Phw28VQuX3P/bREx/JSieyaXvZcL
	8fg8PCtT2rbZaaK5n1Rh2v4lZIdK80Y=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=Y3y4fjdM;
	spf=pass (diktynna.open-mesh.org: domain of sidraya@linux.ibm.com designates
 148.163.158.5 as permitted sender) smtp.mailfrom=sidraya@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH80Fah663714;
	Thu, 17 Dec 2026 08:08:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=krhkx6
	wY7zQ7pcXuHtj+Az1PP+rKbt0sLzyFT+gYxnI=; b=Y3y4fjdMTCloawZ1zoPvbP
	o6xKoQaJHU8QrAhUT+y/h2AELKn/6ksFKhmj/ffQVlDsfhP/Uj1m0GdeysxxfrOu
	H9jmUQdW9XOvfBKED5azujFxENUVZMyHQc4fi+HSd2pSIMk+CTOb009d+jlrhdS6
	bR0Gy/XBScbtpje4L/BnIUxuF3aYZQu/tQJ2FrGLXKPPFoo6mlqdBuCIWz9Fknm8
	ENFTRqwcle5KAL9QOqOQB25zJxMKkYMwra0++0m3PN5rN5YKnn5R/t7jJDk7FooE
	/oy0WVqESvi/cgq4LLeM5hS94p+omae84J3DNBrad2QUhcSTHA3/maM/B+awIctQ
	==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg18y6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:08:20 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7nKsQ2617463;
	Thu, 17 Dec 2026 08:08:19 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k3949j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:08:19 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BH88HWK30933376
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 08:08:18 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5317158062;
	Thu, 17 Dec 2026 08:08:17 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C27858056;
	Thu, 17 Dec 2026 08:07:42 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 08:07:41 +0000 (GMT)
Message-ID: <93ed780c-814b-448c-afec-b776c4bff95e@linux.ibm.com>
Date: Thu, 17 Dec 2026 13:37:40 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
        pabeni@redhat.com, horms@kernel.org, Chuck Lever <cel@kernel.org>,
        Allison Henderson <achender@kernel.org>,
        Andy Moreton
 <andy.moreton@amd.com>,
        "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
        Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
        Leon Romanovsky <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Tony Nguyen
 <anthony.l.nguyen@intel.com>,
        Przemek Kitszel
 <przemyslaw.kitszel@intel.com>,
        Elad Nachman <eladv6@gmail.com>, Saeed Mahameed <saeedm@nvidia.com>,
        Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
        Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
        Steen Hegelund <Steen.Hegelund@microchip.com>,
        Daniel Machon <daniel.machon@microchip.com>,
        UNGLinuxDriver@microchip.com, Jiri Pirko <jiri@resnulli.us>,
        Alex Austin <alex.austin@amd.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Arend van Spriel <arend.vanspriel@broadcom.com>,
        Miri Korenblit <miriam.rachel.korenblit@intel.com>,
        Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Alexandra Winter
 <wintera@linux.ibm.com>,
        Aswin Karuvally <aswin@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
 Varun Prakash <varun@chelsio.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Alexander Viro <viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
        David Howells <dhowells@redhat.com>,
        Marc Dionne <marc.dionne@auristor.com>,
        Trond Myklebust <trondmy@kernel.org>,
 Anna Schumaker <anna@kernel.org>,
        Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
        Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
        Tom Talpey <tom@talpey.com>, Willem de Bruijn <willemb@google.com>,
        Marek Lindner <marek.lindner@mailbox.org>,
        Simon Wunderlich <sw@simonwunderlich.de>,
        Antonio Quartulli <antonio@mandelbit.com>,
        Sven Eckelmann <sven@narfation.org>,
        Nikolay Aleksandrov <razor@blackwall.org>,
        Pablo Neira Ayuso <pablo@netfilter.org>,
        Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
        Mat Martineau <martineau@kernel.org>,
        Geliang Tang <geliang@kernel.org>, Julian Anastasov <ja@ssi.bg>,
        Jamal Hadi Salim <jhs@mojatatu.com>,
        Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
        Xin Long <lucien.xin@gmail.com>,
        "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Mahanta Jambigi
 <mjambigi@linux.ibm.com>,
        Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Jon Maloy <jmaloy@redhat.com>,
        Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
        Steffen Klassert <steffen.klassert@secunet.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        Casey Schaufler <casey@schaufler-ca.com>,
        Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
        "Serge E. Hallyn" <serge@hallyn.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        Julian Braha
 <julianbraha@gmail.com>,
        Ethan Nelson-Moore <enelsonmoore@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        David Disseldorp <ddiss@suse.de>, Eric Biggers <ebiggers@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, Tim Fuechsel <t.fuechsel@gmx.de>,
        Martin KaFai Lau <martin.lau@kernel.org>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        Amery Hung <ameryhung@gmail.com>, Alyssa Ross <hi@alyssa.is>,
        linux-rdma@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-arm-kernel@lists.infradead.org, linux-net-drivers@amd.com,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
        brcm80211-dev-list.pdl@broadcom.com, linux-nvme@lists.infradead.org,
        linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org,
        target-devel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
        linux-afs@lists.infradead.org, linux-nfs@vger.kernel.org,
        b.a.t.m.a.n@lists.open-mesh.org, bridge@lists.linux.dev,
        netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
        mptcp@lists.linux.dev, lvs-devel@vger.kernel.org,
        rds-devel@oss.oracle.com, linux-sctp@vger.kernel.org,
        tipc-discussion@lists.sourceforge.net, ipsec@lists.linux.dev,
        linux-security-module@vger.kernel.org
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: tEfb4yxDkRrNZeL-SvL_9nErPhl1FqdT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMSBTYWx0ZWRfX9+RYEuj8FEzv
 A1XvcYCkjPcbnyo8L0zMbnW9xO7m+cH6KwPhjktaDuJAUdJypb1Kohv4A6EOaRmG9UNx67pcKN4
 yIHg/F2bh9HXl17k/bG7epT6PtKkD/g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMSBTYWx0ZWRfXzdiLnxuys0TG
 2YQAkOtf9nvWIHABNBleFvuqJARxf1paEtNrcGS7+uX75ITGc3/4Q7INC1XMerXN0wwBEbTllMb
 C6kLXB5ahbPWpSYlryFOQSUxaRWXGb1o3N2ujkaEyeyvy1WshWf/b6n34mmp5y222QGP3dfRnrn
 R3+0rCwWQMGqAOgBfPx5tvLRnRlsrzA/FzPRL+Q20DAYs7CK9oPcrQyi1icYs4x1riazLk+psgq
 VfsZ209v+hxSmgn25YaXztBcFXZJBUHP60A7lsSHv7Xery5ZLcxHYNLbHwo7AYZbsv/wOm4KQXw
 iPJCjBLc6nzBEVTmFkrBHU8R19BuGwT2icZbcByH7eQx/mvM+a6LQIjq00LEadN+gH+9VEB0kuJ
 lK438qBGcntPW7pedjH0V8NJ6PqeJdRJCIQvHv669ad4aVvE8qRAXc6C8il8g8td/907ZdCdR1l
 KJqQIfnnbsgXCYZ7xmg==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b239874 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=6F7geGFvSPRQP7xLMPEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 0Y2eitP6SINC29SGBdekiAtSvzpzcLr_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170031
X-MailFrom: sidraya@linux.ibm.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-b.a.t.m.a.n.lists.open-mesh.org-0;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-1;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-2;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-3; emergency; member-moderation
Message-ID-Hash: GBOTE2IIO7JTCNOQETHGAPNNQXA6DSIN
X-Message-ID-Hash: GBOTE2IIO7JTCNOQETHGAPNNQXA6DSIN
X-Mailman-Approved-At: Thu, 17 Dec 2026 09:14:12 +0100
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/GBOTE2IIO7JTCNOQETHGAPNNQXA6DSIN/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 13/12/26 7:54 pm, Fernando Fernandez Mancera wrote:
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

> diff --git a/net/smc/Kconfig b/net/smc/Kconfig
> index 277ef504bc26..faac6586b848 100644
> --- a/net/smc/Kconfig
> +++ b/net/smc/Kconfig
> @@ -1,7 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  config SMC
>  	tristate "SMC socket protocol family"
> -	depends on INET && INFINIBAND && DIBS
> +	depends on INET && IPV4 && INFINIBAND && DIBS
>  	help
>  	  SMC-R provides a "sockets over RDMA" solution making use of
>  	  RDMA over Converged Ethernet (RoCE) technology to upgrade

For the SMC part:
Acked-by: Sidraya Jayagond <sidraya@linux.ibm.com>

> diff --git a/net/sunrpc/Kconfig b/net/sunrpc/Kconfig
> index e7808e5714dc..58e6f6db3100 100644
> --- a/net/sunrpc/Kconfig
> +++ b/net/sunrpc/Kconfig
> @@ -1,7 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  config SUNRPC
>  	tristate
> -	depends on MULTIUSER
> +	depends on MULTIUSER && IPV4
>  
>  config SUNRPC_GSS
>  	tristate
> diff --git a/net/tipc/Kconfig b/net/tipc/Kconfig
> index 18f62135e47b..2db479597c79 100644
> --- a/net/tipc/Kconfig
> +++ b/net/tipc/Kconfig
> @@ -30,6 +30,7 @@ config TIPC_MEDIA_IB
>  config TIPC_MEDIA_UDP
>  	bool "IP/UDP media type support"
>  	depends on TIPC
> +	depends on IPV4
>  	select NET_UDP_TUNNEL
>  	default y
>  	help
> diff --git a/net/xfrm/Kconfig b/net/xfrm/Kconfig
> index 4a62817a88f8..203188b05be4 100644
> --- a/net/xfrm/Kconfig
> +++ b/net/xfrm/Kconfig
> @@ -4,7 +4,7 @@
>  #
>  config XFRM
>  	bool
> -	depends on INET
> +	depends on INET && IPV4
>  	select GRO_CELLS
>  	select SKB_EXTENSIONS
>  
> @@ -13,6 +13,7 @@ config XFRM_OFFLOAD
>  
>  config XFRM_ALGO
>  	tristate
> +	depends on IPV4
>  	select XFRM
>  	select CRYPTO
>  	select CRYPTO_AEAD
> @@ -23,6 +24,7 @@ if INET
>  config XFRM_USER
>  	tristate "Transformation user configuration interface"
>  	select XFRM_ALGO
> +	depends on IPV4
>  	help
>  	  Support for Transformation(XFRM) user configuration interface
>  	  like IPsec used by native Linux tools.
> @@ -42,7 +44,7 @@ config XFRM_USER_COMPAT
>  
>  config XFRM_INTERFACE
>  	tristate "Transformation virtual interface"
> -	depends on XFRM && IPV6
> +	depends on XFRM && IPV4 && IPV6
>  	help
>  	  This provides a virtual interface to route IPsec traffic.
>  
> @@ -83,6 +85,7 @@ config XFRM_STATISTICS
>  # RFC 8221 lists as MUST be implemented.
>  config XFRM_AH
>  	tristate
> +	depends on IPV4
>  	select XFRM_ALGO
>  	select CRYPTO
>  	select CRYPTO_HMAC
> @@ -92,6 +95,7 @@ config XFRM_AH
>  # algorithms that RFC 8221 lists as MUST be implemented.
>  config XFRM_ESP
>  	tristate
> +	depends on IPV4
>  	select XFRM_ALGO
>  	select CRYPTO
>  	select CRYPTO_AES
> @@ -105,12 +109,14 @@ config XFRM_ESP
>  
>  config XFRM_IPCOMP
>  	tristate
> +	depends on IPV4
>  	select XFRM_ALGO
>  	select CRYPTO
>  	select CRYPTO_DEFLATE
>  
>  config NET_KEY
>  	tristate "PF_KEY sockets (deprecated)"
> +	depends on IPV4
>  	select XFRM_ALGO
>  	help
>  	  PF_KEYv2 socket family, compatible to KAME ones.
> diff --git a/security/smack/Kconfig b/security/smack/Kconfig
> index 5a8dfad469c3..b4e6d0168bd1 100644
> --- a/security/smack/Kconfig
> +++ b/security/smack/Kconfig
> @@ -3,6 +3,7 @@ config SECURITY_SMACK
>  	bool "Simplified Mandatory Access Control Kernel Support"
>  	depends on NET
>  	depends on INET
> +	depends on IPV4
>  	depends on SECURITY
>  	select NETLABEL
>  	select SECURITY_NETWORK

