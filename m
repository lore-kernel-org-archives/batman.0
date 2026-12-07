Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D055606A32D
	for <batman@archiver.kernel.org>; Mon,  7 Dec 2026 20:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=IsxocPpu
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 4094C81EE0
	for <batman@archiver.kernel.org>; Mon, 07 Dec 2026 21:12:59 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796674379;
 b=k3i7apmzbzAp6Cuv5HAH8es6UCC83MfcVZBP3WGG5zC4TYAQWdoaTk+rvZc/67wfWOMMs
 HVNipoLMXQg4bvOJvFfIaPrtVIxUer2WexYQpLd6QRTuOzMrtsXcNqePCP+FUSHMg2k7ytX
 riD5u9zz1lcfdA3DsHWPNvt/B28/HTI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796674379; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=F8LxPyXiI08yLnkjpu6PfCUSw4Q6CFsCsZACGiD10No=;
 b=TE1+51x28I6QKTo9dR9APMpB7AqrO/IlXilklbnDpnN1MLpIbHjrJpZHkQbYnRT2Pg8ao
 Fr3vy3E/fOCnYX+U9yXXgjdWQWMQPvdW3/z1FPvigM/lauwqJFFCZ9yeB+S+2AbrBJPSB3E
 EiB3Ms+nSEWDBr+zD9juebpCesuwqt4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 7DA0984395
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 07 Dec 2026 21:08:49 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796674129;
	b=bS342vaqCVBNYOdJBuAwCLvTWzyZqMOl0kG9AqVrBEWkArSvQnFhLrN+304o1P02nOHrn2
	oKsBphvogpp77ijWWLz5NTQ868Ex1w8Xw2LA4LRZOk6sEDgusmvTeMAxUyc7L8MVR3jcXk
	xctk+awJu9z6M/SCe4c9CU50xSKKD0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796674129;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F8LxPyXiI08yLnkjpu6PfCUSw4Q6CFsCsZACGiD10No=;
	b=b8djElrJl1Slwa8mObZIUga2Nln1HuDJlE0u9CTRrsPn2Fs/+tHSe1fwIQtXud1IgqnV9M
	cNQ0fCg5KtMXeFJ3tYgpM0uExtf75Ncj1W7RuLeNTdKBGq+LmfHOEA2ComfiVDYuy/RIno
	vAMvApyiDlcz47rtbicLItZvxTLJquI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=IsxocPpu;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 3F3081FD15;
	Mon, 07 Dec 2026 20:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796674129;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F8LxPyXiI08yLnkjpu6PfCUSw4Q6CFsCsZACGiD10No=;
	b=IsxocPpuJ2SOa6e/TGqVbG1fGmot74MxONOMMTu1HDMQo+GnD2/elZrp+bDP1JRsn7xnqH
	Ubz9lj6ft6Gtkgc6yZ3qkGvJwhiIsGwwDpoArwbHGsl0qpFT0BJblOO91d7u0xf+oxyRlx
	wH7JFrig3b2rUf25/SsjzR7VUfqFs8w=
From: Sven Eckelmann <sven@narfation.org>
Date: Mon, 07 Dec 2026 21:08:13 +0100
Subject: [PATCH batadv 08/10] batman-adv: mcast: don't use kernel-doc
 marker for normal comments
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kdoc-highlights-v1-8-e585bfd4d99e@narfation.org>
References: <20261207-kdoc-highlights-v1-0-e585bfd4d99e@narfation.org>
In-Reply-To: <20261207-kdoc-highlights-v1-0-e585bfd4d99e@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1632; i=sven@narfation.org;
 h=from:subject:message-id; bh=40FDnLhzTiXkIQgHVzXXnliSx2jaKMdlDr2sbWTYqrg=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNniQlYXb8up7L9Wmz/xsZ7mG9dz3LcrJAKvPRXm/Pqn9
 f6SA0ucOkpZGMS4GGTFFFn2XMk/v5n9rfznaR+PwsxhZQIZwsDFKQATmZjAyHA5osBpg/VRedcV
 LJmGjzcEJQtlzGa/fGCJlF6X9EFnnRmMDO1tcqdjdGyNv+6+q//+c9+jL5K3U7/fE3lQdWzecvH
 XuxgA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 5KW55Q7XKBB3VIR64AFPEYZFQCM72ZE6
X-Message-ID-Hash: 5KW55Q7XKBB3VIR64AFPEYZFQCM72ZE6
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/5KW55Q7XKBB3VIR64AFPEYZFQCM72ZE6/>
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

