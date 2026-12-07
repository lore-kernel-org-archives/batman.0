Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F65606A31C
	for <batman@archiver.kernel.org>; Mon,  7 Dec 2026 20:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=nFSRXXTR
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id CA2F8801AC
	for <batman@archiver.kernel.org>; Mon, 07 Dec 2026 21:11:48 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796674308;
 b=fNTgs8/ovIAFmeM+eNuVRuv7eJVzyoiKgH9TjmtvgtP8uTcF29lnCPrcVW7zyEi/vDCCW
 GlIX4ij9CUCDzocP04qaX3G7fhsg5ywJFTfRXQ8FpEzqRK7KM9TPmyzkaBNd17lNsOrpg+s
 CQGeL1kk8EqnKPAQ1yDG4L6TFOVVehA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796674308; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=g5Tbo6H41KiuKczTrVLkCqzHS//g7TmU9zrCYSiS9QY=;
 b=yQNz/LicjDd1ddsBWXZ97Zqb6yfUG1xRhPUeQZFv7hC2ZcHBKqggG7wMo4P+7xOwNTGdW
 BpexmLscu9/5XDNuqTaCBji2Bg8zXpCpzHTDXMFIufiQHvhFdWnqI+orEWSGg9eLwxnAdBy
 TgSAwZrr3XBU/vAM8fpapNZPPW6augo=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 78905842DB
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 07 Dec 2026 21:08:45 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796674125;
	b=04k+1Vyf7y9j3Qs3LfQ5FHpZnXs4eyl0lkVb9sMfKhu9ug6aEVsawNHMsEPJ0fqGmW7hKS
	FC+0IPX74qa3i5XJgj/fl7arxz2ixZUFe4TYOINzJEzS7jOK9bWhqG9VwtGZOYKrQHJ6BM
	u9dBMqunqQyp2jhqbwH9ybiKbXGBXGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796674125;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g5Tbo6H41KiuKczTrVLkCqzHS//g7TmU9zrCYSiS9QY=;
	b=ZfeXrUlqFk9PtK7vnjR0NFimeJNqZssBVS064uuqNaMj8/kil3uUS0a/nN298zejM7bw1x
	ttRUKciaW6YjKTF6NQYi2vICnIhM/8tVRRtYBN73LgkUxy7D5QKNuyKF+LeWSn12of7mbv
	705IrvvG0DOyTk0AZiCdJzhbFTjYpmI=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=nFSRXXTR;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 3D9E51FD15;
	Mon, 07 Dec 2026 20:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796674125;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g5Tbo6H41KiuKczTrVLkCqzHS//g7TmU9zrCYSiS9QY=;
	b=nFSRXXTRv3lfkg9BLZoy53qUVHgQTg2BO0H36elg/Y9xz5+YdvnIWJ0E5cAVk4vYtv0pkW
	8/r5ljCV9TZIgpnbtVR3olaAp1YEgo8+qVDTL11kp8bR1g2ls6Zd/BnweN4RMgcZEygZAM
	9t0lcA0raIIBVLThBwG1zzd4jfEp6A0=
From: Sven Eckelmann <sven@narfation.org>
Date: Mon, 07 Dec 2026 21:08:11 +0100
Subject: [PATCH batadv 06/10] batman-adv: tt: fix misplaced colon in
 kernel-doc of dump helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kdoc-highlights-v1-6-e585bfd4d99e@narfation.org>
References: <20261207-kdoc-highlights-v1-0-e585bfd4d99e@narfation.org>
In-Reply-To: <20261207-kdoc-highlights-v1-0-e585bfd4d99e@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1001; i=sven@narfation.org;
 h=from:subject:message-id; bh=KaKGWxcdWWGSz2oYkkyoLdnoAkGDFiutaxKPDzNKCF8=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNniQpap0reubRfjkV6irpxxLoA98Xlb/LpmqVC/+xt+x
 cfonNzTUcrCIMbFICumyLLnSv75zexv5T9P+3gUZg4rE8gQBi5OAZjIIk2G/8kBhxt91P5ErRYz
 uz85+pPVvnb2G9vnFtUs/CR4L9hJZS3D/4SeXTvnBChcZ3iQUONt3uzbvKPqkbxatMHJKav9T6n
 4sgIA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: RCQQBN5QEMXEEZRL2XL7H3Q5VUSTR6P4
X-Message-ID-Hash: RCQQBN5QEMXEEZRL2XL7H3Q5VUSTR6P4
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/RCQQBN5QEMXEEZRL2XL7H3Q5VUSTR6P4/>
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
index 1e50d1feba91..219e9a5682b8 100644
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

