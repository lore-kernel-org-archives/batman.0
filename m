Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8C4606A6A2
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ApFlihVA
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 4F884806E9
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:47:37 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575657;
 b=Gh5CVKi4MeOVyG5voCgj0U/tOQ0AMg19ykK0sb965sdgVRytyGSqz3MrHMSwVklphZt8z
 w13Dzt5arrOA/iopqXcpW4bodvwnV3x2tJve9XoyAugqgBImW2FzGfLAwuKtLAdTmQHO0Eo
 7UcYU7onhzxJK60DTcvp498iN5na+gI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575657; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=66wEOCG50WWBsn0r82RWSbXbZoZcx1E82UJuiPyT2Rc=;
 b=L5dGFoVeTkuAoCHQhWKBnTmfUY+64fYUuMwRodAxT0XA/gnxL30UhrJUAnEzz94pf8oem
 5dF9GtLGevVCNuyDIq8FHU/gBB7jgA72eYy7lZSPQ+pXureuIOmTOJvlEgFkfsk6k/v0F6J
 MTL+6r2OOfqDuk7ha93wulNECvXfd1A=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 0D45A844F0
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:40:05 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575215;
	b=NJ+3jhMPM9/ar4CaFF++hAXPSBQCoA860bfPdkv7GFa6/I9meWbSWqNjw5jKGo7Er5Eje+
	rQKSiiNqiPwf2fbTPmNysFo1t7Kq0h5BPGLrd9HPPJOjBA5CMV0xzljaxgCCfVpid8ZvkQ
	1XCqfcQ3+Sd7exYEn4HPLaWYHTuIG1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=66wEOCG50WWBsn0r82RWSbXbZoZcx1E82UJuiPyT2Rc=;
	b=YOaH5CrzQgoEqXKdSfnQd/kVbbFwEiasdSj6puWIBHMeSDqqwEh0XQDSv0kTEy+QGeaB0Q
	5xgdkrQL17f6vDqqrMf/K5BC3zSZ8me+vIqtckGVSD6WxOjw80rEPewMke/z/op21ExiWk
	fGiqRtU24ngv0pNt5Ih+u5Gu9Gxa/W0=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=ApFlihVA;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fA272FFf8092F7dFC00a5Aa0Eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 92539FA2EF;
	Sun, 06 Dec 2026 17:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=66wEOCG50WWBsn0r82RWSbXbZoZcx1E82UJuiPyT2Rc=;
	b=ApFlihVAz0BlDHB3Tu8dR0aJFlGTu+u8SFLi/t/U+s0QnSE3Kydjd4++QdUttIC6JVYS0P
	E+RH64gshJhqyFRnZhVhkERMktnxxuX8edvmVorNLqQoGUL9xXW8zqg/0xaIzUKkw6lktb
	Be+oZ67yEoNcz+2P4afNfuOZYnNGu4P1jxcSTyB16RRHLCs06b1iUXJCpk9UhA0uASCD+T
	a+JVNKyWenqBXb6y1NZIc9eIThx0smDVbefBFzkU/gR3k4UXdf45IRCaMOVaObcaT0VDoy
	Pj/UQgqu0gvZmG624mtmVKMMDzp57aA6uJQOQLQczsRUQGR1Sq0qlYOezYq+Bg==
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
Subject: [PATCH net-next 11/15] batman-adv: tt: clarify uncounted state of new
 local entries
Date: Sun,  6 Dec 2026 17:39:50 +0100
Message-ID: <20261206163954.1957972-12-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: KVEE6DXQQP5SMDNDVH6R4AOQE5LAB7VX
X-Message-ID-Hash: KVEE6DXQQP5SMDNDVH6R4AOQE5LAB7VX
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/KVEE6DXQQP5SMDNDVH6R4AOQE5LAB7VX/>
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

The comment in batadv_tt_local_unhash() states that an entry with
BATADV_TT_CLIENT_NEW was never counted. But batadv_tt_local_commit_change()
can bring an already counted entry back into the BATADV_TT_CLIENT_NEW state
and uncounts it. The flag only means that the entry is currently not
counted.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-2-sw%40simonwunderlich.de?part=13
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 8f39d21c351b..252ca1306873 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1861,8 +1861,8 @@ static void batadv_tt_local_unhash(struct batadv_priv *bat_priv,
 	hlist_del_init_rcu(&tt_common->hash_entry);
 	atomic_inc(&hash->generation);
 
-	/* An entry which still carries BATADV_TT_CLIENT_NEW was never counted
-	 * and must not be uncounted here.
+	/* An entry which carries BATADV_TT_CLIENT_NEW is currently not counted
+	 * because its ADD was not committed yet. It must not be uncounted here.
 	 */
 	if (!(tt_common->flags & BATADV_TT_CLIENT_NEW))
 		batadv_tt_local_size_dec(bat_priv, tt_common->key.vid);
-- 
2.47.3

