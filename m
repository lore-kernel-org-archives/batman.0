Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B017606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 06:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=2kBxwxVe
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id F1338844AC
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 07:50:38 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796712638;
 b=3gT3rTEfLv/3IT/o/gc6sVL/cAynb+wOHL9Am0AR8s+l6zgI9HhImzV1ZOCpji7vj3mQU
 3MHeUkiNmJ3/JTSYPKNrygYKlMqQcP4/VsAgMnyEznklZCX/d8A8gezZPAVu6nhvlnHeLBJ
 mw/efsbitC+o9VbR3UDlb+fotQ5E8BM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796712638; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=gxODX1iIiWaLrq14bZFTuhpBBG1Xo9mMra+0o3wlj5Q=;
 b=Lf0gEOJZ9KKPR2ULk1x8OgCwGBmudUQw6u65wIAYfoTEfa9QFLOQwI5g6BW7so8eaktOP
 hEU9x0zsOV+1+iJQ1r7107E8BMkOj0by2CFrKEExqGZLbnvbCacgUSlJvxYSVgUmUyt8ScH
 FoE0+Myv0e2w2GWagwtzV/vke4YCNio=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 3FCD781698
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 07:50:20 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796712631;
	b=lUxF9AZT97/kiIqxYHFESSnNjObjpD4dTwVQBdZTlqRJR45+MggeUGQJn8ezDDqoK6o0P9
	WzJKiT6H5s+UGol5FCq8DnvcpqcWXRav3k0rTt8S28kcTbzPN60YtMW5ErdQtCLZShSbWb
	QkZGE0sluH/jg+Cg64DjGq8PMZGVh3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796712631;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=gxODX1iIiWaLrq14bZFTuhpBBG1Xo9mMra+0o3wlj5Q=;
	b=W69uFzC3nhWo/Dqs50YLIUHs+nIdxQzRnSVcN1Je3qNvZxcv53ikmC/mOySDS6TRwvKedQ
	iS5tPy8yVVRNQTD9wg6ZCKemph3MYwzNGV343h57ygRMQjibAQF/yYYXJtaC1NyrshLAwu
	0YRl+BqyRSPIoV10hY1+dwVg1t1wM7Y=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=2kBxwxVe;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fa270D42809A8A1462DC104A4C.dip0.t-ipconnect.de
 [IPv6:2003:fa:270d:4280:9a8a:1462:dc10:4a4c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 8EFEFFA039;
	Tue, 08 Dec 2026 07:50:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796712619;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=gxODX1iIiWaLrq14bZFTuhpBBG1Xo9mMra+0o3wlj5Q=;
	b=2kBxwxVe1hFMb02BLOyvsSBNtVGgWYwg84MF9SG2+zOZ3GloTfHyDOQpoOFeHVBMR8K52v
	aRr65+TcthndYTLuuIzb9aJ5FZqn7b5pqD2SxwVyKIHJZIUTeVK83ZjqWEpxnwfF0bHcol
	mfORTt2SKQV/nYQFI0uNrTNSm47yWdChitMfmyFOVWhBGiFAR1p6LVz6tauKxTKGL8e60U
	Yx4+uyorG2wx7FaPXvhYGxDq+vvSOZGfuNDIyvjtey1X3SBjMA8Z76eR4xrZ5AOXUvA7S4
	Y9RQypUhOf0oUoGIKnaMaroHK2fW8PjMZiMmRFBvkeB59lKp75R2fTJrFoLwdw==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net 0/1] pull request: batman-adv 2026-12-08
Date: Tue,  8 Dec 2026 07:50:16 +0100
Message-ID: <20261208065017.2848256-1-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: Y53TEGGOH7T4SZFOTJYTEOHBMNTF3ZVY
X-Message-ID-Hash: Y53TEGGOH7T4SZFOTJYTEOHBMNTF3ZVY
X-MailFrom: sw@simonwunderlich.de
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/Y53TEGGOH7T4SZFOTJYTEOHBMNTF3ZVY/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear net maintainers,

here are is a small bugfix for batman-adv which we would like to have integrated into net.

Please pull or let me know of any problem!

Thank you,
      Simon

The following changes since commit a137095419b4be0b204a11af4f1cea872ea262e9:

  batman-adv: tt: limit local table to single TVLV response size (2026-10-30 10:11:27 +0100)

are available in the Git repository at:

  https://git.open-mesh.org/batadv.git tags/batadv-net-pullrequest-20261208

for you to fetch changes up to 29430956eb5720ab86a57cd1b6118eaa795bfdd5:

  batman-adv: clear skbuff timestamp on send (2026-11-02 21:07:02 +0100)

----------------------------------------------------------------
Here is a batman-adv bugfix:

 - clear skbuff timestamp on send, by Sven Eckelmann

----------------------------------------------------------------
Sven Eckelmann (1):
      batman-adv: clear skbuff timestamp on send

 net/batman-adv/send.c | 1 +
 1 file changed, 1 insertion(+)
