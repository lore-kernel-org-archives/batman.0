Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1D0606A332
	for <batman@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=GOvCYOit
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 7D41C85989
	for <batman@archiver.kernel.org>; Sun, 06 Dec 2026 17:44:53 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796575493;
 b=zJ8OptNAXgZp9AcAsHyfLmGvvDShFYAS6Qoi8ZyMDPjOKjsdT1QKf003JBpLiqrT6xeQO
 uthnK7uhIkiKVDt/H1fXq4BhYtU/4smyoe0M8hzAqX9G0TP4/CsvxDQqn93t3pWc1Vyu/rp
 pWnjuzunMN4rM9zKN6QmyrlPLNkJrcQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796575493; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=TjMe5o1lEGZjQTJ/5n1uthLcEOkK97rQVz/tGLleW2A=;
 b=RQg2WJHlF4cVuLmW3mf2C0OGAr3Z2i696R6EPBmkli0QLOZ/McTcyXtmU0d5zEaqQp87i
 6+/x07A3TS+Xriznizkb68nFMXp+2l7lj0OrFQsotkIRWSpmnI9q1HL/ksvpoAj6nMaysNv
 9/1WcHfzRqOW+c/+4ZGNPSTRb9z/qeA=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass header.from=simonwunderlich.de policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=simonwunderlich.de;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=simonwunderlich.de policy.dmarc=none
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de
 [IPv6:2a01:4f8:c17:e8c0::1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 42324844F0
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 06 Dec 2026 17:40:08 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796575208;
	b=OqwnGMPVvQd/qS/PBJqCIzSXkmo4wxP717FrYdIkO+aN4RbOk7I9QVdL73RJkkGKejK93q
	x5CRJnLefhOx9P06vKPXJviXqZSnCROtP4HQqNATLLNnnaCWwzDg48St5DgiJwWd20ABXj
	DjLKzV2EWUisVc0otNIvTr7VQPaCvxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796575208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TjMe5o1lEGZjQTJ/5n1uthLcEOkK97rQVz/tGLleW2A=;
	b=puhUF9Cj+xmMZof6yh0+AslMmfMAWRXNd/KdqqnP62+n+kX4aUm3GFrsMoO2VbH3e1IIfh
	eIyLoB/wJFkH7OlrXZPGl2EX8O1GX60s2vqRzkFL957dBS8LVVbLV87mIGatc9mnZ77a6z
	DayhUw9je8GWSZibTgPmKVazezlhNR0=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=simonwunderlich.de header.s=09092022 header.b=GOvCYOit;
	dmarc=pass (policy=none) header.from=simonwunderlich.de;
	spf=pass (diktynna.open-mesh.org: domain of sw@simonwunderlich.de designates
 2a01:4f8:c17:e8c0::1 as permitted sender) smtp.mailfrom=sw@simonwunderlich.de
Received: from kero.packetmixer.de
 (p200300fA272FFf8092F7dFC00a5Aa0Eb.dip0.t-ipconnect.de
 [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id F39B4FA0B2;
	Sun, 06 Dec 2026 17:40:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TjMe5o1lEGZjQTJ/5n1uthLcEOkK97rQVz/tGLleW2A=;
	b=GOvCYOit4Z+bTSkk28+wUVXXszo+NJdSjXMwVzVrO+qfqz7yT01Bncq4up9tP9lZeFQMTd
	eMxaqQ6v1zhllr0n7W3eVyZvJ2b+vuk8DMgB0S8HAWcmbjbTtJxZ90N/YWCkB3CUw6Btn0
	PeX/J+efC8F5/9VWUiK7u0jBb1/+4RoiembeSXU8aAXESOgOzTQA5BUfMwsw+YsKgh2Gl0
	bhtYg4P++kjaWZ7TH8OelPkCDnXm8Z+8/KguuwqIq4Kiad2/94kHrLnvu6Qz1X+Xe+sc6h
	acASe3a9/mhTEPaatBSzFn0i18+ClI/IqNiLliuXL6jg0794N2VKvgdMyMVShw==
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
Subject: [PATCH net-next 14/15] batman-adv: fix typos in kernel-doc
Date: Sun,  6 Dec 2026 17:39:53 +0100
Message-ID: <20261206163954.1957972-15-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: M4FCKFFKTVN6USP4BTKSQHT6M7BNNRCW
X-Message-ID-Hash: M4FCKFFKTVN6USP4BTKSQHT6M7BNNRCW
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/M4FCKFFKTVN6USP4BTKSQHT6M7BNNRCW/>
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

Fix spelling mistakes and wrong words in kernel-doc comments, e.g.
"reproadcasted", "indepentend", "100kpbs" and "callee" instead of
"caller".

Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/bat_iv_ogm.c            | 4 ++--
 net/batman-adv/bat_v_elp.c             | 4 ++--
 net/batman-adv/bridge_loop_avoidance.c | 2 +-
 net/batman-adv/hard-interface.c        | 2 +-
 net/batman-adv/main.c                  | 2 +-
 net/batman-adv/multicast_forw.c        | 2 +-
 net/batman-adv/tp_meter.c              | 4 ++--
 net/batman-adv/translation-table.c     | 2 +-
 8 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 7b47c253a00d..61a9883ec769 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -1033,7 +1033,7 @@ static void batadv_iv_ogm_reschedule(struct work_struct *work)
 
 /**
  * batadv_iv_orig_ifinfo_sum() - Get bcast_own sum for originator over interface
- * @orig_node: originator which reproadcasted the OGMs directly
+ * @orig_node: originator which rebroadcasted the OGMs directly
  * @if_outgoing: interface which transmitted the original OGM and received the
  *  direct rebroadcast
  *
@@ -1710,7 +1710,7 @@ batadv_iv_ogm_process_per_outif(const struct sk_buff *skb, int ogm_offset,
  * batadv_iv_ogm_process_reply() - Check OGM for direct reply and process it
  * @ogm_packet: rebroadcast OGM packet to process
  * @if_incoming: the interface where this packet was received
- * @orig_node: originator which reproadcasted the OGMs
+ * @orig_node: originator which rebroadcasted the OGMs
  * @if_incoming_seqno: OGM sequence number when rebroadcast was received
  */
 static void batadv_iv_ogm_process_reply(struct batadv_ogm_packet *ogm_packet,
diff --git a/net/batman-adv/bat_v_elp.c b/net/batman-adv/bat_v_elp.c
index 5c251feecabc..8b83b077ea92 100644
--- a/net/batman-adv/bat_v_elp.c
+++ b/net/batman-adv/bat_v_elp.c
@@ -45,7 +45,7 @@
 
 /**
  * struct batadv_v_metric_queue_entry - list of hardif neighbors which require
- *  and metric update
+ *  a metric update
  */
 struct batadv_v_metric_queue_entry {
 	/** @hardif_neigh: hardif neighbor scheduled for metric update */
@@ -74,7 +74,7 @@ static void batadv_v_elp_start_timer(struct batadv_hard_iface *hard_iface)
  * batadv_v_elp_get_throughput() - get the throughput towards a neighbour
  * @neigh: the neighbour for which the throughput has to be obtained
  * @pthroughput: calculated throughput towards the given neighbour in multiples
- *  of 100kpbs (a value of '1' equals 0.1Mbps, '10' equals 1Mbps, etc).
+ *  of 100kbps (a value of '1' equals 0.1Mbps, '10' equals 1Mbps, etc).
  *
  * Return: true when value behind @pthroughput was set
  */
diff --git a/net/batman-adv/bridge_loop_avoidance.c b/net/batman-adv/bridge_loop_avoidance.c
index 3da070a087da..1399af7cb3a9 100644
--- a/net/batman-adv/bridge_loop_avoidance.c
+++ b/net/batman-adv/bridge_loop_avoidance.c
@@ -1099,7 +1099,7 @@ static int batadv_check_claim_group(struct batadv_priv *bat_priv,
  * invalid afterwards and has to be reacquired.
  *
  * Return: true if it was a claim frame, otherwise return false to
- * tell the callee that it can use the frame on its own.
+ * tell the caller that it can use the frame on its own.
  */
 static bool batadv_bla_process_claim(struct batadv_priv *bat_priv,
 				     struct batadv_hard_iface *primary_if,
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index b692b5b83d7c..ac75798d076a 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -96,7 +96,7 @@ batadv_hardif_get_by_netdev(struct net_device *net_dev)
 }
 
 /**
- * batadv_getlink_net() - return link net namespace (of use fallback)
+ * batadv_getlink_net() - return link net namespace (or use fallback)
  * @netdev: net_device to check
  * @fallback_net: return in case get_link_net is not available for @netdev
  *
diff --git a/net/batman-adv/main.c b/net/batman-adv/main.c
index cae2a48fa0ad..63d844992d09 100644
--- a/net/batman-adv/main.c
+++ b/net/batman-adv/main.c
@@ -557,7 +557,7 @@ int batadv_batman_skb_recv(struct sk_buff *skb, struct net_device *dev,
  * batadv_recv_handler_init() - initialise the RX handler dispatch table
  *
  * Initialise all entries of the RX handler table as either "unhandled" or with
- * protocol indepentend handlers, and perform compile-time size sanity checks on
+ * protocol independent handlers, and perform compile-time size sanity checks on
  * all on-wire packet structs.
  */
 static void batadv_recv_handler_init(void)
diff --git a/net/batman-adv/multicast_forw.c b/net/batman-adv/multicast_forw.c
index 863ada459480..f1e3f4f02b42 100644
--- a/net/batman-adv/multicast_forw.c
+++ b/net/batman-adv/multicast_forw.c
@@ -814,7 +814,7 @@ batadv_mcast_forw_shrink_align_offset(unsigned int num_dests_old,
  * @num_dests_reduce: the number of destinations that were removed
  *
  * This updates any fields of a batman-adv multicast packet that are affected
- * by the reduced number of destinations in the multicast tracket TVLV. In
+ * by the reduced number of destinations in the multicast tracker TVLV. In
  * particular this updates:
  *
  * The num_dest field of the multicast tracker TVLV.
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index d3ffcc3aa44b..522718488229 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -413,7 +413,7 @@ static bool batadv_tp_list_detach(struct batadv_tp_vars_common *tp_vars)
 }
 
 /**
- * batadv_tp_sender_cleanup() - cleanup sender data and drop and timer
+ * batadv_tp_sender_cleanup() - cleanup sender data and drop timer
  * @tp_vars: the private data of the current TP meter session to cleanup
  */
 static void batadv_tp_sender_cleanup(struct batadv_tp_sender *tp_vars)
@@ -1422,7 +1422,7 @@ static int batadv_tp_send_ack(struct batadv_priv *bat_priv, const u8 *dst,
  * packets are kept in this list so that they can be ACKed at once as soon as
  * all the previous packets have been received
  *
- * Return: true if the packed has been successfully processed, false otherwise
+ * Return: true if the packet has been successfully processed, false otherwise
  */
 static bool batadv_tp_handle_out_of_order(struct batadv_tp_receiver *tp_vars,
 					  u32 seqno, u32 payload_len)
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index e2275edaa40a..c84d6c80264a 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1363,7 +1363,7 @@ bool batadv_tt_local_add(struct net_device *mesh_iface, const u8 *addr,
  * @orig_node: originator for which the TT data has to be prepared
  * @tt_data: uninitialised pointer to the address of the TVLV buffer
  * @tt_change: uninitialised pointer to the address of the area where the TT
- *  changed can be stored
+ *  changes can be stored
  * @tt_len: pointer to the length to reserve to the tt_change. if -1 this
  *  function reserves the amount of space needed to send the entire global TT
  *  table. In case of success the value is updated with the real amount of
-- 
2.47.3

