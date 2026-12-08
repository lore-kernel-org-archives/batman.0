Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F64606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=qWfU/uhL
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 631B881187
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:18:09 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750289;
 b=wAG8mqto0zQcjhszj+pBA5+rkI67mWrBSTpPcueUXhu/CkpVRbC1iP1JqUJlKzfnWa98+
 pVBwDkNOLD+p2ZdMakxPLmxCWda5fI82VOwACt6Y/BLwQYvwa72+0OsgfnZBXT6fJRwOHCU
 oeE3VYELp9tayU8rDvdLp6IhYP8RBMQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750289; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=CBbe9YNKEaDcyzarfv/mZe2clNiUY4hIABltkMrf0tg=;
 b=UE/o00i34pdKs/EKtbgOu29+ZyQV2j3xs5UkSKlqu/i0UfgMlXiXClaWe3EQ33hZIzJxy
 /0KvWFG/M/r6Cn8MBWr8jPnkR/C0OWl3pmGLl09RxK3japRqca4jayOLSptYAvc5bqIItJn
 TTD+B9i10LJ5m3l05V+/Ml9jm/Mb3Aw=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 7CCCA81C2A
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:31 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750251;
	b=a2zn1PJatrhEAKGtOIS+8axuTUF/s/d3PumBAWgMxp5I/mfZTKLLFkeeE8ZzGQkBgpeupn
	Oi8E9fi485vseaKkK2mfgPImyDZRncfBc86P2DWVQBxZ+I/kbxUsBKWCkfx3he0B1/0Hb+
	3dnM0ieHIL/wYsxfrHcJrp8qah/qhow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750251;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CBbe9YNKEaDcyzarfv/mZe2clNiUY4hIABltkMrf0tg=;
	b=gcxGJ8XH4zXeHMkqIh+w5OMKrgDSmiKKv6OfM1+YFKCDuRcgQOui2pfSk/qmVhWSZ7hovS
	THe8/JZ2w/F7Yr5kvnBgn4L0TXvl1XoqVcCTzoQ6X8CupJ52X65TQoV60S6suf23zieEfb
	uQb6jX+ITwfT8S2i1hICVw4UVVRnxQw=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b="qWfU/uhL";
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 284D1203B7;
	Tue, 08 Dec 2026 17:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750251;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CBbe9YNKEaDcyzarfv/mZe2clNiUY4hIABltkMrf0tg=;
	b=qWfU/uhLLxe4lr0bayVwGKYbbqWBJsyPDNhMJivuJq7PK3Kk0hzFssJLEeiJUXaW8Dx8qx
	LOH2q+3MXI+FNRqc12RE333M6zKvss93UCjaf1LfEtYI8JshIAUJ8P7KVvsT80lExI8oHT
	OwvMZ5tcFW0GABdorCKWXS0iIFJrrTo=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:19 +0100
Subject: [PATCH batadv v2 01/11] batman-adv: use ReST lists for lists in
 kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-1-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13648; i=sven@narfation.org;
 h=from:subject:message-id; bh=8dtHZFEBrvL4d1yMMIYkOpgy5dcUSeoef68krd6BuCM=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1kvi7ly/9l95SfZaqwiDbdt+dr5LVvzGk++2L/Hh+
 oM3xXUsOkpZGMS4GGTFFFn2XMk/v5n9rfznaR+PwsxhZQIZwsDFKQAT4VjByHAyorpc7/i2eaf2
 5TPeDK86cexZ+bqtO+pTX9WLbp95eUMTwz9r01zDW0d8u948XNxpvqJg2pX2n9v2z299XPV6qbj
 JtG0cAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 3BUUB4CGXSYAWZDLQDIHUYR2LKFSSRYP
X-Message-ID-Hash: 3BUUB4CGXSYAWZDLQDIHUYR2LKFSSRYP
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/3BUUB4CGXSYAWZDLQDIHUYR2LKFSSRYP/>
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

kernel-doc doesn't keep the line breaks of a description. A list which is
only formatted with tabs, extra spaces or "name: text" lines is merged to a
single paragraph in the generated documentation. The same happens for a
bullet list which directly follows a paragraph without an empty line and
for an enumerated list with unindented continuation lines.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_v_ogm.c             | 19 +++++++--------
 net/batman-adv/bridge_loop_avoidance.c | 21 +++++++++-------
 net/batman-adv/gateway_client.c        |  8 +++----
 net/batman-adv/hard-interface.c        |  8 +++----
 net/batman-adv/multicast.c             | 44 +++++++++++++++++-----------------
 net/batman-adv/multicast_forw.c        |  6 ++---
 net/batman-adv/routing.c               |  4 ++--
 net/batman-adv/tp_meter.c              |  4 ++--
 net/batman-adv/types.h                 |  7 +++---
 9 files changed, 62 insertions(+), 59 deletions(-)

diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index bc63b91bb77a..1f349d055cb6 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -481,13 +481,12 @@ void batadv_v_ogm_primary_iface_set(struct batadv_hard_iface *primary_iface)
  *
  * Initially the per hardif hop penalty is applied to the throughput. After
  * that the return value is then computed as follows:
- * - throughput * 50%          if the incoming and outgoing interface are the
- *                             same WiFi interface and the throughput is above
- *                             1MBit/s
- * - throughput                if the outgoing interface is the default
- *                             interface (i.e. this OGM is processed for the
- *                             internal table and not forwarded)
- * - throughput * node hop penalty  otherwise
+ *
+ * * throughput * 50% - if the incoming and outgoing interface are the same
+ *   WiFi interface and the throughput is above 1MBit/s
+ * * throughput - if the outgoing interface is the default interface (i.e. this
+ *   OGM is processed for the internal table and not forwarded)
+ * * throughput * node hop penalty - otherwise
  *
  * Return: the penalised throughput metric.
  */
@@ -619,9 +618,9 @@ static void batadv_v_ogm_forward(struct batadv_priv *bat_priv,
  * @if_outgoing: the interface for which the packet should be considered
  *
  * Return:
- *  1  if the OGM is new,
- *  0  if it is not new but valid,
- *  <0 on error (e.g. old OGM)
+ * * 1 - if the OGM is new
+ * * 0 - if it is not new but valid
+ * * <0 - on error (e.g. old OGM)
  */
 static int batadv_v_ogm_metric_update(struct batadv_priv *bat_priv,
 				      const struct batadv_ogm2_packet *ogm2,
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 51d0acbca981..36265a4415b3 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -1095,9 +1095,9 @@ static bool batadv_handle_claim(struct batadv_priv *bat_priv,
  * if it is in the same mesh.
  *
  * Return:
- *	2  - if it is a claim packet and on the same group
- *	1  - if is a claim packet from another group
- *	0  - if it is not a claim packet
+ * * 2 - if it is a claim packet and on the same group
+ * * 1 - if is a claim packet from another group
+ * * 0 - if it is not a claim packet
  */
 static int batadv_check_claim_group(struct batadv_priv *bat_priv,
 				    struct batadv_hard_iface *primary_if,
@@ -1528,8 +1528,9 @@ void batadv_bla_status_update(struct net_device *net_dev)
  * @work: kernel work struct
  *
  * periodic work to do:
- *  * purge structures when they are too old
- *  * send announcements
+ *
+ * * purge structures when they are too old
+ * * send announcements
  */
 static void batadv_bla_periodic_work(struct work_struct *work)
 {
@@ -2007,8 +2008,9 @@ batadv_bla_loopdetect_check(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @packet_type: the batman packet type this frame came in
  *
  * batadv_bla_rx avoidance checks if:
- *  * we have to race for a claim
- *  * if the frame is allowed on the LAN
+ *
+ * * we have to race for a claim
+ * * if the frame is allowed on the LAN
  *
  * The skb is never consumed by this function.
  *
@@ -2139,8 +2141,9 @@ bool batadv_bla_rx(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @vid: the VLAN ID of the frame
  *
  * batadv_bla_tx checks if:
- *  * a claim was received which has to be processed
- *  * the frame is allowed on the mesh
+ *
+ * * a claim was received which has to be processed
+ * * the frame is allowed on the mesh
  *
  * The skb is never consumed by this function.
  *
diff --git a/net/batman-adv/gateway_client.c b/net/batman-adv/gateway_client.c
index bc95c3b775f7..edfd2f84f0eb 100644
--- a/net/batman-adv/gateway_client.c
+++ b/net/batman-adv/gateway_client.c
@@ -565,10 +565,10 @@ int batadv_gw_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * invalid afterwards and has to be reacquired.
  *
  * Return:
- * - BATADV_DHCP_NO if the packet is not a dhcp message or if there was an error
- *   while parsing it
- * - BATADV_DHCP_TO_SERVER if this is a message going to the DHCP server
- * - BATADV_DHCP_TO_CLIENT if this is a message going to a DHCP client
+ * * BATADV_DHCP_NO - if the packet is not a dhcp message or if there was an
+ *   error while parsing it
+ * * BATADV_DHCP_TO_SERVER - if this is a message going to the DHCP server
+ * * BATADV_DHCP_TO_CLIENT - if this is a message going to a DHCP client
  */
 enum batadv_dhcp_recipient
 batadv_gw_dhcp_recipient_get(struct sk_buff *skb, unsigned int *header_len,
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 25172b8faa57..8bc73d50ffe3 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -441,10 +441,10 @@ bool batadv_is_wifi_hardif(struct batadv_hard_iface *hard_iface)
  * Checks whether a packet needs to be (re)broadcasted on the given interface.
  *
  * Return:
- *	BATADV_HARDIF_BCAST_NORECIPIENT: No neighbor on interface
- *	BATADV_HARDIF_BCAST_DUPFWD: Just one neighbor, but it is the forwarder
- *	BATADV_HARDIF_BCAST_DUPORIG: Just one neighbor, but it is the originator
- *	BATADV_HARDIF_BCAST_OK: Several neighbors, must broadcast
+ * * BATADV_HARDIF_BCAST_NORECIPIENT - No neighbor on interface
+ * * BATADV_HARDIF_BCAST_DUPFWD - Just one neighbor, but it is the forwarder
+ * * BATADV_HARDIF_BCAST_DUPORIG - Just one neighbor, but it is the originator
+ * * BATADV_HARDIF_BCAST_OK - Several neighbors, must broadcast
  */
 int batadv_hardif_no_broadcast(struct batadv_hard_iface *if_outgoing,
 			       const u8 *orig_addr, const u8 *orig_neigh)
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index 655d2e2a8811..fa2a59250769 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -160,10 +160,10 @@ batadv_mcast_mla_rtr_flags_meshif_get_ipv6(struct net_device *dev)
  * node.
  *
  * Return:
- *	BATADV_NO_FLAGS: Both an IPv4 and IPv6 multicast router is present
- *	BATADV_MCAST_WANT_NO_RTR4: No IPv4 multicast router is present
- *	BATADV_MCAST_WANT_NO_RTR6: No IPv6 multicast router is present
- *	The former two OR'd: no multicast router is present
+ * * BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
+ * * BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
+ * * BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
+ * * The former two OR'd - no multicast router is present
  */
 static u8 batadv_mcast_mla_rtr_flags_meshif_get(struct batadv_priv *bat_priv,
 						struct net_device *bridge)
@@ -190,10 +190,10 @@ static u8 batadv_mcast_mla_rtr_flags_meshif_get(struct batadv_priv *bat_priv,
  * Checks the presence of IPv4 and IPv6 multicast routers behind a bridge.
  *
  * Return:
- *	BATADV_NO_FLAGS: Both an IPv4 and IPv6 multicast router is present
- *	BATADV_MCAST_WANT_NO_RTR4: No IPv4 multicast router is present
- *	BATADV_MCAST_WANT_NO_RTR6: No IPv6 multicast router is present
- *	The former two OR'd: no multicast router is present
+ * * BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
+ * * BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
+ * * BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
+ * * The former two OR'd - no multicast router is present
  */
 static u8 batadv_mcast_mla_rtr_flags_bridge_get(struct batadv_priv *bat_priv,
 						struct net_device *bridge)
@@ -222,10 +222,10 @@ static u8 batadv_mcast_mla_rtr_flags_bridge_get(struct batadv_priv *bat_priv,
  * node or behind its bridge.
  *
  * Return:
- *	BATADV_NO_FLAGS: Both an IPv4 and IPv6 multicast router is present
- *	BATADV_MCAST_WANT_NO_RTR4: No IPv4 multicast router is present
- *	BATADV_MCAST_WANT_NO_RTR6: No IPv6 multicast router is present
- *	The former two OR'd: no multicast router is present
+ * * BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
+ * * BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
+ * * BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
+ * * The former two OR'd - no multicast router is present
  */
 static u8 batadv_mcast_mla_rtr_flags_get(struct batadv_priv *bat_priv,
 					 struct net_device *bridge)
@@ -1207,16 +1207,16 @@ static int batadv_mcast_forw_rtr_count(struct batadv_priv *bat_priv,
  * complete batman-adv multicast header.
  *
  * Return:
- *	BATADV_FORW_MCAST: If all nodes have multicast packet routing
- *	capabilities and an MTU >= 1280 on all hard interfaces (including us)
- *	and the encapsulated multicast packet with all destination addresses
- *	would still fit into an 1280 bytes batman-adv multicast packet
- *	(excluding the outer ethernet frame) and we could successfully push
- *	the full batman-adv multicast packet header.
- *	BATADV_FORW_UCASTS: If the packet cannot be sent in a batman-adv
- *	multicast packet and the amount of batman-adv unicast packets needed
- *	is smaller or equal to the configured multicast fanout.
- *	BATADV_FORW_BCAST: Otherwise.
+ * * BATADV_FORW_MCAST - If all nodes have multicast packet routing
+ *   capabilities and an MTU >= 1280 on all hard interfaces (including us)
+ *   and the encapsulated multicast packet with all destination addresses
+ *   would still fit into an 1280 bytes batman-adv multicast packet
+ *   (excluding the outer ethernet frame) and we could successfully push
+ *   the full batman-adv multicast packet header.
+ * * BATADV_FORW_UCASTS - If the packet cannot be sent in a batman-adv
+ *   multicast packet and the amount of batman-adv unicast packets needed
+ *   is smaller or equal to the configured multicast fanout.
+ * * BATADV_FORW_BCAST - Otherwise.
  */
 static enum batadv_forw_mode
 batadv_mcast_forw_mode_by_count(struct batadv_priv *bat_priv,
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index 6c05b367de84..de481f8271cc 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -786,9 +786,9 @@ static int batadv_mcast_forw_shrink_pack_dests(struct sk_buff *skb)
  * adjust the TVLV padding after the change in destination nodes.
  *
  * Return:
- *	0: If no change to padding is needed.
- *	2: If padding needs to be removed.
- *	-2: If padding needs to be added.
+ * * 0 - If no change to padding is needed.
+ * * 2 - If padding needs to be removed.
+ * * -2 - If padding needs to be added.
  */
 static short
 batadv_mcast_forw_shrink_align_offset(unsigned int num_dests_old,
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index 08a53e82b80a..1fffc057fbfd 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -143,8 +143,8 @@ void batadv_update_route(struct batadv_priv *bat_priv,
  *   doesn't change otherwise.
  *
  * Return:
- *  false if the packet is to be accepted.
- *  true if the packet is to be ignored.
+ * * false - if the packet is to be accepted.
+ * * true - if the packet is to be ignored.
  */
 bool batadv_window_protected(struct batadv_priv *bat_priv, s32 seq_num_diff,
 			     s32 seq_old_max_diff, unsigned long *last_reset,
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index 42076a134c98..3d362a6a68dc 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -143,9 +143,9 @@ static u32 batadv_tp_cwnd(u32 base, u32 increment, u32 min)
  * @mss: maximum segment size of transmission
  *
  * 1) if the session is in Slow Start, the CWND has to be increased by 1
- * MSS every unique received ACK
+ *    MSS every unique received ACK
  * 2) if the session is in Congestion Avoidance, the CWND has to be
- * increased by MSS * MSS / CWND for every unique received ACK
+ *    increased by MSS * MSS / CWND for every unique received ACK
  *
  * Caller must hold tp_vars->cc_lock.
  */
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index 35a696dac998..1769a0461eaa 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -2304,9 +2304,10 @@ struct batadv_hw_addr {
 struct batadv_dat_candidate {
 	/**
 	 * @type: the type of the selected candidate. It can one of the
-	 *  following:
-	 *	  - BATADV_DAT_CANDIDATE_NOT_FOUND
-	 *	  - BATADV_DAT_CANDIDATE_ORIG
+	 * following:
+	 *
+	 * * BATADV_DAT_CANDIDATE_NOT_FOUND
+	 * * BATADV_DAT_CANDIDATE_ORIG
 	 */
 	int type;
 

-- 
2.47.3

