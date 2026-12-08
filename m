Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC66F606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=ERquUIYe
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 45C48812B1
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:18:41 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750321;
 b=kltqPXKZzVWHf9D3PvNsvAapFb7vtVJxZ+xop5Zp4UeCMIqMUICEqEFf5WlF1Ih+M/DQK
 T4ID8+PJuxNsEr0wT59DPAR/TybC93oVt8dx3JT2sz5xffMQ5inpRrSU70CCgcN/qn0ekNY
 n1Th3YTtvBlUJhDrCcwpN6oOiYoOCSQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750321; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=yAiQed8afIxkXT7EE7KztT8dZ6AnV1SXtEdNpl+JZic=;
 b=kapbw382lOJA5woI9cuCV8cB42DLzG8MW/Ao5y4gZO44LaJGccy8aIXdfdPD9jD6wcNSw
 0APsi0Xzi8gdYEVpQmQk2/Daw2Pq2CJXxmuxnlRTjiAJJPi+S276fXXNGQzuy3uGVLHHfLf
 OV4R9ahphjTRF+JpaYkan+5E4Dz5TUI=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 859398418A
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:45 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750265;
	b=SqY8aGXzEEv4wwwPYobwiTsbAZOm7nJbIwJfCkkmTEHxm1BW2cXH2NK6hD0vBPODy+XHey
	juNxzeaQ2kc4PdMpZVRCDpCITjkftu/lQenrpR1atCWm27PUlmMFJQN3REXMSQXUXoLZ3f
	vDYi6tnbMVGsKOrxmJAeOT99rco+WSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yAiQed8afIxkXT7EE7KztT8dZ6AnV1SXtEdNpl+JZic=;
	b=VgWMitOuLkf6fhX8yF+cEafPl3oDKOxdVET2SYvVT5jq0zJm8ovFRrb5mNQvq1HEtJjh4/
	sk2WNaoLWqi8lC85nPimhg+2LkudBjBpgQg+fg9J7ZlQbs6pNOvsjjPShmGbvpns9ThVYK
	mjvgwraXjkFUIkt1HdJSDWt4g2/En5Y=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=ERquUIYe;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 2FC9D203B7;
	Tue, 08 Dec 2026 17:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yAiQed8afIxkXT7EE7KztT8dZ6AnV1SXtEdNpl+JZic=;
	b=ERquUIYeOJ4cMBtJEo5xgiv0JulMMLYVJeSUVKuptzkC4xcwEBAuweeGIme0KxNAa63wqZ
	CCIyWAOokuHpvtQaUx99kRcGdhcnO7z1Xy0DXLO3PAS/gLPTjnufgkaLrcyD+J57VCbAJO
	Hz1K3xWQpPqOXsWBY1oAfDuNCCqoNu0=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:20 +0100
Subject: [PATCH batadv v2 02/11] batman-adv: mark type and function
 references in kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-2-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=26230; i=sven@narfation.org;
 h=from:subject:message-id; bh=cYGoTI7LLB+Bm3ne1m4QNhDMjWslYryCWCD+9/gAobM=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1ksmupeqMS1dxMY4c9s0h2dT7Z5+Drq3capC7lWfM
 wEcXL/KO0pZGMS4GGTFFFn2XMk/v5n9rfznaR+PwsxhZQIZwsDFKQATmfyC4Z9h9+JwkfmLtDhi
 N6fHPVHnK53ZLcnDFxR+6FNYbuma8AkM/+y8tm+uVaxdpdSQObkxYmeWMFv5UjH5WQ3TM69d8bd
 6wA8A
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: BW2S7NZNRSENCRXEHPGIUI2ZY5PQ5HCW
X-Message-ID-Hash: BW2S7NZNRSENCRXEHPGIUI2ZY5PQ5HCW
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/BW2S7NZNRSENCRXEHPGIUI2ZY5PQ5HCW/>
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

kernel-doc only creates a cross-reference to a type when it is written as
"&struct name" or "&enum name". A function is only recognized with trailing
parentheses. Many kernel-doc blocks named the type without the keyword or
without the "&", and three named a function without "()".

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 include/uapi/linux/batadv_packet.h     | 14 +++++++-------
 include/uapi/linux/batman_adv.h        |  6 +++---
 net/batman-adv/bat_algo.c              |  4 ++--
 net/batman-adv/bat_iv_ogm.c            |  4 ++--
 net/batman-adv/bridge_loop_avoidance.c |  4 ++--
 net/batman-adv/distributed-arp-table.c |  2 +-
 net/batman-adv/gateway_common.c        |  2 +-
 net/batman-adv/hard-interface.c        | 12 ++++++------
 net/batman-adv/hard-interface.h        |  4 ++--
 net/batman-adv/main.c                  |  4 ++--
 net/batman-adv/main.h                  |  6 +++---
 net/batman-adv/mesh-interface.c        |  4 ++--
 net/batman-adv/multicast.c             |  4 ++--
 net/batman-adv/routing.c               | 24 ++++++++++++------------
 net/batman-adv/tp_meter.c              | 12 ++++++------
 net/batman-adv/translation-table.c     | 15 ++++++++-------
 net/batman-adv/types.h                 | 23 ++++++++++++++---------
 17 files changed, 75 insertions(+), 69 deletions(-)

diff --git a/include/uapi/linux/batadv_packet.h b/include/uapi/linux/batadv_packet.h
index 67e2bad7407b..8f7ac91ad594 100644
--- a/include/uapi/linux/batadv_packet.h
+++ b/include/uapi/linux/batadv_packet.h
@@ -220,7 +220,7 @@ struct batadv_bla_claim_dst {
  * @packet_type: batman-adv packet type, part of the general header
  * @version: batman-adv protocol version, part of the general header
  * @ttl: time to live for this packet, part of the general header
- * @flags: contains routing relevant flags - see enum batadv_iv_flags
+ * @flags: contains routing relevant flags - see &enum batadv_iv_flags
  * @seqno: sequence identification
  * @orig: address of the source node
  * @prev_sender: address of the previous sender
@@ -344,7 +344,7 @@ struct batadv_icmp_packet {
  * @dst: address of the destination node
  * @orig: address of the source node
  * @uid: local ICMP socket identifier
- * @subtype: TP packet subtype (see batadv_icmp_tp_subtype)
+ * @subtype: TP packet subtype (see &enum batadv_icmp_tp_subtype)
  * @session: TP session identifier
  * @seqno: the TP sequence number
  * @timestamp: time when the packet has been sent. This value is filled in a
@@ -586,7 +586,7 @@ struct batadv_unicast_tvlv_packet {
 
 /**
  * struct batadv_tvlv_hdr - base tvlv header struct
- * @type: tvlv container type (see batadv_tvlv_type)
+ * @type: tvlv container type (see &enum batadv_tvlv_type)
  * @version: tvlv container version
  * @len: tvlv container length
  */
@@ -622,11 +622,11 @@ struct batadv_tvlv_tt_vlan_data {
 
 /**
  * struct batadv_tvlv_tt_data - tt data propagated through the tt tvlv container
- * @flags: translation table flags (see batadv_tt_data_flags)
+ * @flags: translation table flags (see &enum batadv_tt_data_flags)
  * @ttvn: translation table version number
  * @num_vlan: number of announced VLANs. In the TVLV this struct is followed by
- *  one batadv_tvlv_tt_vlan_data object per announced vlan
- * @vlan_data: array of batadv_tvlv_tt_vlan_data objects
+ *  one &struct batadv_tvlv_tt_vlan_data object per announced vlan
+ * @vlan_data: array of &struct batadv_tvlv_tt_vlan_data objects
  */
 struct batadv_tvlv_tt_data {
 	__u8   flags;
@@ -638,7 +638,7 @@ struct batadv_tvlv_tt_data {
 /**
  * struct batadv_tvlv_tt_change - translation table diff data
  * @flags: status indicators concerning the non-mesh client (see
- *  batadv_tt_client_flags)
+ *  &enum batadv_tt_client_flags)
  * @reserved: reserved for alignment; also see note on reserved space
  * @addr: mac address of non-mesh client that triggered this tt change
  * @vid: VLAN identifier
diff --git a/include/uapi/linux/batman_adv.h b/include/uapi/linux/batman_adv.h
index dc9d33c4eacf..5a509ec5302f 100644
--- a/include/uapi/linux/batman_adv.h
+++ b/include/uapi/linux/batman_adv.h
@@ -192,7 +192,7 @@ enum batadv_nl_attrs {
 
 	/**
 	 * @BATADV_ATTR_TPMETER_RESULT: result of run (see
-	 * batadv_tp_meter_reason)
+	 * &enum batadv_tp_meter_reason)
 	 */
 	BATADV_ATTR_TPMETER_RESULT,
 
@@ -415,7 +415,7 @@ enum batadv_nl_attrs {
 
 	/**
 	 * @BATADV_ATTR_GW_MODE: defines the state of the gateway features.
-	 * Possible values are specified in enum batadv_gw_modes
+	 * Possible values are specified in &enum batadv_gw_modes
 	 */
 	BATADV_ATTR_GW_MODE,
 
@@ -488,7 +488,7 @@ enum batadv_nl_attrs {
 	__BATADV_ATTR_AFTER_LAST,
 
 	/**
-	 * @NUM_BATADV_ATTR: total number of batadv_nl_attrs available
+	 * @NUM_BATADV_ATTR: total number of &enum batadv_nl_attrs available
 	 */
 	NUM_BATADV_ATTR = __BATADV_ATTR_AFTER_LAST,
 
diff --git a/net/batman-adv/bat_algo.c b/net/batman-adv/bat_algo.c
index 93cd77680e64..739bd7d8d5f2 100644
--- a/net/batman-adv/bat_algo.c
+++ b/net/batman-adv/bat_algo.c
@@ -38,7 +38,7 @@ void batadv_algo_init(void)
  * batadv_algo_get() - Search for algorithm with specific name
  * @name: algorithm name to find
  *
- * Return: Pointer to batadv_algo_ops on success, NULL otherwise
+ * Return: Pointer to &struct batadv_algo_ops on success, NULL otherwise
  */
 struct batadv_algo_ops *batadv_algo_get(const char *name)
 {
@@ -99,7 +99,7 @@ int batadv_algo_register(struct batadv_algo_ops *bat_algo_ops)
  * The algorithm callbacks for the mesh interface will be set when the algorithm
  * with the correct name was found. Any previous selected algorithm will not be
  * deinitialized and the new selected algorithm will also not be initialized.
- * It is therefore not allowed to call batadv_algo_select outside the creation
+ * It is therefore not allowed to call batadv_algo_select() outside the creation
  * function of the mesh interface.
  *
  * Return: 0 on success or negative error number in case of failure
diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 6b13aab37b05..4fad7b8bc9e6 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -288,7 +288,7 @@ static void batadv_iv_ogm_iface_update_mac(struct batadv_hard_iface *hard_iface)
 
 /**
  * batadv_iv_ogm_primary_iface_set() - apply primary interface state to
- *  a batadv_hard_iface
+ *  a &struct batadv_hard_iface
  * @hard_iface: interface which just became the primary
  *
  * The primary interface uses the full TTL for its own OGMs, so adjust the TTL
@@ -1388,7 +1388,7 @@ static bool batadv_iv_ogm_calc_tq(struct batadv_orig_node *orig_node,
  * @if_incoming: interface on which the OGM packet was received
  * @if_outgoing: interface for which the retransmission should be considered
  *
- * Return: duplicate status as enum batadv_dup_status
+ * Return: duplicate status as &enum batadv_dup_status
  */
 static enum batadv_dup_status
 batadv_iv_ogm_update_seqnos(const struct ethhdr *ethhdr,
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 36265a4415b3..2bbca9035488 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -2007,7 +2007,7 @@ batadv_bla_loopdetect_check(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @vid: the VLAN ID of the frame
  * @packet_type: the batman packet type this frame came in
  *
- * batadv_bla_rx avoidance checks if:
+ * batadv_bla_rx() avoidance checks if:
  *
  * * we have to race for a claim
  * * if the frame is allowed on the LAN
@@ -2140,7 +2140,7 @@ bool batadv_bla_rx(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @skb: the frame to be checked
  * @vid: the VLAN ID of the frame
  *
- * batadv_bla_tx checks if:
+ * batadv_bla_tx() checks if:
  *
  * * a claim was received which has to be processed
  * * the frame is allowed on the mesh
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index 6d99ef971459..8878f4916aeb 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -860,7 +860,7 @@ void batadv_dat_status_update(struct net_device *net_dev)
  * batadv_dat_tvlv_ogm_handler_v1() - process incoming dat tvlv container
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig: the orig_node of the ogm
- * @flags: flags indicating the tvlv state (see batadv_tvlv_handler_flags)
+ * @flags: flags indicating the tvlv state (see &enum batadv_tvlv_handler_flags)
  * @tvlv_value: tvlv buffer (unused, the dat container is empty)
  * @tvlv_value_len: tvlv buffer length
  */
diff --git a/net/batman-adv/gateway_common.c b/net/batman-adv/gateway_common.c
index 65d339205090..4513fdff7695 100644
--- a/net/batman-adv/gateway_common.c
+++ b/net/batman-adv/gateway_common.c
@@ -51,7 +51,7 @@ void batadv_gw_tvlv_container_update(struct batadv_priv *bat_priv)
  * batadv_gw_tvlv_ogm_handler_v1() - process incoming gateway tvlv container
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig: the orig_node of the ogm
- * @flags: flags indicating the tvlv state (see batadv_tvlv_handler_flags)
+ * @flags: flags indicating the tvlv state (see &enum batadv_tvlv_handler_flags)
  * @tvlv_value: tvlv buffer containing the gateway data
  * @tvlv_value_len: tvlv buffer length
  */
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 8bc73d50ffe3..8bcb92a272e5 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -75,7 +75,7 @@ void batadv_hardif_release(struct kref *ref)
  *
  * Caller must hold the rtnl lock.
  *
- * Return: batadv_hard_iface of net_dev, NULL on errors.
+ * Return: &struct batadv_hard_iface of net_dev, NULL on errors.
  * The returned object has an increased refcounter.
  */
 struct batadv_hard_iface *
@@ -351,7 +351,7 @@ static bool batadv_is_cfg80211_netdev(struct net_device *net_device)
  * batadv_wifi_flags_evaluate() - calculate wifi flags for net_device
  * @net_device: the device to check
  *
- * Return: batadv_hard_iface_wifi_flags flags of the device
+ * Return: &enum batadv_hard_iface_wifi_flags flags of the device
  */
 static u32 batadv_wifi_flags_evaluate(struct net_device *net_device)
 {
@@ -386,7 +386,7 @@ static u32 batadv_wifi_flags_evaluate(struct net_device *net_device)
  * batadv_netdev_get_wifi_flags() - retrieve wifi flags for net_device
  * @net_dev: the device to check
  *
- * Return: batadv_hard_iface_wifi_flags flags of the device
+ * Return: &enum batadv_hard_iface_wifi_flags flags of the device
  */
 u32 batadv_netdev_get_wifi_flags(struct net_device *net_dev)
 {
@@ -408,7 +408,7 @@ u32 batadv_netdev_get_wifi_flags(struct net_device *net_dev)
  * batadv_hardif_get_wifi_flags() - retrieve wifi flags for hard_iface
  * @hard_iface: the device to check
  *
- * Return: batadv_hard_iface_wifi_flags flags of the device
+ * Return: &enum batadv_hard_iface_wifi_flags flags of the device
  */
 u32 batadv_hardif_get_wifi_flags(struct batadv_hard_iface *hard_iface)
 {
@@ -978,7 +978,7 @@ static int batadv_hard_if_event_meshif(unsigned long event,
 /**
  * batadv_wifi_net_device_insert() - save information about wifi net_device
  * @net_dev: net_device to add to batadv_wifi_net_devices
- * @wifi_flags: extracted batadv_hard_iface_wifi_flags of a net_device
+ * @wifi_flags: extracted &enum batadv_hard_iface_wifi_flags of a net_device
  *
  * Return: 0 on success, negative value on error
  */
@@ -1080,7 +1080,7 @@ batadv_wifi_net_device_unregister(struct net_device *net_dev)
 
 /**
  * batadv_wifi_net_device_event() - handle network events for batadv_wifi_net_devices
- * @event: enum netdev_cmd event to handle
+ * @event: &enum netdev_cmd event to handle
  * @net_dev: net_device to update in batadv_wifi_net_devices
  */
 static void batadv_wifi_net_device_event(unsigned long event,
diff --git a/net/batman-adv/hard-interface.h b/net/batman-adv/hard-interface.h
index ad53e6086bae..0f9f96857ec8 100644
--- a/net/batman-adv/hard-interface.h
+++ b/net/batman-adv/hard-interface.h
@@ -123,7 +123,7 @@ batadv_primary_if_get_selected(struct batadv_priv *bat_priv)
 /**
  * batadv_is_cfg80211() - check if the given hardif is a cfg80211
  *  wifi interface
- * @wifi_flags: extracted batadv_hard_iface_wifi_flags of a net_device
+ * @wifi_flags: extracted &enum batadv_hard_iface_wifi_flags of a net_device
  *
  * Return: true if the net device is a cfg80211 wireless device, false
  *  otherwise.
@@ -140,7 +140,7 @@ static inline bool batadv_is_cfg80211(u32 wifi_flags)
 
 /**
  * batadv_is_wifi() - check if flags belong to wifi interface
- * @wifi_flags: extracted batadv_hard_iface_wifi_flags of a net_device
+ * @wifi_flags: extracted &enum batadv_hard_iface_wifi_flags of a net_device
  *
  * Return: true if the net device is a 802.11 wireless device, false otherwise.
  */
diff --git a/net/batman-adv/main.c b/net/batman-adv/main.c
index 63d844992d09..0c219aa3bc2b 100644
--- a/net/batman-adv/main.c
+++ b/net/batman-adv/main.c
@@ -611,7 +611,7 @@ static void batadv_recv_handler_init(void)
 
 /**
  * batadv_recv_handler_register() - Register handler for batman-adv packet type
- * @packet_type: batadv_packettype which should be handled
+ * @packet_type: &enum batadv_packettype which should be handled
  * @recv_handler: receive handler for the packet type
  *
  * Return: 0 on success or negative error number in case of failure
@@ -635,7 +635,7 @@ batadv_recv_handler_register(u8 packet_type,
 
 /**
  * batadv_recv_handler_unregister() - Unregister handler for packet type
- * @packet_type: batadv_packettype which should no longer be handled
+ * @packet_type: &enum batadv_packettype which should no longer be handled
  */
 void batadv_recv_handler_unregister(u8 packet_type)
 {
diff --git a/net/batman-adv/main.h b/net/batman-adv/main.h
index fb938e08a3eb..d0594f07fe60 100644
--- a/net/batman-adv/main.h
+++ b/net/batman-adv/main.h
@@ -366,13 +366,13 @@ static inline void batadv_add_counter(struct batadv_priv *bat_priv, size_t idx,
 #define batadv_inc_counter(b, i) batadv_add_counter(b, i, 1)
 
 /**
- * BATADV_SKB_CB() - Get batadv_skb_cb from skb control buffer
+ * BATADV_SKB_CB() - Get &struct batadv_skb_cb from skb control buffer
  * @__skb: skb holding the control buffer
  *
- * The members of the control buffer are defined in struct batadv_skb_cb in
+ * The members of the control buffer are defined in &struct batadv_skb_cb in
  * types.h. The macro is inspired by the similar macro TCP_SKB_CB() in tcp.h.
  *
- * Return: pointer to the batadv_skb_cb of the skb
+ * Return: pointer to the &struct batadv_skb_cb of the skb
  */
 #define BATADV_SKB_CB(__skb)       ((struct batadv_skb_cb *)&((__skb)->cb[0]))
 
diff --git a/net/batman-adv/mesh-interface.c b/net/batman-adv/mesh-interface.c
index 22a92552f652..d587f45dea84 100644
--- a/net/batman-adv/mesh-interface.c
+++ b/net/batman-adv/mesh-interface.c
@@ -139,7 +139,7 @@ static struct net_device_stats *batadv_interface_stats(struct net_device *dev)
  * batadv_interface_set_mac_addr() - change the MAC address of a mesh
  *  interface
  * @dev: the mesh interface to modify
- * @p: pointer to a struct sockaddr holding the new MAC address
+ * @p: pointer to a &struct sockaddr holding the new MAC address
  *
  * Replace the MAC address of the mesh interface. If the mesh is already
  * active, also update the local translation table entries for all configured
@@ -1123,7 +1123,7 @@ static void batadv_meshif_init_early(struct net_device *dev)
 /**
  * batadv_meshif_validate() - validate configuration of new batadv link
  * @tb: IFLA_INFO_DATA netlink attributes
- * @data: enum batadv_ifla_attrs attributes
+ * @data: &enum batadv_ifla_attrs attributes
  * @extack: extended ACK report struct
  *
  * Return: 0 if successful or error otherwise.
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index fa2a59250769..a42412c671e9 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -1246,7 +1246,7 @@ batadv_mcast_forw_mode_by_count(struct batadv_priv *bat_priv,
  * @is_routable: stores the protocol (ETH_P_IP or ETH_P_IPV6) if the destination
  *  is routable
  *
- * Return: The forwarding mode as enum batadv_forw_mode.
+ * Return: The forwarding mode as &enum batadv_forw_mode.
  */
 enum batadv_forw_mode
 batadv_mcast_forw_mode(struct batadv_priv *bat_priv, struct sk_buff *skb,
@@ -1912,7 +1912,7 @@ batadv_mcast_tvlv_flags_get(bool enabled, void *tvlv_value, u16 tvlv_value_len)
  * batadv_mcast_tvlv_ogm_handler() - process incoming multicast tvlv container
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig: the orig_node of the ogm
- * @flags: flags indicating the tvlv state (see batadv_tvlv_handler_flags)
+ * @flags: flags indicating the tvlv state (see &enum batadv_tvlv_handler_flags)
  * @tvlv_value: tvlv buffer containing the multicast data
  * @tvlv_value_len: tvlv buffer length
  */
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index 1fffc057fbfd..3e79496a249e 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -216,18 +216,18 @@ bool batadv_check_management_packet(struct sk_buff *skb,
  *
  * Supports the following packet types, all of which carry the TTL at offset 2:
  *
- * - batadv_ogm_packet
- * - batadv_ogm2_packet
- * - batadv_icmp_header
- * - batadv_icmp_packet
- * - batadv_icmp_tp_packet
- * - batadv_icmp_packet_rr
- * - batadv_unicast_packet
- * - batadv_frag_packet
- * - batadv_bcast_packet
- * - batadv_mcast_packet
- * - batadv_coded_packet
- * - batadv_unicast_tvlv_packet
+ * - &struct batadv_ogm_packet
+ * - &struct batadv_ogm2_packet
+ * - &struct batadv_icmp_header
+ * - &struct batadv_icmp_packet
+ * - &struct batadv_icmp_tp_packet
+ * - &struct batadv_icmp_packet_rr
+ * - &struct batadv_unicast_packet
+ * - &struct batadv_frag_packet
+ * - &struct batadv_bcast_packet
+ * - &struct batadv_mcast_packet
+ * - &struct batadv_coded_packet
+ * - &struct batadv_unicast_tvlv_packet
  *
  * Return: true if the packet may be forwarded (ttl decremented),
  *  false if it must be dropped (ttl would expire)
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index 3d362a6a68dc..46f17a8358f0 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -361,9 +361,9 @@ batadv_tp_list_find_sender_session(struct batadv_priv *bat_priv, const u8 *dst,
 }
 
 /**
- * batadv_tp_sender_release() - release batadv_tp_sender
+ * batadv_tp_sender_release() - release &struct batadv_tp_sender
  *  and queue for free after rcu grace period
- * @ref: kref pointer of the batadv_tp_sender
+ * @ref: kref pointer of the &struct batadv_tp_sender
  */
 static void batadv_tp_sender_release(struct kref *ref)
 {
@@ -374,7 +374,7 @@ static void batadv_tp_sender_release(struct kref *ref)
 }
 
 /**
- * batadv_tp_sender_put() - decrement the batadv_tp_sender
+ * batadv_tp_sender_put() - decrement the &struct batadv_tp_sender
  *  refcounter and possibly release it
  * @tp_vars: the private data of the current TP meter session to be free'd
  */
@@ -1243,9 +1243,9 @@ batadv_tp_list_find_receiver_session(struct batadv_priv *bat_priv, const u8 *dst
 }
 
 /**
- * batadv_tp_receiver_release() - release batadv_tp_receiver
+ * batadv_tp_receiver_release() - release &struct batadv_tp_receiver
  *  and queue for free after rcu grace period
- * @ref: kref pointer of the batadv_tp_receiver
+ * @ref: kref pointer of the &struct batadv_tp_receiver
  */
 static void batadv_tp_receiver_release(struct kref *ref)
 {
@@ -1270,7 +1270,7 @@ static void batadv_tp_receiver_release(struct kref *ref)
 }
 
 /**
- * batadv_tp_receiver_put() - decrement the batadv_tp_receiver
+ * batadv_tp_receiver_put() - decrement the &struct batadv_tp_receiver
  *  refcounter and possibly release it
  * @tp_vars: the private data of the current TP meter session to be free'd
  */
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 59b1856bfdfb..d7ef72811abe 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -418,7 +418,7 @@ void batadv_tt_local_unreserve_vlan(struct batadv_priv *bat_priv)
 /**
  * batadv_tt_local_entry_release() - release tt_local_entry and queue for free
  *  after rcu grace period
- * @ref: kref pointer of the batadv_tt_local_entry
+ * @ref: kref pointer of the &struct batadv_tt_local_entry
  */
 static void batadv_tt_local_entry_release(struct kref *ref)
 {
@@ -451,7 +451,7 @@ batadv_tt_local_entry_put(struct batadv_tt_local_entry *tt_local_entry)
 /**
  * batadv_tt_global_entry_release() - release tt_global_entry from lists and
  *  queue for free after rcu grace period
- * @ref: kref pointer of the batadv_tt_global_entry
+ * @ref: kref pointer of the &struct batadv_tt_global_entry
  */
 void batadv_tt_global_entry_release(struct kref *ref)
 {
@@ -518,8 +518,9 @@ static void batadv_tt_local_size_mod(struct batadv_priv *bat_priv,
  * @vid: the VLAN identifier
  *
  * It must only be called when removing the NEW flag of a
- * batadv_tt_local_entry while it is still part of the bat_priv->tt.local_hash.
- * It must therefore be checked under the specific list_locks[i].
+ * &struct batadv_tt_local_entry while it is still part of the
+ * bat_priv->tt.local_hash. It must therefore be checked under the specific
+ * list_locks[i].
  */
 static void batadv_tt_local_size_inc(struct batadv_priv *bat_priv,
 				     unsigned short vid)
@@ -533,7 +534,7 @@ static void batadv_tt_local_size_inc(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @vid: the VLAN identifier
  *
- * It must only be called after a batadv_tt_local_entry without NEW flag
+ * It must only be called after a &struct batadv_tt_local_entry without NEW flag
  * was removed from bat_priv->tt.local_hash (under the specific
  * list_locks[i]) or when it is ensured that it is not accessible
  * in this list.
@@ -2187,7 +2188,7 @@ static void batadv_tt_changes_list_free(struct batadv_priv *bat_priv)
  * @orig_node: the originator for which the orig_list_entry has to be found
  *
  * retrieve the orig_tt_list_entry belonging to orig_node from the
- * batadv_tt_global_entry list
+ * &struct batadv_tt_global_entry list
  *
  * Return: found entry on success, NULL if not found.
  * The returned object has an increased refcounter.
@@ -5172,7 +5173,7 @@ void batadv_tt_local_resize_to_mtu(struct net_device *mesh_iface)
  * batadv_tt_tvlv_ogm_handler_v1() - process incoming tt tvlv container
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig: the orig_node of the ogm
- * @flags: flags indicating the tvlv state (see batadv_tvlv_handler_flags)
+ * @flags: flags indicating the tvlv state (see &enum batadv_tvlv_handler_flags)
  * @tvlv_value: tvlv buffer containing the tt data
  * @tvlv_value_len: tvlv buffer length
  */
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index 1769a0461eaa..7f5374259652 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -167,7 +167,7 @@ struct batadv_hard_iface_bat_v {
 
 /**
  * enum batadv_hard_iface_wifi_flags - Flags describing the wifi configuration
- *  of a batadv_hard_iface
+ *  of a &struct batadv_hard_iface
  */
 enum batadv_hard_iface_wifi_flags {
 	/** @BATADV_HARDIF_WIFI_WEXT_DIRECT: it is a wext wifi device */
@@ -982,7 +982,7 @@ enum batadv_counters {
  * struct batadv_pcpu_counters - per cpu traffic counters
  */
 struct batadv_pcpu_counters {
-	/** @cnt: traffic counters (see batadv_counters) */
+	/** @cnt: traffic counters (see &enum batadv_counters) */
 	u64_stats_t cnt[BATADV_CNT_NUM];
 
 	/**
@@ -1166,7 +1166,8 @@ struct batadv_priv_gw {
 	unsigned int generation;
 
 	/**
-	 * @mode: gateway operation: off, client or server (see batadv_gw_modes)
+	 * @mode: gateway operation: off, client or server (see
+	 * &enum batadv_gw_modes)
 	 */
 	enum batadv_gw_modes mode;
 
@@ -1438,7 +1439,9 @@ struct batadv_tp_sender_cc {
  * struct batadv_tp_sender - sender tp meter private variables per session
  */
 struct batadv_tp_sender {
-	/** @common: common batadv_tp_vars_common (must be first member) */
+	/**
+	 * @common: common &struct batadv_tp_vars_common (must be first member)
+	 */
 	struct batadv_tp_vars_common common;
 
 	/** @start_time: start time in jiffies */
@@ -1446,7 +1449,7 @@ struct batadv_tp_sender {
 
 	/**
 	 * @send_result: 0 when sending is ongoing and otherwise
-	 * enum batadv_tp_meter_reason
+	 * &enum batadv_tp_meter_reason
 	 */
 	atomic_t send_result;
 
@@ -1488,7 +1491,9 @@ struct batadv_tp_sender {
  * struct batadv_tp_receiver - receiver tp meter private variables per session
  */
 struct batadv_tp_receiver {
-	/** @common: common batadv_tp_vars_common (must be first member) */
+	/**
+	 * @common: common &struct batadv_tp_vars_common (must be first member)
+	 */
 	struct batadv_tp_vars_common common;
 
 	/** @receiving: receiving binary semaphore: 1 if receiving, 0 is not */
@@ -1644,7 +1649,7 @@ struct batadv_priv {
 	u8 hop_penalty;
 
 #ifdef CONFIG_BATMAN_ADV_DEBUG
-	/** @log_level: configured log level (see batadv_dbg_level) */
+	/** @log_level: configured log level (see &enum batadv_dbg_level) */
 	u32 log_level;
 #endif
 
@@ -1904,8 +1909,8 @@ struct batadv_tt_common_entry {
 	struct hlist_node hash_entry;
 
 	/**
-	 * @flags: various state handling flags (see batadv_tt_client_flags),
-	 * protected by @flags_lock
+	 * @flags: various state handling flags (see
+	 * &enum batadv_tt_client_flags), protected by @flags_lock
 	 */
 	u16 flags;
 

-- 
2.47.3

