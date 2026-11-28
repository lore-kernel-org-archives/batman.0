Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6495C606A323
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 22:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=jS3SHaat
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id D3D508117F
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 23:15:03 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795904103;
 b=E6a3clZ8CPaJSEnWK4+R35XQk5FUGdQnKgM+CtSlykiiB76c1VRlUsB0fX41kvSwau2zR
 W8+vQjb/oH9g/ZCMcgkqZ79BBVAymIzBhq3ww7LiTmth9ZBrAG4aZ137SQWFTasjtY53IHY
 btW6vPqDjg0SJhNS6dzNvkcAShQMv34=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795904103; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=NGlekja5dCDg00VKrX+WSTotC6hiiw9l93f3ikQYy9M=;
 b=EOBMkTRSyGsVqusWYwasHI/Twf8umNvZTMLtyR/eALTPTqazxwieDiv0otQCjiyX2r9sD
 nekduAoUX3/snQ+QCULZuGU+QQW0ziz7uJVCHelYeOPnt1Yo0pH998hdI9iOXnrygbLWOqS
 xHGXjeY9I8yzZ5xvBL/bxpspYZC81pY=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id B274C82679
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 23:14:45 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795904095;
	b=BJoBZpYY7VIfSUPHO0ZBpd9uBl43yuwRJ70MJyaA4v9QAkYHmnbrRocVgckCqD8fE762dP
	hNQa0KDxqDcsZrOuT/KZAzXOJwWljR+dsv4Y4dLfz1yF0y5plckA6A8dC5+lNXc5QGTz5q
	dp5XDQiKkzt9oF/Tq1TlUMvBLA6QUW0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795904095;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=NGlekja5dCDg00VKrX+WSTotC6hiiw9l93f3ikQYy9M=;
	b=cL6xYkpZYOGbJ6w8v8Ch6T7Y1wwcEJFGXSSheYt7y3LSiwhmGIvaExc+PIcUmk/bGoXcU7
	1iDqTu/NDYdrJoMUUuBQeUSLFtLd2yyssbbmk2hvHz4oqd6F/1TpA25ShCwzF0jlByOS6o
	DAV4VJfmT4ggy7RNWFY4vJS+BgEcEaA=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=jS3SHaat;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 9A40A202E3;
	Sat, 28 Nov 2026 22:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795904084;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=NGlekja5dCDg00VKrX+WSTotC6hiiw9l93f3ikQYy9M=;
	b=jS3SHaatbfDDYZsGlX/FgLIQSmbiIwgieF8eGTQrXahLWEYfdBPvJZEWbwcrFFNFI5RVbv
	Aj/c73UslsD5bS4jToQAyCJNhMNCR4bSNS7EwFh5uKwnSaYRStJw6JOBScX5Z9peqkdLLQ
	K7PFrp7qDBN9PLaNU3fs2v6XKyU+hQk=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 23:14:25 +0100
Subject: [PATCH batadv] batman-adv: bat_v: don't compare throughput of
 neighbors by subtraction
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261128-bat-v-neigh-cmp-overflow-v1-1-0500fc571925@narfation.org>
X-B4-Tracking: v=1; b=H4sIAEBSC2sC/yWMzQ6CMBAGX4Xs2U1sBfx5FeKhlK+wRlvSYjUhv
 LtVjzPJzEoJUZDoUq0UkSVJ8AXUriI7GT+CZShMeq9bpfSJe7NwZg8ZJ7aPmUNGdPfw4oOtW9c
 coc91QyWfI5y8f+uOSmWGTNe/T8/+Brt8v7RtH9KWPkGEAAAA
X-Change-ID: 20261128-bat-v-neigh-cmp-overflow-3c46f57e2945
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1845; i=sven@narfation.org;
 h=from:subject:message-id; bh=XVh7p424hb1yKvM/OUbZ/gavzvGmFNWb+bPN5NOgpHw=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNncQQF3lscmHN79ziv35aZIe3X5bRatJ0/Evjl2Tmfql
 lX7LP5Yd5SyMIhxMciKKbLsuZJ/fjP7W/nP0z4ehZnDygQyhIGLUwAm8nMBw18J7ccS81uTAo9b
 tWlevPDzYtqWIu+9pSfM+NgLazkKK0MY/odINCssEC+tmy0ld1Ap50PN5btx8866RVXybfttMLV
 yOjcA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: RT22YR77O3KJJ4AOB6KD4MUS5LTKJQYR
X-Message-ID-Hash: RT22YR77O3KJJ4AOB6KD4MUS5LTKJQYR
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/RT22YR77O3KJJ4AOB6KD4MUS5LTKJQYR/>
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

batadv_v_neigh_cmp() returns the difference of two u32 throughput values as
int. A difference of more than INT_MAX changes the sign of the result:

  throughput1 = 3000000000, throughput2 = 0
  3000000000 - 0 = 3000000000 -> (int)-1294967296

The neighbor with the lower throughput is then seen as the better one by
batadv_find_best_neighbor() and batadv_transtable_best_orig().

Compare the two values instead of subtracting them. The callers only
check the sign of the result.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260831135117.574836-1-sw%40simonwunderlich.de?part=3
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_v.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 8de71a2c..c3e4b746 100644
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

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261128-bat-v-neigh-cmp-overflow-3c46f57e2945

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

