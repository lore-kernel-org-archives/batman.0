Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E05B606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=DWW++84F
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 2114184B5B
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:19:18 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750358;
 b=UhDL0h++/TYTLppKJuUF3BLTkBpu/neelNMTmqHR+4+ITrZO7fl73aevG1LPkpFBNZIJ+
 lTQv1h9lnNRrvd62G185KcWj9TU3Q9gJAwmZEHdLejAXoRFA4ghb8RONOkBzp3cQKbKb79a
 XNArsnm0wUpcLuehVxsjzgB7Uc3SbSk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750358; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=iGtkiF6DHMfsYvq/6/utW9wgM1fydOxHd6s4BDDhzQY=;
 b=Y0IsNl3vcV5hMCwQOsOSBitqUhv2YoPLGxElpfB8d4mcTgNOXwOcQP4XTPbfy9B8+yd4d
 ixTSBvcqph7B93eiJGFskTZeff3iiPRkcts2CKzw1/He3SCbNyegU8tY2zguLb1rhnp/TdK
 g6PrzfX500c5a94IPUfutxvqgpZ1jp8=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 86B4E849BB
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:48 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750268;
	b=qoJhoC6v+5P3kV37aqH7v8LAa7aQmXJUtOoLzTGxxe1wYFjsqk82FBZCdsWCkaV9kKjXhT
	FHlthqGDgAgluvF+bn7418d4TO/reI4iSrV2NUXQwx/TBRE/hmPjuo/UCdBvFmFbdSJ5do
	PrtJ2xBe6zXETkq36avHbMC5PybddLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750268;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iGtkiF6DHMfsYvq/6/utW9wgM1fydOxHd6s4BDDhzQY=;
	b=HMyIQukiVxcEBmOmDtofpeYL9VBEzv23WsXm7MDY9SMJUvvNhIv9nx1Osija/+6EQPPJMs
	II1RHdbtdea/t6sFJpji9rdXLLZWl89gm9P+eHkjnItTycVWidblOboxpGgyXy9d6v7Wtj
	qjVieD6EYVJ+jTFsz97yvv/hS2wtkYQ=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=DWW++84F;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 21BA6203B7;
	Tue, 08 Dec 2026 17:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750268;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iGtkiF6DHMfsYvq/6/utW9wgM1fydOxHd6s4BDDhzQY=;
	b=DWW++84FkNGUm0LI34O0zQJhyxTI1ofL8LgXHVmaUedC/oIqSJJ9OWCm1qVBLNYCbkUGte
	xvNe/sIAXBfMjqOtojDQzpo89ayJjAFuBZWu0oZ3ccRraRwCBqdxyUUU/A7xJzX5BoanYX
	Ko4wQIqJGk0/8tFYrC26SUzwDlnQRGQ=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:21 +0100
Subject: [PATCH batadv v2 03/11] batman-adv: mark constants in kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-3-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=159451; i=sven@narfation.org;
 h=from:subject:message-id; bh=Mz5vlfMHzdYBr8mT37MNHDp31xBfAsu7C8FuIsDc27M=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1ktOx22Y4XIgLjO36FxsltLiLbMX7H/LvoX97L0s1
 g3CB4J2dpSyMIhxMciKKbLsuZJ/fjP7W/nP0z4ehZnDygQyhIGLUwAmIviKkWEKy/ofVRN6PgQe
 Un+d4Hh6+dF3Dpkyy8vnThAVSU6euiuJ4Z+9rjVfiUyaeMZ+m1d63rXmp/4edbvF0Poh6u71/eL
 iZ1kB
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: JTPSB22HAZDTPCFU4G2UQ2KT3WGGFPXV
X-Message-ID-Hash: JTPSB22HAZDTPCFU4G2UQ2KT3WGGFPXV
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/JTPSB22HAZDTPCFU4G2UQ2KT3WGGFPXV/>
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

kernel-doc formats the name of a constant only when it is prefixed with
"%". Nearly all kernel-doc blocks named macros, enum values, errno codes,
NULL and numeric values without it.

Add the "%" marker from "Highlights and cross-references" in
Documentation/doc-guide/kernel-doc.rst. An enum value which is described
in the same block is referenced with "@" instead.

Numbers which are only an amount, a size or the position in an enumeration
are not constants in this sense and are left unmarked.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 include/uapi/linux/batadv_packet.h     |  11 +--
 include/uapi/linux/batman_adv.h        |  10 +--
 net/batman-adv/bat_algo.c              |  10 +--
 net/batman-adv/bat_iv_ogm.c            |  34 ++++----
 net/batman-adv/bat_v.c                 |  24 +++---
 net/batman-adv/bat_v_elp.c             |   4 +-
 net/batman-adv/bat_v_ogm.c             |  16 ++--
 net/batman-adv/bridge_loop_avoidance.c |  30 +++----
 net/batman-adv/distributed-arp-table.c |  28 +++----
 net/batman-adv/fragmentation.c         |  12 +--
 net/batman-adv/gateway_client.c        |  16 ++--
 net/batman-adv/hard-interface.c        |  40 +++++-----
 net/batman-adv/hard-interface.h        |   2 +-
 net/batman-adv/hash.c                  |   2 +-
 net/batman-adv/hash.h                  |   6 +-
 net/batman-adv/log.c                   |   2 +-
 net/batman-adv/main.c                  |  22 +++---
 net/batman-adv/main.h                  |   6 +-
 net/batman-adv/mesh-interface.c        |  34 ++++----
 net/batman-adv/multicast.c             | 140 +++++++++++++++++----------------
 net/batman-adv/multicast_forw.c        |  54 ++++++-------
 net/batman-adv/netlink.c               |  54 ++++++-------
 net/batman-adv/originator.c            |  36 ++++-----
 net/batman-adv/routing.c               |  36 ++++-----
 net/batman-adv/send.c                  |  38 ++++-----
 net/batman-adv/send.h                  |   4 +-
 net/batman-adv/tp_meter.c              |  22 +++---
 net/batman-adv/translation-table.c     | 105 +++++++++++++------------
 net/batman-adv/tvlv.c                  |  18 ++---
 net/batman-adv/types.h                 |  34 ++++----
 30 files changed, 428 insertions(+), 422 deletions(-)

diff --git a/include/uapi/linux/batadv_packet.h b/include/uapi/linux/batadv_packet.h
index 8f7ac91ad594..e86c7a8d7d5d 100644
--- a/include/uapi/linux/batadv_packet.h
+++ b/include/uapi/linux/batadv_packet.h
@@ -24,7 +24,7 @@
  * batadv_tp_is_error() - Check throughput meter return code for error
  * @n: throughput meter return code
  *
- * Return: 0 when not error was detected, != 0 otherwise
+ * Return: %0 when not error was detected, != %0 otherwise
  */
 #define batadv_tp_is_error(n) ((__u8)(n) > 127 ? 1 : 0)
 
@@ -97,10 +97,11 @@ enum batadv_iv_flags {
 
 /**
  * enum batadv_icmp_packettype - ICMP message types
- * @BATADV_ECHO_REPLY: success reply to BATADV_ECHO_REQUEST
+ * @BATADV_ECHO_REPLY: success reply to @BATADV_ECHO_REQUEST
  * @BATADV_DESTINATION_UNREACHABLE: failure when route to destination not found
- * @BATADV_ECHO_REQUEST: request BATADV_ECHO_REPLY from destination
- * @BATADV_TTL_EXCEEDED: error after BATADV_ECHO_REQUEST traversed too many hops
+ * @BATADV_ECHO_REQUEST: request @BATADV_ECHO_REPLY from destination
+ * @BATADV_TTL_EXCEEDED: error after @BATADV_ECHO_REQUEST traversed too many
+ *  hops
  * @BATADV_PARAMETER_PROBLEM: return code for malformed messages
  * @BATADV_TP: throughput meter packet
  */
@@ -248,7 +249,7 @@ struct batadv_ogm_packet {
  * @packet_type: batman-adv packet type, part of the general header
  * @version: batman-adv protocol version, part of the general header
  * @ttl: time to live for this packet, part of the general header
- * @flags: reserved for routing relevant flags - currently always 0
+ * @flags: reserved for routing relevant flags - currently always %0
  * @seqno: sequence number
  * @orig: originator mac address
  * @tvlv_len: length of the appended tvlv buffer (in bytes)
diff --git a/include/uapi/linux/batman_adv.h b/include/uapi/linux/batman_adv.h
index 5a509ec5302f..52a778e9ba83 100644
--- a/include/uapi/linux/batman_adv.h
+++ b/include/uapi/linux/batman_adv.h
@@ -84,7 +84,7 @@ enum batadv_tt_client_flags {
  * Those attributes are used to determine the public multicast flags this
  * originator is going to announce via the multicast TVLV.
  *
- * For netlink, if BATADV_MCAST_FLAGS_BRIDGED is unset then all querier
+ * For netlink, if @BATADV_MCAST_FLAGS_BRIDGED is unset then all querier
  * related flags are undefined.
  */
 enum batadv_mcast_flags_priv {
@@ -401,14 +401,14 @@ enum batadv_nl_attrs {
 
 	/**
 	 * @BATADV_ATTR_GW_BANDWIDTH_DOWN: defines the download bandwidth which
-	 *  is propagated by this node if %BATADV_ATTR_GW_MODE was set
+	 *  is propagated by this node if @BATADV_ATTR_GW_MODE was set
 	 *  to 'server'.
 	 */
 	BATADV_ATTR_GW_BANDWIDTH_DOWN,
 
 	/**
 	 * @BATADV_ATTR_GW_BANDWIDTH_UP: defines the upload bandwidth which
-	 *  is propagated by this node if %BATADV_ATTR_GW_MODE was set
+	 *  is propagated by this node if @BATADV_ATTR_GW_MODE was set
 	 *  to 'server'.
 	 */
 	BATADV_ATTR_GW_BANDWIDTH_UP,
@@ -468,8 +468,8 @@ enum batadv_nl_attrs {
 	/**
 	 * @BATADV_ATTR_THROUGHPUT_OVERRIDE: defines the throughput value to be
 	 *  used by B.A.T.M.A.N. V when estimating the link throughput using
-	 *  this interface. If the value is set to 0 then batman-adv will try to
-	 *  estimate the throughput by itself.
+	 *  this interface. If the value is set to %0 then batman-adv will try
+	 *  to estimate the throughput by itself.
 	 */
 	BATADV_ATTR_THROUGHPUT_OVERRIDE,
 
diff --git a/net/batman-adv/bat_algo.c b/net/batman-adv/bat_algo.c
index 739bd7d8d5f2..c82d0d75403a 100644
--- a/net/batman-adv/bat_algo.c
+++ b/net/batman-adv/bat_algo.c
@@ -38,7 +38,7 @@ void batadv_algo_init(void)
  * batadv_algo_get() - Search for algorithm with specific name
  * @name: algorithm name to find
  *
- * Return: Pointer to &struct batadv_algo_ops on success, NULL otherwise
+ * Return: Pointer to &struct batadv_algo_ops on success, %NULL otherwise
  */
 struct batadv_algo_ops *batadv_algo_get(const char *name)
 {
@@ -60,7 +60,7 @@ struct batadv_algo_ops *batadv_algo_get(const char *name)
  * batadv_algo_register() - Register callbacks for a mesh algorithm
  * @bat_algo_ops: mesh algorithm callbacks to add
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int batadv_algo_register(struct batadv_algo_ops *bat_algo_ops)
 {
@@ -102,7 +102,7 @@ int batadv_algo_register(struct batadv_algo_ops *bat_algo_ops)
  * It is therefore not allowed to call batadv_algo_select() outside the creation
  * function of the mesh interface.
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int batadv_algo_select(struct batadv_priv *bat_priv, const char *name)
 {
@@ -125,7 +125,7 @@ int batadv_algo_select(struct batadv_priv *bat_priv, const char *name)
  * Check that the requested algorithm is known to batman-adv and then store
  * the name as the new default routing algorithm.
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_param_set_ra(const char *val, const struct kernel_param *kp)
 {
@@ -167,7 +167,7 @@ module_param_cb(routing_algo, &batadv_param_ops_ra, &batadv_param_string_ra,
  * @seq: Sequence number of message
  * @bat_algo_ops: Algorithm to be dumped
  *
- * Return: Error number, or 0 on success
+ * Return: Error number, or %0 on success
  */
 static int batadv_algo_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
 				  struct batadv_algo_ops *bat_algo_ops)
diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 4fad7b8bc9e6..f335688b7d0b 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -134,8 +134,8 @@ static u8 batadv_ring_buffer_avg(const u8 lq_recv[])
  * @bat_priv: the bat priv with all the mesh interface information
  * @addr: mac address of the originator
  *
- * Return: the originator object corresponding to the passed mac address or NULL
- * on failure.
+ * Return: the originator object corresponding to the passed mac address or
+ * %NULL on failure.
  * If the object does not exist, it is created and initialised.
  * The returned object has an increased refcounter.
  */
@@ -179,7 +179,7 @@ batadv_iv_ogm_orig_get(struct batadv_priv *bat_priv, const u8 *addr)
  * @neigh_addr: the mac address of the neighbour
  * @orig_node: originator object representing the neighbour
  *
- * Return: pointer to the neigh_node or NULL in case of failure.
+ * Return: pointer to the neigh_node or %NULL in case of failure.
  * The returned object has an increased refcounter.
  */
 static struct batadv_neigh_node * __must_check
@@ -200,7 +200,7 @@ batadv_iv_ogm_neigh_new(struct batadv_hard_iface *hard_iface,
  *
  * Allocate and prepare the per-interface OGM buffer
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_iv_ogm_iface_enable(struct batadv_hard_iface *hard_iface)
 {
@@ -319,7 +319,7 @@ batadv_iv_ogm_primary_iface_set(struct batadv_hard_iface *hard_iface)
  * @bat_priv: the bat priv with all the mesh interface information
  *
  * The next emission point is the configured orig_interval randomised by
- * +/- BATADV_JITTER milliseconds to reduce chance of potential collisions
+ * +/- %BATADV_JITTER milliseconds to reduce chance of potential collisions
  * between neighbours.
  *
  * Return: jiffies value when the next OGM should be transmitted
@@ -1071,7 +1071,7 @@ static u8 batadv_iv_orig_ifinfo_sum(struct batadv_orig_node *orig_node,
  *
  * Return: Number of own OGMs of the neighbor's incoming interface which were
  * directly rebroadcasted by the neighbor and received again on this
- * interface. Returns 0 if the neighbor's originator entry is not available
+ * interface. Returns %0 if the neighbor's originator entry is not available
  * anymore.
  */
 static u8 batadv_iv_ogm_neigh_ifinfo_sum(struct batadv_priv *bat_priv,
@@ -1950,7 +1950,7 @@ static void batadv_iv_send_outstanding_bat_ogm_packet(struct work_struct *work)
  *
  * @skb is always consumed by this function.
  *
- * Return: NET_RX_SUCCESS or NET_RX_DROP
+ * Return: %NET_RX_SUCCESS or %NET_RX_DROP
  */
 static int batadv_iv_ogm_receive(struct sk_buff *skb,
 				 struct batadv_hard_iface *if_incoming)
@@ -2040,7 +2040,7 @@ batadv_iv_ogm_neigh_get_tq_avg(struct batadv_neigh_node *neigh_node,
  * @neigh_node: Single hops neighbour
  * @best: Is the best neighbour
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_iv_ogm_orig_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
@@ -2106,7 +2106,7 @@ batadv_iv_ogm_orig_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
  *
  * This function assumes the caller holds rcu_read_lock().
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_iv_ogm_orig_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
@@ -2168,7 +2168,7 @@ batadv_iv_ogm_orig_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
  * @idx_s: Number of entries to be skipped
  * @sub: Number of sub entries to be skipped
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_iv_ogm_orig_dump_bucket(struct sk_buff *msg, u32 portid, u32 seq,
@@ -2244,7 +2244,7 @@ batadv_iv_ogm_orig_dump(struct sk_buff *msg, struct netlink_callback *cb,
  * @diff: pointer to integer receiving the calculated difference
  *
  * The content of *@diff is only valid when this function returns true.
- * It is less, equal to or greater than 0 if the metric via neigh1 is lower,
+ * It is less, equal to or greater than %0 if the metric via neigh1 is lower,
  * the same as or higher than the metric via neigh2
  *
  * Return: true when the difference could be calculated, false otherwise
@@ -2287,7 +2287,7 @@ static bool batadv_iv_ogm_neigh_diff(struct batadv_neigh_node *neigh1,
  * @seq: Sequence number of netlink message
  * @hardif_neigh: Neighbour to be dumped
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_iv_ogm_neigh_dump_neigh(struct sk_buff *msg, u32 portid, u32 seq,
@@ -2335,7 +2335,7 @@ batadv_iv_ogm_neigh_dump_neigh(struct sk_buff *msg, u32 portid, u32 seq,
  *
  * This function assumes the caller holds rcu_read_lock().
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_iv_ogm_neigh_dump_hardif(struct sk_buff *msg, u32 portid, u32 seq,
@@ -2419,7 +2419,7 @@ batadv_iv_ogm_neigh_dump(struct sk_buff *msg, struct netlink_callback *cb,
  * @neigh2: the second neighbor object of the comparison
  * @if_outgoing2: outgoing interface for the second neighbor
  *
- * Return: a value less, equal to or greater than 0 if the metric via neigh1 is
+ * Return: a value less, equal to or greater than %0 if the metric via neigh1 is
  * lower, the same as or higher than the metric via neigh2
  */
 static int batadv_iv_ogm_neigh_cmp(struct batadv_neigh_node *neigh1,
@@ -2498,7 +2498,7 @@ static void batadv_iv_init_sel_class(struct batadv_priv *bat_priv)
  * @bat_priv: the bat priv with all the mesh interface information
  *
  * Return: gateway node with the highest score for the current selection class,
- *  or NULL if no eligible gateway exists.
+ *  or %NULL if no eligible gateway exists.
  * The returned object has an increased refcounter.
  */
 static struct batadv_gw_node * __must_check
@@ -2666,7 +2666,7 @@ static bool batadv_iv_gw_is_eligible(struct batadv_priv *bat_priv,
  * @bat_priv: The bat priv with all the mesh interface information
  * @gw_node: Gateway to be dumped
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int batadv_iv_gw_dump_entry(struct sk_buff *msg, u32 portid,
 				   struct netlink_callback *cb,
@@ -2798,7 +2798,7 @@ static struct batadv_algo_ops batadv_batman_iv __read_mostly = {
 /**
  * batadv_iv_init() - B.A.T.M.A.N. IV initialization function
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int __init batadv_iv_init(void)
 {
diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index ebedad708a42..0582c018d487 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -76,7 +76,7 @@ static void batadv_v_iface_activate(struct batadv_hard_iface *hard_iface)
  * Enable the ELP and OGM components for @hard_iface. On error, the partially
  * enabled state is rolled back before returning.
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_v_iface_enable(struct batadv_hard_iface *hard_iface)
 {
@@ -154,7 +154,7 @@ batadv_v_hardif_neigh_init(struct batadv_hardif_neigh_node *hardif_neigh)
  * @seq: Sequence number of netlink message
  * @hardif_neigh: Neighbour to dump
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_v_neigh_dump_neigh(struct sk_buff *msg, u32 portid, u32 seq,
@@ -206,7 +206,7 @@ batadv_v_neigh_dump_neigh(struct sk_buff *msg, u32 portid, u32 seq,
  *
  * This function assumes the caller holds rcu_read_lock().
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_v_neigh_dump_hardif(struct sk_buff *msg, u32 portid, u32 seq,
@@ -292,7 +292,7 @@ batadv_v_neigh_dump(struct sk_buff *msg, struct netlink_callback *cb,
  * @neigh_node: Single hops neighbour
  * @best: Is the best neighbour
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_v_orig_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
@@ -363,7 +363,7 @@ batadv_v_orig_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
  *
  * This function assumes the caller holds rcu_read_lock().
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_v_orig_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
@@ -415,7 +415,7 @@ batadv_v_orig_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
  * @idx_s: Number of entries to be skipped
  * @sub: Number of sub entries to be skipped
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_v_orig_dump_bucket(struct sk_buff *msg, u32 portid, u32 seq,
@@ -489,7 +489,7 @@ batadv_v_orig_dump(struct sk_buff *msg, struct netlink_callback *cb,
  * @if_outgoing2: outgoing interface to use for @neigh2
  *
  * Return: a positive value if @neigh1 is better, a negative value if @neigh2
- *  is better and 0 if both have equal throughput
+ *  is better and %0 if both have equal throughput
  */
 static int batadv_v_neigh_cmp(struct batadv_neigh_node *neigh1,
 			      struct batadv_hard_iface *if_outgoing1,
@@ -583,7 +583,7 @@ static void batadv_v_init_sel_class(struct batadv_priv *bat_priv)
  *  the minimum between the GW advertised throughput and the path throughput to
  *  it in the mesh
  *
- * Return: 0 on success, -1 on failure
+ * Return: %0 on success, %-1 on failure
  */
 static int batadv_v_gw_throughput_get(struct batadv_gw_node *gw_node, u32 *bw)
 {
@@ -621,7 +621,7 @@ static int batadv_v_gw_throughput_get(struct batadv_gw_node *gw_node, u32 *bw)
  * batadv_v_gw_get_best_gw_node() - retrieve the best GW node
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: the GW node having the best GW-metric, NULL if no GW is known.
+ * Return: the GW node having the best GW-metric, %NULL if no GW is known.
  * The returned object has an increased refcounter.
  */
 static struct batadv_gw_node * __must_check
@@ -722,7 +722,7 @@ static bool batadv_v_gw_is_eligible(struct batadv_priv *bat_priv,
  * @bat_priv: The bat priv with all the mesh interface information
  * @gw_node: Gateway to be dumped
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int batadv_v_gw_dump_entry(struct sk_buff *msg, u32 portid,
 				  struct netlink_callback *cb,
@@ -903,7 +903,7 @@ void batadv_v_hardif_init(struct batadv_hard_iface *hard_iface)
  *  mesh
  * @bat_priv: the object representing the mesh interface to initialise
  *
- * Return: 0 on success or a negative error code otherwise
+ * Return: %0 on success or a negative error code otherwise
  */
 int batadv_v_mesh_init(struct batadv_priv *bat_priv)
 {
@@ -931,7 +931,7 @@ void batadv_v_mesh_free(struct batadv_priv *bat_priv)
  * Description: Takes care of initializing all the subcomponents.
  * It is invoked upon module load only.
  *
- * Return: 0 on success or a negative error code otherwise
+ * Return: %0 on success or a negative error code otherwise
  */
 int __init batadv_v_init(void)
 {
diff --git a/net/batman-adv/bat_v_elp.c b/net/batman-adv/bat_v_elp.c
index 1ff0aa820ec7..c272f133bc4a 100644
--- a/net/batman-adv/bat_v_elp.c
+++ b/net/batman-adv/bat_v_elp.c
@@ -391,7 +391,7 @@ static void batadv_v_elp_periodic_work(struct work_struct *work)
  * batadv_v_elp_iface_enable() - setup the ELP interface private resources
  * @hard_iface: interface for which the data has to be prepared
  *
- * Return: 0 on success or a -ENOMEM in case of failure.
+ * Return: %0 on success or a %-ENOMEM in case of failure.
  */
 int batadv_v_elp_iface_enable(struct batadv_hard_iface *hard_iface)
 {
@@ -553,7 +553,7 @@ static void batadv_v_elp_neigh_update(struct batadv_priv *bat_priv,
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_RX_SUCCESS if the packet was properly processed or NET_RX_DROP
+ * Return: %NET_RX_SUCCESS if the packet was properly processed or %NET_RX_DROP
  * in case of failure.
  */
 int batadv_v_elp_packet_recv(struct sk_buff *skb,
diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index 1f349d055cb6..754f816c09af 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -50,7 +50,7 @@
  *
  * Return: the orig_node corresponding to the specified address. If such an
  * object does not exist, it is allocated here. In case of allocation failure
- * returns NULL.
+ * returns %NULL.
  * The returned object has an increased refcounter.
  */
 struct batadv_orig_node *batadv_v_ogm_orig_get(struct batadv_priv *bat_priv,
@@ -416,7 +416,7 @@ void batadv_v_ogm_aggr_work(struct work_struct *work)
  *
  * Takes care of scheduling its own OGM sending routine for this interface.
  *
- * Return: 0 on success or a negative error code otherwise
+ * Return: %0 on success or a negative error code otherwise
  */
 int batadv_v_ogm_iface_enable(struct batadv_hard_iface *hard_iface)
 {
@@ -618,9 +618,9 @@ static void batadv_v_ogm_forward(struct batadv_priv *bat_priv,
  * @if_outgoing: the interface for which the packet should be considered
  *
  * Return:
- * * 1 - if the OGM is new
- * * 0 - if it is not new but valid
- * * <0 - on error (e.g. old OGM)
+ * * %1 - if the OGM is new
+ * * %0 - if it is not new but valid
+ * * <%0 - on error (e.g. old OGM)
  */
 static int batadv_v_ogm_metric_update(struct batadv_priv *bat_priv,
 				      const struct batadv_ogm2_packet *ogm2,
@@ -971,8 +971,8 @@ static void batadv_v_ogm_process(const struct sk_buff *skb, int ogm_offset,
  * @skb: the received OGM
  * @if_incoming: the interface where this OGM has been received
  *
- * Return: NET_RX_SUCCESS and consume the skb on success or returns NET_RX_DROP
- * (freeing the skb) on failure
+ * Return: %NET_RX_SUCCESS and consume the skb on success or returns
+ * %NET_RX_DROP (freeing the skb) on failure
  */
 int batadv_v_ogm_packet_recv(struct sk_buff *skb,
 			     struct batadv_hard_iface *if_incoming)
@@ -1030,7 +1030,7 @@ int batadv_v_ogm_packet_recv(struct sk_buff *skb,
  * batadv_v_ogm_init() - initialise the OGM2 engine
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success or a negative error code in case of failure
+ * Return: %0 on success or a negative error code in case of failure
  */
 int batadv_v_ogm_init(struct batadv_priv *bat_priv)
 {
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 2bbca9035488..3ef267a78efa 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -235,7 +235,7 @@ static void batadv_claim_put(struct batadv_bla_claim *claim)
  * @bat_priv: the bat priv with all the mesh interface information
  * @key: key of the searched claim
  *
- * Return: claim if found or NULL otherwise.
+ * Return: claim if found or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_bla_claim * __must_check
@@ -276,7 +276,7 @@ batadv_claim_hash_find(struct batadv_priv *bat_priv,
  * @addr: the address of the originator
  * @vid: the VLAN ID
  *
- * Return: backbone gateway if found or NULL otherwise.
+ * Return: backbone gateway if found or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_bla_backbone_gw * __must_check
@@ -528,7 +528,7 @@ static void batadv_bla_loopdetect_report(struct work_struct *work)
  * @vid: the VLAN ID
  * @own_backbone: set if the requested backbone is local
  *
- * Return: the (possibly created) backbone gateway or NULL on error.
+ * Return: the (possibly created) backbone gateway or %NULL on error.
  * The returned object has an increased refcounter.
  */
 static struct batadv_bla_backbone_gw * __must_check
@@ -984,7 +984,7 @@ static bool batadv_handle_request(struct batadv_priv *bat_priv,
  * batadv_bla_unclaim() - delete a claim and announce it when it is our own
  * @bat_priv: the bat priv with all the mesh interface information
  * @primary_if: the primary hard interface of this batman mesh interface, may
- *  be NULL to suppress the UNCLAIM frame
+ *  be %NULL to suppress the UNCLAIM frame
  * @backbone_addr: originator address of the backbone of the claim
  * @claim: the claim to be removed
  */
@@ -1095,9 +1095,9 @@ static bool batadv_handle_claim(struct batadv_priv *bat_priv,
  * if it is in the same mesh.
  *
  * Return:
- * * 2 - if it is a claim packet and on the same group
- * * 1 - if is a claim packet from another group
- * * 0 - if it is not a claim packet
+ * * %2 - if it is a claim packet and on the same group
+ * * %1 - if is a claim packet from another group
+ * * %0 - if it is not a claim packet
  */
 static int batadv_check_claim_group(struct batadv_priv *bat_priv,
 				    struct batadv_hard_iface *primary_if,
@@ -1385,7 +1385,7 @@ static void batadv_bla_purge_backbone_gw(struct batadv_priv *bat_priv, int now)
 /**
  * batadv_bla_purge_claims() - Remove claims after a timeout or immediately
  * @bat_priv: the bat priv with all the mesh interface information
- * @primary_if: the selected primary interface, may be NULL if now is set
+ * @primary_if: the selected primary interface, may be %NULL if now is set
  * @now: whether the whole hash shall be wiped now
  *
  * Check when we heard last time from our own claims, and remove them in case of
@@ -1452,7 +1452,7 @@ static void batadv_bla_purge_claims(struct batadv_priv *bat_priv,
  *  originator address changes
  * @bat_priv: the bat priv with all the mesh interface information
  * @primary_if: the new selected primary_if
- * @oldif: the old primary interface, may be NULL
+ * @oldif: the old primary interface, may be %NULL
  *
  * The own backbone gateways are hashed by the originator address. They can't
  * be kept when another interface becomes the primary interface. All claims and
@@ -1639,7 +1639,7 @@ static struct lock_class_key batadv_backbone_hash_lock_class_key;
  * batadv_bla_init() - initialize all bla structures
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success, < 0 on error.
+ * Return: %0 on success, < %0 on error.
  */
 int batadv_bla_init(struct batadv_priv *bat_priv)
 {
@@ -1709,7 +1709,7 @@ int batadv_bla_init(struct batadv_priv *bat_priv)
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: contains the multicast packet to be checked
  * @payload_offset: offset in the skb, marking the start of the data to be CRC'ed
- * @orig: originator mac address, NULL if unknown
+ * @orig: originator mac address, %NULL if unknown
  *
  * Check if it is on our broadcast list. Another gateway might have sent the
  * same packet because it is connected to the same backbone, so we have to
@@ -2253,7 +2253,7 @@ bool batadv_bla_tx(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @primary_if: primary interface
  * @claim: entry to dump
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_bla_claim_dump_entry(struct sk_buff *msg, u32 portid,
@@ -2322,7 +2322,7 @@ batadv_bla_claim_dump_entry(struct sk_buff *msg, u32 portid,
  * @bucket: bucket index to dump
  * @idx_skip: How many entries to skip
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_bla_claim_dump_bucket(struct sk_buff *msg, u32 portid,
@@ -2416,7 +2416,7 @@ int batadv_bla_claim_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * @primary_if: primary interface
  * @backbone_gw: entry to dump
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_bla_backbone_dump_entry(struct sk_buff *msg, u32 portid,
@@ -2485,7 +2485,7 @@ batadv_bla_backbone_dump_entry(struct sk_buff *msg, u32 portid,
  * @bucket: bucket index to dump
  * @idx_skip: How many entries to skip
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_bla_backbone_dump_bucket(struct sk_buff *msg, u32 portid,
diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index 8878f4916aeb..b6ba37938275 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -218,7 +218,7 @@ static bool batadv_dat_to_purge(struct batadv_dat_entry *dat_entry)
  * @to_purge: function in charge to decide whether an entry has to be purged or
  *	      not. This function takes the dat_entry as argument and has to
  *	      returns a boolean value: true is the entry has to be deleted,
- *	      false otherwise. NULL deletes all entries
+ *	      false otherwise. %NULL deletes all entries
  *
  * Loops over each entry in the DAT local storage and deletes it if and only if
  * the to_purge function passed as argument returns true.
@@ -398,7 +398,7 @@ static u32 batadv_hash_dat(const void *data, u32 size)
  * @ip: search key
  * @vid: VLAN identifier
  *
- * Return: the dat_entry if found, NULL otherwise.
+ * Return: the dat_entry if found, %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_dat_entry * __must_check
@@ -707,7 +707,7 @@ static void batadv_choose_next_candidate(struct batadv_priv *bat_priv,
  * closest values (from the LEFT, with wrap around if needed) then the hash
  * value of the key. ip_dst is the key.
  *
- * Return: the candidate array of size BATADV_DAT_CANDIDATES_NUM or NULL on
+ * Return: the candidate array of size %BATADV_DAT_CANDIDATES_NUM or %NULL on
  * error. The selected orig_nodes have an increased refcounter.
  */
 static struct batadv_dat_candidate * __must_check
@@ -893,7 +893,7 @@ static void batadv_dat_hash_free(struct batadv_priv *bat_priv)
  * batadv_dat_init() - initialise the DAT internals
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 in case of success, a negative error code otherwise
+ * Return: %0 in case of success, a negative error code otherwise
  */
 int batadv_dat_init(struct batadv_priv *bat_priv)
 {
@@ -937,7 +937,7 @@ void batadv_dat_free(struct batadv_priv *bat_priv)
  * @cb: Control block containing additional options
  * @dat_entry: entry to dump
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_dat_cache_dump_entry(struct sk_buff *msg, u32 portid,
@@ -986,7 +986,7 @@ batadv_dat_cache_dump_entry(struct sk_buff *msg, u32 portid,
  * @bucket: bucket index to dump
  * @idx_skip: How many entries to skip
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_dat_cache_dump_bucket(struct sk_buff *msg, u32 portid,
@@ -1083,7 +1083,7 @@ int batadv_dat_cache_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * or eth_hdr()) before this call must be considered invalid afterwards and has
  * to be reacquired.
  *
- * Return: the ARP type if the skb contains a valid ARP packet, 0 otherwise.
+ * Return: the ARP type if the skb contains a valid ARP packet, %0 otherwise.
  */
 static u16 batadv_arp_get_type(struct batadv_priv *bat_priv,
 			       struct sk_buff *skb, int hdr_size)
@@ -1157,9 +1157,9 @@ static u16 batadv_arp_get_type(struct batadv_priv *bat_priv,
  * batadv_dat_get_vid() - extract the VLAN identifier from skb if any
  * @skb: the buffer containing the packet to extract the VID from
  * @hdr_size: the size of the batman-adv header encapsulating the packet,
- *  increased by VLAN_HLEN if the packet is vlan tagged
+ *  increased by %VLAN_HLEN if the packet is vlan tagged
  *
- * The caller must ensure that at least @hdr_size + ETH_HLEN bytes are
+ * The caller must ensure that at least @hdr_size + %ETH_HLEN bytes are
  * accessible after skb->data.
  *
  * Warning: This function calls batadv_get_vid() and may therefore reallocate
@@ -1168,8 +1168,8 @@ static u16 batadv_arp_get_type(struct batadv_priv *bat_priv,
  * afterwards and has to be reacquired.
  *
  * Return: If the packet embedded in the skb is vlan tagged this function
- * returns the VID with the BATADV_VLAN_HAS_TAG flag. Otherwise BATADV_NO_FLAGS
- * is returned.
+ * returns the VID with the %BATADV_VLAN_HAS_TAG flag. Otherwise
+ * %BATADV_NO_FLAGS is returned.
  */
 static unsigned short batadv_dat_get_vid(struct sk_buff *skb, int *hdr_size)
 {
@@ -1200,7 +1200,7 @@ static unsigned short batadv_dat_get_vid(struct sk_buff *skb, int *hdr_size)
  * Creates an ARP Reply from the given values, optionally encapsulated in a
  * VLAN header.
  *
- * Return: An skb containing an ARP Reply or NULL on error.
+ * Return: An skb containing an ARP Reply or %NULL on error.
  */
 static struct sk_buff * __must_check
 batadv_dat_arp_create_reply(struct batadv_priv *bat_priv, __be32 ip_src,
@@ -1622,7 +1622,7 @@ batadv_dat_check_dhcp_ipudp(struct sk_buff *skb, __be32 *ip_src)
  * Caller needs to ensure that the skb network header is set correctly.
  *
  * Return: If skb is a valid DHCP packet, then returns its op code
- * (e.g. BOOTREPLY vs. BOOTREQUEST). Otherwise returns -EINVAL.
+ * (e.g. BOOTREPLY vs. BOOTREQUEST). Otherwise returns %-EINVAL.
  */
 static int
 batadv_dat_check_dhcp(struct sk_buff *skb, __be16 proto, __be32 *ip_src)
@@ -1667,7 +1667,7 @@ batadv_dat_check_dhcp(struct sk_buff *skb, __be16 proto, __be32 *ip_src)
  * Caller needs to ensure that the given skb is a valid DHCP packet and
  * that the skb transport header is set correctly.
  *
- * Return: The found DHCP message type value, if found. -EINVAL otherwise.
+ * Return: The found DHCP message type value, if found. %-EINVAL otherwise.
  */
 static int batadv_dat_get_dhcp_message_type(struct sk_buff *skb)
 {
diff --git a/net/batman-adv/fragmentation.c b/net/batman-adv/fragmentation.c
index b39e06fc9e3d..a92938d8e3fb 100644
--- a/net/batman-adv/fragmentation.c
+++ b/net/batman-adv/fragmentation.c
@@ -258,7 +258,7 @@ static bool batadv_frag_insert_packet(struct batadv_orig_node *orig_node,
  * Expand the first skb in the chain and copy the content of the remaining
  * skb's into the expanded one. After doing so, clear the chain.
  *
- * Return: the merged skb or NULL on error.
+ * Return: the merged skb or %NULL on error.
  */
 static struct sk_buff * __must_check
 batadv_frag_merge_packets(struct hlist_head *chain)
@@ -315,7 +315,7 @@ batadv_frag_merge_packets(struct hlist_head *chain)
  * batadv_skb_is_frag() - check if newly merged skb contains unicast fragment
  * @skb: newly merged skb
  *
- * Return: true if the newly merged skb is of type BATADV_UNICAST_FRAG, false
+ * Return: true if the newly merged skb is of type %BATADV_UNICAST_FRAG, false
  *  otherwise
  */
 static bool batadv_skb_is_frag(struct sk_buff *skb)
@@ -346,7 +346,7 @@ static bool batadv_skb_is_frag(struct sk_buff *skb)
  *
  * There are three possible outcomes: 1) Packet is merged: Return true and
  * set *skb to merged packet; 2) Packet is buffered: Return true and set *skb
- * to NULL; 3) Error: Return false and free skb.
+ * to %NULL; 3) Error: Return false and free skb.
  *
  * Return: true when the packet is merged or buffered, false when skb is not
  * used.
@@ -397,7 +397,7 @@ bool batadv_frag_skb_buffer(struct sk_buff **skb,
  * will exceed the MTU towards the next-hop.
  *
  * Return: the next-hop neighbor (with increased refcounter) when the fragment
- * has to be forwarded without merging it, NULL otherwise
+ * has to be forwarded without merging it, %NULL otherwise
  */
 struct batadv_neigh_node *
 batadv_frag_fwd_neigh_get(const struct sk_buff *skb,
@@ -431,7 +431,7 @@ batadv_frag_fwd_neigh_get(const struct sk_buff *skb,
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_RX_SUCCESS when the fragment was forwarded and NET_RX_DROP when
+ * Return: %NET_RX_SUCCESS when the fragment was forwarded and %NET_RX_DROP when
  * it was dropped
  */
 int batadv_frag_skb_fwd(struct batadv_priv *bat_priv, struct sk_buff *skb,
@@ -474,7 +474,7 @@ int batadv_frag_skb_fwd(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * of payload and the old one with the rest. The new skb contains data from the
  * tail of the old skb.
  *
- * Return: the new fragment, NULL on error.
+ * Return: the new fragment, %NULL on error.
  */
 static struct sk_buff * __must_check
 batadv_frag_create(struct net_device *net_dev, struct sk_buff *skb,
diff --git a/net/batman-adv/gateway_client.c b/net/batman-adv/gateway_client.c
index edfd2f84f0eb..fd730f073e9b 100644
--- a/net/batman-adv/gateway_client.c
+++ b/net/batman-adv/gateway_client.c
@@ -74,7 +74,7 @@ void batadv_gw_node_release(struct kref *ref)
  * batadv_gw_get_selected_gw_node() - Get currently selected gateway
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: selected gateway, NULL on errors.
+ * Return: selected gateway, %NULL on errors.
  * The returned object has an increased refcounter.
  */
 struct batadv_gw_node *
@@ -99,7 +99,7 @@ batadv_gw_get_selected_gw_node(struct batadv_priv *bat_priv)
  * batadv_gw_get_selected_orig() - Get originator of currently selected gateway
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: orig_node of selected gateway, NULL on errors.
+ * Return: orig_node of selected gateway, %NULL on errors.
  * The returned object has an increased refcounter.
  */
 struct batadv_orig_node *
@@ -130,7 +130,7 @@ batadv_gw_get_selected_orig(struct batadv_priv *bat_priv)
 /**
  * batadv_gw_select() - select a new currently active gateway
  * @bat_priv: the bat priv with all the mesh interface information
- * @new_gw_node: gateway node to be set as the current gateway, may be NULL
+ * @new_gw_node: gateway node to be set as the current gateway, may be %NULL
  *
  * Atomically replace the currently active gateway with @new_gw_node and drop
  * the reference to the previous one.
@@ -376,7 +376,7 @@ static void batadv_gw_node_add(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @orig_node: originator announcing gateway capabilities
  *
- * Return: gateway node if found or NULL otherwise.
+ * Return: gateway node if found or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 struct batadv_gw_node *batadv_gw_node_get(struct batadv_priv *bat_priv,
@@ -557,7 +557,7 @@ int batadv_gw_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * @skb: the packet to check
  * @header_len: a pointer to the batman-adv header size
  * @chaddr: buffer where the client address will be stored. Valid
- *  only if the function returns BATADV_DHCP_TO_CLIENT
+ *  only if the function returns %BATADV_DHCP_TO_CLIENT
  *
  * Warning: This function may reallocate the skb data buffer via
  * pskb_may_pull()/... Any pointer into the skb data (e.g.
@@ -565,10 +565,10 @@ int batadv_gw_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * invalid afterwards and has to be reacquired.
  *
  * Return:
- * * BATADV_DHCP_NO - if the packet is not a dhcp message or if there was an
+ * * %BATADV_DHCP_NO - if the packet is not a dhcp message or if there was an
  *   error while parsing it
- * * BATADV_DHCP_TO_SERVER - if this is a message going to the DHCP server
- * * BATADV_DHCP_TO_CLIENT - if this is a message going to a DHCP client
+ * * %BATADV_DHCP_TO_SERVER - if this is a message going to the DHCP server
+ * * %BATADV_DHCP_TO_CLIENT - if this is a message going to a DHCP client
  */
 enum batadv_dhcp_recipient
 batadv_gw_dhcp_recipient_get(struct sk_buff *skb, unsigned int *header_len,
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 8bcb92a272e5..afa530dfac6b 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -75,7 +75,7 @@ void batadv_hardif_release(struct kref *ref)
  *
  * Caller must hold the rtnl lock.
  *
- * Return: &struct batadv_hard_iface of net_dev, NULL on errors.
+ * Return: &struct batadv_hard_iface of net_dev, %NULL on errors.
  * The returned object has an increased refcounter.
  */
 struct batadv_hard_iface *
@@ -237,7 +237,7 @@ static bool batadv_is_valid_iface(const struct net_device *net_dev)
  * Callers must hold the rtnl semaphore. You may want batadv_get_real_netdev()
  * instead of this.
  *
- * Return: the 'real' net device or the original net device and NULL in case
+ * Return: the 'real' net device or the original net device and %NULL in case
  *  of an error.
  * The returned object has an increased refcounter.
  */
@@ -286,7 +286,7 @@ struct net_device *__batadv_get_real_netdev(struct net_device *netdev)
  *  interface on top of another 'real' interface
  * @net_device: the device to check
  *
- * Return: the 'real' net device or the original net device and NULL in case
+ * Return: the 'real' net device or the original net device and %NULL in case
  *  of an error.
  * The returned object has an increased refcounter.
  */
@@ -436,15 +436,15 @@ bool batadv_is_wifi_hardif(struct batadv_hard_iface *hard_iface)
  * @if_outgoing: the outgoing interface checked and considered for (re)broadcast
  * @orig_addr: the originator of this packet
  * @orig_neigh: originator address of the forwarder we just got the packet from
- *  (NULL if we originated)
+ *  (%NULL if we originated)
  *
  * Checks whether a packet needs to be (re)broadcasted on the given interface.
  *
  * Return:
- * * BATADV_HARDIF_BCAST_NORECIPIENT - No neighbor on interface
- * * BATADV_HARDIF_BCAST_DUPFWD - Just one neighbor, but it is the forwarder
- * * BATADV_HARDIF_BCAST_DUPORIG - Just one neighbor, but it is the originator
- * * BATADV_HARDIF_BCAST_OK - Several neighbors, must broadcast
+ * * %BATADV_HARDIF_BCAST_NORECIPIENT - No neighbor on interface
+ * * %BATADV_HARDIF_BCAST_DUPFWD - Just one neighbor, but it is the forwarder
+ * * %BATADV_HARDIF_BCAST_DUPORIG - Just one neighbor, but it is the originator
+ * * %BATADV_HARDIF_BCAST_OK - Several neighbors, must broadcast
  */
 int batadv_hardif_no_broadcast(struct batadv_hard_iface *if_outgoing,
 			       const u8 *orig_addr, const u8 *orig_neigh)
@@ -488,8 +488,8 @@ int batadv_hardif_no_broadcast(struct batadv_hard_iface *if_outgoing,
  *  interface
  * @mesh_iface: mesh interface to search
  *
- * Return: first hard interface in BATADV_IF_ACTIVE state attached to
- *  @mesh_iface, or NULL if none is active.
+ * Return: first hard interface in %BATADV_IF_ACTIVE state attached to
+ *  @mesh_iface, or %NULL if none is active.
  * The returned object has an increased refcounter.
  */
 static struct batadv_hard_iface * __must_check
@@ -516,7 +516,7 @@ batadv_hardif_get_active(struct net_device *mesh_iface)
  * batadv_primary_if_update_addr() - propagate the new primary interface MAC
  *  address to all dependent components
  * @bat_priv: the bat priv with all the mesh interface information
- * @oldif: previously used primary interface, or NULL if none
+ * @oldif: previously used primary interface, or %NULL if none
  *
  * Inform DAT and BLA that the originator address has changed so they can
  * adjust their state accordingly.
@@ -539,7 +539,7 @@ static void batadv_primary_if_update_addr(struct batadv_priv *bat_priv,
 /**
  * batadv_primary_if_select() - select the new primary interface
  * @bat_priv: the bat priv with all the mesh interface information
- * @new_hard_iface: new primary interface, may be NULL
+ * @new_hard_iface: new primary interface, may be %NULL
  *
  * Replace the currently selected primary interface with @new_hard_iface,
  * invoke the algorithm-specific primary_set hook and update the originator
@@ -573,7 +573,7 @@ static void batadv_primary_if_select(struct batadv_priv *bat_priv,
  *  hard interface is up
  * @hard_iface: the hard interface to check
  *
- * Return: true if the underlying net_device has the IFF_UP flag set
+ * Return: true if the underlying net_device has the %IFF_UP flag set
  */
 static bool
 batadv_hardif_is_iface_up(const struct batadv_hard_iface *hard_iface)
@@ -728,10 +728,10 @@ void batadv_update_min_mtu(struct net_device *mesh_iface)
  * batadv_hardif_activate_interface() - start activation of a hard interface
  * @hard_iface: the interface that has come up
  *
- * Move an inactive interface to BATADV_IF_TO_BE_ACTIVATED, select it as the
+ * Move an inactive interface to %BATADV_IF_TO_BE_ACTIVATED, select it as the
  * primary interface if no primary is currently active and invoke the
  * algorithm-specific activate hook. The routing algorithm then moves it to
- * BATADV_IF_ACTIVE.
+ * %BATADV_IF_ACTIVE.
  */
 static void
 batadv_hardif_activate_interface(struct batadv_hard_iface *hard_iface)
@@ -771,7 +771,7 @@ batadv_hardif_activate_interface(struct batadv_hard_iface *hard_iface)
  *  inactive state
  * @hard_iface: the interface that went down
  *
- * Demote @hard_iface to BATADV_IF_INACTIVE and recalculate the mesh minimum
+ * Demote @hard_iface to %BATADV_IF_INACTIVE and recalculate the mesh minimum
  * MTU based on the remaining active interfaces.
  */
 static void
@@ -796,7 +796,7 @@ batadv_hardif_deactivate_interface(struct batadv_hard_iface *hard_iface)
  *
  * Caller must hold the rtnl lock.
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int batadv_hardif_enable_interface(struct net_device *net_dev,
 				   struct net_device *mesh_iface)
@@ -980,7 +980,7 @@ static int batadv_hard_if_event_meshif(unsigned long event,
  * @net_dev: net_device to add to batadv_wifi_net_devices
  * @wifi_flags: extracted &enum batadv_hard_iface_wifi_flags of a net_device
  *
- * Return: 0 on success, negative value on error
+ * Return: %0 on success, negative value on error
  */
 static int
 batadv_wifi_net_device_insert(struct net_device *net_dev, u32 wifi_flags)
@@ -1109,7 +1109,7 @@ static void batadv_wifi_net_device_event(unsigned long event,
  * interfaces. Mesh interfaces are handled separately by
  * batadv_hard_if_event_meshif().
  *
- * Return: NOTIFY_DONE
+ * Return: %NOTIFY_DONE
  */
 static int batadv_hard_if_event(struct notifier_block *this,
 				unsigned long event, void *ptr)
@@ -1180,7 +1180,7 @@ struct notifier_block batadv_hard_if_notifier = {
 /**
  * batadv_wifi_net_devices_init() - Initialize wifi devices cache
  *
- * Return: 0 on success, negative error code on failure
+ * Return: %0 on success, negative error code on failure
  */
 int __init batadv_wifi_net_devices_init(void)
 {
diff --git a/net/batman-adv/hard-interface.h b/net/batman-adv/hard-interface.h
index 0f9f96857ec8..50f5dc5f6b1d 100644
--- a/net/batman-adv/hard-interface.h
+++ b/net/batman-adv/hard-interface.h
@@ -99,7 +99,7 @@ static inline void batadv_hardif_put(struct batadv_hard_iface *hard_iface)
  * batadv_primary_if_get_selected() - Get reference to primary interface
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: primary interface, otherwise NULL.
+ * Return: primary interface, otherwise %NULL.
  * The returned object has an increased refcounter.
  */
 static inline struct batadv_hard_iface * __must_check
diff --git a/net/batman-adv/hash.c b/net/batman-adv/hash.c
index b9a652bd523b..8c560adf86e4 100644
--- a/net/batman-adv/hash.c
+++ b/net/batman-adv/hash.c
@@ -42,7 +42,7 @@ void batadv_hash_destroy(struct batadv_hashtable *hash)
  * batadv_hash_new() - Allocates and clears the hashtable
  * @size: number of hash buckets to allocate
  *
- * Return: newly allocated hashtable, NULL on errors
+ * Return: newly allocated hashtable, %NULL on errors
  */
 struct batadv_hashtable *batadv_hash_new(u32 size)
 {
diff --git a/net/batman-adv/hash.h b/net/batman-adv/hash.h
index 2c9851b630fc..5c088a488633 100644
--- a/net/batman-adv/hash.h
+++ b/net/batman-adv/hash.h
@@ -84,8 +84,8 @@ void batadv_hash_destroy(struct batadv_hashtable *hash);
  *	 passed to the aforementioned callbacks as argument
  *	@data_node: to be added element
  *
- *	Return: 0 on success, 1 if the element already is in the hash
- *	and -1 on error.
+ *	Return: %0 on success, %1 if the element already is in the hash
+ *	and %-1 on error.
  */
 static inline int batadv_hash_add(struct batadv_hashtable *hash,
 				  batadv_hashdata_compare_cb compare,
@@ -137,7 +137,7 @@ static inline int batadv_hash_add(struct batadv_hashtable *hash,
  *  as argument
  *
  * Return: returns pointer to hlist_node on success, so you can remove the used
- * structure yourself, or NULL if not found
+ * structure yourself, or %NULL if not found
  */
 static inline void *batadv_hash_remove(struct batadv_hashtable *hash,
 				       batadv_hashdata_compare_cb compare,
diff --git a/net/batman-adv/log.c b/net/batman-adv/log.c
index c19d07eeb070..225485e7a73a 100644
--- a/net/batman-adv/log.c
+++ b/net/batman-adv/log.c
@@ -16,7 +16,7 @@
  * @bat_priv: the bat priv with all the mesh interface information
  * @fmt: format string
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int batadv_debug_log(struct batadv_priv *bat_priv, const char *fmt, ...)
 {
diff --git a/net/batman-adv/main.c b/net/batman-adv/main.c
index 0c219aa3bc2b..db199dfe6766 100644
--- a/net/batman-adv/main.c
+++ b/net/batman-adv/main.c
@@ -88,7 +88,7 @@ static char *batadv_uev_type_str[] = {
  * Initialise the global state used by all mesh interfaces, register the
  * netdevice notifier and the netlink/rtnl family.
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int __init batadv_init(void)
 {
@@ -184,7 +184,7 @@ static void __exit batadv_exit(void)
  * batadv_mesh_init() - Initialize mesh interface
  * @mesh_iface: netdev struct of the mesh interface
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int batadv_mesh_init(struct net_device *mesh_iface)
 {
@@ -456,7 +456,7 @@ void batadv_skb_set_priority(struct sk_buff *skb, int offset)
  * Drop incoming packets whose packet_type has no dedicated RX handler
  * registered.
  *
- * Return: NET_RX_DROP
+ * Return: %NET_RX_DROP
  */
 static int batadv_recv_unhandled_packet(struct sk_buff *skb,
 					struct batadv_hard_iface *recv_if)
@@ -470,10 +470,10 @@ static int batadv_recv_unhandled_packet(struct sk_buff *skb,
  * batadv_batman_skb_recv() - Handle incoming message from an hard interface
  * @skb: the received packet
  * @dev: the net device that the packet was received on
- * @ptype: packet type of incoming packet (ETH_P_BATMAN)
+ * @ptype: packet type of incoming packet (%ETH_P_BATMAN)
  * @orig_dev: the original receive net device (e.g. bonded device)
  *
- * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
+ * Return: %NET_RX_SUCCESS on success or %NET_RX_DROP in case of failure
  */
 int batadv_batman_skb_recv(struct sk_buff *skb, struct net_device *dev,
 			   struct packet_type *ptype,
@@ -614,7 +614,7 @@ static void batadv_recv_handler_init(void)
  * @packet_type: &enum batadv_packettype which should be handled
  * @recv_handler: receive handler for the packet type
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int
 batadv_recv_handler_register(u8 packet_type,
@@ -647,7 +647,7 @@ void batadv_recv_handler_unregister(u8 packet_type)
  * @skb: the buffer containing the packet
  * @header_len: length of the batman header preceding the ethernet header
  *
- * The caller must ensure that at least @header_len + ETH_HLEN bytes are
+ * The caller must ensure that at least @header_len + %ETH_HLEN bytes are
  * accessible after skb->data.
  *
  * Warning: This function may reallocate the skb data buffer via
@@ -655,8 +655,8 @@ void batadv_recv_handler_unregister(u8 packet_type)
  * or eth_hdr()) before this call must be considered invalid afterwards and has
  * to be reacquired.
  *
- * Return: VID with the BATADV_VLAN_HAS_TAG flag when the packet embedded in the
- * skb is vlan tagged. Otherwise BATADV_NO_FLAGS.
+ * Return: VID with the %BATADV_VLAN_HAS_TAG flag when the packet embedded in
+ * the skb is vlan tagged. Otherwise %BATADV_NO_FLAGS.
  */
 unsigned short batadv_get_vid(struct sk_buff *skb, size_t header_len)
 {
@@ -716,9 +716,9 @@ bool batadv_vlan_ap_isola_get(struct batadv_priv *bat_priv, unsigned short vid)
  * @type: subsystem type of event. Stored in uevent's BATTYPE
  * @action: action type of event. Stored in uevent's BATACTION
  * @data: string with additional information to the event (ignored for
- *  BATADV_UEV_DEL). Stored in uevent's BATDATA
+ *  %BATADV_UEV_DEL). Stored in uevent's BATDATA
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int batadv_throw_uevent(struct batadv_priv *bat_priv, enum batadv_uev_type type,
 			enum batadv_uev_action action, const char *data)
diff --git a/net/batman-adv/main.h b/net/batman-adv/main.h
index d0594f07fe60..2245a38ae58d 100644
--- a/net/batman-adv/main.h
+++ b/net/batman-adv/main.h
@@ -218,7 +218,7 @@ enum batadv_uev_type {
  * batadv_print_vid() - return printable version of vid information
  * @vid: the VLAN identifier
  *
- * Return: -1 when no VLAN is used, VLAN id otherwise
+ * Return: %-1 when no VLAN is used, VLAN id otherwise
  */
 static inline int batadv_print_vid(unsigned short vid)
 {
@@ -273,10 +273,10 @@ static inline bool batadv_has_timed_out(unsigned long timestamp,
 }
 
 /**
- * batadv_atomic_dec_not_zero() - Decrease unless the number is 0
+ * batadv_atomic_dec_not_zero() - Decrease unless the number is %0
  * @v: pointer of type atomic_t
  *
- * Return: non-zero if v was not 0, and zero otherwise.
+ * Return: non-zero if v was not %0, and zero otherwise.
  */
 #define batadv_atomic_dec_not_zero(v)	atomic_add_unless((v), -1, 0)
 
diff --git a/net/batman-adv/mesh-interface.c b/net/batman-adv/mesh-interface.c
index d587f45dea84..6c443953919c 100644
--- a/net/batman-adv/mesh-interface.c
+++ b/net/batman-adv/mesh-interface.c
@@ -63,7 +63,7 @@
  * from skb->data or eth_hdr()) before this call must be considered
  * invalid afterwards and has to be reacquired.
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int batadv_skb_head_push(struct sk_buff *skb, unsigned int len)
 {
@@ -145,7 +145,7 @@ static struct net_device_stats *batadv_interface_stats(struct net_device *dev)
  * active, also update the local translation table entries for all configured
  * VLANs so that the new MAC is announced and the old one is removed.
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_interface_set_mac_addr(struct net_device *dev, void *p)
 {
@@ -184,7 +184,7 @@ static int batadv_interface_set_mac_addr(struct net_device *dev, void *p)
  * Validate that @new_mtu fits within the range supported by the configured
  * hard interfaces and remember it as the user-configured MTU.
  *
- * Return: 0 on success or -EINVAL if @new_mtu is out of range
+ * Return: %0 on success or %-EINVAL if @new_mtu is out of range
  */
 static int batadv_interface_change_mtu(struct net_device *dev, int new_mtu)
 {
@@ -217,7 +217,7 @@ static void batadv_interface_set_rx_mode(struct net_device *dev)
  * @skb: the frame to send
  * @mesh_iface: the mesh interface the frame was queued on
  *
- * Return: always NETDEV_TX_OK, the skb is consumed
+ * Return: always %NETDEV_TX_OK, the skb is consumed
  */
 static netdev_tx_t batadv_interface_tx(struct sk_buff *skb,
 				       struct net_device *mesh_iface)
@@ -579,7 +579,7 @@ void batadv_meshif_vlan_release(struct kref *ref)
  * @vid: the identifier of the vlan object to retrieve
  *
  * Return: the private data of the vlan matching the vid passed as argument or
- * NULL otherwise. The refcounter of the returned object is incremented by 1.
+ * %NULL otherwise. The refcounter of the returned object is incremented by 1.
  */
 struct batadv_meshif_vlan *batadv_meshif_vlan_get(struct batadv_priv *bat_priv,
 						  unsigned short vid)
@@ -608,7 +608,7 @@ struct batadv_meshif_vlan *batadv_meshif_vlan_get(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @vid: the VLAN identifier
  *
- * Return: 0 on success, a negative error otherwise.
+ * Return: %0 on success, a negative error otherwise.
  */
 int batadv_meshif_create_vlan(struct batadv_priv *bat_priv, unsigned short vid)
 {
@@ -684,7 +684,7 @@ void batadv_meshif_destroy_vlan(struct batadv_priv *bat_priv,
  * Set up all the internal structures for handling the new vlan on top of the
  * mesh interface
  *
- * Return: 0 on success or a negative error code in case of failure.
+ * Return: %0 on success or a negative error code in case of failure.
  */
 static int batadv_interface_add_vid(struct net_device *dev, __be16 proto,
 				    unsigned short vid)
@@ -738,8 +738,8 @@ static int batadv_interface_add_vid(struct net_device *dev, __be16 proto,
  * Destroy all the internal structures used to handle the vlan identified by vid
  * on top of the mesh interface
  *
- * Return: 0 on success, -EINVAL if the specified prototype is not ETH_P_8021Q
- * or -ENOENT if the specified vlan id wasn't registered.
+ * Return: %0 on success, %-EINVAL if the specified prototype is not
+ * %ETH_P_8021Q or %-ENOENT if the specified vlan id wasn't registered.
  */
 static int batadv_interface_kill_vid(struct net_device *dev, __be16 proto,
 				     unsigned short vid)
@@ -782,7 +782,7 @@ static struct lock_class_key batadv_netdev_addr_lock_key;
  * batadv_set_lockdep_class_one() - Set lockdep class for a single tx queue
  * @dev: device which owns the tx queue
  * @txq: tx queue to modify
- * @_unused: always NULL
+ * @_unused: always %NULL
  */
 static void batadv_set_lockdep_class_one(struct net_device *dev,
 					 struct netdev_queue *txq,
@@ -805,7 +805,7 @@ static void batadv_set_lockdep_class(struct net_device *dev)
  * batadv_meshif_init_late() - late stage initialization of mesh interface
  * @dev: registered network device to modify
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_meshif_init_late(struct net_device *dev)
 {
@@ -910,7 +910,7 @@ static int batadv_meshif_init_late(struct net_device *dev)
  * @slave_dev: net_device which should become the slave interface
  * @extack: extended ACK report struct
  *
- * Return: 0 if successful or error otherwise.
+ * Return: %0 if successful or error otherwise.
  */
 static int batadv_meshif_slave_add(struct net_device *dev,
 				   struct net_device *slave_dev,
@@ -924,7 +924,7 @@ static int batadv_meshif_slave_add(struct net_device *dev,
  * @dev: batadv_mesh_interface used as master interface
  * @slave_dev: net_device which should be removed from the master interface
  *
- * Return: 0 if successful or error otherwise.
+ * Return: %0 if successful or error otherwise.
  */
 static int batadv_meshif_slave_del(struct net_device *dev,
 				   struct net_device *slave_dev)
@@ -1058,7 +1058,7 @@ static void batadv_get_ethtool_stats(struct net_device *dev,
  * @dev: the mesh interface (unused)
  * @stringset: ethtool string set to query
  *
- * Return: number of entries in @stringset or -EOPNOTSUPP if @stringset is not
+ * Return: number of entries in @stringset or %-EOPNOTSUPP if @stringset is not
  *  supported
  */
 static int batadv_get_sset_count(struct net_device *dev, int stringset)
@@ -1122,11 +1122,11 @@ static void batadv_meshif_init_early(struct net_device *dev)
 
 /**
  * batadv_meshif_validate() - validate configuration of new batadv link
- * @tb: IFLA_INFO_DATA netlink attributes
+ * @tb: %IFLA_INFO_DATA netlink attributes
  * @data: &enum batadv_ifla_attrs attributes
  * @extack: extended ACK report struct
  *
- * Return: 0 if successful or error otherwise.
+ * Return: %0 if successful or error otherwise.
  */
 static int batadv_meshif_validate(struct nlattr *tb[], struct nlattr *data[],
 				  struct netlink_ext_ack *extack)
@@ -1151,7 +1151,7 @@ static int batadv_meshif_validate(struct nlattr *tb[], struct nlattr *data[],
  * @params: rtnl newlink parameters
  * @extack: extended ACK report struct
  *
- * Return: 0 if successful or error otherwise.
+ * Return: %0 if successful or error otherwise.
  */
 static int batadv_meshif_newlink(struct net_device *dev,
 				 struct rtnl_newlink_params *params,
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index a42412c671e9..22827c0bdfdf 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -78,7 +78,7 @@ static void batadv_mcast_start_timer(struct batadv_priv *bat_priv)
  * If the given mesh interface has a bridge on top then the refcount
  * of the according net device is increased.
  *
- * Return: NULL if no such bridge exists. Otherwise the net device of the
+ * Return: %NULL if no such bridge exists. Otherwise the net device of the
  * bridge.
  * The returned object has an increased refcounter.
  */
@@ -107,7 +107,7 @@ batadv_mcast_get_bridge(struct net_device *mesh_iface)
  *
  * Caller needs to hold rcu read lock.
  *
- * Return: BATADV_NO_FLAGS if present, BATADV_MCAST_WANT_NO_RTR4 otherwise.
+ * Return: %BATADV_NO_FLAGS if present, %BATADV_MCAST_WANT_NO_RTR4 otherwise.
  */
 static u8 batadv_mcast_mla_rtr_flags_meshif_get_ipv4(struct net_device *dev)
 	__must_hold_shared(RCU)
@@ -129,7 +129,7 @@ static u8 batadv_mcast_mla_rtr_flags_meshif_get_ipv4(struct net_device *dev)
  *
  * Caller needs to hold rcu read lock.
  *
- * Return: BATADV_NO_FLAGS if present, BATADV_MCAST_WANT_NO_RTR6 otherwise.
+ * Return: %BATADV_NO_FLAGS if present, %BATADV_MCAST_WANT_NO_RTR6 otherwise.
  */
 #if IS_ENABLED(CONFIG_IPV6_MROUTE)
 static u8 batadv_mcast_mla_rtr_flags_meshif_get_ipv6(struct net_device *dev)
@@ -154,15 +154,15 @@ batadv_mcast_mla_rtr_flags_meshif_get_ipv6(struct net_device *dev)
  * batadv_mcast_mla_rtr_flags_meshif_get() - get mcast router flags from node
  * @bat_priv: the bat priv with all the mesh interface information
  * @bridge: bridge interface on top of the mesh_iface if present,
- *  otherwise pass NULL
+ *  otherwise pass %NULL
  *
  * Checks the presence of IPv4 and IPv6 multicast routers on this
  * node.
  *
  * Return:
- * * BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
- * * BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
- * * BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
+ * * %BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
+ * * %BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
+ * * %BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
  * * The former two OR'd - no multicast router is present
  */
 static u8 batadv_mcast_mla_rtr_flags_meshif_get(struct batadv_priv *bat_priv,
@@ -185,14 +185,14 @@ static u8 batadv_mcast_mla_rtr_flags_meshif_get(struct batadv_priv *bat_priv,
  * batadv_mcast_mla_rtr_flags_bridge_get() - get mcast router flags from bridge
  * @bat_priv: the bat priv with all the mesh interface information
  * @bridge: bridge interface on top of the mesh_iface if present,
- *  otherwise pass NULL
+ *  otherwise pass %NULL
  *
  * Checks the presence of IPv4 and IPv6 multicast routers behind a bridge.
  *
  * Return:
- * * BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
- * * BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
- * * BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
+ * * %BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
+ * * %BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
+ * * %BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
  * * The former two OR'd - no multicast router is present
  */
 static u8 batadv_mcast_mla_rtr_flags_bridge_get(struct batadv_priv *bat_priv,
@@ -216,15 +216,15 @@ static u8 batadv_mcast_mla_rtr_flags_bridge_get(struct batadv_priv *bat_priv,
  * batadv_mcast_mla_rtr_flags_get() - get multicast router flags
  * @bat_priv: the bat priv with all the mesh interface information
  * @bridge: bridge interface on top of the mesh_iface if present,
- *  otherwise pass NULL
+ *  otherwise pass %NULL
  *
  * Checks the presence of IPv4 and IPv6 multicast routers on this
  * node or behind its bridge.
  *
  * Return:
- * * BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
- * * BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
- * * BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
+ * * %BATADV_NO_FLAGS - Both an IPv4 and IPv6 multicast router is present
+ * * %BATADV_MCAST_WANT_NO_RTR4 - No IPv4 multicast router is present
+ * * %BATADV_MCAST_WANT_NO_RTR6 - No IPv6 multicast router is present
  * * The former two OR'd - no multicast router is present
  */
 static u8 batadv_mcast_mla_rtr_flags_get(struct batadv_priv *bat_priv,
@@ -245,7 +245,7 @@ static u8 batadv_mcast_mla_rtr_flags_get(struct batadv_priv *bat_priv,
  * Checks if all active hard interfaces have an MTU larger or equal to 1280
  * bytes (IPv6 minimum MTU).
  *
- * Return: BATADV_MCAST_HAVE_MC_PTYPE_CAPA if yes, BATADV_NO_FLAGS otherwise.
+ * Return: %BATADV_MCAST_HAVE_MC_PTYPE_CAPA if yes, %BATADV_NO_FLAGS otherwise.
  */
 static u8 batadv_mcast_mla_forw_flags_get(struct batadv_priv *bat_priv)
 {
@@ -364,7 +364,7 @@ static bool batadv_mcast_mla_is_duplicate(const u8 *mcast_addr,
  * the given mcast_list. In general, multicast listeners provided by
  * your multicast receiving applications run directly on this node.
  *
- * Return: -ENOMEM on memory allocation error or the number of
+ * Return: %-ENOMEM on memory allocation error or the number of
  * items added to the mcast_list otherwise.
  */
 static int
@@ -430,7 +430,7 @@ batadv_mcast_mla_meshif_get_ipv4(struct net_device *dev,
  * the given mcast_list. In general, multicast listeners provided by
  * your multicast receiving applications run directly on this node.
  *
- * Return: -ENOMEM on memory allocation error or the number of
+ * Return: %-ENOMEM on memory allocation error or the number of
  * items added to the mcast_list otherwise.
  */
 #if IS_ENABLED(CONFIG_IPV6)
@@ -517,7 +517,7 @@ batadv_mcast_mla_meshif_get_ipv6(struct net_device *dev,
  * will(/should) register to the bridge interface instead of an
  * enslaved bat0.
  *
- * Return: -ENOMEM on memory allocation error or the number of
+ * Return: %-ENOMEM on memory allocation error or the number of
  * items added to the mcast_list otherwise.
  */
 static int
@@ -558,7 +558,7 @@ batadv_mcast_mla_meshif_get(struct net_device *dev,
  * destination buffer.
  *
  * Caller needs to make sure the destination buffer can hold
- * at least ETH_ALEN bytes.
+ * at least %ETH_ALEN bytes.
  */
 static void batadv_mcast_mla_br_addr_cpy(char *dst, const struct br_ip *src)
 {
@@ -583,7 +583,7 @@ static void batadv_mcast_mla_br_addr_cpy(char *dst, const struct br_ip *src)
  * a bridge on top of the given mesh interface, dev, in the given
  * mcast_list.
  *
- * Return: -ENOMEM on memory allocation error or the number of
+ * Return: %-ENOMEM on memory allocation error or the number of
  * items reported by the bridge otherwise.
  */
 static int batadv_mcast_mla_bridge_get(struct net_device *dev,
@@ -683,7 +683,7 @@ static void batadv_mcast_mla_list_free(struct hlist_head *mcast_list)
  * Retracts the announcement of any multicast listener from the
  * translation table except the ones listed in the given mcast_list.
  *
- * If mcast_list is NULL then all are retracted.
+ * If mcast_list is %NULL then all are retracted.
  *
  * Caller needs to hold bat_priv->mcast.mla_lock.
  */
@@ -1001,12 +1001,12 @@ static bool batadv_mcast_is_report_ipv4(struct sk_buff *skb)
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the IPv4 packet to check
  * @is_unsnoopable: stores whether the destination is unsnoopable
- * @is_routable: stores ETH_P_IP when destination is routable
+ * @is_routable: stores %ETH_P_IP when destination is routable
  *
  * Checks whether the given IPv4 packet has the potential to be forwarded with a
  * mode more optimal than classic flooding.
  *
- * Return: If so then 0. Otherwise -EINVAL or -ENOMEM in case of memory
+ * Return: If so then %0. Otherwise %-EINVAL or %-ENOMEM in case of memory
  * allocation failure.
  */
 static int batadv_mcast_forw_mode_check_ipv4(struct batadv_priv *bat_priv,
@@ -1069,12 +1069,13 @@ static bool batadv_mcast_is_report_ipv6(struct sk_buff *skb)
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the IPv6 packet to check
  * @is_unsnoopable: stores whether the destination is unsnoopable
- * @is_routable: stores ETH_P_IPV6 when destination is routable
+ * @is_routable: stores %ETH_P_IPV6 when destination is routable
  *
  * Checks whether the given IPv6 packet has the potential to be forwarded with a
  * mode more optimal than classic flooding.
  *
- * Return: If so then 0. Otherwise -EINVAL is or -ENOMEM if we are out of memory
+ * Return: If so then %0. Otherwise %-EINVAL is or %-ENOMEM if we are out of
+ * memory
  */
 static int batadv_mcast_forw_mode_check_ipv6(struct batadv_priv *bat_priv,
 					     struct sk_buff *skb,
@@ -1111,13 +1112,14 @@ static int batadv_mcast_forw_mode_check_ipv6(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the multicast frame to check
  * @is_unsnoopable: stores whether the destination is unsnoopable
- * @is_routable: stores the protocol (ETH_P_IP or ETH_P_IPV6) if the destination
- *  is routable
+ * @is_routable: stores the protocol (%ETH_P_IP or %ETH_P_IPV6) if the
+ *  destination is routable
  *
  * Checks whether the given multicast ethernet frame has the potential to be
  * forwarded with a mode more optimal than classic flooding.
  *
- * Return: If so then 0. Otherwise -EINVAL is or -ENOMEM if we are out of memory
+ * Return: If so then %0. Otherwise %-EINVAL is or %-ENOMEM if we are out of
+ * memory
  */
 static int batadv_mcast_forw_mode_check(struct batadv_priv *bat_priv,
 					struct sk_buff *skb,
@@ -1176,8 +1178,8 @@ static int batadv_mcast_forw_want_all_ip_count(struct batadv_priv *bat_priv,
  * @protocol: the ethernet protocol type to count multicast routers for
  *
  * Return: the number of nodes which want all routable IPv4 multicast traffic
- * if the protocol is ETH_P_IP or the number of nodes which want all routable
- * IPv6 traffic if the protocol is ETH_P_IPV6. Otherwise returns 0.
+ * if the protocol is %ETH_P_IP or the number of nodes which want all routable
+ * IPv6 traffic if the protocol is %ETH_P_IPV6. Otherwise returns %0.
  */
 
 static int batadv_mcast_forw_rtr_count(struct batadv_priv *bat_priv,
@@ -1198,25 +1200,25 @@ static int batadv_mcast_forw_rtr_count(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the multicast packet to check
  * @vid: the vlan identifier
- * @is_routable: 0 if the destination is not routable, otherwise the protocol
- *  (ETH_P_IP or ETH_P_IPV6) of the routable destination
+ * @is_routable: %0 if the destination is not routable, otherwise the protocol
+ *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  * @count: the number of originators the multicast packet need to be sent to
  *
  * For a multicast packet with multiple destination originators, checks which
- * mode to use. For BATADV_FORW_MCAST it also encapsulates the packet with a
+ * mode to use. For %BATADV_FORW_MCAST it also encapsulates the packet with a
  * complete batman-adv multicast header.
  *
  * Return:
- * * BATADV_FORW_MCAST - If all nodes have multicast packet routing
+ * * %BATADV_FORW_MCAST - If all nodes have multicast packet routing
  *   capabilities and an MTU >= 1280 on all hard interfaces (including us)
  *   and the encapsulated multicast packet with all destination addresses
  *   would still fit into an 1280 bytes batman-adv multicast packet
  *   (excluding the outer ethernet frame) and we could successfully push
  *   the full batman-adv multicast packet header.
- * * BATADV_FORW_UCASTS - If the packet cannot be sent in a batman-adv
+ * * %BATADV_FORW_UCASTS - If the packet cannot be sent in a batman-adv
  *   multicast packet and the amount of batman-adv unicast packets needed
  *   is smaller or equal to the configured multicast fanout.
- * * BATADV_FORW_BCAST - Otherwise.
+ * * %BATADV_FORW_BCAST - Otherwise.
  */
 static enum batadv_forw_mode
 batadv_mcast_forw_mode_by_count(struct batadv_priv *bat_priv,
@@ -1243,8 +1245,8 @@ batadv_mcast_forw_mode_by_count(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the multicast packet to check
  * @vid: the vlan identifier
- * @is_routable: stores the protocol (ETH_P_IP or ETH_P_IPV6) if the destination
- *  is routable
+ * @is_routable: stores the protocol (%ETH_P_IP or %ETH_P_IPV6) if the
+ *  destination is routable
  *
  * Return: The forwarding mode as &enum batadv_forw_mode.
  */
@@ -1295,7 +1297,7 @@ batadv_mcast_forw_mode(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @vid: the vlan identifier
  * @orig_node: the originator to send the packet to
  *
- * Return: NET_XMIT_DROP in case of error or NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP in case of error or %NET_XMIT_SUCCESS otherwise.
  */
 static int batadv_mcast_forw_send_orig(struct batadv_priv *bat_priv,
 				       struct sk_buff *skb,
@@ -1327,7 +1329,7 @@ static int batadv_mcast_forw_send_orig(struct batadv_priv *bat_priv,
  * listener registered in the translation table. A transmission is performed
  * via a batman-adv unicast packet for each such destination node.
  *
- * Return: NET_XMIT_DROP on memory allocation failure, NET_XMIT_SUCCESS
+ * Return: %NET_XMIT_DROP on memory allocation failure, %NET_XMIT_SUCCESS
  * otherwise.
  */
 static int
@@ -1370,10 +1372,10 @@ batadv_mcast_forw_tt(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @vid: the vlan identifier
  *
  * Sends copies of a frame with multicast destination to any node with a
- * BATADV_MCAST_WANT_ALL_IPV4 flag set. A transmission is performed via a
+ * %BATADV_MCAST_WANT_ALL_IPV4 flag set. A transmission is performed via a
  * batman-adv unicast packet for each such destination node.
  *
- * Return: NET_XMIT_DROP on memory allocation failure, NET_XMIT_SUCCESS
+ * Return: %NET_XMIT_DROP on memory allocation failure, %NET_XMIT_SUCCESS
  * otherwise.
  */
 static int
@@ -1407,10 +1409,10 @@ batadv_mcast_forw_want_all_ipv4(struct batadv_priv *bat_priv,
  * @vid: the vlan identifier
  *
  * Sends copies of a frame with multicast destination to any node with a
- * BATADV_MCAST_WANT_ALL_IPV6 flag set. A transmission is performed via a
+ * %BATADV_MCAST_WANT_ALL_IPV6 flag set. A transmission is performed via a
  * batman-adv unicast packet for each such destination node.
  *
- * Return: NET_XMIT_DROP on memory allocation failure, NET_XMIT_SUCCESS
+ * Return: %NET_XMIT_DROP on memory allocation failure, %NET_XMIT_SUCCESS
  * otherwise.
  */
 static int
@@ -1444,12 +1446,12 @@ batadv_mcast_forw_want_all_ipv6(struct batadv_priv *bat_priv,
  * @vid: the vlan identifier
  *
  * Sends copies of a frame with multicast destination to any node with a
- * BATADV_MCAST_WANT_ALL_IPV4 or BATADV_MCAST_WANT_ALL_IPV6 flag set. A
+ * %BATADV_MCAST_WANT_ALL_IPV4 or %BATADV_MCAST_WANT_ALL_IPV6 flag set. A
  * transmission is performed via a batman-adv unicast packet for each such
  * destination node.
  *
- * Return: NET_XMIT_DROP on memory allocation failure or if the protocol family
- * is neither IPv4 nor IPv6. NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP on memory allocation failure or if the protocol family
+ * is neither IPv4 nor IPv6. %NET_XMIT_SUCCESS otherwise.
  */
 static int
 batadv_mcast_forw_want_all(struct batadv_priv *bat_priv,
@@ -1473,10 +1475,10 @@ batadv_mcast_forw_want_all(struct batadv_priv *bat_priv,
  * @vid: the vlan identifier
  *
  * Sends copies of a frame with multicast destination to any node with a
- * BATADV_MCAST_WANT_NO_RTR4 flag unset. A transmission is performed via a
+ * %BATADV_MCAST_WANT_NO_RTR4 flag unset. A transmission is performed via a
  * batman-adv unicast packet for each such destination node.
  *
- * Return: NET_XMIT_DROP on memory allocation failure, NET_XMIT_SUCCESS
+ * Return: %NET_XMIT_DROP on memory allocation failure, %NET_XMIT_SUCCESS
  * otherwise.
  */
 static int
@@ -1510,10 +1512,10 @@ batadv_mcast_forw_want_all_rtr4(struct batadv_priv *bat_priv,
  * @vid: the vlan identifier
  *
  * Sends copies of a frame with multicast destination to any node with a
- * BATADV_MCAST_WANT_NO_RTR6 flag unset. A transmission is performed via a
+ * %BATADV_MCAST_WANT_NO_RTR6 flag unset. A transmission is performed via a
  * batman-adv unicast packet for each such destination node.
  *
- * Return: NET_XMIT_DROP on memory allocation failure, NET_XMIT_SUCCESS
+ * Return: %NET_XMIT_DROP on memory allocation failure, %NET_XMIT_SUCCESS
  * otherwise.
  */
 static int
@@ -1547,12 +1549,12 @@ batadv_mcast_forw_want_all_rtr6(struct batadv_priv *bat_priv,
  * @vid: the vlan identifier
  *
  * Sends copies of a frame with multicast destination to any node with a
- * BATADV_MCAST_WANT_NO_RTR4 or BATADV_MCAST_WANT_NO_RTR6 flag unset. A
+ * %BATADV_MCAST_WANT_NO_RTR4 or %BATADV_MCAST_WANT_NO_RTR6 flag unset. A
  * transmission is performed via a batman-adv unicast packet for each such
  * destination node.
  *
- * Return: NET_XMIT_DROP on memory allocation failure or if the protocol family
- * is neither IPv4 nor IPv6. NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP on memory allocation failure or if the protocol family
+ * is neither IPv4 nor IPv6. %NET_XMIT_SUCCESS otherwise.
  */
 static int
 batadv_mcast_forw_want_rtr(struct batadv_priv *bat_priv,
@@ -1574,8 +1576,8 @@ batadv_mcast_forw_want_rtr(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the multicast packet to transmit
  * @vid: the vlan identifier
- * @is_routable: 0 if the destination is not routable, otherwise the protocol
- *  (ETH_P_IP or ETH_P_IPV6) of the routable destination
+ * @is_routable: %0 if the destination is not routable, otherwise the protocol
+ *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  *
  * Sends copies of a frame with multicast destination to any node that signaled
  * interest in it, that is either via the translation table or the according
@@ -1584,8 +1586,8 @@ batadv_mcast_forw_want_rtr(struct batadv_priv *bat_priv,
  *
  * The given skb is consumed/freed.
  *
- * Return: NET_XMIT_DROP on memory allocation failure or if the protocol family
- * is neither IPv4 nor IPv6. NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP on memory allocation failure or if the protocol family
+ * is neither IPv4 nor IPv6. %NET_XMIT_SUCCESS otherwise.
  */
 int batadv_mcast_forw_send(struct batadv_priv *bat_priv, struct sk_buff *skb,
 			   unsigned short vid, int is_routable)
@@ -1624,7 +1626,7 @@ int batadv_mcast_forw_send(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the BATADV_MCAST_WANT_ALL_UNSNOOPABLES flag of this originator,
+ * If the %BATADV_MCAST_WANT_ALL_UNSNOOPABLES flag of this originator,
  * orig, has toggled then this method updates the counter and the list
  * accordingly.
  *
@@ -1671,7 +1673,7 @@ static void batadv_mcast_want_unsnoop_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the BATADV_MCAST_WANT_ALL_IPV4 flag of this originator, orig, has
+ * If the %BATADV_MCAST_WANT_ALL_IPV4 flag of this originator, orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1717,7 +1719,7 @@ static void batadv_mcast_want_ipv4_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the BATADV_MCAST_WANT_ALL_IPV6 flag of this originator, orig, has
+ * If the %BATADV_MCAST_WANT_ALL_IPV6 flag of this originator, orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1763,7 +1765,7 @@ static void batadv_mcast_want_ipv6_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the BATADV_MCAST_WANT_NO_RTR4 flag of this originator, orig, has
+ * If the %BATADV_MCAST_WANT_NO_RTR4 flag of this originator, orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1809,7 +1811,7 @@ static void batadv_mcast_want_rtr4_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the BATADV_MCAST_WANT_NO_RTR6 flag of this originator, orig, has
+ * If the %BATADV_MCAST_WANT_NO_RTR6 flag of this originator, orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1855,7 +1857,7 @@ static void batadv_mcast_want_rtr6_update(struct batadv_priv *bat_priv,
  * @orig: the orig_node which multicast state might have changed of
  * @mcast_flags: flags indicating the new multicast state
  *
- * If the BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag of this originator, orig, has
+ * If the %BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag of this originator, orig, has
  * toggled then this method updates the counter accordingly.
  *
  * Caller needs to hold orig->mcast_handler_lock.
@@ -1974,7 +1976,7 @@ void batadv_mcast_init(struct batadv_priv *bat_priv)
  * @msg: buffer for the message
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 int batadv_mcast_mesh_info_put(struct sk_buff *msg,
 			       struct batadv_priv *bat_priv)
@@ -2010,7 +2012,7 @@ int batadv_mcast_mesh_info_put(struct sk_buff *msg,
  * @cb: Control block containing additional options
  * @orig_node: originator to dump the multicast flags of
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_mcast_flags_dump_entry(struct sk_buff *msg, u32 portid,
@@ -2056,7 +2058,7 @@ batadv_mcast_flags_dump_entry(struct sk_buff *msg, u32 portid,
  * @bucket: bucket index to dump
  * @idx_skip: How many entries to skip
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_mcast_flags_dump_bucket(struct sk_buff *msg, u32 portid,
@@ -2137,7 +2139,7 @@ __batadv_mcast_flags_dump(struct sk_buff *msg, u32 portid,
  * On success, the interface stored in @primary_if has an increased
  * refcounter.
  *
- * Return: 0 or error code.
+ * Return: %0 or error code.
  */
 static int
 batadv_mcast_netlink_get_primary(struct netlink_callback *cb,
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index de481f8271cc..aaa9c3744f64 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -64,7 +64,7 @@ static void *batadv_mcast_forw_skb_push(struct sk_buff *skb, size_t size,
  * Pushes two padding bytes to the front of the given skb.
  *
  * Return: On success a pointer to the first byte of the two pushed padding
- * bytes within the skb. NULL otherwise.
+ * bytes within the skb. %NULL otherwise.
  */
 static char *
 batadv_mcast_forw_push_padding(struct sk_buff *skb, unsigned short *tvlv_len)
@@ -108,7 +108,7 @@ batadv_mcast_forw_push_est_padding(struct sk_buff *skb, int count,
  * @node: the hlist node to get the orig_node from
  * @entry_offset: the offset of the hlist node within the orig_node struct
  *
- * Return: The orig_node containing the hlist node on success, NULL on error.
+ * Return: The orig_node containing the hlist node on success, %NULL on error.
  * The returned object has no increased refcounter and is only valid inside
  * the RCU read-side critical section of the caller.
  */
@@ -479,16 +479,16 @@ batadv_mcast_forw_push_adjust_padding(struct sk_buff *skb, int *count,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the skb to push the destination addresses onto
  * @vid: the vlan identifier
- * @is_routable: 0 if the destination is not routable, otherwise the protocol
- *  (ETH_P_IP or ETH_P_IPV6) of the routable destination
+ * @is_routable: %0 if the destination is not routable, otherwise the protocol
+ *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  * @count: the number of originators the multicast packet needs to be sent to
  * @tvlv_len: stores the amount of currently pushed TVLV bytes
  *
  * Push the MAC addresses of all originators which have indicated interest in
  * this multicast packet onto the given skb.
  *
- * Return: -ENOMEM if there is not enough skb headroom available. Otherwise, on
- * success 0.
+ * Return: %-ENOMEM if there is not enough skb headroom available. Otherwise, on
+ * success %0.
  */
 static int
 batadv_mcast_forw_push_dests(struct batadv_priv *bat_priv, struct sk_buff *skb,
@@ -535,8 +535,8 @@ batadv_mcast_forw_push_dests(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * num_dests field in the tracker header and to set the appropriate TVLV length
  * value fields.
  *
- * Return: -ENOMEM if there is not enough skb headroom available or the TVLV
- * would be too long. Otherwise, on success 0.
+ * Return: %-ENOMEM if there is not enough skb headroom available or the TVLV
+ * would be too long. Otherwise, on success %0.
  */
 static int batadv_mcast_forw_push_tracker(struct sk_buff *skb, int num_dests,
 					  unsigned short *tvlv_len)
@@ -572,16 +572,16 @@ static int batadv_mcast_forw_push_tracker(struct sk_buff *skb, int num_dests,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the skb to push the tracker TVLV onto
  * @vid: the vlan identifier
- * @is_routable: 0 if the destination is not routable, otherwise the protocol
- *  (ETH_P_IP or ETH_P_IPV6) of the routable destination
+ * @is_routable: %0 if the destination is not routable, otherwise the protocol
+ *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  * @count: the number of originators the multicast packet needs to be sent to
  * @tvlv_len: stores the amount of currently pushed TVLV bytes
  *
  * Pushes a multicast tracker TVLV onto the given skb, including the collected
  * destination MAC addresses and the generic TVLV header.
  *
- * Return: -ENOMEM if there is not enough skb headroom available. Otherwise, on
- * success 0.
+ * Return: %-ENOMEM if there is not enough skb headroom available. Otherwise, on
+ * success %0.
  */
 static int
 batadv_mcast_forw_push_tvlvs(struct batadv_priv *bat_priv, struct sk_buff *skb,
@@ -610,8 +610,8 @@ batadv_mcast_forw_push_tvlvs(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * Pushes a batman-adv multicast packet header onto the given skb and sets
  * the provided total TVLV length value in it.
  *
- * Return: -ENOMEM if there is not enough skb headroom available. Otherwise, on
- * success 0.
+ * Return: %-ENOMEM if there is not enough skb headroom available. Otherwise, on
+ * success %0.
  */
 static int
 batadv_mcast_forw_push_hdr(struct sk_buff *skb, unsigned short tvlv_len)
@@ -786,9 +786,9 @@ static int batadv_mcast_forw_shrink_pack_dests(struct sk_buff *skb)
  * adjust the TVLV padding after the change in destination nodes.
  *
  * Return:
- * * 0 - If no change to padding is needed.
- * * 2 - If padding needs to be removed.
- * * -2 - If padding needs to be added.
+ * * %0 - If no change to padding is needed.
+ * * %2 - If padding needs to be removed.
+ * * %-2 - If padding needs to be added.
  */
 static short
 batadv_mcast_forw_shrink_align_offset(unsigned int num_dests_old,
@@ -919,9 +919,9 @@ static void batadv_mcast_forw_shrink_tracker(struct sk_buff *skb)
  *
  * Caller needs to free the skb.
  *
- * Return: NET_RX_SUCCESS or NET_RX_DROP on success or a negative error
- * code on failure. NET_RX_SUCCESS if the received packet is supposed to be
- * decapsulated and forwarded to the own mesh interface, NET_RX_DROP otherwise.
+ * Return: %NET_RX_SUCCESS or %NET_RX_DROP on success or a negative error
+ * code on failure. %NET_RX_SUCCESS if the received packet is supposed to be
+ * decapsulated and forwarded to the own mesh interface, %NET_RX_DROP otherwise.
  */
 static int batadv_mcast_forw_packet(struct batadv_priv *bat_priv,
 				    struct sk_buff *skb, bool local_xmit)
@@ -1044,9 +1044,9 @@ static int batadv_mcast_forw_packet(struct batadv_priv *bat_priv,
  *
  * Caller needs to free the skb.
  *
- * Return: NET_RX_SUCCESS or NET_RX_DROP on success or a negative error
- * code on failure. NET_RX_SUCCESS if the received packet is supposed to be
- * decapsulated and forwarded to the own mesh interface, NET_RX_DROP otherwise.
+ * Return: %NET_RX_SUCCESS or %NET_RX_DROP on success or a negative error
+ * code on failure. %NET_RX_SUCCESS if the received packet is supposed to be
+ * decapsulated and forwarded to the own mesh interface, %NET_RX_DROP otherwise.
  */
 int batadv_mcast_forw_tracker_tvlv_handler(struct batadv_priv *bat_priv,
 					   struct sk_buff *skb)
@@ -1090,7 +1090,7 @@ unsigned int batadv_mcast_forw_packet_hdrlen(unsigned int num_dests)
  * obtained from skb->data or eth_hdr()) before this call must be
  * considered invalid afterwards and has to be reacquired.
  *
- * Return: -EINVAL if the given skb's length is too large or -ENOMEM on memory
+ * Return: %-EINVAL if the given skb's length is too large or %-ENOMEM on memory
  * allocation failure. Otherwise, on success, zero is returned.
  */
 static int batadv_mcast_forw_expand_head(struct batadv_priv *bat_priv,
@@ -1125,8 +1125,8 @@ static int batadv_mcast_forw_expand_head(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the multicast packet to encapsulate and send
  * @vid: the vlan identifier
- * @is_routable: 0 if the destination is not routable, otherwise the protocol
- *  (ETH_P_IP or ETH_P_IPV6) of the routable destination
+ * @is_routable: %0 if the destination is not routable, otherwise the protocol
+ *  (%ETH_P_IP or %ETH_P_IPV6) of the routable destination
  * @count: the number of originators the multicast packet needs to be sent to
  *
  * Encapsulates the given multicast packet in a batman-adv multicast packet.
@@ -1178,7 +1178,7 @@ bool batadv_mcast_forw_push(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * Transmits a batman-adv multicast packet that was locally prepared and
  * consumes/frees it.
  *
- * Return: NET_XMIT_DROP on failure. NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP on failure. %NET_XMIT_SUCCESS otherwise.
  */
 int batadv_mcast_forw_mcsend(struct batadv_priv *bat_priv,
 			     struct sk_buff *skb)
diff --git a/net/batman-adv/netlink.c b/net/batman-adv/netlink.c
index 361660371726..3fe22011bf08 100644
--- a/net/batman-adv/netlink.c
+++ b/net/batman-adv/netlink.c
@@ -70,21 +70,21 @@ enum batadv_netlink_multicast_groups {
 enum batadv_genl_ops_flags {
 	/**
 	 * @BATADV_FLAG_NEED_MESH: request requires valid mesh interface in
-	 *  attribute BATADV_ATTR_MESH_IFINDEX and expects a pointer to it to be
-	 *  saved in info->user_ptr[0]
+	 *  attribute %BATADV_ATTR_MESH_IFINDEX and expects a pointer to it to
+	 *  be saved in info->user_ptr[0]
 	 */
 	BATADV_FLAG_NEED_MESH = BIT(0),
 
 	/**
 	 * @BATADV_FLAG_NEED_HARDIF: request requires valid hard interface in
-	 *  attribute BATADV_ATTR_HARD_IFINDEX and expects a pointer to it to be
-	 *  saved in info->user_ptr[1]
+	 *  attribute %BATADV_ATTR_HARD_IFINDEX and expects a pointer to it to
+	 *  be saved in info->user_ptr[1]
 	 */
 	BATADV_FLAG_NEED_HARDIF = BIT(1),
 
 	/**
 	 * @BATADV_FLAG_NEED_VLAN: request requires valid vlan in
-	 *  attribute BATADV_ATTR_VLANID and expects a pointer to it to be
+	 *  attribute %BATADV_ATTR_VLANID and expects a pointer to it to be
 	 *  saved in info->user_ptr[1]
 	 */
 	BATADV_FLAG_NEED_VLAN = BIT(2),
@@ -161,7 +161,7 @@ static const struct nla_policy batadv_netlink_policy[NUM_BATADV_ATTR] = {
  * @nlh: Message header
  * @attrtype: Attribute which holds an interface index
  *
- * Return: interface index, or 0.
+ * Return: interface index, or %0.
  */
 static int batadv_netlink_get_ifindex(const struct nlmsghdr *nlh, int attrtype)
 {
@@ -175,7 +175,7 @@ static int batadv_netlink_get_ifindex(const struct nlmsghdr *nlh, int attrtype)
  * @msg: Netlink message to dump into
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_mesh_fill_ap_isolation(struct sk_buff *msg,
 						 struct batadv_priv *bat_priv)
@@ -196,10 +196,10 @@ static int batadv_netlink_mesh_fill_ap_isolation(struct sk_buff *msg,
 
 /**
  * batadv_netlink_set_mesh_ap_isolation() - Set ap_isolation from genl msg
- * @attr: parsed BATADV_ATTR_AP_ISOLATION_ENABLED attribute
+ * @attr: parsed %BATADV_ATTR_AP_ISOLATION_ENABLED attribute
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_set_mesh_ap_isolation(struct nlattr *attr,
 						struct batadv_priv *bat_priv)
@@ -225,7 +225,7 @@ static int batadv_netlink_set_mesh_ap_isolation(struct nlattr *attr,
  * @seq: sequence number for message
  * @flags: Additional flags for message
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_mesh_fill(struct sk_buff *msg,
 				    struct batadv_priv *bat_priv,
@@ -371,7 +371,7 @@ static int batadv_netlink_mesh_fill(struct sk_buff *msg,
  * batadv_netlink_notify_mesh() - send meshif attributes to listener
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success, < 0 on error
+ * Return: %0 on success, < %0 on error
  */
 static int batadv_netlink_notify_mesh(struct batadv_priv *bat_priv)
 {
@@ -401,7 +401,7 @@ static int batadv_netlink_notify_mesh(struct batadv_priv *bat_priv)
  * @skb: Netlink message with request data
  * @info: receiver information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_get_mesh(struct sk_buff *skb, struct genl_info *info)
 {
@@ -430,7 +430,7 @@ static int batadv_netlink_get_mesh(struct sk_buff *skb, struct genl_info *info)
  * @skb: Netlink message with request data
  * @info: receiver information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_set_mesh(struct sk_buff *skb, struct genl_info *info)
 {
@@ -610,7 +610,7 @@ static int batadv_netlink_set_mesh(struct sk_buff *skb, struct genl_info *info)
  * @msg: netlink message to be sent back
  * @cookie: tp meter session cookie
  *
- *  Return: 0 on success, < 0 on error
+ *  Return: %0 on success, < %0 on error
  */
 static int
 batadv_netlink_tp_meter_put(struct sk_buff *msg, u32 cookie)
@@ -630,7 +630,7 @@ batadv_netlink_tp_meter_put(struct sk_buff *msg, u32 cookie)
  * @total_bytes: bytes acked to the receiver
  * @cookie: cookie of tp_meter session
  *
- * Return: 0 on success, < 0 on error
+ * Return: %0 on success, < %0 on error
  */
 int batadv_netlink_tpmeter_notify(struct batadv_priv *bat_priv, const u8 *dst,
 				  u8 result, u32 test_time, u64 total_bytes,
@@ -689,7 +689,7 @@ int batadv_netlink_tpmeter_notify(struct batadv_priv *bat_priv, const u8 *dst,
  * @skb: received netlink message
  * @info: receiver information
  *
- * Return: 0 on success, < 0 on error
+ * Return: %0 on success, < %0 on error
  */
 static int
 batadv_netlink_tp_meter_start(struct sk_buff *skb, struct genl_info *info)
@@ -746,7 +746,7 @@ batadv_netlink_tp_meter_start(struct sk_buff *skb, struct genl_info *info)
  * @skb: received netlink message
  * @info: receiver information
  *
- * Return: 0 on success, < 0 on error
+ * Return: %0 on success, < %0 on error
  */
 static int
 batadv_netlink_tp_meter_cancel(struct sk_buff *skb, struct genl_info *info)
@@ -776,7 +776,7 @@ batadv_netlink_tp_meter_cancel(struct sk_buff *skb, struct genl_info *info)
  * @flags: Additional flags for message
  * @cb: Control block containing additional options
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_hardif_fill(struct sk_buff *msg,
 				      struct batadv_priv *bat_priv,
@@ -843,7 +843,7 @@ static int batadv_netlink_hardif_fill(struct sk_buff *msg,
  * @bat_priv: the bat priv with all the mesh interface information
  * @hard_iface: hard interface which was modified
  *
- * Return: 0 on success, < 0 on error
+ * Return: %0 on success, < %0 on error
  */
 static int batadv_netlink_notify_hardif(struct batadv_priv *bat_priv,
 					struct batadv_hard_iface *hard_iface)
@@ -874,7 +874,7 @@ static int batadv_netlink_notify_hardif(struct batadv_priv *bat_priv,
  * @skb: Netlink message with request data
  * @info: receiver information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_cmd_get_hardif(struct sk_buff *skb,
 					 struct genl_info *info)
@@ -907,7 +907,7 @@ static int batadv_netlink_cmd_get_hardif(struct sk_buff *skb,
  * @skb: Netlink message with request data
  * @info: receiver information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_set_hardif(struct sk_buff *skb,
 				     struct genl_info *info)
@@ -1008,7 +1008,7 @@ batadv_netlink_dump_hardif(struct sk_buff *msg, struct netlink_callback *cb)
  * @seq: sequence number for message
  * @flags: Additional flags for message
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_vlan_fill(struct sk_buff *msg,
 				    struct batadv_priv *bat_priv,
@@ -1050,7 +1050,7 @@ static int batadv_netlink_vlan_fill(struct sk_buff *msg,
  * @bat_priv: the bat priv with all the mesh interface information
  * @vlan: vlan which was modified
  *
- * Return: 0 on success, < 0 on error
+ * Return: %0 on success, < %0 on error
  */
 static int batadv_netlink_notify_vlan(struct batadv_priv *bat_priv,
 				      struct batadv_meshif_vlan *vlan)
@@ -1081,7 +1081,7 @@ static int batadv_netlink_notify_vlan(struct batadv_priv *bat_priv,
  * @skb: Netlink message with request data
  * @info: receiver information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_get_vlan(struct sk_buff *skb, struct genl_info *info)
 {
@@ -1111,7 +1111,7 @@ static int batadv_netlink_get_vlan(struct sk_buff *skb, struct genl_info *info)
  * @skb: Netlink message with request data
  * @info: receiver information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_netlink_set_vlan(struct sk_buff *skb, struct genl_info *info)
 {
@@ -1318,7 +1318,7 @@ batadv_get_vlan_from_info(struct batadv_priv *bat_priv, struct net *net,
  * @skb: Netlink message with request data
  * @info: receiver information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 static int batadv_pre_doit(const struct genl_split_ops *ops,
 			   struct sk_buff *skb,
@@ -1557,7 +1557,7 @@ struct genl_family batadv_netlink_family __ro_after_init = {
 /**
  * batadv_netlink_register() - register batadv genl netlink family
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int __init batadv_netlink_register(void)
 {
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index e245556111f5..b69c7fc631c9 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -55,7 +55,7 @@ static struct lock_class_key batadv_orig_hash_lock_class_key;
  * @bat_priv: the bat priv with all the mesh interface information
  * @addr: mac address of the originator
  *
- * Return: orig_node, NULL on errors.
+ * Return: orig_node, %NULL on errors.
  * The returned object has an increased refcounter.
  */
 struct batadv_orig_node *
@@ -112,7 +112,7 @@ bool batadv_compare_orig(const struct hlist_node *node, const void *data2)
  * @orig_node: the originator serving the VLAN
  * @vid: the VLAN identifier
  *
- * Return: the vlan object identified by vid and belonging to orig_node or NULL
+ * Return: the vlan object identified by vid and belonging to orig_node or %NULL
  * if it does not exist.
  * The returned object has an increased refcounter.
  */
@@ -169,7 +169,7 @@ static bool batadv_vlan_id_valid(unsigned short vid)
  * @orig_node: the originator serving the VLAN
  * @vid: the VLAN identifier
  *
- * Return: NULL in case of failure or the vlan object identified by vid and
+ * Return: %NULL in case of failure or the vlan object identified by vid and
  * belonging to orig_node otherwise. The object is created and added to the list
  * if it does not exist.
  * The returned object has an increased refcounter.
@@ -224,7 +224,7 @@ void batadv_orig_node_vlan_release(struct kref *ref)
  * batadv_originator_init() - Initialize all originator structures
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success or negative error number in case of failure
+ * Return: %0 on success or negative error number in case of failure
  */
 int batadv_originator_init(struct batadv_priv *bat_priv)
 {
@@ -352,7 +352,7 @@ batadv_orig_router_get(struct batadv_orig_node *orig_node,
  *  the OGM should be sent to
  *
  * Return: A neighbor node which is the best router towards the given originator
- * address or NULL if there is none.
+ * address or %NULL if there is none.
  * The returned object has an increased refcounter.
  */
 struct batadv_neigh_node *
@@ -377,7 +377,7 @@ batadv_orig_to_router(struct batadv_priv *bat_priv, const u8 *orig_addr,
  * @orig_node: the orig node to be queried
  * @if_outgoing: the interface for which the ifinfo should be acquired
  *
- * Return: the requested orig_ifinfo or NULL if not found.
+ * Return: the requested orig_ifinfo or %NULL if not found.
  * The returned object has an increased refcounter.
  */
 struct batadv_orig_ifinfo *
@@ -409,8 +409,8 @@ batadv_orig_ifinfo_get(struct batadv_orig_node *orig_node,
  * @orig_node: the orig node to be queried
  * @if_outgoing: the interface for which the ifinfo should be acquired
  *
- * Return: NULL in case of failure or the orig_ifinfo object for the if_outgoing
- * interface otherwise. The object is created and added to the list
+ * Return: %NULL in case of failure or the orig_ifinfo object for the
+ * if_outgoing interface otherwise. The object is created and added to the list
  * if it does not exist.
  * The returned object has an increased refcounter.
  */
@@ -454,7 +454,7 @@ batadv_orig_ifinfo_new(struct batadv_orig_node *orig_node,
  * @neigh: the neigh node to be queried
  * @if_outgoing: the interface for which the ifinfo should be acquired
  *
- * Return: the requested neigh_ifinfo or NULL if not found.
+ * Return: the requested neigh_ifinfo or %NULL if not found.
  * The returned object has an increased refcounter.
  */
 struct batadv_neigh_ifinfo *
@@ -486,7 +486,7 @@ batadv_neigh_ifinfo_get(struct batadv_neigh_node *neigh,
  * @neigh: the neigh node to be queried
  * @if_outgoing: the interface for which the ifinfo should be acquired
  *
- * Return: NULL in case of failure or the neigh_ifinfo object for the
+ * Return: %NULL in case of failure or the neigh_ifinfo object for the
  * if_outgoing interface otherwise. The object is created and added to the list
  * if it does not exist.
  * The returned object has an increased refcounter.
@@ -532,7 +532,7 @@ batadv_neigh_ifinfo_new(struct batadv_neigh_node *neigh,
  * Looks for and possibly returns a neighbour belonging to this originator list
  * which is connected through the provided hard interface.
  *
- * Return: neighbor when found. Otherwise NULL.
+ * Return: neighbor when found. Otherwise %NULL.
  * The returned object has an increased refcounter.
  */
 static struct batadv_neigh_node * __must_check
@@ -568,7 +568,7 @@ batadv_neigh_node_get(const struct batadv_orig_node *orig_node,
  * @neigh_addr: the interface address of the neighbour to retrieve
  * @orig_node: originator object representing the neighbour
  *
- * Return: the hardif neighbour node if found or created or NULL otherwise.
+ * Return: the hardif neighbour node if found or created or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_hardif_neigh_node * __must_check
@@ -616,7 +616,7 @@ batadv_hardif_neigh_create(struct batadv_hard_iface *hard_iface,
  * @neigh_addr: the interface address of the neighbour to retrieve
  * @orig_node: originator object representing the neighbour
  *
- * Return: the hardif neighbour node if found or created or NULL otherwise.
+ * Return: the hardif neighbour node if found or created or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_hardif_neigh_node * __must_check
@@ -641,7 +641,7 @@ batadv_hardif_neigh_get_or_create(struct batadv_hard_iface *hard_iface,
  *
  * Looks for and possibly returns a neighbour belonging to this hard interface.
  *
- * Return: neighbor when found. Otherwise NULL.
+ * Return: neighbor when found. Otherwise %NULL.
  * The returned object has an increased refcounter.
  */
 struct batadv_hardif_neigh_node *
@@ -676,7 +676,7 @@ batadv_hardif_neigh_get(const struct batadv_hard_iface *hard_iface,
  *
  * Allocates a new neigh_node object and initialises all the generic fields.
  *
- * Return: the neighbour node if found or created or NULL otherwise.
+ * Return: the neighbour node if found or created or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_neigh_node * __must_check
@@ -738,7 +738,7 @@ batadv_neigh_node_create(struct batadv_orig_node *orig_node,
  * @hard_iface: the interface where the neighbour is connected to
  * @neigh_addr: the mac address of the neighbour interface
  *
- * Return: the neighbour node if found or created or NULL otherwise.
+ * Return: the neighbour node if found or created or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 struct batadv_neigh_node *
@@ -953,7 +953,7 @@ void batadv_originator_free(struct batadv_priv *bat_priv)
  * Creates a new originator object and initialises all the generic fields.
  * The new object is not added to the originator list.
  *
- * Return: the newly created object or NULL on failure.
+ * Return: the newly created object or %NULL on failure.
  * The returned object has an increased refcounter.
  */
 struct batadv_orig_node *batadv_orig_node_new(struct batadv_priv *bat_priv,
@@ -1178,7 +1178,7 @@ batadv_purge_orig_neighbors(struct batadv_priv *bat_priv,
  * @orig_node: orig node which is to be checked
  * @if_outgoing: the interface for which the metric should be compared
  *
- * Return: the current best neighbor, with refcount increased, or NULL if there
+ * Return: the current best neighbor, with refcount increased, or %NULL if there
  * is none.
  */
 static struct batadv_neigh_node * __must_check
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index 3e79496a249e..493c00691401 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -268,7 +268,7 @@ static bool batadv_skb_decrement_ttl(struct sk_buff *skb)
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: icmp packet to process
  *
- * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
+ * Return: %NET_RX_SUCCESS on success or %NET_RX_DROP in case of failure
  */
 static int batadv_recv_my_icmp_packet(struct batadv_priv *bat_priv,
 				      struct sk_buff *skb)
@@ -341,7 +341,7 @@ static int batadv_recv_my_icmp_packet(struct batadv_priv *bat_priv,
  * For traceroute-style ICMP echo requests, send a TTL exceeded reply back to
  * the source. Other ICMP types are simply dropped.
  *
- * Return: NET_RX_SUCCESS if the reply was queued, NET_RX_DROP otherwise
+ * Return: %NET_RX_SUCCESS if the reply was queued, %NET_RX_DROP otherwise
  */
 static int batadv_recv_icmp_ttl_exceeded(struct batadv_priv *bat_priv,
 					 struct sk_buff *skb)
@@ -402,7 +402,7 @@ static int batadv_recv_icmp_ttl_exceeded(struct batadv_priv *bat_priv,
  * @skb: incoming packet buffer
  * @recv_if: incoming hard interface
  *
- * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
+ * Return: %NET_RX_SUCCESS on success or %NET_RX_DROP in case of failure
  */
 int batadv_recv_icmp_packet(struct sk_buff *skb,
 			    struct batadv_hard_iface *recv_if)
@@ -504,9 +504,9 @@ int batadv_recv_icmp_packet(struct sk_buff *skb,
  *
  * Checks for short header and bad addresses in the given packet.
  *
- * Return: negative value when check fails and 0 otherwise. The negative value
- * depends on the reason: -ENODATA for bad header, -EBADR for broadcast
- * destination or source, and -EREMOTE for non-local (other host) destination.
+ * Return: negative value when check fails and %0 otherwise. The negative value
+ * depends on the reason: %-ENODATA for bad header, %-EBADR for broadcast
+ * destination or source, and %-EREMOTE for non-local (other host) destination.
  */
 static int batadv_check_unicast_packet(struct batadv_priv *bat_priv,
 				       struct sk_buff *skb, int hdr_size)
@@ -538,7 +538,7 @@ static int batadv_check_unicast_packet(struct batadv_priv *bat_priv,
  * batadv_last_bonding_get() - Get last_bonding_candidate of orig_node
  * @orig_node: originator node whose last bonding candidate should be retrieved
  *
- * Return: last bonding candidate of router or NULL if not found.
+ * Return: last bonding candidate of router or %NULL if not found.
  * The returned object has an increased refcounter.
  */
 static struct batadv_orig_ifinfo * __must_check
@@ -559,7 +559,7 @@ batadv_last_bonding_get(struct batadv_orig_node *orig_node)
 /**
  * batadv_last_bonding_replace() - Replace last_bonding_candidate of orig_node
  * @orig_node: originator node whose bonding candidates should be replaced
- * @new_candidate: new bonding candidate or NULL
+ * @new_candidate: new bonding candidate or %NULL
  */
 static void
 batadv_last_bonding_replace(struct batadv_orig_node *orig_node,
@@ -585,7 +585,7 @@ batadv_last_bonding_replace(struct batadv_orig_node *orig_node,
  * @recv_if: pointer to interface this packet was received on
  *
  * Return: the router which should be used for this orig_node on
- * this interface, or NULL if not available.
+ * this interface, or %NULL if not available.
  * The returned object has an increased refcounter.
  */
 struct batadv_neigh_node *
@@ -731,7 +731,7 @@ batadv_find_router(struct batadv_priv *bat_priv,
  * @skb: the received unicast packet
  * @recv_if: interface on which the packet was received
  *
- * Return: NET_RX_SUCCESS if the packet was forwarded, NET_RX_DROP otherwise
+ * Return: %NET_RX_SUCCESS if the packet was forwarded, %NET_RX_DROP otherwise
  */
 static int batadv_route_unicast_packet(struct sk_buff *skb,
 				       struct batadv_hard_iface *recv_if)
@@ -999,7 +999,7 @@ static bool batadv_check_unicast_ttvn(struct batadv_priv *bat_priv,
  * @skb: unicast packet to process
  * @recv_if: pointer to interface this packet was received on
  *
- * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
+ * Return: %NET_RX_SUCCESS on success or %NET_RX_DROP in case of failure
  */
 int batadv_recv_unhandled_unicast_packet(struct sk_buff *skb,
 					 struct batadv_hard_iface *recv_if)
@@ -1030,7 +1030,7 @@ int batadv_recv_unhandled_unicast_packet(struct sk_buff *skb,
  * @skb: incoming packet buffer
  * @recv_if: incoming hard interface
  *
- * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
+ * Return: %NET_RX_SUCCESS on success or %NET_RX_DROP in case of failure
  */
 int batadv_recv_unicast_packet(struct sk_buff *skb,
 			       struct batadv_hard_iface *recv_if)
@@ -1138,7 +1138,7 @@ int batadv_recv_unicast_packet(struct sk_buff *skb,
  * @skb: unicast tvlv packet to process
  * @recv_if: pointer to interface this packet was received on
  *
- * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
+ * Return: %NET_RX_SUCCESS on success or %NET_RX_DROP in case of failure
  */
 int batadv_recv_unicast_tvlv(struct sk_buff *skb,
 			     struct batadv_hard_iface *recv_if)
@@ -1194,7 +1194,7 @@ int batadv_recv_unicast_tvlv(struct sk_buff *skb,
  * the assembled packet will exceed our MTU; 2) Buffer fragment, if we still
  * lack further fragments; 3) Merge fragments, if we have all needed parts.
  *
- * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
+ * Return: %NET_RX_SUCCESS on success or %NET_RX_DROP in case of failure
  */
 int batadv_recv_frag_packet(struct sk_buff *skb,
 			    struct batadv_hard_iface *recv_if)
@@ -1260,7 +1260,7 @@ int batadv_recv_frag_packet(struct sk_buff *skb,
  * @skb: incoming packet buffer
  * @recv_if: incoming hard interface
  *
- * Return: NET_RX_SUCCESS on success or NET_RX_DROP in case of failure
+ * Return: %NET_RX_SUCCESS on success or %NET_RX_DROP in case of failure
  */
 int batadv_recv_bcast_packet(struct sk_buff *skb,
 			     struct batadv_hard_iface *recv_if)
@@ -1388,9 +1388,9 @@ int batadv_recv_bcast_packet(struct sk_buff *skb,
  * contents of its TVLV forwards it and/or decapsulates it to hand it to the
  * mesh interface.
  *
- * Return: NET_RX_SUCCESS if the skb was locally received, NET_RX_DROP otherwise
- * or a negative errno code when the multicast tracker TVLV could not be
- * processed
+ * Return: %NET_RX_SUCCESS if the skb was locally received, %NET_RX_DROP
+ * otherwise or a negative errno code when the multicast tracker TVLV could not
+ * be processed
  */
 int batadv_recv_mcast_packet(struct sk_buff *skb,
 			     struct batadv_hard_iface *recv_if)
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 821680c09ad0..f95fb4182522 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -51,7 +51,7 @@ static void batadv_send_outstanding_bcast_packet(struct work_struct *work);
  *
  * Regardless of the return value, the skb is consumed.
  *
- * Return: NET_XMIT_DROP or a negative errno code on a failure. A success does
+ * Return: %NET_XMIT_DROP or a negative errno code on a failure. A success does
  * not guarantee the frame will be transmitted as it may be dropped due
  * to congestion or traffic shaping.
  */
@@ -109,7 +109,7 @@ int batadv_send_skb_packet(struct sk_buff *skb,
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_XMIT_DROP or a negative errno code on a failure. A success does
+ * Return: %NET_XMIT_DROP or a negative errno code on a failure. A success does
  * not guarantee the frame will be transmitted as it may be dropped due
  * to congestion or traffic shaping.
  */
@@ -128,7 +128,7 @@ int batadv_send_broadcast_skb(struct sk_buff *skb,
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_XMIT_DROP or a negative errno code on a failure. A success does
+ * Return: %NET_XMIT_DROP or a negative errno code on a failure. A success does
  * not guarantee the frame will be transmitted as it may be dropped due
  * to congestion or traffic shaping.
  */
@@ -158,11 +158,11 @@ int batadv_send_unicast_skb(struct sk_buff *skb,
  * batadv_send_skb_to_orig() - Lookup next-hop and transmit skb.
  * @skb: Packet to be transmitted.
  * @orig_node: Final destination of the packet.
- * @recv_if: Interface used when receiving the packet (can be NULL).
+ * @recv_if: Interface used when receiving the packet (can be %NULL).
  *
  * Looks up the best next-hop towards the passed originator and passes the
  * skb on for preparation of MAC header. If the packet originated from this
- * host, NULL can be passed as recv_if and no interface alternating is
+ * host, %NULL can be passed as recv_if and no interface alternating is
  * attempted.
  *
  * The skb is always consumed by this function.
@@ -313,12 +313,12 @@ bool batadv_send_skb_prepare_unicast_4addr(struct batadv_priv *bat_priv,
  * @vid: the vid to be used to search the translation table
  *
  * Wrap the given skb into a batman-adv unicast or unicast-4addr header
- * depending on whether BATADV_UNICAST or BATADV_UNICAST_4ADDR was supplied
+ * depending on whether %BATADV_UNICAST or %BATADV_UNICAST_4ADDR was supplied
  * as packet_type. Then send this frame to the given orig_node.
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_XMIT_DROP in case of error or NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP in case of error or %NET_XMIT_SUCCESS otherwise.
  */
 int batadv_send_skb_unicast(struct batadv_priv *bat_priv,
 			    struct sk_buff *skb, int packet_type,
@@ -390,13 +390,13 @@ int batadv_send_skb_unicast(struct batadv_priv *bat_priv,
  *
  * Look up the recipient node for the destination address in the ethernet
  * header via the translation table. Wrap the given skb into a batman-adv
- * unicast or unicast-4addr header depending on whether BATADV_UNICAST or
- * BATADV_UNICAST_4ADDR was supplied as packet_type. Then send this frame
+ * unicast or unicast-4addr header depending on whether %BATADV_UNICAST or
+ * %BATADV_UNICAST_4ADDR was supplied as packet_type. Then send this frame
  * to the according destination node.
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_XMIT_DROP in case of error or NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP in case of error or %NET_XMIT_SUCCESS otherwise.
  */
 int batadv_send_skb_via_tt_generic(struct batadv_priv *bat_priv,
 				   struct sk_buff *skb, int packet_type,
@@ -438,7 +438,7 @@ int batadv_send_skb_via_tt_generic(struct batadv_priv *bat_priv,
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_XMIT_DROP in case of error or NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP in case of error or %NET_XMIT_SUCCESS otherwise.
  */
 int batadv_send_skb_via_gw(struct batadv_priv *bat_priv, struct sk_buff *skb,
 			   unsigned short vid)
@@ -488,12 +488,12 @@ void batadv_forw_packet_free(struct batadv_forw_packet *forw_packet,
  *
  * Allocates a forwarding packet and tries to get a reference to the
  * (optional) if_incoming, if_outgoing and queue_left. If queue_left
- * is NULL then bat_priv is optional, too.
+ * is %NULL then bat_priv is optional, too.
  *
  * The skb is always consumed: on success, it is owned by the returned
  * forwarding packet, on failure it is freed.
  *
- * Return: An allocated forwarding packet on success, NULL otherwise.
+ * Return: An allocated forwarding packet on success, %NULL otherwise.
  */
 struct batadv_forw_packet *
 batadv_forw_packet_alloc(struct batadv_hard_iface *if_incoming,
@@ -602,7 +602,7 @@ bool batadv_forw_packet_steal(struct batadv_forw_packet *forw_packet,
  * @hard_iface: the interface to steal forward packets from
  *
  * This function claims responsibility to free any forw_packet queued on the
- * given hard_iface. If hard_iface is NULL forwarding packets on all hard
+ * given hard_iface. If hard_iface is %NULL forwarding packets on all hard
  * interfaces will be claimed.
  *
  * The packets are being moved from the forw_list to the cleanup_list. This
@@ -752,7 +752,7 @@ void batadv_forw_packet_ogmv1_queue(struct batadv_priv *bat_priv,
  * account that the data segment of the original skb might not be
  * modifiable anymore.
  *
- * Return: NETDEV_TX_OK on success and NETDEV_TX_BUSY on errors.
+ * Return: %NETDEV_TX_OK on success and %NETDEV_TX_BUSY on errors.
  */
 static int batadv_forw_bcast_packet_to_list(struct batadv_priv *bat_priv,
 					    struct sk_buff *skb,
@@ -803,7 +803,7 @@ static int batadv_forw_bcast_packet_to_list(struct batadv_priv *bat_priv,
  * account that the data segment of the original skb might not be
  * modifiable anymore.
  *
- * Return: NETDEV_TX_OK on success and NETDEV_TX_BUSY on errors.
+ * Return: %NETDEV_TX_OK on success and %NETDEV_TX_BUSY on errors.
  */
 static int batadv_forw_bcast_packet_if(struct batadv_priv *bat_priv,
 				       struct sk_buff *skb,
@@ -914,7 +914,7 @@ static bool batadv_send_no_broadcast(struct batadv_priv *bat_priv,
  * account that the data segment of the given skb might not be
  * modifiable anymore.
  *
- * Return: NETDEV_TX_OK on success and NETDEV_TX_BUSY on errors.
+ * Return: %NETDEV_TX_OK on success and %NETDEV_TX_BUSY on errors.
  */
 static int __batadv_forw_bcast_packet(struct batadv_priv *bat_priv,
 				      struct sk_buff *skb,
@@ -968,7 +968,7 @@ static int __batadv_forw_bcast_packet(struct batadv_priv *bat_priv,
  *
  * The skb is not consumed by this function.
  *
- * Return: NETDEV_TX_OK on success and NETDEV_TX_BUSY on errors.
+ * Return: %NETDEV_TX_OK on success and %NETDEV_TX_BUSY on errors.
  */
 int batadv_forw_bcast_packet(struct batadv_priv *bat_priv,
 			     struct sk_buff *skb,
@@ -1093,7 +1093,7 @@ static void batadv_send_outstanding_bcast_packet(struct work_struct *work)
  * @hard_iface: the hard interface to cancel and purge bcast/ogm packets on
  *
  * This method cancels and purges any broadcast and OGMv1 packet on the given
- * hard_iface. If hard_iface is NULL, broadcast and OGMv1 packets on all hard
+ * hard_iface. If hard_iface is %NULL, broadcast and OGMv1 packets on all hard
  * interfaces will be canceled and purged.
  *
  * This function might sleep.
diff --git a/net/batman-adv/send.h b/net/batman-adv/send.h
index d789166ad585..7930e733629b 100644
--- a/net/batman-adv/send.h
+++ b/net/batman-adv/send.h
@@ -79,7 +79,7 @@ int batadv_send_skb_via_gw(struct batadv_priv *bat_priv, struct sk_buff *skb,
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_XMIT_DROP in case of error or NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP in case of error or %NET_XMIT_SUCCESS otherwise.
  */
 static inline int batadv_send_skb_via_tt(struct batadv_priv *bat_priv,
 					 struct sk_buff *skb, u8 *dst_hint,
@@ -104,7 +104,7 @@ static inline int batadv_send_skb_via_tt(struct batadv_priv *bat_priv,
  *
  * The skb is always consumed by this function.
  *
- * Return: NET_XMIT_DROP in case of error or NET_XMIT_SUCCESS otherwise.
+ * Return: %NET_XMIT_DROP in case of error or %NET_XMIT_SUCCESS otherwise.
  */
 static inline int batadv_send_skb_via_tt_4addr(struct batadv_priv *bat_priv,
 					       struct sk_buff *skb,
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index 46f17a8358f0..c092c38bc9b0 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -263,7 +263,7 @@ static void batadv_tp_batctl_error_notify(enum batadv_tp_meter_reason reason,
  * @bat_priv: the bat priv with all the mesh interface information
  * @dst: the other endpoint MAC address to look for
  *
- * Return: matching tp_vars or NULL when no tp_vars with @dst was found.
+ * Return: matching tp_vars or %NULL when no tp_vars with @dst was found.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tp_sender * __must_check
@@ -327,7 +327,7 @@ static bool batadv_tp_list_active(struct batadv_priv *bat_priv, const u8 *dst)
  * @dst: the other endpoint MAC address to look for
  * @session: session identifier
  *
- * Return: matching tp_vars or NULL when no tp_vars was found.
+ * Return: matching tp_vars or %NULL when no tp_vars was found.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tp_sender * __must_check
@@ -617,8 +617,8 @@ static void batadv_tp_fill_prerandom(struct batadv_tp_sender *tp_vars,
  *
  * Create and send a single TP Meter message.
  *
- * Return: 0 on success, BATADV_TP_REASON_MEMORY_ERROR if the packet couldn't
- * be allocated, BATADV_TP_REASON_CANT_SEND if the packet could not be
+ * Return: %0 on success, %BATADV_TP_REASON_MEMORY_ERROR if the packet couldn't
+ * be allocated, %BATADV_TP_REASON_CANT_SEND if the packet could not be
  * transmitted
  */
 static int batadv_tp_send_msg(struct batadv_tp_sender *tp_vars, const u8 *src,
@@ -892,10 +892,10 @@ static bool batadv_tp_avail(struct batadv_tp_sender *tp_vars,
  * @tp_vars: the private data of the current TP meter session
  * @plen: size of the payload of a single message
  *
- * Return: 0 if the condition evaluated to false after the timeout elapsed,
- *  1 if the condition evaluated to true after the timeout elapsed, the
+ * Return: %0 if the condition evaluated to false after the timeout elapsed,
+ *  %1 if the condition evaluated to true after the timeout elapsed, the
  *  remaining jiffies (at least 1) if the condition evaluated to true before
- *  the timeout elapsed, or -ERESTARTSYS if it was interrupted by a signal.
+ *  the timeout elapsed, or %-ERESTARTSYS if it was interrupted by a signal.
  */
 static int batadv_tp_wait_available(struct batadv_tp_sender *tp_vars, size_t plen)
 {
@@ -912,7 +912,7 @@ static int batadv_tp_wait_available(struct batadv_tp_sender *tp_vars, size_t ple
  * batadv_tp_send() - main sending thread of a tp meter session
  * @arg: address of the related tp_vars
  *
- * Return: 0
+ * Return: %0
  */
 static int batadv_tp_send(void *arg)
 {
@@ -1209,7 +1209,7 @@ void batadv_tp_stop(struct batadv_priv *bat_priv, const u8 *dst,
  * @dst: the other endpoint MAC address to look for
  * @session: session identifier
  *
- * Return: matching tp_vars or NULL when no tp_vars was found.
+ * Return: matching tp_vars or %NULL when no tp_vars was found.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tp_receiver * __must_check
@@ -1347,7 +1347,7 @@ static void batadv_tp_receiver_shutdown(struct timer_list *t)
  * @session: session identifier
  * @socket_index: local ICMP socket identifier
  *
- * Return: 0 on success, a positive integer representing the reason of the
+ * Return: %0 on success, a positive integer representing the reason of the
  * failure otherwise
  */
 static int batadv_tp_send_ack(struct batadv_priv *bat_priv, const u8 *dst,
@@ -1571,7 +1571,7 @@ static void batadv_tp_ack_unordered(struct batadv_tp_receiver *tp_vars)
  * @bat_priv: the bat priv with all the mesh interface information
  * @icmp: received icmp tp msg
  *
- * Return: corresponding tp_vars or NULL on errors.
+ * Return: corresponding tp_vars or %NULL on errors.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tp_receiver * __must_check
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index d7ef72811abe..3f85570a75b5 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -149,7 +149,7 @@ static inline u32 batadv_choose_tt(const void *data, u32 size)
  * @vid: VLAN identifier
  *
  * Return: a pointer to the tt_common struct belonging to the searched client if
- * found, NULL otherwise.
+ * found, %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tt_common_entry * __must_check
@@ -194,7 +194,7 @@ batadv_tt_hash_find(struct batadv_hashtable *hash, const u8 *addr,
  * @vid: VLAN identifier
  *
  * Return: a pointer to the corresponding tt_local_entry struct if the client is
- * found, NULL otherwise.
+ * found, %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tt_local_entry * __must_check
@@ -220,7 +220,7 @@ batadv_tt_local_hash_find(struct batadv_priv *bat_priv, const u8 *addr,
  * @vid: VLAN identifier
  *
  * Return: a pointer to the corresponding tt_global_entry struct if the client
- * is found, NULL otherwise.
+ * is found, %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 struct batadv_tt_global_entry *
@@ -660,7 +660,7 @@ static u16 batadv_tt_flags_get(struct batadv_tt_common_entry *common)
  *
  * The other nodes only learn about the modification of a local entry through
  * the queued change. The caller must therefore not modify the entry in a way
- * which depends on this change (e.g. hash it as BATADV_TT_CLIENT_NEW) when the
+ * which depends on this change (e.g. hash it as %BATADV_TT_CLIENT_NEW) when the
  * event could not be stored. The only exception is the DEL of
  * batadv_tt_local_set_pending(). Its entry is marked as del_unqueued to get the
  * DEL requeued by batadv_tt_local_purge_list().
@@ -776,7 +776,7 @@ static int batadv_tt_local_table_transmit_size(struct batadv_priv *bat_priv)
  * batadv_tt_local_init() - allocate and initialise the local translation table
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success or -ENOMEM in case of allocation failure
+ * Return: %0 on success or %-ENOMEM in case of allocation failure
  */
 static int batadv_tt_local_init(struct batadv_priv *bat_priv)
 {
@@ -918,10 +918,10 @@ static bool batadv_tt_iif_is_wifi(struct net *net, int ifindex)
  * @iif_is_wifi: whether the client is connected via a wifi interface
  *
  * The returned entry is not yet part of bat_priv->tt.local_hash. It is marked
- * as BATADV_TT_CLIENT_NEW to avoid sending it in a full table response going
+ * as %BATADV_TT_CLIENT_NEW to avoid sending it in a full table response going
  * out before the next ttvn increment (consistency check).
  *
- * Return: the new entry on success, NULL otherwise.
+ * Return: the new entry on success, %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tt_local_entry * __must_check
@@ -996,8 +996,8 @@ batadv_tt_local_create(struct net_device *mesh_iface, const u8 *addr,
  * @mark: the value contained in the skb->mark field of the received packet (if
  *  any)
  *
- * Return: the BATADV_TT_CLIENT_WIFI and BATADV_TT_CLIENT_ISOLA flags which the
- * local entry of the client has to carry.
+ * Return: the %BATADV_TT_CLIENT_WIFI and %BATADV_TT_CLIENT_ISOLA flags which
+ * the local entry of the client has to carry.
  */
 static u16 batadv_tt_local_dynamic_flags(struct batadv_priv *bat_priv,
 					 bool iif_is_wifi, u32 mark)
@@ -1173,8 +1173,9 @@ batadv_tt_local_refresh_locked(struct batadv_priv *bat_priv,
  * The hash bucket list_lock is only taken when the entry has to be modified or
  * announced.
  *
- * Return: 0 if the entry was refreshed, -ENOENT if the entry is no longer part
- * of the local table, -ENOMEM if the required ADD event could not be queued.
+ * Return: %0 if the entry was refreshed, %-ENOENT if the entry is no longer
+ * part of the local table, %-ENOMEM if the required ADD event could not be
+ * queued.
  */
 static int
 batadv_tt_local_refresh(struct batadv_priv *bat_priv,
@@ -1359,7 +1360,7 @@ bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
  * @tt_data: uninitialised pointer to the address of the TVLV buffer
  * @tt_change: uninitialised pointer to the address of the area where the TT
  *  changes can be stored
- * @tt_len: pointer to the length to reserve to the tt_change. if -1 this
+ * @tt_len: pointer to the length to reserve to the tt_change. if %-1 this
  *  function reserves the amount of space needed to send the entire global TT
  *  table. In case of success the value is updated with the real amount of
  *  reserved bytes
@@ -1367,7 +1368,7 @@ bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
  * header made up of one tvlv_tt_data object and a series of tvlv_tt_vlan_data
  * objects, one per active VLAN served by the originator node.
  *
- * Return: the size of the allocated buffer or 0 in case of failure.
+ * Return: the size of the allocated buffer or %0 in case of failure.
  */
 static u16
 batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
@@ -1459,7 +1460,7 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
  * @tt_data: uninitialised pointer to the address of the TVLV buffer
  * @tt_change: uninitialised pointer to the address of the area where the TT
  *  changes can be stored
- * @tt_len: pointer to the length to reserve to the tt_change. if -1 this
+ * @tt_len: pointer to the length to reserve to the tt_change. if %-1 this
  *  function reserves the amount of space needed to send the entire local TT
  *  table. In case of success the value is updated with the real amount of
  *  reserved bytes
@@ -1468,7 +1469,7 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
  * header made up by one tvlv_tt_data object and a series of tvlv_tt_vlan_data
  * objects, one per active VLAN.
  *
- * Return: the size of the allocated buffer or 0 in case of failure.
+ * Return: the size of the allocated buffer or %0 in case of failure.
  */
 static u16
 batadv_tt_prepare_tvlv_local_data(struct batadv_priv *bat_priv,
@@ -1675,7 +1676,7 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
  * @bat_priv: The bat priv with all the mesh interface information
  * @common: tt local & tt global common data
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_tt_local_dump_entry(struct sk_buff *msg, u32 portid,
@@ -1741,7 +1742,7 @@ batadv_tt_local_dump_entry(struct sk_buff *msg, u32 portid,
  * @bucket: bucket index to dump
  * @idx_s: Number of entries to skip
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_tt_local_dump_bucket(struct sk_buff *msg, u32 portid,
@@ -1866,15 +1867,15 @@ static void batadv_tt_local_unhash(struct batadv_priv *bat_priv,
 /**
  * batadv_tt_local_set_pending() - mark local TT entry as pending removal
  * @bat_priv: the bat priv with all the mesh interface information
- * @tt_local_entry: local TT entry to mark as BATADV_TT_CLIENT_PENDING
+ * @tt_local_entry: local TT entry to mark as %BATADV_TT_CLIENT_PENDING
  * @flags: TT change flags to announce together with the pending removal
  * @message: debug message describing the reason for the change
  *
- * Schedule the TT change announcement and set BATADV_TT_CLIENT_PENDING on the
+ * Schedule the TT change announcement and set %BATADV_TT_CLIENT_PENDING on the
  * entry. The entry is kept in the local table until the next TTVN increment
  * so that a consistency-check response can still be answered.
  *
- * The entry is also marked as BATADV_TT_CLIENT_PENDING when the DEL could not
+ * The entry is also marked as %BATADV_TT_CLIENT_PENDING when the DEL could not
  * be queued. The removal must not be lost because not all callers are able to
  * retry it. Such an entry is marked as del_unqueued instead. It stays in the
  * local table until batadv_tt_local_purge_list() was able to queue its DEL.
@@ -1931,13 +1932,13 @@ batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
  * @curr_flags: pointer to store the flags of the entry before it was removed
  *
  * The (roamed) DEL change is queued and the entry is marked as
- * BATADV_TT_CLIENT_PENDING by batadv_tt_local_set_pending(). It stays in the
+ * %BATADV_TT_CLIENT_PENDING by batadv_tt_local_set_pending(). It stays in the
  * local table until the DEL is committed with the next ttvn increment. This
- * also applies to an entry which still carries BATADV_TT_CLIENT_NEW because its
- * ADD might already have been taken for the next ttvn.
+ * also applies to an entry which still carries %BATADV_TT_CLIENT_NEW because
+ * its ADD might already have been taken for the next ttvn.
  *
  * An entry which was already removed from the local table after it was looked
- * up is ignored and BATADV_NO_FLAGS is stored in @curr_flags.
+ * up is ignored and %BATADV_NO_FLAGS is stored in @curr_flags.
  *
  * All checks and modifications happen under the hash bucket list_lock and the
  * flags_lock of the entry. This prevents a concurrent
@@ -2142,7 +2143,7 @@ static void batadv_tt_local_table_free(struct batadv_priv *bat_priv)
  *  table
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success or -ENOMEM in case of allocation failure
+ * Return: %0 on success or %-ENOMEM in case of allocation failure
  */
 static int batadv_tt_global_init(struct batadv_priv *bat_priv)
 {
@@ -2190,7 +2191,7 @@ static void batadv_tt_changes_list_free(struct batadv_priv *bat_priv)
  * retrieve the orig_tt_list_entry belonging to orig_node from the
  * &struct batadv_tt_global_entry list
  *
- * Return: found entry on success, NULL if not found.
+ * Return: found entry on success, %NULL if not found.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tt_orig_list_entry * __must_check
@@ -2428,7 +2429,7 @@ batadv_tt_global_merge_flags(struct batadv_tt_global_entry *tt_global_entry,
  * The returned entry is not yet part of bat_priv->tt.global_hash and has an
  * empty originator list.
  *
- * Return: the new entry on success, NULL otherwise.
+ * Return: the new entry on success, %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tt_global_entry * __must_check
@@ -2593,7 +2594,7 @@ static bool batadv_tt_global_add(struct batadv_priv *bat_priv,
  * @tt_global_entry: global translation table entry to be analyzed
  *
  * This function assumes the caller holds rcu_read_lock().
- * Return: best originator list entry or NULL on errors.
+ * Return: best originator list entry or %NULL on errors.
  * The returned object has no increased refcounter and is only valid inside
  * the RCU read-side critical section of the caller.
  */
@@ -2644,7 +2645,7 @@ batadv_transtable_best_orig(struct batadv_priv *bat_priv,
  * @orig: Originator node announcing a non-mesh client
  * @best: Is the best originator for the TT entry
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_tt_global_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
@@ -2708,7 +2709,7 @@ batadv_tt_global_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
  *
  * This function assumes the caller holds rcu_read_lock().
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_tt_global_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
@@ -2754,7 +2755,7 @@ batadv_tt_global_dump_entry(struct sk_buff *msg, u32 portid, u32 seq,
  * @idx_s: Number of entries to skip
  * @sub: Number of orig entries to skip in the first entry
  *
- * Return: Error code, or 0 on success
+ * Return: Error code, or %0 on success
  */
 static int
 batadv_tt_global_dump_bucket(struct sk_buff *msg, u32 portid, u32 seq,
@@ -3269,12 +3270,12 @@ _batadv_is_ap_isolated(struct batadv_tt_local_entry *tt_local_entry,
  * @vid: VLAN identifier
  *
  * Return: a pointer to the originator that was selected as destination in the
- * mesh for contacting the client 'addr', NULL otherwise.
+ * mesh for contacting the client 'addr', %NULL otherwise.
  * In case of multiple originators serving the same client, the function returns
  * the best one (best in terms of metric towards the destination node).
  * The returned object has an increased refcounter.
  *
- * If the two clients are AP isolated the function returns NULL.
+ * If the two clients are AP isolated the function returns %NULL.
  */
 struct batadv_orig_node *batadv_transtable_search(struct batadv_priv *bat_priv,
 						  const u8 *src,
@@ -3430,7 +3431,7 @@ static u32 batadv_tt_global_crc(struct batadv_priv *bat_priv,
  * batadv_tt_local_announced() - check if local entry is announced and get its
  *  committed sync flags
  * @tt_common: local TT entry to check
- * @flags: a pointer to store the committed BATADV_TT_SYNC_MASK flags to
+ * @flags: a pointer to store the committed %BATADV_TT_SYNC_MASK flags to
  *  (optional). No other flags of the entry are returned
  *
  * The flags of an entry can be modified at any time by
@@ -3571,7 +3572,7 @@ static void batadv_tt_req_list_free(struct batadv_priv *bat_priv)
  * @tt_buff_len: length of @tt_buff in bytes
  *
  * Replace the previously cached TT payload of @orig_node with a copy of
- * @tt_buff. The buffer is left untouched when @tt_buff_len is 0 so that
+ * @tt_buff. The buffer is left untouched when @tt_buff_len is %0 so that
  * empty OGM updates do not discard the previously cached data.
  */
 static void batadv_tt_save_orig_buffer(struct batadv_priv *bat_priv,
@@ -3621,7 +3622,7 @@ static void batadv_tt_req_purge(struct batadv_priv *bat_priv)
  * @orig_node: orig node this request is being issued for
  *
  * Return: the pointer to the new tt_req_node struct if no request
- * has already been issued for this orig_node, NULL otherwise.
+ * has already been issued for this orig_node, %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tt_req_node * __must_check
@@ -3658,7 +3659,7 @@ batadv_tt_req_node_new(struct batadv_priv *bat_priv,
  * batadv_tt_local_valid() - verify local tt entry and get committed sync flags
  * @entry_ptr: to be checked local tt entry
  * @data_ptr: not used but definition required to satisfy the callback prototype
- * @flags: a pointer to store the committed BATADV_TT_SYNC_MASK flags of this
+ * @flags: a pointer to store the committed %BATADV_TT_SYNC_MASK flags of this
  *  client to. No other flags of the entry are returned
  *
  * Checks the validity of the given local TT entry. If it is, then the provided
@@ -3717,7 +3718,7 @@ static bool batadv_tt_global_valid(void *entry_ptr,
  * @tt_len: expected tvlv tt data buffer length in number of bytes
  * @tvlv_buff: pointer to the buffer to fill with the TT data
  * @valid_cb: function to filter tt change entries and to return committed
- *  BATADV_TT_SYNC_MASK flags of this client
+ *  %BATADV_TT_SYNC_MASK flags of this client
  * @cb_data: data passed to the filter function as argument
  *
  * Fills the tvlv buff with the tt entries from the specified hash. If valid_cb
@@ -4596,7 +4597,7 @@ static void batadv_send_roam_adv(struct batadv_priv *bat_priv, const u8 *client,
  *
  * Purge timed-out entries from the local and global TT, drop stale TT
  * requests and roaming clients, and reschedule the next run after
- * BATADV_TT_WORK_PERIOD milliseconds.
+ * %BATADV_TT_WORK_PERIOD milliseconds.
  */
 static void batadv_tt_purge(struct work_struct *work)
 {
@@ -4644,7 +4645,7 @@ void batadv_tt_free(struct batadv_priv *bat_priv)
  * @bat_priv: the bat priv with all the mesh interface information
  * @tt_local: the local TT entry to remove
  *
- * Only an entry which is marked as BATADV_TT_CLIENT_PENDING and whose DEL was
+ * Only an entry which is marked as %BATADV_TT_CLIENT_PENDING and whose DEL was
  * queued is removed. An entry which still waits for its DEL (del_unqueued) must
  * stay in the local table until batadv_tt_local_purge_list() was able to queue
  * it.
@@ -4687,15 +4688,15 @@ batadv_tt_local_unhash_pending(struct batadv_priv *bat_priv,
  * change set was taken stays in its current state until its own change is
  * committed with a later ttvn.
  *
- * An ADD finishes the BATADV_TT_CLIENT_NEW state of the entry and it is counted
- * as part of the local table from now on. Its sync flags are stored as the
- * ones known by the other nodes. A DEL removes the entry which is marked as
- * BATADV_TT_CLIENT_PENDING from the local table.
+ * An ADD finishes the %BATADV_TT_CLIENT_NEW state of the entry and it is
+ * counted as part of the local table from now on. Its sync flags are stored as
+ * the ones known by the other nodes. A DEL removes the entry which is marked as
+ * %BATADV_TT_CLIENT_PENDING from the local table.
  *
  * The entry is not protected by bat_priv->tt.commit_lock against a concurrent
  * refresh and removal. The client of a committed DEL can therefore be detected
  * again after the change set was taken. Its entry is then no longer
- * BATADV_TT_CLIENT_PENDING or it was marked for removal again without a queued
+ * %BATADV_TT_CLIENT_PENDING or it was marked for removal again without a queued
  * DEL (&batadv_tt_local_entry.del_unqueued). Such an entry stays hashed for its
  * ADD which is queued for a later ttvn. It is brought back into the
  * %BATADV_TT_CLIENT_NEW state.
@@ -5130,7 +5131,7 @@ bool batadv_tt_add_temporary_global_entry(struct batadv_priv *bat_priv,
  *  maximum packet size that can be transported through the mesh
  * @mesh_iface: netdev struct of the mesh interface
  *
- * Remove entries older than half of BATADV_TT_LOCAL_TIMEOUT and halve the
+ * Remove entries older than half of %BATADV_TT_LOCAL_TIMEOUT and halve the
  * timeout again if more entries need to be removed.
  */
 void batadv_tt_local_resize_to_mtu(struct net_device *mesh_iface)
@@ -5217,7 +5218,7 @@ static void batadv_tt_tvlv_ogm_handler_v1(struct batadv_priv *bat_priv,
  * @tvlv_value: tvlv buffer containing the tt data
  * @tvlv_value_len: tvlv buffer length
  *
- * Return: NET_RX_DROP if the tt tvlv is to be re-routed, NET_RX_SUCCESS
+ * Return: %NET_RX_DROP if the tt tvlv is to be re-routed, %NET_RX_SUCCESS
  * otherwise.
  */
 static int batadv_tt_tvlv_unicast_handler_v1(struct batadv_priv *bat_priv,
@@ -5300,7 +5301,7 @@ static int batadv_tt_tvlv_unicast_handler_v1(struct batadv_priv *bat_priv,
  * @tvlv_value: tvlv buffer containing the tt data
  * @tvlv_value_len: tvlv buffer length
  *
- * Return: NET_RX_DROP if the tt roam tvlv is to be re-routed, NET_RX_SUCCESS
+ * Return: %NET_RX_DROP if the tt roam tvlv is to be re-routed, %NET_RX_SUCCESS
  * otherwise.
  */
 static int batadv_roam_tvlv_unicast_handler_v1(struct batadv_priv *bat_priv,
@@ -5345,7 +5346,7 @@ static int batadv_roam_tvlv_unicast_handler_v1(struct batadv_priv *bat_priv,
  * batadv_tt_init() - initialise the translation table internals
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Return: 0 on success or negative error number in case of failure.
+ * Return: %0 on success or negative error number in case of failure.
  */
 int batadv_tt_init(struct batadv_priv *bat_priv)
 {
@@ -5385,8 +5386,8 @@ int batadv_tt_init(struct batadv_priv *bat_priv)
  * @addr: the mac address of the client
  * @vid: the identifier of the VLAN where this client is connected
  *
- * Return: true if the client is marked with the TT_CLIENT_ISOLA flag, false
- * otherwise
+ * Return: true if the client is marked with the %BATADV_TT_CLIENT_ISOLA flag,
+ * false otherwise
  */
 bool batadv_tt_global_is_isolated(struct batadv_priv *bat_priv,
 				  const u8 *addr, unsigned short vid)
@@ -5408,7 +5409,7 @@ bool batadv_tt_global_is_isolated(struct batadv_priv *bat_priv,
 /**
  * batadv_tt_cache_init() - Initialize tt memory object cache
  *
- * Return: 0 on success or negative error number in case of failure.
+ * Return: %0 on success or negative error number in case of failure.
  */
 int __init batadv_tt_cache_init(void)
 {
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index d236d48103f6..c6775caed8af 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -67,7 +67,7 @@ static void batadv_tvlv_handler_put(struct batadv_tvlv_handler *tvlv_handler)
  * @type: tvlv handler type to look for
  * @version: tvlv handler version to look for
  *
- * Return: tvlv handler if found or NULL otherwise.
+ * Return: tvlv handler if found or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tvlv_handler * __must_check
@@ -131,7 +131,7 @@ static void batadv_tvlv_container_put(struct batadv_tvlv_container *tvlv)
  * Has to be called with the appropriate locks being acquired
  * (tvlv.container_list_lock).
  *
- * Return: tvlv container if found or NULL otherwise.
+ * Return: tvlv container if found or %NULL otherwise.
  * The returned object has an increased refcounter.
  */
 static struct batadv_tvlv_container * __must_check
@@ -331,7 +331,7 @@ static bool batadv_tvlv_realloc_packet_buff(struct batadv_ogm_buf *ogm_buff,
  * The ogm packet might be enlarged or shrunk depending on the current size
  * and the size of the to-be-appended tvlv containers.
  *
- * Return: size of all appended tvlv containers in bytes (max U16_MAX), negative
+ * Return: size of all appended tvlv containers in bytes (max %U16_MAX), negative
  *  if operation failed
  */
 int batadv_tvlv_container_ogm_append(struct batadv_priv *bat_priv,
@@ -391,8 +391,8 @@ int batadv_tvlv_container_ogm_append(struct batadv_priv *bat_priv,
  * @tvlv_value: tvlv content
  * @tvlv_value_len: tvlv content length
  *
- * Return: NET_RX_SUCCESS if the handler was not found or the return value of
- * the handler callback. The latter is NET_RX_SUCCESS or NET_RX_DROP for the
+ * Return: %NET_RX_SUCCESS if the handler was not found or the return value of
+ * the handler callback. The latter is %NET_RX_SUCCESS or %NET_RX_DROP for the
  * unicast handler and additionally a negative errno code for the mcast handler.
  */
 static int batadv_tvlv_call_handler(struct batadv_priv *bat_priv,
@@ -467,7 +467,7 @@ static int batadv_tvlv_call_handler(struct batadv_priv *bat_priv,
  * past it. The returned header stays valid; its content is located at
  * (returned header + 1) and is ntohs(hdr->len) bytes long.
  *
- * Return: pointer to the next tvlv container header, or NULL if no further
+ * Return: pointer to the next tvlv container header, or %NULL if no further
  * complete container is present in the buffer or its content length is odd.
  */
 static struct batadv_tvlv_hdr *batadv_tvlv_hdr_next(void **tvlv_value, u16 *tvlv_value_len)
@@ -537,9 +537,9 @@ static bool batadv_tvlv_containers_contain(void *tvlv_value,
  * @tvlv_value: tvlv content
  * @tvlv_value_len: tvlv content length
  *
- * Return: NET_RX_SUCCESS when processing an OGM or the combined return value of
- * all called handler callbacks. The latter is NET_RX_SUCCESS, NET_RX_DROP or,
- * for BATADV_MCAST packets, a negative errno code.
+ * Return: %NET_RX_SUCCESS when processing an OGM or the combined return value
+ * of all called handler callbacks. The latter is %NET_RX_SUCCESS, %NET_RX_DROP
+ * or, for %BATADV_MCAST packets, a negative errno code.
  */
 int batadv_tvlv_containers_process(struct batadv_priv *bat_priv,
 				   u8 packet_type,
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index 7f5374259652..c41a420d7400 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -38,7 +38,7 @@
 /**
  * typedef batadv_dat_addr_t - type used for all DHT addresses
  *
- * If it is changed, BATADV_DAT_ADDR_MAX is changed as well.
+ * If it is changed, %BATADV_DAT_ADDR_MAX is changed as well.
  *
  * *Please be careful: batadv_dat_addr_t must be UNSIGNED*
  */
@@ -577,7 +577,7 @@ enum batadv_orig_capabilities {
 
 	/**
 	 * @BATADV_ORIG_CAPA_HAS_MCAST: orig node has some multicast capability
-	 *  (= orig node announces a tvlv of type BATADV_TVLV_MCAST)
+	 *  (= orig node announces a tvlv of type %BATADV_TVLV_MCAST)
 	 */
 	BATADV_ORIG_CAPA_HAS_MCAST,
 };
@@ -1331,7 +1331,7 @@ struct batadv_priv_mcast {
 
 	/**
 	 * @num_no_mc_ptype_capa: counter for number of nodes without the
-	 *  BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag
+	 *  %BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag
 	 */
 	atomic_t num_no_mc_ptype_capa;
 
@@ -1448,7 +1448,7 @@ struct batadv_tp_sender {
 	unsigned long start_time;
 
 	/**
-	 * @send_result: 0 when sending is ongoing and otherwise
+	 * @send_result: %0 when sending is ongoing and otherwise
 	 * &enum batadv_tp_meter_reason
 	 */
 	atomic_t send_result;
@@ -1496,7 +1496,9 @@ struct batadv_tp_receiver {
 	 */
 	struct batadv_tp_vars_common common;
 
-	/** @receiving: receiving binary semaphore: 1 if receiving, 0 is not */
+	/**
+	 * @receiving: receiving binary semaphore: %1 if receiving, %0 is not
+	 */
 	atomic_t receiving;
 
 	/** @last_recv: last in-order received packet */
@@ -1941,14 +1943,14 @@ struct batadv_tt_local_entry {
 	unsigned long last_seen;
 
 	/**
-	 * @del_unqueued: the DEL of this BATADV_TT_CLIENT_PENDING entry could
+	 * @del_unqueued: the DEL of this %BATADV_TT_CLIENT_PENDING entry could
 	 *  not be queued and must be queued by the next purge. Protected by
 	 *  common.flags_lock
 	 */
 	bool del_unqueued;
 
 	/**
-	 * @committed_flags: BATADV_TT_SYNC_MASK flags of the last committed
+	 * @committed_flags: %BATADV_TT_SYNC_MASK flags of the last committed
 	 *  ADD. The other nodes know the client with these flags. Protected by
 	 *  common.flags_lock
 	 */
@@ -1974,7 +1976,7 @@ struct batadv_tt_global_entry {
 	/** @list_lock: lock protecting orig_list */
 	spinlock_t list_lock;
 
-	/** @roam_at: time at which TT_GLOBAL_ROAM was set */
+	/** @roam_at: time at which %BATADV_TT_CLIENT_ROAM was set */
 	unsigned long roam_at;
 };
 
@@ -2046,7 +2048,7 @@ struct batadv_tt_roam_node {
 
 	/**
 	 * @counter: number of allowed roaming events per client within
-	 * BATADV_ROAMING_MAX_TIME after @first_time
+	 * %BATADV_ROAMING_MAX_TIME after @first_time
 	 */
 	atomic_t counter;
 
@@ -2102,7 +2104,7 @@ struct batadv_forw_packet {
 
 	/**
 	 * @num_packets: counter for aggregated OGMv1 packets. Set to
-	 *  BATADV_MAX_AGGREGATION_PACKETS (independent of the real number of
+	 *  %BATADV_MAX_AGGREGATION_PACKETS (independent of the real number of
 	 *  aggregated packets) by the send worker to prevent further
 	 *  aggregation while the packet is emitted. It must therefore not be
 	 *  used to iterate over the aggregated packets
@@ -2119,8 +2121,8 @@ struct batadv_forw_packet {
 	struct batadv_hard_iface *if_incoming;
 
 	/**
-	 * @if_outgoing: interface where the packet should be sent to, or NULL if
-	 *  unspecified
+	 * @if_outgoing: interface where the packet should be sent to, or %NULL
+	 *  if unspecified
 	 */
 	struct batadv_hard_iface *if_outgoing;
 
@@ -2311,14 +2313,14 @@ struct batadv_dat_candidate {
 	 * @type: the type of the selected candidate. It can one of the
 	 * following:
 	 *
-	 * * BATADV_DAT_CANDIDATE_NOT_FOUND
-	 * * BATADV_DAT_CANDIDATE_ORIG
+	 * * %BATADV_DAT_CANDIDATE_NOT_FOUND
+	 * * %BATADV_DAT_CANDIDATE_ORIG
 	 */
 	int type;
 
 	/**
-	 * @orig_node: if type is BATADV_DAT_CANDIDATE_ORIG this field points to
-	 * the corresponding originator node structure
+	 * @orig_node: if type is %BATADV_DAT_CANDIDATE_ORIG this field points
+	 * to the corresponding originator node structure
 	 */
 	struct batadv_orig_node *orig_node;
 };

-- 
2.47.3

