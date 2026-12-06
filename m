Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22674606A330
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=KzE5OgA2
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 9BD5A84936
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:41:08 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575268;
 b=TEaf7RN9AvAxtTl8qaI/AZvvNtryIk7EaP5irPq+uBkQgOViJ/NCkftC7r6Ccqw0frHed
 i6wO95uQnB60D8Ng6Q6/3ItNFE7Otr1v9aAKEzQKKDFIS6YNLTJWwAacZ+xY0XNMcuyipD6
 8hhLWE62z3zLZSKLFja4irh+M9GTY0M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575268; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=sOqxX0Bmq7S4NYfzI91HLGvVoZHH+aMhInPLkysMLCs=;
 b=H9+s7O1T0aj28m8M1UGCrIp2lkEVbiee3VsCdeXyR55YuXXVtCPBRn1Ce6o4FVextlROw
 UPAZfkzHUiA6KuikFBMzQkKALyLAkZKRWahnAoa7E9cL82CRiqhIymKCkAug9N6PO6KfNBu
 2wJva56UFeSU9q/9N4/FuBKUfj7i5Sg=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de
 [IPv6:2a01:4f8:c17:e8c0::1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 6776D84459
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:40:03 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575203;
	b=bOpKGeQYkuyntY54Z0BVmXUhFx+SW38XBZSFGpsCpZnSReSd4SEyVojOrqH8oR/WkgY+hH
	1Fihd7NqK4gobl2Yae/DW1JIelw2DbcRmkAcJKXNy1tLPZrbu0ZiRBTjzwGvfWPyusKiKH
	yvux94U4/REp79ptSHPjm25KZ9R3atE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sOqxX0Bmq7S4NYfzI91HLGvVoZHH+aMhInPLkysMLCs=;
	b=RQyebHQY94et81DFT3xxGUp9T9qJh/24jhyrqbl9b6HjIq7TcSS3/+22/NF3hmbn7PA/Y5
	b2M9LAudehTfyYjXbdyCrbIXn6VYXguoCTRrt3nZDZDhzVTqM9qhgPr/6veoOABhRr8vkG
	t8wgp5aYP5fAjBsedcYf9zIXi/MknuI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=KzE5OgA2;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 2a01:4f8:c17:e8c0::1 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fA272FFf8092F7dFC00a5Aa0Eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id CD089FA273;
	Sun, 06 Dec 2026 17:40:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sOqxX0Bmq7S4NYfzI91HLGvVoZHH+aMhInPLkysMLCs=;
	b=KzE5OgA2AfIck3bxAABCo2qQJxF6B3ONwlb1ujwKYgQ0T5tuxwGkDOePCGCUVwiqiQAyYY
	OFC2VlHMdj/wcl1Wpqdtz6lKDc+Zw+wT42gVMmJcQG6YGSXYol8NehZU+qOng33+vTzfUM
	pniaWBBGw/hTfeo0RxsZJICNeo1HoYA/9vBoAwXTNKmMaQGixD/XWL2WXnJLyxsx8je5Rn
	cK1hlYtvjLT48smb7oI48O5g93VZDo2K2arAlZgLgMDlOX/egs5AmE5K14rTAD9FP5p/lS
	KHRVaoPhpXuFs5sC1do1I7pFN0Ef1QaYqBHxOCFH/5EZAuslFd8lgukHmnN0rA==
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
Subject: [PATCH net-next 08/15] batman-adv: bat_v: don't compare throughput of
 neighbors by subtraction
Date: Sun,  6 Dec 2026 17:39:47 +0100
Message-ID: <20261206163954.1957972-9-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: B423KHUN7XBFHOTV33KULR7ZIAZVVKVX
X-Message-ID-Hash: B423KHUN7XBFHOTV33KULR7ZIAZVVKVX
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/B423KHUN7XBFHOTV33KULR7ZIAZVVKVX/>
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

batadv_v_neigh_cmp() returns the difference of two u32 throughput values as
int. A difference of more than INT_MAX changes the sign of the result:

  throughput1 = 3000000000, throughput2 = 0
  3000000000 - 0 = 3000000000 -> (int)-1294967296

The neighbor with the lower throughput is then seen as the better one by
batadv_find_best_neighbor() and batadv_transtable_best_orig().

Compare the two values instead of subtracting them. The callers only
check the sign of the result.

Fixes: 9786906022eb ("batman-adv: B.A.T.M.A.N. V - implement neighbor comparison API calls")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260831135117.574836-1-sw%40simonwunderlich.de?part=3
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/bat_v.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 8de71a2c220c..c3e4b7468bec 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -499,6 +499,8 @@ static int batadv_v_neigh_cmp(struct batadv_neigh_node *neigh1,
 {
 	struct batadv_neigh_ifinfo *ifinfo1;
 	struct batadv_neigh_ifinfo *ifinfo2;
+	u32 throughput1;
+	u32 throughput2;
 	int ret = 0;
 
 	ifinfo1 = batadv_neigh_ifinfo_get(neigh1, if_outgoing1);
@@ -509,7 +511,13 @@ static int batadv_v_neigh_cmp(struct batadv_neigh_node *neigh1,
 	if (!ifinfo2)
 		goto err_ifinfo2;
 
-	ret = ifinfo1->bat_v.throughput - ifinfo2->bat_v.throughput;
+	throughput1 = ifinfo1->bat_v.throughput;
+	throughput2 = ifinfo2->bat_v.throughput;
+
+	if (throughput1 > throughput2)
+		ret = 1;
+	else if (throughput1 < throughput2)
+		ret = -1;
 
 	batadv_neigh_ifinfo_put(ifinfo2);
 err_ifinfo2:
-- 
2.47.3

