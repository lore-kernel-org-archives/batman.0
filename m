Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B2E606A31D
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 17:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=jwfCZvhD
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id E450D81431
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 18:04:00 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797181440;
 b=BMii9f0kOHOAxNIGQYcnO57d71D5K5+bswqxXABPurSsqC1yz3ajPKUSa6b39T0ToOBhu
 ilfS+gfL9B8fbz3db1yzY6SxgTUOnUPCsTeKDNvjnaTX6wSZSrEhsC7B8BdErMt1q3MxvGd
 EOqK589Vi2lrj7rW1v7lg9xRXChNaYI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797181440; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=5WP03d7fv9AOurDv1lUHcdJkr9FFgxMSgTYmG7PW+Ck=;
 b=uiiNsmM5ydyjHtMh2tw7K3WFkSy9zCfH5C/MYViRXqOeNZJCQdz2DzpZCyVYrIwf4x0gP
 +TFHdCHNBnrSXb+cDq9dZMBqnBvC8wFKtyROApyjnROw/hhkXVNYqkcJCAAnAnudU1aqckW
 XBMRJRmngSRlCCgJd8UewUrTHji0BAA=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id B5B03808C3
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 13 Dec 2026 18:03:35 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797181425;
	b=xPbFdZLNn/+Sc4xu3HGmX20VvLahDnvpoEYBcZGKbGsx6phxLvr9FJFmvY3GEkozgzFahy
	2lP6Wx8VOH25e8NyPm3CQPsXCvsD2KXHoQ2aphfGifnLI74jXWVkJYLw66deaP8K8nnQz8
	psYZytJa/MoUKnSuybS0seAUDGlp8ZE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797181425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=5WP03d7fv9AOurDv1lUHcdJkr9FFgxMSgTYmG7PW+Ck=;
	b=YKzuQNvjZleUBlQ+3ZJCoUnIJXg3GcgEdsq4WbSpXPiu12Wp2XkbFJJJ1FVMASxJ5Gar0C
	eff1Q9IcLz80Snp/vPPwDquYnai7XloycurFEhiq0HVTgNHmV9kKcplVNLFhkLM2lhOt0A
	wQTHeMchvVZEvzW4J19TspHbOGIAOuA=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=jwfCZvhD;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 0BE411FFB5;
	Sun, 13 Dec 2026 17:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797181415;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5WP03d7fv9AOurDv1lUHcdJkr9FFgxMSgTYmG7PW+Ck=;
	b=jwfCZvhDODz0/uaIez5syvSTADxdZ2e7zrdzIAFVT1HXJWAYgV1u8oir7msYMV5Ew7Yihj
	JE8b2gF5Vjb0cxIDAcojMOSHpNlHI5bG39BUX0pvc6sIoRZxlHom6ohrDvsR1QIogKPtCc
	he18qoAU2weLnY6q5Ic2y1EdpepZj0g=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 13 Dec 2026 18:03:32 +0100
Subject: [PATCH batadv] batman-adv: bat_v: saturate reported throughput
 instead of wrapping
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261213-bat_v-dump-throughput-overflow-v1-1-72bdcdcf2573@narfation.org>
X-B4-Tracking: v=1; b=H4sIAOPPHmsC/yWN2wrCMBAFf6XsswvNihH9FRFJm20T0SZsLgql/
 27Uxxk4c1ZILJ4TnLsVhKtPPiwN1K6D0ZllZvS2MVBPWpHa42DyraItz4jZSSiziyVjqCzTI7x
 QkTkp6g901BpaJApP/v07uEDbGlvh+vepDHce87cO2/YBGvYxyIoAAAA=
X-Change-ID: 20261213-bat_v-dump-throughput-overflow-12a912052766
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2086; i=sven@narfation.org;
 h=from:subject:message-id; bh=2ZhAy50eO7u8u4le7M0uBFAhCM0RK+tkNXDSTHHDs+c=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNly55/UXDy/9vkrjqjsKTKzpX5HSZgzK8hN3WrIZSuty
 LIvXjqjo5SFQYyLQVZMkWXPlfzzm9nfyn+e9vEozBxWJpAhDFycAjCRsycZGY7dUZ6blB7+clPp
 lJLmHZ4XHAw2mRewvL7+rnxl/YNMGRmG//G2eyc1Tiq693zDc/Vr9q6r3gjv8q/k6bu/sXJj1ZP
 Z4WwA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: MO67QGV5HJSNZ77CGR2RORTFUHNOA5UC
X-Message-ID-Hash: MO67QGV5HJSNZ77CGR2RORTFUHNOA5UC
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/MO67QGV5HJSNZ77CGR2RORTFUHNOA5UC/>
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

The B.A.T.M.A.N. V throughput is stored in 100 kbps units as u32. The
neighbor and originator dumps convert it to kbps with a u32 multiplication
by 100. A throughput above U32_MAX / 100 (about 4.29 Tbit/s) wraps around
and a much too small value is reported to userspace. Such a value can be
configured with the throughput override of a hard interface. For example,
42949673 is reported as 4 kbit/s.

Do the multiplication in 64 bit and report U32_MAX for throughputs which
don't fit in the u32 kbps attribute. The routing metric itself is not
affected because it uses the 100 kbps units.

Fixes: f02a478f518e ("batman-adv: add B.A.T.M.A.N. V bat_{orig, neigh}_dump implementations")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-b9d76b41-318c-4857-8d0c-fe83ada78304
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_v.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 291a7a13..3891ac4a 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -168,7 +168,7 @@ batadv_v_neigh_dump_neigh(struct sk_buff *msg, u32 portid, u32 seq,
 	last_seen = READ_ONCE(hardif_neigh->last_seen);
 	last_seen_msecs = jiffies_delta_to_msecs(jiffies - last_seen);
 	throughput = ewma_throughput_read(&hardif_neigh->bat_v.throughput);
-	throughput = throughput * 100;
+	throughput = min_t(u64, (u64)throughput * 100, U32_MAX);
 
 	hdr = genlmsg_put(msg, portid, seq, &batadv_netlink_family, NLM_F_MULTI,
 			  BATADV_CMD_GET_NEIGHBORS);
@@ -312,7 +312,7 @@ batadv_v_orig_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
 	if (!n_ifinfo)
 		return 0;
 
-	throughput = n_ifinfo->bat_v.throughput * 100;
+	throughput = min_t(u64, (u64)n_ifinfo->bat_v.throughput * 100, U32_MAX);
 
 	batadv_neigh_ifinfo_put(n_ifinfo);
 

---
base-commit: 9fe3deb8a78e96bc0a20c0c3bea1976aa5c8cd99
change-id: 20261213-bat_v-dump-throughput-overflow-12a912052766

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

