Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49919606A31D
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 12:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=sUnzqwGE
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id D954981180
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 13:21:35 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797510095;
 b=V8fjcUEJBIjfpjYTKa49GynIVIjynr4v2h4t8IppFXHdSagFu37hEMFLGzOKZ6y3KZT/v
 w1M+uVPbF5ontj+CtZtGRXTXH0QlKC5ZYwICvlJaF2npF5FbZQkUzmpaqeczDwmXNIQoVmC
 1bX+ajxTQueh7oA1+2c5Dg8gQlpJVpQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797510095; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=jb8jzTmeKUZ1vjPZLNYMFJbttzYj9Y7Mm4sf5UWuxDY=;
 b=ndLCKPISb3LDjGh7J2ToZwyM0BJKBwW1uq6eXi+8fXAXSvZLMa4fE9RNwpmWImEc/iMwf
 bOtGmFQkX6V7I+ECHV0y7MrlH5ymBh8YQYGqGIuK4xHkfaQougWLBS5KZ3lMflVUHaF1MzW
 UrZeIz2qImXNppaZVFygXwdT1WGuEqk=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id C5B8B80DF7
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 13:20:07 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797510017;
	b=evCi0HxjWCq97AGPurHEptGGPo4zb0Y73Y71LcoowjLRchb2P+6JkpTCOo6CxogxqTl5zx
	60ATAzvy1SMI6tf7iFVdh2WM8Ohiymq1EtBkfQvD+9W68436aXoxG2KADwI5KBcjuDM0Q8
	koUWEuQSzYUvHau/3w3AvwfNLwA+oPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797510017;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jb8jzTmeKUZ1vjPZLNYMFJbttzYj9Y7Mm4sf5UWuxDY=;
	b=NC7mtxG/e0nwKAPoA+NdxyiDm6nROQY7lgFM3XuvTbDCZvTwXJEPEXw2beDnqMTByfSCpa
	jv2hjYm1xOEh8c8JZGO+/wUDYk/9774317BXRN4HxtXEhKxigLCUoBamFXaL7VW2s0qXri
	E1Egfxvq1iyss4VPqzs9JiifBmyzj+o=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=sUnzqwGE;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 2FCFC200C5;
	Thu, 17 Dec 2026 12:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797510007;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jb8jzTmeKUZ1vjPZLNYMFJbttzYj9Y7Mm4sf5UWuxDY=;
	b=sUnzqwGEMVS1J9/FBmu5k4gSKLFM1lpKQLiP4YveuoLQ18Mdep3ZAScIZ0PBJhdFrtQJot
	97uqwp/Io6BtptStjpe4FudKyagd6qwpQrI+HMpZAsAzlpHjzHOBGlXSK7ieGKrwZBki9K
	nA6N3nt6/C2IJl7L0ZBvA6iHbYKt1qU=
From: Sven Eckelmann <sven@narfation.org>
Date: Thu, 17 Dec 2026 13:19:33 +0100
Subject: [PATCH batadv v2 3/6] batman-adv: tt: rebuild TT container when
 the OGM limit shrinks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261217-tt-fallback-overfull-tvlv-v2-3-dc0e7e9f1e51@narfation.org>
References: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
In-Reply-To: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5231; i=sven@narfation.org;
 h=from:subject:message-id; bh=2zo5dtWWQptjrcT8duHbxel8wW9P9aoMQjxy1gK6nSg=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnKl0P+WL3b/vLj/1aeli2FCwwOfEhnnZ3FsEBqaf15S
 f0JntXtHaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJ8OxmZJg/6edR7p2TPn68
 xvtMsv9prETV3PSfmb3FGZm1ZWvT3BgYGTbdywpve8Ihv12wjWnvAddHOvqs5xSvLimcbxNWEMG
 RwAUA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: P6V7XPRPC7YFK5MTXWAJJGSGM3XDGT5E
X-Message-ID-Hash: P6V7XPRPC7YFK5MTXWAJJGSGM3XDGT5E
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/P6V7XPRPC7YFK5MTXWAJJGSGM3XDGT5E/>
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

The TT container with the changes is repeated in the next
BATADV_TT_OGM_APPEND_MAX OGMs. The changes are only checked against the OGM
limit when the container is registered. The smallest MTU of the active hard
interfaces can shrink in the meantime:

 batadv_tt_tvlv_container_update()
   changes fit in an OGM, TT container with the changes is registered

 hard interface with a smaller MTU becomes active

 batadv_tt_local_commit_changes_nolock()
   no new changes, TT container is kept

 batadv_tvlv_container_ogm_append()
   OGM header + all TVLV containers > hard interface MTU
   OGM cannot be transmitted

Keep the length of the TT container when it carries changes. The TT commit
before each OGM then rebuilds the TT container without the changes when it
no longer fits. The other nodes request the changes.

The length is only updated when the new container was registered. The old
container stays registered otherwise. The length is protected by
tt.commit_lock, which all callers of batadv_tt_tvlv_container_update()
already hold.

Fixes: e1bf0c14096f ("batman-adv: tvlv - convert tt data sent within OGMs")
Fixes: 7ea7b4a14275 ("batman-adv: make the TT CRC logic VLAN specific")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ca3ee971-2b2a-44c6-baca-30b9d85f1424
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 30 +++++++++++++++++++++++++-----
 net/batman-adv/types.h             |  6 ++++++
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index dcc7495d..0d82a287 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1638,7 +1638,8 @@ static int batadv_tt_ogm_tvlv_max(struct batadv_priv *bat_priv)
 		tvlv_max -= sizeof(struct batadv_tvlv_mcast_data);
 	}
 
-	return tvlv_max;
+	/* never rebuild a TT container without changes (ogm_tvlv_len 0) */
+	return max(tvlv_max, 0);
 }
 
 /**
@@ -1647,10 +1648,13 @@ static int batadv_tt_ogm_tvlv_max(struct batadv_priv *bat_priv)
  * @bat_priv: the bat priv with all the mesh interface information
  * @changes_list: list of committed changes which will be consumed
  * @tt_diff_entries_num: number of entries in @changes_list
+ *
+ * Context: The caller must hold tt->commit_lock.
  */
 static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 					    struct list_head *changes_list,
 					    int tt_diff_entries_num)
+	__must_hold(&bat_priv->tt.commit_lock)
 {
 	struct batadv_tvlv_tt_change *tt_change;
 	struct batadv_tt_change_node *entry;
@@ -1662,6 +1666,9 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 	int tt_change_len = 0;
 	int tt_diff_len;
 	u16 tvlv_len;
+	int ret;
+
+	lockdep_assert_held(&bat_priv->tt.commit_lock);
 
 	tt_diff_len = batadv_tt_len(tt_diff_entries_num);
 
@@ -1751,12 +1758,17 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 	tvlv_len -= tt_extra_len;
 
 	/* the other nodes request the changes when they are not in the OGM */
-	if (tvlv_len > batadv_tt_ogm_tvlv_max(bat_priv))
+	if (tvlv_len > batadv_tt_ogm_tvlv_max(bat_priv)) {
 		tvlv_len -= tt_change_len;
+		tt_change_len = 0;
+	}
 
 container_register:
-	batadv_tvlv_container_register(bat_priv, BATADV_TVLV_TT, 1, tt_data,
-				       tvlv_len);
+	ret = batadv_tvlv_container_register(bat_priv, BATADV_TVLV_TT, 1,
+					     tt_data, tvlv_len);
+	/* the old TT container stays registered on failure */
+	if (!ret)
+		bat_priv->tt.ogm_tvlv_len = tt_change_len ? tvlv_len : 0;
 	kfree(tt_data);
 }
 
@@ -4961,6 +4973,7 @@ static void batadv_tt_local_commit_changes_nolock(struct batadv_priv *bat_priv)
 {
 	struct batadv_tt_change_node *tt_change_node;
 	LIST_HEAD(changes_list);
+	int ogm_tvlv_max;
 	int changes_num;
 
 	lockdep_assert_held(&bat_priv->tt.commit_lock);
@@ -4976,7 +4989,14 @@ static void batadv_tt_local_commit_changes_nolock(struct batadv_priv *bat_priv)
 	spin_unlock_bh(&bat_priv->tt.changes_list_lock);
 
 	if (changes_num == 0) {
-		if (!batadv_atomic_dec_not_zero(&bat_priv->tt.ogm_append_cnt))
+		ogm_tvlv_max = batadv_tt_ogm_tvlv_max(bat_priv);
+
+		/* the MTUs might have shrunk since the TT container was
+		 * registered. Rebuild it without the changes when it no longer
+		 * fits in an OGM
+		 */
+		if (!batadv_atomic_dec_not_zero(&bat_priv->tt.ogm_append_cnt) ||
+		    bat_priv->tt.ogm_tvlv_len > ogm_tvlv_max)
 			batadv_tt_tvlv_container_update(bat_priv, &changes_list,
 							changes_num);
 		return;
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index a9433a5f..d9f8856a 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -1004,6 +1004,12 @@ struct batadv_priv_tt {
 	 */
 	atomic_t ogm_append_cnt;
 
+	/**
+	 * @ogm_tvlv_len: length of the TT TVLV in the registered container when
+	 * it carries changes, otherwise %0. Protected by @commit_lock
+	 */
+	u16 ogm_tvlv_len;
+
 	/** @local_changes: changes registered in an originator interval */
 	size_t local_changes;
 

-- 
2.47.3

