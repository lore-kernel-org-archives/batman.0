Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE08D606A329
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 18:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=FSTYmPo5
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 6FCF48016D
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 19:40:40 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797187240;
 b=kTeACBW6IrDLg85dOka4YrHwBm77C/kv2XZWR+nZPjXcgE64zKV8GUm4gk59cIfxv37wJ
 GutBjE3kepPVQRN3QMypkyT5g+vyUow8axdu+DhVfu9cRJNalkqYsZkmWUO/j3tbYxzKOEH
 +c3LAvjdzCoXmzueATEx+ClD+IJj1VI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797187240; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=noVsYEp9QW+OpTpYbiRoVb0H2sn9kCfCQfr9ICUam7E=;
 b=r6KPY9CwjsAV6hAXUdQvmyZZcLdMn6q6QV7Y34d5S9gf56KCybPmo/yB7VpLVcW4ZpJN8
 O3c2ENlMBeHjY9GBnR74Gv3n3ggQ/lEEm1Fb9Dgnd9ks4ULh7TUKUKMjkz8zdGbTr9KIjvy
 E/1W3J2IancIC3z9D2xbZ5AQtK/QfnI=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 3302381F64
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 13 Dec 2026 19:40:14 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797187225;
	b=IG0PUEMo2Dm7ZsyzDuCPHDgShF2DttAAeGehqgUxM25IWHgMcJEV7Kn/C5fUq9Fpug34O/
	Cp1ZLc+cE2ivIO6KKIic3mS5ExulxoWd5KCqH4mfZsAKr+fgtqQyV7UZ3aDFa4k1okgkdb
	OFpOfk4sknv7u2KbCkHW944dMQKpQSA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797187225;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=noVsYEp9QW+OpTpYbiRoVb0H2sn9kCfCQfr9ICUam7E=;
	b=ILWVEYDqy3edy7oRllFZgWPU4REsyapDRiJbzP+duk6rJFn0Jf0P5WBIxfIeSJfes/qiA1
	CXh12qUGQpkpbxHkzxR7wXwvCmf6eIeI9PVgTRW6yiJ8Bjl4M+4617L34sjURRz/lCg6WX
	/riOTki99yWjul6u4iNYWpRoppsBZWk=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=FSTYmPo5;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 6A3D21FFB5;
	Sun, 13 Dec 2026 18:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797187213;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=noVsYEp9QW+OpTpYbiRoVb0H2sn9kCfCQfr9ICUam7E=;
	b=FSTYmPo5+sF5HOcAT7uv0aOWS92UIWnTPE85uQ2LFf2TEq8KHbRoNdCz9q48x+3XXWZDHo
	ZXQBLdiLdFEVxEYFWYlNu4BCVXd0EEsUQpQns39kt7NzQ+utRnd3shZBcYGLT/ixCMTWeP
	PVh60jocrREm8VNzihAaMM+X19EYZJc=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 13 Dec 2026 19:40:09 +0100
Subject: [PATCH batadv] batman-adv: bat_iv: document NULL return of direct
 router lookup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-kdoc-bat_iv-null-return-v1-1-884c5fe7c7ba@narfation.org>
X-B4-Tracking: v=1; b=H4sIAIjmHmsC/yWM2wrCMBAFf6XsswsmbaX4KyKSZre6WlLZXBBK/
 71RH+dwZlaIrMIRzs0KykWiLKGCOTTgHy7cGYUqgz3ak7GmxRctHkeXblIw5HlG5ZQ1YN+Ztvc
 DMU0DVPutPMnnV75A/TsqcP3vMY9P9umbhW3bASqbJ+GDAAAA
X-Change-ID: 20261213-kdoc-bat_iv-null-return-54135c8dedf8
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1462; i=sven@narfation.org;
 h=from:subject:message-id; bh=4uHJCkxIeHSuNNFfk1RlF1KZMRcAocf+JA7p1FovPww=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlyzzofZqo90TnXY37i9JpetdcCC4/GH7GfvUW588UNj
 dOsGldXd5SyMIhxMciKKbLsuZJ/fjP7W/nP0z4ehZnDygQyhIGLUwAmwibOyHDu/YW9LFvW5kR9
 UAz9XNK8drrYRk7OaRd+Kvzl2OfeoFDH8M9aounA45D7Hj/eckbw1CX9+OnWs+S+YOtUqYXzWI8
 xMvIBAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: SGAMZU4GBZOE3DB37XTRF2MLHZN6NO5P
X-Message-ID-Hash: SGAMZU4GBZOE3DB37XTRF2MLHZN6NO5P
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/SGAMZU4GBZOE3DB37XTRF2MLHZN6NO5P/>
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

batadv_orig_to_direct_router() returns NULL when the originator is not
known or when it has no router for the outgoing interface. The
kernel-doc of the return value doesn't mention this case.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-1f31c7a2-6fe0-45b4-a72c-507becad6e57
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 98e0e760..1ca220a5 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -1490,8 +1490,9 @@ batadv_iv_ogm_update_seqnos(const struct ethhdr *ethhdr,
  * @if_outgoing: the interface where the OGM should be sent to
  *
  * Return: A neighbor node which is the best router towards the given originator
- * address. Bonding candidates are ignored.
- * The returned object has an increased refcounter.
+ * address or %NULL if the originator or a router towards it is unknown.
+ * Bonding candidates are ignored. The returned object has an increased
+ * refcounter.
  */
 static struct batadv_neigh_node * __must_check
 batadv_orig_to_direct_router(struct batadv_priv *bat_priv, const u8 *orig_addr,

---
base-commit: 6a488f022b51ae30cbe6bf8ed7dc3e9bf9f7f314
change-id: 20261213-kdoc-bat_iv-null-return-54135c8dedf8

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

