Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E4F606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=A4Vc2Y3z
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 9237E80BB8
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:37:20 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876640;
 b=1xubvEtI06nISSfg8Una3oBZnk1NPOpckoUljoR375a/S0xUtXumRdijt/ojGIGF02Cli
 7zQfB0TVxZg/CbEYfmERiWShcG+DzK8eV1t/VCxV+WZ2PqBN/Odvgd8EQ64T//A7V20tI8E
 y+gXTJUQvgcOblBLq4zVXJxWcu00sW0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876640; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=BUOofjAVV0TmNGgtRBmS8au/h1KnjEn+SSRttVwLRdQ=;
 b=osHziTrt1Ps5fo5hxySWAWgWkAK4+IUqyNSli1IMCY2aQxIoOgYqXAkUaKLD5Z5wyMau3
 bIpMVbPoISR349tnRlpyUT36RkPaMfB3tNEyOXBbpBaqw6BapmyxWooDwadmsP18pbuG+ya
 XOReZWQyMLLVm0aKix3jcdBVM9SAO28=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 5886184330
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:33:12 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876402;
	b=bsPksGYOh6bTx+Xoxa077HOsqKTJewAwwRFLy6ZPIBRT70PKbRcTRMenXcNEnSkH/jOTHJ
	fTXsPV/Lt6+l5iC0EjhqbxV9ByzgpR7qJeToLo5vsAIKxUOuTtP73nwnwcKLpDexPnfxjU
	kQ4rawlEO/s4mkdneIKmYorNW6Qhm7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876402;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BUOofjAVV0TmNGgtRBmS8au/h1KnjEn+SSRttVwLRdQ=;
	b=ZchZJmTdmSuGYvsYXv4mVKqFizUfZfYyv3F8EjWIzPMfW5QtV396/Idb6sbjjqbQbHpCu+
	W9/I3t1yf7jHisr8owrL3fhpoqmTtTP5tQJYsTZqT+/GqJxm6lF+wtCSK6JkP3U/gnpqtV
	u6r0zvgvUf2w9Nud0RKjROBQRhcm3B4=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=A4Vc2Y3z;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 0B67D20581;
	Sat, 28 Nov 2026 14:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BUOofjAVV0TmNGgtRBmS8au/h1KnjEn+SSRttVwLRdQ=;
	b=A4Vc2Y3zmpkNqCPTuVTNt2JffV4ximA0PxFN8KcmNJyhfv51bgYgBVLpToarF6Ny+KzhT8
	gb17kOKHtv0WCJDUnPRRqrV51bYneAD5juHzDdz7MOpWc6xDpjNhz7Nbfd4i+G738lC2J9
	U3PAzNXFtgByx7fXOs+V8Oqh8djtRDg=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 15:32:42 +0100
Subject: [PATCH batadv 7/9] batman-adv: don't mention lists in kernel-doc
 of release functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kdoc-further-cleanups-v1-7-625367a19853@narfation.org>
References: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
In-Reply-To: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7449; i=sven@narfation.org;
 h=from:subject:message-id; bh=y8dJIheiPWRFz3gW0mlvTXmAxKwUOMFBgIqjz3OLSaw=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlcz9ge13hyqhn/PZgcufnMoYs7xAr6HLmvnMs8MoHH5
 4AF36+QjlIWBjEuBlkxRZY9V/LPb2Z/K/952sejMHNYmUCGMHBxCsBEEiMZ/grOPGueoPsyz6mN
 t/7ru+z0k/sfa/+pinn28e0KJ6fNgb8YGV5ck64+cf9c98HUp3MO6+/S+NGwuXx75w6Gr2kuG0p
 yp3MAAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: R6BY6Q6UZLV5COVXM56XDUH7CAWQVZBC
X-Message-ID-Hash: R6BY6Q6UZLV5COVXM56XDUH7CAWQVZBC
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/R6BY6Q6UZLV5COVXM56XDUH7CAWQVZBC/>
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

The kernel-doc of many release functions says that the object is released
"from lists". But these functions don't remove the object from any list.
Drop this part of the summary.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bridge_loop_avoidance.c |  8 ++++----
 net/batman-adv/distributed-arp-table.c |  4 ++--
 net/batman-adv/gateway_client.c        |  4 ++--
 net/batman-adv/hard-interface.c        |  4 ++--
 net/batman-adv/originator.c            | 16 ++++++++--------
 net/batman-adv/translation-table.c     |  8 ++++----
 net/batman-adv/tvlv.c                  |  6 +++---
 7 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 2d05c5b9..f17d80da 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -142,8 +142,8 @@ static bool batadv_compare_claim(const struct hlist_node *node,
 }
 
 /**
- * batadv_backbone_gw_release() - release backbone gw from lists and queue for
- *  free after rcu grace period
+ * batadv_backbone_gw_release() - release backbone gw and queue for free after
+ *  rcu grace period
  * @ref: kref pointer of the backbone gw
  */
 static void batadv_backbone_gw_release(struct kref *ref)
@@ -170,8 +170,8 @@ static void batadv_backbone_gw_put(struct batadv_bla_backbone_gw *backbone_gw)
 }
 
 /**
- * batadv_claim_release() - release claim from lists and queue for free after
- *  rcu grace period
+ * batadv_claim_release() - release claim and queue for free after rcu grace
+ *  period
  * @ref: kref pointer of the claim
  */
 static void batadv_claim_release(struct kref *ref)
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index d46765d6..00ef1dcf 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -173,8 +173,8 @@ static void batadv_dat_start_timer(struct batadv_priv *bat_priv)
 }
 
 /**
- * batadv_dat_entry_release() - release dat_entry from lists and queue for free
- *  after rcu grace period
+ * batadv_dat_entry_release() - release dat_entry and queue for free after rcu
+ *  grace period
  * @ref: kref pointer of the dat_entry
  */
 static void batadv_dat_entry_release(struct kref *ref)
diff --git a/net/batman-adv/gateway_client.c b/net/batman-adv/gateway_client.c
index 20535164..bc95c3b7 100644
--- a/net/batman-adv/gateway_client.c
+++ b/net/batman-adv/gateway_client.c
@@ -56,8 +56,8 @@
 #define BATADV_DHCP_CHADDR_OFFSET	28
 
 /**
- * batadv_gw_node_release() - release gw_node from lists and queue for free
- *  after rcu grace period
+ * batadv_gw_node_release() - release gw_node and queue for free after rcu grace
+ *  period
  * @ref: kref pointer of the gw_node
  */
 void batadv_gw_node_release(struct kref *ref)
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index f9e4bbe7..743b0d96 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -54,8 +54,8 @@ static const struct rhashtable_params batadv_wifi_net_devices_params = {
 static struct rhashtable batadv_wifi_net_devices;
 
 /**
- * batadv_hardif_release() - release hard interface from lists and queue for
- *  free after rcu grace period
+ * batadv_hardif_release() - release hard interface and queue for free after
+ *  rcu grace period
  * @ref: kref pointer of the hard interface
  */
 void batadv_hardif_release(struct kref *ref)
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index 3e43c218..caeb69d1 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -201,8 +201,8 @@ batadv_orig_node_vlan_new(struct batadv_orig_node *orig_node,
 }
 
 /**
- * batadv_orig_node_vlan_release() - release originator-vlan object from lists
- *  and queue for free after rcu grace period
+ * batadv_orig_node_vlan_release() - release originator-vlan object and queue
+ *  for free after rcu grace period
  * @ref: kref pointer of the originator-vlan object
  */
 void batadv_orig_node_vlan_release(struct kref *ref)
@@ -245,8 +245,8 @@ int batadv_originator_init(struct batadv_priv *bat_priv)
 }
 
 /**
- * batadv_neigh_ifinfo_release() - release neigh_ifinfo from lists and queue for
- *  free after rcu grace period
+ * batadv_neigh_ifinfo_release() - release neigh_ifinfo and queue for free after
+ *  rcu grace period
  * @ref: kref pointer of the neigh_ifinfo
  */
 void batadv_neigh_ifinfo_release(struct kref *ref)
@@ -282,8 +282,8 @@ void batadv_hardif_neigh_release(struct kref *ref)
 }
 
 /**
- * batadv_neigh_node_release() - release neigh_node from lists and queue for
- *  free after rcu grace period
+ * batadv_neigh_node_release() - release neigh_node and queue for free after rcu
+ *  grace period
  * @ref: kref pointer of the neigh_node
  */
 void batadv_neigh_node_release(struct kref *ref)
@@ -823,8 +823,8 @@ int batadv_hardif_neigh_dump(struct sk_buff *msg, struct netlink_callback *cb)
 }
 
 /**
- * batadv_orig_ifinfo_release() - release orig_ifinfo from lists and queue for
- *  free after rcu grace period
+ * batadv_orig_ifinfo_release() - release orig_ifinfo and queue for free after
+ *  rcu grace period
  * @ref: kref pointer of the orig_ifinfo
  */
 void batadv_orig_ifinfo_release(struct kref *ref)
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 357b7d5c..a4642bfb 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -459,8 +459,8 @@ void batadv_tt_local_unreserve_vlan(struct batadv_priv *bat_priv)
 }
 
 /**
- * batadv_tt_local_entry_release() - release tt_local_entry from lists and queue
- *  for free after rcu grace period
+ * batadv_tt_local_entry_release() - release tt_local_entry and queue for free
+ *  after rcu grace period
  * @ref: kref pointer of the batadv_tt_local_entry
  */
 static void batadv_tt_local_entry_release(struct kref *ref)
@@ -654,8 +654,8 @@ static void batadv_tt_global_size_dec(struct batadv_orig_node *orig_node,
 }
 
 /**
- * batadv_tt_orig_list_entry_release() - release tt orig entry from lists and
- *  queue for free after rcu grace period
+ * batadv_tt_orig_list_entry_release() - release tt orig entry and queue for
+ *  free after rcu grace period
  * @ref: kref pointer of the tt orig entry
  */
 static void batadv_tt_orig_list_entry_release(struct kref *ref)
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index caab5ffa..b9ee552a 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -35,8 +35,8 @@
 #include "tvlv.h"
 
 /**
- * batadv_tvlv_handler_release() - release tvlv handler from lists and queue for
- *  free after rcu grace period
+ * batadv_tvlv_handler_release() - release tvlv handler and queue for free after
+ *  rcu grace period
  * @ref: kref pointer of the tvlv
  */
 static void batadv_tvlv_handler_release(struct kref *ref)
@@ -97,7 +97,7 @@ batadv_tvlv_handler_get(struct batadv_priv *bat_priv, u8 type, u8 version)
 }
 
 /**
- * batadv_tvlv_container_release() - release tvlv from lists and free
+ * batadv_tvlv_container_release() - release tvlv and free
  * @ref: kref pointer of the tvlv
  */
 static void batadv_tvlv_container_release(struct kref *ref)

-- 
2.47.3

