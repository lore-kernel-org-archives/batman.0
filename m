Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0204606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=zk+G9LQk
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 8AD4382683
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:20:41 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750441;
 b=nlGd0Xci7GQ6Np2APoaJ4CxAe+Z0U+CHH+cjAV0T36PfLpr7pp8SI0LMuNYoyPq00ZKec
 iUSgPJys/y3szSljRBIUfeEiLPWu4HrRlTDJGV54ecSf/Bryiw37l1M0wWOyKo+B8L237zA
 CZTdNxzq8O+YMsgNHqV+aZwrblsTz/w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750441; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=YXGbjMYGakN4V9ctHskHc3qiQM1QAsYRWb1jjw+nTYg=;
 b=bgOFu9bUt1NOeF136ItgG0ktmwMIH7xEvnjKHYHRM08oN0GStsJOBHxhLjHI8RDo8RPUI
 HpZ6n//vHV7w8zgr0y8gdIGoXSyu29t0pf2qro2O9iE34/aIK5USfZrLZRPXi1Jfj7sBPJw
 p6OEl4fRpPn3qfN6dXoJ/isX0lJkxuw=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 42D1A84AA0
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:54 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750274;
	b=M4oRTJLgcJEkldg4cVQkjy4BYqwmy5EFQozBtfnKnNVk90yms2S3Kt75XqlsLCJN0238H/
	I5TSWD7ieqznRKp7n1S3VwsrAyTQJ7KF8kKTtz2d1ZVkiTco3vSWfa2kJJlzYLHzV9U+Lj
	wZgBg7GdzisaYTwZBVmNrGATMjkk2fQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750274;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YXGbjMYGakN4V9ctHskHc3qiQM1QAsYRWb1jjw+nTYg=;
	b=e+KKjSTjvLHOF2h4kSNN2f3yQJ3MiZPJDfzxEkUK4euS2OiUFtARMDY6HULsl3Ra5Sa7tJ
	I7pkO/hyCYJ+o8W7AUcoXhbbcVSA22ZdLmLERQsv1NA2BYA5W63ApTSqu6KP+RqjEl1Zck
	Ewf9MvkMiqCnZVI0oojy8knO/U3PxQw=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=zk+G9LQk;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 06BB4203B7;
	Tue, 08 Dec 2026 17:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750274;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YXGbjMYGakN4V9ctHskHc3qiQM1QAsYRWb1jjw+nTYg=;
	b=zk+G9LQk2dF3ma7/lfG/MLpFUzJostiUy63TnVujVzQvNdQHfm8Dd+4I0FH3lRG/lyErkz
	O9yqjzusAQ4aHG2+kQeJwqoABlhMguy6e4pDYrpvNm4QEkS/XzOFP/VaHsCdc1wg68H93w
	vqWdYy1nsEM/cRdjrICMVsYwI7zmmXY=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:24 +0100
Subject: [PATCH batadv v2 06/11] batman-adv: tt: fix misplaced colon in
 kernel-doc of dump helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-6-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1001; i=sven@narfation.org;
 h=from:subject:message-id; bh=92/UuSAnGBtI5rW+4/ukNMyFo9lp4jltMPr1w4MQpEw=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1kvcau/NeFjFefjgNK2DjAYSnLt2C+5LkGl8+yHi0
 GEehvqIjlIWBjEuBlkxRZY9V/LPb2Z/K/952sejMHNYmUCGMHBxCsBE3AoYGZpnV+4sOukXeD36
 7YL881nyDBw2Ro/mtW07sXJtwbTdzm6MDEt79hszdknEfi/V/psX2yK7RUimXnhRtDbHX4+gLDY
 uDgA=
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 5BXI5V3XLVKRPD5623B3IN7LTK2PHKAT
X-Message-ID-Hash: 5BXI5V3XLVKRPD5623B3IN7LTK2PHKAT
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/5BXI5V3XLVKRPD5623B3IN7LTK2PHKAT/>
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

The @msg parameter of batadv_tt_local_dump_entry() was documented as "@msg
:Netlink message". kernel-doc expects the colon directly after the
parameter name and a space before the description.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 8eeaaa6d9652..6ead48adb9a8 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1670,7 +1670,7 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 
 /**
  * batadv_tt_local_dump_entry() - Dump one TT local entry into a message
- * @msg :Netlink message to dump into
+ * @msg: Netlink message to dump into
  * @portid: Port making netlink request
  * @cb: Control block containing additional options
  * @bat_priv: The bat priv with all the mesh interface information

-- 
2.47.3

