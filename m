Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE53606A32D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=b4hjauTI
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id B25D7832A2
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:22:48 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750568;
 b=Rgf2UlYrdaPStzsHr7TwRISevTXJaySZh4LZD+Y+lM1jKBHYJq2479WiE44CxpbZgQS3z
 SMXQMq4x/mZLonGWG9brH56RS8AP9uVWsEQ7z7i9eM9oOIbwG3ZB3Mr1YPYTnLSArNnDdPV
 SDKeyK8XyuVVFlkdrJVrUl53qcHsxVU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750568; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=5Ksx9asRcUOA9VRBUc8v3Wj0O350wfdcfd7sAdWgsl4=;
 b=0kXIt0m726BjPtfzL6k/hBFyjBFZuBmdOSM1jvcxuKhDPExB97eN31BTnZGvdL2yZeX/n
 rJhHkzCnzGNdiBk/F/9h68Q/zaQyrIUVlafaevS+2ZlcThNbX1T9NSO55tFJbir6EExK1Yh
 tCEJuVf6cVgeekZ8EI25fEcNQcWhjQk=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id AAE16847C5
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:18:01 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750281;
	b=cetGSWbkwj33VnOBu12HA8nW7XO2+ABal+IsN6hDtw2oous12yw8Z0McehRBEXHjjWyRId
	QWebVaZ3Q3kWhbfyVuZtSAQIDvnyKBWrE9f6H9viZoOPWFtrmCWi6JXQ1UaGcucvAdJjdV
	9Mzc8pXTIghHEsHXUG9G/jufHgB7XQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750281;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5Ksx9asRcUOA9VRBUc8v3Wj0O350wfdcfd7sAdWgsl4=;
	b=ewGX6aoSpBsQC0wDrIpFvmdks8HNdZhgLvge+IJ6kgzC7U7UFx7ItuIe/+OxTtV25RDVEC
	p7Q1LbpkxXu6iPwHh3D4kNdr7kUx+WYN94cHk6DZFYZZkKiGwd5wCTU6J4vNTp3Rn3Kd4C
	PM+QQSlbPOYgOizVzbldIUU+35n44IE=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=b4hjauTI;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 57CF0203B7;
	Tue, 08 Dec 2026 17:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750281;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5Ksx9asRcUOA9VRBUc8v3Wj0O350wfdcfd7sAdWgsl4=;
	b=b4hjauTINYjMPV+i5Nx9AtscfbGZBkn4iWof2kOJ8tMIkxqhiCg3qV7IUAOhX/vpHVEPv3
	JTzGVmHbu6RtSxQ+P8NUOU+bT1adXiVt5ejJxDbFZFpzc5knLTiblcdiV5FIbIW12EXX0Y
	3S5CttPI5YYDzbzf/WhDbotlTnX8H4Q=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:28 +0100
Subject: [PATCH batadv v2 10/11] batman-adv: align continuation lines of
 kernel-doc descriptions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-10-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=77673; i=sven@narfation.org;
 h=from:subject:message-id; bh=9rLMEN8JotPK6LzVRRE8EM5JALmr1KbIu5slSHiFo9A=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1kuNNsYv1Vb8lfb+250DZm1S71PsveXncW+M1CnV7
 51Z0Puqo5SFQYyLQVZMkWXPlfzzm9nfyn+e9vEozBxWJpAhDFycAjAR8VJGht8LziS+mcHt1cZw
 98Jy+dgtZ5afOWWlsTRL9Ctv09KHwScY/rulBO2Kc3z90It9bat3PNsDO681M9Ofnbm0boqU7lk
 1DnYA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: EYRHUJZ6G4VUOYIS2FNJGB2JRNEOA7LB
X-Message-ID-Hash: EYRHUJZ6G4VUOYIS2FNJGB2JRNEOA7LB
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/EYRHUJZ6G4VUOYIS2FNJGB2JRNEOA7LB/>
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

Documentation/doc-guide/kernel-doc.rst expects that a multi-line
description of a parameter or member continues in the column of the first
line:

  * @argument: some long description
  *            that continues on next lines

The batman-adv kernel-doc blocks instead indented the following lines with
one extra space. Align them with the description and wrap the text again
where it no longer fits in 80 columns.

A description behind a long enum value name would only get a very narrow
column this way. The second form of the guide is used when less than 40
columns are left:

  * @argument:
  *	some long description
  *	that continues on next lines

In-line member comments are different. kernel-doc does not strip the
leading spaces of their continuation lines. Aligned (or indented) lines
would be parsed by ReST as a nested definition list. The continuation lines
of in-line member comments therefore start directly after the asterisk:

  /**
   * @member: some long description
   * that continues on next lines
   */

The two lines of the @mtu_set_by_user description are separate statements.
They are joined as two sentences to keep the locking rule readable.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 include/uapi/linux/batadv_packet.h     |  50 ++++---
 include/uapi/linux/batman_adv.h        |  74 +++++-----
 net/batman-adv/bat_iv_ogm.c            |   6 +-
 net/batman-adv/bat_v.c                 |   4 +-
 net/batman-adv/bat_v_elp.c             |   3 +-
 net/batman-adv/bitarray.c              |   2 +-
 net/batman-adv/bridge_loop_avoidance.c |   6 +-
 net/batman-adv/distributed-arp-table.c |   8 +-
 net/batman-adv/gateway_client.c        |   4 +-
 net/batman-adv/hard-interface.c        |   2 +-
 net/batman-adv/hard-interface.h        |   4 +-
 net/batman-adv/hash.h                  |   6 +-
 net/batman-adv/main.c                  |   4 +-
 net/batman-adv/multicast.c             |  20 +--
 net/batman-adv/multicast.h             |   6 +-
 net/batman-adv/multicast_forw.c        |  14 +-
 net/batman-adv/netlink.c               |  12 +-
 net/batman-adv/originator.c            |  10 +-
 net/batman-adv/routing.c               |   6 +-
 net/batman-adv/send.c                  |   4 +-
 net/batman-adv/translation-table.c     |  54 +++----
 net/batman-adv/tvlv.c                  |  18 +--
 net/batman-adv/types.h                 | 249 ++++++++++++++++-----------------
 23 files changed, 286 insertions(+), 280 deletions(-)

diff --git a/include/uapi/linux/batadv_packet.h b/include/uapi/linux/batadv_packet.h
index d57b8e2d1af7..e776049676a6 100644
--- a/include/uapi/linux/batadv_packet.h
+++ b/include/uapi/linux/batadv_packet.h
@@ -38,9 +38,9 @@
  * @BATADV_MCAST: multicast packet with multiple destination addresses
  * @BATADV_UNICAST: unicast packets carrying unicast payload traffic
  * @BATADV_UNICAST_FRAG: unicast packets carrying a fragment of the original
- *     payload packet
- * @BATADV_UNICAST_4ADDR: unicast packet including the originator address of
- *     the sender
+ *                       payload packet
+ * @BATADV_UNICAST_4ADDR: unicast packet including the originator address of the
+ *                        sender
  * @BATADV_ICMP: unicast packet like IP ICMP used for ping or traceroute
  * @BATADV_UNICAST_TVLV: unicast packet carrying TVLV containers
  */
@@ -83,10 +83,12 @@ enum batadv_subtype {
 /**
  * enum batadv_iv_flags - flags used in B.A.T.M.A.N. IV OGM packets
  * @BATADV_NOT_BEST_NEXT_HOP: flag is set when the ogm packet is forwarded and
- *  was previously received from someone other than the best neighbor.
+ *                            was previously received from someone other than
+ *                            the best neighbor.
  * @BATADV_PRIMARIES_FIRST_HOP: flag unused.
- * @BATADV_DIRECTLINK: flag is for the first hop or if rebroadcasted from a
- *     one hop neighbor on the interface where it was originally received.
+ * @BATADV_DIRECTLINK: flag is for the first hop or if rebroadcasted from a one
+ *                     hop neighbor on the interface where it was originally
+ *                     received.
  */
 enum batadv_iv_flags {
 	BATADV_NOT_BEST_NEXT_HOP   = 1UL << 0,
@@ -100,7 +102,7 @@ enum batadv_iv_flags {
  * @BATADV_DESTINATION_UNREACHABLE: failure when route to destination not found
  * @BATADV_ECHO_REQUEST: request @BATADV_ECHO_REPLY from destination
  * @BATADV_TTL_EXCEEDED: error after @BATADV_ECHO_REQUEST traversed too many
- *  hops
+ *                       hops
  * @BATADV_PARAMETER_PROBLEM: return code for malformed messages
  * @BATADV_TP: throughput meter packet
  */
@@ -116,18 +118,22 @@ enum batadv_icmp_packettype {
 /**
  * enum batadv_mcast_flags - flags for multicast capabilities and settings
  * @BATADV_MCAST_WANT_ALL_UNSNOOPABLES: we want all packets destined for
- *  224.0.0.0/24 or ff02::1
- * @BATADV_MCAST_WANT_ALL_IPV4: we want all IPv4 multicast packets
- *  (both link-local and routable ones)
- * @BATADV_MCAST_WANT_ALL_IPV6: we want all IPv6 multicast packets
- *  (both link-local and routable ones)
+ *                                      224.0.0.0/24 or ff02::1
+ * @BATADV_MCAST_WANT_ALL_IPV4: we want all IPv4 multicast packets (both
+ *                              link-local and routable ones)
+ * @BATADV_MCAST_WANT_ALL_IPV6: we want all IPv6 multicast packets (both
+ *                              link-local and routable ones)
  * @BATADV_MCAST_WANT_NO_RTR4: we have no IPv4 multicast router and therefore
- * only need routable IPv4 multicast packets we signed up for explicitly
+ *                             only need routable IPv4 multicast packets we
+ *                             signed up for explicitly
  * @BATADV_MCAST_WANT_NO_RTR6: we have no IPv6 multicast router and therefore
- * only need routable IPv6 multicast packets we signed up for explicitly
+ *                             only need routable IPv6 multicast packets we
+ *                             signed up for explicitly
  * @BATADV_MCAST_HAVE_MC_PTYPE_CAPA: we can parse, receive and forward
- * batman-adv multicast packets with a multicast tracker TVLV. And all our
- * hard interfaces have an MTU of at least 1280 bytes.
+ *                                   batman-adv multicast packets with a
+ *                                   multicast tracker TVLV. And all our hard
+ *                                   interfaces have an MTU of at least 1280
+ *                                   bytes.
  */
 enum batadv_mcast_flags {
 	BATADV_MCAST_WANT_ALL_UNSNOOPABLES	= 1UL << 0,
@@ -348,9 +354,9 @@ struct batadv_icmp_packet {
  * @session: TP session identifier
  * @seqno: the TP sequence number
  * @timestamp: time when the packet has been sent. This value is filled in a
- *  TP_MSG and echoed back in the next TP_ACK so that the sender can compute the
- *  RTT. Since it is read only by the host which wrote it, there is no need to
- *  store it using network order
+ *             TP_MSG and echoed back in the next TP_ACK so that the sender can
+ *             compute the RTT. Since it is read only by the host which wrote
+ *             it, there is no need to store it using network order
  */
 struct batadv_icmp_tp_packet {
 	__u8   packet_type;
@@ -625,7 +631,7 @@ struct batadv_tvlv_tt_vlan_data {
  * @flags: translation table flags (see &enum batadv_tt_data_flags)
  * @ttvn: translation table version number
  * @num_vlan: number of announced VLANs. In the TVLV this struct is followed by
- *  one &struct batadv_tvlv_tt_vlan_data object per announced vlan
+ *            one &struct batadv_tvlv_tt_vlan_data object per announced vlan
  * @vlan_data: array of &struct batadv_tvlv_tt_vlan_data objects
  */
 struct batadv_tvlv_tt_data {
@@ -637,8 +643,8 @@ struct batadv_tvlv_tt_data {
 
 /**
  * struct batadv_tvlv_tt_change - translation table diff data
- * @flags: status indicators concerning the non-mesh client (see
- *  &enum batadv_tt_client_flags)
+ * @flags: status indicators concerning the non-mesh client (see &enum
+ *         batadv_tt_client_flags)
  * @reserved: reserved for alignment; also see note on reserved space
  * @addr: mac address of non-mesh client that triggered this tt change
  * @vid: VLAN identifier
diff --git a/include/uapi/linux/batman_adv.h b/include/uapi/linux/batman_adv.h
index 52a778e9ba83..3462adddaf8c 100644
--- a/include/uapi/linux/batman_adv.h
+++ b/include/uapi/linux/batman_adv.h
@@ -348,68 +348,68 @@ enum batadv_nl_attrs {
 
 	/**
 	 * @BATADV_ATTR_AGGREGATED_OGMS_ENABLED: whether the batman protocol
-	 *  messages of the mesh interface shall be aggregated or not.
+	 * messages of the mesh interface shall be aggregated or not.
 	 */
 	BATADV_ATTR_AGGREGATED_OGMS_ENABLED,
 
 	/**
 	 * @BATADV_ATTR_AP_ISOLATION_ENABLED: whether the data traffic going
-	 *  from a wireless client to another wireless client will be silently
-	 *  dropped.
+	 * from a wireless client to another wireless client will be silently
+	 * dropped.
 	 */
 	BATADV_ATTR_AP_ISOLATION_ENABLED,
 
 	/**
 	 * @BATADV_ATTR_ISOLATION_MARK: the isolation mark which is used to
-	 *  classify clients as "isolated" by the Extended Isolation feature.
+	 * classify clients as "isolated" by the Extended Isolation feature.
 	 */
 	BATADV_ATTR_ISOLATION_MARK,
 
 	/**
 	 * @BATADV_ATTR_ISOLATION_MASK: the isolation (bit)mask which is used to
-	 *  classify clients as "isolated" by the Extended Isolation feature.
+	 * classify clients as "isolated" by the Extended Isolation feature.
 	 */
 	BATADV_ATTR_ISOLATION_MASK,
 
 	/**
 	 * @BATADV_ATTR_BONDING_ENABLED: whether the data traffic going through
-	 *  the mesh will be sent using multiple interfaces at the same time.
+	 * the mesh will be sent using multiple interfaces at the same time.
 	 */
 	BATADV_ATTR_BONDING_ENABLED,
 
 	/**
 	 * @BATADV_ATTR_BRIDGE_LOOP_AVOIDANCE_ENABLED: whether the bridge loop
-	 *  avoidance feature is enabled. This feature detects and avoids loops
-	 *  between the mesh and devices bridged with the mesh interface
+	 * avoidance feature is enabled. This feature detects and avoids loops
+	 * between the mesh and devices bridged with the mesh interface
 	 */
 	BATADV_ATTR_BRIDGE_LOOP_AVOIDANCE_ENABLED,
 
 	/**
 	 * @BATADV_ATTR_DISTRIBUTED_ARP_TABLE_ENABLED: whether the distributed
-	 *  arp table feature is enabled. This feature uses a distributed hash
-	 *  table to answer ARP requests without flooding the request through
-	 *  the whole mesh.
+	 * arp table feature is enabled. This feature uses a distributed hash
+	 * table to answer ARP requests without flooding the request through
+	 * the whole mesh.
 	 */
 	BATADV_ATTR_DISTRIBUTED_ARP_TABLE_ENABLED,
 
 	/**
 	 * @BATADV_ATTR_FRAGMENTATION_ENABLED: whether the data traffic going
-	 *  through the mesh will be fragmented or silently discarded if the
-	 *  packet size exceeds the outgoing interface MTU.
+	 * through the mesh will be fragmented or silently discarded if the
+	 * packet size exceeds the outgoing interface MTU.
 	 */
 	BATADV_ATTR_FRAGMENTATION_ENABLED,
 
 	/**
 	 * @BATADV_ATTR_GW_BANDWIDTH_DOWN: defines the download bandwidth which
-	 *  is propagated by this node if @BATADV_ATTR_GW_MODE was set
-	 *  to 'server'.
+	 * is propagated by this node if @BATADV_ATTR_GW_MODE was set
+	 * to 'server'.
 	 */
 	BATADV_ATTR_GW_BANDWIDTH_DOWN,
 
 	/**
 	 * @BATADV_ATTR_GW_BANDWIDTH_UP: defines the upload bandwidth which
-	 *  is propagated by this node if @BATADV_ATTR_GW_MODE was set
-	 *  to 'server'.
+	 * is propagated by this node if @BATADV_ATTR_GW_MODE was set
+	 * to 'server'.
 	 */
 	BATADV_ATTR_GW_BANDWIDTH_UP,
 
@@ -421,55 +421,55 @@ enum batadv_nl_attrs {
 
 	/**
 	 * @BATADV_ATTR_GW_SEL_CLASS: defines the selection criteria this node
-	 *  will use to choose a gateway if gw_mode was set to 'client'.
+	 * will use to choose a gateway if gw_mode was set to 'client'.
 	 */
 	BATADV_ATTR_GW_SEL_CLASS,
 
 	/**
 	 * @BATADV_ATTR_HOP_PENALTY: defines the penalty which will be applied
-	 *  to an originator message's tq-field on every hop and/or per
-	 *  hard interface
+	 * to an originator message's tq-field on every hop and/or per
+	 * hard interface
 	 */
 	BATADV_ATTR_HOP_PENALTY,
 
 	/**
 	 * @BATADV_ATTR_LOG_LEVEL: bitmask with to define which debug messages
-	 *  should be send to the debug log/trace ring buffer
+	 * should be send to the debug log/trace ring buffer
 	 */
 	BATADV_ATTR_LOG_LEVEL,
 
 	/**
 	 * @BATADV_ATTR_MULTICAST_FORCEFLOOD_ENABLED: whether multicast
-	 *  optimizations should be replaced by simple broadcast-like flooding
-	 *  of multicast packets. If set to non-zero then this node is going to
-	 *  use classic flooding for any multicast packet with no optimizations.
+	 * optimizations should be replaced by simple broadcast-like flooding
+	 * of multicast packets. If set to non-zero then this node is going to
+	 * use classic flooding for any multicast packet with no optimizations.
 	 */
 	BATADV_ATTR_MULTICAST_FORCEFLOOD_ENABLED,
 
 	/**
 	 * @BATADV_ATTR_NETWORK_CODING_ENABLED: whether Network Coding (using
-	 *  some magic to send fewer wifi packets but still the same content) is
-	 *  enabled or not.
+	 * some magic to send fewer wifi packets but still the same content) is
+	 * enabled or not.
 	 */
 	BATADV_ATTR_NETWORK_CODING_ENABLED,
 
 	/**
 	 * @BATADV_ATTR_ORIG_INTERVAL: defines the interval in milliseconds in
-	 *  which batman sends its protocol messages.
+	 * which batman sends its protocol messages.
 	 */
 	BATADV_ATTR_ORIG_INTERVAL,
 
 	/**
 	 * @BATADV_ATTR_ELP_INTERVAL: defines the interval in milliseconds in
-	 *  which batman emits probing packets for neighbor sensing (ELP).
+	 * which batman emits probing packets for neighbor sensing (ELP).
 	 */
 	BATADV_ATTR_ELP_INTERVAL,
 
 	/**
 	 * @BATADV_ATTR_THROUGHPUT_OVERRIDE: defines the throughput value to be
-	 *  used by B.A.T.M.A.N. V when estimating the link throughput using
-	 *  this interface. If the value is set to %0 then batman-adv will try
-	 *  to estimate the throughput by itself.
+	 * used by B.A.T.M.A.N. V when estimating the link throughput using
+	 * this interface. If the value is set to %0 then batman-adv will try
+	 * to estimate the throughput by itself.
 	 */
 	BATADV_ATTR_THROUGHPUT_OVERRIDE,
 
@@ -534,7 +534,7 @@ enum batadv_nl_commands {
 
 	/**
 	 * @BATADV_CMD_GET_HARDIF: Get attributes from a hardif of the
-	 *  current mesh(if)
+	 * current mesh(if)
 	 */
 	BATADV_CMD_GET_HARDIF,
 
@@ -596,19 +596,19 @@ enum batadv_nl_commands {
 
 	/**
 	 * @BATADV_CMD_SET_HARDIF: Set attributes for hardif of the
-	 *  current mesh(if)
+	 * current mesh(if)
 	 */
 	BATADV_CMD_SET_HARDIF,
 
 	/**
 	 * @BATADV_CMD_GET_VLAN: Get attributes from a VLAN of the
-	 *  current mesh(if)
+	 * current mesh(if)
 	 */
 	BATADV_CMD_GET_VLAN,
 
 	/**
 	 * @BATADV_CMD_SET_VLAN: Set attributes for VLAN of the
-	 *  current mesh(if)
+	 * current mesh(if)
 	 */
 	BATADV_CMD_SET_VLAN,
 
@@ -680,13 +680,13 @@ enum batadv_tp_meter_reason {
 enum batadv_ifla_attrs {
 	/**
 	 * @IFLA_BATADV_UNSPEC: unspecified attribute which is not parsed by
-	 *  rtnetlink
+	 * rtnetlink
 	 */
 	IFLA_BATADV_UNSPEC,
 
 	/**
 	 * @IFLA_BATADV_ALGO_NAME: routing algorithm (name) which should be
-	 *  used by the newly registered batadv net_device.
+	 * used by the newly registered batadv net_device.
 	 */
 	IFLA_BATADV_ALGO_NAME,
 
diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 275f62413857..6ec2ff709baa 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -71,7 +71,7 @@ enum batadv_dup_status {
 
 	/**
 	 * @BATADV_ORIG_DUP: OGM is a duplicate in the originator (but not for
-	 *  the neighbor)
+	 * the neighbor)
 	 */
 	BATADV_ORIG_DUP,
 
@@ -786,7 +786,7 @@ static bool batadv_iv_ogm_queue_add(struct batadv_priv *bat_priv,
  * @batadv_ogm_packet: OGM packet to be forwarded
  * @is_single_hop_neigh: %true if the OGM was received via a one-hop neighbour
  * @is_from_best_next_hop: %true if the sender is the currently selected best
- *  next hop towards @orig_node
+ *                         next hop towards @orig_node
  * @if_incoming: interface where the packet was received
  * @if_outgoing: interface for which the retransmission should be considered
  *
@@ -1039,7 +1039,7 @@ static void batadv_iv_ogm_reschedule(struct work_struct *work)
  * batadv_iv_orig_ifinfo_sum() - Get bcast_own sum for originator over interface
  * @orig_node: originator which rebroadcasted the OGMs directly
  * @if_outgoing: interface which transmitted the original OGM and received the
- *  direct rebroadcast
+ *               direct rebroadcast
  *
  * Return: Number of replied (rebroadcasted) OGMs which were transmitted by
  *  an originator and directly (without intermediate hop) received by a specific
diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index aeb2bf6ce416..291a7a13e76a 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -580,8 +580,8 @@ static void batadv_v_init_sel_class(struct batadv_priv *bat_priv)
  * batadv_v_gw_throughput_get() - retrieve the GW-bandwidth for a given GW
  * @gw_node: the GW to retrieve the metric for
  * @bw: the pointer where the metric will be stored. The metric is computed as
- *  the minimum between the GW advertised throughput and the path throughput to
- *  it in the mesh
+ *      the minimum between the GW advertised throughput and the path throughput
+ *      to it in the mesh
  *
  * Return: %0 on success, %-1 on failure
  */
diff --git a/net/batman-adv/bat_v_elp.c b/net/batman-adv/bat_v_elp.c
index 90a086a01925..7558bf4de028 100644
--- a/net/batman-adv/bat_v_elp.c
+++ b/net/batman-adv/bat_v_elp.c
@@ -74,7 +74,8 @@ static void batadv_v_elp_start_timer(struct batadv_hard_iface *hard_iface)
  * batadv_v_elp_get_throughput() - get the throughput towards a neighbour
  * @neigh: the neighbour for which the throughput has to be obtained
  * @pthroughput: calculated throughput towards the given neighbour in multiples
- *  of 100kbps (a value of '1' equals 0.1Mbps, '10' equals 1Mbps, etc).
+ *               of 100kbps (a value of '1' equals 0.1Mbps, '10' equals 1Mbps,
+ *               etc).
  *
  * Return: %true when value behind @pthroughput was set
  */
diff --git a/net/batman-adv/bitarray.c b/net/batman-adv/bitarray.c
index 8a9ed97be994..da2d740d0e3a 100644
--- a/net/batman-adv/bitarray.c
+++ b/net/batman-adv/bitarray.c
@@ -33,7 +33,7 @@ static void batadv_bitmap_shift_left(unsigned long *seq_bits, s32 n)
  * @priv: the bat priv with all the mesh interface information
  * @seq_bits: pointer to the sequence number bitmap of received packets
  * @seq_num_diff: difference between the current/received sequence number and
- *  the last sequence number
+ *                the last sequence number
  * @set_mark: whether this packet should be marked in @seq_bits
  *
  * Return: %true if the window was moved (either new or very old),
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index ec0456ff8268..7270b0b8964d 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -984,8 +984,8 @@ static bool batadv_handle_request(struct batadv_priv *bat_priv,
 /**
  * batadv_bla_unclaim() - delete a claim and announce it when it is our own
  * @bat_priv: the bat priv with all the mesh interface information
- * @primary_if: the primary hard interface of this batman mesh interface, may
- *  be %NULL to suppress the UNCLAIM frame
+ * @primary_if: the primary hard interface of this batman mesh interface, may be
+ *              %NULL to suppress the UNCLAIM frame
  * @backbone_addr: originator address of the backbone of the claim
  * @claim: the claim to be removed
  */
@@ -1805,7 +1805,7 @@ static bool batadv_bla_check_duplist(struct batadv_priv *bat_priv,
  * batadv_bla_check_ucast_duplist() - Check if a frame is in the broadcast dup.
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: contains the multicast packet to be checked, decapsulated from a
- *  unicast_packet
+ *       unicast_packet
  *
  * Check if it is on our broadcast list. Another gateway might have sent the
  * same packet because it is connected to the same backbone, so we have to
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index 79dbbe3f0226..d7cb921a307e 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -216,9 +216,9 @@ static bool batadv_dat_to_purge(struct batadv_dat_entry *dat_entry)
  * __batadv_dat_purge() - delete entries from the DAT local storage
  * @bat_priv: the bat priv with all the mesh interface information
  * @to_purge: function in charge to decide whether an entry has to be purged or
- *	      not. This function takes the dat_entry as argument and has to
- *	      returns a boolean value: %true is the entry has to be deleted,
- *	      %false otherwise. %NULL deletes all entries
+ *            not. This function takes the dat_entry as argument and has to
+ *            returns a boolean value: %true is the entry has to be deleted,
+ *            %false otherwise. %NULL deletes all entries
  *
  * Loops over each entry in the DAT local storage and deletes it if and only if
  * the @to_purge function passed as argument returns %true.
@@ -1157,7 +1157,7 @@ static u16 batadv_arp_get_type(struct batadv_priv *bat_priv,
  * batadv_dat_get_vid() - extract the VLAN identifier from skb if any
  * @skb: the buffer containing the packet to extract the VID from
  * @hdr_size: the size of the batman-adv header encapsulating the packet,
- *  increased by %VLAN_HLEN if the packet is vlan tagged
+ *            increased by %VLAN_HLEN if the packet is vlan tagged
  *
  * The caller must ensure that at least @hdr_size + %ETH_HLEN bytes are
  * accessible after skb->data.
diff --git a/net/batman-adv/gateway_client.c b/net/batman-adv/gateway_client.c
index 6a314ea0bede..04ea0f6f15ab 100644
--- a/net/batman-adv/gateway_client.c
+++ b/net/batman-adv/gateway_client.c
@@ -555,8 +555,8 @@ int batadv_gw_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * batadv_gw_dhcp_recipient_get() - check if a packet is a DHCP message
  * @skb: the packet to check
  * @header_len: a pointer to the batman-adv header size
- * @chaddr: buffer where the client address will be stored. Valid
- *  only if the function returns %BATADV_DHCP_TO_CLIENT
+ * @chaddr: buffer where the client address will be stored. Valid only if the
+ *          function returns %BATADV_DHCP_TO_CLIENT
  *
  * Warning: This function may reallocate the skb data buffer via
  * pskb_may_pull()/... Any pointer into the skb data (e.g.
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index dcb3e19f8330..34c742fcf4a9 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -438,7 +438,7 @@ bool batadv_is_wifi_hardif(struct batadv_hard_iface *hard_iface)
  * @if_outgoing: the outgoing interface checked and considered for (re)broadcast
  * @orig_addr: the originator of this packet
  * @orig_neigh: originator address of the forwarder we just got the packet from
- *  (%NULL if we originated)
+ *              (%NULL if we originated)
  *
  * Checks whether a packet needs to be (re)broadcasted on the given interface.
  *
diff --git a/net/batman-adv/hard-interface.h b/net/batman-adv/hard-interface.h
index 0d409b550f96..bbcde4349def 100644
--- a/net/batman-adv/hard-interface.h
+++ b/net/batman-adv/hard-interface.h
@@ -46,13 +46,13 @@ enum batadv_hard_if_bcast {
 
 	/**
 	 * @BATADV_HARDIF_BCAST_NORECIPIENT: Broadcast not needed, there is no
-	 *  recipient
+	 * recipient
 	 */
 	BATADV_HARDIF_BCAST_NORECIPIENT,
 
 	/**
 	 * @BATADV_HARDIF_BCAST_DUPFWD: There is just the neighbor we got it
-	 *  from
+	 * from
 	 */
 	BATADV_HARDIF_BCAST_DUPFWD,
 
diff --git a/net/batman-adv/hash.h b/net/batman-adv/hash.h
index 9f161293ab4a..c53f93417e00 100644
--- a/net/batman-adv/hash.h
+++ b/net/batman-adv/hash.h
@@ -80,8 +80,8 @@ void batadv_hash_destroy(struct batadv_hashtable *hash);
  * @hash: storage hash table
  * @compare: callback to determine if 2 hash elements are identical
  * @choose: callback calculating the hash index
- * @data: key of the element to add (the key embedded in the element),
- *  passed to the aforementioned callbacks as argument
+ * @data: key of the element to add (the key embedded in the element), passed to
+ *        the aforementioned callbacks as argument
  * @data_node: to be added element
  *
  * Return: %0 on success, %1 if the element already is in the hash
@@ -134,7 +134,7 @@ static inline int batadv_hash_add(struct batadv_hashtable *hash,
  * @compare: callback to determine if 2 hash elements are identical
  * @choose: callback calculating the hash index
  * @data: key of the element to remove, passed to the aforementioned callbacks
- *  as argument
+ *        as argument
  *
  * Return: returns pointer to hlist_node on success, so you can remove the used
  * structure yourself, or %NULL if not found
diff --git a/net/batman-adv/main.c b/net/batman-adv/main.c
index 952f48ca14bb..c830ec09de07 100644
--- a/net/batman-adv/main.c
+++ b/net/batman-adv/main.c
@@ -688,7 +688,7 @@ unsigned short batadv_get_vid(struct sk_buff *skb, size_t header_len)
  * batadv_vlan_ap_isola_get() - return AP isolation status for the given vlan
  * @bat_priv: the bat priv with all the mesh interface information
  * @vid: the VLAN identifier for which the AP isolation attributed as to be
- *  looked up
+ *       looked up
  *
  * Return: %true if AP isolation is on for the VLAN identified by @vid, %false
  * otherwise
@@ -716,7 +716,7 @@ bool batadv_vlan_ap_isola_get(struct batadv_priv *bat_priv, unsigned short vid)
  * @type: subsystem type of event. Stored in uevent's BATTYPE
  * @action: action type of event. Stored in uevent's BATACTION
  * @data: string with additional information to the event (ignored for
- *  %BATADV_UEV_DEL). Stored in uevent's BATDATA
+ *        %BATADV_UEV_DEL). Stored in uevent's BATDATA
  *
  * Return: %0 on success or negative error number in case of failure
  */
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index 9d1f3cc55eae..5b266beb39bf 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -153,8 +153,8 @@ batadv_mcast_mla_rtr_flags_meshif_get_ipv6(struct net_device *dev)
 /**
  * batadv_mcast_mla_rtr_flags_meshif_get() - get mcast router flags from node
  * @bat_priv: the bat priv with all the mesh interface information
- * @bridge: bridge interface on top of the mesh_iface if present,
- *  otherwise pass %NULL
+ * @bridge: bridge interface on top of the mesh_iface if present, otherwise pass
+ *          %NULL
  *
  * Checks the presence of IPv4 and IPv6 multicast routers on this
  * node.
@@ -184,8 +184,8 @@ static u8 batadv_mcast_mla_rtr_flags_meshif_get(struct batadv_priv *bat_priv,
 /**
  * batadv_mcast_mla_rtr_flags_bridge_get() - get mcast router flags from bridge
  * @bat_priv: the bat priv with all the mesh interface information
- * @bridge: bridge interface on top of the mesh_iface if present,
- *  otherwise pass %NULL
+ * @bridge: bridge interface on top of the mesh_iface if present, otherwise pass
+ *          %NULL
  *
  * Checks the presence of IPv4 and IPv6 multicast routers behind a bridge.
  *
@@ -215,8 +215,8 @@ static u8 batadv_mcast_mla_rtr_flags_bridge_get(struct batadv_priv *bat_priv,
 /**
  * batadv_mcast_mla_rtr_flags_get() - get multicast router flags
  * @bat_priv: the bat priv with all the mesh interface information
- * @bridge: bridge interface on top of the mesh_iface if present,
- *  otherwise pass %NULL
+ * @bridge: bridge interface on top of the mesh_iface if present, otherwise pass
+ *          %NULL
  *
  * Checks the presence of IPv4 and IPv6 multicast routers on this
  * node or behind its bridge.
@@ -1113,7 +1113,7 @@ static int batadv_mcast_forw_mode_check_ipv6(struct batadv_priv *bat_priv,
  * @skb: the multicast frame to check
  * @is_unsnoopable: stores whether the destination is unsnoopable
  * @is_routable: stores the protocol (%ETH_P_IP or %ETH_P_IPV6) if the
- *  destination is routable
+ *               destination is routable
  *
  * Checks whether the given multicast ethernet frame has the potential to be
  * forwarded with a mode more optimal than classic flooding.
@@ -1201,7 +1201,7 @@ static int batadv_mcast_forw_rtr_count(struct batadv_priv *bat_priv,
  * @skb: the multicast packet to check
  * @vid: the vlan identifier
  * @is_routable: %0 if the destination is not routable, otherwise the protocol
- *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
+ *               (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  * @count: the number of originators the multicast packet need to be sent to
  *
  * For a multicast packet with multiple destination originators, checks which
@@ -1246,7 +1246,7 @@ batadv_mcast_forw_mode_by_count(struct batadv_priv *bat_priv,
  * @skb: the multicast packet to check
  * @vid: the vlan identifier
  * @is_routable: stores the protocol (%ETH_P_IP or %ETH_P_IPV6) if the
- *  destination is routable
+ *               destination is routable
  *
  * Return: The forwarding mode as &enum batadv_forw_mode.
  */
@@ -1577,7 +1577,7 @@ batadv_mcast_forw_want_rtr(struct batadv_priv *bat_priv,
  * @skb: the multicast packet to transmit
  * @vid: the vlan identifier
  * @is_routable: %0 if the destination is not routable, otherwise the protocol
- *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
+ *               (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  *
  * Sends copies of a frame with multicast destination to any node that signaled
  * interest in it, that is either via the translation table or the according
diff --git a/net/batman-adv/multicast.h b/net/batman-adv/multicast.h
index d46f3a25ba5f..90c8a0aed832 100644
--- a/net/batman-adv/multicast.h
+++ b/net/batman-adv/multicast.h
@@ -19,19 +19,19 @@
 enum batadv_forw_mode {
 	/**
 	 * @BATADV_FORW_BCAST: forward the packet to all nodes via a batman-adv
-	 *  broadcast packet
+	 * broadcast packet
 	 */
 	BATADV_FORW_BCAST,
 
 	/**
 	 * @BATADV_FORW_UCASTS: forward the packet to some nodes via one
-	 *  or more batman-adv unicast packets
+	 * or more batman-adv unicast packets
 	 */
 	BATADV_FORW_UCASTS,
 
 	/**
 	 * @BATADV_FORW_MCAST: forward the packet to some nodes via a
-	 *  batman-adv multicast packet
+	 * batman-adv multicast packet
 	 */
 	BATADV_FORW_MCAST,
 
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index 86988c97276c..62f553915c4d 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -85,7 +85,7 @@ batadv_mcast_forw_push_padding(struct sk_buff *skb, unsigned short *tvlv_len)
  * batadv_mcast_forw_push_est_padding() - push padding bytes if necessary
  * @skb: the skb to potentially push the padding onto
  * @count: the (estimated) number of originators the multicast packet needs to
- *  be sent to
+ *         be sent to
  * @tvlv_len: stores the amount of currently pushed TVLV bytes
  *
  * If the number of destination entries is even then this adds two
@@ -426,10 +426,10 @@ static bool batadv_mcast_forw_push_insert_padding(struct sk_buff *skb,
 /**
  * batadv_mcast_forw_push_adjust_padding() - adjust padding if necessary
  * @skb: the skb to potentially adjust the TVLV's padding on
- * @count: the estimated number of originators the multicast packet needs to
- *  be sent to
+ * @count: the estimated number of originators the multicast packet needs to be
+ *         sent to
  * @num_dests_pushed: the number of originators that were actually added to the
- *  multicast packet's tracker TVLV
+ *                    multicast packet's tracker TVLV
  * @tvlv_len: stores the amount of currently pushed TVLV bytes
  *
  * Adjusts the padding in the multicast packet's tracker TVLV depending on the
@@ -478,7 +478,7 @@ batadv_mcast_forw_push_adjust_padding(struct sk_buff *skb, int *count,
  * @skb: the skb to push the destination addresses onto
  * @vid: the vlan identifier
  * @is_routable: %0 if the destination is not routable, otherwise the protocol
- *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
+ *               (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  * @count: the number of originators the multicast packet needs to be sent to
  * @tvlv_len: stores the amount of currently pushed TVLV bytes
  *
@@ -571,7 +571,7 @@ static int batadv_mcast_forw_push_tracker(struct sk_buff *skb, int num_dests,
  * @skb: the skb to push the tracker TVLV onto
  * @vid: the vlan identifier
  * @is_routable: %0 if the destination is not routable, otherwise the protocol
- *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
+ *               (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  * @count: the number of originators the multicast packet needs to be sent to
  * @tvlv_len: stores the amount of currently pushed TVLV bytes
  *
@@ -1123,7 +1123,7 @@ static int batadv_mcast_forw_expand_head(struct batadv_priv *bat_priv,
  * @skb: the multicast packet to encapsulate and send
  * @vid: the vlan identifier
  * @is_routable: %0 if the destination is not routable, otherwise the protocol
- *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
+ *               (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  * @count: the number of originators the multicast packet needs to be sent to
  *
  * Encapsulates the given multicast packet in a batman-adv multicast packet.
diff --git a/net/batman-adv/netlink.c b/net/batman-adv/netlink.c
index 3fe22011bf08..721040bffe30 100644
--- a/net/batman-adv/netlink.c
+++ b/net/batman-adv/netlink.c
@@ -70,22 +70,22 @@ enum batadv_netlink_multicast_groups {
 enum batadv_genl_ops_flags {
 	/**
 	 * @BATADV_FLAG_NEED_MESH: request requires valid mesh interface in
-	 *  attribute %BATADV_ATTR_MESH_IFINDEX and expects a pointer to it to
-	 *  be saved in info->user_ptr[0]
+	 * attribute %BATADV_ATTR_MESH_IFINDEX and expects a pointer to it to
+	 * be saved in info->user_ptr[0]
 	 */
 	BATADV_FLAG_NEED_MESH = BIT(0),
 
 	/**
 	 * @BATADV_FLAG_NEED_HARDIF: request requires valid hard interface in
-	 *  attribute %BATADV_ATTR_HARD_IFINDEX and expects a pointer to it to
-	 *  be saved in info->user_ptr[1]
+	 * attribute %BATADV_ATTR_HARD_IFINDEX and expects a pointer to it to
+	 * be saved in info->user_ptr[1]
 	 */
 	BATADV_FLAG_NEED_HARDIF = BIT(1),
 
 	/**
 	 * @BATADV_FLAG_NEED_VLAN: request requires valid vlan in
-	 *  attribute %BATADV_ATTR_VLANID and expects a pointer to it to be
-	 *  saved in info->user_ptr[1]
+	 * attribute %BATADV_ATTR_VLANID and expects a pointer to it to be
+	 * saved in info->user_ptr[1]
 	 */
 	BATADV_FLAG_NEED_VLAN = BIT(2),
 };
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index b3730083d493..8cd1ffddd649 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -315,8 +315,8 @@ void batadv_neigh_node_release(struct kref *ref)
 /**
  * batadv_orig_router_get() - router to the originator depending on iface
  * @orig_node: the orig node for the router
- * @if_outgoing: the interface where the payload packet has been received or
- *  the OGM should be sent to
+ * @if_outgoing: the interface where the payload packet has been received or the
+ *               OGM should be sent to
  *
  * Return: the neighbor which should be the router for this @orig_node/iface.
  * The returned object has an increased refcounter.
@@ -348,8 +348,8 @@ batadv_orig_router_get(struct batadv_orig_node *orig_node,
  * batadv_orig_to_router() - get next hop neighbor to an orig address
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_addr: the originator MAC address to search the best next hop router for
- * @if_outgoing: the interface where the payload packet has been received or
- *  the OGM should be sent to
+ * @if_outgoing: the interface where the payload packet has been received or the
+ *               OGM should be sent to
  *
  * Return: A neighbor node which is the best router towards the given originator
  * address or %NULL if there is none.
@@ -1213,7 +1213,7 @@ batadv_find_best_neighbor(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: orig node which is to be checked
  * @work: work counter of the hash walk, the budget is used up when the routes
- *  of the @orig_node have to be updated
+ *        of the @orig_node have to be updated
  *
  * This function checks if the @orig_node or substructures of it have become
  * obsolete, and purges this information if that's the case.
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index d1f57e95287a..21d2bd5f3258 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -135,12 +135,12 @@ void batadv_update_route(struct batadv_priv *bat_priv,
  *  protection time.
  * @bat_priv: the bat priv with all the mesh interface information
  * @seq_num_diff: difference between the current/received sequence number and
- *  the last sequence number
+ *                the last sequence number
  * @seq_old_max_diff: maximum age of sequence number not considered as restart
  * @last_reset: jiffies timestamp of the last reset, will be updated when reset
- *  is detected
+ *              is detected
  * @protection_started: is set to %true if the protection window was started,
- *   doesn't change otherwise.
+ *                      doesn't change otherwise.
  *
  * Return:
  * * %false - if the packet is to be accepted.
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 1953192ce0e2..5c987f68c086 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -308,7 +308,7 @@ bool batadv_send_skb_prepare_unicast_4addr(struct batadv_priv *bat_priv,
  * @skb: payload to send
  * @packet_type: the batman unicast packet type to use
  * @packet_subtype: the unicast 4addr packet subtype (only relevant for unicast
- *  4addr packets)
+ *                  4addr packets)
  * @orig_node: the originator to send the packet to
  * @vid: the vid to be used to search the translation table
  *
@@ -384,7 +384,7 @@ int batadv_send_skb_unicast(struct batadv_priv *bat_priv,
  * @skb: payload to send
  * @packet_type: the batman unicast packet type to use
  * @packet_subtype: the unicast 4addr packet subtype (only relevant for unicast
- *  4addr packets)
+ *                  4addr packets)
  * @dst_hint: can be used to override the destination contained in the skb
  * @vid: the vid to be used to search the translation table
  *
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 249d01084876..5653694ae421 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -994,7 +994,7 @@ batadv_tt_local_create(struct net_device *mesh_iface, const u8 *addr,
  * @bat_priv: the bat priv with all the mesh interface information
  * @iif_is_wifi: whether the client is connected via a wifi interface
  * @mark: the value contained in the skb->mark field of the received packet (if
- *  any)
+ *        any)
  *
  * Return: the %BATADV_TT_CLIENT_WIFI and %BATADV_TT_CLIENT_ISOLA flags which
  * the local entry of the client has to carry.
@@ -1056,8 +1056,8 @@ batadv_tt_local_refresh_needed(struct batadv_tt_local_entry *tt_local,
  * @bat_priv: the bat priv with all the mesh interface information
  * @tt_local: the local TT entry to refresh
  * @dynamic_flags: the dynamic flags the entry has to carry
- * @announce: whether an ADD event has to be queued even when no announced
- *  flag was modified
+ * @announce: whether an ADD event has to be queued even when no announced flag
+ *            was modified
  * @roamed_back: set to %true when the client returned to its original location
  *
  * A pending removal of the entry is cancelled and its dynamic flags are
@@ -1167,7 +1167,7 @@ batadv_tt_local_refresh_locked(struct batadv_priv *bat_priv,
  * @tt_local: the local TT entry to refresh
  * @iif_is_wifi: whether the client is connected via a wifi interface
  * @mark: the value contained in the skb->mark field of the received packet (if
- *  any)
+ *        any)
  * @roamed_back: set to %true when the client returned to its original location
  *
  * The hash bucket list_lock is only taken when the entry has to be modified or
@@ -1224,7 +1224,7 @@ batadv_tt_local_refresh(struct batadv_priv *bat_priv,
  * @tt_local: the new local TT entry (not yet hashed)
  * @iif_is_wifi: whether the client is connected via a wifi interface
  * @mark: the value contained in the skb->mark field of the received packet (if
- *  any)
+ *        any)
  * @roamed_back: set to %true when the client returned to its original location
  *
  * The initial ADD event is queued and the entry is inserted into the local
@@ -1293,9 +1293,9 @@ static bool batadv_tt_local_insert(struct batadv_priv *bat_priv,
  * @addr: the mac address of the client to add
  * @vid: VLAN identifier
  * @ifindex: index of the interface where the client is connected to (useful to
- *  identify wireless clients)
+ *           identify wireless clients)
  * @mark: the value contained in the skb->mark field of the received packet (if
- *  any)
+ *        any)
  *
  * Return: %true if the client was successfully added, %false otherwise.
  */
@@ -1359,11 +1359,11 @@ bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
  * @orig_node: originator for which the TT data has to be prepared
  * @tt_data: uninitialised pointer to the address of the TVLV buffer
  * @tt_change: uninitialised pointer to the address of the area where the TT
- *  changes can be stored
+ *             changes can be stored
  * @tt_len: pointer to the length to reserve to the @tt_change. if %-1 this
- *  function reserves the amount of space needed to send the entire global TT
- *  table. In case of success the value is updated with the real amount of
- *  reserved bytes.
+ *          function reserves the amount of space needed to send the entire
+ *          global TT table. In case of success the value is updated with the
+ *          real amount of reserved bytes.
  *
  * Allocate the needed amount of memory for the entire TT TVLV and write its
  * header made up of one tvlv_tt_data object and a series of tvlv_tt_vlan_data
@@ -1460,11 +1460,11 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
  * @bat_priv: the bat priv with all the mesh interface information
  * @tt_data: uninitialised pointer to the address of the TVLV buffer
  * @tt_change: uninitialised pointer to the address of the area where the TT
- *  changes can be stored
+ *             changes can be stored
  * @tt_len: pointer to the length to reserve to the @tt_change. if %-1 this
- *  function reserves the amount of space needed to send the entire local TT
- *  table. In case of success the value is updated with the real amount of
- *  reserved bytes
+ *          function reserves the amount of space needed to send the entire
+ *          local TT table. In case of success the value is updated with the
+ *          real amount of reserved bytes
  *
  * Allocate the needed amount of memory for the entire TT TVLV and write its
  * header made up by one tvlv_tt_data object and a series of tvlv_tt_vlan_data
@@ -2024,7 +2024,7 @@ u16 batadv_tt_local_remove(struct batadv_priv *bat_priv, const u8 *addr,
  * @bat_priv: the bat priv with all the mesh interface information
  * @head: pointer to the list containing the local tt entries
  * @timeout: parameter deciding whether a given tt local entry is considered
- *  inactive or not
+ *           inactive or not
  *
  * Context: The caller must hold the hash bucket list_lock of @head.
  */
@@ -2072,7 +2072,7 @@ static void batadv_tt_local_purge_list(struct batadv_priv *bat_priv,
  * batadv_tt_local_purge() - purge inactive tt local entries
  * @bat_priv: the bat priv with all the mesh interface information
  * @timeout: parameter deciding whether a given tt local entry is considered
- *  inactive or not
+ *           inactive or not
  */
 static void batadv_tt_local_purge(struct batadv_priv *bat_priv,
 				  int timeout)
@@ -2185,8 +2185,8 @@ static void batadv_tt_changes_list_free(struct batadv_priv *bat_priv)
 
 /**
  * batadv_tt_global_orig_entry_find() - find a TT orig_list_entry
- * @entry: the TT global entry where the orig_list_entry has to be
- *  extracted from
+ * @entry: the TT global entry where the orig_list_entry has to be extracted
+ *         from
  * @orig_node: the originator for which the orig_list_entry has to be found
  *
  * retrieve the orig_tt_list_entry belonging to @orig_node from the
@@ -2224,8 +2224,8 @@ batadv_tt_global_orig_entry_find(const struct batadv_tt_global_entry *entry,
  *  handled by a given originator
  * @entry: the TT global entry to check
  * @orig_node: the originator to search in the list
- * @flags: a pointer to store TT flags for the given @entry received
- *  from @orig_node
+ * @flags: a pointer to store TT flags for the given @entry received from
+ *         @orig_node
  *
  * find out if an orig_node is already in the list of a tt_global_entry.
  *
@@ -2988,7 +2988,7 @@ batadv_tt_global_del_roaming(struct batadv_priv *bat_priv,
  * @addr: the mac address of the client
  * @vid: VLAN identifier
  * @message: a message explaining the reason for deleting the client to print
- *  for debugging purpose
+ *           for debugging purpose
  * @roaming: %true if the deletion has been triggered by a roaming event
  */
 static void batadv_tt_global_del(struct batadv_priv *bat_priv,
@@ -3051,7 +3051,7 @@ static void batadv_tt_global_del(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: the originator owning the entries to remove
  * @match_vid: the VLAN identifier to match. If negative all the entries will be
- *  removed
+ *             removed
  * @message: debug message to print as "reason"
  */
 void batadv_tt_global_del_orig(struct batadv_priv *bat_priv,
@@ -3434,7 +3434,7 @@ static u32 batadv_tt_global_crc(struct batadv_priv *bat_priv,
  *  committed sync flags
  * @tt_common: local TT entry to check
  * @flags: a pointer to store the committed %BATADV_TT_SYNC_MASK flags to
- *  (optional). No other flags of the entry are returned
+ *         (optional). No other flags of the entry are returned
  *
  * The flags of an entry can be modified at any time by
  * batadv_tt_local_refresh(). The other nodes only learn about it when the
@@ -3662,7 +3662,7 @@ batadv_tt_req_node_new(struct batadv_priv *bat_priv,
  * @entry_ptr: to be checked local tt entry
  * @data_ptr: not used but definition required to satisfy the callback prototype
  * @flags: a pointer to store the committed %BATADV_TT_SYNC_MASK flags of this
- *  client to. No other flags of the entry are returned
+ *         client to. No other flags of the entry are returned
  *
  * Checks the validity of the given local TT entry. If it is, then the provided
  * @flags pointer is updated.
@@ -3720,7 +3720,7 @@ static bool batadv_tt_global_valid(void *entry_ptr,
  * @tvlv_buff: pointer to the buffer to fill with the TT data
  * @tt_len: expected tvlv tt data buffer length in number of bytes
  * @valid_cb: function to filter tt change entries and to return committed
- *  %BATADV_TT_SYNC_MASK flags of this client
+ *            %BATADV_TT_SYNC_MASK flags of this client
  * @cb_data: data passed to the filter function as argument
  *
  * Fills the tvlv buff with the tt entries from the specified @hash. If
@@ -3890,7 +3890,7 @@ static void batadv_tt_global_update_crc(struct batadv_priv *bat_priv,
  * @tt_vlan: pointer to the first tvlv VLAN object to request
  * @num_vlan: number of tvlv VLAN entries
  * @full_table: ask for the entire translation table if %true, while only for
- *  the last TT diff otherwise
+ *              the last TT diff otherwise
  *
  * Return: %true if the TT Request was sent, %false otherwise
  */
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index c705cc155081..8b25bc1ff8e5 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -275,7 +275,7 @@ void batadv_tvlv_container_register(struct batadv_priv *bat_priv,
  *  requested packet size
  * @ogm_buff: ogm packet buffer
  * @additional_packet_len: requested additional packet size on top of minimum
- *  size
+ *                         size
  *
  * Return: %true if the packet buffer could be changed to the requested size,
  * %false otherwise.
@@ -455,9 +455,9 @@ static int batadv_tvlv_call_handler(struct batadv_priv *bat_priv,
 /**
  * batadv_tvlv_hdr_next() - move a tvlv buffer cursor to the next container
  * @tvlv_value: cursor into the tvlv buffer, advanced past the returned
- *  container's content on success
+ *              container's content on success
  * @tvlv_value_len: remaining length of the tvlv buffer, reduced by the returned
- *  container's size on success
+ *                  container's size on success
  *
  * Parses a single container header at the current cursor position and, if a
  * complete container is available, advances the cursor and remaining length
@@ -633,14 +633,14 @@ void batadv_tvlv_ogm_receive(struct batadv_priv *bat_priv,
  *  payload
  * @bat_priv: the bat priv with all the mesh interface information
  * @optr: ogm tvlv handler callback function. This function receives the orig
- *  node, flags and the tvlv content as argument to process.
+ *        node, flags and the tvlv content as argument to process.
  * @uptr: unicast tvlv handler callback function. This function receives the
- *  source & destination of the unicast packet as well as the tvlv content
- *  to process.
+ *        source & destination of the unicast packet as well as the tvlv content
+ *        to process.
  * @mptr: multicast packet tvlv handler callback function. This function
- *  receives the full skb to process, with the skb network header pointing
- *  to the current tvlv and the skb transport header pointing to the first
- *  byte after the current tvlv.
+ *        receives the full skb to process, with the skb network header pointing
+ *        to the current tvlv and the skb transport header pointing to the first
+ *        byte after the current tvlv.
  * @type: tvlv handler type to be registered
  * @version: tvlv handler version to be registered
  * @flags: flags to enable or disable TVLV API behavior
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index 100fa9942613..beb2037dfc09 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -112,14 +112,14 @@ struct batadv_hard_iface_bat_iv {
 enum batadv_v_hard_iface_flags {
 	/**
 	 * @BATADV_FULL_DUPLEX: tells if the connection over this link is
-	 *  full-duplex
+	 * full-duplex
 	 */
 	BATADV_FULL_DUPLEX	= BIT(0),
 
 	/**
 	 * @BATADV_WARNING_DEFAULT: tells whether we have warned the user that
-	 *  no throughput data is available for this interface and that default
-	 *  values are assumed.
+	 * no throughput data is available for this interface and that default
+	 * values are assumed.
 	 */
 	BATADV_WARNING_DEFAULT	= BIT(1),
 };
@@ -157,7 +157,7 @@ struct batadv_hard_iface_bat_v {
 
 	/**
 	 * @throughput_override: throughput override to disable link
-	 *  auto-detection
+	 * auto-detection
 	 */
 	u32 throughput_override;
 
@@ -203,7 +203,7 @@ struct batadv_wifi_net_device_state {
 
 	/**
 	 * @wifi_flags: flags whether this is (directly or indirectly) a wifi
-	 *  interface
+	 * interface
 	 */
 	u32 wifi_flags;
 
@@ -240,7 +240,7 @@ struct batadv_hard_iface {
 
 	/**
 	 * @mesh_iface: the batman-adv interface which uses this network
-	 *  interface
+	 * interface
 	 */
 	struct net_device *mesh_iface;
 
@@ -446,29 +446,29 @@ struct batadv_orig_node {
 
 	/**
 	 * @mcast_want_all_unsnoopables_node: a list node for the
-	 *  mcast.want_all_unsnoopables list
+	 * mcast.want_all_unsnoopables list
 	 */
 	struct hlist_node mcast_want_all_unsnoopables_node;
 
 	/**
 	 * @mcast_want_all_ipv4_node: a list node for the mcast.want_all_ipv4
-	 *  list
+	 * list
 	 */
 	struct hlist_node mcast_want_all_ipv4_node;
 	/**
 	 * @mcast_want_all_ipv6_node: a list node for the mcast.want_all_ipv6
-	 *  list
+	 * list
 	 */
 	struct hlist_node mcast_want_all_ipv6_node;
 
 	/**
 	 * @mcast_want_all_rtr4_node: a list node for the mcast.want_all_rtr4
-	 *  list
+	 * list
 	 */
 	struct hlist_node mcast_want_all_rtr4_node;
 	/**
 	 * @mcast_want_all_rtr6_node: a list node for the mcast.want_all_rtr6
-	 *  list
+	 * list
 	 */
 	struct hlist_node mcast_want_all_rtr6_node;
 #endif
@@ -478,7 +478,7 @@ struct batadv_orig_node {
 
 	/**
 	 * @capa_initialized: bitfield to remember whether a capability was
-	 *  initialized
+	 * initialized
 	 */
 	unsigned long capa_initialized;
 
@@ -490,7 +490,7 @@ struct batadv_orig_node {
 
 	/**
 	 * @tt_buff_len: length of the last tt changeset this node received
-	 *  from the orig node
+	 * from the orig node
 	 */
 	u16 tt_buff_len;
 
@@ -499,35 +499,35 @@ struct batadv_orig_node {
 
 	/**
 	 * @tt_lock: avoids concurrent read from and write to the table. Table
-	 *  update is made up of two operations (data structure update and
-	 *  metadata -CRC/TTVN-recalculation) and they have to be executed
-	 *  atomically in order to avoid another thread to read the
-	 *  table/metadata between those.
+	 * update is made up of two operations (data structure update and
+	 * metadata -CRC/TTVN-recalculation) and they have to be executed
+	 * atomically in order to avoid another thread to read the
+	 * table/metadata between those.
 	 */
 	spinlock_t tt_lock;
 
 	/**
 	 * @bcast_bits: bitfield containing the info which payload broadcast
-	 *  originated from this orig node this host already has seen (relative
-	 *  to last_bcast_seqno)
+	 * originated from this orig node this host already has seen (relative
+	 * to last_bcast_seqno)
 	 */
 	DECLARE_BITMAP(bcast_bits, BATADV_TQ_LOCAL_WINDOW_SIZE);
 
 	/**
 	 * @last_bcast_seqno: last broadcast sequence number received by this
-	 *  host
+	 * host
 	 */
 	u32 last_bcast_seqno;
 
 	/**
 	 * @neigh_list: list of potential next hop neighbor towards this orig
-	 *  node
+	 * node
 	 */
 	struct hlist_head neigh_list;
 
 	/**
 	 * @neigh_list_lock: lock protecting neigh_list, ifinfo_list,
-	 *  last_bonding_candidate and router
+	 * last_bonding_candidate and router
 	 */
 	spinlock_t neigh_list_lock;
 
@@ -551,7 +551,7 @@ struct batadv_orig_node {
 
 	/**
 	 * @vlan_list: a list of orig_node_vlan structs, one per VLAN served by
-	 *  the originator represented by this object
+	 * the originator represented by this object
 	 */
 	struct hlist_head vlan_list;
 
@@ -568,7 +568,7 @@ struct batadv_orig_node {
 enum batadv_orig_capabilities {
 	/**
 	 * @BATADV_ORIG_CAPA_HAS_DAT: orig node has distributed arp table
-	 *  enabled
+	 * enabled
 	 */
 	BATADV_ORIG_CAPA_HAS_DAT,
 
@@ -577,7 +577,7 @@ enum batadv_orig_capabilities {
 
 	/**
 	 * @BATADV_ORIG_CAPA_HAS_MCAST: orig node has some multicast capability
-	 *  (= orig node announces a tvlv of type %BATADV_TVLV_MCAST)
+	 * (= orig node announces a tvlv of type %BATADV_TVLV_MCAST)
 	 */
 	BATADV_ORIG_CAPA_HAS_MCAST,
 };
@@ -623,7 +623,7 @@ struct batadv_hardif_neigh_node_bat_v {
 
 	/**
 	 * @last_unicast_tx: when the last unicast packet has been sent to this
-	 *  neighbor
+	 * neighbor
 	 */
 	unsigned long last_unicast_tx;
 };
@@ -711,7 +711,7 @@ struct batadv_neigh_ifinfo_bat_iv {
 
 	/**
 	 * @real_bits: bitfield containing the number of OGMs received from this
-	 *  neigh node (relative to &batadv_orig_ifinfo.last_real_seqno)
+	 * neigh node (relative to &batadv_orig_ifinfo.last_real_seqno)
 	 */
 	DECLARE_BITMAP(real_bits, BATADV_TQ_LOCAL_WINDOW_SIZE);
 
@@ -726,7 +726,7 @@ struct batadv_neigh_ifinfo_bat_iv {
 struct batadv_neigh_ifinfo_bat_v {
 	/**
 	 * @throughput: last throughput metric received from originator via this
-	 *  neigh
+	 * neigh
 	 */
 	u32 throughput;
 
@@ -791,7 +791,7 @@ enum batadv_counters {
 
 	/**
 	 * @BATADV_CNT_TX_DROPPED: dropped transmission payload traffic packet
-	 *  counter
+	 * counter
 	 */
 	BATADV_CNT_TX_DROPPED,
 
@@ -811,13 +811,13 @@ enum batadv_counters {
 
 	/**
 	 * @BATADV_CNT_MGMT_TX: transmitted routing protocol traffic packet
-	 *  counter
+	 * counter
 	 */
 	BATADV_CNT_MGMT_TX,
 
 	/**
 	 * @BATADV_CNT_MGMT_TX_BYTES: transmitted routing protocol traffic bytes
-	 *  counter
+	 * counter
 	 */
 	BATADV_CNT_MGMT_TX_BYTES,
 
@@ -828,7 +828,7 @@ enum batadv_counters {
 
 	/**
 	 * @BATADV_CNT_MGMT_RX_BYTES: received routing protocol traffic bytes
-	 *  counter
+	 * counter
 	 */
 	BATADV_CNT_MGMT_RX_BYTES,
 
@@ -866,7 +866,7 @@ enum batadv_counters {
 
 	/**
 	 * @BATADV_CNT_TT_RESPONSE_TX: transmitted tt resp traffic packet
-	 *  counter
+	 * counter
 	 */
 	BATADV_CNT_TT_RESPONSE_TX,
 
@@ -877,7 +877,7 @@ enum batadv_counters {
 
 	/**
 	 * @BATADV_CNT_TT_ROAM_ADV_TX: transmitted tt roam traffic packet
-	 *  counter
+	 * counter
 	 */
 	BATADV_CNT_TT_ROAM_ADV_TX,
 
@@ -889,27 +889,27 @@ enum batadv_counters {
 #ifdef CONFIG_BATMAN_ADV_MCAST
 	/**
 	 * @BATADV_CNT_MCAST_TX: transmitted batman-adv multicast packets
-	 *  counter
+	 * counter
 	 */
 	BATADV_CNT_MCAST_TX,
 
 	/**
 	 * @BATADV_CNT_MCAST_TX_BYTES: transmitted batman-adv multicast packets
-	 *  bytes counter
+	 * bytes counter
 	 */
 	BATADV_CNT_MCAST_TX_BYTES,
 
 	/**
 	 * @BATADV_CNT_MCAST_TX_LOCAL: counter for multicast packets which
-	 *  were locally encapsulated and transmitted as batman-adv multicast
-	 *  packets
+	 * were locally encapsulated and transmitted as batman-adv multicast
+	 * packets
 	 */
 	BATADV_CNT_MCAST_TX_LOCAL,
 
 	/**
 	 * @BATADV_CNT_MCAST_TX_LOCAL_BYTES: bytes counter for multicast packets
-	 *  which were locally encapsulated and transmitted as batman-adv
-	 *  multicast packets
+	 * which were locally encapsulated and transmitted as batman-adv
+	 * multicast packets
 	 */
 	BATADV_CNT_MCAST_TX_LOCAL_BYTES,
 
@@ -920,32 +920,32 @@ enum batadv_counters {
 
 	/**
 	 * @BATADV_CNT_MCAST_RX_BYTES: received batman-adv multicast packet
-	 *  bytes counter
+	 * bytes counter
 	 */
 	BATADV_CNT_MCAST_RX_BYTES,
 
 	/**
 	 * @BATADV_CNT_MCAST_RX_LOCAL: counter for received batman-adv multicast
-	 *  packets which were forwarded to the local mesh interface
+	 * packets which were forwarded to the local mesh interface
 	 */
 	BATADV_CNT_MCAST_RX_LOCAL,
 
 	/**
 	 * @BATADV_CNT_MCAST_RX_LOCAL_BYTES: bytes counter for received
-	 *  batman-adv multicast packets which were forwarded to the local mesh
-	 *  interface
+	 * batman-adv multicast packets which were forwarded to the local mesh
+	 * interface
 	 */
 	BATADV_CNT_MCAST_RX_LOCAL_BYTES,
 
 	/**
 	 * @BATADV_CNT_MCAST_FWD: counter for received batman-adv multicast
-	 *  packets which were forwarded to other, neighboring nodes
+	 * packets which were forwarded to other, neighboring nodes
 	 */
 	BATADV_CNT_MCAST_FWD,
 
 	/**
 	 * @BATADV_CNT_MCAST_FWD_BYTES: bytes counter for received batman-adv
-	 *  multicast packets which were forwarded to other, neighboring nodes
+	 * multicast packets which were forwarded to other, neighboring nodes
 	 */
 	BATADV_CNT_MCAST_FWD_BYTES,
 #endif
@@ -969,7 +969,7 @@ enum batadv_counters {
 
 	/**
 	 * @BATADV_CNT_DAT_CACHED_REPLY_TX: transmitted dat cache reply traffic
-	 *  packet counter
+	 * packet counter
 	 */
 	BATADV_CNT_DAT_CACHED_REPLY_TX,
 #endif
@@ -1000,7 +1000,7 @@ struct batadv_priv_tt {
 
 	/**
 	 * @ogm_append_cnt: counter of number of OGMs containing the local tt
-	 *  diff
+	 * diff
 	 */
 	atomic_t ogm_append_cnt;
 
@@ -1023,7 +1023,7 @@ struct batadv_priv_tt {
 
 	/**
 	 * @roam_list: list of the last roaming events of each client limiting
-	 *  the number of roaming events to avoid route flapping
+	 * the number of roaming events to avoid route flapping
 	 */
 	struct list_head roam_list;
 
@@ -1041,36 +1041,36 @@ struct batadv_priv_tt {
 
 	/**
 	 * @last_changeset_len: length of last tt changeset this host has
-	 *  generated
+	 * generated
 	 */
 	u16 last_changeset_len;
 
 	/**
 	 * @last_changeset_lock: lock protecting last_changeset &
-	 *  last_changeset_len
+	 * last_changeset_len
 	 */
 	spinlock_t last_changeset_lock;
 
 	/**
 	 * @commit_lock: prevents from executing a local TT commit while reading
-	 *  the local table. The local TT commit is made up of two operations
-	 *  (data structure update and metadata -CRC/TTVN- recalculation) and
-	 *  they have to be executed atomically in order to avoid another thread
-	 *  to read the table/metadata between those.
+	 * the local table. The local TT commit is made up of two operations
+	 * (data structure update and metadata -CRC/TTVN- recalculation) and
+	 * they have to be executed atomically in order to avoid another thread
+	 * to read the table/metadata between those.
 	 */
 	spinlock_t commit_lock;
 
 	/**
 	 * @reserved_entries: number of local TT entries which are currently
-	 *  allocated or about to be allocated. Together with @reserved_vlans it
-	 *  describes the worst case size of a full table response.
+	 * allocated or about to be allocated. Together with @reserved_vlans it
+	 * describes the worst case size of a full table response.
 	 */
 	u16 reserved_entries;
 
 	/**
 	 * @reserved_vlans: number of mesh interface VLANs which are currently
-	 *  allocated or about to be allocated. Together with @reserved_entries
-	 *  it describes the worst case size of a full table response.
+	 * allocated or about to be allocated. Together with @reserved_entries
+	 * it describes the worst case size of a full table response.
 	 */
 	u16 reserved_vlans;
 
@@ -1119,25 +1119,25 @@ struct batadv_priv_bla {
 
 	/**
 	 * @loopdetect_next: how many periods to wait for the next loopdetect
-	 *  process
+	 * process
 	 */
 	atomic_t loopdetect_next;
 
 	/**
 	 * @bcast_duplist: recently received broadcast packets array (for
-	 *  broadcast duplicate suppression)
+	 * broadcast duplicate suppression)
 	 */
 	struct batadv_bcast_duplist_entry bcast_duplist[BATADV_DUPLIST_SIZE];
 
 	/**
 	 * @bcast_duplist_curr: index of last broadcast packet added to
-	 *  bcast_duplist
+	 * bcast_duplist
 	 */
 	int bcast_duplist_curr;
 
 	/**
 	 * @bcast_duplist_lock: lock protecting bcast_duplist &
-	 *  bcast_duplist_curr
+	 * bcast_duplist_curr
 	 */
 	spinlock_t bcast_duplist_lock;
 
@@ -1176,7 +1176,7 @@ struct batadv_priv_gw {
 
 	/**
 	 * @bandwidth_down: advertised uplink download bandwidth (if gw_mode
-	 *  server)
+	 * server)
 	 */
 	u32 bandwidth_down;
 
@@ -1195,7 +1195,7 @@ struct batadv_priv_gw {
 struct batadv_priv_tvlv {
 	/**
 	 * @container_list: list of registered tvlv containers to be sent with
-	 *  each OGM
+	 * each OGM
 	 */
 	struct hlist_head container_list;
 
@@ -1236,7 +1236,7 @@ struct batadv_mcast_querier_state {
 
 	/**
 	 * @shadowing: if a querier exists, whether it is potentially shadowing
-	 *  multicast listeners (i.e. querier is behind our own bridge segment)
+	 * multicast listeners (i.e. querier is behind our own bridge segment)
 	 */
 	unsigned char shadowing:1;
 };
@@ -1267,37 +1267,37 @@ struct batadv_mcast_mla_flags {
 struct batadv_priv_mcast {
 	/**
 	 * @mla_list: list of multicast addresses we are currently announcing
-	 *  via TT
+	 * via TT
 	 */
 	struct hlist_head mla_list;
 
 	/**
 	 * @want_all_unsnoopables_list: a list of orig_nodes wanting all
-	 *  unsnoopable multicast traffic
+	 * unsnoopable multicast traffic
 	 */
 	struct hlist_head want_all_unsnoopables_list;
 
 	/**
 	 * @want_all_ipv4_list: a list of orig_nodes wanting all IPv4 multicast
-	 *  traffic
+	 * traffic
 	 */
 	struct hlist_head want_all_ipv4_list;
 
 	/**
 	 * @want_all_ipv6_list: a list of orig_nodes wanting all IPv6 multicast
-	 *  traffic
+	 * traffic
 	 */
 	struct hlist_head want_all_ipv6_list;
 
 	/**
 	 * @want_all_rtr4_list: a list of orig_nodes wanting all routable IPv4
-	 *  multicast traffic
+	 * multicast traffic
 	 */
 	struct hlist_head want_all_rtr4_list;
 
 	/**
 	 * @want_all_rtr6_list: a list of orig_nodes wanting all routable IPv6
-	 *  multicast traffic
+	 * multicast traffic
 	 */
 	struct hlist_head want_all_rtr6_list;
 
@@ -1313,7 +1313,7 @@ struct batadv_priv_mcast {
 
 	/**
 	 * @num_want_all_unsnoopables: number of nodes wanting unsnoopable IP
-	 *  traffic
+	 * traffic
 	 */
 	atomic_t num_want_all_unsnoopables;
 
@@ -1331,14 +1331,14 @@ struct batadv_priv_mcast {
 
 	/**
 	 * @num_no_mc_ptype_capa: counter for number of nodes without the
-	 *  %BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag
+	 * %BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag
 	 */
 	atomic_t num_no_mc_ptype_capa;
 
 	/**
 	 * @want_lists_lock: lock for protecting modifications to mcasts
-	 *  want_all_{unsnoopables,ipv4,ipv6,rtr4,rtr6}_list (traversals are
-	 *  rcu-locked)
+	 * want_all_{unsnoopables,ipv4,ipv6,rtr4,rtr6}_list (traversals are
+	 * rcu-locked)
 	 */
 	spinlock_t want_lists_lock;
 
@@ -1371,7 +1371,7 @@ struct batadv_tp_unacked {
 struct batadv_tp_vars_common {
 	/**
 	 * @list: list node for &batadv_priv.tp_sender_list or
-	 *  &batadv_priv.tp_receiver_list
+	 * &batadv_priv.tp_receiver_list
 	 */
 	struct hlist_node list;
 
@@ -1412,7 +1412,7 @@ struct batadv_tp_sender_cc {
 
 	/**
 	 * @ss_threshold: Slow Start threshold. Once cwnd exceeds this value the
-	 *  connection switches to the Congestion Avoidance state
+	 * connection switches to the Congestion Avoidance state
 	 */
 	u32 ss_threshold;
 
@@ -1476,7 +1476,7 @@ struct batadv_tp_sender {
 
 	/**
 	 * @more_bytes: waiting queue anchor when waiting for more ack/retry
-	 *  timeout
+	 * timeout
 	 */
 	wait_queue_head_t more_bytes;
 
@@ -1568,7 +1568,7 @@ struct batadv_priv_bat_v {
 struct batadv_priv {
 	/**
 	 * @mesh_state: current status of the mesh
-	 *  (inactive/active/deactivating)
+	 * (inactive/active/deactivating)
 	 */
 	enum batadv_mesh_state mesh_state;
 
@@ -1576,8 +1576,7 @@ struct batadv_priv {
 	struct net_device *mesh_iface;
 
 	/**
-	 * @mtu_set_by_user: MTU was set once by user
-	 * protected by rtnl_lock
+	 * @mtu_set_by_user: MTU was set once by user. Protected by rtnl_lock
 	 */
 	int mtu_set_by_user;
 
@@ -1594,14 +1593,14 @@ struct batadv_priv {
 
 	/**
 	 * @fragmentation: bool indicating whether traffic fragmentation is
-	 *  enabled
+	 * enabled
 	 */
 	u8 fragmentation;
 
 #ifdef CONFIG_BATMAN_ADV_BLA
 	/**
 	 * @bridge_loop_avoidance: bool indicating whether bridge loop
-	 *  avoidance is enabled
+	 * avoidance is enabled
 	 */
 	u8 bridge_loop_avoidance;
 #endif
@@ -1609,7 +1608,7 @@ struct batadv_priv {
 #ifdef CONFIG_BATMAN_ADV_DAT
 	/**
 	 * @distributed_arp_table: bool indicating whether distributed ARP table
-	 *  is enabled
+	 * is enabled
 	 */
 	u8 distributed_arp_table;
 #endif
@@ -1617,27 +1616,27 @@ struct batadv_priv {
 #ifdef CONFIG_BATMAN_ADV_MCAST
 	/**
 	 * @multicast_mode: Enable or disable multicast optimizations on this
-	 *  node's sender/originating side
+	 * node's sender/originating side
 	 */
 	u8 multicast_mode;
 
 	/**
 	 * @multicast_fanout: Maximum number of packet copies to generate for a
-	 *  multicast-to-unicast conversion
+	 * multicast-to-unicast conversion
 	 */
 	u32 multicast_fanout;
 #endif
 
 	/**
 	 * @packet_size_max: max packet size that can be transmitted via
-	 *  multiple fragmented skbs or a single frame if fragmentation is
-	 *  disabled
+	 * multiple fragmented skbs or a single frame if fragmentation is
+	 * disabled
 	 */
 	int packet_size_max;
 
 	/**
 	 * @frag_seqno: incremental counter to identify chains of egress
-	 *  fragments
+	 * fragments
 	 */
 	atomic_t frag_seqno;
 
@@ -1646,7 +1645,7 @@ struct batadv_priv {
 
 	/**
 	 * @hop_penalty: penalty which will be applied to an OGM's tq-field on
-	 *  every hop
+	 * every hop
 	 */
 	u8 hop_penalty;
 
@@ -1657,13 +1656,13 @@ struct batadv_priv {
 
 	/**
 	 * @isolation_mark: the skb->mark value used to match packets for AP
-	 *  isolation
+	 * isolation
 	 */
 	u32 isolation_mark;
 
 	/**
 	 * @isolation_mark_mask: bitmask identifying the bits in skb->mark to be
-	 *  used for the isolation mark
+	 * used for the isolation mark
 	 */
 	u32 isolation_mark_mask;
 
@@ -1672,7 +1671,7 @@ struct batadv_priv {
 
 	/**
 	 * @bcast_queue_left: number of remaining buffered broadcast packet
-	 *  slots
+	 * slots
 	 */
 	atomic_t bcast_queue_left;
 
@@ -1684,7 +1683,7 @@ struct batadv_priv {
 
 	/**
 	 * @forw_bcast_list: list of broadcast packets that will be
-	 *  rebroadcasted
+	 * rebroadcasted
 	 */
 	struct hlist_head forw_bcast_list;
 
@@ -1717,7 +1716,7 @@ struct batadv_priv {
 
 	/**
 	 * @primary_if: one of the hard-interfaces assigned to this mesh
-	 *  interface becomes the primary interface
+	 * interface becomes the primary interface
 	 */
 	struct batadv_hard_iface __rcu *primary_if;  /* rcu protected pointer */
 
@@ -1726,7 +1725,7 @@ struct batadv_priv {
 
 	/**
 	 * @meshif_vlan_list: a list of meshif_vlan structs, one per VLAN
-	 *  created on top of the mesh interface represented by this object
+	 * created on top of the mesh interface represented by this object
 	 */
 	struct hlist_head meshif_vlan_list;
 
@@ -1797,7 +1796,7 @@ enum batadv_bla_backbone_gw_state {
 struct batadv_bla_backbone_gw_key {
 	/**
 	 * @orig: originator address of backbone node (mac address of primary
-	 *  iface)
+	 * iface)
 	 */
 	u8 orig[ETH_ALEN] __aligned(2);
 
@@ -1823,8 +1822,8 @@ struct batadv_bla_backbone_gw {
 
 	/**
 	 * @wait_periods: grace time for bridge forward delays and bla group
-	 *  forming at bootup phase - no bcast traffic is formwared until it has
-	 *  elapsed. Must only be access with num_requests_lock.
+	 * forming at bootup phase - no bcast traffic is formwared until it has
+	 * elapsed. Must only be access with num_requests_lock.
 	 */
 	u8 wait_periods;
 
@@ -1906,7 +1905,7 @@ struct batadv_tt_common_entry {
 
 	/**
 	 * @hash_entry: hlist node for &batadv_priv_tt.local_hash or for
-	 *  &batadv_priv_tt.global_hash
+	 * &batadv_priv_tt.global_hash
 	 */
 	struct hlist_node hash_entry;
 
@@ -1921,7 +1920,7 @@ struct batadv_tt_common_entry {
 
 	/**
 	 * @flags_lock: protect modifications of @flags and
-	 *  &batadv_tt_global_entry.roam_at
+	 * &batadv_tt_global_entry.roam_at
 	 */
 	spinlock_t flags_lock;
 
@@ -1944,15 +1943,15 @@ struct batadv_tt_local_entry {
 
 	/**
 	 * @del_unqueued: the DEL of this %BATADV_TT_CLIENT_PENDING entry could
-	 *  not be queued and must be queued by the next purge. Protected by
-	 *  common.flags_lock
+	 * not be queued and must be queued by the next purge. Protected by
+	 * common.flags_lock
 	 */
 	bool del_unqueued;
 
 	/**
 	 * @committed_flags: %BATADV_TT_SYNC_MASK flags of the last committed
-	 *  ADD. The other nodes know the client with these flags. Protected by
-	 *  common.flags_lock
+	 * ADD. The other nodes know the client with these flags. Protected by
+	 * common.flags_lock
 	 */
 	u8 committed_flags;
 
@@ -1989,7 +1988,7 @@ struct batadv_tt_orig_list_entry {
 
 	/**
 	 * @ttvn: translation table version number which added the non-mesh
-	 *  client
+	 * client
 	 */
 	u8 ttvn;
 
@@ -2077,7 +2076,7 @@ struct batadv_skb_cb {
 struct batadv_forw_packet {
 	/**
 	 * @list: list node for &batadv_priv.forw_bcast_list and
-	 *  &batadv_priv.forw_bat_list
+	 * &batadv_priv.forw_bat_list
 	 */
 	struct hlist_node list;
 
@@ -2104,10 +2103,10 @@ struct batadv_forw_packet {
 
 	/**
 	 * @num_packets: counter for aggregated OGMv1 packets. Set to
-	 *  %BATADV_MAX_AGGREGATION_PACKETS (independent of the real number of
-	 *  aggregated packets) by the send worker to prevent further
-	 *  aggregation while the packet is emitted. It must therefore not be
-	 *  used to iterate over the aggregated packets
+	 * %BATADV_MAX_AGGREGATION_PACKETS (independent of the real number of
+	 * aggregated packets) by the send worker to prevent further
+	 * aggregation while the packet is emitted. It must therefore not be
+	 * used to iterate over the aggregated packets
 	 */
 	u8 num_packets;
 
@@ -2116,13 +2115,13 @@ struct batadv_forw_packet {
 
 	/**
 	 * @if_incoming: pointer to incoming hard-iface or primary iface if
-	 *  locally generated packet
+	 * locally generated packet
 	 */
 	struct batadv_hard_iface *if_incoming;
 
 	/**
 	 * @if_outgoing: interface where the packet should be sent to, or %NULL
-	 *  if unspecified
+	 * if unspecified
 	 */
 	struct batadv_hard_iface *if_outgoing;
 
@@ -2136,7 +2135,7 @@ struct batadv_forw_packet {
 struct batadv_algo_iface_ops {
 	/**
 	 * @activate: start routing mechanisms when hard-interface is brought up
-	 *  (optional)
+	 * (optional)
 	 */
 	void (*activate)(struct batadv_hard_iface *hard_iface);
 
@@ -2151,7 +2150,7 @@ struct batadv_algo_iface_ops {
 
 	/**
 	 * @update_mac: (re-)init mac addresses of the protocol information
-	 *  belonging to this hard-interface
+	 * belonging to this hard-interface
 	 */
 	void (*update_mac)(struct batadv_hard_iface *hard_iface);
 
@@ -2168,7 +2167,7 @@ struct batadv_algo_neigh_ops {
 
 	/**
 	 * @cmp: compare the metrics of two neighbors for their respective
-	 *  outgoing interfaces
+	 * outgoing interfaces
 	 */
 	int (*cmp)(struct batadv_neigh_node *neigh1,
 		   struct batadv_hard_iface *if_outgoing1,
@@ -2177,8 +2176,8 @@ struct batadv_algo_neigh_ops {
 
 	/**
 	 * @is_similar_or_better: check if @candidate is equally similar or better
-	 *  than @reference for their respective outgoing interface from the metric
-	 *  prospective
+	 * than @reference for their respective outgoing interface from the metric
+	 * prospective
 	 */
 	bool (*is_similar_or_better)(struct batadv_neigh_node *candidate,
 				     struct batadv_hard_iface *if_outgoing_cand,
@@ -2215,14 +2214,14 @@ struct batadv_algo_gw_ops {
 
 	/**
 	 * @get_best_gw_node: select the best GW from the list of available
-	 *  nodes (optional)
+	 * nodes (optional)
 	 */
 	struct batadv_gw_node *(*get_best_gw_node)
 		(struct batadv_priv *bat_priv);
 
 	/**
 	 * @is_eligible: check if a newly discovered GW is a potential candidate
-	 *  for the election as best GW (optional)
+	 * for the election as best GW (optional)
 	 */
 	bool (*is_eligible)(struct batadv_priv *bat_priv,
 			    struct batadv_orig_node *curr_gw_orig,
@@ -2348,7 +2347,7 @@ struct batadv_tvlv_handler {
 
 	/**
 	 * @ogm_handler: handler callback which is given the tvlv payload to
-	 *  process on incoming OGM packets
+	 * process on incoming OGM packets
 	 */
 	void (*ogm_handler)(struct batadv_priv *bat_priv,
 			    struct batadv_orig_node *orig,
@@ -2356,7 +2355,7 @@ struct batadv_tvlv_handler {
 
 	/**
 	 * @unicast_handler: handler callback which is given the tvlv payload to
-	 *  process on incoming unicast tvlv packets
+	 * process on incoming unicast tvlv packets
 	 */
 	int (*unicast_handler)(struct batadv_priv *bat_priv,
 			       u8 *src, u8 *dst,
@@ -2364,7 +2363,7 @@ struct batadv_tvlv_handler {
 
 	/**
 	 * @mcast_handler: handler callback which is given the tvlv payload to
-	 *  process on incoming mcast packet
+	 * process on incoming mcast packet
 	 */
 	int (*mcast_handler)(struct batadv_priv *bat_priv, struct sk_buff *skb);
 
@@ -2390,7 +2389,7 @@ struct batadv_tvlv_handler {
 enum batadv_tvlv_handler_flags {
 	/**
 	 * @BATADV_TVLV_HANDLER_OGM_CIFNOTFND: tvlv ogm processing function
-	 *  will call this handler even if its type was not found (with no data)
+	 * will call this handler even if its type was not found (with no data)
 	 */
 	BATADV_TVLV_HANDLER_OGM_CIFNOTFND = BIT(1),
 };

-- 
2.47.3

