Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2C4606A31C
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 11:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=CCbQV1vF
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 30A1C812BF
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 12:28:25 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795951705;
 b=O81AX9FeVbhlzDg3he4Im6afyo5ZvXcX7ayiT5GjmAXmAylphRRS/XC65E1pUgnij6dMW
 OXv7cPcmRzISGljceaKkBnyVHBRLU52LRTB7I441t3K37ZfGMjgDCDyJy/lAZa9hfLLXEbx
 x3wkzE2Z3SBqEVk/udqRmEoPB37eXY0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795951705; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=FTzDnOWxt4Dj5tfMa6EIoeeS3LWyF/E5pKaSSye7lHE=;
 b=2Xmh4/ca8+hjOIpRLQQrHZxqcj/9GWgIJ4+4CwnH67AstC18a7Y1WETvmqDYc5glTHrCY
 AMrFIfwQMfnrdMm49cAZ7LL+TcpAWjfOts+r8u7Z6G8BbwqB+GgBjTm41IxW9ouRsFA92je
 DK+F3BLEiPCck9Xa5lYOBsdU351ow7w=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 9F61E808B9
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 12:27:52 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795951682;
	b=hTiZilHOUGOHra3iUfKVWWrxU0ioVtCKedCjj+JxcSBa0V3LsnOMhAotA+UFID02yKAx/0
	JW6gxuwpTRMysmedkuPSCktGS6w5tRviHYKs3QaK2AkSZvjUTW+abTz1NKjLZiC8zuGFg7
	5Q2Q013/levwTHlrGdbGkEWDQelcXPs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795951682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=FTzDnOWxt4Dj5tfMa6EIoeeS3LWyF/E5pKaSSye7lHE=;
	b=e7DubJm/adLJ2ncctf9WRG28cLI3FbD/kvq4oJ4qHRboHWxMLnQZ5FYqEVT1/LyxG4gezn
	hr4NmMcYQ3edavH7IHaeo3LQQWl2Y7+kJqsJCxm0k9KbtG6ORJdbKrKaKsQL6wx+q6M3LS
	1FjAFVBx7N1xMVnLUO8AKeYeuqkflDI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=CCbQV1vF;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 2B7CE202E3
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 11:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795951671;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=FTzDnOWxt4Dj5tfMa6EIoeeS3LWyF/E5pKaSSye7lHE=;
	b=CCbQV1vFNPnkEI8zNnn/7aTEJhcF8SkAiYS1w/y2zJwlozbvI4zvPidpmf7neUDjicwmD0
	Px7LtSPmO9JBbcr7fCYK+mYSBEHLlPu6NeUs1nk2ed9fl1f+nRCdjD3ur3Op5XrK8V3Q5U
	3ffHMFmy1aD4wHVyLez3f9fohJh8Z1c=
From: Sven Eckelmann <sven@narfation.org>
Subject: [PATCH batadv 0/2] batman-adv: disable bottom halves only once per
 hash walk
Date: Sun, 29 Nov 2026 12:27:33 +0100
Message-Id: <20261129-hash-walk-bh-v1-0-5a54cffac7f9@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIACUMDGsC/yWMQQrCMBAAv1L23IUkUIv9ivSwSTZmrVTJtlUo/
 btRjzMws4NyEVYYmh0Kb6LymCvYtoGQab4ySqwMzriTte6MmTTji+4T+ozJ9Ml0IfadNVCTZ+E
 k79/uAp4WihuMf6+rv3FYvi84jg+aGwzBeAAAAA==
X-Change-ID: 20261129-hash-walk-bh-f07f05cd7510
To: b.a.t.m.a.n@lists.open-mesh.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1983; i=sven@narfation.org;
 h=from:subject:message-id; bh=evAKZOUaxzJJmkH0RYM6ji+jxTc8LNpt+Run1z6Onnw=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNk8POohJ3QYXfr27HidWXuYw764QcXK15xFz1nXe3Oo7
 Ym98f86SlkYxLgYZMUUWfZcyT+/mf2t/OdpH4/CzGFlAhnCwMUpABNpaGf4H1roHxf0/kWzVe9a
 qwsbmuU19JPYrOzVA00CM8RL3jv0MfxiDl6ydo0Xq/U2seUnLDh2zElN1K1f+FbVh29OYkTZ9lA
 OAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: F5GRHKTBZQQFIAIHVZIDJVQGOBB46Y55
X-Message-ID-Hash: F5GRHKTBZQQFIAIHVZIDJVQGOBB46Y55
X-MailFrom: sven@narfation.org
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/F5GRHKTBZQQFIAIHVZIDJVQGOBB46Y55/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions which walk over a complete hash take the lock of each bucket
with spin_lock_bh(). Each spin_unlock_bh() enables the bottom halves again
and processes the pending softirqs in the context of the caller. With a lot
of pending softirq work, a walk over the 1024 buckets of a hash can
therefore process softirqs up to 1024 times:

 batadv_tt_purge()
 \-batadv_tt_local_purge()
   |-spin_lock_bh()
   |-spin_unlock_bh()
   | \-do_softirq()
   |   \-net_rx_action()
   |     Receives packets for up to 2 ms.
   |-spin_lock_bh()
   |-spin_unlock_bh()
   | \-do_softirq()
   |   \-net_rx_action()
   ...

The worker is then mostly busy with the softirqs and not with its own work.
The other work items of bat_events have to wait for it. syzkaller reported
workqueue lockups with such a worker as the busy task on the CPU.

The bottom halves are disabled now before the hash iterator starts and only
enabled again after the iterator stopped.

The batadv_purge_orig_ref() was split into an extra patch because it is a
rather heavy work and I wonder whether it might be better to use an
cond_resched() every 64 buckets like Ömer Mete Kaya originally proposed.
Have to think a little bit more about it.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
Sven Eckelmann (2):
      batman-adv: disable bottom halves only once per hash walk
      batman-adv: limit softirq processing in originator purge

 net/batman-adv/bat_iv_ogm.c            |  8 ++++--
 net/batman-adv/bridge_loop_avoidance.c |  8 ++++--
 net/batman-adv/distributed-arp-table.c |  8 ++++--
 net/batman-adv/originator.c            | 48 +++++++++++++++++++++++++++++-----
 net/batman-adv/translation-table.c     | 43 +++++++++++++++++++++---------
 5 files changed, 91 insertions(+), 24 deletions(-)
---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261129-hash-walk-bh-f07f05cd7510

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

