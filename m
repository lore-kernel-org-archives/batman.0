Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D8A606A31D
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 17:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=gijr/3om
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id CB87884889
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 18:22:43 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797182563;
 b=WMPZKt6X6OQRBH+piKjvm3bd4zk1YeYCtK6Suf+P99cWXe8VedD0lCFNfs4+0lD2Dnjd3
 jNQXDB396liwrsOPqrcVjMmY+KeghfTWB/Q+3qVTk5QlAHHk+9zRgx2ymWYO6T7Th4yVRWY
 DJbPqVNyteAYj7SUEeRd6TS0UYj1MaU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797182563; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=WTHmPV8aJp2YrVdUqRZkNbsLCJltMtOur8A8O4o8i0Y=;
 b=C/7E1tBKs05NQzTFd0e1srYo5Oqn4cSlJ0UUNqfZQnuA7Ue/EC78DpCIVBVC449f91c+a
 oYqh9mZAYZzswxzQCGwFeG9fbYXxzyOlopkbUpa9+O0UxviK4DarweDwXtGJOUPn1VwZtxo
 kJWwYqMq9pFA0vI5dGTO0rWoZlzs+00=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 4837D809F5
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 13 Dec 2026 18:22:18 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797182548;
	b=VjJlXLc9ZhAJtCHOCxQQSYhgaLaBV1OZMVb4PADuRuchIMC7658tuS6zJZm3Ogv/RuLjYn
	g2IJu5N3lk54nWMFjOI9urFGBlP0TSqlqnuaKcSd9CCipNUVpYpJfWvGY9ihMsRTfu7OBV
	jFp0K0POsAJ2TCCZyefoXBGSJIYCAUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797182548;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=WTHmPV8aJp2YrVdUqRZkNbsLCJltMtOur8A8O4o8i0Y=;
	b=vdRJcsniA7VefUkaV1391snRVg14/Q+Zcrz2qVJF1sXWBKo/6++6qsDyrAkeh+1J0h0QGp
	r1edzwKYlkea3Cz2+jF8jIy8vgiK5A7FX39Zfp9/9NmMArbO3rEAI423ODLmVLPl3D+w43
	suMTY9ZPsijY8DwBgvF4o1FMnpg9t8M=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b="gijr/3om";
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 89F341FFB5;
	Sun, 13 Dec 2026 17:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797182537;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WTHmPV8aJp2YrVdUqRZkNbsLCJltMtOur8A8O4o8i0Y=;
	b=gijr/3omJVTtUgRz8BZ8kGxowdgy976f4izhQn5zZ3ay2hQWEPJaO7pj6BAHo1UKzfFylK
	Gqk2DNejrjMQvn2HujXp2z7q2s7LC5vAzlKP27xgZ6luRBDTpbMPOm3KREaiRHdRX2vhHQ
	2RS13sZFSCDsTJahfAyGb+o3zZyVrmU=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 13 Dec 2026 18:22:15 +0100
Subject: [PATCH batadv] batman-adv: tt: avoid oversized OGM TVLVs for local
 changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261213-tt-fallback-overfull-tvlv-v1-1-a6d883124213@narfation.org>
X-B4-Tracking: v=1; b=H4sIAEbUHmsC/yWMQQqDMBAAvyJ77oJJiod+pfSwibs1dtGSxCCIf
 2/aHmdg5oDMKXKGW3dA4hpzXJcG5tJBmGh5MsaxMdjeDsYah6WgkKqn8MK1cpJNFUvVir04MY5
 Y+DpA69+JJe6/9x08FRorPP4+b37mUL5jOM8P0OH+qoUAAAA=
X-Change-ID: 20261213-tt-fallback-overfull-tvlv-0f3f13aefe46
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8189; i=sven@narfation.org;
 h=from:subject:message-id; bh=ywy5LftH9ONucXudtEOajVud308+ZIdz5Lmje9sMzX0=;
 b=kA0DAAoWTQ93K9MU9csByyZiAGse1EehVsIS7x948/2Ki/l6D7JqR+gXvMBQpdU0OL9YwynlI
 Ih1BAAWCgAdFiEEvNRvz7MH7R/zlvHFTQ93K9MU9csFAmse1EcACgkQTQ93K9MU9culngEAhPuk
 f0BCfUug8T4nEZgvm32mWBbWS/+m/EZ2da4VotQA/imgAdCib4+hS69/1ktxNsQzYV9p2wY6Buj
 +WZQg8ysB
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 7X5Z5UZFMKJRTEJ2GRH5V343SCBMFEM6
X-Message-ID-Hash: 7X5Z5UZFMKJRTEJ2GRH5V343SCBMFEM6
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/7X5Z5UZFMKJRTEJ2GRH5V343SCBMFEM6/>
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

All TVLV containers of an OGM share one 16 bit length. This includes the
TVLV header of each container and the other containers like DAT, MCAST or
GW.

batadv_tt_tvlv_container_update() limits the local changes only to the MTU
of the mesh interface. It ignores the TT data header, the per VLAN headers
and all TVLV headers. batadv_tt_prepare_tvlv_local_data() only checks that
the TT TVLV alone fits in 16 bit. With jumbo frames, disabled fragmentation
and several VLANs, the TT container can therefore be registered although
the OGM TVLVs no longer fit:

 batadv_tt_tvlv_container_update()
 |-changes pass the MTU check
 \-batadv_tt_prepare_tvlv_local_data()
   TT TVLV with VLAN headers fits in 16 bit
 ...
 batadv_tvlv_container_ogm_append()
   all TVLV containers with headers > U16_MAX
   -E2BIG, the OGM is not sent

The TT container stays registered until the next TT commit. OGMs are
therefore suppressed for up to BATADV_TT_OGM_APPEND_MAX + 1 intervals.

The changes of one TT round must exceed the table which fits in one TT
response for this. This can happen when batadv_tt_local_resize_to_mtu()
already returns the room of purged entries while their DELs are still
queued, and new clients are added in parallel.

Let batadv_tt_prepare_tvlv_local_data() reject a TT TVLV which doesn't fit
in the room left by the other OGM TVLV containers. It counts the VLANs
under the VLAN list lock, so the check uses the real number of VLAN
headers. If the changes don't fit, only announce the new TTVN. The other
nodes then request the full table. A TT response only carries the TT TVLV
and is limited by its own TVLV header.

Fixes: 7ea7b4a14275 ("batman-adv: make the TT CRC logic VLAN specific")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ca3ee971-2b2a-44c6-baca-30b9d85f1424
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 32 +++++++++++++++++++++++++++-----
 net/batman-adv/tvlv.c              | 36 ++++++++++++++++++++++++++++++++++++
 net/batman-adv/tvlv.h              |  2 ++
 3 files changed, 65 insertions(+), 5 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 4d96a26c..0db38d75 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1522,6 +1522,7 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
  *          function reserves the amount of space needed to send the entire
  *          local TT table. In case of success the value is updated with the
  *          real amount of reserved bytes
+ * @tvlv_max: maximum size of the TT TVLV
  *
  * Allocate the needed amount of memory for the entire TT TVLV and write its
  * header made up by one tvlv_tt_data object and a series of tvlv_tt_vlan_data
@@ -1533,7 +1534,7 @@ static u16
 batadv_tt_prepare_tvlv_local_data(struct batadv_priv *bat_priv,
 				  struct batadv_tvlv_tt_data **tt_data,
 				  struct batadv_tvlv_tt_change **tt_change,
-				  s32 *tt_len)
+				  s32 *tt_len, u16 tvlv_max)
 {
 	struct batadv_tvlv_tt_vlan_data *tt_vlan;
 	struct batadv_meshif_vlan *vlan;
@@ -1565,7 +1566,8 @@ batadv_tt_prepare_tvlv_local_data(struct batadv_priv *bat_priv,
 	if (*tt_len < 0)
 		*tt_len = batadv_tt_len(total_entries);
 
-	if (check_add_overflow(*tt_len, change_offset, &tvlv_len)) {
+	if (check_add_overflow(*tt_len, change_offset, &tvlv_len) ||
+	    tvlv_len > tvlv_max) {
 		tvlv_len = 0;
 		*tt_len = 0;
 		goto out;
@@ -1632,6 +1634,7 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 	size_t tt_extra_len = 0;
 	int tt_change_len = 0;
 	int tt_diff_len;
+	u16 tvlv_max;
 	u16 tvlv_len;
 
 	tt_diff_len = batadv_tt_len(tt_diff_entries_num);
@@ -1649,8 +1652,24 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 		drop_changes = true;
 	}
 
+	tvlv_max = batadv_tvlv_container_ogm_room(bat_priv, BATADV_TVLV_TT, 1);
 	tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv, &tt_data,
-						     &tt_change, &tt_diff_len);
+						     &tt_change, &tt_diff_len,
+						     tvlv_max);
+	if (!tvlv_len && tt_diff_entries_num > 0) {
+		/* the changes don't fit next to the other OGM TVLV containers.
+		 * Only announce the new TTVN
+		 */
+		tt_diff_len = 0;
+		tt_diff_entries_num = 0;
+		drop_changes = true;
+
+		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv, &tt_data,
+							     &tt_change,
+							     &tt_diff_len,
+							     tvlv_max);
+	}
+
 	if (!tvlv_len) {
 		/* the changes are lost and the other nodes have to request the
 		 * full table. Don't answer TT requests for the new TTVN with
@@ -4178,6 +4197,7 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 				       struct batadv_tvlv_tt_data *tt_data,
 				       const u8 *req_src)
 {
+	u16 tvlv_max = U16_MAX - sizeof(struct batadv_tvlv_hdr);
 	struct batadv_tvlv_tt_data *tvlv_tt_data = NULL;
 	struct batadv_hard_iface *primary_if = NULL;
 	struct batadv_tvlv_tt_change *tt_change;
@@ -4225,7 +4245,8 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv,
 							     &tvlv_tt_data,
 							     &tt_change,
-							     &tt_len);
+							     &tt_len,
+							     tvlv_max);
 		if (!tt_len || !tvlv_len)
 			goto unlock;
 
@@ -4243,7 +4264,8 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 		tvlv_len = batadv_tt_prepare_tvlv_local_data(bat_priv,
 							     &tvlv_tt_data,
 							     &tt_change,
-							     &tt_len);
+							     &tt_len,
+							     tvlv_max);
 		if (!tt_len || !tvlv_len)
 			goto out;
 
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index 9df7f52e..a067e337 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -224,6 +224,42 @@ void batadv_tvlv_container_unregister(struct batadv_priv *bat_priv,
 	spin_unlock_bh(&bat_priv->tvlv.container_list_lock);
 }
 
+/**
+ * batadv_tvlv_container_ogm_room() - get the room for a tvlv container in the
+ *  OGM
+ * @bat_priv: the bat priv with all the mesh interface information
+ * @type: tvlv container type
+ * @version: tvlv container version
+ *
+ * All tvlv containers of an OGM share one 16 bit length. The container with
+ * @type and @version is not counted because it would be replaced.
+ *
+ * Return: maximum tvlv container content length which still fits next to the
+ *  other registered tvlv containers
+ */
+u16 batadv_tvlv_container_ogm_room(struct batadv_priv *bat_priv,
+				   u8 type, u8 version)
+{
+	struct batadv_tvlv_container *tvlv;
+	size_t tvlv_len = sizeof(struct batadv_tvlv_hdr);
+
+	spin_lock_bh(&bat_priv->tvlv.container_list_lock);
+	hlist_for_each_entry(tvlv, &bat_priv->tvlv.container_list, list) {
+		if (tvlv->tvlv_hdr.type == type &&
+		    tvlv->tvlv_hdr.version == version)
+			continue;
+
+		tvlv_len += sizeof(struct batadv_tvlv_hdr);
+		tvlv_len += ntohs(tvlv->tvlv_hdr.len);
+	}
+	spin_unlock_bh(&bat_priv->tvlv.container_list_lock);
+
+	if (tvlv_len > U16_MAX)
+		return 0;
+
+	return U16_MAX - tvlv_len;
+}
+
 /**
  * batadv_tvlv_container_register() - register tvlv type, version and content
  *  to be propagated with each (primary interface) OGM
diff --git a/net/batman-adv/tvlv.h b/net/batman-adv/tvlv.h
index fc978385..aa4d93eb 100644
--- a/net/batman-adv/tvlv.h
+++ b/net/batman-adv/tvlv.h
@@ -16,6 +16,8 @@
 void batadv_tvlv_container_register(struct batadv_priv *bat_priv,
 				    u8 type, u8 version,
 				    void *tvlv_value, u16 tvlv_value_len);
+u16 batadv_tvlv_container_ogm_room(struct batadv_priv *bat_priv,
+				   u8 type, u8 version);
 int batadv_tvlv_container_ogm_append(struct batadv_priv *bat_priv,
 				     struct batadv_ogm_buf *ogm_buff);
 void batadv_tvlv_ogm_receive(struct batadv_priv *bat_priv,

---
base-commit: a761e26ec90b90adc8e68c237869f0ebd5515add
change-id: 20261213-tt-fallback-overfull-tvlv-0f3f13aefe46

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

