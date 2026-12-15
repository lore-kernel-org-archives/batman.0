Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696E0606A321
	for <batman@archiver.kernel.org>; Tue, 15 Dec 2026 13:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=IzXK++gd
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 0EEBE84AEE
	for <batman@archiver.kernel.org>; Tue, 15 Dec 2026 14:52:11 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797342731;
 b=Ad0Juc7STGd17DJCtLQsRVXBfS6cpITrzc2ERwuFDvLJC2oI6v4cb0QUHHSnh2HU2gkb9
 yCHDSsXYXVSTgGnh1dJcqr7/lclW4ZJnb0UO8aoC99qOxW4w1jcteWZ0aIHVGmUlqMtWVNX
 mAI8p6TJZuMoqnzUcOS5XicxTGNlDr0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797342731; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=hsfYVVb1KMiUI5Vy1r/QI0lPEGaTL3ffWxzc4fNQF18=;
 b=2hxbdBlDkno8eWnFrqMJAbxk7jOzal6RNpEAY71tcMRTq5QcsM1dEwzLGek6L6IuScTPm
 nZEMxHQ4YeiUpNMtyR+NHDLVtmEJ+rWwe9FyyGoU8xI5z1Xce6JbQuAWjv3iXZMjFQ295or
 0dEB6lgvSd1hFL/vyan/KzWzfNWzbXE=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=microchip.com header.i=@microchip.com;
 arc=pass;
 dmarc=pass header.from=microchip.com policy.dmarc=reject
Authentication-Results: open-mesh.org;
 dkim=pass header.d=microchip.com header.i=@microchip.com; arc=pass;
 dmarc=pass (Used From Domain Record) header.from=microchip.com
 policy.dmarc=reject
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id B2BC98176F
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 15 Dec 2026 12:07:35 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797332866;
	b=DI0qgYyPqQREUrNEZg3nSqa0brRBcgKWcZBRUVDRShx13xeIijkyzYeFDgl/qO60Y91KFo
	KfPzM0LsyyPrtFmMGhPHGxdBHxg58W3lOJxZpFLoTN9bJJ8CBHypcCgf3gSr1LLBpRBCh6
	no+YwW0eogVL9E8aLimstq5CnbLPpas=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797332866;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hsfYVVb1KMiUI5Vy1r/QI0lPEGaTL3ffWxzc4fNQF18=;
	b=k6MOjVIUv8qd7uZ+aYFUTOHbmcJXaTxjS4hNPFYLIGa22uB0oRTH1t7llDmLxgFDHsec/i
	ky3z3c/puklFmBncKHnMfX0v4kRqGn+1GU2SBG9nQPFVxYo6A7rwZSS9qpMdMVld9wKsi7
	FVxMNHRvukQQTTQoogZrBup7CbQ+M58=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=microchip.com header.s=mchp header.b=IzXK++gd;
	spf=pass (diktynna.open-mesh.org: domain of
 "prvs=802a3d23d=Daniel.Machon@microchip.com" designates 68.232.153.233 as
 permitted sender) smtp.mailfrom="prvs=802a3d23d=Daniel.Machon@microchip.com";
	dmarc=pass (policy=reject) header.from=microchip.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797332875; x=1828868875;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1sdVqwMppmg4W+WTKQmIlSxQgUwpNJSqwij64oyyCyA=;
  b=IzXK++gdvrhcs65WYKnolBX1mytPo+vkoxBWE1Ndlvtr5BF9RZU3aUUB
   ehtBNUXw7H4WY7Ncwy+X7B+C0Xu3yhU4MGABlu6MDlWU4hvVFXq2sVLcq
   5jYrNix8WFsE+VCdt4DFkPX2pjVJWxNsayVSLJRHHmmjnYlbA+0+lRjXl
   SigN5r01Tfsaf9DtRGZrJsWQAxdztkVCqUHmfaRMTK7YciQhRbSzPmPmf
   j9ohSdOD24qtWX++ljLHNB5Yh8ybh3A8UgbDeqwcQdtetI9EVdyF4Ul6L
   N11unix/6VcqbnCj06m0V3T4XDyUmkwN94oX4/CU49PxJCfDD2cO6FAlu
   w==;
X-CSE-ConnectionGUID: SWwYkNJpSJiNbrtXfX3wiA==
X-CSE-MsgGUID: u2WfkEN+RH+HJjZjkpY3dw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800";
   d="scan'208";a="67927066"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 15 Dec 2026 04:07:38 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 04:07:28 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 04:07:08 -0700
Date: Tue, 15 Dec 2026 12:07:08 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Fernando Fernandez Mancera <fmancera@suse.de>
CC: <netdev@vger.kernel.org>, <davem@davemloft.net>, <kuba@kernel.org>,
	<edumazet@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>, Chuck Lever
	<cel@kernel.org>, Allison Henderson <achender@kernel.org>, Andy Moreton
	<andy.moreton@amd.com>, "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>, "Leon
 Romanovsky" <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, Elad Nachman <eladv6@gmail.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, "Mark
 Bloch" <mbloch@nvidia.com>, Ido Schimmel <idosch@nvidia.com>, Petr Machata
	<petrm@nvidia.com>, Steen Hegelund <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, Jiri Pirko <jiri@resnulli.us>, Alex Austin
	<alex.austin@amd.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Arend van Spriel
	<arend.vanspriel@broadcom.com>, Miri Korenblit
	<miriam.rachel.korenblit@intel.com>, Keith Busch <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg
	<sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, Alexandra Winter
	<wintera@linux.ibm.com>, Aswin Karuvally <aswin@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, "Varun
 Prakash" <varun@chelsio.com>, "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner
	<brauner@kernel.org>, Jan Kara <jack@suse.cz>, David Howells
	<dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, "Trond
 Myklebust" <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Jeff
 Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, Olga Kornievskaia
	<okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey
	<tom@talpey.com>, Willem de Bruijn <willemb@google.com>, Marek Lindner
	<marek.lindner@mailbox.org>, Simon Wunderlich <sw@simonwunderlich.de>,
	Antonio Quartulli <antonio@mandelbit.com>, Sven Eckelmann
	<sven@narfation.org>, Nikolay Aleksandrov <razor@blackwall.org>, "Pablo Neira
 Ayuso" <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter
	<phil@nwl.cc>, Mat Martineau <martineau@kernel.org>, Geliang Tang
	<geliang@kernel.org>, Julian Anastasov <ja@ssi.bg>, Jamal Hadi Salim
	<jhs@mojatatu.com>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "Xin
 Long" <lucien.xin@gmail.com>, "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li
	<dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>, Jon Maloy <jmaloy@redhat.com>, "Tung Quang
 Nguyen" <tung.quang.nguyen@est.tech>, Steffen Klassert
	<steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, Qingfang Deng
	<qingfang.deng@linux.dev>, Julian Braha <julianbraha@gmail.com>, "Ethan
 Nelson-Moore" <enelsonmoore@gmail.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, David Disseldorp <ddiss@suse.de>, Eric Biggers
	<ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, Tim Fuechsel
	<t.fuechsel@gmx.de>, Martin KaFai Lau <martin.lau@kernel.org>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, Amery Hung <ameryhung@gmail.com>, Alyssa Ross
	<hi@alyssa.is>, <linux-rdma@vger.kernel.org>,
	<intel-wired-lan@lists.osuosl.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-net-drivers@amd.com>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>,
	<brcm80211-dev-list.pdl@broadcom.com>, <linux-nvme@lists.infradead.org>,
	<linux-s390@vger.kernel.org>, <linux-scsi@vger.kernel.org>,
	<target-devel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	<linux-afs@lists.infradead.org>, <linux-nfs@vger.kernel.org>,
	<b.a.t.m.a.n@lists.open-mesh.org>, <bridge@lists.linux.dev>,
	<netfilter-devel@vger.kernel.org>, <coreteam@netfilter.org>,
	<mptcp@lists.linux.dev>, <lvs-devel@vger.kernel.org>,
	<rds-devel@oss.oracle.com>, <linux-sctp@vger.kernel.org>,
	<tipc-discussion@lists.sourceforge.net>, <ipsec@lists.linux.dev>,
	<linux-security-module@vger.kernel.org>
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to
 decouple the IPv4 stack
Message-ID: <20261215110708.oos2kjh4jsl7okur@DEN-DL-M70577>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
X-MailFrom: prvs=802a3d23d=Daniel.Machon@microchip.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-b.a.t.m.a.n.lists.open-mesh.org-0;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-1;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-2;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-3; emergency; member-moderation
Message-ID-Hash: SGQWJKDQPKRFNJCRM436D3JYGWIHVLYT
X-Message-ID-Hash: SGQWJKDQPKRFNJCRM436D3JYGWIHVLYT
X-Mailman-Approved-At: Tue, 15 Dec 2026 14:51:22 +0100
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/SGQWJKDQPKRFNJCRM436D3JYGWIHVLYT/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
> Acked-by: Chuck Lever <cel@kernel.org>
> Acked-by: Allison Henderson <achender@kernel.org> # rds
> Acked-by: Andy Moreton <andy.moreton@amd.com> # sfc
> Acked-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>  # mptcp
> Reviewed-by: Nagamani PV <nagamani@linux.ibm.com> # s390
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>

[..]

> --- a/drivers/net/ethernet/microchip/sparx5/Kconfig
> +++ b/drivers/net/ethernet/microchip/sparx5/Kconfig
> @@ -6,6 +6,7 @@ config SPARX5_SWITCH
>  	depends on ARCH_SPARX5 || ARCH_LAN969X || COMPILE_TEST
>  	depends on PTP_1588_CLOCK_OPTIONAL
>  	depends on BRIDGE || BRIDGE=n
> +	depends on IPV4 || !INET
>  	select PHYLINK
>  	select PHY_SPARX5_SERDES
>  	select RESET_CONTROLLER

Acked-by: Daniel Machon <daniel.machon@microchip.com>
