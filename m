Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C68606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 22:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=bqFZwrg/
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 8FDCA84459
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 23:36:56 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795905416;
 b=LUuWunE1+s44K4JhakqQ6j8Yn166eiKuGZUGdlwGGjVD4dgwt6LnbxTLxElCBR9gcqI51
 vhT3n5eK3s952eVo9KUf3SmYv1pC/ba6HsscN7B2i9m6pwUpK7y8PYWZmN2IxrUrf3OYArz
 L8GotM7aDfAsxqksY2PYgYB6gq+GMjk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795905416; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=ftc8gkKGH5lCqZv8239ckbOeDRV+WIBegtfCI8AwI7c=;
 b=y57VTUpLp194ZkiIuS0vhHwhWV2K0+f6JHn+EjdeFbQBwLJ6M89zf3vbfhb7kJwk/2yCe
 AM01ht049bdp7tHofvi2MEjWLagzpEpjiUAhcSTWClHN5OIYYnuiQTdT+eN0BRTocJNccOl
 4smtIcygtedvmj8vyIaiJpgYM3awBnI=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id CB0AB83F86
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 23:36:38 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795905408;
	b=siPZl9UeFlSvyRAbg8LsUUF+4yV2pUL3jgQkCmmdXiGu9YwMqrtJl3Oi5efj66NOjNlLLh
	fMPEZYl8BOYuZVCSUe7ZveZOKlOkcnrSHHENd4V3bFiR0GbNbkI5z7UzF54jHUXcYmPLVa
	VatOEyw9xfMd+ozV7jcxocYH/N0DC9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795905408;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=ftc8gkKGH5lCqZv8239ckbOeDRV+WIBegtfCI8AwI7c=;
	b=eoRzzTdaTn6Fx8eBbq5c+MObo3ZAv78eYtsT8rr1pcRaS2ITyz22IRX5xsgyzpESw5c2qc
	39RZj3gvgyuxXhs+uNnUdm1guKnCqkGnP6ffZvz9zapbqcFNIf5U21YPlB9e7kjyUxJPh2
	GOlpXpAGqb/m9bfkZgqlArfrHhRq/Hs=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b="bqFZwrg/";
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 57C8E20277;
	Sat, 28 Nov 2026 22:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795905397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ftc8gkKGH5lCqZv8239ckbOeDRV+WIBegtfCI8AwI7c=;
	b=bqFZwrg/fD+EymaHflnz1CUIfB1XZxNACVLu/OtVvx/h0emBgY8iFWSItBpK0G4TZrRfYo
	8DIrPYm3MlYVBgWp3d6hgCRs41qb1OjfwR+z2Rz/+N9NkH/cnbSvKlrc1flXyxY0L2hGx0
	aEl2J+5dnfO/p7Qhdy1CJGWK9Qkjh+w=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 23:36:26 +0100
Subject: [PATCH batadv] batman-adv: bla: read backbone_gw of claim under
 backbone_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-bla-backbone-gw-readers-v1-1-468bf7b1c2fa@narfation.org>
X-B4-Tracking: v=1; b=H4sIAGlXC2sC/yWMwQrCMBAFf6Xs2YUmh6D+injYTV5rVFLJ1iqU/
 rtRjzMws5KhZhgdu5Uqlmx5Kg3crqN4kTKCc2pMvvfBOb9nvQurxJtOBTy+uEISqjH6IQJBD84
 FavWjYsjv3/lEKrOkhc5/b0+9Is7fLW3bB7Dm0BqDAAAA
X-Change-ID: 20261128-bla-backbone-gw-readers-e0fcee6b9116
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2962; i=sven@narfation.org;
 h=from:subject:message-id; bh=okVGw9/gYz6IsgUjMy5DEhgct5QhiQUBPIXOv01WH58=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnc4dn3yqett1KvmVV1vJ5zw6MFk40mc03N1pXtecH8/
 5GjsfKFjlIWBjEuBlkxRZY9V/LPb2Z/K/952sejMHNYmUCGMHBxCsBEvvox/DOYuHk3Y9PJi6Ln
 z3NVzWHbcVXDS2vO6kChW8IF5Td/yoUz/E9xZ3/Kv/LEs/rrM5MF28yjPK76Fx+7tHXZp3W/7m7
 uV+QHAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: HE7NC6V6K45RKHVCLYKFWOZSZMMQ4RVH
X-Message-ID-Hash: HE7NC6V6K45RKHVCLYKFWOZSZMMQ4RVH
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/HE7NC6V6K45RKHVCLYKFWOZSZMMQ4RVH/>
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

The backbone_gw pointer of a claim is protected by its backbone_lock.
batadv_bla_add_claim() replaces it under this lock when the claim changes
its owner. But batadv_bla_del_backbone_claims() and
batadv_bla_answer_request() compare the pointer without the lock.

The pointer is only compared and never dereferenced there. A stale value
has therefore no effect which a slightly different timing of both contexts
couldn't cause, too. But the access is a data race and doesn't follow the
documented locking rule.

Compare the pointer under the backbone_lock in both functions.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260821094813.201800-1-sw%40simonwunderlich.de
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bridge_loop_avoidance.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 3da070a0..5155fe10 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -292,6 +292,26 @@ batadv_backbone_hash_find(struct batadv_priv *bat_priv, const u8 *addr,
 	return backbone_gw_tmp;
 }
 
+/**
+ * batadv_bla_claim_has_backbone_gw() - check if claim belongs to a backbone gw
+ * @claim: claim to check
+ * @backbone_gw: backbone gateway to compare with
+ *
+ * Return: true if @claim is currently assigned to @backbone_gw, false otherwise
+ */
+static bool
+batadv_bla_claim_has_backbone_gw(struct batadv_bla_claim *claim,
+				 const struct batadv_bla_backbone_gw *backbone_gw)
+{
+	bool ret;
+
+	spin_lock_bh(&claim->backbone_lock);
+	ret = claim->backbone_gw == backbone_gw;
+	spin_unlock_bh(&claim->backbone_lock);
+
+	return ret;
+}
+
 /**
  * batadv_bla_del_backbone_claims() - delete all claims for a backbone
  * @backbone_gw: backbone gateway where the claims should be removed
@@ -317,7 +337,8 @@ batadv_bla_del_backbone_claims(struct batadv_bla_backbone_gw *backbone_gw)
 		spin_lock_bh(list_lock);
 		hlist_for_each_entry_safe(claim, node_tmp,
 					  head, hash_entry) {
-			if (claim->backbone_gw != backbone_gw)
+			if (!batadv_bla_claim_has_backbone_gw(claim,
+							      backbone_gw))
 				continue;
 
 			hlist_del_rcu(&claim->hash_entry);
@@ -614,7 +635,8 @@ static void batadv_bla_answer_request(struct batadv_priv *bat_priv,
 		rcu_read_lock();
 		hlist_for_each_entry_rcu(claim, head, hash_entry) {
 			/* only own claims are interesting */
-			if (claim->backbone_gw != backbone_gw)
+			if (!batadv_bla_claim_has_backbone_gw(claim,
+							      backbone_gw))
 				continue;
 
 			batadv_bla_send_claim(bat_priv, claim->key.addr,

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261128-bla-backbone-gw-readers-e0fcee6b9116

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

