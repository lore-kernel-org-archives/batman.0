Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB23606A31F
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=xzogoruY
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 0A42B85393
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:42:09 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575329;
 b=dpeNRwyN1iLmCWJymJJZ9krIkSXFw3AhOb0MVSm8N/7dfYe2igXEoK24iidBCBR4FX0OZ
 9++Xc5STbWOTE9cMGXrCh254CJFUs8sDtPAm5blqAdrgt8ZEpOA19v5z/btmxuVOBycry8z
 12/5DwT4LZGy4nTo2SO9rhhI0HpyZ1U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575329; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=hbm16xhVcVAXE60CSXEll8BQ7AIhIi6wT5AalXJdmec=;
 b=AM8aKiVemynvFAho8agApmj5J5QVgbf4anwYMlh4JYzQ008bJHXWm+aKHbl5rzGdok8Ma
 GLxioBOevTESxXXgtAiAUP/g7+u/WVcgF5P4EP6zn/pRDD5casEwJvg6FZ7EWyUiE6QdJ8x
 x3+cDrM+xHXJYTOjyvFxt95sBSbsgE4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de
 [IPv6:2a01:4f8:c17:e8c0::1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 588A884173
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:40:04 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575204;
	b=OcY2Fg82jN5jCCWKqI9wQXjkhcV37isTd9L1nnx20Kz1eSZGqszVtmr0CbHO8AR+9/SAUx
	WXwYkXvR1uAEgBPKSN2Jp+C47h6g2R1GAC4SV1/iBHvV/AsDPxgSPli0OluNONoxhxENP4
	nDuJQRzNy0ppOZ2uEWXUtnqtQ1IIUpY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hbm16xhVcVAXE60CSXEll8BQ7AIhIi6wT5AalXJdmec=;
	b=UnWsYUpVa3c/c0QfcDCc2RGlFtbolylTD4Nss56b7yS9n3Phfyf9YlshsgXpJvKjquGlKG
	ADmN8wWd9LLpMwoPkEUZmQ0W2blreTfuP7F+YTSo5SZERm60qQC0MzJusuS71G8VWQlTtS
	MHsgY9KAN6ks68xQVcoEvhOp0hBK05s=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=xzogoruY;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 2a01:4f8:c17:e8c0::1 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fa272FFf8092f7dfc00a5AA0Eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 121FAFA2EE;
	Sun, 06 Dec 2026 17:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hbm16xhVcVAXE60CSXEll8BQ7AIhIi6wT5AalXJdmec=;
	b=xzogoruY8vX/jeqXk+9I0LPN6e5bg6Z5m7XbYOFOnSavrf9dkCb3e/ALNd4CwCFrKvQ33+
	Xa45vtuhwaXJz8xD6D3z2VR+fFC6tvU1neXJjD6pZTfRRH92z+4ZXazrQvs7UjHRGIAS4n
	31MFkEmvEOzS+Yz9V/q8HVZDywGI284HFLX7LxvIslYeYTYlUQMjlCQAAJg6e3UHDkQcnS
	rzYf2oUFiPDXxUgGHR1RJWAccGT+KYP8F6MAGko8Yate5b99ZeG6woLnaxjih04gLR5y4+
	OpLSqtcgATIWZiUCyGM8YP9962AUQtynpUenCOwXZKNnhwdQJoU1Fm0sRVZ0uA==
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
Subject: [PATCH net-next 10/15] batman-adv: tt: sync requirements of unhash
 helpers for local entries
Date: Sun,  6 Dec 2026 17:39:49 +0100
Message-ID: <20261206163954.1957972-11-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: PZZAG7NSMOXGVFMDEILTCEFAJSISOBHH
X-Message-ID-Hash: PZZAG7NSMOXGVFMDEILTCEFAJSISOBHH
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/PZZAG7NSMOXGVFMDEILTCEFAJSISOBHH/>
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

batadv_tt_local_unhash_pending() removes the entry via
batadv_tt_local_unhash() and therefore inherits its requirements. But its
kernel-doc only asks for the hash bucket list_lock and the flags_lock.

Sync it with the kernel-doc of batadv_tt_local_unhash(): the caller must
have checked that the entry is still part of the local table and has to
drop the reference of the hash after it released the flags_lock.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-2-sw%40simonwunderlich.de?part=12
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index b6749fed3a16..8f39d21c351b 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -4644,10 +4644,10 @@ void batadv_tt_free(struct batadv_priv *bat_priv)
  * it.
  *
  * The caller must hold the hash bucket list_lock and the flags_lock of the
- * entry.
+ * entry. It must have checked that the entry is still part of the local table.
  *
  * Return: true if the entry was unhashed and the caller has to drop the
- * reference of the hash, false otherwise.
+ * reference of the hash after it released the flags_lock, false otherwise.
  */
 static bool
 batadv_tt_local_unhash_pending(struct batadv_priv *bat_priv,
-- 
2.47.3

