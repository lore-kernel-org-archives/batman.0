Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D6B606A33E
	for <batman@archiver.kernel.org>; Mon,  7 Dec 2026 20:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=KYYi+Xx1
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 015BB8065C
	for <batman@archiver.kernel.org>; Mon, 07 Dec 2026 21:13:32 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796674411;
 b=ueBoV1OoMSxZosd0x/nHQTQFmyALIOHB2nSOcnSZdjCAc+/0TC28PT9PZz0mOCZs07D8L
 lIXUhCbjFnHkpXz5MPmPzWzmWlqKN9gDehxKD6d8rgE9U9CZ1c4f1sc4raOhpjqVVqSboTn
 ys9XGEL7/xobq+vS0//z7ZPV8t4/zrI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796674411; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=zXvCOD8WdWWpcBdwKiZ5o54qKXgzsalanwTXb8h4jSw=;
 b=pGFPKZrcGD63xnAE9xclMfjKXM1rorDoNaytClszTOhw1YO98Y0o9UjQ1GvmxDPdUCIWj
 f0YS9kArQBF0oMGRojREga25/LzfCcz6BV5EUc2L7koJQtIKDb5NQfMzqSa2llwXHIxlO5C
 /wm2je2/Poq71X89HxbnjvYzjd1wMU0=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id B25AC84386
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 07 Dec 2026 21:08:51 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796674131;
	b=IRcx9QZtELfOaCfF8wUuDLaNlFv5PD0SNs6B7jIHwIw5ey3hmXmPuPinwFSDmYH7m5DxlU
	jpliXwKq+BOa0VesfyZRFarl6kKKo+5NQAVK+ajqPcyTu5vKv+AWQ4LEitCc3mFYzElVU0
	714wXF2CcGYWDVl0HeSDDflCZDGqvTQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796674131;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zXvCOD8WdWWpcBdwKiZ5o54qKXgzsalanwTXb8h4jSw=;
	b=mHTWSLhwdAp+aC5MSSQ7OpJNFTYrlZ2iqO28+FvR4MyquigSD/ESVQS4blO66NSRGWu7Pq
	syBvtd5GIw9eimxw4IacAc68QWF9IJdHSJkMOyev1QaYEJ/Y/CMSYHEyAnpVMwqbWQNsnJ
	R7OcufYN0Cg4+uw5LBe+PbbEn+O3bjE=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=KYYi+Xx1;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 157F71FD15;
	Mon, 07 Dec 2026 20:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796674131;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zXvCOD8WdWWpcBdwKiZ5o54qKXgzsalanwTXb8h4jSw=;
	b=KYYi+Xx1BQS8DycWiEhiKqj1ODv8Sxl1lr5+zN6ItdUdtxRrMY2fdmgbfbb508MXfDvt4h
	vqH46zHAt0X43Ox3MOR6n5colGi2zI2Sz/ytAbDMfWj8ScLX0zi0L1vtc9ZMEQ8W6d4DYJ
	8i5jX+ErPfBHx8UB31uDnQ6LxlC5C7c=
From: Sven Eckelmann <sven@narfation.org>
Date: Mon, 07 Dec 2026 21:08:14 +0100
Subject: [PATCH batadv 09/10] batman-adv: follow kernel-doc format for
 functions and macros
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kdoc-highlights-v1-9-e585bfd4d99e@narfation.org>
References: <20261207-kdoc-highlights-v1-0-e585bfd4d99e@narfation.org>
In-Reply-To: <20261207-kdoc-highlights-v1-0-e585bfd4d99e@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10677; i=sven@narfation.org;
 h=from:subject:message-id; bh=77PhvaPehf+6ve1JBEezo7OZjCrfI33tRaax1ldHwzM=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNniQlbuJ1Z9fz599tXFN8PvPPikqGB68aEOR9LhO2ZiV
 3c97HzU21HKwiDGxSArpsiy50r++c3sb+U/T/t4FGYOKxPIEAYuTgGYiEANw/9S22LBS68FNq2L
 rN48VyTE4UX8FF29h6ye7lZ8Se3xj+UZ/tfKOmy5NX0K14wdB/lVlydzf4qfsbeM43t8eUnut36
 7C8wA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 6Q45ID7SWRKOXUJ6ALXNGLXYZNJEACSQ
X-Message-ID-Hash: 6Q45ID7SWRKOXUJ6ALXNGLXYZNJEACSQ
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/6Q45ID7SWRKOXUJ6ALXNGLXYZNJEACSQ/>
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

Some kernel-doc blocks deviate from the format which is described in
Documentation/doc-guide/kernel-doc.rst:

- batadv_v_ogm_aggr_list_free() had no "()" after the function name
- the object-like macros of the tp_meter, BATADV_TT_REMOTE_MASK and
  BATADV_TT_SYNC_MASK were documented without the "define" keyword
- batadv_test_bit() and batadv_bla_check_claim() had an empty line between
  the short description and the parameters, enum batadv_packettype had one
  between its members
- batadv_tt_prepare_tvlv_global_data() had no empty line between the
  parameters and the description. The description was therefore handled as
  part of @tt_len.
- the parameters of batadv_tt_tvlv_generate() were not described in the
  order of the function signature
- the variable arguments of batadv_debug_log() were not described
- the block of batadv_hash_add() was indented with tabs

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 include/uapi/linux/batadv_packet.h     |  1 -
 net/batman-adv/bat_v_ogm.c             |  2 +-
 net/batman-adv/bitarray.h              |  1 -
 net/batman-adv/bridge_loop_avoidance.c |  1 -
 net/batman-adv/hash.h                  | 18 +++++++++---------
 net/batman-adv/log.c                   |  1 +
 net/batman-adv/main.h                  |  3 ++-
 net/batman-adv/tp_meter.c              | 28 +++++++++++++++-------------
 net/batman-adv/translation-table.c     |  5 +++--
 net/batman-adv/types.h                 |  8 ++++----
 10 files changed, 35 insertions(+), 33 deletions(-)

diff --git a/include/uapi/linux/batadv_packet.h b/include/uapi/linux/batadv_packet.h
index e86c7a8d7d5d..d57b8e2d1af7 100644
--- a/include/uapi/linux/batadv_packet.h
+++ b/include/uapi/linux/batadv_packet.h
@@ -36,7 +36,6 @@
  * @BATADV_ELP: echo location packets for B.A.T.M.A.N. V
  * @BATADV_OGM2: originator messages for B.A.T.M.A.N. V
  * @BATADV_MCAST: multicast packet with multiple destination addresses
- *
  * @BATADV_UNICAST: unicast packets carrying unicast payload traffic
  * @BATADV_UNICAST_FRAG: unicast packets carrying a fragment of the original
  *     payload packet
diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index 5fed32b903d2..6e7eadc832b4 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -175,7 +175,7 @@ static bool batadv_v_ogm_queue_left(struct sk_buff *skb,
 }
 
 /**
- * batadv_v_ogm_aggr_list_free - free all elements in an aggregation queue
+ * batadv_v_ogm_aggr_list_free() - free all elements in an aggregation queue
  * @hard_iface: the interface holding the aggregation queue
  *
  * Empties the OGMv2 aggregation queue and frees all the skbs it contains.
diff --git a/net/batman-adv/bitarray.h b/net/batman-adv/bitarray.h
index 693b5690401a..a18f9f83fc0b 100644
--- a/net/batman-adv/bitarray.h
+++ b/net/batman-adv/bitarray.h
@@ -16,7 +16,6 @@
 
 /**
  * batadv_test_bit() - check if bit is set in the current window
- *
  * @seq_bits: pointer to the sequence number bitmap of received packets
  * @last_seqno: latest sequence number in @seq_bits
  * @curr_seqno: sequence number to test for
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 510f138ec7b2..ec0456ff8268 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -2574,7 +2574,6 @@ int batadv_bla_backbone_dump(struct sk_buff *msg, struct netlink_callback *cb)
 #ifdef CONFIG_BATMAN_ADV_DAT
 /**
  * batadv_bla_check_claim() - check if address is claimed
- *
  * @bat_priv: the bat priv with all the mesh interface information
  * @addr: mac address of which the claim status is checked
  * @vid: the VLAN ID
diff --git a/net/batman-adv/hash.h b/net/batman-adv/hash.h
index 2e59ed6a2e2d..9f161293ab4a 100644
--- a/net/batman-adv/hash.h
+++ b/net/batman-adv/hash.h
@@ -76,16 +76,16 @@ void batadv_hash_set_lock_class(struct batadv_hashtable *hash,
 void batadv_hash_destroy(struct batadv_hashtable *hash);
 
 /**
- *	batadv_hash_add() - adds data to the hashtable
- *	@hash: storage hash table
- *	@compare: callback to determine if 2 hash elements are identical
- *	@choose: callback calculating the hash index
- *	@data: key of the element to add (the key embedded in the element),
- *	 passed to the aforementioned callbacks as argument
- *	@data_node: to be added element
+ * batadv_hash_add() - adds data to the hashtable
+ * @hash: storage hash table
+ * @compare: callback to determine if 2 hash elements are identical
+ * @choose: callback calculating the hash index
+ * @data: key of the element to add (the key embedded in the element),
+ *  passed to the aforementioned callbacks as argument
+ * @data_node: to be added element
  *
- *	Return: %0 on success, %1 if the element already is in the hash
- *	and %-1 on error.
+ * Return: %0 on success, %1 if the element already is in the hash
+ * and %-1 on error.
  */
 static inline int batadv_hash_add(struct batadv_hashtable *hash,
 				  batadv_hashdata_compare_cb compare,
diff --git a/net/batman-adv/log.c b/net/batman-adv/log.c
index 225485e7a73a..b83e8b25e5ba 100644
--- a/net/batman-adv/log.c
+++ b/net/batman-adv/log.c
@@ -15,6 +15,7 @@
  * batadv_debug_log() - Add debug log entry
  * @bat_priv: the bat priv with all the mesh interface information
  * @fmt: format string
+ * @...: arguments for the format string
  *
  * Return: %0 on success or negative error number in case of failure
  */
diff --git a/net/batman-adv/main.h b/net/batman-adv/main.h
index 9878b45a98d8..a75ba8e5a079 100644
--- a/net/batman-adv/main.h
+++ b/net/batman-adv/main.h
@@ -118,7 +118,8 @@
 #define BATADV_EXPECTED_SEQNO_RANGE	65536
 
 /**
- * BATADV_TP_MAX_NUM - maximum number of simultaneously active tp sessions
+ * define BATADV_TP_MAX_NUM - maximum number of simultaneously active tp
+ *  sessions
  */
 #define BATADV_TP_MAX_NUM 5
 
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index f5e77f083301..0908b79acc2b 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -51,44 +51,46 @@
 #include "send.h"
 
 /**
- * BATADV_TP_DEF_TEST_LENGTH - Default test length if not specified by the user
- *  in milliseconds
+ * define BATADV_TP_DEF_TEST_LENGTH - Default test length if not specified by
+ *  the user in milliseconds
  */
 #define BATADV_TP_DEF_TEST_LENGTH 10000
 
 /**
- * BATADV_TP_AWND - Advertised window by the receiver (in bytes)
+ * define BATADV_TP_AWND - Advertised window by the receiver (in bytes)
  */
 #define BATADV_TP_AWND 0x20000000
 
 /**
- * BATADV_TP_RECV_TIMEOUT - Receiver activity timeout. If the receiver does not
- *  get anything for such amount of milliseconds, the connection is killed
+ * define BATADV_TP_RECV_TIMEOUT - Receiver activity timeout. If the receiver
+ *  does not get anything for such amount of milliseconds, the connection is
+ *  killed
  */
 #define BATADV_TP_RECV_TIMEOUT 1000
 
 /**
- * BATADV_TP_MAX_RTO - Maximum sender timeout. If the sender RTO gets beyond
- * such amount of milliseconds, the receiver is considered unreachable and the
- * connection is killed
+ * define BATADV_TP_MAX_RTO - Maximum sender timeout. If the sender RTO gets
+ *  beyond such amount of milliseconds, the receiver is considered unreachable
+ *  and the connection is killed
  */
 #define BATADV_TP_MAX_RTO 30000
 
 /**
- * BATADV_TP_FIRST_SEQ - First seqno of each session. The number is rather high
- *  in order to immediately trigger a wrap around (test purposes)
+ * define BATADV_TP_FIRST_SEQ - First seqno of each session. The number is
+ *  rather high in order to immediately trigger a wrap around (test purposes)
  */
 #define BATADV_TP_FIRST_SEQ ((u32)-1 - 2000)
 
 /**
- * BATADV_TP_PLEN - length of the payload (data after the batadv_unicast header)
- *  to simulate
+ * define BATADV_TP_PLEN - length of the payload (data after the batadv_unicast
+ *  header) to simulate
  */
 #define BATADV_TP_PLEN (BATADV_TP_PACKET_LEN - ETH_HLEN - \
 			sizeof(struct batadv_unicast_packet))
 
 /**
- * BATADV_TP_MAX_UNACKED - maximum number of packets a receiver didn't yet ack
+ * define BATADV_TP_MAX_UNACKED - maximum number of packets a receiver didn't
+ *  yet ack
  */
 #define BATADV_TP_MAX_UNACKED 100
 
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 3dba7a2016d4..b8896f409efb 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1363,7 +1363,8 @@ bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
  * @tt_len: pointer to the length to reserve to the @tt_change. if %-1 this
  *  function reserves the amount of space needed to send the entire global TT
  *  table. In case of success the value is updated with the real amount of
- *  reserved bytes
+ *  reserved bytes.
+ *
  * Allocate the needed amount of memory for the entire TT TVLV and write its
  * header made up of one tvlv_tt_data object and a series of tvlv_tt_vlan_data
  * objects, one per active VLAN served by the originator node.
@@ -3716,8 +3717,8 @@ static bool batadv_tt_global_valid(void *entry_ptr,
  *  specified tt hash
  * @bat_priv: the bat priv with all the mesh interface information
  * @hash: hash table containing the tt entries
- * @tt_len: expected tvlv tt data buffer length in number of bytes
  * @tvlv_buff: pointer to the buffer to fill with the TT data
+ * @tt_len: expected tvlv tt data buffer length in number of bytes
  * @valid_cb: function to filter tt change entries and to return committed
  *  %BATADV_TT_SYNC_MASK flags of this client
  * @cb_data: data passed to the filter function as argument
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index 00e57413edd7..affa6303acbe 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -61,14 +61,14 @@ enum batadv_dhcp_recipient {
 };
 
 /**
- * BATADV_TT_REMOTE_MASK - bitmask selecting the flags that are sent over the
- *  wire only
+ * define BATADV_TT_REMOTE_MASK - bitmask selecting the flags that are sent over
+ *  the wire only
  */
 #define BATADV_TT_REMOTE_MASK	0x00FF
 
 /**
- * BATADV_TT_SYNC_MASK - bitmask of the flags that need to be kept in sync
- *  among the nodes. These flags are used to compute the global/local CRC
+ * define BATADV_TT_SYNC_MASK - bitmask of the flags that need to be kept in
+ *  sync among the nodes. These flags are used to compute the global/local CRC
  */
 #define BATADV_TT_SYNC_MASK	0x00F0
 

-- 
2.47.3

