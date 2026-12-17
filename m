Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D944606A31D
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 12:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=Oh8j8QZX
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 9ED0580FDE
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 13:22:11 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797510131;
 b=U2xJxKG8ZNKuJwee/LTnQgNClqr0kz0t+jTVAZ2bh8GFcCRMoTdiKZ3+OKAxAJCg5Srs1
 bBBLqCJ5gB5n/mURuVQJs4Xe+2UXvgCc7o3lqqs1ZMn/sS0WCEPJtiV5+G4AA3Uqz4K0Da7
 8m/joXj0daslT93BRNKw+yA93fZHxTU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797510131; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=NJuxP2Fo3tjW9UO/LKVEKFw7RizIZMlrHet7j/Z207E=;
 b=EnK8EQjJdy06OBnDV/qHci9TGki13v1nvcqeUb4842vrRP78mxL3O9/exTSPUlCZxIU9+
 28n1NhjHxakZSKhqnVnMayey8oL7JEwGeXSCUeV3vEF8T8OQfOgF9Wg7tWBNQ02Hv0Nmdr1
 to60AV1C7Qw2k+KIGLPb3S6X+b29az8=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id E136284955
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 13:20:10 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797510020;
	b=MQnCVQo7xzQ+r4AD1xSRDO8L75qHqHEl4+TIb6AFJzvDb1iNdfzUJt6C73zSkXA0F5ydcV
	4y4kGDcZhtiCEaunueY65j/u4emmqcPk8F1kY7+hE3/sqPmvXB7jY5tRhqbx1x7YE7qXAG
	wV55IfsREFus/ODY8md6msdp85a3jD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797510020;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NJuxP2Fo3tjW9UO/LKVEKFw7RizIZMlrHet7j/Z207E=;
	b=YsM0ZEPbYSVBLbnVjliurLon77cowGK0HTHEX5faBebzVI5Nk0dFEz37RmLuzm+aN6gkEu
	DNvn0pYgDH8/Tn6qWmW951Nss69Qfdhhu0Gco6fgW3Qnw8rlpHoGAY40DsJSJvhzPrb57c
	75GA6yYrgaWXGRSdKM8jAtZHtNqw22U=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=Oh8j8QZX;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 91DF5202E2;
	Thu, 17 Dec 2026 12:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797510010;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NJuxP2Fo3tjW9UO/LKVEKFw7RizIZMlrHet7j/Z207E=;
	b=Oh8j8QZXVZD4cS9/ZohkW8SdpAG/QOmmlhaVOe3qtZBgI8KQmZKCjfuDc8nSBlO8yrboD7
	NRpimDVGVJwGH7WKKcsqW7ox+ZQWwzP9gXXG9S5qD+h2xrU5qgo92Dj9PCo0YY/v4Zn6x/
	AS6yWP3kspR/uNOqwp5W6LlxlGZCrgg=
From: Sven Eckelmann <sven@narfation.org>
Date: Thu, 17 Dec 2026 13:19:34 +0100
Subject: [PATCH batadv v2 4/6] batman-adv: tt: add size limit to
 batadv_tt_prepare_tvlv_local_data()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261217-tt-fallback-overfull-tvlv-v2-4-dc0e7e9f1e51@narfation.org>
References: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
In-Reply-To: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4068; i=sven@narfation.org;
 h=from:subject:message-id; bh=pjsLaQBoGYZ/59dmzz0GzsDBW5xMNox+99YoL4qI5MY=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnKl0PMlohbTH706NXxtTN7goyOdj6Z80k/0e2sGQ/3b
 /0ps8+rd5SyMIhxMciKKbLsuZJ/fjP7W/nP0z4ehZnDygQyhIGLUwAmMvcyI8OWTWtO5Hyf9tND
 W32LxOFJJxkn6tT+1BStdvq6WrU1MWw2I8OjKInpDTpsyseuPV5jIset43PCUUbf8vaVkls8YfP
 vzmEAAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: FQJXW2FAQ4QXN2XU3C3X7OPGE4DZ4CKQ
X-Message-ID-Hash: FQJXW2FAQ4QXN2XU3C3X7OPGE4DZ4CKQ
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/FQJXW2FAQ4QXN2XU3C3X7OPGE4DZ4CKQ/>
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

The TT TVLV with the local changes has to fit in a TT response.

Add a maximum size for the TT TVLV to batadv_tt_prepare_tvlv_local_data().
VLANs without entries are left out only after the allocation. The real
number of VLAN headers is only known then, so the limit is checked after
the allocation. A TT TVLV which is too large even without VLAN headers is
rejected before the allocation.

All callers pass U16_MAX. The u16 return value already limits the TT TVLV
to this size. No functional change. The following patches pass the TT
response limit.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 0d82a287..6b9f79b7 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1460,7 +1460,12 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
 	if (*tt_len < 0)
 		*tt_len = batadv_tt_len(total_entries);
 
-	if (check_add_overflow(*tt_len, change_offset, &tvlv_len)) {
+	/* VLANs without entries are left out only after the allocation.
+	 * Reject a TT TVLV which is too large even without VLAN headers
+	 * right away
+	 */
+	if (*tt_len > tvlv_max - (int)sizeof(**tt_data) ||
+	    check_add_overflow(*tt_len, change_offset, &tvlv_len)) {
 		tvlv_len = 0;
 		*tt_len = 0;
 		goto out;
@@ -1495,6 +1500,13 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
 	/* recalculate in case number of VLANs reduced */
 	change_offset = struct_size(*tt_data, vlan_data, num_vlan);
 	tvlv_len = *tt_len + change_offset;
+	if (tvlv_len > tvlv_max) {
+		kfree(*tt_data);
+		*tt_data = NULL;
+		tvlv_len = 0;
+		*tt_len = 0;
+		goto out;
+	}
 
 	(*tt_data)->num_vlan = htons(num_vlan);
 
@@ -1518,18 +1530,20 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
  *          function reserves the amount of space needed to send the entire
  *          local TT table. In case of success the value is updated with the
  *          real amount of reserved bytes
+ * @tvlv_max: maximum size of the TT TVLV
  *
  * Allocate the needed amount of memory for the entire TT TVLV and write its
  * header made up by one tvlv_tt_data object and a series of tvlv_tt_vlan_data
  * objects, one per active VLAN.
  *
- * Return: the size of the allocated buffer or %0 in case of failure.
+ * Return: the size of the allocated buffer or %0 in case of failure. It also
+ * fails when the TT TVLV is larger than @tvlv_max.
  */
 static u16
 batadv_tt_prepare_tvlv_local_data(struct batadv_priv *bat_priv,
 				  struct batadv_tvlv_tt_data **tt_data,
 				  struct batadv_tvlv_tt_change **tt_change,
-				  s32 *tt_len)
+				  s32 *tt_len, int tvlv_max)
 {
 	struct batadv_tvlv_tt_vlan_data *tt_vlan;
 	struct batadv_meshif_vlan *vlan;
@@ -1686,7 +1700,8 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 	}
 
 	tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv, &tt_data,
-						     &tt_change, &tt_diff_len);
+						     &tt_change, &tt_diff_len,
+						     U16_MAX);
 	if (!tvlv_len) {
 		/* the changes are lost and the other nodes have to request the
 		 * full table. Don't answer TT requests for the new TTVN with
@@ -4271,7 +4286,7 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv,
 							     &tvlv_tt_data,
 							     &tt_change,
-							     &tt_len);
+							     &tt_len, U16_MAX);
 		if (!tt_len || !tvlv_len)
 			goto unlock;
 
@@ -4289,7 +4304,7 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv,
 							     &tvlv_tt_data,
 							     &tt_change,
-							     &tt_len);
+							     &tt_len, U16_MAX);
 		if (!tt_len || !tvlv_len)
 			goto out;
 

-- 
2.47.3

