Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42325606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=AFbv+JPC
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id D4DB5847C5
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:20:13 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750413;
 b=ThE/9HGStp4/L9Q1B3UKBZPyfDM92M9fiEaSXGtGB01SPj+paFk3zLDZBCdtsEOj8XmZL
 rb0Iw4PFHa2ozV49qlJYhY4D7jsQMqWblwFyV5wmKsZtj10zgf6hhqoT9ggiQUDvYVrBO5a
 EBMablDaMS5HQ2qdLJ+kkje+tDhFSRg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750413; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=16Cz+kzT1eAVLR8bJ3v5Rqn5RZPmAFafo0QhIJvGTNI=;
 b=xC/as6WoYU4wjSDlgq4SS2YPrECafmJNivxImhCOAE20wRRdSQGnD2mRriuOEfLQHfIdN
 jX8iD1X/26ZT2hgMV9hC7NewV9B18UcrVLmgUDBoeHKaYITTTJ5yMcttSpTgrJlsjAhM2Sd
 XOwpbtLQn44obDvLpfZGDD6aGYhnQ8Q=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 7785484A8B
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:52 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750272;
	b=r79dVZq5fiXmNIHuxRUw+GId/3EGdV+NUkSbSfdpYKjwxspbBC9uNbIOosiUDPAi2/sfDg
	pGgFyZ6yGB6PDgJaJnr0/Nj+2/arGDbuN1qwX2Ni4UN/7dTiE84U/1CW4ng1vuefmVaLl3
	TJeFwyP+KvnsLXgJuQI1IMr8XaWOB5s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750272;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=16Cz+kzT1eAVLR8bJ3v5Rqn5RZPmAFafo0QhIJvGTNI=;
	b=eKtn05Y5iGCjSMcCE63F+YDLOjyHzk7t4rK4Wlc2pX1yEXM/0L9Cbfemitm7kmPabkM702
	GXJg77Y7zYQyjXk36njQ5BkdI8C21qcGwU8chIH92OkRZajxEd+Hf9ShITnF7TxAKDEtNo
	yIReW5b8+n2IkK/8oZZ+JdXm4W8lMXY=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=AFbv+JPC;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 2BC33203B7;
	Tue, 08 Dec 2026 17:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750272;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=16Cz+kzT1eAVLR8bJ3v5Rqn5RZPmAFafo0QhIJvGTNI=;
	b=AFbv+JPCBMX87Yj2OaPnNv+NlX5f7+BrcpIQ8ysye7F9rJC/xvzWUwZcfr2v4SXMW4nBNj
	khv7pSTp6eGTZhCobaaelDjePh5/0L+BiZfq2VNvw7gjuLU0YvllRLqzdAwVjXWjB3+MeJ
	yMsuwfF7Yyp63qd0VqG/9aXITWvnCzU=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:23 +0100
Subject: [PATCH batadv v2 05/11] batman-adv: mark parameter references in
 kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-5-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=59133; i=sven@narfation.org;
 h=from:subject:message-id; bh=HPsmrUjz9jMis0qc8sPlPQZNhmDT0MaDxaRgHMJG3yQ=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1kuu7nuV8jJw5vMoPobOUO+uL3tYnzA8MPTkORIS8
 fmu57YdHaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJKB5gZLi8RG9GulJ5wFbv
 Tp+2KfPnbcmN+Vg86cgM7xtpjmtqteQY/oeIFxVnBG542fhNPODo3yvbi/PUAn3OHJ626MGhue0
 6pTwA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: YB47XA3GNUB2N62JII2LGSZPLU7IUWGG
X-Message-ID-Hash: YB47XA3GNUB2N62JII2LGSZPLU7IUWGG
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/YB47XA3GNUB2N62JII2LGSZPLU7IUWGG/>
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

Some kernel-doc descriptions refer to a parameter of the function by its
name but without the "@" marker. kernel-doc can't highlight them as
parameters in this case.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c            | 10 +++---
 net/batman-adv/bat_v.c                 |  2 +-
 net/batman-adv/bitarray.c              |  2 +-
 net/batman-adv/bitarray.h              |  6 ++--
 net/batman-adv/bridge_loop_avoidance.c | 14 ++++----
 net/batman-adv/distributed-arp-table.c | 12 +++----
 net/batman-adv/distributed-arp-table.h |  2 +-
 net/batman-adv/fragmentation.c         |  4 +--
 net/batman-adv/gateway_client.c        |  2 +-
 net/batman-adv/hard-interface.c        |  6 ++--
 net/batman-adv/main.c                  |  2 +-
 net/batman-adv/main.h                  | 18 +++++-----
 net/batman-adv/mesh-interface.c        | 10 +++---
 net/batman-adv/multicast.c             | 46 ++++++++++++------------
 net/batman-adv/multicast_forw.c        | 38 ++++++++++----------
 net/batman-adv/originator.c            | 22 ++++++------
 net/batman-adv/routing.c               |  8 ++---
 net/batman-adv/send.c                  | 18 +++++-----
 net/batman-adv/tp_meter.c              |  4 +--
 net/batman-adv/translation-table.c     | 64 ++++++++++++++++++----------------
 net/batman-adv/tvlv.c                  | 14 ++++----
 21 files changed, 153 insertions(+), 151 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index ca7e70418855..3a5440464da3 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -1095,7 +1095,7 @@ static u8 batadv_iv_ogm_neigh_ifinfo_sum(struct batadv_priv *bat_priv,
  *  originator
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: the orig node who originally emitted the ogm packet
- * @orig_ifinfo: ifinfo for the outgoing interface of the orig_node
+ * @orig_ifinfo: ifinfo for the outgoing interface of the @orig_node
  * @ethhdr: Ethernet header of the OGM
  * @batadv_ogm_packet: the ogm packet
  * @if_incoming: interface where the packet was received
@@ -2244,8 +2244,8 @@ batadv_iv_ogm_orig_dump(struct sk_buff *msg, struct netlink_callback *cb,
  * @diff: pointer to integer receiving the calculated difference
  *
  * The content of *@diff is only valid when this function returns %true.
- * It is less, equal to or greater than %0 if the metric via neigh1 is lower,
- * the same as or higher than the metric via neigh2
+ * It is less, equal to or greater than %0 if the metric via @neigh1 is lower,
+ * the same as or higher than the metric via @neigh2
  *
  * Return: %true when the difference could be calculated, %false otherwise
  */
@@ -2419,8 +2419,8 @@ batadv_iv_ogm_neigh_dump(struct sk_buff *msg, struct netlink_callback *cb,
  * @neigh2: the second neighbor object of the comparison
  * @if_outgoing2: outgoing interface for the second neighbor
  *
- * Return: a value less, equal to or greater than %0 if the metric via neigh1 is
- * lower, the same as or higher than the metric via neigh2
+ * Return: a value less, equal to or greater than %0 if the metric via @neigh1
+ * is lower, the same as or higher than the metric via @neigh2
  */
 static int batadv_iv_ogm_neigh_cmp(struct batadv_neigh_node *neigh1,
 				   struct batadv_hard_iface *if_outgoing1,
diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 420dce6b7764..480501e8df97 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -663,7 +663,7 @@ batadv_v_gw_get_best_gw_node(struct batadv_priv *bat_priv)
  * @curr_gw_orig: originator representing the currently selected GW
  * @orig_node: the originator representing the new candidate
  *
- * Return: %true if orig_node can be selected as current GW, %false otherwise
+ * Return: %true if @orig_node can be selected as current GW, %false otherwise
  */
 static bool batadv_v_gw_is_eligible(struct batadv_priv *bat_priv,
 				    struct batadv_orig_node *curr_gw_orig,
diff --git a/net/batman-adv/bitarray.c b/net/batman-adv/bitarray.c
index 7daa5367a1cf..8a9ed97be994 100644
--- a/net/batman-adv/bitarray.c
+++ b/net/batman-adv/bitarray.c
@@ -34,7 +34,7 @@ static void batadv_bitmap_shift_left(unsigned long *seq_bits, s32 n)
  * @seq_bits: pointer to the sequence number bitmap of received packets
  * @seq_num_diff: difference between the current/received sequence number and
  *  the last sequence number
- * @set_mark: whether this packet should be marked in seq_bits
+ * @set_mark: whether this packet should be marked in @seq_bits
  *
  * Return: %true if the window was moved (either new or very old),
  *  %false if the window was not moved/shifted.
diff --git a/net/batman-adv/bitarray.h b/net/batman-adv/bitarray.h
index 7238827a9d6c..693b5690401a 100644
--- a/net/batman-adv/bitarray.h
+++ b/net/batman-adv/bitarray.h
@@ -18,11 +18,11 @@
  * batadv_test_bit() - check if bit is set in the current window
  *
  * @seq_bits: pointer to the sequence number bitmap of received packets
- * @last_seqno: latest sequence number in seq_bits
+ * @last_seqno: latest sequence number in @seq_bits
  * @curr_seqno: sequence number to test for
  *
- * Return: %true if the corresponding bit in the given seq_bits is set
- * and curr_seqno is within range of last_seqno. Otherwise returns %false.
+ * Return: %true if the corresponding bit in the given @seq_bits is set
+ * and @curr_seqno is within range of @last_seqno. Otherwise returns %false.
  */
 static inline bool batadv_test_bit(const unsigned long *seq_bits,
 				   u32 last_seqno, u32 curr_seqno)
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 5ce074f48e58..510f138ec7b2 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -1316,7 +1316,7 @@ static bool batadv_bla_process_claim(struct batadv_priv *bat_priv,
  * @now: whether the whole hash shall be wiped now
  *
  * Check when we last heard from other nodes, and remove them in case of
- * a time out, or clean all backbone gws if now is set.
+ * a time out, or clean all backbone gws if @now is set.
  */
 static void batadv_bla_purge_backbone_gw(struct batadv_priv *bat_priv, int now)
 {
@@ -1386,11 +1386,11 @@ static void batadv_bla_purge_backbone_gw(struct batadv_priv *bat_priv, int now)
 /**
  * batadv_bla_purge_claims() - Remove claims after a timeout or immediately
  * @bat_priv: the bat priv with all the mesh interface information
- * @primary_if: the selected primary interface, may be %NULL if now is set
+ * @primary_if: the selected primary interface, may be %NULL if @now is set
  * @now: whether the whole hash shall be wiped now
  *
  * Check when we heard last time from our own claims, and remove them in case of
- * a time out, or clean all claims if now is set
+ * a time out, or clean all claims if @now is set
  */
 static void batadv_bla_purge_claims(struct batadv_priv *bat_priv,
 				    struct batadv_hard_iface *primary_if,
@@ -1843,12 +1843,12 @@ bool batadv_bla_check_bcast_duplist(struct batadv_priv *bat_priv,
 
 /**
  * batadv_bla_is_backbone_gw_orig() - Check if the originator is a gateway for
- *  the VLAN identified by vid.
+ *  the VLAN identified by @vid.
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig: originator mac address
  * @vid: VLAN identifier
  *
- * Return: %true if orig is a backbone for this vid, %false otherwise.
+ * Return: %true if @orig is a backbone for this @vid, %false otherwise.
  */
 bool batadv_bla_is_backbone_gw_orig(struct batadv_priv *bat_priv,
 				    const u8 *orig, unsigned short vid)
@@ -1892,7 +1892,7 @@ bool batadv_bla_is_backbone_gw_orig(struct batadv_priv *bat_priv,
  * obtained from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: %true if the orig_node is also a gateway on the mesh interface,
+ * Return: %true if the @orig_node is also a gateway on the mesh interface,
  * otherwise it returns %false.
  */
 bool batadv_bla_is_backbone_gw(struct sk_buff *skb,
@@ -2579,7 +2579,7 @@ int batadv_bla_backbone_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * @addr: mac address of which the claim status is checked
  * @vid: the VLAN ID
  *
- * addr is checked if this address is claimed by the local device itself.
+ * @addr is checked if this address is claimed by the local device itself.
  *
  * Return: %true if bla is disabled, the mac is not claimed or is claimed by the
  * device, %false if the device addr is already claimed by another gateway
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index 92d1b677839d..79dbbe3f0226 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -221,7 +221,7 @@ static bool batadv_dat_to_purge(struct batadv_dat_entry *dat_entry)
  *	      %false otherwise. %NULL deletes all entries
  *
  * Loops over each entry in the DAT local storage and deletes it if and only if
- * the to_purge function passed as argument returns %true.
+ * the @to_purge function passed as argument returns %true.
  */
 static void __batadv_dat_purge(struct batadv_priv *bat_priv,
 			       bool (*to_purge)(struct batadv_dat_entry *))
@@ -359,7 +359,7 @@ static __be32 batadv_arp_ip_dst(struct sk_buff *skb, int hdr_size)
  * @data: &struct batadv_dat_entry_key to hash
  * @size: size of the hash table
  *
- * Return: the selected index in the hash table for the given data.
+ * Return: the selected index in the hash table for the given @data.
  */
 static u32 batadv_hash_dat(const void *data, u32 size)
 {
@@ -705,7 +705,7 @@ static void batadv_choose_next_candidate(struct batadv_priv *bat_priv,
  *
  * An originator O is selected if and only if its DHT_ID value is one of three
  * closest values (from the LEFT, with wrap around if needed) then the hash
- * value of the key. ip_dst is the key.
+ * value of the key. @ip_dst is the key.
  *
  * Return: the candidate array of size %BATADV_DAT_CANDIDATES_NUM or %NULL on
  * error. The selected orig_nodes have an increased refcounter.
@@ -1774,7 +1774,7 @@ static bool batadv_dat_get_dhcp_chaddr(struct sk_buff *skb, u8 *buf)
  * into the DHT.
  *
  * For the DHT propagation, client MAC + IP will appear as the ARP Reply
- * transmitter (and hw_dst/ip_dst as the target).
+ * transmitter (and @hw_dst/@ip_dst as the target).
  */
 static void batadv_dat_put_dhcp(struct batadv_priv *bat_priv, const u8 *chaddr,
 				__be32 yiaddr, const u8 *hw_dst, __be32 ip_dst,
@@ -1816,8 +1816,8 @@ static void batadv_dat_put_dhcp(struct batadv_priv *bat_priv, const u8 *chaddr,
  * @yiaddr: a buffer to store the DHCP Your IP Address in
  *
  * Checks whether the given skb is a valid DHCPACK. And if so, stores the
- * IPv4 server source address (ip_src), client MAC address (chaddr) and client
- * IPv4 address (yiaddr) in the provided buffers.
+ * IPv4 server source address (@ip_src), client MAC address (@chaddr) and client
+ * IPv4 address (@yiaddr) in the provided buffers.
  *
  * Caller needs to ensure that the skb network header is set correctly.
  *
diff --git a/net/batman-adv/distributed-arp-table.h b/net/batman-adv/distributed-arp-table.h
index 807178fd28c5..7d3da9471057 100644
--- a/net/batman-adv/distributed-arp-table.h
+++ b/net/batman-adv/distributed-arp-table.h
@@ -42,7 +42,7 @@ bool batadv_dat_drop_broadcast_packet(struct batadv_priv *bat_priv,
 				      struct batadv_forw_packet *forw_packet);
 
 /**
- * batadv_dat_init_orig_node_addr() - assign a DAT address to the orig_node
+ * batadv_dat_init_orig_node_addr() - assign a DAT address to the @orig_node
  * @orig_node: the node to assign the DAT address to
  */
 static inline void
diff --git a/net/batman-adv/fragmentation.c b/net/batman-adv/fragmentation.c
index b4cccb6fc5aa..c54245b1fc53 100644
--- a/net/batman-adv/fragmentation.c
+++ b/net/batman-adv/fragmentation.c
@@ -97,12 +97,12 @@ static size_t batadv_frag_size_limit(void)
  * @chain: chain in fragments table to init
  * @seqno: sequence number of the received fragment
  *
- * Make chain ready for a fragment with sequence number "seqno". Delete existing
+ * Make @chain ready for a fragment with sequence number @seqno. Delete existing
  * entries if they have an "old" sequence number.
  *
  * Caller must hold chain->lock.
  *
- * Return: %true if chain is empty and the caller can just insert the new
+ * Return: %true if @chain is empty and the caller can just insert the new
  * fragment without searching for the right position.
  */
 static bool batadv_frag_init_chain(struct batadv_frag_table_entry *chain,
diff --git a/net/batman-adv/gateway_client.c b/net/batman-adv/gateway_client.c
index 2b680a5e7506..103b2e6e43ec 100644
--- a/net/batman-adv/gateway_client.c
+++ b/net/batman-adv/gateway_client.c
@@ -472,7 +472,7 @@ void batadv_gw_node_update(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_gw_node_delete() - Remove orig_node from gateway list
+ * batadv_gw_node_delete() - Remove @orig_node from gateway list
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: orig node which is currently in process of being removed
  */
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 8085b17ff27a..5792871feb42 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -75,7 +75,7 @@ void batadv_hardif_release(struct kref *ref)
  *
  * Caller must hold the rtnl lock.
  *
- * Return: &struct batadv_hard_iface of net_dev, %NULL on errors.
+ * Return: &struct batadv_hard_iface of @net_dev, %NULL on errors.
  * The returned object has an increased refcounter.
  */
 struct batadv_hard_iface *
@@ -348,7 +348,7 @@ static bool batadv_is_cfg80211_netdev(struct net_device *net_device)
 }
 
 /**
- * batadv_wifi_flags_evaluate() - calculate wifi flags for net_device
+ * batadv_wifi_flags_evaluate() - calculate wifi flags for @net_device
  * @net_device: the device to check
  *
  * Return: &enum batadv_hard_iface_wifi_flags flags of the device
@@ -405,7 +405,7 @@ u32 batadv_netdev_get_wifi_flags(struct net_device *net_dev)
 }
 
 /**
- * batadv_hardif_get_wifi_flags() - retrieve wifi flags for hard_iface
+ * batadv_hardif_get_wifi_flags() - retrieve wifi flags for @hard_iface
  * @hard_iface: the device to check
  *
  * Return: &enum batadv_hard_iface_wifi_flags flags of the device
diff --git a/net/batman-adv/main.c b/net/batman-adv/main.c
index 74dd50a40859..952f48ca14bb 100644
--- a/net/batman-adv/main.c
+++ b/net/batman-adv/main.c
@@ -690,7 +690,7 @@ unsigned short batadv_get_vid(struct sk_buff *skb, size_t header_len)
  * @vid: the VLAN identifier for which the AP isolation attributed as to be
  *  looked up
  *
- * Return: %true if AP isolation is on for the VLAN identified by vid, %false
+ * Return: %true if AP isolation is on for the VLAN identified by @vid, %false
  * otherwise
  */
 bool batadv_vlan_ap_isola_get(struct batadv_priv *bat_priv, unsigned short vid)
diff --git a/net/batman-adv/main.h b/net/batman-adv/main.h
index 8c83ff766dfc..9878b45a98d8 100644
--- a/net/batman-adv/main.h
+++ b/net/batman-adv/main.h
@@ -259,12 +259,12 @@ static inline bool batadv_compare_eth(const void *data1, const void *data2)
 }
 
 /**
- * batadv_has_timed_out() - compares current time (jiffies) and timestamp +
- *  timeout
+ * batadv_has_timed_out() - compares current time (jiffies) and @timestamp +
+ *  @timeout
  * @timestamp:		base value to compare with (in jiffies)
  * @timeout:		added to base value before comparing (in milliseconds)
  *
- * Return: %true if current time is after timestamp + timeout
+ * Return: %true if current time is after @timestamp + @timeout
  */
 static inline bool batadv_has_timed_out(unsigned long timestamp,
 					unsigned int timeout)
@@ -276,13 +276,13 @@ static inline bool batadv_has_timed_out(unsigned long timestamp,
  * batadv_atomic_dec_not_zero() - Decrease unless the number is %0
  * @v: pointer of type atomic_t
  *
- * Return: non-zero if v was not %0, and zero otherwise.
+ * Return: non-zero if @v was not %0, and zero otherwise.
  */
 #define batadv_atomic_dec_not_zero(v)	atomic_add_unless((v), -1, 0)
 
 /**
  * batadv_smallest_signed_int() - Returns the smallest signed integer in two's
- *  complement with the sizeof x
+ *  complement with the sizeof @x
  * @x: type of integer
  *
  * Return: smallest signed integer of type
@@ -290,7 +290,7 @@ static inline bool batadv_has_timed_out(unsigned long timestamp,
 #define batadv_smallest_signed_int(x) (1u << (7u + 8u * (sizeof(x) - 1u)))
 
 /**
- * batadv_seq_before() - Checks if a sequence number x is a predecessor of y
+ * batadv_seq_before() - Checks if a sequence number @x is a predecessor of @y
  * @x: potential predecessor of @y
  * @y: value to compare @x against
  *
@@ -305,7 +305,7 @@ static inline bool batadv_has_timed_out(unsigned long timestamp,
  * * when adding 128 - it is neither a predecessor nor a successor,
  * * after adding more than 127 to the starting value - it is a successor
  *
- * Return: %true when x is a predecessor of y, %false otherwise
+ * Return: %true when @x is a predecessor of @y, %false otherwise
  */
 #define batadv_seq_before(x, y) ({ \
 	typeof(x)_d1 = (x); \
@@ -316,7 +316,7 @@ static inline bool batadv_has_timed_out(unsigned long timestamp,
 })
 
 /**
- * batadv_seq_after() - Checks if a sequence number x is a successor of y
+ * batadv_seq_after() - Checks if a sequence number @x is a successor of @y
  * @x: potential successor of @y
  * @y: value to compare @x against
  *
@@ -331,7 +331,7 @@ static inline bool batadv_has_timed_out(unsigned long timestamp,
  * * when adding 128 - it is neither a predecessor nor a successor,
  * * after adding more than 127 to the starting value - it is a successor
  *
- * Return: %true when x is a successor of y, %false otherwise
+ * Return: %true when @x is a successor of @y, %false otherwise
  */
 #define batadv_seq_after(x, y) batadv_seq_before(y, x)
 
diff --git a/net/batman-adv/mesh-interface.c b/net/batman-adv/mesh-interface.c
index 20a9b1a1051f..74ab9f20df79 100644
--- a/net/batman-adv/mesh-interface.c
+++ b/net/batman-adv/mesh-interface.c
@@ -85,7 +85,7 @@ int batadv_skb_head_push(struct sk_buff *skb, unsigned int len)
 }
 
 /**
- * batadv_sum_counter() - Sum the cpu-local counters for index 'idx'
+ * batadv_sum_counter() - Sum the cpu-local counters for index @idx
  * @bat_priv: the bat priv with all the mesh interface information
  * @idx: index of counter to sum up
  *
@@ -578,7 +578,7 @@ void batadv_meshif_vlan_release(struct kref *ref)
  * @bat_priv: the bat priv with all the mesh interface information
  * @vid: the identifier of the vlan object to retrieve
  *
- * Return: the private data of the vlan matching the vid passed as argument or
+ * Return: the private data of the vlan matching the @vid passed as argument or
  * %NULL otherwise. The refcounter of the returned object is incremented by 1.
  */
 struct batadv_meshif_vlan *batadv_meshif_vlan_get(struct batadv_priv *bat_priv,
@@ -735,8 +735,8 @@ static int batadv_interface_add_vid(struct net_device *dev, __be16 proto,
  * @proto: protocol of the vlan id
  * @vid: identifier of the deleted vlan
  *
- * Destroy all the internal structures used to handle the vlan identified by vid
- * on top of the mesh interface
+ * Destroy all the internal structures used to handle the vlan identified by
+ * @vid on top of the mesh interface
  *
  * Return: %0 on success, %-EINVAL if the specified prototype is not
  * %ETH_P_8021Q or %-ENOENT if the specified vlan id wasn't registered.
@@ -1195,7 +1195,7 @@ static void batadv_meshif_destroy_netlink(struct net_device *mesh_iface,
  * batadv_meshif_is_valid() - Check whether device is a batadv mesh interface
  * @net_dev: device which should be checked
  *
- * Return: %true when net_dev is a batman-adv interface, %false otherwise
+ * Return: %true when @net_dev is a batman-adv interface, %false otherwise
  */
 bool batadv_meshif_is_valid(const struct net_device *net_dev)
 {
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index e2577faa2f8e..650010cfa672 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -360,12 +360,12 @@ static bool batadv_mcast_mla_is_duplicate(const u8 *mcast_addr,
  * @flags: flags indicating the new multicast state
  *
  * Collects multicast addresses of IPv4 multicast listeners residing
- * on this kernel on the given mesh interface, dev, in
- * the given mcast_list. In general, multicast listeners provided by
+ * on this kernel on the given mesh interface, @dev, in
+ * the given @mcast_list. In general, multicast listeners provided by
  * your multicast receiving applications run directly on this node.
  *
  * Return: %-ENOMEM on memory allocation error or the number of
- * items added to the mcast_list otherwise.
+ * items added to the @mcast_list otherwise.
  */
 static int
 batadv_mcast_mla_meshif_get_ipv4(struct net_device *dev,
@@ -426,12 +426,12 @@ batadv_mcast_mla_meshif_get_ipv4(struct net_device *dev,
  * @flags: flags indicating the new multicast state
  *
  * Collects multicast addresses of IPv6 multicast listeners residing
- * on this kernel on the given mesh interface, dev, in
- * the given mcast_list. In general, multicast listeners provided by
+ * on this kernel on the given mesh interface, @dev, in
+ * the given @mcast_list. In general, multicast listeners provided by
  * your multicast receiving applications run directly on this node.
  *
  * Return: %-ENOMEM on memory allocation error or the number of
- * items added to the mcast_list otherwise.
+ * items added to the @mcast_list otherwise.
  */
 #if IS_ENABLED(CONFIG_IPV6)
 static int
@@ -508,17 +508,17 @@ batadv_mcast_mla_meshif_get_ipv6(struct net_device *dev,
  * @flags: flags indicating the new multicast state
  *
  * Collects multicast addresses of multicast listeners residing
- * on this kernel on the given mesh interface, dev, in
- * the given mcast_list. In general, multicast listeners provided by
+ * on this kernel on the given mesh interface, @dev, in
+ * the given @mcast_list. In general, multicast listeners provided by
  * your multicast receiving applications run directly on this node.
  *
- * If there is a bridge interface on top of dev, collect from that one
+ * If there is a bridge interface on top of @dev, collect from that one
  * instead. Just like with IP addresses and routes, multicast listeners
  * will(/should) register to the bridge interface instead of an
  * enslaved bat0.
  *
  * Return: %-ENOMEM on memory allocation error or the number of
- * items added to the mcast_list otherwise.
+ * items added to the @mcast_list otherwise.
  */
 static int
 batadv_mcast_mla_meshif_get(struct net_device *dev,
@@ -580,8 +580,8 @@ static void batadv_mcast_mla_br_addr_cpy(char *dst, const struct br_ip *src)
  *
  * Collects multicast addresses of multicast listeners residing
  * on foreign, non-mesh devices which we gave access to our mesh via
- * a bridge on top of the given mesh interface, dev, in the given
- * mcast_list.
+ * a bridge on top of the given mesh interface, @dev, in the given
+ * @mcast_list.
  *
  * Return: %-ENOMEM on memory allocation error or the number of
  * items reported by the bridge otherwise.
@@ -662,7 +662,7 @@ static int batadv_mcast_mla_bridge_get(struct net_device *dev,
  * batadv_mcast_mla_list_free() - free a list of multicast addresses
  * @mcast_list: the list to free
  *
- * Removes and frees all items in the given mcast_list.
+ * Removes and frees all items in the given @mcast_list.
  */
 static void batadv_mcast_mla_list_free(struct hlist_head *mcast_list)
 {
@@ -681,9 +681,9 @@ static void batadv_mcast_mla_list_free(struct hlist_head *mcast_list)
  * @mcast_list: a list of addresses which should _not_ be removed
  *
  * Retracts the announcement of any multicast listener from the
- * translation table except the ones listed in the given mcast_list.
+ * translation table except the ones listed in the given @mcast_list.
  *
- * If mcast_list is %NULL then all are retracted.
+ * If @mcast_list is %NULL then all are retracted.
  *
  * Caller needs to hold bat_priv->mcast.mla_lock.
  */
@@ -715,7 +715,7 @@ static void batadv_mcast_mla_tt_retract(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @mcast_list: a list of addresses which are going to get added
  *
- * Adds multicast listener announcements from the given mcast_list to the
+ * Adds multicast listener announcements from the given @mcast_list to the
  * translation table if they have not been added yet.
  *
  * Caller needs to hold bat_priv->mcast.mla_lock.
@@ -1155,7 +1155,7 @@ static int batadv_mcast_forw_mode_check(struct batadv_priv *bat_priv,
  * @ethhdr: ethernet header of a packet
  *
  * Return: the number of nodes which want all IPv4 multicast traffic if the
- * given ethhdr is from an IPv4 packet or the number of nodes which want all
+ * given @ethhdr is from an IPv4 packet or the number of nodes which want all
  * IPv6 traffic if it matches an IPv6 packet.
  */
 static int batadv_mcast_forw_want_all_ip_count(struct batadv_priv *bat_priv,
@@ -1627,7 +1627,7 @@ int batadv_mcast_forw_send(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @mcast_flags: flags indicating the new multicast state
  *
  * If the %BATADV_MCAST_WANT_ALL_UNSNOOPABLES flag of this originator,
- * orig, has toggled then this method updates the counter and the list
+ * @orig, has toggled then this method updates the counter and the list
  * accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1673,7 +1673,7 @@ static void batadv_mcast_want_unsnoop_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the %BATADV_MCAST_WANT_ALL_IPV4 flag of this originator, orig, has
+ * If the %BATADV_MCAST_WANT_ALL_IPV4 flag of this originator, @orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1719,7 +1719,7 @@ static void batadv_mcast_want_ipv4_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the %BATADV_MCAST_WANT_ALL_IPV6 flag of this originator, orig, has
+ * If the %BATADV_MCAST_WANT_ALL_IPV6 flag of this originator, @orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1765,7 +1765,7 @@ static void batadv_mcast_want_ipv6_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the %BATADV_MCAST_WANT_NO_RTR4 flag of this originator, orig, has
+ * If the %BATADV_MCAST_WANT_NO_RTR4 flag of this originator, @orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1811,7 +1811,7 @@ static void batadv_mcast_want_rtr4_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the %BATADV_MCAST_WANT_NO_RTR6 flag of this originator, orig, has
+ * If the %BATADV_MCAST_WANT_NO_RTR6 flag of this originator, @orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1857,7 +1857,7 @@ static void batadv_mcast_want_rtr6_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the %BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag of this originator, orig, has
+ * If the %BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag of this originator, @orig, has
  * toggled then this method updates the counter accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index 26da1423dbca..3318fdcbbf69 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -45,7 +45,7 @@
  * @len: stores the total amount of bytes pushed
  *
  * Performs an skb_push() onto the given skb and adds the amount of pushed bytes
- * to the given len pointer.
+ * to the given @len pointer.
  *
  * Return: the return value of the skb_push() call.
  */
@@ -140,12 +140,12 @@ batadv_mcast_forw_orig_entry(struct hlist_node *node,
  * @num_dests: a pointer to store the number of pushed addresses in
  * @tvlv_len: stores the amount of currently pushed TVLV bytes
  *
- * If the orig_node is a BLA backbone gateway, if there is not enough skb
- * headroom available or if num_dests is already at its maximum (65535) then
- * neither the skb nor num_dests is changed. Otherwise the originator's MAC
- * address is pushed onto the given skb and num_dests incremented by one.
+ * If the @orig_node is a BLA backbone gateway, if there is not enough skb
+ * headroom available or if @num_dests is already at its maximum (65535) then
+ * neither the skb nor @num_dests is changed. Otherwise the originator's MAC
+ * address is pushed onto the given skb and @num_dests incremented by one.
  *
- * Return: %true if the orig_node is a backbone gateway or if an orig address
+ * Return: %true if the @orig_node is a backbone gateway or if an orig address
  *  was pushed successfully, %false otherwise.
  */
 static bool batadv_mcast_forw_push_dest(struct batadv_priv *bat_priv,
@@ -357,7 +357,7 @@ static bool batadv_mcast_forw_push_want_rtr(struct batadv_priv *bat_priv,
  * @offset: the offset from the skb data from which to scrape
  * @len: the amount of bytes to scrape starting from the offset
  *
- * Scrapes/removes len bytes from the given skb at the given offset from the
+ * Scrapes/removes @len bytes from the given skb at the given @offset from the
  * skb data.
  *
  * Caller needs to ensure that the region from the skb data's start up
@@ -531,7 +531,7 @@ batadv_mcast_forw_push_dests(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * Pushes a multicast tracker TVLV header onto the given skb, including the
  * generic TVLV header but excluding the destination MAC addresses.
  *
- * The provided num_dests value is taken into consideration to set the
+ * The provided @num_dests value is taken into consideration to set the
  * num_dests field in the tracker header and to set the appropriate TVLV length
  * value fields.
  *
@@ -642,17 +642,17 @@ batadv_mcast_forw_push_hdr(struct sk_buff *skb, unsigned short tvlv_len)
  * @num_dests: number of remaining destination MAC entries to iterate over
  *
  * This sorts destination entries into either the original batman-adv
- * multicast packet or the skb (copy) that is going to be sent to comp_neigh
+ * multicast packet or the skb (copy) that is going to be sent to @comp_neigh
  * next.
  *
  * In preparation for the next, to be (unicast) transmitted batman-adv multicast
  * packet skb to be sent to the given neighbor node, tries to collect all
  * originator MAC addresses that have the given neighbor node as their next hop
- * in the to be transmitted skb (copy), which next_dest points into. That is we
- * zero all destination entries in next_dest which do not have comp_neigh as
+ * in the to be transmitted skb (copy), which @next_dest points into. That is we
+ * zero all destination entries in @next_dest which do not have @comp_neigh as
  * their next hop. And zero all destination entries in the original skb that
- * would have comp_neigh as their next hop (to avoid redundant transmissions and
- * duplicated payload later).
+ * would have @comp_neigh as their next hop (to avoid redundant transmissions
+ * and duplicated payload later).
  */
 static void
 batadv_mcast_forw_scrub_dests(struct batadv_priv *bat_priv,
@@ -701,13 +701,13 @@ batadv_mcast_forw_scrub_dests(struct batadv_priv *bat_priv,
 /**
  * batadv_mcast_forw_shrink_fill() - swap slot with next non-zero destination
  * @slot: the to be filled zero-MAC destination entry in a tracker TVLV
- * @num_dests_slot: remaining entries in tracker TVLV from/including slot
+ * @num_dests_slot: remaining entries in tracker TVLV from/including @slot
  *
  * Searches for the next non-zero-MAC destination entry in a tracker TVLV after
- * the given slot pointer. And if found, swaps it with the zero-MAC destination
- * entry which the slot points to.
+ * the given @slot pointer. And if found, swaps it with the zero-MAC destination
+ * entry which the @slot points to.
  *
- * Return: %true if slot was swapped/filled successfully, %false otherwise.
+ * Return: %true if @slot was swapped/filled successfully, %false otherwise.
  */
 static bool batadv_mcast_forw_shrink_fill(u8 *slot, u16 num_dests_slot)
 {
@@ -859,12 +859,12 @@ batadv_mcast_forw_shrink_update_headers(struct sk_buff *skb,
 }
 
 /**
- * batadv_mcast_forw_shrink_move_headers() - move multicast headers by offset
+ * batadv_mcast_forw_shrink_move_headers() - move multicast headers by @offset
  * @skb: the batman-adv multicast packet to move headers for
  * @offset: a non-negative offset to move headers by, towards the skb tail
  *
  * Moves the batman-adv multicast packet header, its multicast tracker TVLV and
- * any TVLVs in between by the given offset in direction towards the tail.
+ * any TVLVs in between by the given @offset in direction towards the tail.
  */
 static void
 batadv_mcast_forw_shrink_move_headers(struct sk_buff *skb, unsigned int offset)
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index b890197f0e5a..b3730083d493 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -112,8 +112,8 @@ bool batadv_compare_orig(const struct hlist_node *node, const void *data2)
  * @orig_node: the originator serving the VLAN
  * @vid: the VLAN identifier
  *
- * Return: the vlan object identified by vid and belonging to orig_node or %NULL
- * if it does not exist.
+ * Return: the vlan object identified by @vid and belonging to @orig_node or
+ * %NULL if it does not exist.
  * The returned object has an increased refcounter.
  */
 struct batadv_orig_node_vlan *
@@ -169,9 +169,9 @@ static bool batadv_vlan_id_valid(unsigned short vid)
  * @orig_node: the originator serving the VLAN
  * @vid: the VLAN identifier
  *
- * Return: %NULL in case of failure or the vlan object identified by vid and
- * belonging to orig_node otherwise. The object is created and added to the list
- * if it does not exist.
+ * Return: %NULL in case of failure or the vlan object identified by @vid and
+ * belonging to @orig_node otherwise. The object is created and added to the
+ * list if it does not exist.
  * The returned object has an increased refcounter.
  */
 struct batadv_orig_node_vlan *
@@ -318,7 +318,7 @@ void batadv_neigh_node_release(struct kref *ref)
  * @if_outgoing: the interface where the payload packet has been received or
  *  the OGM should be sent to
  *
- * Return: the neighbor which should be the router for this orig_node/iface.
+ * Return: the neighbor which should be the router for this @orig_node/iface.
  * The returned object has an increased refcounter.
  */
 struct batadv_neigh_node *
@@ -410,7 +410,7 @@ batadv_orig_ifinfo_get(struct batadv_orig_node *orig_node,
  * @if_outgoing: the interface for which the ifinfo should be acquired
  *
  * Return: %NULL in case of failure or the orig_ifinfo object for the
- * if_outgoing interface otherwise. The object is created and added to the list
+ * @if_outgoing interface otherwise. The object is created and added to the list
  * if it does not exist.
  * The returned object has an increased refcounter.
  */
@@ -487,7 +487,7 @@ batadv_neigh_ifinfo_get(struct batadv_neigh_node *neigh,
  * @if_outgoing: the interface for which the ifinfo should be acquired
  *
  * Return: %NULL in case of failure or the neigh_ifinfo object for the
- * if_outgoing interface otherwise. The object is created and added to the list
+ * @if_outgoing interface otherwise. The object is created and added to the list
  * if it does not exist.
  * The returned object has an increased refcounter.
  */
@@ -1213,12 +1213,12 @@ batadv_find_best_neighbor(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: orig node which is to be checked
  * @work: work counter of the hash walk, the budget is used up when the routes
- *  of the orig_node have to be updated
+ *  of the @orig_node have to be updated
  *
- * This function checks if the orig_node or substructures of it have become
+ * This function checks if the @orig_node or substructures of it have become
  * obsolete, and purges this information if that's the case.
  *
- * Return: %true if the orig_node is to be removed, %false otherwise.
+ * Return: %true if the @orig_node is to be removed, %false otherwise.
  */
 static bool batadv_purge_orig_node(struct batadv_priv *bat_priv,
 				   struct batadv_orig_node *orig_node,
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index a433d9c19203..d1f57e95287a 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -535,7 +535,7 @@ static int batadv_check_unicast_packet(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_last_bonding_get() - Get last_bonding_candidate of orig_node
+ * batadv_last_bonding_get() - Get last_bonding_candidate of @orig_node
  * @orig_node: originator node whose last bonding candidate should be retrieved
  *
  * Return: last bonding candidate of router or %NULL if not found.
@@ -557,7 +557,7 @@ batadv_last_bonding_get(struct batadv_orig_node *orig_node)
 }
 
 /**
- * batadv_last_bonding_replace() - Replace last_bonding_candidate of orig_node
+ * batadv_last_bonding_replace() - Replace last_bonding_candidate of @orig_node
  * @orig_node: originator node whose bonding candidates should be replaced
  * @new_candidate: new bonding candidate or %NULL
  */
@@ -584,7 +584,7 @@ batadv_last_bonding_replace(struct batadv_orig_node *orig_node,
  * @orig_node: the destination node
  * @recv_if: pointer to interface this packet was received on
  *
- * Return: the router which should be used for this orig_node on
+ * Return: the router which should be used for this @orig_node on
  * this interface, or %NULL if not available.
  * The returned object has an increased refcounter.
  */
@@ -815,7 +815,7 @@ static int batadv_route_unicast_packet(struct sk_buff *skb,
  * @dst_addr: the payload destination
  * @vid: VLAN identifier
  *
- * Search the translation table for dst_addr and update the unicast header with
+ * Search the translation table for @dst_addr and update the unicast header with
  * the new corresponding information (originator address where the destination
  * client currently is and its known TTVN)
  *
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 2875fc212c83..c56b6ba93962 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -162,7 +162,7 @@ int batadv_send_unicast_skb(struct sk_buff *skb,
  *
  * Looks up the best next-hop towards the passed originator and passes the
  * skb on for preparation of MAC header. If the packet originated from this
- * host, %NULL can be passed as recv_if and no interface alternating is
+ * host, %NULL can be passed as @recv_if and no interface alternating is
  * attempted.
  *
  * The skb is always consumed by this function.
@@ -314,7 +314,7 @@ bool batadv_send_skb_prepare_unicast_4addr(struct batadv_priv *bat_priv,
  *
  * Wrap the given skb into a batman-adv unicast or unicast-4addr header
  * depending on whether %BATADV_UNICAST or %BATADV_UNICAST_4ADDR was supplied
- * as packet_type. Then send this frame to the given orig_node.
+ * as @packet_type. Then send this frame to the given @orig_node.
  *
  * The skb is always consumed by this function.
  *
@@ -391,7 +391,7 @@ int batadv_send_skb_unicast(struct batadv_priv *bat_priv,
  * Look up the recipient node for the destination address in the ethernet
  * header via the translation table. Wrap the given skb into a batman-adv
  * unicast or unicast-4addr header depending on whether %BATADV_UNICAST or
- * %BATADV_UNICAST_4ADDR was supplied as packet_type. Then send this frame
+ * %BATADV_UNICAST_4ADDR was supplied as @packet_type. Then send this frame
  * to the according destination node.
  *
  * The skb is always consumed by this function.
@@ -487,8 +487,8 @@ void batadv_forw_packet_free(struct batadv_forw_packet *forw_packet,
  * @skb: The raw packet this forwarding packet shall contain
  *
  * Allocates a forwarding packet and tries to get a reference to the
- * (optional) if_incoming, if_outgoing and queue_left. If queue_left
- * is %NULL then bat_priv is optional, too.
+ * (optional) @if_incoming, @if_outgoing and @queue_left. If @queue_left
+ * is %NULL then @bat_priv is optional, too.
  *
  * The skb is always consumed: on success, it is owned by the returned
  * forwarding packet, on failure it is freed.
@@ -569,7 +569,7 @@ batadv_forw_packet_was_stolen(struct batadv_forw_packet *forw_packet)
  * @forw_packet: the forwarding packet to steal
  * @lock: a key to the store to steal from (e.g. forw_{bat,bcast}_list_lock)
  *
- * This function tries to steal a specific forw_packet from global
+ * This function tries to steal a specific @forw_packet from global
  * visibility for the purpose of getting it for free(). That means
  * the caller is *not* allowed to requeue it afterwards.
  *
@@ -602,10 +602,10 @@ bool batadv_forw_packet_steal(struct batadv_forw_packet *forw_packet,
  * @hard_iface: the interface to steal forward packets from
  *
  * This function claims responsibility to free any forw_packet queued on the
- * given hard_iface. If hard_iface is %NULL forwarding packets on all hard
+ * given @hard_iface. If @hard_iface is %NULL forwarding packets on all hard
  * interfaces will be claimed.
  *
- * The packets are being moved from the forw_list to the cleanup_list. This
+ * The packets are being moved from the @forw_list to the @cleanup_list. This
  * makes it possible for already running threads to notice the claim.
  */
 static void
@@ -1093,7 +1093,7 @@ static void batadv_send_outstanding_bcast_packet(struct work_struct *work)
  * @hard_iface: the hard interface to cancel and purge bcast/ogm packets on
  *
  * This method cancels and purges any broadcast and OGMv1 packet on the given
- * hard_iface. If hard_iface is %NULL, broadcast and OGMv1 packets on all hard
+ * @hard_iface. If @hard_iface is %NULL, broadcast and OGMv1 packets on all hard
  * interfaces will be canceled and purged.
  *
  * This function might sleep.
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index 657f64b24143..a84490d721da 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -115,7 +115,7 @@ static u32 batadv_tp_session_cookie(const u8 session[2], u8 icmp_uid)
 /**
  * batadv_tp_cwnd() - compute the new cwnd size
  * @base: base cwnd size value
- * @increment: the value to add to base to get the new size
+ * @increment: the value to add to @base to get the new size
  * @min: minimum cwnd value (usually MSS)
  *
  * Return the new cwnd size and ensure it does not exceed the Advertised
@@ -390,7 +390,7 @@ static void batadv_tp_sender_put(struct batadv_tp_sender *tp_vars)
  * batadv_tp_list_detach() - remove tp session from mesh session list once
  * @tp_vars: the private data of the current TP meter session
  *
- * Return: whether tp_vars was detached from list and reference must be freed
+ * Return: whether @tp_vars was detached from list and reference must be freed
  */
 static bool batadv_tp_list_detach(struct batadv_tp_vars_common *tp_vars)
 {
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index c8b82beb9d66..8eeaaa6d9652 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -128,7 +128,7 @@ static bool batadv_compare_tt_entry(const struct hlist_node *node,
  * @data: &struct batadv_tt_common_entry_key to map
  * @size: the size of the hash table
  *
- * Return: the hash index where the object with the key 'data' should be
+ * Return: the hash index where the object with the key @data should be
  * stored at.
  */
 static inline u32 batadv_choose_tt(const void *data, u32 size)
@@ -491,8 +491,8 @@ int batadv_tt_global_hash_count(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_tt_local_size_mod() - change the size by v of the local table
- *  identified by vid
+ * batadv_tt_local_size_mod() - change the size by @v of the local table
+ *  identified by @vid
  * @bat_priv: the bat priv with all the mesh interface information
  * @vid: the VLAN identifier of the sub-table to change
  * @v: the amount to sum to the local table size
@@ -513,7 +513,7 @@ static void batadv_tt_local_size_mod(struct batadv_priv *bat_priv,
 
 /**
  * batadv_tt_local_size_inc() - increase by one the local table size for the
- *  given vid
+ *  given @vid
  * @bat_priv: the bat priv with all the mesh interface information
  * @vid: the VLAN identifier
  *
@@ -530,7 +530,7 @@ static void batadv_tt_local_size_inc(struct batadv_priv *bat_priv,
 
 /**
  * batadv_tt_local_size_dec() - decrease by one the local table size for the
- *  given vid
+ *  given @vid
  * @bat_priv: the bat priv with all the mesh interface information
  * @vid: the VLAN identifier
  *
@@ -552,8 +552,8 @@ static void batadv_tt_local_size_dec(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_tt_global_size_mod() - change the size by v of the global table
- *  for orig_node identified by vid
+ * batadv_tt_global_size_mod() - change the size by @v of the global table
+ *  for @orig_node identified by @vid
  * @orig_node: the originator for which the table has to be modified
  * @vid: the VLAN identifier
  * @v: the amount to sum to the global table size
@@ -581,7 +581,7 @@ static void batadv_tt_global_size_mod(struct batadv_orig_node *orig_node,
 
 /**
  * batadv_tt_global_size_inc() - increase by one the global table size for the
- *  given vid
+ *  given @vid
  * @orig_node: the originator which global table size has to be increased
  * @vid: the vlan identifier
  */
@@ -593,7 +593,7 @@ static void batadv_tt_global_size_inc(struct batadv_orig_node *orig_node,
 
 /**
  * batadv_tt_global_size_dec() - decrease by one the global table size for the
- *  given vid
+ *  given @vid
  * @orig_node: the originator which global table size has to be decreased
  * @vid: the vlan identifier
  */
@@ -739,7 +739,7 @@ static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_tt_entries() - compute the number of entries fitting in tt_len bytes
+ * batadv_tt_entries() - compute the number of entries fitting in @tt_len bytes
  * @tt_len: available space
  *
  * Return: the number of entries.
@@ -1360,7 +1360,7 @@ bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
  * @tt_data: uninitialised pointer to the address of the TVLV buffer
  * @tt_change: uninitialised pointer to the address of the area where the TT
  *  changes can be stored
- * @tt_len: pointer to the length to reserve to the tt_change. if %-1 this
+ * @tt_len: pointer to the length to reserve to the @tt_change. if %-1 this
  *  function reserves the amount of space needed to send the entire global TT
  *  table. In case of success the value is updated with the real amount of
  *  reserved bytes
@@ -1460,7 +1460,7 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
  * @tt_data: uninitialised pointer to the address of the TVLV buffer
  * @tt_change: uninitialised pointer to the address of the area where the TT
  *  changes can be stored
- * @tt_len: pointer to the length to reserve to the tt_change. if %-1 this
+ * @tt_len: pointer to the length to reserve to the @tt_change. if %-1 this
  *  function reserves the amount of space needed to send the entire local TT
  *  table. In case of success the value is updated with the real amount of
  *  reserved bytes
@@ -2188,7 +2188,7 @@ static void batadv_tt_changes_list_free(struct batadv_priv *bat_priv)
  *  extracted from
  * @orig_node: the originator for which the orig_list_entry has to be found
  *
- * retrieve the orig_tt_list_entry belonging to orig_node from the
+ * retrieve the orig_tt_list_entry belonging to @orig_node from the
  * &struct batadv_tt_global_entry list
  *
  * Return: found entry on success, %NULL if not found.
@@ -2255,7 +2255,7 @@ batadv_tt_global_entry_has_orig(const struct batadv_tt_global_entry *entry,
  * batadv_tt_global_sync_flags() - update TT sync flags
  * @tt_global: the TT global entry to update sync flags in
  *
- * Updates the sync flag bits in the tt_global flag attribute with a logical
+ * Updates the sync flag bits in the @tt_global flag attribute with a logical
  * OR of all sync flags from any of its TT orig entries.
  */
 static void
@@ -2485,7 +2485,7 @@ batadv_tt_global_create(const unsigned char *tt_addr, unsigned short vid,
  * the function argument.
  * If a TT local entry exists for this non-mesh client remove it.
  *
- * The caller must hold the orig_node refcount.
+ * The caller must hold the @orig_node refcount.
  *
  * Return: %true if the entry has been added, updated or ignored because it
  * is announced by a backbone gateway, %false otherwise
@@ -2844,11 +2844,11 @@ int batadv_tt_global_dump(struct sk_buff *msg, struct netlink_callback *cb)
 
 /**
  * _batadv_tt_global_del_orig_entry() - remove and free an orig_entry
- * @tt_global_entry: the global entry to remove the orig_entry from
+ * @tt_global_entry: the global entry to remove the @orig_entry from
  * @orig_entry: the orig entry to remove and free
  *
- * Remove an orig_entry from its list in the given tt_global_entry and
- * free this orig_entry afterwards.
+ * Remove an orig_entry from its list in the given @tt_global_entry and
+ * free this @orig_entry afterwards.
  *
  * Caller must hold tt_global_entry->list_lock and ensure orig_entry->list is
  * part of a list.
@@ -2890,13 +2890,13 @@ batadv_tt_global_del_orig_list(struct batadv_tt_global_entry *tt_global_entry)
 }
 
 /**
- * batadv_tt_global_del_orig_node() - remove orig_node from a global tt entry
+ * batadv_tt_global_del_orig_node() - remove @orig_node from a global tt entry
  * @bat_priv: the bat priv with all the mesh interface information
- * @tt_global_entry: the global entry to remove the orig_node from
+ * @tt_global_entry: the global entry to remove the @orig_node from
  * @orig_node: the originator announcing the client
  * @message: message to append to the log on deletion
  *
- * Remove the given orig_node and its according orig_entry from the given
+ * Remove the given @orig_node and its according orig_entry from the given
  * global tt entry.
  */
 static void
@@ -3270,7 +3270,7 @@ _batadv_is_ap_isolated(struct batadv_tt_local_entry *tt_local_entry,
  * @vid: VLAN identifier
  *
  * Return: a pointer to the originator that was selected as destination in the
- * mesh for contacting the client 'addr', %NULL otherwise.
+ * mesh for contacting the client @addr, %NULL otherwise.
  * In case of multiple originators serving the same client, the function returns
  * the best one (best in terms of metric towards the destination node).
  * The returned object has an increased refcounter.
@@ -3327,7 +3327,7 @@ struct batadv_orig_node *batadv_transtable_search(struct batadv_priv *bat_priv,
 
 /**
  * batadv_tt_global_crc() - calculates the checksum of the global table belonging
- *  to the given orig_node
+ *  to the given @orig_node
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: originator for which the CRC should be computed
  * @vid: VLAN identifier for which the CRC32 has to be computed
@@ -3622,7 +3622,7 @@ static void batadv_tt_req_purge(struct batadv_priv *bat_priv)
  * @orig_node: orig node this request is being issued for
  *
  * Return: the pointer to the new tt_req_node struct if no request
- * has already been issued for this orig_node, %NULL otherwise.
+ * has already been issued for this @orig_node, %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tt_req_node * __must_check
@@ -3663,7 +3663,7 @@ batadv_tt_req_node_new(struct batadv_priv *bat_priv,
  *  client to. No other flags of the entry are returned
  *
  * Checks the validity of the given local TT entry. If it is, then the provided
- * flags pointer is updated.
+ * @flags pointer is updated.
  *
  * Return: %true if the entry is a valid, %false otherwise.
  */
@@ -3683,7 +3683,7 @@ static bool batadv_tt_local_valid(void *entry_ptr,
  * @flags: a pointer to store TT flags for this client to
  *
  * Checks the validity of the given global TT entry. If it is, then the provided
- * flags pointer is updated with the per originator TT flags of @data_ptr.
+ * @flags pointer is updated with the per originator TT flags of @data_ptr.
  *
  * Return: %true if the entry is valid and announced by @data_ptr, %false
  * otherwise.
@@ -3721,10 +3721,10 @@ static bool batadv_tt_global_valid(void *entry_ptr,
  *  %BATADV_TT_SYNC_MASK flags of this client
  * @cb_data: data passed to the filter function as argument
  *
- * Fills the tvlv buff with the tt entries from the specified hash. If valid_cb
- * is not provided then this becomes a no-op.
+ * Fills the tvlv buff with the tt entries from the specified @hash. If
+ * @valid_cb is not provided then this becomes a no-op.
  *
- * Return: Remaining unused length in tvlv_buff.
+ * Return: Remaining unused length in @tvlv_buff.
  */
 static u16 batadv_tt_tvlv_generate(struct batadv_priv *bat_priv,
 				   struct batadv_hashtable *hash,
@@ -3853,7 +3853,8 @@ static void batadv_tt_local_update_crc(struct batadv_priv *bat_priv)
 }
 
 /**
- * batadv_tt_global_update_crc() - update all the global CRCs for this orig_node
+ * batadv_tt_global_update_crc() - update all the global CRCs for
+ *  this @orig_node
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: the orig_node for which the CRCs have to be updated
  */
@@ -4919,7 +4920,8 @@ void batadv_tt_local_commit_changes(struct batadv_priv *bat_priv)
  * @dst: destination mac address of packet
  * @vid: vlan id of packet
  *
- * Return: %true when src+dst(+vid) pair should be isolated, %false otherwise
+ * Return: %true when @src + @dst (+ @vid) pair should be isolated, %false
+ * otherwise
  */
 bool batadv_is_ap_isolated(struct batadv_priv *bat_priv, const u8 *src,
 			   const u8 *dst, unsigned short vid)
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index c5252d4a7b7f..55224e95a5c2 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -62,7 +62,7 @@ static void batadv_tvlv_handler_put(struct batadv_tvlv_handler *tvlv_handler)
 
 /**
  * batadv_tvlv_handler_get() - retrieve tvlv handler from the tvlv handler list
- *  based on the provided type and version (both need to match)
+ *  based on the provided @type and @version (both need to match)
  * @bat_priv: the bat priv with all the mesh interface information
  * @type: tvlv handler type to look for
  * @version: tvlv handler version to look for
@@ -123,7 +123,7 @@ static void batadv_tvlv_container_put(struct batadv_tvlv_container *tvlv)
 
 /**
  * batadv_tvlv_container_get() - retrieve tvlv container from the tvlv container
- *  list based on the provided type and version (both need to match)
+ *  list based on the provided @type and @version (both need to match)
  * @bat_priv: the bat priv with all the mesh interface information
  * @type: tvlv container type to look for
  * @version: tvlv container version to look for
@@ -211,7 +211,7 @@ static void batadv_tvlv_container_remove(struct batadv_priv *bat_priv,
 
 /**
  * batadv_tvlv_container_unregister() - unregister tvlv container based on the
- *  provided type and version (both need to match)
+ *  provided @type and @version (both need to match)
  * @bat_priv: the bat priv with all the mesh interface information
  * @type: tvlv container type to unregister
  * @version: tvlv container version to unregister
@@ -510,8 +510,8 @@ static struct batadv_tvlv_hdr *batadv_tvlv_hdr_next(void **tvlv_value, u16 *tvlv
  * @type: tvlv container type to look for
  * @version: tvlv container version to look for
  *
- * Return: %true if a container of the given type and version is present in the
- * tvlv buffer, %false otherwise.
+ * Return: %true if a container of the given @type and @version is present in
+ * the tvlv buffer, %false otherwise.
  */
 static bool batadv_tvlv_containers_contain(void *tvlv_value,
 					   u16 tvlv_value_len, u8 type,
@@ -632,7 +632,7 @@ void batadv_tvlv_ogm_receive(struct batadv_priv *bat_priv,
 
 /**
  * batadv_tvlv_handler_register() - register tvlv handler based on the provided
- *  type and version (both need to match) for ogm tvlv payload and/or unicast
+ *  @type and @version (both need to match) for ogm tvlv payload and/or unicast
  *  payload
  * @bat_priv: the bat priv with all the mesh interface information
  * @optr: ogm tvlv handler callback function. This function receives the orig
@@ -698,7 +698,7 @@ void batadv_tvlv_handler_register(struct batadv_priv *bat_priv,
 
 /**
  * batadv_tvlv_handler_unregister() - unregister tvlv handler based on the
- *  provided type and version (both need to match)
+ *  provided @type and @version (both need to match)
  * @bat_priv: the bat priv with all the mesh interface information
  * @type: tvlv handler type to be unregistered
  * @version: tvlv handler version to be unregistered

-- 
2.47.3

