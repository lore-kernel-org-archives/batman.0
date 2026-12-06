Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6655D606A32F
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=noLj+ewP
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id D838D84AE4
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:41:38 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575298;
 b=py0JvQx9bASg3v/MxkKvRViTF23c1/qGL4oPTs6V7fzGLSthq9E+CKLhLRvkvZy+fDsi/
 6AUsK7jW+937tE1mFabMwUKBxk57AgQqQS+7VtFUQCBiYiaiqSFDkwrqFHJg4oNcW/AEjbp
 jU7jLIOwj6TfV6Yr6PbT6PsRm97iAJs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575298; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=18+tolxMO3QH58Ghi8qWWDgMAOTXevru0bvRddZAi/w=;
 b=isaK5hhK0TRmv7rx7J20Vt8mLPlbRjxYQtkVOoIqrQA9AhDRMDgt1tdWjMFVy20yHtoQa
 GyeH6Tz/8yAGOFO6AS164068bUKrd5aFko53LQ3tjCV+kmEhjCSQnMHpZTQl63pAJ0wWFLS
 /uueJTF6I48iaX3ulI03Rihc/3x0p2U=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de
 [IPv6:2a01:4f8:c17:e8c0::1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id CD3E584330
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:40:03 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575203;
	b=tzB6utT8MCk9c7LlZsSnEYu9dtoCru5p2TbVAallYkv3hJN3As6G3tB8OeGW55hp3sIRvi
	8NET57sIG/XuVgbuhoRGV/fhRytZoc9CrZzw4amkNtGm0JV52HcBAjbMHbbCF63NWwH3sY
	/he0RcZmcSZia1r2A9t7BkciQ87XuHI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=18+tolxMO3QH58Ghi8qWWDgMAOTXevru0bvRddZAi/w=;
	b=iCrWYWfX/8y+yZVqN1UmMDuh1h+m0jdDfQgsL39b3aIdW72gML6yKDU6CyvJ2t8zH0kHFy
	XlVuGeQYaYspNHUWFn2C9ZKKhVLpL0yQk88ow6wLA/968QltS59oEzczqERtlf3SAb4lX7
	fQ4la08hzkjESxNR5Pc1SJVsyIOVwB4=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=noLj+ewP;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 2a01:4f8:c17:e8c0::1 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300Fa272FfF8092F7DFc00a5aa0Eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 8FDA8FA2ED;
	Sun, 06 Dec 2026 17:40:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=18+tolxMO3QH58Ghi8qWWDgMAOTXevru0bvRddZAi/w=;
	b=noLj+ewPXNSDCI4BNEXFf8MNKEVPJTInmAEyRHTW+39iZMun3Aq0ofS9WDJhoUEMvXs5JD
	wWDcZiO8NdaCgE3aKdyirvyPiaEKoybOLrgltJ9H99cKrByelMujdKmjuITt/RwcdOYum4
	5mFjfS4T6TyCy2P8aJLdNDVFJq0LWLnApSr8r5kcWJlXaCb9flb2fFwTyCF56xOiZLxE0k
	zsvXK1Tods3u8loqgH9dF1bBPk1uOMp5HPo2uqfwDV7Ec+bL/Dse2fUdVDdA6Ao6yF2hZg
	XrprPgk21sxbSPjnjZqsz/ziwWqiHJAttmaxJjbjSQbmhZafCkms5UOn6NeI7A==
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
Subject: [PATCH net-next 09/15] batman-adv: mcast: document rtr want lists in
 want_lists_lock
Date: Sun,  6 Dec 2026 17:39:48 +0100
Message-ID: <20261206163954.1957972-10-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: FP2SNPB2H4CABMHIAY7UE6YZWWTYSBPE
X-Message-ID-Hash: FP2SNPB2H4CABMHIAY7UE6YZWWTYSBPE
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/FP2SNPB2H4CABMHIAY7UE6YZWWTYSBPE/>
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

The kernel-doc for want_lists_lock only mentions the unsnoopables, ipv4
and ipv6 want lists. But batadv_mcast_want_rtr4_update() and
batadv_mcast_want_rtr6_update() also hold this lock when modifying
want_all_rtr4_list and want_all_rtr6_list.

Document the two additional lists protected by this lock.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261111102729.2096241-1-sw%40simonwunderlich.de?part=1
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/types.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index aa678ac8c96f..24c0ac461fe7 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -1344,7 +1344,8 @@ struct batadv_priv_mcast {
 
 	/**
 	 * @want_lists_lock: lock for protecting modifications to mcasts
-	 *  want_all_{unsnoopables,ipv4,ipv6}_list (traversals are rcu-locked)
+	 *  want_all_{unsnoopables,ipv4,ipv6,rtr4,rtr6}_list (traversals are
+	 *  rcu-locked)
 	 */
 	spinlock_t want_lists_lock;
 
-- 
2.47.3

