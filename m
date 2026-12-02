Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387CC606A322
	for <batman@archiver.kernel.org>; Wed,  2 Dec 2026 19:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JF+0vM9/
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id BA64F8430A
	for <batman@archiver.kernel.org>; Wed, 02 Dec 2026 20:41:26 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796240486;
 b=C85f2nsUe+RNI312ovKNtBvRC+0qnNaYOLSU0/HNJjSLJYYeR6JlOWQ937rwiBf1QtJKB
 XeBjchxvBXb0JOIXXDR6l1JA1m9kmjj6T8SOL0eBjZpT0CbGNrTugEkz+yhS2tewWoz6eEi
 5syXXbk/x7NVyKx8uAuRdXq0iNMfTGU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796240486; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=BEKv969KUekflSQa0kwCEBnO4IijwEteoz5kVJnxCG8=;
 b=cDx9kwqBskfTPnFPWrBG/ArUszNC8R70k5P21dixQ3T2NEbhf/o2HczU4AqAFvAY5RkRP
 zRjTacAC/Oo9fy99juUQ5LwONgTsXEwAMufC7NXZb5BIxwViPXpriKmDCbqYEPC9dl3HA6B
 QJZcJD8on5EF0DWnoyRZ97V6I+RXF1U=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=redhat.com;
 arc=pass;
 dmarc=pass header.from=redhat.com policy.dmarc=quarantine
Authentication-Results: open-mesh.org; dkim=pass header.d=redhat.com;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=redhat.com policy.dmarc=quarantine
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by diktynna.open-mesh.org (Postfix) with ESMTPS id 4C27D82213
	for <b.a.t.m.a.n@lists.open-mesh.org>; Wed, 02 Dec 2026 17:24:05 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796228645;
	b=mUuRTz4vPkXmE1/3ifL9b4M3I1GAwti8Ep+c+uop0FaiUjKXMSM7G0sdtI/R7afslIWFgz
	TqetBgpxYsKaoTslJL10G2LN3X2Q14xipfb5qFnG5/3CrModJoIaXNGfvU1I4xdwjxbY3s
	c7UMFpO/NgFAuJ9S/Cge3tg8XMtR/tE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796228645;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BEKv969KUekflSQa0kwCEBnO4IijwEteoz5kVJnxCG8=;
	b=MegmOQz67BgMi1LiZZfQAK+47SRvN3spVqD2bNr8dDGBFG7/e54faD++iitnf+6B0S0apl
	TQKvimVLgvVNplhIUzVu9lW2omyviIE0kHXBBS2TyUGQIvBFnXa9XaG0TfyU5tAcN9KHq+
	jDU2O912K0Wn5w836WE7Fa252RBs6eo=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="JF+0vM9/";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (diktynna.open-mesh.org: domain of pabeni@redhat.com designates
 170.10.129.124 as permitted sender) smtp.mailfrom=pabeni@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796228643;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BEKv969KUekflSQa0kwCEBnO4IijwEteoz5kVJnxCG8=;
	b=JF+0vM9/gZ/k+3CeK6xldZJYxb9+XNCISdcVkIJzAv8lnKRVEN90RzDiHbrLE5ZxqsgAfB
	6xTkG3090nkaXf6eD2ZWgk0823SHYpha8R2ZYyw8GJLluGlJyv0kLKy7b2FA0uuWdgZIF7
	18rkjsQVGqCqxG/A8+3x3WTSl2VtARY=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-683-EKB3kIb_NpSYDwUsEPefvQ-1; Wed, 2 Dec 2026 16:24:02 +0000
X-MC-Unique: EKB3kIb_NpSYDwUsEPefvQ-1
X-Mimecast-MFC-AGG-ID: EKB3kIb_NpSYDwUsEPefvQ_1796228641
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bb68d624baso97325275e9.2
        for <b.a.t.m.a.n@lists.open-mesh.org>;
 Wed, 02 Dec 2026 08:24:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228641; x=1796833441;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEKv969KUekflSQa0kwCEBnO4IijwEteoz5kVJnxCG8=;
        b=A50tfi2ELGahd2aWulMDexnpLW9PDXbAjT8Y8R5M2l+LEDhjKdEgtl/vH7JD+hkWgN
         yPnmHIVso0fVgqoX6dD00ElKsk1IK/KQfSz4ILYo3c5GORVsmD4ZLceUVqsZqRyPPZLJ
         rqQ6eaUFHiyEW+NKMPA20OenU1Ei92RGcV+oR0mautOkGeaPKwJGapSYt8BtmPEre7l9
         Say5Kr7FRZ1mYMM6gMlkn0v1TiDpQgK2Zlsk3/SwFHv0QTxCFQa2ukyjGD+YNp4ZLR9X
         p9s2HhbuiTgpnI8l6pK28hxve5XKuxBt+k7VftlHVorpVcCbXeCZ12EnPvcNrJilmNKS
         i13Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFOfW/Hz6NmTiolojSko9qa4F5bGhDmUoOCaeLJ8DsngzZl5Z4dpx/Cty4dVnjPZrQLFLBo5dQOSu69mA==@lists.open-mesh.org
X-Gm-Message-State: APuU4Z/eLnQRgkvSAP4w9X2MEP9sFsT9LvZ4NZhZdINCW5DA8zo+bBUF
	plHQfam95clKHsDM0XNgRGA7dPI+sTWIVB2byqCVaTRu1esz0uxC9ikiwf+bX6op50Q8Hvi6/on
	mUAkrQY230tS0TmyZabrt3hNV2poPZYPBhTeAN7Vb6gCB4kMa2mgCWquW+FoQ5rTX7yDD4Q==
X-Gm-Gg: AZFdTZf8T+Swha8hIAgzi5cNENkS+s/AR+Hg4ywfhQPizuXLoUz1rmZHe+U7H1wUqPa
	U33G3oSjLrkO0hj62zyBCv6WCIZClm5hHQW+T9UqVLcpswaBvooDcykmMl+vEtP9kXKv5iO7FB7
	w0oHt/bqLj9bT6u5bGtIEubuAb2qKdDrumOBzjskJCkUeTtpgz+9pbTUW05H8iKbNxwc8JB87Hx
	fi9cKaPUdTJmNAhMs6iqrFOP3FuQW1d411UQweij5rQlHmnDbPc8Oow5/85fvdR8NCSRP4Ab+Ut
	aRCdgAbkSy4pok6t6+fbb1cbeMc5D2yAxxavI2TBSncjpVlKBBnX3ELefP/ngv+ZHqy3iDPcBfm
	le/4HglmZBaD1ar4c+83QQ0Bh5SgKovFGiGarDEYfipFr4wyjxL1QFTNZgRjKOaU/fRhYyqjPX7
	PMqdko+WHAkhhN0UvJump4vUkgjEo6Yn2slnhaL2CMqZM=
X-Received: by 2002:a05:600c:c173:b0:4a1:813f:2a60 with SMTP id
 5b1f17b1804b1-4bb88800134mr795379215e9.11.1796228640876;
        Wed, 02 Dec 2026 08:24:00 -0800 (PST)
X-Received: by 2002:a05:600c:c173:b0:4a1:813f:2a60 with SMTP id
 5b1f17b1804b1-4bb88800134mr795378495e9.11.1796228640400;
        Wed, 02 Dec 2026 08:24:00 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it.
 [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61f558sm80304328f8f.58.2026.12.02.08.23.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:23:59 -0800 (PST)
Message-ID: <32654b3f-76ba-4830-b351-1bfcf93cf740@redhat.com>
Date: Wed, 2 Dec 2026 17:23:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 01/15] batman-adv: document refcount of returned
 objects
To: Sven Eckelmann <sven@narfation.org>, sw@simonwunderlich.de,
 netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, horms@kernel.org, b.a.t.m.a.n@lists.open-mesh.org
References: <20261123171827.3294525-2-sw@simonwunderlich.de>
 <179554083742.3135.4885971613759489815@kernel.org>
 <2939196.BEx9A2HvPv@sven-desktop>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <2939196.BEx9A2HvPv@sven-desktop>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: D_g1mj5JeUlQZ9v0arfbs4MXafCb_Q0aP-5ZLmFQa-E_1796228641
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: pabeni@redhat.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-b.a.t.m.a.n.lists.open-mesh.org-0;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-1;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-2;
 header-match-b.a.t.m.a.n.lists.open-mesh.org-3; emergency; member-moderation
Message-ID-Hash: 6YMVVREDNZLFUN4OMQG6FK4X2LZQRZRV
X-Message-ID-Hash: 6YMVVREDNZLFUN4OMQG6FK4X2LZQRZRV
X-Mailman-Approved-At: Wed, 02 Dec 2026 20:41:18 +0100
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: The list for a Better Approach To Mobile Ad-hoc Networking
 <b.a.t.m.a.n.lists.open-mesh.org>
Archived-At: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/6YMVVREDNZLFUN4OMQG6FK4X2LZQRZRV/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/24/26 22:11, Sven Eckelmann wrote:
> On Tuesday, 24 November 2026 18:20:37 CET netdev-bot+sashiko@kernel.org wrote:
>> Earlier, the message gives "(with increased refcnt)" as an example of
>> wording that already documents this. The diff then removes that wording
>> and rewrites it in batadv_gw_get_selected_gw_node(),
>> batadv_gw_get_selected_orig(), batadv_hardif_get_by_netdev(),
>> batadv_primary_if_get_selected(), batadv_orig_hash_find() and all of the
>> netlink.c getters.
>>
>> The same happens to "with an initialized reference counter" in
>> batadv_tt_local_create() and batadv_tt_global_create(). It also happens to
>> "it with an increased refcounter" in batadv_tt_global_orig_entry_find().
>>
>> On the other hand, the other existing phrasing is left alone:
>>
>>      * The object is returned with refcounter increased by 1.
>>
>> It is still in batadv_orig_node_vlan_new(), batadv_orig_router_get(),
>> batadv_orig_ifinfo_get(), batadv_orig_ifinfo_new(),
>> batadv_neigh_ifinfo_get(), batadv_neigh_ifinfo_new() and
>> batadv_last_bonding_get().
> 
> 
> Will sync the remaining kernel-doc in a follow up patch:
Picking this reply randomly to share a few tips that will possible
make future PRs easier.

Note that this PR is fine. I'll merge it soon.

Sashiko comments with 'Low' prio could be safely ignored.
Ask for fixes tag and cc: stable for net-next should be ignored
(as you already inferred).
Sashiko has problems with patch dependencies, should be ignored
(as you already inferred).

Note that ATM we are not opposing to fixes tag in net-next patches,
where/when it make sense, because Linus explicitly asked to redirect
low impact non regression fixes to net-next, even if they are actually
fixes. Such patches could carry a fixes tag.

This is different from what used to be little time ago, because the
context is changing rapidly. For the same reason is not explicitly
stated in the documentation.

Thanks,

Paolo
