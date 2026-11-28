Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F068606A31F
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=0dq4+fXy
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id BC28684625
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:34:42 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876482;
 b=DGJMCYvtlTnYvWMsCSL0vDOkBm9IJ+IrC7ktaEZquy/2+pMfNxnQ2GsAO13l4AWZ5WTSC
 g/cN5ty/TkN6JjPzfEgezi9VaPt5UDHU45Smq9/zaFBsWCNHIcIH5CbJEpHLZ6qiiMZ08zx
 gkm8qHbRwf3As2MWTOsK+4PI6bUOTrE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876482; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=YT1TywGy0bOKULF2n+jtEke/bSZwU26YuSfNMV1vYUA=;
 b=G1dtOtvxUX6rIvFVymUcu5oO7AkkBrQAvjD57P3xdo6uRUxWmjAt8E32VDBrLRAaXSi5P
 PB0w2ySWQzSO39AjFi9TxlfPsGLDih9+qTwiCUchcovByja7tg5cszm+OFOBmMc19THQxBt
 bMpKx7TsCbmTmGZvhYFyzE8tIvyo2aU=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 3734984184
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:32:51 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876381;
	b=in8xPRH994ptp4HauRGwTAYqNkshypSUgpMZFfylbU8rqaGM3emA1bC2qLdRZmJsKXRxOe
	19tKtrW4tyfEmo37v9gQK8/UAL88Ej2jpjfio7ffBKc7z2kkm95lL4tD3kK/X1y343yA2f
	ewKiHKroN3cD+MuXEbnGKBrWjr1V+6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YT1TywGy0bOKULF2n+jtEke/bSZwU26YuSfNMV1vYUA=;
	b=UI+drec0FYZaSsf6nnzDoDKtouxs+pnWtOa5s2HLByXpy3Vn04/9zjov7hip+qzdJtwrw9
	JdIee7Y0woFEbyl7lzxXpH4kQ0wYTNw4tjpJhdhb7HygpZKPbWuHjonD6J/y4vgpnG+B2S
	NyvE4gKUPLmt/JtVzSPoirzmtWkJOSU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=0dq4+fXy;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 9FC2220581;
	Sat, 28 Nov 2026 14:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YT1TywGy0bOKULF2n+jtEke/bSZwU26YuSfNMV1vYUA=;
	b=0dq4+fXy2VixVB1DamZ6s3CpHtY4Hl/+GyOGK2aocoNolMNIKu+2R3aAbHzLO8B6LjKP4T
	/NipqaVHLOCpVBkXnGzjn3QIncbBAKXcUwZIhvfwenRUscE4WDnOesPCu6g4utvJ8JKtMN
	khtmwZnkIm4kXRDLaUYCeRZkVdoVLik=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 15:32:38 +0100
Subject: [PATCH batadv 3/9] batman-adv: correct kernel-doc of function
 parameters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kdoc-further-cleanups-v1-3-625367a19853@narfation.org>
References: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
In-Reply-To: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14960; i=sven@narfation.org;
 h=from:subject:message-id; bh=WOPn2HX/0ora/tlZc2AgO75YTMckOk/mQqkA56OD4Uw=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlcz1h7fs26I3dxr8Gq7j28Sm3yO2Zr+mfvjZ9UsHYZh
 +5K/gL5jlIWBjEuBlkxRZY9V/LPb2Z/K/952sejMHNYmUCGMHBxCsBEtpYyMuySCLYTD7a5xnxp
 qqpUlFjPN9F3728dsWP80OJaN+n8OklGhrPveZYFTv9w+77cHEHXnN+ZM9brWLb3xN6WmhFzPCo
 nkx8A
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: DG53JOMNL6H3VDSK3A6MKPJRS4542K4Q
X-Message-ID-Hash: DG53JOMNL6H3VDSK3A6MKPJRS4542K4Q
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/DG53JOMNL6H3VDSK3A6MKPJRS4542K4Q/>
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

Some parameter descriptions don't match the code. They were copied from
similar functions or not updated when the code changed. Correct them,
e.g.:

* Swapped backbone and claim address in batadv_handle_claim().
* Inverted meaning of @is_unsnoopable.
* @best, which marks the best neighbour and not the best originator.
* @tvlv_value of handlers which don't receive gateway data.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c            |  2 +-
 net/batman-adv/bat_v.c                 |  2 +-
 net/batman-adv/bridge_loop_avoidance.c | 10 +++++-----
 net/batman-adv/distributed-arp-table.c |  9 +++++----
 net/batman-adv/mesh-interface.c        |  2 +-
 net/batman-adv/multicast.c             |  6 +++---
 net/batman-adv/multicast_forw.c        |  2 +-
 net/batman-adv/originator.c            |  2 +-
 net/batman-adv/routing.c               |  2 +-
 net/batman-adv/send.c                  |  2 +-
 net/batman-adv/translation-table.c     | 12 ++++++------
 net/batman-adv/tvlv.c                  |  2 +-
 12 files changed, 27 insertions(+), 26 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 7f64ce72..5c163f61 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -2035,7 +2035,7 @@ batadv_iv_ogm_neigh_get_tq_avg(struct batadv_neigh_node *neigh_node,
  * @if_outgoing: Limit dump to entries with this outgoing interface
  * @orig_node: Originator to dump
  * @neigh_node: Single hops neighbour
- * @best: Is the best originator
+ * @best: Is the best neighbour
  *
  * Return: Error code, or 0 on success
  */
diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 8de71a2c..6a2ae751 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -291,7 +291,7 @@ batadv_v_neigh_dump(struct sk_buff *msg, struct netlink_callback *cb,
  * @if_outgoing: Limit dump to entries with this outgoing interface
  * @orig_node: Originator to dump
  * @neigh_node: Single hops neighbour
- * @best: Is the best originator
+ * @best: Is the best neighbour
  *
  * Return: Error code, or 0 on success
  */
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index cbf448dc..2d05c5b9 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -581,7 +581,7 @@ batadv_bla_update_own_backbone_gw(struct batadv_priv *bat_priv,
 /**
  * batadv_bla_answer_request() - answer a bla request by sending own claims
  * @bat_priv: the bat priv with all the mesh interface information
- * @primary_if: interface where the request came on
+ * @primary_if: the selected primary interface
  * @vid: the vid where the request came on
  *
  * Repeat all of our own claims, and finally send an ANNOUNCE frame
@@ -974,8 +974,8 @@ static bool batadv_handle_unclaim(struct batadv_priv *bat_priv,
  * batadv_handle_claim() - check for CLAIM frame
  * @bat_priv: the bat priv with all the mesh interface information
  * @primary_if: the primary hard interface of this batman mesh interface
- * @backbone_addr: originator address of the backbone (Ethernet Source)
- * @claim_addr: client mac address to be claimed (ARP sender HW MAC)
+ * @backbone_addr: originator address of the backbone (ARP sender HW MAC)
+ * @claim_addr: client mac address to be claimed (Ethernet Source)
  * @vid: the VLAN ID of the frame
  *
  * Return: true if handled
@@ -1834,7 +1834,7 @@ bool batadv_bla_is_backbone_gw_orig(struct batadv_priv *bat_priv,
  * batadv_bla_is_backbone_gw() - check if originator is a backbone gw for a VLAN
  * @skb: the frame to be checked
  * @orig_node: the orig_node of the frame
- * @hdr_size: maximum length of the frame
+ * @hdr_size: size of the batman-adv header preceding the ethernet header
  *
  * Warning: This function may reallocate the skb data buffer via
  * pskb_may_pull()/batadv_get_vid()/... Any pointer into the skb data (e.g.
@@ -1899,7 +1899,7 @@ void batadv_bla_free(struct batadv_priv *bat_priv)
  * batadv_bla_loopdetect_check() - check and handle a detected loop
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the packet to check
- * @primary_if: interface where the request came on
+ * @primary_if: the selected primary interface
  * @vid: the VLAN ID of the frame
  *
  * Checks if this packet is a loop detect frame which has been sent by us,
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index 96c62d29..82f20bcd 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -217,7 +217,7 @@ static bool batadv_dat_to_purge(struct batadv_dat_entry *dat_entry)
  * @to_purge: function in charge to decide whether an entry has to be purged or
  *	      not. This function takes the dat_entry as argument and has to
  *	      returns a boolean value: true is the entry has to be deleted,
- *	      false otherwise
+ *	      false otherwise. NULL deletes all entries
  *
  * Loops over each entry in the DAT local storage and deletes it if and only if
  * the to_purge function passed as argument returns true.
@@ -581,7 +581,7 @@ static void batadv_dbg_arp(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @max: current round max address
  * @last_max: address of the last selected candidate
  * @candidate: orig_node under evaluation
- * @max_orig_node: last selected candidate
+ * @max_orig_node: current round max candidate
  *
  * Return: true if the node has been elected as next candidate or false
  * otherwise.
@@ -857,7 +857,7 @@ void batadv_dat_status_update(struct net_device *net_dev)
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig: the orig_node of the ogm
  * @flags: flags indicating the tvlv state (see batadv_tvlv_handler_flags)
- * @tvlv_value: tvlv buffer containing the gateway data
+ * @tvlv_value: tvlv buffer (unused, the dat container is empty)
  * @tvlv_value_len: tvlv buffer length
  */
 static void batadv_dat_tvlv_ogm_handler_v1(struct batadv_priv *bat_priv,
@@ -1152,7 +1152,8 @@ static u16 batadv_arp_get_type(struct batadv_priv *bat_priv,
 /**
  * batadv_dat_get_vid() - extract the VLAN identifier from skb if any
  * @skb: the buffer containing the packet to extract the VID from
- * @hdr_size: the size of the batman-adv header encapsulating the packet
+ * @hdr_size: the size of the batman-adv header encapsulating the packet,
+ *  increased by VLAN_HLEN if the packet is vlan tagged
  *
  * The caller must ensure that at least @hdr_size + ETH_HLEN bytes are
  * accessible after skb->data.
diff --git a/net/batman-adv/mesh-interface.c b/net/batman-adv/mesh-interface.c
index 90c30453..f2197748 100644
--- a/net/batman-adv/mesh-interface.c
+++ b/net/batman-adv/mesh-interface.c
@@ -1094,7 +1094,7 @@ static void batadv_meshif_free(struct net_device *dev)
 
 /**
  * batadv_meshif_init_early() - early stage initialization of mesh interface
- * @dev: registered network device to modify
+ * @dev: network device to modify
  */
 static void batadv_meshif_init_early(struct net_device *dev)
 {
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index 2656f88f..147bb39b 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -993,7 +993,7 @@ static bool batadv_mcast_is_report_ipv4(struct sk_buff *skb)
  *  potential
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the IPv4 packet to check
- * @is_unsnoopable: stores whether the destination is snoopable
+ * @is_unsnoopable: stores whether the destination is unsnoopable
  * @is_routable: stores ETH_P_IP when destination is routable
  *
  * Checks whether the given IPv4 packet has the potential to be forwarded with a
@@ -1061,7 +1061,7 @@ static bool batadv_mcast_is_report_ipv6(struct sk_buff *skb)
  *  potential
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the IPv6 packet to check
- * @is_unsnoopable: stores whether the destination is snoopable
+ * @is_unsnoopable: stores whether the destination is unsnoopable
  * @is_routable: stores ETH_P_IPV6 when destination is routable
  *
  * Checks whether the given IPv6 packet has the potential to be forwarded with a
@@ -1103,7 +1103,7 @@ static int batadv_mcast_forw_mode_check_ipv6(struct batadv_priv *bat_priv,
  * batadv_mcast_forw_mode_check() - check for optimized forwarding potential
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the multicast frame to check
- * @is_unsnoopable: stores whether the destination is snoopable
+ * @is_unsnoopable: stores whether the destination is unsnoopable
  * @is_routable: stores the protocol (ETH_P_IP or ETH_P_IPV6) if the destination
  *  is routable
  *
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index be5eac9e..cce47391 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -1175,7 +1175,7 @@ bool batadv_mcast_forw_push(struct batadv_priv *bat_priv, struct sk_buff *skb,
 /**
  * batadv_mcast_forw_mcsend() - send a self prepared batman-adv multicast packet
  * @bat_priv: the bat priv with all the mesh interface information
- * @skb: the multicast packet to encapsulate and send
+ * @skb: the multicast packet to send
  *
  * Transmits a batman-adv multicast packet that was locally prepared and
  * consumes/frees it.
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index 8f4c0553..3e43c218 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -1028,7 +1028,7 @@ struct batadv_orig_node *batadv_orig_node_new(struct batadv_priv *bat_priv,
 /**
  * batadv_purge_neigh_ifinfo() - purge obsolete ifinfo entries from neighbor
  * @bat_priv: the bat priv with all the mesh interface information
- * @neigh: orig node which is to be checked
+ * @neigh: neighbor which is to be checked
  */
 static void
 batadv_purge_neigh_ifinfo(struct batadv_priv *bat_priv,
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index 821fb5ad..ad081d88 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -1001,7 +1001,7 @@ static bool batadv_check_unicast_ttvn(struct batadv_priv *bat_priv,
 /**
  * batadv_recv_unhandled_unicast_packet() - receive and process packets which
  *	are in the unicast number space but not yet known to the implementation
- * @skb: unicast tvlv packet to process
+ * @skb: unicast packet to process
  * @recv_if: pointer to interface this packet was received on
  *
  * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 72d01bfd..16e0111a 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -43,7 +43,7 @@ static void batadv_send_outstanding_bcast_packet(struct work_struct *work);
 /**
  * batadv_send_skb_packet() - send an already prepared packet
  * @skb: the packet to send
- * @hard_iface: the interface to use to send the broadcast packet
+ * @hard_iface: the interface to use to send the packet
  * @dst_addr: the payload destination
  *
  * Send out an already prepared packet to the given neighbor or broadcast it
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 9c63572d..a2bc0aee 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -632,7 +632,7 @@ static void batadv_tt_global_size_mod(struct batadv_orig_node *orig_node,
 /**
  * batadv_tt_global_size_inc() - increase by one the global table size for the
  *  given vid
- * @orig_node: the originator which global table size has to be decreased
+ * @orig_node: the originator which global table size has to be increased
  * @vid: the vlan identifier
  */
 static void batadv_tt_global_size_inc(struct batadv_orig_node *orig_node,
@@ -2824,7 +2824,7 @@ batadv_tt_global_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
  * @seq: Sequence number of netlink message
  * @bat_priv: The bat priv with all the mesh interface information
  * @common: tt local & tt global common data
- * @sub_s: Number of entries to skip
+ * @sub_s: Number of orig entries to skip
  *
  * This function assumes the caller holds rcu_read_lock().
  *
@@ -2872,7 +2872,7 @@ batadv_tt_global_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
  * @bat_priv: The bat priv with all the mesh interface information
  * @head: Pointer to the list containing the global tt entries
  * @idx_s: Number of entries to skip
- * @sub: Number of entries to skip
+ * @sub: Number of orig entries to skip in the first entry
  *
  * Return: Error code, or 0 on success
  */
@@ -3777,7 +3777,7 @@ static bool batadv_tt_local_valid(void *entry_ptr,
 /**
  * batadv_tt_global_valid() - verify global tt entry and get flags
  * @entry_ptr: to be checked global tt entry
- * @data_ptr: an orig_node object (may be NULL)
+ * @data_ptr: the orig_node which has to announce the entry
  * @flags: a pointer to store TT flags for this client to
  *
  * Checks the validity of the given global TT entry. If it is, then the provided
@@ -4486,7 +4486,7 @@ bool batadv_is_my_client(struct batadv_priv *bat_priv, const u8 *addr,
 /**
  * batadv_handle_tt_response() - process incoming tt reply
  * @bat_priv: the bat priv with all the mesh interface information
- * @tt_data: tt data containing the tt request information
+ * @tt_data: tt data containing the tt response information
  * @resp_src: mac address of tt reply sender
  * @num_entries: number of tt change entries appended to the tt data
  */
@@ -5263,7 +5263,7 @@ void batadv_tt_local_resize_to_mtu(struct net_device *mesh_iface)
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig: the orig_node of the ogm
  * @flags: flags indicating the tvlv state (see batadv_tvlv_handler_flags)
- * @tvlv_value: tvlv buffer containing the gateway data
+ * @tvlv_value: tvlv buffer containing the tt data
  * @tvlv_value_len: tvlv buffer length
  */
 static void batadv_tt_tvlv_ogm_handler_v1(struct batadv_priv *bat_priv,
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index 2d367dce..caab5ffa 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -214,7 +214,7 @@ static void batadv_tvlv_container_remove(struct batadv_priv *bat_priv,
  *  provided type and version (both need to match)
  * @bat_priv: the bat priv with all the mesh interface information
  * @type: tvlv container type to unregister
- * @version: tvlv container type to unregister
+ * @version: tvlv container version to unregister
  */
 void batadv_tvlv_container_unregister(struct batadv_priv *bat_priv,
 				      u8 type, u8 version)

-- 
2.47.3

