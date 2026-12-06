Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA98B606A33F
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=MKUqjr9D
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 2D4B4844EB
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:40:07 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575207;
 b=vd7gxLihUu+jm6zkzPO/vaU7eiyaRGRvlmzZ6Aj7ACqRuoUBd1gwROIX8FDIC7xMRzGnZ
 8nDmH8eFq0T0dRKY1HyypFV9exJpezsLPwDhrtG0sBTeGHoB9OrCPFWKtUdiq/HBCbrFefJ
 ued52icTNUAhyaU0H7liRaq2Ebm4/go=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575207; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=3xlQt3T9TwImqixliofmJPWzpXXUsRc/nodOtyuTllg=;
 b=UhGqIAb6/7Z68oElGlG4h9yvNq1lq2J/EZzPNCGAOdHQr0Pp34Ds5UGbxq3ZU7/3xZ+T+
 YykeIRwKV3fPgZpqdW6NBMpO2QftB1XlrsQnZkY71hyAl+oBHrLcYRk69KKtQ8/DiI91y1V
 zW9RtpEJB7A3LmwPUT6knNik78apYeY=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de
 [IPv6:2a01:4f8:c17:e8c0::1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id C875F83AB1
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:39:59 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575199;
	b=JpQZXGf2SSuXn0blNjunjayfzeTNzxhCpDg+7c9WmQKZhB4Dj2FCCEfUErto2AebET67ie
	9J7RlCINjd7sDTj5XRRCeTTjIb0GWbH5n0j58Xb/u+RsnAqALEk5AEwlvwxaA2r9po2oOh
	7X66X7RcbG5tk4agLFKoB/NcaQrM3/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3xlQt3T9TwImqixliofmJPWzpXXUsRc/nodOtyuTllg=;
	b=WpFYuBW7c+HjeWnIjzQXyi8K8mGGNc+voZBNiakS6KtAv01l5TEMEHe1WLZIjPzpKeJzgs
	JetmC27semLA4FFe6LluP+QvYV2oik06xujFvvFmzif/erpiwRNMfwkLdJP95arbHLo8NV
	HIULkdOQx9l9ELapckP39Qh5t2g149U=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=MKUqjr9D;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 2a01:4f8:c17:e8c0::1 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fA272fff8092F7DFC00A5aa0eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 01FB8FA115;
	Sun, 06 Dec 2026 17:39:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575198;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3xlQt3T9TwImqixliofmJPWzpXXUsRc/nodOtyuTllg=;
	b=MKUqjr9DVh1i7MH9Q7mJCsiISvAYTp+LD/2Be//oadmIXeAIIlCDwd+Qh69k+cVp+EE/61
	EVa8ub6dRnnfMAqtvEbj5wzNYjDeZP0G0/1Cwf0Q++zUgMVVAR63YKTaTdi9uttNsHp4Eq
	Asqd99PoV67xxcwKMQFFK+rO4kWTuwWiFsM53CArPCDlQHDP8slsl50SdyxwaBpe71No7c
	S3qWijKluAxsB/yxyz+eWRDzpIkQ+aCKvkuEAaF4+YwQvSBelyEAr3ra61FgkHuetxW1cm
	qqq45Fuj0KOF+iTflveegMBfup3+OmLjgDB+W5uP44BfE65tDrRfE9yDuEABwQ==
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
Subject: [PATCH net-next 03/15] batman-adv: tt: don't allocate for updates of
 queued local changes
Date: Sun,  6 Dec 2026 17:39:42 +0100
Message-ID: <20261206163954.1957972-4-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: C2RQ5ONR2IE4BGRX53ISSREKZW4LCZDT
X-Message-ID-Hash: C2RQ5ONR2IE4BGRX53ISSREKZW4LCZDT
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/C2RQ5ONR2IE4BGRX53ISSREKZW4LCZDT/>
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

__batadv_tt_local_event() allocates the new change before it searches
changes_list for an already queued change of the same client. But the
new change is only needed when no such change was found. For ADD+ADD,
DEL+DEL, DEL+ADD and ADD+DEL, only the flags of the queued change are
replaced and the just allocated change is freed again.

A failed allocation therefore also drops events which don't need any
memory. The queued change then keeps its outdated flags.

Search for the queued change first and only allocate a new one when the
client has no queued change. The update of a queued change can then no
longer fail.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-2-sw%40simonwunderlich.de?part=11
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 35 +++++++++++++++---------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 998c7f285e1d..37ccd5464dda 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -678,22 +678,14 @@ static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
 	__must_hold(&common->flags_lock)
 {
 	struct batadv_tt_change_node *tt_change_node;
+	__be16 vid = htons(common->key.vid);
 	struct batadv_tt_change_node *entry;
-	struct batadv_tt_change_node *safe;
 	bool del_op_requested;
+	bool queued = true;
 	size_t changes;
 
 	lockdep_assert_held(&common->flags_lock);
 
-	tt_change_node = kmem_cache_alloc(batadv_tt_change_cache, GFP_ATOMIC);
-	if (!tt_change_node)
-		return false;
-
-	memset(tt_change_node->change.reserved, 0,
-	       sizeof(tt_change_node->change.reserved));
-	ether_addr_copy(tt_change_node->change.addr, common->key.addr);
-	tt_change_node->change.vid = htons(common->key.vid);
-
 	del_op_requested = flags & BATADV_TT_CLIENT_DEL;
 
 	/* the ROAM flag is only meaningful for the receiver in combination
@@ -703,17 +695,14 @@ static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
 	if (!del_op_requested)
 		flags &= ~BATADV_TT_CLIENT_ROAM;
 
-	tt_change_node->change.flags = flags;
-
 	/* check for ADD+DEL, DEL+ADD, ADD+ADD or DEL+DEL events */
 	spin_lock_bh(&bat_priv->tt.changes_list_lock);
 	changes = READ_ONCE(bat_priv->tt.local_changes);
-	list_for_each_entry_safe(entry, safe, &bat_priv->tt.changes_list,
-				 list) {
+	list_for_each_entry(entry, &bat_priv->tt.changes_list, list) {
 		if (!batadv_compare_eth(entry->change.addr, common->key.addr))
 			continue;
 
-		if (entry->change.vid != tt_change_node->change.vid)
+		if (entry->change.vid != vid)
 			continue;
 
 		/* the other nodes may know the client with different
@@ -723,19 +712,31 @@ static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
 		 */
 		entry->change.flags = flags;
 
-		kmem_cache_free(batadv_tt_change_cache, tt_change_node);
 		goto update_changes;
 	}
 
+	tt_change_node = kmem_cache_alloc(batadv_tt_change_cache, GFP_ATOMIC);
+	if (!tt_change_node) {
+		queued = false;
+		goto unlock;
+	}
+
+	memset(tt_change_node->change.reserved, 0,
+	       sizeof(tt_change_node->change.reserved));
+	ether_addr_copy(tt_change_node->change.addr, common->key.addr);
+	tt_change_node->change.vid = vid;
+	tt_change_node->change.flags = flags;
+
 	/* track the change in the OGMinterval list */
 	list_add_tail(&tt_change_node->list, &bat_priv->tt.changes_list);
 	changes++;
 
 update_changes:
 	WRITE_ONCE(bat_priv->tt.local_changes, changes);
+unlock:
 	spin_unlock_bh(&bat_priv->tt.changes_list_lock);
 
-	return true;
+	return queued;
 }
 
 /**
-- 
2.47.3

