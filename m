Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF90F606A322
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=jrvs/Wzj
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 11F7F85871
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:45:24 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575524;
 b=wzL+UIEu/Os4+38uq9xxZXqLfo4Y/Nzb9JH34GUqvGcI0xoSqFbADR6KOrpymdb4yDDmW
 UcFtQe7yhcNrPQ9kviJtZPDXFH8HiGCXmi2hhXlVhjU07rG+xOZy5OB/ikU0fuoaR42z0ZE
 +GhR5hBFayxe1Acz0bDDTQA6ziqEGo8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575524; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Gb/7fR9NCSN3OxcyXCBj5l1B6XtYsvSp3DiwdAgtd/Q=;
 b=LxL2h2bNVn2gxpcS093rasdTYY9yF+wDtSC48y1+k9uRALJzEYpzAj38UaVfczCPFNxvt
 4toTMh+r0MlCzpiHHcjIkgiazlDFlXoBZQnbnkl7/IbRWsUp17qmX4f8au+9raNtGEMQokj
 hSUqsypAyNB56PxE04Dd09PE9d70pLU=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id BFEB8845BF
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:40:08 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575208;
	b=vLVIdXWGopfgUzLx/RInUuz86bV7yHD/12SQEYyOQI0p6eTblRXOEZp1+s9uk92B39aiR9
	r1WaifdElgYvKBWDqptl0FJNSgeMQtmuOVknldwIjTBqkyZ4Qt7DZvgYOZojWpCEeS5ZKY
	Lfj+ycpGdqgfRQenGijD4WXi0QvUUbI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gb/7fR9NCSN3OxcyXCBj5l1B6XtYsvSp3DiwdAgtd/Q=;
	b=zl3lQEeFPvjiBM9LSj0jNj8tZpw5qFmskgkD5aPDiQmMPeBaww9UtcJqe0qN8l1rf+Hmlu
	PCwZeTSAngo2tcpTvAm9VYh3t2iCDb1sz3J23NBphUbgiy4LvTcDqPZ5Ghncqi1x4AXfke
	4OdyR96xSNW7oKJQx0qA5hLRHJ4G7iU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b="jrvs/Wzj";
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 23.88.38.48 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300FA272Fff8092f7DFC00A5aA0eB.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 774C6FA114;
	Sun, 06 Dec 2026 17:40:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gb/7fR9NCSN3OxcyXCBj5l1B6XtYsvSp3DiwdAgtd/Q=;
	b=jrvs/WzjMizK5Z55GUOWI6X8sDsRMybCbTaumMLM1gga0K/qDpJ6wb9Fn64PwlU8fvRzHL
	vMQBEj+94MQ19iLvr7UyrmkTlKnJs3bkCT3YNKLuIE0J0VzUiEDhlg+GK68a/hlMWEbqDI
	e601TGTNPwG8JR2GgxzR8TnJqfwKsxmLlW/GEp7ZSuTM9zoqYQbCdpil2xah3idUpX4SwM
	henkzLLodVlZ0eag/hXz9M/ysn5s/tf3osUOqHnC5aamUGld5NcCoscUcApNsbrBBEOrgB
	+4CUI+eOknAVT2tMiayM1cqQSnbpKt+PQcCYHuCyvyf00LWLQdOqBfhdiyt75g==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 15/15] batman-adv: correct kernel-doc of return
 values
Date: Sun,  6 Dec 2026 17:39:54 +0100
Message-ID: <20261206163954.1957972-16-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 6EI7C433OP2P3X7NWZZIUVOBMBAQCYW6
X-Message-ID-Hash: 6EI7C433OP2P3X7NWZZIUVOBMBAQCYW6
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/6EI7C433OP2P3X7NWZZIUVOBMBAQCYW6/>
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

Many "Return:" sections no longer describe what the functions return. They
were copied from similar functions or not updated when the code changed.
Correct them, e.g.:

* Dump functions which return the message length or an error code.
* Functions which can return NULL.
* Functions which return true in more cases than documented.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/bat_iv_ogm.c            | 11 ++++++-----
 net/batman-adv/bridge_loop_avoidance.c | 12 ++++++------
 net/batman-adv/distributed-arp-table.c | 13 +++++++------
 net/batman-adv/hash.h                  |  2 +-
 net/batman-adv/mesh-interface.c        |  4 ++--
 net/batman-adv/multicast.c             |  6 +++---
 net/batman-adv/multicast_forw.c        |  7 +++----
 net/batman-adv/originator.c            |  9 +++++----
 net/batman-adv/send.c                  | 12 ++++++------
 net/batman-adv/translation-table.c     | 14 +++++++++-----
 net/batman-adv/tvlv.c                  |  2 +-
 11 files changed, 49 insertions(+), 43 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 61a9883ec769..7f64ce7203b1 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -505,7 +505,7 @@ static void batadv_iv_ogm_emit(struct batadv_forw_packet *forw_packet)
  * @if_outgoing: interface for which the retransmission should be considered
  * @forw_packet: the forwarded packet which should be checked
  *
- * Return: true if new_packet can be aggregated with forw_packet
+ * Return: true if @new_bat_ogm_packet can be aggregated with @forw_packet
  */
 static bool
 batadv_iv_ogm_can_aggregate(const struct batadv_ogm_packet *new_bat_ogm_packet,
@@ -1065,9 +1065,10 @@ static u8 batadv_iv_orig_ifinfo_sum(struct batadv_orig_node *orig_node,
  * @bat_priv: the bat priv with all the mesh interface information
  * @neigh_node: last-hop neighbor of an originator
  *
- * Return: Number of replied (rebroadcasted) OGMs for the originator currently
- * announced by the neighbor. Returns 0 if the neighbor's originator entry is
- * not available anymore.
+ * Return: Number of own OGMs of the neighbor's incoming interface which were
+ * directly rebroadcasted by the neighbor and received again on this
+ * interface. Returns 0 if the neighbor's originator entry is not available
+ * anymore.
  */
 static u8 batadv_iv_ogm_neigh_ifinfo_sum(struct batadv_priv *bat_priv,
 					 const struct batadv_neigh_node *neigh_node)
@@ -2442,7 +2443,7 @@ static int batadv_iv_ogm_neigh_cmp(struct batadv_neigh_node *neigh1,
  * @reference: the second neighbor object of the comparison
  * @if_outgoing_ref: outgoing interface for the @reference neighbor
  *
- * Return: true if the metric via @candidate is equally good or better than
+ * Return: true if the metric via @candidate is similarly good or better than
  * the metric via @reference, false otherwise.
  */
 static bool
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 1399af7cb3a9..cbf448dc5cc1 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -2270,7 +2270,7 @@ batadv_bla_claim_dump_entry(struct sk_buff *msg, u32 portid,
  * @bucket: bucket index to dump
  * @idx_skip: How many entries to skip
  *
- * Return: always 0.
+ * Return: 0 or error code.
  */
 static int
 batadv_bla_claim_dump_bucket(struct sk_buff *msg, u32 portid,
@@ -2309,7 +2309,7 @@ batadv_bla_claim_dump_bucket(struct sk_buff *msg, u32 portid,
  * @msg: buffer for the message
  * @cb: callback structure containing arguments
  *
- * Return: message length.
+ * Return: message length or error code.
  */
 int batadv_bla_claim_dump(struct sk_buff *msg, struct netlink_callback *cb)
 {
@@ -2433,7 +2433,7 @@ batadv_bla_backbone_dump_entry(struct sk_buff *msg, u32 portid,
  * @bucket: bucket index to dump
  * @idx_skip: How many entries to skip
  *
- * Return: always 0.
+ * Return: 0 or error code.
  */
 static int
 batadv_bla_backbone_dump_bucket(struct sk_buff *msg, u32 portid,
@@ -2472,7 +2472,7 @@ batadv_bla_backbone_dump_bucket(struct sk_buff *msg, u32 portid,
  * @msg: buffer for the message
  * @cb: callback structure containing arguments
  *
- * Return: message length.
+ * Return: message length or error code.
  */
 int batadv_bla_backbone_dump(struct sk_buff *msg, struct netlink_callback *cb)
 {
@@ -2528,8 +2528,8 @@ int batadv_bla_backbone_dump(struct sk_buff *msg, struct netlink_callback *cb)
  *
  * addr is checked if this address is claimed by the local device itself.
  *
- * Return: true if bla is disabled or the mac is claimed by the device,
- * false if the device addr is already claimed by another gateway
+ * Return: true if bla is disabled, the mac is not claimed or is claimed by the
+ * device, false if the device addr is already claimed by another gateway
  */
 bool batadv_bla_check_claim(struct batadv_priv *bat_priv,
 			    const u8 *addr, unsigned short vid)
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index a6145383e6d7..96c62d29c762 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -703,7 +703,8 @@ static void batadv_choose_next_candidate(struct batadv_priv *bat_priv,
  * closest values (from the LEFT, with wrap around if needed) then the hash
  * value of the key. ip_dst is the key.
  *
- * Return: the candidate array of size BATADV_DAT_CANDIDATE_NUM.
+ * Return: the candidate array of size BATADV_DAT_CANDIDATES_NUM or NULL on
+ * error. The selected orig_nodes have an increased refcounter.
  */
 static struct batadv_dat_candidate * __must_check
 batadv_dat_select_candidates(struct batadv_priv *bat_priv, __be32 ip_dst,
@@ -1019,7 +1020,7 @@ batadv_dat_cache_dump_bucket(struct sk_buff *msg, u32 portid,
  * @msg: buffer for the message
  * @cb: callback structure containing arguments
  *
- * Return: message length.
+ * Return: message length or error code.
  */
 int batadv_dat_cache_dump(struct sk_buff *msg, struct netlink_callback *cb)
 {
@@ -1194,7 +1195,7 @@ static unsigned short batadv_dat_get_vid(struct sk_buff *skb, int *hdr_size)
  * Creates an ARP Reply from the given values, optionally encapsulated in a
  * VLAN header.
  *
- * Return: An skb containing an ARP Reply.
+ * Return: An skb containing an ARP Reply or NULL on error.
  */
 static struct sk_buff * __must_check
 batadv_dat_arp_create_reply(struct batadv_priv *bat_priv, __be32 ip_src,
@@ -1228,9 +1229,9 @@ batadv_dat_arp_create_reply(struct batadv_priv *bat_priv, __be32 ip_src,
  * from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: true if the message has been sent to the dht candidates, false
- * otherwise. In case of a positive return value the message has to be enqueued
- * to permit the fallback.
+ * Return: true if the request was answered locally, needs no DAT answer or
+ * has been sent to the dht candidates, false otherwise. In case of a positive
+ * return value the message has to be enqueued to permit the fallback.
  */
 bool batadv_dat_snoop_outgoing_arp_request(struct batadv_priv *bat_priv,
 					   struct sk_buff *skb)
diff --git a/net/batman-adv/hash.h b/net/batman-adv/hash.h
index 5d9a5abb0f47..2c9851b630fc 100644
--- a/net/batman-adv/hash.h
+++ b/net/batman-adv/hash.h
@@ -137,7 +137,7 @@ static inline int batadv_hash_add(struct batadv_hashtable *hash,
  *  as argument
  *
  * Return: returns pointer to hlist_node on success, so you can remove the used
- * structure yourself, or NULL on error
+ * structure yourself, or NULL if not found
  */
 static inline void *batadv_hash_remove(struct batadv_hashtable *hash,
 				       batadv_hashdata_compare_cb compare,
diff --git a/net/batman-adv/mesh-interface.c b/net/batman-adv/mesh-interface.c
index cde49b8d6bb8..8a1a55b4543d 100644
--- a/net/batman-adv/mesh-interface.c
+++ b/net/batman-adv/mesh-interface.c
@@ -217,7 +217,7 @@ static void batadv_interface_set_rx_mode(struct net_device *dev)
  * @skb: the frame to send
  * @mesh_iface: the mesh interface the frame was queued on
  *
- * Return: NETDEV_TX_OK on success
+ * Return: always NETDEV_TX_OK, the skb is consumed
  */
 static netdev_tx_t batadv_interface_tx(struct sk_buff *skb,
 				       struct net_device *mesh_iface)
@@ -805,7 +805,7 @@ static void batadv_set_lockdep_class(struct net_device *dev)
  * batadv_meshif_init_late() - late stage initialization of mesh interface
  * @dev: registered network device to modify
  *
- * Return: error code on failures
+ * Return: 0 on success or negative error number in case of failure
  */
 static int batadv_meshif_init_late(struct net_device *dev)
 {
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index d3580c937438..2656f88fd17b 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -584,7 +584,7 @@ static void batadv_mcast_mla_br_addr_cpy(char *dst, const struct br_ip *src)
  * mcast_list.
  *
  * Return: -ENOMEM on memory allocation error or the number of
- * items added to the mcast_list otherwise.
+ * items reported by the bridge otherwise.
  */
 static int batadv_mcast_mla_bridge_get(struct net_device *dev,
 				       struct hlist_head *mcast_list,
@@ -2093,7 +2093,7 @@ batadv_mcast_flags_dump_bucket(struct sk_buff *msg, u32 portid,
  * @bucket: current bucket to dump
  * @idx: index in current bucket to the next entry to dump
  *
- * Return: 0 or error code.
+ * Return: message length.
  */
 static int
 __batadv_mcast_flags_dump(struct sk_buff *msg, u32 portid,
@@ -2164,7 +2164,7 @@ batadv_mcast_netlink_get_primary(struct netlink_callback *cb,
  * @msg: buffer for the message
  * @cb: callback structure containing arguments
  *
- * Return: message length.
+ * Return: message length or error code.
  */
 int batadv_mcast_flags_dump(struct sk_buff *msg, struct netlink_callback *cb)
 {
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index f1e3f4f02b42..be5eac9e2702 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -535,8 +535,8 @@ batadv_mcast_forw_push_dests(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * num_dests field in the tracker header and to set the appropriate TVLV length
  * value fields.
  *
- * Return: -ENOMEM if there is not enough skb headroom available. Otherwise, on
- * success 0.
+ * Return: -ENOMEM if there is not enough skb headroom available or the TVLV
+ * would be too long. Otherwise, on success 0.
  */
 static int batadv_mcast_forw_push_tracker(struct sk_buff *skb, int num_dests,
 					  unsigned short *tvlv_len)
@@ -1180,8 +1180,7 @@ bool batadv_mcast_forw_push(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * Transmits a batman-adv multicast packet that was locally prepared and
  * consumes/frees it.
  *
- * Return: NET_XMIT_DROP on memory allocation failure. NET_XMIT_SUCCESS
- * otherwise.
+ * Return: NET_XMIT_DROP on failure. NET_XMIT_SUCCESS otherwise.
  */
 int batadv_mcast_forw_mcsend(struct batadv_priv *bat_priv,
 			     struct sk_buff *skb)
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index 917bdbdd276a..de40bb4f2ec0 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -345,7 +345,7 @@ batadv_orig_router_get(struct batadv_orig_node *orig_node,
  *  the OGM should be sent to
  *
  * Return: A neighbor node which is the best router towards the given originator
- * address.
+ * address or NULL if there is none.
  * The returned object has an increased refcounter.
  */
 struct batadv_neigh_node *
@@ -759,7 +759,7 @@ batadv_neigh_node_get_or_create(struct batadv_orig_node *orig_node,
  * @msg: message to dump into
  * @cb: parameters for the dump
  *
- * Return: 0 or error value
+ * Return: Error code, or length of message
  */
 int batadv_hardif_neigh_dump(struct sk_buff *msg, struct netlink_callback *cb)
 {
@@ -1172,7 +1172,8 @@ batadv_purge_orig_neighbors(struct batadv_priv *bat_priv,
  * @orig_node: orig node which is to be checked
  * @if_outgoing: the interface for which the metric should be compared
  *
- * Return: the current best neighbor, with refcount increased.
+ * Return: the current best neighbor, with refcount increased, or NULL if there
+ * is none.
  */
 static struct batadv_neigh_node * __must_check
 batadv_find_best_neighbor(struct batadv_priv *bat_priv,
@@ -1338,7 +1339,7 @@ static void batadv_purge_orig(struct work_struct *work)
  * @msg: message to dump into
  * @cb: parameters for the dump
  *
- * Return: 0 or error value
+ * Return: Error code, or length of message
  */
 int batadv_orig_dump(struct sk_buff *msg, struct netlink_callback *cb)
 {
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 24eb222299d3..fd0ea7a4f993 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -54,8 +54,8 @@ static void batadv_send_outstanding_bcast_packet(struct work_struct *work);
  *
  * Regardless of the return value, the skb is consumed.
  *
- * Return: A negative errno code is returned on a failure. A success does not
- * guarantee the frame will be transmitted as it may be dropped due
+ * Return: NET_XMIT_DROP or a negative errno code on a failure. A success does
+ * not guarantee the frame will be transmitted as it may be dropped due
  * to congestion or traffic shaping.
  */
 int batadv_send_skb_packet(struct sk_buff *skb,
@@ -111,8 +111,8 @@ int batadv_send_skb_packet(struct sk_buff *skb,
  *
  * The skb is always consumed by this function.
  *
- * Return: A negative errno code is returned on a failure. A success does not
- * guarantee the frame will be transmitted as it may be dropped due
+ * Return: NET_XMIT_DROP or a negative errno code on a failure. A success does
+ * not guarantee the frame will be transmitted as it may be dropped due
  * to congestion or traffic shaping.
  */
 int batadv_send_broadcast_skb(struct sk_buff *skb,
@@ -130,8 +130,8 @@ int batadv_send_broadcast_skb(struct sk_buff *skb,
  *
  * The skb is always consumed by this function.
  *
- * Return: A negative errno code is returned on a failure. A success does not
- * guarantee the frame will be transmitted as it may be dropped due
+ * Return: NET_XMIT_DROP or a negative errno code on a failure. A success does
+ * not guarantee the frame will be transmitted as it may be dropped due
  * to congestion or traffic shaping.
  */
 int batadv_send_unicast_skb(struct sk_buff *skb,
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index c84d6c80264a..b32f9e4ca73e 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1783,7 +1783,7 @@ batadv_tt_local_dump_bucket(struct sk_buff *msg, u32 portid,
  * @msg: Netlink message to dump into
  * @cb: Parameters from query
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or length of message on success
  */
 int batadv_tt_local_dump(struct sk_buff *msg, struct netlink_callback *cb)
 {
@@ -2488,7 +2488,8 @@ batadv_tt_global_create(const unsigned char *tt_addr, unsigned short vid,
  *
  * The caller must hold the orig_node refcount.
  *
- * Return: true if the new entry has been added, false otherwise
+ * Return: true if the entry has been added, updated or ignored because it
+ * is announced by a backbone gateway, false otherwise
  */
 static bool batadv_tt_global_add(struct batadv_priv *bat_priv,
 				 struct batadv_orig_node *orig_node,
@@ -3681,7 +3682,8 @@ static bool batadv_tt_local_valid(void *entry_ptr,
  * flags pointer is updated either with the common (summed) TT flags if data_ptr
  * is NULL or the specific, per originator TT flags otherwise.
  *
- * Return: true if the entry is a valid, false otherwise.
+ * Return: true if the entry is valid and announced by @data_ptr, false
+ * otherwise.
  */
 static bool batadv_tt_global_valid(void *entry_ptr,
 				   const void *data_ptr,
@@ -4100,7 +4102,8 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
  * @tt_data: tt data containing the tt request information
  * @req_src: mac address of tt request sender
  *
- * Return: true if tt request reply was sent, false otherwise.
+ * Return: always true because the request was addressed to this node and must
+ * not be re-routed.
  */
 static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
 				       struct batadv_tvlv_tt_data *tt_data,
@@ -4219,7 +4222,8 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
  * @req_src: mac address of tt request sender
  * @req_dst: mac address of tt request recipient
  *
- * Return: true if tt request reply was sent, false otherwise.
+ * Return: true if tt request reply was sent or the request was addressed to
+ * this node, false otherwise.
  */
 static bool batadv_send_tt_response(struct batadv_priv *bat_priv,
 				    struct batadv_tvlv_tt_data *tt_data,
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index f6cb4c889ad7..8bfca442628d 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -468,7 +468,7 @@ static int batadv_tvlv_call_handler(struct batadv_priv *bat_priv,
  * (returned header + 1) and is ntohs(hdr->len) bytes long.
  *
  * Return: pointer to the next tvlv container header, or NULL if no further
- * complete container is present in the buffer.
+ * complete container is present in the buffer or its content length is odd.
  */
 static struct batadv_tvlv_hdr *batadv_tvlv_hdr_next(void **tvlv_value, u16 *tvlv_value_len)
 {
-- 
2.47.3

