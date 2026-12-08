Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F659606A692
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=r+nps/0/
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 39FE980D7D
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:21:49 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750509;
 b=szK/KfFcL8STjhvrwK8XM9jKcnh+VXrY9KNPKId3l+uL8U8aC5pMhkbPyMUSiHPMEjFok
 S6T+GBX6JftAJUEx/oyaj8YUn7Av7qozX6+73uZrwMXFb3v4eIh4pVtMAj18wENmTfio7Yn
 JIirBC5oz/haZrr3ceXd/tyol1lkFy4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750509; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=F8LxPyXiI08yLnkjpu6PfCUSw4Q6CFsCsZACGiD10No=;
 b=Z8VfOCiyGs5xFSl67rHxy4j/ux/Hw9TdlIAOAiE8usNsvXRGCvEpmMFU1ASINzvWvViAv
 5/p+FgwoGtAOlQgIaH3lqBjCOL1/F/Iq6aAMLSrgKE+EeLjvFRuAXKfcshkPQdJS691iQwy
 W5VcirlTLtPUHDIk1+U9kNyeNMc8VVg=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 2C74C80BE1
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:58 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750278;
	b=AG1ZVVCbdg/H1Nn9KQz9g3Nny63UXw2D/CRfQEs4IJ6miT7WfoVrr6gaACkLbdAtsGiYzH
	dLgp97x/CFoVd1KNgo7OY6rVOpuKCovcRzYPL1SZFsBjIocL/L4Vnd0uBpzlv37hnA8/DY
	F0PvNQXXKwapp1pI4Rr3RAv1BTp80o8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F8LxPyXiI08yLnkjpu6PfCUSw4Q6CFsCsZACGiD10No=;
	b=IY+BQCUE93/K8e1fsfeuBhv5pslwwLDyEGNXRahW09zdcjhGJrpx3dUu2JktB0fb+ioCI0
	RBrYVXepFAb7xSj4a65LAoim5q99pv6fMb8Xm1CVKMl48j5tKCnPsUnaex09EbUtwbpkhC
	qG+9FHlXLb+pOfI+CygbG39nb3p1wRs=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b="r+nps/0/";
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id E0EF8203B7;
	Tue, 08 Dec 2026 17:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F8LxPyXiI08yLnkjpu6PfCUSw4Q6CFsCsZACGiD10No=;
	b=r+nps/0/8lP+EmN810K2/ff5kJLG9D05acqfHlYR9wy6N/UBNTJvdgEri0hCFWPqc7c0lM
	V/ZpRAQksBEHxJgjHSHGwU7PDelMW8TiGWxmht7M30jf3BLJWqayvUeBfMk61YsAGPIIGM
	uTxKrhxLLPsjGMrxDPUVy4hZBMR6NaQ=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:26 +0100
Subject: [PATCH batadv v2 08/11] batman-adv: mcast: don't use kernel-doc
 marker for normal comments
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-8-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1632; i=sven@narfation.org;
 h=from:subject:message-id; bh=40FDnLhzTiXkIQgHVzXXnliSx2jaKMdlDr2sbWTYqrg=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1ktl5mb/qTsdqF2hJSIktd44pXeb05zNfoEW2gkWf
 1ldX1/oKGVhEONikBVTZNlzJf/8Zva38p+nfTwKM4eVCWQIAxenAEzEWYLhfxLXvA2/C5JaNh7K
 VGB4wF5jlZWmH5RyyaKlQ9RUNGbSK4b/zhwT7MsN1t6Z0H9i7+2z4XHB5+QtW0N2Obm8Li//81G
 LHwA=
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: F6T2EJDDXV3LIXKZBZ7LAYBVFRUH2BBE
X-Message-ID-Hash: F6T2EJDDXV3LIXKZBZ7LAYBVFRUH2BBE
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/F6T2EJDDXV3LIXKZBZ7LAYBVFRUH2BBE/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "/**" marker is reserved for kernel-doc comments. Three comments inside
function bodies of the multicast forwarding code used it for normal
comments.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/multicast_forw.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index 3318fdcbbf69..86988c97276c 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -456,14 +456,12 @@ batadv_mcast_forw_push_adjust_padding(struct sk_buff *skb, int *count,
 	if (likely((num_dests_pushed % 2) == (*count % 2)))
 		goto out;
 
-	/**
-	 * estimated even number of destinations, but turned out to be odd
+	/* estimated even number of destinations, but turned out to be odd
 	 * -> remove padding
 	 */
 	if (!(*count % 2) && (num_dests_pushed % 2))
 		batadv_mcast_forw_push_scrape_padding(skb, tvlv_len);
-	/**
-	 * estimated odd number of destinations, but turned out to be even
+	/* estimated odd number of destinations, but turned out to be even
 	 * -> add padding
 	 */
 	else if ((*count % 2) && (!(num_dests_pushed % 2)))
@@ -1065,8 +1063,7 @@ int batadv_mcast_forw_tracker_tvlv_handler(struct batadv_priv *bat_priv,
  */
 unsigned int batadv_mcast_forw_packet_hdrlen(unsigned int num_dests)
 {
-	/**
-	 * If the number of destination entries is even then we need to add
+	/* If the number of destination entries is even then we need to add
 	 * two byte padding to the tracker TVLV.
 	 */
 	int padding = (!(num_dests % 2)) ? 2 : 0;

-- 
2.47.3

