Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C509F606A321
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=NmAW498+
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 48AFA85CFF
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:48:07 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575687;
 b=08dnqjBMG9Hz0xxL0QJoBxJvYcxp6lpVyUdHDMypxcISoDaw2GHwbsOS6boW0eNqpUG3P
 a0ezIDPibTDkcoidSKJzbeamRQ2Q9y1Zy4nkK6ZiiqB3rHCY8iedcCk92Y1kiRCY9j+Rrw7
 JkIXFK+loTM1M/TrG+VcuNM5G43iY0M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575687; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=DsBId3V/+Pj2kfGv/BchrIl3Qhet3AYcIW9FQQfjXVI=;
 b=LtJDcpM1a70F28ep5b5UvO9i3da00Dpq/0XkVl2TJeFafGll4vrpQvtCeHqUBo1q/S5C6
 CthEKNNeuqtP4qvguRtzdlc/AbNv//3zCq8T/eHwdsventPtOV4chypAGShmgPK8rlHg/Od
 rRiVnSsHIUVBrlIpkkjfOJ8UUuRulhY=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 3B2C48090B
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:40:06 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575216;
	b=L3MepdcKeS5o+1W2AqCeQYRslOQd2X/LpooMSMFZsSpOv3RfGtfp52TdjRe4Jd+AwvO1Xv
	uFJbIR0vIsN87317yFCLMS1CKykn86DPWlRG2FpoJU0OMSHaNQu52CoEcxTLnu4RZ2fJWe
	MS2FKiXG5HpZ+qrT5UVy4CawHBOGUUI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575216;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DsBId3V/+Pj2kfGv/BchrIl3Qhet3AYcIW9FQQfjXVI=;
	b=sdUPsYqAiKx8ikzW9Ng/OV/mkPAUO/AkoFA4iIQWiQnHIeT/9sa7aVmPWEcSNfOCyzximi
	PiNWQFgG5xadbHnkWoOGEDH1nFvPyBY9dWoHHjvw1BDtiwYHiPPNqlCPGGufpcADgRZcEC
	Km3Z3jmzCs/slVrnYE1PSOHp4ZX2KT8=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=NmAW498+;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fA272FFF8092F7DFc00a5AA0EB.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id E6B06FA2F0;
	Sun, 06 Dec 2026 17:40:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DsBId3V/+Pj2kfGv/BchrIl3Qhet3AYcIW9FQQfjXVI=;
	b=NmAW498+j7g+GOL95o9o+NPLfUmeo9zLOq/5ID1LMjrR+sQFIOHE5on9MhPhL6tAT4V8z1
	/nmU1FrnBGlPO58RDPk98c2WhHi1dHhRwDOvOGY4HttJROGoY3TYetK3GsGVJTEMdKlO5a
	2InE8/af+Lv+NJgZn5hWztd6P42wDPV4S04DmSpiMHtCJfnzME55ue7XsVEelUDhC0fSSX
	SXGik/8onStHIBaLaNkjV6soSqBSDzkpSU4xOYMgpoWvLIBeLMqTTkAXaWPj5tn23Ccv4+
	G4+zuaoCUonGTTPdQT7zcnvd3uEDa0VRsSE+6URsvxfLMtvqzXNKG3wGvOJ1jg==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 12/15] batman-adv: tt: mention purge of pending
 clients as concurrent removal
Date: Sun,  6 Dec 2026 17:39:51 +0100
Message-ID: <20261206163954.1957972-13-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: SIUDHL56X76URODQCCVS4IPLL2VEQBKY
X-Message-ID-Hash: SIUDHL56X76URODQCCVS4IPLL2VEQBKY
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/SIUDHL56X76URODQCCVS4IPLL2VEQBKY/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sven Eckelmann <sven@narfation.org>

The kernel-doc of batadv_tt_local_remove_entry() only names
batadv_tt_local_commit_change() as concurrent context which can remove
the entry. But batadv_tt_local_purge_pending_clients() removes
BATADV_TT_CLIENT_PENDING entries too. It is called by
batadv_tt_local_resize_to_mtu() under the commit_lock. This lock is not
taken by batadv_tt_local_remove_entry().

Both removals are only kept away by the hash bucket list_lock and the
flags_lock of the entry. Mention batadv_tt_local_purge_pending_clients()
in the kernel-doc as well.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-2-sw%40simonwunderlich.de?part=13
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 252ca1306873..e2275edaa40a 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1946,8 +1946,9 @@ batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
  *
  * All checks and modifications happen under the hash bucket list_lock and the
  * flags_lock of the entry. This prevents a concurrent
- * batadv_tt_local_commit_change() from removing the entry and
- * batadv_tt_local_refresh() from modifying it after it was checked.
+ * batadv_tt_local_commit_change() or batadv_tt_local_purge_pending_clients()
+ * from removing the entry and batadv_tt_local_refresh() from modifying it after
+ * it was checked.
  */
 static void
 batadv_tt_local_remove_entry(struct batadv_priv *bat_priv,
-- 
2.47.3

