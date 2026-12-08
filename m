Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60B5606A32F
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=lIQ7O8Pw
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 463C0810DD
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:19:48 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750388;
 b=OP0g+TP9exrFCPQsk/XyxXQFdpC+h2y6sydQTmEAbQrSFLtBxnPuQ9bmnFbxuKkhm/MIk
 fMps5WvA42OanFheW2iF/iMAqdYtlL7znXmaFF6PAg9sgB4nf7BqhVYMxOlLjgNReZVhgKX
 88m2FnwWptJRfP+VAmXrPdWYdDqUdCk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750388; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=u71BshAQA/ukFziUPoX2BbFt13Hb1sWMKmF4D4MJank=;
 b=c1s3zl9Hdfx3mSlwZiWEI5WHkPIgB8Sun7ZAL87MJKGSzuNUXG6N70ujtoAEy6Nl5KAa4
 aiTcsjgRGdwkVW+JNdbeeGdEeICr/8Di6DrwB/912VZ+kEQbnwoY80wFYhv0Zi8/yMHNLy0
 vgf3EhpxMS0JwczIT6v67nsXaBbCxFE=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id A8904841FA
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:50 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750270;
	b=DeDIqFmjocFiYKVF/S2kyJ6hHJGXH2NTbJRdnD6JelhVZ/m9tINBz2MVtiHRRG34y3GBG4
	YzGyS6Qy7UcBqXM++6QYeIIPvnHGiTH8kEN2NbnK1a/FJvP910Cu8QN0UmlIWsT8ueP8XO
	4bMsnvp1wYUW+sZZ6umlji6GI8oPOwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750270;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u71BshAQA/ukFziUPoX2BbFt13Hb1sWMKmF4D4MJank=;
	b=YG17jN5fTDMCMBFs6tqYaQ8kwMI4HRf7szwbvTsdJig4Pzh+JpRVhtUFHxeOSgMdHz8e17
	ijawgRW6M325byu5+1XvNMV04aBgNZJaKUXOrJA0jWEzYE6FeAT8YGS+zeX7MC9Qm37Unn
	ayFYdy5fdgx8vHiHK+6DMRC2qAxNoBk=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=lIQ7O8Pw;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 1CAC5203B7;
	Tue, 08 Dec 2026 17:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750270;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u71BshAQA/ukFziUPoX2BbFt13Hb1sWMKmF4D4MJank=;
	b=lIQ7O8Pwb5hh0ue+bx/0cG0Brw/x06j5JWGSNpv8rmS71Zk/nDYYl4l1q8bihOZ+lUw+uy
	FbqU455keJl7mWk3Rkgu2Myi0mGJmpJX17kpeMpIk97X8xc12bw/2XNtQ5DHMmdSppkE1+
	f3NB/fS75SovHDH+5jkLaT0+iOc+Sao=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:22 +0100
Subject: [PATCH batadv v2 04/11] batman-adv: mark true and false in
 kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-4-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=82455; i=sven@narfation.org;
 h=from:subject:message-id; bh=mraPvFubZRFZuPZPWgvqSHO6JqJ/czYX5WK5A4CCnwM=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1kt2iS3uYS9gz5mUeIhJquyuvcebJp4Mx9x7DuvrH
 4o8NAnrKGVhEONikBVTZNlzJf/8Zva38p+nfTwKM4eVCWQIAxenAEwk4TEjw2JmGW+153Pdf8wX
 OK0Yt3J2yDqnQtcyZdlag26vfZMv7mD4H33wgN6jvWILmHWfSL0xbox7+n3VxrhfL76Xnsz8zba
 2ngkA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: UWLKW3WOOM2Z27LWSRBS2CL62JJDI23I
X-Message-ID-Hash: UWLKW3WOOM2Z27LWSRBS2CL62JJDI23I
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/UWLKW3WOOM2Z27LWSRBS2CL62JJDI23I/>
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

The boolean constants in the kernel-doc blocks were written without the
"%" marker for constants. kernel-doc therefore didn't format them like the
other constants.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c            | 30 +++++------
 net/batman-adv/bat_v.c                 |  4 +-
 net/batman-adv/bat_v_elp.c             |  4 +-
 net/batman-adv/bat_v_ogm.c             |  4 +-
 net/batman-adv/bitarray.c              |  4 +-
 net/batman-adv/bitarray.h              |  4 +-
 net/batman-adv/bridge_loop_avoidance.c | 47 +++++++++--------
 net/batman-adv/bridge_loop_avoidance.h |  4 +-
 net/batman-adv/distributed-arp-table.c | 32 ++++++------
 net/batman-adv/fragmentation.c         | 14 ++---
 net/batman-adv/fragmentation.h         |  2 +-
 net/batman-adv/gateway_client.c        |  4 +-
 net/batman-adv/hard-interface.c        | 17 +++---
 net/batman-adv/hard-interface.h        |  5 +-
 net/batman-adv/hash.h                  |  2 +-
 net/batman-adv/main.c                  |  4 +-
 net/batman-adv/main.h                  |  8 +--
 net/batman-adv/mesh-interface.c        |  2 +-
 net/batman-adv/multicast.c             |  8 +--
 net/batman-adv/multicast_forw.c        | 24 ++++-----
 net/batman-adv/originator.c            | 12 ++---
 net/batman-adv/routing.c               | 16 +++---
 net/batman-adv/send.c                  | 30 +++++------
 net/batman-adv/tp_meter.c              | 12 ++---
 net/batman-adv/translation-table.c     | 96 +++++++++++++++++-----------------
 net/batman-adv/tvlv.c                  |  8 +--
 net/batman-adv/types.h                 |  2 +-
 27 files changed, 201 insertions(+), 198 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index f335688b7d0b..ca7e70418855 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -370,7 +370,7 @@ static u8 batadv_hop_penalty(u8 tq, const struct batadv_priv *bat_priv)
  * @packet_len: total length of the skb
  * @ogm_packet: potential OGM in buffer
  *
- * Return: true if there is enough space for another OGM, false otherwise.
+ * Return: %true if there is enough space for another OGM, %false otherwise.
  */
 static bool
 batadv_iv_ogm_aggr_packet(int buff_pos, int packet_len,
@@ -500,12 +500,12 @@ static void batadv_iv_ogm_emit(struct batadv_forw_packet *forw_packet)
  * @bat_priv: the bat priv with all the mesh interface information
  * @packet_len: (total) length of the OGM
  * @send_time: timestamp (jiffies) when the packet is to be sent
- * @directlink: true if this is a direct link packet
+ * @directlink: %true if this is a direct link packet
  * @if_incoming: interface where the packet was received
  * @if_outgoing: interface for which the retransmission should be considered
  * @forw_packet: the forwarded packet which should be checked
  *
- * Return: true if @new_bat_ogm_packet can be aggregated with @forw_packet
+ * Return: %true if @new_bat_ogm_packet can be aggregated with @forw_packet
  */
 static bool
 batadv_iv_ogm_can_aggregate(const struct batadv_ogm_packet *new_bat_ogm_packet,
@@ -616,7 +616,7 @@ batadv_iv_ogm_can_aggregate(const struct batadv_ogm_packet *new_bat_ogm_packet,
  * @direct_link: whether this OGM has direct link status
  * @if_incoming: interface where the packet was received
  * @if_outgoing: interface for which the retransmission should be considered
- * @own_packet: true if it is a self-generated ogm
+ * @own_packet: %true if it is a self-generated ogm
  *
  * Return: whether forward packet was scheduled
  */
@@ -682,7 +682,7 @@ static bool batadv_iv_ogm_aggregate_new(const unsigned char *packet_buff,
  * @forw_packet_aggr: aggregated forward packet to extend
  * @packet_buff: pointer to the OGM to append
  * @packet_len: length of the OGM to append
- * @direct_link: true if @packet_buff was received as a direct link OGM
+ * @direct_link: %true if @packet_buff was received as a direct link OGM
  */
 static void batadv_iv_ogm_aggregate(struct batadv_forw_packet *forw_packet_aggr,
 				    const unsigned char *packet_buff,
@@ -706,7 +706,7 @@ static void batadv_iv_ogm_aggregate(struct batadv_forw_packet *forw_packet_aggr,
  * @packet_len: (total) length of the OGM
  * @if_incoming: interface where the packet was received
  * @if_outgoing: interface for which the retransmission should be considered
- * @own_packet: true if it is a self-generated ogm
+ * @own_packet: %true if it is a self-generated ogm
  * @send_time: timestamp (jiffies) when the packet is to be sent
  *
  * Return: whether forward packet was scheduled
@@ -784,8 +784,8 @@ static bool batadv_iv_ogm_queue_add(struct batadv_priv *bat_priv,
  * @orig_node: originator that sent the OGM
  * @ethhdr: ethernet header of the OGM packet
  * @batadv_ogm_packet: OGM packet to be forwarded
- * @is_single_hop_neigh: true if the OGM was received via a one-hop neighbour
- * @is_from_best_next_hop: true if the sender is the currently selected best
+ * @is_single_hop_neigh: %true if the OGM was received via a one-hop neighbour
+ * @is_from_best_next_hop: %true if the sender is the currently selected best
  *  next hop towards @orig_node
  * @if_incoming: interface where the packet was received
  * @if_outgoing: interface for which the retransmission should be considered
@@ -1241,7 +1241,7 @@ batadv_iv_ogm_orig_update(struct batadv_priv *bat_priv,
  * @if_incoming: interface where the packet was received
  * @if_outgoing: interface for which the retransmission should be considered
  *
- * Return: true if the link can be considered bidirectional, false otherwise
+ * Return: %true if the link can be considered bidirectional, %false otherwise
  */
 static bool batadv_iv_ogm_calc_tq(struct batadv_orig_node *orig_node,
 				  struct batadv_orig_node *orig_neigh_node,
@@ -2009,7 +2009,7 @@ static int batadv_iv_ogm_receive(struct sk_buff *skb,
  * @if_outgoing: Outgoing interface of interest
  * @tq_avg: Pointer of where to store the TQ average
  *
- * Return: False if no average TQ available, otherwise true.
+ * Return: %false if no average TQ available, otherwise %true.
  */
 static bool
 batadv_iv_ogm_neigh_get_tq_avg(struct batadv_neigh_node *neigh_node,
@@ -2243,11 +2243,11 @@ batadv_iv_ogm_orig_dump(struct sk_buff *msg, struct netlink_callback *cb,
  * @if_outgoing2: outgoing interface for the second neighbor
  * @diff: pointer to integer receiving the calculated difference
  *
- * The content of *@diff is only valid when this function returns true.
+ * The content of *@diff is only valid when this function returns %true.
  * It is less, equal to or greater than %0 if the metric via neigh1 is lower,
  * the same as or higher than the metric via neigh2
  *
- * Return: true when the difference could be calculated, false otherwise
+ * Return: %true when the difference could be calculated, %false otherwise
  */
 static bool batadv_iv_ogm_neigh_diff(struct batadv_neigh_node *neigh1,
 				     struct batadv_hard_iface *if_outgoing1,
@@ -2446,8 +2446,8 @@ static int batadv_iv_ogm_neigh_cmp(struct batadv_neigh_node *neigh1,
  * @reference: the second neighbor object of the comparison
  * @if_outgoing_ref: outgoing interface for the @reference neighbor
  *
- * Return: true if the metric via @candidate is similarly good or better than
- * the metric via @reference, false otherwise.
+ * Return: %true if the metric via @candidate is similarly good or better than
+ * the metric via @reference, %false otherwise.
  */
 static bool
 batadv_iv_ogm_neigh_is_sob(struct batadv_neigh_node *candidate,
@@ -2589,7 +2589,7 @@ batadv_iv_gw_get_best_gw_node(struct batadv_priv *bat_priv)
  * Compare the TQ values of @curr_gw_orig and @orig_node, taking the configured
  * gateway selection class into account.
  *
- * Return: true if @orig_node should take over as the active gateway, false
+ * Return: %true if @orig_node should take over as the active gateway, %false
  *  otherwise
  */
 static bool batadv_iv_gw_is_eligible(struct batadv_priv *bat_priv,
diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 0582c018d487..420dce6b7764 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -533,7 +533,7 @@ static int batadv_v_neigh_cmp(struct batadv_neigh_node *neigh1,
  * @reference: the second neighbor object of the comparison
  * @if_outgoing_ref: outgoing interface for the @reference neighbor
  *
- * Return: true if the throughput of @candidate is more than 3/4 of the
+ * Return: %true if the throughput of @candidate is more than 3/4 of the
  *  @reference throughput
  */
 static bool batadv_v_neigh_is_sob(struct batadv_neigh_node *candidate,
@@ -663,7 +663,7 @@ batadv_v_gw_get_best_gw_node(struct batadv_priv *bat_priv)
  * @curr_gw_orig: originator representing the currently selected GW
  * @orig_node: the originator representing the new candidate
  *
- * Return: true if orig_node can be selected as current GW, false otherwise
+ * Return: %true if orig_node can be selected as current GW, %false otherwise
  */
 static bool batadv_v_gw_is_eligible(struct batadv_priv *bat_priv,
 				    struct batadv_orig_node *curr_gw_orig,
diff --git a/net/batman-adv/bat_v_elp.c b/net/batman-adv/bat_v_elp.c
index c272f133bc4a..90a086a01925 100644
--- a/net/batman-adv/bat_v_elp.c
+++ b/net/batman-adv/bat_v_elp.c
@@ -76,7 +76,7 @@ static void batadv_v_elp_start_timer(struct batadv_hard_iface *hard_iface)
  * @pthroughput: calculated throughput towards the given neighbour in multiples
  *  of 100kbps (a value of '1' equals 0.1Mbps, '10' equals 1Mbps, etc).
  *
- * Return: true when value behind @pthroughput was set
+ * Return: %true when value behind @pthroughput was set
  */
 static bool batadv_v_elp_get_throughput(struct batadv_hardif_neigh_node *neigh,
 					u32 *pthroughput)
@@ -224,7 +224,7 @@ batadv_v_elp_throughput_metric_update(struct batadv_hardif_neigh_node *neigh)
  * Packets are sent only if there is not enough payload unicast traffic towards
  * this neighbour..
  *
- * Return: True on success and false in case of error during skb preparation.
+ * Return: %true on success and %false in case of error during skb preparation.
  */
 static bool
 batadv_v_elp_wifi_neigh_probe(struct batadv_hardif_neigh_node *neigh)
diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index 754f816c09af..d9e027fdae2f 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -159,7 +159,7 @@ static unsigned int batadv_v_ogm_len(struct sk_buff *skb)
  *
  * Caller needs to hold the hard_iface->bat_v.aggr_list.lock.
  *
- * Return: True, if the given OGMv2 packet still fits, false otherwise.
+ * Return: %true, if the given OGMv2 packet still fits, %false otherwise.
  */
 static bool batadv_v_ogm_queue_left(struct sk_buff *skb,
 				    struct batadv_hard_iface *hard_iface)
@@ -807,7 +807,7 @@ batadv_v_ogm_process_per_outif(struct batadv_priv *bat_priv,
  * @packet_len: total length of the skb
  * @ogm2_packet: potential OGM2 in buffer
  *
- * Return: true if there is enough space for another OGM, false otherwise.
+ * Return: %true if there is enough space for another OGM, %false otherwise.
  */
 static bool
 batadv_v_ogm_aggr_packet(int buff_pos, int packet_len,
diff --git a/net/batman-adv/bitarray.c b/net/batman-adv/bitarray.c
index f814756d9533..7daa5367a1cf 100644
--- a/net/batman-adv/bitarray.c
+++ b/net/batman-adv/bitarray.c
@@ -36,8 +36,8 @@ static void batadv_bitmap_shift_left(unsigned long *seq_bits, s32 n)
  *  the last sequence number
  * @set_mark: whether this packet should be marked in seq_bits
  *
- * Return: true if the window was moved (either new or very old),
- *  false if the window was not moved/shifted.
+ * Return: %true if the window was moved (either new or very old),
+ *  %false if the window was not moved/shifted.
  */
 bool batadv_bit_get_packet(void *priv, unsigned long *seq_bits,
 			   s32 seq_num_diff, int set_mark)
diff --git a/net/batman-adv/bitarray.h b/net/batman-adv/bitarray.h
index 2b9f5dbb3ec4..7238827a9d6c 100644
--- a/net/batman-adv/bitarray.h
+++ b/net/batman-adv/bitarray.h
@@ -21,8 +21,8 @@
  * @last_seqno: latest sequence number in seq_bits
  * @curr_seqno: sequence number to test for
  *
- * Return: true if the corresponding bit in the given seq_bits indicates true
- * and curr_seqno is within range of last_seqno. Otherwise returns false.
+ * Return: %true if the corresponding bit in the given seq_bits is set
+ * and curr_seqno is within range of last_seqno. Otherwise returns %false.
  */
 static inline bool batadv_test_bit(const unsigned long *seq_bits,
 				   u32 last_seqno, u32 curr_seqno)
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 3ef267a78efa..5ce074f48e58 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -99,7 +99,7 @@ static inline u32 batadv_choose_backbone_gw(const void *data, u32 size)
  * @node: list node of the backbone gateway to compare
  * @data2: &struct batadv_bla_backbone_gw_key to compare with
  *
- * Return: true if the backbone gateway has the given key, false otherwise
+ * Return: %true if the backbone gateway has the given key, %false otherwise
  */
 static bool batadv_compare_backbone_gw(const struct hlist_node *node,
 				       const void *data2)
@@ -123,7 +123,7 @@ static bool batadv_compare_backbone_gw(const struct hlist_node *node,
  * @node: list node of the claim to compare
  * @data2: &struct batadv_bla_claim_key to compare with
  *
- * Return: true if the claim has the given key, false otherwise
+ * Return: %true if the claim has the given key, %false otherwise
  */
 static bool batadv_compare_claim(const struct hlist_node *node,
 				 const void *data2)
@@ -152,7 +152,7 @@ static bool batadv_compare_claim(const struct hlist_node *node,
  * is meant for batadv_hash_remove() callers which must not unlink a claim they
  * did not look up themselves.
  *
- * Return: true if @node belongs to the claim of @data2, false otherwise
+ * Return: %true if @node belongs to the claim of @data2, %false otherwise
  */
 static bool batadv_compare_claim_entry(const struct hlist_node *node,
 				       const void *data2)
@@ -320,7 +320,8 @@ batadv_backbone_hash_find(struct batadv_priv *bat_priv, const u8 *addr,
  * @claim: claim to check
  * @backbone_gw: backbone gateway to compare with
  *
- * Return: true if @claim is currently assigned to @backbone_gw, false otherwise
+ * Return: %true if @claim is currently assigned to @backbone_gw, %false
+ * otherwise
  */
 static bool
 batadv_bla_claim_has_backbone_gw(struct batadv_bla_claim *claim,
@@ -861,7 +862,7 @@ batadv_bla_claim_get_backbone_gw(struct batadv_bla_claim *claim)
  * Only this claim object is removed. A claim which was added with the same
  * key after @claim was removed by another context stays in the hash.
  *
- * Return: true if @claim was removed from the claim hash, false if it was
+ * Return: %true if @claim was removed from the claim hash, %false if it was
  * already removed by another context
  */
 static bool batadv_bla_del_claim(struct batadv_priv *bat_priv,
@@ -892,7 +893,7 @@ static bool batadv_bla_del_claim(struct batadv_priv *bat_priv,
  * @backbone_addr: originator address of the sender (Ethernet source MAC)
  * @vid: the VLAN ID of the frame
  *
- * Return: true if handled
+ * Return: %true if handled
  */
 static bool batadv_handle_announce(struct batadv_priv *bat_priv,
 				   const u8 *an_addr, const u8 *backbone_addr,
@@ -955,7 +956,7 @@ static bool batadv_handle_announce(struct batadv_priv *bat_priv,
  * @ethhdr: ethernet header of a packet
  * @vid: the VLAN ID of the frame
  *
- * Return: true if handled
+ * Return: %true if handled
  */
 static bool batadv_handle_request(struct batadv_priv *bat_priv,
 				  struct batadv_hard_iface *primary_if,
@@ -1015,7 +1016,7 @@ static void batadv_bla_unclaim(struct batadv_priv *bat_priv,
  * @claim_addr: Client to be unclaimed (ARP sender HW MAC)
  * @vid: the VLAN ID of the frame
  *
- * Return: true if handled
+ * Return: %true if handled
  */
 static bool batadv_handle_unclaim(struct batadv_priv *bat_priv,
 				  const u8 *backbone_addr, const u8 *claim_addr,
@@ -1049,7 +1050,7 @@ static bool batadv_handle_unclaim(struct batadv_priv *bat_priv,
  * @claim_addr: client mac address to be claimed (Ethernet Source)
  * @vid: the VLAN ID of the frame
  *
- * Return: true if handled
+ * Return: %true if handled
  */
 static bool batadv_handle_claim(struct batadv_priv *bat_priv,
 				struct batadv_hard_iface *primary_if,
@@ -1169,7 +1170,7 @@ static int batadv_check_claim_group(struct batadv_priv *bat_priv,
  * from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: true if it was a claim frame, otherwise return false to
+ * Return: %true if it was a claim frame, otherwise return %false to
  * tell the caller that it can use the frame on its own.
  */
 static bool batadv_bla_process_claim(struct batadv_priv *bat_priv,
@@ -1720,7 +1721,7 @@ int batadv_bla_init(struct batadv_priv *bat_priv)
  * sent by another host, drop it. We allow equal packets from
  * the same host however as this might be intended.
  *
- * Return: true if a packet is in the duplicate list, false otherwise.
+ * Return: %true if a packet is in the duplicate list, %false otherwise.
  */
 static bool batadv_bla_check_duplist(struct batadv_priv *bat_priv,
 				     struct sk_buff *skb, int payload_offset,
@@ -1810,7 +1811,7 @@ static bool batadv_bla_check_duplist(struct batadv_priv *bat_priv,
  * same packet because it is connected to the same backbone, so we have to
  * remove this duplicate.
  *
- * Return: true if a packet is in the duplicate list, false otherwise.
+ * Return: %true if a packet is in the duplicate list, %false otherwise.
  */
 static bool batadv_bla_check_ucast_duplist(struct batadv_priv *bat_priv,
 					   struct sk_buff *skb)
@@ -1827,7 +1828,7 @@ static bool batadv_bla_check_ucast_duplist(struct batadv_priv *bat_priv,
  * same packet because it is connected to the same backbone, so we have to
  * remove this duplicate.
  *
- * Return: true if a packet is in the duplicate list, false otherwise.
+ * Return: %true if a packet is in the duplicate list, %false otherwise.
  */
 bool batadv_bla_check_bcast_duplist(struct batadv_priv *bat_priv,
 				    struct sk_buff *skb)
@@ -1847,7 +1848,7 @@ bool batadv_bla_check_bcast_duplist(struct batadv_priv *bat_priv,
  * @orig: originator mac address
  * @vid: VLAN identifier
  *
- * Return: true if orig is a backbone for this vid, false otherwise.
+ * Return: %true if orig is a backbone for this vid, %false otherwise.
  */
 bool batadv_bla_is_backbone_gw_orig(struct batadv_priv *bat_priv,
 				    const u8 *orig, unsigned short vid)
@@ -1891,8 +1892,8 @@ bool batadv_bla_is_backbone_gw_orig(struct batadv_priv *bat_priv,
  * obtained from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: true if the orig_node is also a gateway on the mesh interface,
- * otherwise it returns false.
+ * Return: %true if the orig_node is also a gateway on the mesh interface,
+ * otherwise it returns %false.
  */
 bool batadv_bla_is_backbone_gw(struct sk_buff *skb,
 			       struct batadv_orig_node *orig_node, int hdr_size)
@@ -1955,7 +1956,7 @@ void batadv_bla_free(struct batadv_priv *bat_priv)
  * Checks if this packet is a loop detect frame which has been sent by us,
  * throws an uevent and logs the event if that is the case.
  *
- * Return: true if it is a loop detect frame which is to be dropped, false
+ * Return: %true if it is a loop detect frame which is to be dropped, %false
  * otherwise.
  */
 static bool
@@ -2014,8 +2015,8 @@ batadv_bla_loopdetect_check(struct batadv_priv *bat_priv, struct sk_buff *skb,
  *
  * The skb is never consumed by this function.
  *
- * Return: true if the skb has to be dropped, otherwise it returns false and the
- * caller shall further process the skb.
+ * Return: %true if the skb has to be dropped, otherwise it returns %false and
+ * the caller shall further process the skb.
  */
 bool batadv_bla_rx(struct batadv_priv *bat_priv, struct sk_buff *skb,
 		   unsigned short vid, int packet_type)
@@ -2152,8 +2153,8 @@ bool batadv_bla_rx(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * obtained from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: true if the skb has to be dropped, otherwise it returns false and the
- * caller shall further process the skb.
+ * Return: %true if the skb has to be dropped, otherwise it returns %false and
+ * the caller shall further process the skb.
  */
 bool batadv_bla_tx(struct batadv_priv *bat_priv, struct sk_buff *skb,
 		   unsigned short vid)
@@ -2580,8 +2581,8 @@ int batadv_bla_backbone_dump(struct sk_buff *msg, struct netlink_callback *cb)
  *
  * addr is checked if this address is claimed by the local device itself.
  *
- * Return: true if bla is disabled, the mac is not claimed or is claimed by the
- * device, false if the device addr is already claimed by another gateway
+ * Return: %true if bla is disabled, the mac is not claimed or is claimed by the
+ * device, %false if the device addr is already claimed by another gateway
  */
 bool batadv_bla_check_claim(struct batadv_priv *bat_priv,
 			    const u8 *addr, unsigned short vid)
diff --git a/net/batman-adv/bridge_loop_avoidance.h b/net/batman-adv/bridge_loop_avoidance.h
index 1ef7f96a0850..0218fdcb95d7 100644
--- a/net/batman-adv/bridge_loop_avoidance.h
+++ b/net/batman-adv/bridge_loop_avoidance.h
@@ -21,8 +21,8 @@
  *  detect frame sent by bridge loop avoidance
  * @mac: mac address to check
  *
- * Return: true if it looks like a loop detect frame
- * (mac starts with BA:BE), false otherwise
+ * Return: %true if it looks like a loop detect frame
+ * (mac starts with BA:BE), %false otherwise
  */
 static inline bool batadv_bla_is_loopdetect_mac(const uint8_t *mac)
 {
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index b6ba37938275..92d1b677839d 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -204,7 +204,7 @@ static void batadv_dat_entry_put(struct batadv_dat_entry *dat_entry)
  * batadv_dat_to_purge() - check whether a dat_entry has to be purged or not
  * @dat_entry: the entry to check
  *
- * Return: true if the entry has to be purged now, false otherwise.
+ * Return: %true if the entry has to be purged now, %false otherwise.
  */
 static bool batadv_dat_to_purge(struct batadv_dat_entry *dat_entry)
 {
@@ -217,11 +217,11 @@ static bool batadv_dat_to_purge(struct batadv_dat_entry *dat_entry)
  * @bat_priv: the bat priv with all the mesh interface information
  * @to_purge: function in charge to decide whether an entry has to be purged or
  *	      not. This function takes the dat_entry as argument and has to
- *	      returns a boolean value: true is the entry has to be deleted,
- *	      false otherwise. %NULL deletes all entries
+ *	      returns a boolean value: %true is the entry has to be deleted,
+ *	      %false otherwise. %NULL deletes all entries
  *
  * Loops over each entry in the DAT local storage and deletes it if and only if
- * the to_purge function passed as argument returns true.
+ * the to_purge function passed as argument returns %true.
  */
 static void __batadv_dat_purge(struct batadv_priv *bat_priv,
 			       bool (*to_purge)(struct batadv_dat_entry *))
@@ -283,7 +283,7 @@ static void batadv_dat_purge(struct work_struct *work)
  * @node: node in the local table
  * @data2: &struct batadv_dat_entry_key to compare the node to
  *
- * Return: true if the entry has the given key, false otherwise.
+ * Return: %true if the entry has the given key, %false otherwise.
  */
 static bool batadv_compare_dat(const struct hlist_node *node, const void *data2)
 {
@@ -587,7 +587,7 @@ static void batadv_dbg_arp(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @candidate: orig_node under evaluation
  * @max_orig_node: current round max candidate
  *
- * Return: true if the node has been elected as next candidate or false
+ * Return: %true if the node has been elected as next candidate or %false
  * otherwise.
  */
 static bool batadv_is_orig_node_eligible(struct batadv_dat_candidate *res,
@@ -755,7 +755,7 @@ batadv_dat_select_candidates(struct batadv_priv *bat_priv, __be32 ip_dst,
  * This function copies the skb with pskb_copy_for_clone() and is sent as a
  * unicast packet to each of the selected candidates.
  *
- * Return: true if the packet is sent to at least one candidate, false
+ * Return: %true if the packet is sent to at least one candidate, %false
  * otherwise.
  */
 static bool batadv_dat_forward_data(struct batadv_priv *bat_priv,
@@ -1234,8 +1234,8 @@ batadv_dat_arp_create_reply(struct batadv_priv *bat_priv, __be32 ip_src,
  * from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: true if the request was answered locally, needs no DAT answer or
- * has been sent to the dht candidates, false otherwise. In case of a positive
+ * Return: %true if the request was answered locally, needs no DAT answer or
+ * has been sent to the dht candidates, %false otherwise. In case of a positive
  * return value the message has to be enqueued to permit the fallback.
  */
 bool batadv_dat_snoop_outgoing_arp_request(struct batadv_priv *bat_priv,
@@ -1347,7 +1347,7 @@ bool batadv_dat_snoop_outgoing_arp_request(struct batadv_priv *bat_priv,
  *
  * The skb is never consumed by this function.
  *
- * Return: true if the request has been answered, false otherwise.
+ * Return: %true if the request has been answered, %false otherwise.
  */
 bool batadv_dat_snoop_incoming_arp_request(struct batadv_priv *bat_priv,
 					   struct sk_buff *skb, int hdr_size)
@@ -1476,7 +1476,7 @@ void batadv_dat_snoop_outgoing_arp_reply(struct batadv_priv *bat_priv,
  *
  * The skb is never consumed by this function.
  *
- * Return: true if the packet was snooped and has to be dropped. False if the
+ * Return: %true if the packet was snooped and has to be dropped. %false if the
  * packet has to be delivered to the interface
  */
 bool batadv_dat_snoop_incoming_arp_reply(struct batadv_priv *bat_priv,
@@ -1580,7 +1580,7 @@ bool batadv_dat_snoop_incoming_arp_reply(struct batadv_priv *bat_priv,
  * message from a DHCP server. And if so, stores the IPv4 source address in
  * the provided buffer.
  *
- * Return: True if valid, false otherwise.
+ * Return: %true if valid, %false otherwise.
  */
 static bool
 batadv_dat_check_dhcp_ipudp(struct sk_buff *skb, __be32 *ip_src)
@@ -1714,7 +1714,7 @@ static int batadv_dat_get_dhcp_message_type(struct sk_buff *skb)
  * Caller needs to ensure that the given skb is a valid DHCP packet and
  * that the skb transport header is set correctly.
  *
- * Return: True on success, false otherwise.
+ * Return: %true on success, %false otherwise.
  */
 static bool batadv_dat_dhcp_get_yiaddr(struct sk_buff *skb, __be32 *buf)
 {
@@ -1741,7 +1741,7 @@ static bool batadv_dat_dhcp_get_yiaddr(struct sk_buff *skb, __be32 *buf)
  * Caller needs to ensure that the given skb is a valid DHCP packet and
  * that the skb transport header is set correctly.
  *
- * Return: True on success, false otherwise
+ * Return: %true on success, %false otherwise
  */
 static bool batadv_dat_get_dhcp_chaddr(struct sk_buff *skb, u8 *buf)
 {
@@ -1821,7 +1821,7 @@ static void batadv_dat_put_dhcp(struct batadv_priv *bat_priv, const u8 *chaddr,
  *
  * Caller needs to ensure that the skb network header is set correctly.
  *
- * Return: True if the skb is a valid DHCPACK. False otherwise.
+ * Return: %true if the skb is a valid DHCPACK. %false otherwise.
  */
 static bool
 batadv_dat_check_dhcp_ack(struct sk_buff *skb, __be16 proto, __be32 *ip_src,
@@ -1960,7 +1960,7 @@ void batadv_dat_snoop_incoming_dhcp_ack(struct batadv_priv *bat_priv,
  * from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: true if the node can drop the packet, false otherwise.
+ * Return: %true if the node can drop the packet, %false otherwise.
  */
 bool batadv_dat_drop_broadcast_packet(struct batadv_priv *bat_priv,
 				      struct batadv_forw_packet *forw_packet)
diff --git a/net/batman-adv/fragmentation.c b/net/batman-adv/fragmentation.c
index a92938d8e3fb..b4cccb6fc5aa 100644
--- a/net/batman-adv/fragmentation.c
+++ b/net/batman-adv/fragmentation.c
@@ -102,7 +102,7 @@ static size_t batadv_frag_size_limit(void)
  *
  * Caller must hold chain->lock.
  *
- * Return: true if chain is empty and the caller can just insert the new
+ * Return: %true if chain is empty and the caller can just insert the new
  * fragment without searching for the right position.
  */
 static bool batadv_frag_init_chain(struct batadv_frag_table_entry *chain,
@@ -134,7 +134,7 @@ static bool batadv_frag_init_chain(struct batadv_frag_table_entry *chain,
  *
  * The skb is always consumed by this function.
  *
- * Return: true if skb is buffered, false on error. If the chain has all the
+ * Return: %true if skb is buffered, %false on error. If the chain has all the
  * fragments needed to merge the packet, the chain is moved to the passed head
  * to avoid locking the chain in the table.
  */
@@ -315,7 +315,7 @@ batadv_frag_merge_packets(struct hlist_head *chain)
  * batadv_skb_is_frag() - check if newly merged skb contains unicast fragment
  * @skb: newly merged skb
  *
- * Return: true if the newly merged skb is of type %BATADV_UNICAST_FRAG, false
+ * Return: %true if the newly merged skb is of type %BATADV_UNICAST_FRAG, %false
  *  otherwise
  */
 static bool batadv_skb_is_frag(struct sk_buff *skb)
@@ -344,11 +344,11 @@ static bool batadv_skb_is_frag(struct sk_buff *skb)
  *
  * Add fragment to buffer and merge fragments if possible.
  *
- * There are three possible outcomes: 1) Packet is merged: Return true and
- * set *skb to merged packet; 2) Packet is buffered: Return true and set *skb
- * to %NULL; 3) Error: Return false and free skb.
+ * There are three possible outcomes: 1) Packet is merged: Return %true and
+ * set *skb to merged packet; 2) Packet is buffered: Return %true and set *skb
+ * to %NULL; 3) Error: Return %false and free skb.
  *
- * Return: true when the packet is merged or buffered, false when skb is not
+ * Return: %true when the packet is merged or buffered, %false when skb is not
  * used.
  */
 bool batadv_frag_skb_buffer(struct sk_buff **skb,
diff --git a/net/batman-adv/fragmentation.h b/net/batman-adv/fragmentation.h
index 7243c0ca435e..8e9015acc2e3 100644
--- a/net/batman-adv/fragmentation.h
+++ b/net/batman-adv/fragmentation.h
@@ -34,7 +34,7 @@ int batadv_frag_send_packet(struct sk_buff *skb,
  *
  * Caller must hold frags_entry->lock.
  *
- * Return: true if the frags entry has timed out, false otherwise.
+ * Return: %true if the frags entry has timed out, %false otherwise.
  */
 static inline bool
 batadv_frag_check_entry(struct batadv_frag_table_entry *frags_entry)
diff --git a/net/batman-adv/gateway_client.c b/net/batman-adv/gateway_client.c
index fd730f073e9b..2b680a5e7506 100644
--- a/net/batman-adv/gateway_client.c
+++ b/net/batman-adv/gateway_client.c
@@ -693,8 +693,8 @@ batadv_gw_dhcp_recipient_get(struct sk_buff *skb, unsigned int *header_len,
  *
  * Must be invoked only when the DHCP packet is going TO a DHCP SERVER.
  *
- * Return: true if the packet destination is unicast and it is not the best gw,
- * false otherwise.
+ * Return: %true if the packet destination is unicast and it is not the best gw,
+ * %false otherwise.
  */
 bool batadv_gw_out_of_range(struct batadv_priv *bat_priv,
 			    struct sk_buff *skb)
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index afa530dfac6b..8085b17ff27a 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -125,7 +125,7 @@ static struct net *batadv_getlink_net(const struct net_device *netdev,
  *
  * veth devices come in pairs and each is the parent of the other!
  *
- * Return: true if the devices are each others parent, otherwise false
+ * Return: %true if the devices are each others parent, otherwise %false
  */
 static bool batadv_mutual_parents(const struct net_device *dev1,
 				  struct net *net1,
@@ -159,8 +159,8 @@ static bool batadv_mutual_parents(const struct net_device *dev1,
  * configuration). This function recursively checks all the fathers of the
  * device passed as argument looking for a batman-adv mesh interface.
  *
- * Return: true if the device is descendant of a batman-adv mesh interface (or
- * if it is a batman-adv interface itself), false otherwise
+ * Return: %true if the device is descendant of a batman-adv mesh interface (or
+ * if it is a batman-adv interface itself), %false otherwise
  */
 static bool batadv_is_on_batman_iface(const struct net_device *net_dev)
 {
@@ -209,7 +209,7 @@ static bool batadv_is_on_batman_iface(const struct net_device *net_dev)
  * address length and any device that is already part of a batman-adv mesh
  * interface stack.
  *
- * Return: true if @net_dev can be used as a hard interface, false otherwise
+ * Return: %true if @net_dev can be used as a hard interface, %false otherwise
  */
 static bool batadv_is_valid_iface(const struct net_device *net_dev)
 {
@@ -306,7 +306,7 @@ struct net_device *batadv_get_real_netdev(struct net_device *net_device)
  *  wext wifi interface
  * @net_device: the device to check
  *
- * Return: true if the net device is a wext wireless device, false
+ * Return: %true if the net device is a wext wireless device, %false
  *  otherwise.
  */
 static bool batadv_is_wext_netdev(struct net_device *net_device)
@@ -330,7 +330,7 @@ static bool batadv_is_wext_netdev(struct net_device *net_device)
  *  cfg80211 wifi interface
  * @net_device: the device to check
  *
- * Return: true if the net device is a cfg80211 wireless device, false
+ * Return: %true if the net device is a cfg80211 wireless device, %false
  *  otherwise.
  */
 static bool batadv_is_cfg80211_netdev(struct net_device *net_device)
@@ -422,7 +422,8 @@ u32 batadv_hardif_get_wifi_flags(struct batadv_hard_iface *hard_iface)
  * batadv_is_wifi_hardif() - check if the given hardif is a wifi interface
  * @hard_iface: the device to check
  *
- * Return: true if the net device is a 802.11 wireless device, false otherwise.
+ * Return: %true if the net device is a 802.11 wireless device, %false
+ * otherwise.
  */
 bool batadv_is_wifi_hardif(struct batadv_hard_iface *hard_iface)
 {
@@ -573,7 +574,7 @@ static void batadv_primary_if_select(struct batadv_priv *bat_priv,
  *  hard interface is up
  * @hard_iface: the hard interface to check
  *
- * Return: true if the underlying net_device has the %IFF_UP flag set
+ * Return: %true if the underlying net_device has the %IFF_UP flag set
  */
 static bool
 batadv_hardif_is_iface_up(const struct batadv_hard_iface *hard_iface)
diff --git a/net/batman-adv/hard-interface.h b/net/batman-adv/hard-interface.h
index 50f5dc5f6b1d..0d409b550f96 100644
--- a/net/batman-adv/hard-interface.h
+++ b/net/batman-adv/hard-interface.h
@@ -125,7 +125,7 @@ batadv_primary_if_get_selected(struct batadv_priv *bat_priv)
  *  wifi interface
  * @wifi_flags: extracted &enum batadv_hard_iface_wifi_flags of a net_device
  *
- * Return: true if the net device is a cfg80211 wireless device, false
+ * Return: %true if the net device is a cfg80211 wireless device, %false
  *  otherwise.
  */
 static inline bool batadv_is_cfg80211(u32 wifi_flags)
@@ -142,7 +142,8 @@ static inline bool batadv_is_cfg80211(u32 wifi_flags)
  * batadv_is_wifi() - check if flags belong to wifi interface
  * @wifi_flags: extracted &enum batadv_hard_iface_wifi_flags of a net_device
  *
- * Return: true if the net device is a 802.11 wireless device, false otherwise.
+ * Return: %true if the net device is a 802.11 wireless device, %false
+ * otherwise.
  */
 static inline bool batadv_is_wifi(u32 wifi_flags)
 {
diff --git a/net/batman-adv/hash.h b/net/batman-adv/hash.h
index 5c088a488633..2e59ed6a2e2d 100644
--- a/net/batman-adv/hash.h
+++ b/net/batman-adv/hash.h
@@ -25,7 +25,7 @@
  *
  * Compare hash element by its keys.
  *
- * Return: true if both elements are considered equal, false otherwise.
+ * Return: %true if both elements are considered equal, %false otherwise.
  */
 typedef bool (*batadv_hashdata_compare_cb)(const struct hlist_node *node,
 					   const void *key);
diff --git a/net/batman-adv/main.c b/net/batman-adv/main.c
index db199dfe6766..74dd50a40859 100644
--- a/net/batman-adv/main.c
+++ b/net/batman-adv/main.c
@@ -347,7 +347,7 @@ void batadv_mesh_free(struct net_device *mesh_iface)
  * @bat_priv: the bat priv with all the mesh interface information
  * @addr: the address to check
  *
- * Return: 'true' if the mac address was found, false otherwise.
+ * Return: %true if the mac address was found, %false otherwise.
  */
 bool batadv_is_my_mac(struct batadv_priv *bat_priv, const u8 *addr)
 {
@@ -690,7 +690,7 @@ unsigned short batadv_get_vid(struct sk_buff *skb, size_t header_len)
  * @vid: the VLAN identifier for which the AP isolation attributed as to be
  *  looked up
  *
- * Return: true if AP isolation is on for the VLAN identified by vid, false
+ * Return: %true if AP isolation is on for the VLAN identified by vid, %false
  * otherwise
  */
 bool batadv_vlan_ap_isola_get(struct batadv_priv *bat_priv, unsigned short vid)
diff --git a/net/batman-adv/main.h b/net/batman-adv/main.h
index 2245a38ae58d..8c83ff766dfc 100644
--- a/net/batman-adv/main.h
+++ b/net/batman-adv/main.h
@@ -251,7 +251,7 @@ void batadv_recv_handler_unregister(u8 packet_type);
  *
  * note: can't use ether_addr_equal() as it requires aligned memory
  *
- * Return: true if they are the same ethernet addr
+ * Return: %true if they are the same ethernet addr
  */
 static inline bool batadv_compare_eth(const void *data1, const void *data2)
 {
@@ -264,7 +264,7 @@ static inline bool batadv_compare_eth(const void *data1, const void *data2)
  * @timestamp:		base value to compare with (in jiffies)
  * @timeout:		added to base value before comparing (in milliseconds)
  *
- * Return: true if current time is after timestamp + timeout
+ * Return: %true if current time is after timestamp + timeout
  */
 static inline bool batadv_has_timed_out(unsigned long timestamp,
 					unsigned int timeout)
@@ -305,7 +305,7 @@ static inline bool batadv_has_timed_out(unsigned long timestamp,
  * * when adding 128 - it is neither a predecessor nor a successor,
  * * after adding more than 127 to the starting value - it is a successor
  *
- * Return: true when x is a predecessor of y, false otherwise
+ * Return: %true when x is a predecessor of y, %false otherwise
  */
 #define batadv_seq_before(x, y) ({ \
 	typeof(x)_d1 = (x); \
@@ -331,7 +331,7 @@ static inline bool batadv_has_timed_out(unsigned long timestamp,
  * * when adding 128 - it is neither a predecessor nor a successor,
  * * after adding more than 127 to the starting value - it is a successor
  *
- * Return: true when x is a successor of y, false otherwise
+ * Return: %true when x is a successor of y, %false otherwise
  */
 #define batadv_seq_after(x, y) batadv_seq_before(y, x)
 
diff --git a/net/batman-adv/mesh-interface.c b/net/batman-adv/mesh-interface.c
index 6c443953919c..20a9b1a1051f 100644
--- a/net/batman-adv/mesh-interface.c
+++ b/net/batman-adv/mesh-interface.c
@@ -1195,7 +1195,7 @@ static void batadv_meshif_destroy_netlink(struct net_device *mesh_iface,
  * batadv_meshif_is_valid() - Check whether device is a batadv mesh interface
  * @net_dev: device which should be checked
  *
- * Return: true when net_dev is a batman-adv interface, false otherwise
+ * Return: %true when net_dev is a batman-adv interface, %false otherwise
  */
 bool batadv_meshif_is_valid(const struct net_device *net_dev)
 {
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index 22827c0bdfdf..e2577faa2f8e 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -338,8 +338,8 @@ batadv_mcast_mla_flags_get(struct batadv_priv *bat_priv)
  * @mcast_addr: the multicast address to check
  * @mcast_list: the list with multicast addresses to search in
  *
- * Return: true if the given address is already in the given list.
- * Otherwise returns false.
+ * Return: %true if the given address is already in the given list.
+ * Otherwise returns %false.
  */
 static bool batadv_mcast_mla_is_duplicate(const u8 *mcast_addr,
 					  struct hlist_head *mcast_list)
@@ -978,7 +978,7 @@ static void batadv_mcast_mla_update(struct work_struct *work)
  *
  * Checks whether the given frame is a valid IGMP report.
  *
- * Return: If so then true, otherwise false.
+ * Return: If so then %true, otherwise %false.
  */
 static bool batadv_mcast_is_report_ipv4(struct sk_buff *skb)
 {
@@ -1047,7 +1047,7 @@ static int batadv_mcast_forw_mode_check_ipv4(struct batadv_priv *bat_priv,
  *
  * Checks whether the given frame is a valid MLD report.
  *
- * Return: If so then true, otherwise false.
+ * Return: If so then %true, otherwise %false.
  */
 static bool batadv_mcast_is_report_ipv6(struct sk_buff *skb)
 {
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index aaa9c3744f64..26da1423dbca 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -91,7 +91,7 @@ batadv_mcast_forw_push_padding(struct sk_buff *skb, unsigned short *tvlv_len)
  * If the number of destination entries is even then this adds two
  * padding bytes to the end of the tracker TVLV.
  *
- * Return: true on success or if no padding is needed, false otherwise.
+ * Return: %true on success or if no padding is needed, %false otherwise.
  */
 static bool
 batadv_mcast_forw_push_est_padding(struct sk_buff *skb, int count,
@@ -145,8 +145,8 @@ batadv_mcast_forw_orig_entry(struct hlist_node *node,
  * neither the skb nor num_dests is changed. Otherwise the originator's MAC
  * address is pushed onto the given skb and num_dests incremented by one.
  *
- * Return: true if the orig_node is a backbone gateway or if an orig address
- *  was pushed successfully, false otherwise.
+ * Return: %true if the orig_node is a backbone gateway or if an orig address
+ *  was pushed successfully, %false otherwise.
  */
 static bool batadv_mcast_forw_push_dest(struct batadv_priv *bat_priv,
 					struct sk_buff *skb, unsigned short vid,
@@ -187,7 +187,7 @@ static bool batadv_mcast_forw_push_dest(struct batadv_priv *bat_priv,
  * Push the MAC addresses of all originators in the given list onto the given
  * skb.
  *
- * Return: true on success, false otherwise.
+ * Return: %true on success, %false otherwise.
  */
 static bool batadv_mcast_forw_push_dests_list(struct batadv_priv *bat_priv,
 					      struct sk_buff *skb,
@@ -226,7 +226,7 @@ static bool batadv_mcast_forw_push_dests_list(struct batadv_priv *bat_priv,
  * Push the MAC addresses of all originators which have indicated interest in
  * this multicast packet through the translation table onto the given skb.
  *
- * Return: true on success, false otherwise.
+ * Return: %true on success, %false otherwise.
  */
 static bool
 batadv_mcast_forw_push_tt(struct batadv_priv *bat_priv, struct sk_buff *skb,
@@ -270,7 +270,7 @@ batadv_mcast_forw_push_tt(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * Push the MAC addresses of all originators which have indicated interest in
  * this multicast packet through the want-all flag onto the given skb.
  *
- * Return: true on success, false otherwise.
+ * Return: %true on success, %false otherwise.
  */
 static bool batadv_mcast_forw_push_want_all(struct batadv_priv *bat_priv,
 					    struct sk_buff *skb,
@@ -316,7 +316,7 @@ static bool batadv_mcast_forw_push_want_all(struct batadv_priv *bat_priv,
  * Push the MAC addresses of all originators which have indicated interest in
  * this multicast packet through the want-all-rtr flag onto the given skb.
  *
- * Return: true on success, false otherwise.
+ * Return: %true on success, %false otherwise.
  */
 static bool batadv_mcast_forw_push_want_rtr(struct batadv_priv *bat_priv,
 					    struct sk_buff *skb,
@@ -405,7 +405,7 @@ static void batadv_mcast_forw_push_scrape_padding(struct sk_buff *skb,
  * Inserts two padding bytes at the end of the multicast tracker TVLV,
  * before the payload data in the given skb.
  *
- * Return: true on success, false otherwise.
+ * Return: %true on success, %false otherwise.
  */
 static bool batadv_mcast_forw_push_insert_padding(struct sk_buff *skb,
 						  unsigned short *tvlv_len)
@@ -443,8 +443,8 @@ static bool batadv_mcast_forw_push_insert_padding(struct sk_buff *skb,
  * If the initially estimated number was odd, so no padding was initially added,
  * but it turned out to be even then padding is added.
  *
- * Return: true if no padding adjustment is needed or the adjustment was
- * successful, false otherwise.
+ * Return: %true if no padding adjustment is needed or the adjustment was
+ * successful, %false otherwise.
  */
 static bool
 batadv_mcast_forw_push_adjust_padding(struct sk_buff *skb, int *count,
@@ -707,7 +707,7 @@ batadv_mcast_forw_scrub_dests(struct batadv_priv *bat_priv,
  * the given slot pointer. And if found, swaps it with the zero-MAC destination
  * entry which the slot points to.
  *
- * Return: true if slot was swapped/filled successfully, false otherwise.
+ * Return: %true if slot was swapped/filled successfully, %false otherwise.
  */
 static bool batadv_mcast_forw_shrink_fill(u8 *slot, u16 num_dests_slot)
 {
@@ -1139,7 +1139,7 @@ static int batadv_mcast_forw_expand_head(struct batadv_priv *bat_priv,
  * obtained from skb->data or eth_hdr()) before this call must be
  * considered invalid afterwards and has to be reacquired.
  *
- * Return: true on success, false otherwise.
+ * Return: %true on success, %false otherwise.
  */
 bool batadv_mcast_forw_push(struct batadv_priv *bat_priv, struct sk_buff *skb,
 			    unsigned short vid, int is_routable, int count)
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index b69c7fc631c9..b890197f0e5a 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -96,7 +96,7 @@ static void batadv_purge_orig(struct work_struct *work);
  * @node: node in the local table
  * @data2: mac address of the originator to compare the node to
  *
- * Return: true if the node is the originator with the given address
+ * Return: %true if the node is the originator with the given address
  */
 bool batadv_compare_orig(const struct hlist_node *node, const void *data2)
 {
@@ -144,8 +144,8 @@ batadv_orig_node_vlan_get(struct batadv_orig_node *orig_node,
  * batadv_vlan_id_valid() - check if vlan id is in valid batman-adv encoding
  * @vid: the VLAN identifier
  *
- * Return: true when either no vlan is set or if VLAN is in correct range,
- *  false otherwise
+ * Return: %true when either no vlan is set or if VLAN is in correct range,
+ *  %false otherwise
  */
 static bool batadv_vlan_id_valid(unsigned short vid)
 {
@@ -1070,7 +1070,7 @@ batadv_purge_neigh_ifinfo(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: orig node which is to be checked
  *
- * Return: true if any ifinfo entry was purged, false otherwise.
+ * Return: %true if any ifinfo entry was purged, %false otherwise.
  */
 static bool
 batadv_purge_orig_ifinfo(struct batadv_priv *bat_priv,
@@ -1121,7 +1121,7 @@ batadv_purge_orig_ifinfo(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: orig node which is to be checked
  *
- * Return: true if any neighbor was purged, false otherwise
+ * Return: %true if any neighbor was purged, %false otherwise
  */
 static bool
 batadv_purge_orig_neighbors(struct batadv_priv *bat_priv,
@@ -1218,7 +1218,7 @@ batadv_find_best_neighbor(struct batadv_priv *bat_priv,
  * This function checks if the orig_node or substructures of it have become
  * obsolete, and purges this information if that's the case.
  *
- * Return: true if the orig_node is to be removed, false otherwise.
+ * Return: %true if the orig_node is to be removed, %false otherwise.
  */
 static bool batadv_purge_orig_node(struct batadv_priv *bat_priv,
 				   struct batadv_orig_node *orig_node,
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index 493c00691401..a433d9c19203 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -139,12 +139,12 @@ void batadv_update_route(struct batadv_priv *bat_priv,
  * @seq_old_max_diff: maximum age of sequence number not considered as restart
  * @last_reset: jiffies timestamp of the last reset, will be updated when reset
  *  is detected
- * @protection_started: is set to true if the protection window was started,
+ * @protection_started: is set to %true if the protection window was started,
  *   doesn't change otherwise.
  *
  * Return:
- * * false - if the packet is to be accepted.
- * * true - if the packet is to be ignored.
+ * * %false - if the packet is to be accepted.
+ * * %true - if the packet is to be ignored.
  */
 bool batadv_window_protected(struct batadv_priv *bat_priv, s32 seq_num_diff,
 			     s32 seq_old_max_diff, unsigned long *last_reset,
@@ -177,7 +177,7 @@ bool batadv_window_protected(struct batadv_priv *bat_priv, s32 seq_num_diff,
  * obtained from skb->data or eth_hdr()) before this call must be
  * considered invalid afterwards and has to be reacquired.
  *
- * Return: true when management preconditions are met, false otherwise
+ * Return: %true when management preconditions are met, %false otherwise
  */
 bool batadv_check_management_packet(struct sk_buff *skb,
 				    struct batadv_hard_iface *hard_iface,
@@ -229,8 +229,8 @@ bool batadv_check_management_packet(struct sk_buff *skb,
  * - &struct batadv_coded_packet
  * - &struct batadv_unicast_tvlv_packet
  *
- * Return: true if the packet may be forwarded (ttl decremented),
- *  false if it must be dropped (ttl would expire)
+ * Return: %true if the packet may be forwarded (ttl decremented),
+ *  %false if it must be dropped (ttl would expire)
  */
 static bool batadv_skb_decrement_ttl(struct sk_buff *skb)
 {
@@ -819,7 +819,7 @@ static int batadv_route_unicast_packet(struct sk_buff *skb,
  * the new corresponding information (originator address where the destination
  * client currently is and its known TTVN)
  *
- * Return: true if the packet header has been updated, false otherwise
+ * Return: %true if the packet header has been updated, %false otherwise
  */
 static bool
 batadv_reroute_unicast_packet(struct batadv_priv *bat_priv, struct sk_buff *skb,
@@ -876,7 +876,7 @@ batadv_reroute_unicast_packet(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * obtained from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: true if the packet may be processed further, false if has to be
+ * Return: %true if the packet may be processed further, %false if has to be
  * dropped by the caller
  */
 static bool batadv_check_unicast_ttvn(struct batadv_priv *bat_priv,
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index f95fb4182522..2875fc212c83 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -218,7 +218,7 @@ int batadv_send_skb_to_orig(struct sk_buff *skb,
  * @hdr_size: amount of bytes to push at the beginning of the skb
  * @orig_node: the destination node
  *
- * Return: false if the buffer extension was not possible or true otherwise.
+ * Return: %false if the buffer extension was not possible or %true otherwise.
  */
 static bool
 batadv_send_skb_push_fill_unicast(struct sk_buff *skb, int hdr_size,
@@ -249,7 +249,7 @@ batadv_send_skb_push_fill_unicast(struct sk_buff *skb, int hdr_size,
  * @skb: the skb containing the payload to encapsulate
  * @orig_node: the destination node
  *
- * Return: false if the payload could not be encapsulated or true otherwise.
+ * Return: %false if the payload could not be encapsulated or %true otherwise.
  */
 static bool batadv_send_skb_prepare_unicast(struct sk_buff *skb,
 					    struct batadv_orig_node *orig_node)
@@ -267,7 +267,7 @@ static bool batadv_send_skb_prepare_unicast(struct sk_buff *skb,
  * @orig: the destination node
  * @packet_subtype: the unicast 4addr packet subtype to use
  *
- * Return: false if the payload could not be encapsulated or true otherwise.
+ * Return: %false if the payload could not be encapsulated or %true otherwise.
  */
 bool batadv_send_skb_prepare_unicast_4addr(struct batadv_priv *bat_priv,
 					   struct sk_buff *skb,
@@ -556,7 +556,7 @@ batadv_forw_packet_alloc(struct batadv_hard_iface *if_incoming,
  * This function checks whether the given forwarding packet was claimed by
  * someone else for free().
  *
- * Return: True if someone stole it, false otherwise.
+ * Return: %true if someone stole it, %false otherwise.
  */
 static bool
 batadv_forw_packet_was_stolen(struct batadv_forw_packet *forw_packet)
@@ -573,7 +573,7 @@ batadv_forw_packet_was_stolen(struct batadv_forw_packet *forw_packet)
  * visibility for the purpose of getting it for free(). That means
  * the caller is *not* allowed to requeue it afterwards.
  *
- * Return: True if stealing was successful. False if someone else stole it
+ * Return: %true if stealing was successful. %false if someone else stole it
  * before us.
  */
 bool batadv_forw_packet_steal(struct batadv_forw_packet *forw_packet,
@@ -741,7 +741,7 @@ void batadv_forw_packet_ogmv1_queue(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: broadcast packet to add
  * @delay: number of jiffies to wait before sending
- * @own_packet: true if it is a self-generated broadcast packet
+ * @own_packet: %true if it is a self-generated broadcast packet
  * @if_in: the interface where the packet was received on
  * @if_out: the outgoing interface to queue on
  *
@@ -791,7 +791,7 @@ static int batadv_forw_bcast_packet_to_list(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: broadcast packet to add
  * @delay: number of jiffies to wait before sending
- * @own_packet: true if it is a self-generated broadcast packet
+ * @own_packet: %true if it is a self-generated broadcast packet
  * @if_in: the interface where the packet was received on
  * @if_out: the outgoing interface to forward to
  *
@@ -841,11 +841,11 @@ static int batadv_forw_bcast_packet_if(struct batadv_priv *bat_priv,
  * batadv_send_no_broadcast() - check whether (re)broadcast is necessary
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: broadcast packet to check
- * @own_packet: true if it is a self-generated broadcast packet
+ * @own_packet: %true if it is a self-generated broadcast packet
  * @if_out: the outgoing interface checked and considered for (re)broadcast
  *
- * Return: False if a packet needs to be (re)broadcasted on the given interface,
- * true otherwise.
+ * Return: %false if a packet needs to be (re)broadcasted on the given
+ * interface, %true otherwise.
  */
 static bool batadv_send_no_broadcast(struct batadv_priv *bat_priv,
 				     struct sk_buff *skb, bool own_packet,
@@ -904,7 +904,7 @@ static bool batadv_send_no_broadcast(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: broadcast packet to add
  * @delay: number of jiffies to wait before sending
- * @own_packet: true if it is a self-generated broadcast packet
+ * @own_packet: %true if it is a self-generated broadcast packet
  *
  * Transmits a broadcast packet either immediately or if a delay is given
  * after that. Furthermore, queues additional retransmissions on wireless
@@ -960,7 +960,7 @@ static int __batadv_forw_bcast_packet(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: broadcast packet to add
  * @delay: number of jiffies to wait before sending
- * @own_packet: true if it is a self-generated broadcast packet
+ * @own_packet: %true if it is a self-generated broadcast packet
  *
  * Transmits a broadcast packet either immediately or if a delay is given
  * after that. Furthermore, queues additional retransmissions on wireless
@@ -983,7 +983,7 @@ int batadv_forw_bcast_packet(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: broadcast packet to add
  * @delay: number of jiffies to wait before sending
- * @own_packet: true if it is a self-generated broadcast packet
+ * @own_packet: %true if it is a self-generated broadcast packet
  *
  * Transmits a broadcast packet either immediately or if a delay is given
  * after that. Furthermore, queues additional retransmissions on wireless
@@ -1004,7 +1004,7 @@ void batadv_send_bcast_packet(struct batadv_priv *bat_priv,
  * batadv_forw_packet_bcasts_left() - check if a retransmission is necessary
  * @forw_packet: the forwarding packet to check
  *
- * Return: True if (re)transmissions are left, false otherwise.
+ * Return: %true if (re)transmissions are left, %false otherwise.
  */
 static bool
 batadv_forw_packet_bcasts_left(struct batadv_forw_packet *forw_packet)
@@ -1027,7 +1027,7 @@ batadv_forw_packet_bcasts_dec(struct batadv_forw_packet *forw_packet)
  * batadv_forw_packet_is_rebroadcast() - check packet for previous transmissions
  * @forw_packet: the packet to check
  *
- * Return: True if this packet was transmitted before, false otherwise.
+ * Return: %true if this packet was transmitted before, %false otherwise.
  */
 bool batadv_forw_packet_is_rebroadcast(struct batadv_forw_packet *forw_packet)
 {
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index c092c38bc9b0..657f64b24143 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -299,7 +299,7 @@ batadv_tp_list_find_sender(struct batadv_priv *bat_priv, const u8 *dst)
  *
  * Caller must hold bat_priv->tp_list_lock.
  *
- * Return: true if a matching session with @dst was found, false otherwise
+ * Return: %true if a matching session with @dst was found, %false otherwise
  */
 static bool batadv_tp_list_active(struct batadv_priv *bat_priv, const u8 *dst)
 	__must_hold(&bat_priv->tp_list_lock)
@@ -864,7 +864,7 @@ static void batadv_tp_recv_ack(struct batadv_priv *bat_priv,
  * @tp_vars: the private data of the current TP meter session
  * @payload_len: size of the payload of a single message
  *
- * Return: true when congestion window is not full, false otherwise
+ * Return: %true when congestion window is not full, %false otherwise
  */
 static bool batadv_tp_avail(struct batadv_tp_sender *tp_vars,
 			    size_t payload_len)
@@ -892,9 +892,9 @@ static bool batadv_tp_avail(struct batadv_tp_sender *tp_vars,
  * @tp_vars: the private data of the current TP meter session
  * @plen: size of the payload of a single message
  *
- * Return: %0 if the condition evaluated to false after the timeout elapsed,
- *  %1 if the condition evaluated to true after the timeout elapsed, the
- *  remaining jiffies (at least 1) if the condition evaluated to true before
+ * Return: %0 if the condition evaluated to %false after the timeout elapsed,
+ *  %1 if the condition evaluated to %true after the timeout elapsed, the
+ *  remaining jiffies (at least 1) if the condition evaluated to %true before
  *  the timeout elapsed, or %-ERESTARTSYS if it was interrupted by a signal.
  */
 static int batadv_tp_wait_available(struct batadv_tp_sender *tp_vars, size_t plen)
@@ -1421,7 +1421,7 @@ static int batadv_tp_send_ack(struct batadv_priv *bat_priv, const u8 *dst,
  *
  * Caller must hold tp_vars->ack_seqno_lock.
  *
- * Return: true if the packet has been successfully processed, false otherwise
+ * Return: %true if the packet has been successfully processed, %false otherwise
  */
 static bool batadv_tp_handle_out_of_order(struct batadv_tp_receiver *tp_vars,
 					  u32 seqno, u32 payload_len)
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 3f85570a75b5..c8b82beb9d66 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -88,7 +88,7 @@ static void batadv_tt_global_del(struct batadv_priv *bat_priv,
  *
  * Compare the MAC address and the VLAN ID of the TT entry with the key and
  * check if they are the same TT client.
- * Return: true if the TT entry has the given key, false otherwise
+ * Return: %true if the TT entry has the given key, %false otherwise
  */
 static bool batadv_compare_tt(const struct hlist_node *node, const void *data2)
 {
@@ -111,7 +111,7 @@ static bool batadv_compare_tt(const struct hlist_node *node, const void *data2)
  * meant for batadv_hash_remove() callers which must not unlink an entry they
  * did not look up themselves.
  *
- * Return: true if @node belongs to the entry of @data2, false otherwise
+ * Return: %true if @node belongs to the entry of @data2, %false otherwise
  */
 static bool batadv_compare_tt_entry(const struct hlist_node *node,
 				    const void *data2)
@@ -307,7 +307,7 @@ static int batadv_tt_transmit_size_max(struct batadv_priv *bat_priv)
  * A granted reservation must be returned via batadv_tt_local_unreserve() when
  * the related object is released or was never created.
  *
- * Return: true when the reservation was granted, false otherwise.
+ * Return: %true when the reservation was granted, %false otherwise.
  */
 static bool batadv_tt_local_reserve(struct batadv_priv *bat_priv, u16 num_vlan,
 				    u16 num_entries, int *table_size)
@@ -351,7 +351,7 @@ static void batadv_tt_local_unreserve(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @addr: the mac address of the client to add
  *
- * Return: true when the reservation was granted, false otherwise.
+ * Return: %true when the reservation was granted, %false otherwise.
  */
 static bool batadv_tt_local_reserve_entry(struct batadv_priv *bat_priv,
 					  const u8 *addr)
@@ -387,7 +387,7 @@ static void batadv_tt_local_unreserve_entry(struct batadv_priv *bat_priv)
  * Each VLAN adds a per VLAN header to the full table response and therefore
  * has to be reserved before batadv_meshif_create_vlan() allocates it.
  *
- * Return: true when the reservation was granted, false otherwise.
+ * Return: %true when the reservation was granted, %false otherwise.
  */
 bool batadv_tt_local_reserve_vlan(struct batadv_priv *bat_priv,
 				  unsigned short vid)
@@ -668,7 +668,7 @@ static u16 batadv_tt_flags_get(struct batadv_tt_common_entry *common)
  * The caller must hold the flags_lock of @common. The events of an entry are
  * then queued in the same order in which its flags were modified.
  *
- * Return: true if the event was stored, false if the memory for it could not
+ * Return: %true if the event was stored, %false if the memory for it could not
  * be allocated.
  */
 static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
@@ -889,7 +889,7 @@ static void batadv_tt_local_add_roam(struct batadv_priv *bat_priv,
  * @net: namespace to search the incoming interface in
  * @ifindex: index of the interface where the client is connected to
  *
- * Return: true if @ifindex refers to a wifi interface, false otherwise (which
+ * Return: %true if @ifindex refers to a wifi interface, %false otherwise (which
  * includes the case of an unknown or missing incoming interface).
  */
 static bool batadv_tt_iif_is_wifi(struct net *net, int ifindex)
@@ -1030,8 +1030,8 @@ static u16 batadv_tt_local_dynamic_flags(struct batadv_priv *bat_priv,
  * already announced client with unchanged flags, it is enough to refresh the
  * last_seen timestamp.
  *
- * Return: true if the slow path of batadv_tt_local_refresh() is required,
- * false otherwise.
+ * Return: %true if the slow path of batadv_tt_local_refresh() is required,
+ * %false otherwise.
  */
 static bool
 batadv_tt_local_refresh_needed(struct batadv_tt_local_entry *tt_local,
@@ -1058,7 +1058,7 @@ batadv_tt_local_refresh_needed(struct batadv_tt_local_entry *tt_local,
  * @dynamic_flags: the dynamic flags the entry has to carry
  * @announce: whether an ADD event has to be queued even when no announced
  *  flag was modified
- * @roamed_back: set to true when the client returned to its original location
+ * @roamed_back: set to %true when the client returned to its original location
  *
  * A pending removal of the entry is cancelled and its dynamic flags are
  * updated. An ADD event is queued when @announce is set, the pending removal
@@ -1073,7 +1073,7 @@ batadv_tt_local_refresh_needed(struct batadv_tt_local_entry *tt_local,
  * checked that the entry is still part of the local table or is inserting it
  * under this list_lock.
  *
- * Return: true if the entry was refreshed, false if the required ADD event
+ * Return: %true if the entry was refreshed, %false if the required ADD event
  * could not be queued.
  */
 static bool
@@ -1168,7 +1168,7 @@ batadv_tt_local_refresh_locked(struct batadv_priv *bat_priv,
  * @iif_is_wifi: whether the client is connected via a wifi interface
  * @mark: the value contained in the skb->mark field of the received packet (if
  *  any)
- * @roamed_back: set to true when the client returned to its original location
+ * @roamed_back: set to %true when the client returned to its original location
  *
  * The hash bucket list_lock is only taken when the entry has to be modified or
  * announced.
@@ -1225,7 +1225,7 @@ batadv_tt_local_refresh(struct batadv_priv *bat_priv,
  * @iif_is_wifi: whether the client is connected via a wifi interface
  * @mark: the value contained in the skb->mark field of the received packet (if
  *  any)
- * @roamed_back: set to true when the client returned to its original location
+ * @roamed_back: set to %true when the client returned to its original location
  *
  * The initial ADD event is queued and the entry is inserted into the local
  * hash under the same hash bucket list_lock. A concurrent
@@ -1236,7 +1236,7 @@ batadv_tt_local_refresh(struct batadv_priv *bat_priv,
  * The entry is not inserted when its ADD could not be queued. The other nodes
  * would otherwise never be informed about the new client.
  *
- * Return: true if the entry was added, false if the client already has an
+ * Return: %true if the entry was added, %false if the client already has an
  * entry in the local table or the ADD event could not be queued.
  */
 static bool batadv_tt_local_insert(struct batadv_priv *bat_priv,
@@ -1297,7 +1297,7 @@ static bool batadv_tt_local_insert(struct batadv_priv *bat_priv,
  * @mark: the value contained in the skb->mark field of the received packet (if
  *  any)
  *
- * Return: true if the client was successfully added, false otherwise.
+ * Return: %true if the client was successfully added, %false otherwise.
  */
 bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
 			 unsigned short vid, int ifindex, u32 mark)
@@ -1928,7 +1928,7 @@ batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @tt_local_entry: local TT entry to remove
  * @message: message to append to the log on deletion
- * @roaming: true if the deletion is due to a roaming event
+ * @roaming: %true if the deletion is due to a roaming event
  * @curr_flags: pointer to store the flags of the entry before it was removed
  *
  * The (roamed) DEL change is queued and the entry is marked as
@@ -1995,7 +1995,7 @@ batadv_tt_local_remove_entry(struct batadv_priv *bat_priv,
  * @addr: the MAC address of the client to remove
  * @vid: VLAN identifier
  * @message: message to append to the log on deletion
- * @roaming: true if the deletion is due to a roaming event
+ * @roaming: %true if the deletion is due to a roaming event
  *
  * Return: the flags assigned to the local entry before being deleted
  */
@@ -2228,7 +2228,7 @@ batadv_tt_global_orig_entry_find(const struct batadv_tt_global_entry *entry,
  *
  * find out if an orig_node is already in the list of a tt_global_entry.
  *
- * Return: true if found, false otherwise
+ * Return: %true if found, %false otherwise
  */
 static bool
 batadv_tt_global_entry_has_orig(const struct batadv_tt_global_entry *entry,
@@ -2374,8 +2374,8 @@ batadv_tt_global_purge_local(struct batadv_priv *bat_priv,
  * @tt_global_entry: the global TT entry to update
  * @flags: TT flags announced for this non-mesh client
  *
- * Return: true if the originator list of @tt_global_entry has to be purged
- * before the announced originator is added, false otherwise.
+ * Return: %true if the originator list of @tt_global_entry has to be purged
+ * before the announced originator is added, %false otherwise.
  */
 static bool
 batadv_tt_global_merge_flags(struct batadv_tt_global_entry *tt_global_entry,
@@ -2487,8 +2487,8 @@ batadv_tt_global_create(const unsigned char *tt_addr, unsigned short vid,
  *
  * The caller must hold the orig_node refcount.
  *
- * Return: true if the entry has been added, updated or ignored because it
- * is announced by a backbone gateway, false otherwise
+ * Return: %true if the entry has been added, updated or ignored because it
+ * is announced by a backbone gateway, %false otherwise
  */
 static bool batadv_tt_global_add(struct batadv_priv *bat_priv,
 				 struct batadv_orig_node *orig_node,
@@ -2987,7 +2987,7 @@ batadv_tt_global_del_roaming(struct batadv_priv *bat_priv,
  * @vid: VLAN identifier
  * @message: a message explaining the reason for deleting the client to print
  *  for debugging purpose
- * @roaming: true if the deletion has been triggered by a roaming event
+ * @roaming: %true if the deletion has been triggered by a roaming event
  */
 static void batadv_tt_global_del(struct batadv_priv *bat_priv,
 				 struct batadv_orig_node *orig_node,
@@ -3112,8 +3112,8 @@ void batadv_tt_global_del_orig(struct batadv_priv *bat_priv,
  * @tt_global: global TT entry under consideration
  * @msg: storage for a pointer to a human readable reason on return
  *
- * Return: true if the entry should be purged because its roaming or temporary
- *  timer has elapsed; false otherwise
+ * Return: %true if the entry should be purged because its roaming or temporary
+ *  timer has elapsed; %false otherwise
  */
 static bool batadv_tt_global_to_purge(struct batadv_tt_global_entry *tt_global,
 				      char **msg)
@@ -3236,8 +3236,8 @@ static void batadv_tt_global_table_free(struct batadv_priv *bat_priv)
  * @tt_local_entry: local TT entry of one local client
  * @tt_global_entry: global TT entry of the remote client
  *
- * Return: true if traffic between the two clients should be dropped because
- *  either both are WiFi clients or both carry the ISOLATION flag; false
+ * Return: %true if traffic between the two clients should be dropped because
+ *  either both are WiFi clients or both carry the ISOLATION flag; %false
  *  otherwise
  */
 static bool
@@ -3439,7 +3439,7 @@ static u32 batadv_tt_global_crc(struct batadv_priv *bat_priv,
  * queued ADD is committed. The CRC and the full table responses must therefore
  * use the flags of the last committed ADD and not the current ones.
  *
- * Return: true if the entry is part of the announced local table, false if it
+ * Return: %true if the entry is part of the announced local table, %false if it
  * is still waiting for the commit of its ADD.
  */
 static bool batadv_tt_local_announced(struct batadv_tt_common_entry *tt_common,
@@ -3665,7 +3665,7 @@ batadv_tt_req_node_new(struct batadv_priv *bat_priv,
  * Checks the validity of the given local TT entry. If it is, then the provided
  * flags pointer is updated.
  *
- * Return: true if the entry is a valid, false otherwise.
+ * Return: %true if the entry is a valid, %false otherwise.
  */
 static bool batadv_tt_local_valid(void *entry_ptr,
 				  const void *data_ptr,
@@ -3685,7 +3685,7 @@ static bool batadv_tt_local_valid(void *entry_ptr,
  * Checks the validity of the given global TT entry. If it is, then the provided
  * flags pointer is updated with the per originator TT flags of @data_ptr.
  *
- * Return: true if the entry is valid and announced by @data_ptr, false
+ * Return: %true if the entry is valid and announced by @data_ptr, %false
  * otherwise.
  */
 static bool batadv_tt_global_valid(void *entry_ptr,
@@ -3784,7 +3784,7 @@ static u16 batadv_tt_tvlv_generate(struct batadv_priv *bat_priv,
  * @tt_vlan: pointer to the first tvlv VLAN entry
  * @num_vlan: number of tvlv VLAN entries
  *
- * Return: true if all the received CRCs match the locally stored ones, false
+ * Return: %true if all the received CRCs match the locally stored ones, %false
  * otherwise
  */
 static bool batadv_tt_global_check_crc(struct batadv_orig_node *orig_node,
@@ -3886,10 +3886,10 @@ static void batadv_tt_global_update_crc(struct batadv_priv *bat_priv,
  * @ttvn: the version number that the source of the message is looking for
  * @tt_vlan: pointer to the first tvlv VLAN object to request
  * @num_vlan: number of tvlv VLAN entries
- * @full_table: ask for the entire translation table if true, while only for the
- *  last TT diff otherwise
+ * @full_table: ask for the entire translation table if %true, while only for
+ *  the last TT diff otherwise
  *
- * Return: true if the TT Request was sent, false otherwise
+ * Return: %true if the TT Request was sent, %false otherwise
  */
 static bool batadv_send_tt_request(struct batadv_priv *bat_priv,
 				   struct batadv_orig_node *dst_orig_node,
@@ -3972,7 +3972,7 @@ static bool batadv_send_tt_request(struct batadv_priv *bat_priv,
  * @req_src: mac address of tt request sender
  * @req_dst: mac address of tt request recipient
  *
- * Return: true if tt request reply was sent, false otherwise.
+ * Return: %true if tt request reply was sent, %false otherwise.
  */
 static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 					  struct batadv_tvlv_tt_data *tt_data,
@@ -4105,7 +4105,7 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
  * @tt_data: tt data containing the tt request information
  * @req_src: mac address of tt request sender
  *
- * Return: always true because the request was addressed to this node and must
+ * Return: always %true because the request was addressed to this node and must
  * not be re-routed.
  */
 static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
@@ -4225,8 +4225,8 @@ static bool batadv_send_my_tt_response(struct batadv_priv *bat_priv,
  * @req_src: mac address of tt request sender
  * @req_dst: mac address of tt request recipient
  *
- * Return: true if tt request reply was sent or the request was addressed to
- * this node, false otherwise.
+ * Return: %true if tt request reply was sent or the request was addressed to
+ * this node, %false otherwise.
  */
 static bool batadv_send_tt_response(struct batadv_priv *bat_priv,
 				    struct batadv_tvlv_tt_data *tt_data,
@@ -4361,7 +4361,7 @@ static void batadv_tt_update_changes(struct batadv_priv *bat_priv,
  * @addr: the mac address of the client to check
  * @vid: VLAN identifier
  *
- * Return: true if the client is served by this node, false otherwise.
+ * Return: %true if the client is served by this node, %false otherwise.
  */
 bool batadv_is_my_client(struct batadv_priv *bat_priv, const u8 *addr,
 			 unsigned short vid)
@@ -4494,7 +4494,7 @@ static void batadv_tt_roam_purge(struct batadv_priv *bat_priv)
  * maximum number of possible roaming phases. In this case the ROAMING_ADV
  * will not be sent.
  *
- * Return: true if the ROAMING_ADV can be sent, false otherwise
+ * Return: %true if the ROAMING_ADV can be sent, %false otherwise
  */
 static bool batadv_tt_check_roam_count(struct batadv_priv *bat_priv,
 				       const u8 *client, u16 vid)
@@ -4653,8 +4653,8 @@ void batadv_tt_free(struct batadv_priv *bat_priv)
  * The caller must hold the hash bucket list_lock and the flags_lock of the
  * entry. It must have checked that the entry is still part of the local table.
  *
- * Return: true if the entry was unhashed and the caller has to drop the
- * reference of the hash after it released the flags_lock, false otherwise.
+ * Return: %true if the entry was unhashed and the caller has to drop the
+ * reference of the hash after it released the flags_lock, %false otherwise.
  */
 static bool
 batadv_tt_local_unhash_pending(struct batadv_priv *bat_priv,
@@ -4919,7 +4919,7 @@ void batadv_tt_local_commit_changes(struct batadv_priv *bat_priv)
  * @dst: destination mac address of packet
  * @vid: vlan id of packet
  *
- * Return: true when src+dst(+vid) pair should be isolated, false otherwise
+ * Return: %true when src+dst(+vid) pair should be isolated, %false otherwise
  */
 bool batadv_is_ap_isolated(struct batadv_priv *bat_priv, const u8 *src,
 			   const u8 *dst, unsigned short vid)
@@ -5046,7 +5046,7 @@ static void batadv_tt_update_orig(struct batadv_priv *bat_priv,
  * @addr: the mac address of the client to check
  * @vid: VLAN identifier
  *
- * Return: true if we know that the client has moved from its old originator
+ * Return: %true if we know that the client has moved from its old originator
  * to another one. This entry is still kept for consistency purposes and will be
  * deleted later by a DEL or because of timeout
  */
@@ -5073,7 +5073,7 @@ bool batadv_tt_global_client_is_roaming(struct batadv_priv *bat_priv,
  * @addr: the mac address of the local client to query
  * @vid: VLAN identifier
  *
- * Return: true if the local client is known to be roaming (it is not served by
+ * Return: %true if the local client is known to be roaming (it is not served by
  * this node anymore) or not. If yes, the client is still present in the table
  * to keep the latter consistent with the node TTVN
  */
@@ -5101,7 +5101,7 @@ bool batadv_tt_local_client_is_roaming(struct batadv_priv *bat_priv,
  * @addr: mac address of the client
  * @vid: VLAN id of the new temporary global translation table
  *
- * Return: true when temporary tt entry could be added, false otherwise
+ * Return: %true when temporary tt entry could be added, %false otherwise
  */
 bool batadv_tt_add_temporary_global_entry(struct batadv_priv *bat_priv,
 					  struct batadv_orig_node *orig_node,
@@ -5386,8 +5386,8 @@ int batadv_tt_init(struct batadv_priv *bat_priv)
  * @addr: the mac address of the client
  * @vid: the identifier of the VLAN where this client is connected
  *
- * Return: true if the client is marked with the %BATADV_TT_CLIENT_ISOLA flag,
- * false otherwise
+ * Return: %true if the client is marked with the %BATADV_TT_CLIENT_ISOLA flag,
+ * %false otherwise
  */
 bool batadv_tt_global_is_isolated(struct batadv_priv *bat_priv,
 				  const u8 *addr, unsigned short vid)
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index c6775caed8af..c5252d4a7b7f 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -280,8 +280,8 @@ void batadv_tvlv_container_register(struct batadv_priv *bat_priv,
  * @additional_packet_len: requested additional packet size on top of minimum
  *  size
  *
- * Return: true if the packet buffer could be changed to the requested size,
- * false otherwise.
+ * Return: %true if the packet buffer could be changed to the requested size,
+ * %false otherwise.
  */
 static bool batadv_tvlv_realloc_packet_buff(struct batadv_ogm_buf *ogm_buff,
 					    size_t additional_packet_len)
@@ -510,8 +510,8 @@ static struct batadv_tvlv_hdr *batadv_tvlv_hdr_next(void **tvlv_value, u16 *tvlv
  * @type: tvlv container type to look for
  * @version: tvlv container version to look for
  *
- * Return: true if a container of the given type and version is present in the
- * tvlv buffer, false otherwise.
+ * Return: %true if a container of the given type and version is present in the
+ * tvlv buffer, %false otherwise.
  */
 static bool batadv_tvlv_containers_contain(void *tvlv_value,
 					   u16 tvlv_value_len, u8 type,
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index c41a420d7400..155a0c03251a 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -1398,7 +1398,7 @@ struct batadv_tp_vars_common {
  * struct batadv_tp_sender_cc - congestion control variables
  */
 struct batadv_tp_sender_cc {
-	/** @fast_recovery: true if in Fast Recovery mode */
+	/** @fast_recovery: %true if in Fast Recovery mode */
 	bool fast_recovery:1;
 
 	/** @dup_acks: duplicate ACKs counter */

-- 
2.47.3

