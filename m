Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0AB606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=NA0+Do1i
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id B93C980E26
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:35:13 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876513;
 b=31OQcUICAzbmwu2esQiM3aY6CDdgVCQcL9LLNkARoPbm7PdQvHwda8YH1EFznFjLl4yGG
 Tg8UAHqu4hJDw1/si0iMO+feZRGmCBcaqI0rGMklyRFCqzGDSwgiWNG1kK2MjuDK2mj/R3V
 ADfhB4dsuA2NUx8S20VCd51Mg8FF3zU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876513; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=gSG5Xr3dohAtMlgmvEouPSgyd+vgNwmjsTkdH+Ue1WU=;
 b=f2FDPk+nU5VjdvcvSWzCVIG6yY4Dwf+hl68zjhZC306uKF7z852WcvdQTzwgqtZNyjJzo
 js+BmemURqVHqAaR69HiN+CxSRFbBZJjp6hVbl//gyq5pBtrG5DRPuZcjJwTxkxdMr1JfTm
 dYH8I5XlolsoCYl9t3FzEzIAw1sO4dY=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 25A4384134
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:33:05 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876395;
	b=1ovpiKDAIB9hkHX69wdPtHEG6+ThUH5eFEc+zKZxF0DKqBSo9zGJIu4h9+WHwqyyf1itS6
	xGRkAdao/Oh5BVZxH7Muz3NRalNV23+vjNnnAxx4FoR2FQ6ge4YDEeM9ECPWshh9kGM+Zf
	IIxS5alsSfH+75vmoVM1O4hwcHTWXVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876395;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gSG5Xr3dohAtMlgmvEouPSgyd+vgNwmjsTkdH+Ue1WU=;
	b=pXqbpMdnLppNnYvwu0dRAdp4oV7wYUw3OlVcCLi/gp1bU2MDuJFXUL5uIxecFDxnK+tr4m
	p9Nq9HCQWaIa3lkmqWgN5RiTcIGGZa5cDxgMSET936/15jQNVUeEUNXt1iixyIrdX42x7w
	hUx+yy1Jn8MNGoqP6NBXz9oj3P4/oVU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=NA0+Do1i;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 1392F1FEB6;
	Sat, 28 Nov 2026 14:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gSG5Xr3dohAtMlgmvEouPSgyd+vgNwmjsTkdH+Ue1WU=;
	b=NA0+Do1iTsHEDLx81YNJtctuv7eWgzMEViK6+NBN4TMfBKfCNJkT/BY9lVTTP90MGoURD1
	j9Rzw9ahZGFIs4my9mZ51N0Fal8odl1REDutUgICe+r8T1WtX9RqE/vl7r+zXr6c2Fh5vu
	3leMDgARdNwUSbrWq/3rHmsqgGKVpZo=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 15:32:39 +0100
Subject: [PATCH batadv 4/9] batman-adv: correct function descriptions in
 kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kdoc-further-cleanups-v1-4-625367a19853@narfation.org>
References: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
In-Reply-To: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14683; i=sven@narfation.org;
 h=from:subject:message-id; bh=Pjjl97IUFA6TDKdX8qpSdI8yWqY31Oa3wJfkNaDzePo=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlcz1iF3aq+6p26kvJjtafQ69Nt9/dona1IzPsc0LPA6
 pT9xCkKHaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJFDUy/DPQifpfwBib3y3M
 urpASOr63ps7TY5U3k9qlI49v1Z3wl5GhreZN2//CVr5+XGSNe/Wlpt6a67F7q9w+V/9zzsxcKV
 hKQMA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: S743XYHSC2XSRIVXFLEEAMNPMHVNWRRR
X-Message-ID-Hash: S743XYHSC2XSRIVXFLEEAMNPMHVNWRRR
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/S743XYHSC2XSRIVXFLEEAMNPMHVNWRRR/>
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

Some function summaries and descriptions no longer match the code.
Correct them, e.g.:

* TT global functions which were described as TT local functions.
* Functions which were described as worker but are only called by one.
* Descriptions of parameters and behavior which no longer exist, like in
  batadv_send_skb_packet() and batadv_forw_packet_bcasts_left().
* Stale names of functions and struct members.

Also drop the descriptions of the tp_meter lookup functions which only
repeat the "Return:" section.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c            | 12 +++++++-----
 net/batman-adv/bat_v.c                 |  3 +--
 net/batman-adv/bat_v_elp.c             |  4 ++--
 net/batman-adv/bat_v_ogm.c             |  2 +-
 net/batman-adv/distributed-arp-table.c |  4 ++--
 net/batman-adv/fragmentation.c         |  4 ++--
 net/batman-adv/hard-interface.c        | 10 +++++-----
 net/batman-adv/multicast_forw.c        |  4 +---
 net/batman-adv/send.c                  | 16 +++-------------
 net/batman-adv/tp_meter.c              | 13 +------------
 net/batman-adv/translation-table.c     | 13 ++++++-------
 11 files changed, 31 insertions(+), 54 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 5c163f61..dde91e8f 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -792,7 +792,8 @@ static bool batadv_iv_ogm_queue_add(struct batadv_priv *bat_priv,
  *
  * Decrement the TTL, apply the hop penalty and queue the OGM for
  * retransmission. OGMs that do not arrive over the best next hop are only
- * forwarded for link-quality measurement reasons (and marked accordingly).
+ * forwarded (and marked accordingly) when they come from a single hop
+ * neighbour, for link-quality measurement reasons.
  */
 static void batadv_iv_ogm_forward(struct batadv_orig_node *orig_node,
 				  const struct ethhdr *ethhdr,
@@ -1892,8 +1893,9 @@ static void batadv_iv_ogm_process(const struct sk_buff *skb, int ogm_offset,
  *  queued forward packet
  * @work: work item embedded in the forward packet
  *
- * Emit the queued OGM forward packet and, for own primary-interface packets,
- * schedule the next periodic OGM. The forward packet is freed afterwards.
+ * Emit the queued OGM forward packet and, for an own OGM sent on its
+ * originating interface, schedule the next periodic OGM. The forward packet is
+ * freed afterwards.
  */
 static void batadv_iv_send_outstanding_bat_ogm_packet(struct work_struct *work)
 {
@@ -2466,8 +2468,8 @@ batadv_iv_ogm_neigh_is_sob(struct batadv_neigh_node *candidate,
 }
 
 /**
- * batadv_iv_iface_enabled() - notification handler for activated interfaces
- * @hard_iface: interface that was just activated
+ * batadv_iv_iface_enabled() - notification handler for enabled interfaces
+ * @hard_iface: interface that was just enabled
  *
  * Set up the per-interface reschedule work and start sending periodic OGMs.
  */
diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 6a2ae751..0e89a6a9 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -234,8 +234,7 @@ batadv_v_neigh_dump_hardif(struct sk_buff *msg, u32 portid, u32 seq,
 }
 
 /**
- * batadv_v_neigh_dump() - Dump the neighbours of a hard interface  into a
- *  message
+ * batadv_v_neigh_dump() - Dump the neighbours into a message
  * @msg: Netlink message to dump into
  * @cb: Control block containing additional options
  * @bat_priv: The bat priv with all the mesh interface information
diff --git a/net/batman-adv/bat_v_elp.c b/net/batman-adv/bat_v_elp.c
index 8b83b077..1ff0aa82 100644
--- a/net/batman-adv/bat_v_elp.c
+++ b/net/batman-adv/bat_v_elp.c
@@ -198,8 +198,8 @@ static bool batadv_v_elp_get_throughput(struct batadv_hardif_neigh_node *neigh,
 }
 
 /**
- * batadv_v_elp_throughput_metric_update() - worker updating the throughput
- *  metric of a single hop neighbour
+ * batadv_v_elp_throughput_metric_update() - update the throughput metric of a
+ *  single hop neighbour
  * @neigh: the neighbour to probe
  */
 static void
diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index 108bb144..87e0a24a 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -268,7 +268,7 @@ static void batadv_v_ogm_queue_on_if(struct sk_buff *skb,
 }
 
 /**
- * batadv_v_ogm_send_meshif() - periodic worker broadcasting the own OGM
+ * batadv_v_ogm_send_meshif() - broadcast the own OGM
  * @bat_priv: the bat priv with all the mesh interface information
  */
 static void batadv_v_ogm_send_meshif(struct batadv_priv *bat_priv)
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index 82f20bcd..d46765d6 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -748,8 +748,8 @@ batadv_dat_select_candidates(struct batadv_priv *bat_priv, __be32 ip_dst,
  * @vid: VLAN identifier
  * @packet_subtype: unicast4addr packet subtype to use
  *
- * This function copies the skb with pskb_copy() and is sent as a unicast packet
- * to each of the selected candidates.
+ * This function copies the skb with pskb_copy_for_clone() and is sent as a
+ * unicast packet to each of the selected candidates.
  *
  * Return: true if the packet is sent to at least one candidate, false
  * otherwise.
diff --git a/net/batman-adv/fragmentation.c b/net/batman-adv/fragmentation.c
index 1224155b..9a529694 100644
--- a/net/batman-adv/fragmentation.c
+++ b/net/batman-adv/fragmentation.c
@@ -470,8 +470,8 @@ int batadv_frag_skb_fwd(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @frag_head: header to use in new fragment
  * @fragment_size: size of new fragment
  *
- * Split the passed skb into two fragments: A new one with size matching the
- * passed mtu and the old one with the rest. The new skb contains data from the
+ * Split the passed skb into two fragments: A new one with @fragment_size bytes
+ * of payload and the old one with the rest. The new skb contains data from the
  * tail of the old skb.
  *
  * Return: the new fragment, NULL on error.
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 20100727..f9e4bbe7 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -724,13 +724,13 @@ void batadv_update_min_mtu(struct net_device *mesh_iface)
 }
 
 /**
- * batadv_hardif_activate_interface() - move a hard interface to the active
- *  state
+ * batadv_hardif_activate_interface() - start activation of a hard interface
  * @hard_iface: the interface that has come up
  *
- * Activate an interface, select it as the primary interface if no
- * primary is currently active and invoke the algorithm-specific
- * activate hook.
+ * Move an inactive interface to BATADV_IF_TO_BE_ACTIVATED, select it as the
+ * primary interface if no primary is currently active and invoke the
+ * algorithm-specific activate hook. The routing algorithm then moves it to
+ * BATADV_IF_ACTIVE.
  */
 static void
 batadv_hardif_activate_interface(struct batadv_hard_iface *hard_iface)
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index cce47391..6c05b367 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -610,8 +610,6 @@ batadv_mcast_forw_push_tvlvs(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * Pushes a batman-adv multicast packet header onto the given skb and sets
  * the provided total TVLV length value in it.
  *
- * Caller needs to ensure enough skb headroom is available.
- *
  * Return: -ENOMEM if there is not enough skb headroom available. Otherwise, on
  * success 0.
  */
@@ -817,7 +815,7 @@ batadv_mcast_forw_shrink_align_offset(unsigned int num_dests_old,
  * by the reduced number of destinations in the multicast tracker TVLV. In
  * particular this updates:
  *
- * The num_dest field of the multicast tracker TVLV.
+ * The num_dests field of the multicast tracker TVLV.
  * The TVLV length field of the according generic TVLV header.
  * The batman-adv multicast packet's total TVLV length field.
  *
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 16e0111a..84fac90d 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -46,11 +46,8 @@ static void batadv_send_outstanding_bcast_packet(struct work_struct *work);
  * @hard_iface: the interface to use to send the packet
  * @dst_addr: the payload destination
  *
- * Send out an already prepared packet to the given neighbor or broadcast it
- * using the specified interface. Either hard_iface or neigh_node must be not
- * NULL.
- * If neigh_node is NULL, then the packet is broadcasted using hard_iface,
- * otherwise it is sent as unicast to the given neighbor.
+ * Send out an already prepared packet to @dst_addr using the specified
+ * interface.
  *
  * Regardless of the return value, the skb is consumed.
  *
@@ -437,7 +434,7 @@ int batadv_send_skb_via_tt_generic(struct batadv_priv *bat_priv,
  * @vid: the vid to be used to search the translation table
  *
  * Look up the currently selected gateway. Wrap the given skb into a batman-adv
- * unicast header and send this frame to this gateway node.
+ * unicast-4addr header and send this frame to this gateway node.
  *
  * The skb is always consumed by this function.
  *
@@ -1005,13 +1002,6 @@ void batadv_send_bcast_packet(struct batadv_priv *bat_priv,
  * batadv_forw_packet_bcasts_left() - check if a retransmission is necessary
  * @forw_packet: the forwarding packet to check
  *
- * Checks whether a given packet has any (re)transmissions left on the provided
- * interface.
- *
- * hard_iface may be NULL: In that case the number of transmissions this skb had
- * so far is compared with the maximum amount of retransmissions independent of
- * any interface instead.
- *
  * Return: True if (re)transmissions are left, false otherwise.
  */
 static bool
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index 52271848..714f7af4 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -259,9 +259,6 @@ static void batadv_tp_batctl_error_notify(enum batadv_tp_meter_reason reason,
  * @bat_priv: the bat priv with all the mesh interface information
  * @dst: the other endpoint MAC address to look for
  *
- * Look for a tp_vars object matching dst as end_point and return it after
- * having increment the refcounter. Return NULL is not found
- *
  * Return: matching tp_vars or NULL when no tp_vars with @dst was found.
  * The returned object has an increased refcounter.
  */
@@ -324,10 +321,6 @@ static bool batadv_tp_list_active(struct batadv_priv *bat_priv, const u8 *dst)
  * @dst: the other endpoint MAC address to look for
  * @session: session identifier
  *
- * Look for a tp_vars object matching dst as end_point, session as tp meter
- * session and return it after having increment the refcounter. Return NULL
- * is not found
- *
  * Return: matching tp_vars or NULL when no tp_vars was found.
  * The returned object has an increased refcounter.
  */
@@ -1208,10 +1201,6 @@ void batadv_tp_stop(struct batadv_priv *bat_priv, const u8 *dst,
  * @dst: the other endpoint MAC address to look for
  * @session: session identifier
  *
- * Look for a tp_vars object matching dst as end_point, session as tp meter
- * session and return it after having increment the refcounter. Return NULL
- * is not found
- *
  * Return: matching tp_vars or NULL when no tp_vars was found.
  * The returned object has an increased refcounter.
  */
@@ -1299,7 +1288,7 @@ static void batadv_tp_reset_receiver_timer(struct batadv_tp_receiver *tp_vars)
 
 /**
  * batadv_tp_receiver_shutdown() - stop a tp meter receiver when timeout is
- *  reached without received ack
+ *  reached without received message
  * @t: address to timer_list inside tp_vars
  */
 static void batadv_tp_receiver_shutdown(struct timer_list *t)
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index a2bc0aee..357b7d5c 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -2756,7 +2756,7 @@ batadv_transtable_best_orig(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_tt_global_dump_subentry() - Dump all TT local entries into a message
+ * batadv_tt_global_dump_subentry() - Dump one TT orig entry into a message
  * @msg: Netlink message to dump into
  * @portid: Port making netlink request
  * @seq: Sequence number of netlink message
@@ -2865,7 +2865,7 @@ batadv_tt_global_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
 }
 
 /**
- * batadv_tt_global_dump_bucket() - Dump one TT local bucket into a message
+ * batadv_tt_global_dump_bucket() - Dump one TT global bucket into a message
  * @msg: Netlink message to dump into
  * @portid: Port making netlink request
  * @seq: Sequence number of netlink message
@@ -3440,7 +3440,7 @@ struct batadv_orig_node *batadv_transtable_search(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_tt_global_crc() - calculates the checksum of the local table belonging
+ * batadv_tt_global_crc() - calculates the checksum of the global table belonging
  *  to the given orig_node
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: originator for which the CRC should be computed
@@ -3781,8 +3781,7 @@ static bool batadv_tt_local_valid(void *entry_ptr,
  * @flags: a pointer to store TT flags for this client to
  *
  * Checks the validity of the given global TT entry. If it is, then the provided
- * flags pointer is updated either with the common (summed) TT flags if data_ptr
- * is NULL or the specific, per originator TT flags otherwise.
+ * flags pointer is updated with the per originator TT flags of @data_ptr.
  *
  * Return: true if the entry is valid and announced by @data_ptr, false
  * otherwise.
@@ -5219,8 +5218,8 @@ bool batadv_tt_add_temporary_global_entry(struct batadv_priv *bat_priv,
  *  maximum packet size that can be transported through the mesh
  * @mesh_iface: netdev struct of the mesh interface
  *
- * Remove entries older than 'timeout' and half timeout if more entries need
- * to be removed.
+ * Remove entries older than half of BATADV_TT_LOCAL_TIMEOUT and halve the
+ * timeout again if more entries need to be removed.
  */
 void batadv_tt_local_resize_to_mtu(struct net_device *mesh_iface)
 {

-- 
2.47.3

