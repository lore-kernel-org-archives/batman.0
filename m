Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CED606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 20:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=BeJ7EahP
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id BED9480CDA
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 21:50:04 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795899004;
 b=eXJ9toSFiWVFWwiEgczIg7AEcAXyuV0Q4jU7iv0IrQ7Y+DtqWKrU1i6G4SzQ8mYzPI9Sk
 TDgcFg68GVqV6X4zELx9rnGJf329UVhniDBNINj1woRp7Hp+/lWCpbvKSpkWHE9NQvhyey3
 /nzCBGMUTwCWP0kLvqODPNFiTgzzV/U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795899004; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Pn1TBRApPD/d+pQQLd/AOWMmBKdQDcM7AW9sJCxc1PU=;
 b=Os3C9FEK1ThP1ZoTXsSCPHJiHzNNBmPbRfL2wvWiFr8/n/BZzJ4kv21wbbnhFwyTr4IA+
 oOB/EkQMjvpixdJSDNgWCiN+YhwttaKtzRUTKpc5Nb+flY7rRpReeKfKmOufdKwvnfHOGxt
 pfWXWC2bETP+1rSlKQN9ckrgQLt9VS8=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id C042980CDA
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 21:49:56 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795898996;
	b=IDvq6M503OF6xTsSiI/7oZpt3dprs0RGriPh6TCcofUKr/noHUGwF9dRw8/R/Ti9r6jWUk
	6nQb3J33A3kSqYUAKvyYpU2FGeeOXjCL3/mQ7c34qlXu3tngr3nIrW5/OTiRfFMFoKhMId
	ALhJlwiO2d02hLRgZfAenNS5a0xBbXA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795898996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=Pn1TBRApPD/d+pQQLd/AOWMmBKdQDcM7AW9sJCxc1PU=;
	b=hfp94ahJR6qOt9EtdnvBqm0FAQWcuNlz9us6iIx26TIIRmQp/55so1+IZAENdjliq9ZNX5
	H+P+DWbqOo980y5DAvg0RiPcH39QfueTA7SeqH/Li5TpYkwLCb7kRrMCiQTG+fA5QMpbg5
	DMmqw24mKO8scbAeA8PhME7vN6NsgoI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=BeJ7EahP;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id E651720277;
	Sat, 28 Nov 2026 20:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795898996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Pn1TBRApPD/d+pQQLd/AOWMmBKdQDcM7AW9sJCxc1PU=;
	b=BeJ7EahPu5Wao77sJRZIubau/tmV6yEljv6m+q8YDPtKeTUk3EeeOrDzM+qX65qTLltLVF
	A5DywC+9kUNCuCNORzRfIpizqt8TYWgbeBlUCGMbGce7Y0gtwuM5EkSaQerH65hNyHa16h
	HBsD4ook30dGL/YRMQ7fGNy6VqnCD0o=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 21:49:53 +0100
Subject: [PATCH batadv] batman-adv: tvlv: don't send unicast TVLV with
 truncated length
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-limit-tvlv_unicast_send-v1-1-4e6f4c8e923e@narfation.org>
X-B4-Tracking: v=1; b=H4sIAHA+C2sC/yWM0QrCMAwAf2Xk2cJaxqb+ishI20wjs0qTFWHs3
 63z8Q7uVhDKTALnZoVMhYVfqYI9NBDumG5kOFYG17reWnc0Mz9ZjZa5jEvigKKjUIrm5PsuDBg
 mahFq/c408Wc/X8CjYixw/XtZ/IOC/rawbV9DY++ygwAAAA==
X-Change-ID: 20261128-limit-tvlv_unicast_send-9b64c7acfe0a
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2063; i=sven@narfation.org;
 h=from:subject:message-id; bh=x6n6sb4tdnarntZUicJLvsm2yjUx1kqkbnie0Gvek+A=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNncdkWnt/BNNbsmz39kTm5Y5laT5zdXtL25rlGwTOJMU
 WhpZGxERykLgxgXg6yYIsueK/nnN7O/lf887eNRmDmsTCBDGLg4BWAiz+cy/HfYwZPjK7SR513U
 lMwHW2RfeW+XO74q+kzJr5/2IRf0cjMY/nDq6v08dNGLp/r22ewXbrmrJt91Vd3QxPLdNMTNbBV
 7LjcA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: UKFGQWNC53NSG5IROMZOTK6VFFNIWFJT
X-Message-ID-Hash: UKFGQWNC53NSG5IROMZOTK6VFFNIWFJT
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/UKFGQWNC53NSG5IROMZOTK6VFFNIWFJT/>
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

The tvlv_len of a unicast TVLV packet covers the TVLV header and the TVLV
content. It is only 16 bit wide. batadv_tvlv_unicast_send() stores the sum
of both in it without a check. A content of more than 65531 bytes results
in a packet with a truncated tvlv_len.

The callers are expected to limit the content to a valid size. But a packet
which can't be parsed by the receiver must never be sent. Drop it in
batadv_tvlv_unicast_send() when a caller missed this limit.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030135105.2555887-1-sw%40simonwunderlich.de?part=14
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/tvlv.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index aa8dbaa5..f6cb4c88 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -729,6 +729,9 @@ void batadv_tvlv_handler_unregister(struct batadv_priv *bat_priv,
  * @version: tvlv version
  * @tvlv_value: tvlv content
  * @tvlv_value_len: tvlv content length
+ *
+ * The packet is not sent when the tvlv header and the tvlv content don't fit
+ * in the 16 bit tvlv_len of the unicast tvlv packet.
  */
 void batadv_tvlv_unicast_send(struct batadv_priv *bat_priv, const u8 *src,
 			      const u8 *dst, u8 type, u8 version,
@@ -742,12 +745,14 @@ void batadv_tvlv_unicast_send(struct batadv_priv *bat_priv, const u8 *src,
 	unsigned int tvlv_len;
 	struct sk_buff *skb;
 
+	tvlv_len = sizeof(*tvlv_hdr) + tvlv_value_len;
+	if (tvlv_len > U16_MAX)
+		return;
+
 	orig_node = batadv_orig_hash_find(bat_priv, dst);
 	if (!orig_node)
 		return;
 
-	tvlv_len = sizeof(*tvlv_hdr) + tvlv_value_len;
-
 	skb = netdev_alloc_skb_ip_align(NULL, ETH_HLEN + hdr_len + tvlv_len);
 	if (!skb)
 		goto out;

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261128-limit-tvlv_unicast_send-9b64c7acfe0a

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

