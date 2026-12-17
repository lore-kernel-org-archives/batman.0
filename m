Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7DC606A682
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 12:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=jV2UaFi+
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 3758681206
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 13:21:04 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797510064;
 b=ei962DN8/X5aemyf4RbP6HdFeRlSqDdp2Eyf3BQf5vUT6DMYOF/HBvUUX1AgDRSI869zW
 +Fe2qisOiWqmLWdBmjrelRh5VkamE44YuY919OFWVEebe2sap9POSzt6TwZdjiQztfO1G9u
 f4RvyKwR2Dgw+3/gRgeoExpGdIGqNDo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797510064; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=c7xFDuEaLxhgwWrkWjwZdHuKHugiJeFUNZ5QuBXe5As=;
 b=uLjtAiFLwtIFvWCJHtt+WWGWPPWTLM1BIVTcPD5nzPbUIE8qMforz7YMJbPsBzX+/NP0u
 ik0gphGaiN7h2OSGUfGOBJnr0yWtUtiNiSfwPQv34JkRQ+KFhCdjexLkB56j84NGjwe25Ej
 G0W+YKqNDeCxHKdZfRB6H+jvYuOHPy0=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id DB48D80F1E
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 13:19:40 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797509991;
	b=yH8jJ4PVCS+lnfZ/jQdlJPGW/V2Bh03d8YI1z4ZfHUdTHCwLoOZPC9hX9SK/gMyXMDduKY
	uyrV7kSAIEkll/8hbq/9a5RxOrmW6GH5cwFa8mTuru3S3MstnGwfVwlRSjntcOdAQ5bIGL
	w4CopWJXVHQSB27BdUhWuuhyNFcr1EY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797509990;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c7xFDuEaLxhgwWrkWjwZdHuKHugiJeFUNZ5QuBXe5As=;
	b=O9mL5Z+2kpC19CJnR2WWx3/Yg/DmQQ2HbFvYpw6ovro32Ukx6s5ImGcnFu0UgS8AU1tXVf
	j+0b9Mm2ieu555w/Sfqj7AzZ9DPvPr6SKl/NeZoH2/4G+2ImNe0sFJxZFcxwGxK9OEMkku
	76+TThf5wMmCYN3xpgXoLOw+Nv4gtnU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=jV2UaFi+;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id E8D3A21DBB;
	Thu, 17 Dec 2026 12:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797509980;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c7xFDuEaLxhgwWrkWjwZdHuKHugiJeFUNZ5QuBXe5As=;
	b=jV2UaFi+y4ljgD0KA1VOzPWiCO2CBW/cMXKocBYv/JHAmgKMF5fUTuXoeE/RyUg49OVLAv
	EIQFWIfjjgnQ7g7D3xm23BXfEWSDJsSxyo5qOA7gspTdgwEItidswz/R0R3RnHnWTd3Kmk
	swd5boK57JVVCpvsnhhhF4Cv9q4WM30=
From: Sven Eckelmann <sven@narfation.org>
Date: Thu, 17 Dec 2026 13:19:32 +0100
Subject: [PATCH batadv v2 2/6] batman-adv: tvlv: report failure of
 batadv_tvlv_container_register()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261217-tt-fallback-overfull-tvlv-v2-2-dc0e7e9f1e51@narfation.org>
References: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
In-Reply-To: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2703; i=sven@narfation.org;
 h=from:subject:message-id; bh=6x9bWdpj23tK8c58VKqrjnO+kuBMaZrVk1iyNEGpvo4=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnKl0Nmbjba0xy/jCNnlnC+YM71o4snKgdeWHEm9uBx/
 W3+JYx3OkpZGMS4GGTFFFn2XMk/v5n9rfznaR+PwsxhZQIZwsDFKQATcZ7PyHBQXFPK96/rivDN
 kdG5Cypn2P/MZnvAliG42YDz5Rkx1T8Mf0UMODZ6fJNxc0xxvHyJPdnpG8eMvlsOj3a+SJr/me3
 YWm4A
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: VEMGB3FJ53AME5RENQ5O5CSVFSQOBI22
X-Message-ID-Hash: VEMGB3FJ53AME5RENQ5O5CSVFSQOBI22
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/VEMGB3FJ53AME5RENQ5O5CSVFSQOBI22/>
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

batadv_tvlv_container_register() drops the new content silently when the
allocation fails. The old content then stays registered.

The TT code will keep the length of the registered TT container. It must
only update it when the new container was registered. Return an error code
when this failed.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/tvlv.c | 15 ++++++++++-----
 net/batman-adv/tvlv.h |  6 +++---
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index 8b25bc1f..0a98e1e5 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -234,11 +234,14 @@ void batadv_tvlv_container_unregister(struct batadv_priv *bat_priv,
  * @tvlv_value_len: tvlv container content length
  *
  * If a container of the same type and version was already registered the new
- * content is going to replace the old one.
+ * content is going to replace the old one. The old content stays registered
+ * when this fails.
+ *
+ * Return: %0 on success or a negative error code otherwise
  */
-void batadv_tvlv_container_register(struct batadv_priv *bat_priv,
-				    u8 type, u8 version,
-				    void *tvlv_value, u16 tvlv_value_len)
+int batadv_tvlv_container_register(struct batadv_priv *bat_priv,
+				   u8 type, u8 version,
+				   void *tvlv_value, u16 tvlv_value_len)
 {
 	struct batadv_tvlv_container *tvlv_old;
 	struct batadv_tvlv_container *tvlv_new;
@@ -248,7 +251,7 @@ void batadv_tvlv_container_register(struct batadv_priv *bat_priv,
 
 	tvlv_new = kzalloc(sizeof(*tvlv_new) + tvlv_value_len, GFP_ATOMIC);
 	if (!tvlv_new)
-		return;
+		return -ENOMEM;
 
 	tvlv_new->tvlv_hdr.version = version;
 	tvlv_new->tvlv_hdr.type = type;
@@ -268,6 +271,8 @@ void batadv_tvlv_container_register(struct batadv_priv *bat_priv,
 
 	/* don't return reference to new tvlv_container */
 	batadv_tvlv_container_put(tvlv_new);
+
+	return 0;
 }
 
 /**
diff --git a/net/batman-adv/tvlv.h b/net/batman-adv/tvlv.h
index fc978385..06eb0d61 100644
--- a/net/batman-adv/tvlv.h
+++ b/net/batman-adv/tvlv.h
@@ -13,9 +13,9 @@
 #include <linux/types.h>
 #include <uapi/linux/batadv_packet.h>
 
-void batadv_tvlv_container_register(struct batadv_priv *bat_priv,
-				    u8 type, u8 version,
-				    void *tvlv_value, u16 tvlv_value_len);
+int batadv_tvlv_container_register(struct batadv_priv *bat_priv,
+				   u8 type, u8 version,
+				   void *tvlv_value, u16 tvlv_value_len);
 int batadv_tvlv_container_ogm_append(struct batadv_priv *bat_priv,
 				     struct batadv_ogm_buf *ogm_buff);
 void batadv_tvlv_ogm_receive(struct batadv_priv *bat_priv,

-- 
2.47.3

