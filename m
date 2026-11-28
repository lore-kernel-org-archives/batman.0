Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A900606A31F
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=K9TdI4H5
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id A8C9E84427
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:33:34 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876414;
 b=LCIvlSgbZS9Uzzy4Gy8+IMlXtnOD7FOI8GmzJAbC8ZPjynWHcYEVpktMkySSO2E6k60V2
 /9me0PeTnMIfyAI+SKPJxdn3ZvCi2LI3LJUSAKOTfb+v5LLG0UylT1f6WAjKJUpICUnDtqX
 3NPhXgVVBGxgE8QGbli5F9oxnXpUZZ8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876414; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=2BsUaAnwip9ElMJTx7ICuFJrVnpRiVRvfgJy75Apnvs=;
 b=glGxPXsX73Z4H9/DV6T/Eb2FLevZI3e7q9ndnKsRU7n70HJvYXJRQrgFesXBlizxhtOnj
 AyUJb9JNWcZjzykSfG0RgeYGhOc1vFoysk9Zsln5sfbMVMq5rZ2nFmIglgEh0b9EYOr1P5H
 j9g8XHMIoSuIAVWMPXg/Ie2E9CByZG0=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 2B61F84134
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:32:47 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876377;
	b=Rqlg9L1mfwRss6pcsK1S9z3W5G/svU8uFvsIGTUsBOjmKqros4GBOJrFFQqvDaUnrji0eZ
	6pFmmA/20VQdQK7LC57pJnAGLR0uVTv7QZSBv9hte4gp5qANUBimGx7SGGw2Glumxzlyhy
	g1QV5eVi503nB2onbjJFJNFiYxDjaXY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876377;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2BsUaAnwip9ElMJTx7ICuFJrVnpRiVRvfgJy75Apnvs=;
	b=eb//7408Iq3+88SJgF8SXBR0oU5C9F7ty1r48f+LvVQBI6rK9e5eoOFJ6dhFf3io6CuTOH
	nIn8t0tGSPE5EXnvKhOUgm+klFtwmUxEvzhbkKbupmnVFWYqT0ZQzAM5X3PAA4In7ZY2vY
	HlnMVA+cEeLQ3/NGAnrwYKG4pz2ca1U=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=K9TdI4H5;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id A47762046C;
	Sat, 28 Nov 2026 14:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2BsUaAnwip9ElMJTx7ICuFJrVnpRiVRvfgJy75Apnvs=;
	b=K9TdI4H5vN2c5FiDmFMDZlTuyiNQ90ixVl42LwUg7zB9x3KBMd/wElEtfbIB4v2oTogU/o
	xCHz38+BsaC3Fxaiqqb9Dr5TiYtivg9YLlQPnF7F+wWrz8Dkg8t/cmBuIKycVq1etCFm1r
	yZmZQ1rTicWKnUafBeZCvRfnCsjcaj8=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 15:32:36 +0100
Subject: [PATCH batadv 1/9] batman-adv: fix typos in kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kdoc-further-cleanups-v1-1-625367a19853@narfation.org>
References: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
In-Reply-To: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7246; i=sven@narfation.org;
 h=from:subject:message-id; bh=kUBkcR3zhtdIji82pcDG+KxYgxOvQghzxbRglwpymDo=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlcz1i9M3iFc/sfa/Lc4KztiPD5vr9LYMLSjMcNwlNct
 rRNepnUUcrCIMbFICumyLLnSv75zexv5T9P+3gUZg4rE8gQBi5OAZiI52mG/+HPvV9J+KZJ6s+Y
 81rP9ZJBQVH4d92N32Obq+dHmS4Qr2VkOOpaKaq9sVcsyu5l0jS74h8rbn8977f46AOV7Z8jGYq
 j2QA=
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: MQ4MRBH236H7W4QE44TAMQSEDTKHXIB7
X-Message-ID-Hash: MQ4MRBH236H7W4QE44TAMQSEDTKHXIB7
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/MQ4MRBH236H7W4QE44TAMQSEDTKHXIB7/>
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

Fix spelling mistakes and wrong words in kernel-doc comments, e.g.
"reproadcasted", "indepentend", "100kpbs" and "callee" instead of
"caller".

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c            | 4 ++--
 net/batman-adv/bat_v_elp.c             | 4 ++--
 net/batman-adv/bridge_loop_avoidance.c | 2 +-
 net/batman-adv/hard-interface.c        | 2 +-
 net/batman-adv/main.c                  | 2 +-
 net/batman-adv/multicast_forw.c        | 2 +-
 net/batman-adv/tp_meter.c              | 4 ++--
 net/batman-adv/translation-table.c     | 2 +-
 8 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 7b47c253..61a9883e 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -1033,7 +1033,7 @@ static void batadv_iv_ogm_reschedule(struct work_struct *work)
 
 /**
  * batadv_iv_orig_ifinfo_sum() - Get bcast_own sum for originator over interface
- * @orig_node: originator which reproadcasted the OGMs directly
+ * @orig_node: originator which rebroadcasted the OGMs directly
  * @if_outgoing: interface which transmitted the original OGM and received the
  *  direct rebroadcast
  *
@@ -1710,7 +1710,7 @@ batadv_iv_ogm_process_per_outif(const struct sk_buff *skb, int ogm_offset,
  * batadv_iv_ogm_process_reply() - Check OGM for direct reply and process it
  * @ogm_packet: rebroadcast OGM packet to process
  * @if_incoming: the interface where this packet was received
- * @orig_node: originator which reproadcasted the OGMs
+ * @orig_node: originator which rebroadcasted the OGMs
  * @if_incoming_seqno: OGM sequence number when rebroadcast was received
  */
 static void batadv_iv_ogm_process_reply(struct batadv_ogm_packet *ogm_packet,
diff --git a/net/batman-adv/bat_v_elp.c b/net/batman-adv/bat_v_elp.c
index 5c251fee..8b83b077 100644
--- a/net/batman-adv/bat_v_elp.c
+++ b/net/batman-adv/bat_v_elp.c
@@ -45,7 +45,7 @@
 
 /**
  * struct batadv_v_metric_queue_entry - list of hardif neighbors which require
- *  and metric update
+ *  a metric update
  */
 struct batadv_v_metric_queue_entry {
 	/** @hardif_neigh: hardif neighbor scheduled for metric update */
@@ -74,7 +74,7 @@ static void batadv_v_elp_start_timer(struct batadv_hard_iface *hard_iface)
  * batadv_v_elp_get_throughput() - get the throughput towards a neighbour
  * @neigh: the neighbour for which the throughput has to be obtained
  * @pthroughput: calculated throughput towards the given neighbour in multiples
- *  of 100kpbs (a value of '1' equals 0.1Mbps, '10' equals 1Mbps, etc).
+ *  of 100kbps (a value of '1' equals 0.1Mbps, '10' equals 1Mbps, etc).
  *
  * Return: true when value behind @pthroughput was set
  */
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 3da070a0..1399af7c 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -1099,7 +1099,7 @@ static int batadv_check_claim_group(struct batadv_priv *bat_priv,
  * invalid afterwards and has to be reacquired.
  *
  * Return: true if it was a claim frame, otherwise return false to
- * tell the callee that it can use the frame on its own.
+ * tell the caller that it can use the frame on its own.
  */
 static bool batadv_bla_process_claim(struct batadv_priv *bat_priv,
 				     struct batadv_hard_iface *primary_if,
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 02b0040b..20100727 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -96,7 +96,7 @@ batadv_hardif_get_by_netdev(struct net_device *net_dev)
 }
 
 /**
- * batadv_getlink_net() - return link net namespace (of use fallback)
+ * batadv_getlink_net() - return link net namespace (or use fallback)
  * @netdev: net_device to check
  * @fallback_net: return in case get_link_net is not available for @netdev
  *
diff --git a/net/batman-adv/main.c b/net/batman-adv/main.c
index cae2a48f..63d84499 100644
--- a/net/batman-adv/main.c
+++ b/net/batman-adv/main.c
@@ -557,7 +557,7 @@ int batadv_batman_skb_recv(struct sk_buff *skb, struct net_device *dev,
  * batadv_recv_handler_init() - initialise the RX handler dispatch table
  *
  * Initialise all entries of the RX handler table as either "unhandled" or with
- * protocol indepentend handlers, and perform compile-time size sanity checks on
+ * protocol independent handlers, and perform compile-time size sanity checks on
  * all on-wire packet structs.
  */
 static void batadv_recv_handler_init(void)
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index 863ada45..f1e3f4f0 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -814,7 +814,7 @@ batadv_mcast_forw_shrink_align_offset(unsigned int num_dests_old,
  * @num_dests_reduce: the number of destinations that were removed
  *
  * This updates any fields of a batman-adv multicast packet that are affected
- * by the reduced number of destinations in the multicast tracket TVLV. In
+ * by the reduced number of destinations in the multicast tracker TVLV. In
  * particular this updates:
  *
  * The num_dest field of the multicast tracker TVLV.
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index d3ffcc3a..52271848 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -413,7 +413,7 @@ static bool batadv_tp_list_detach(struct batadv_tp_vars_common *tp_vars)
 }
 
 /**
- * batadv_tp_sender_cleanup() - cleanup sender data and drop and timer
+ * batadv_tp_sender_cleanup() - cleanup sender data and drop timer
  * @tp_vars: the private data of the current TP meter session to cleanup
  */
 static void batadv_tp_sender_cleanup(struct batadv_tp_sender *tp_vars)
@@ -1422,7 +1422,7 @@ static int batadv_tp_send_ack(struct batadv_priv *bat_priv, const u8 *dst,
  * packets are kept in this list so that they can be ACKed at once as soon as
  * all the previous packets have been received
  *
- * Return: true if the packed has been successfully processed, false otherwise
+ * Return: true if the packet has been successfully processed, false otherwise
  */
 static bool batadv_tp_handle_out_of_order(struct batadv_tp_receiver *tp_vars,
 					  u32 seqno, u32 payload_len)
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index e08bf88b..97c1073c 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1451,7 +1451,7 @@ bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
  * @orig_node: originator for which the TT data has to be prepared
  * @tt_data: uninitialised pointer to the address of the TVLV buffer
  * @tt_change: uninitialised pointer to the address of the area where the TT
- *  changed can be stored
+ *  changes can be stored
  * @tt_len: pointer to the length to reserve to the tt_change. if -1 this
  *  function reserves the amount of space needed to send the entire global TT
  *  table. In case of success the value is updated with the real amount of

-- 
2.47.3

