Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532DD606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=eoPuaF6z
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id D218984280
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:36:20 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876580;
 b=w6wnfg1Zqilw3xrQeY8DO5+SypsXjD7c/2ALdhD60opL3fANIVAyW9l+awXD7gVma8inA
 VIyLgLthkb5Rz7XL4ZAYV8/pqqU4WlCUxUrRAmfbIuMyFFXxugEoHwll0XwjP+QumfA9vOx
 udv1c2KbcbWdJP8Wa++uDl7eoZ2MaHc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876580; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=HWHGYAryTNByLmWrXZg1m5siMnzZ3iM223KGIj0uHhs=;
 b=UaXMapBsYYcMUXuexF3IXkmOrZpOV6+xcs5i+OGX046huQd5paVyNM11iyLFlMIl8SPVS
 xqj8DGhkG4kN88KaV9RMIaPHiOpTm0di1esvaUeWm+C4XS1pCnkcICr3I516OyiDydVhICo
 GPEcTyMSq0XfupDpeIGt0cM1BUOQwAE=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id AB1B184498
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:33:07 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876397;
	b=vq9eR/GyzABtHrmcRmZiAbnTRVJ/XMbQm+Sxa7gZt6qdFQttwExDJ+7JpoDJYPnAsxflQd
	9GeZWdKRmPbH3OBIbO6U5vPtB+EO7oNgOfiPSQwX9WAFLmmp9BVA4XxBHpnipzzqrHIqA1
	j1aAaeXnc3Wn8DtMh5dmhI8+dZX0c/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HWHGYAryTNByLmWrXZg1m5siMnzZ3iM223KGIj0uHhs=;
	b=fSxnaw22XVqB5E12jb28gDVuxmS61nO3vG2Dgj/RF6blwteWMJYbFPmvb6eSbngGmHNdLY
	QltSKDVoOBdzEo9MNyO6ctVaf5dJjy11fz5hVmupASHFxCjANz7RLzkID00tOu8/Ae9FJc
	Su849STBToxKXtiBUB5VHzCYoiv0IL8=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=eoPuaF6z;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 676812046C;
	Sat, 28 Nov 2026 14:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876387;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HWHGYAryTNByLmWrXZg1m5siMnzZ3iM223KGIj0uHhs=;
	b=eoPuaF6zaFtC1L1M3g5eGkBQg0AdT5WiKX48+jC23Ycn7KCQivU9dwtw1WubXi+X7Y3BGy
	HsCT9yuZQOnATYnW851V5cm1X+nx78tAY7Bsb92rhUkv1+SmvvT6Nx/0k/wKzJuB6Q2l9P
	BBMEBYwvClXw4UupRx9niYp++X9Op3A=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 15:32:40 +0100
Subject: [PATCH batadv 5/9] batman-adv: correct kernel-doc of structs and
 netlink attributes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kdoc-further-cleanups-v1-5-625367a19853@narfation.org>
References: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
In-Reply-To: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6924; i=sven@narfation.org;
 h=from:subject:message-id; bh=hbBV5QliXjOQk1NUy9HpgoWCAe5ew1p5dI4Fl/UFFWs=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlcz9hEZ7Bqvpxr+LIzt8FvTVjIg0jHsnVdX4z38U7eW
 zdBbH1RRykLgxgXg6yYIsueK/nnN7O/lf887eNRmDmsTCBDGLg4BWAiuzwZGSZu/Cb51MW3V/Ik
 e8acV0y/ln07xBKYerEg8PXcjb0G/McZGb5PlL7rPsnzhCR7z9W0e5ffVl09In+Y7cBiu2tXDPX
 XfeAFAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: KZCRVY6LMHPA44I5OV7ZS4DTSEO5FOO3
X-Message-ID-Hash: KZCRVY6LMHPA44I5OV7ZS4DTSEO5FOO3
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/KZCRVY6LMHPA44I5OV7ZS4DTSEO5FOO3/>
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

Some descriptions in types.h and in the netlink uAPI header don't match
the code. Correct them:

* Stale names of struct members, enums and netlink attributes.
* References to struct members which don't use the kernel-doc syntax.
* Lists and packets which are also used for other purposes than
  documented, e.g. struct batadv_forw_packet for OGMs.
* Multicast flags which are announced via the multicast TVLV and not via
  TT.
* BATADV_ATTR_MULTICAST_FORCEFLOOD_ENABLED, which only affects this node.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 include/uapi/linux/batman_adv.h | 13 ++++++-------
 net/batman-adv/types.h          | 36 +++++++++++++++++++++---------------
 2 files changed, 27 insertions(+), 22 deletions(-)

diff --git a/include/uapi/linux/batman_adv.h b/include/uapi/linux/batman_adv.h
index 936bcac2..dc9d33c4 100644
--- a/include/uapi/linux/batman_adv.h
+++ b/include/uapi/linux/batman_adv.h
@@ -82,7 +82,7 @@ enum batadv_tt_client_flags {
  * mesh.
  *
  * Those attributes are used to determine the public multicast flags this
- * originator is going to announce via TT.
+ * originator is going to announce via the multicast TVLV.
  *
  * For netlink, if BATADV_MCAST_FLAGS_BRIDGED is unset then all querier
  * related flags are undefined.
@@ -192,7 +192,7 @@ enum batadv_nl_attrs {
 
 	/**
 	 * @BATADV_ATTR_TPMETER_RESULT: result of run (see
-	 * batadv_tp_meter_status)
+	 * batadv_tp_meter_reason)
 	 */
 	BATADV_ATTR_TPMETER_RESULT,
 
@@ -401,14 +401,14 @@ enum batadv_nl_attrs {
 
 	/**
 	 * @BATADV_ATTR_GW_BANDWIDTH_DOWN: defines the download bandwidth which
-	 *  is propagated by this node if %BATADV_ATTR_GW_BANDWIDTH_MODE was set
+	 *  is propagated by this node if %BATADV_ATTR_GW_MODE was set
 	 *  to 'server'.
 	 */
 	BATADV_ATTR_GW_BANDWIDTH_DOWN,
 
 	/**
 	 * @BATADV_ATTR_GW_BANDWIDTH_UP: defines the upload bandwidth which
-	 *  is propagated by this node if %BATADV_ATTR_GW_BANDWIDTH_MODE was set
+	 *  is propagated by this node if %BATADV_ATTR_GW_MODE was set
 	 *  to 'server'.
 	 */
 	BATADV_ATTR_GW_BANDWIDTH_UP,
@@ -441,9 +441,8 @@ enum batadv_nl_attrs {
 	/**
 	 * @BATADV_ATTR_MULTICAST_FORCEFLOOD_ENABLED: whether multicast
 	 *  optimizations should be replaced by simple broadcast-like flooding
-	 *  of multicast packets. If set to non-zero then all nodes in the mesh
-	 *  are going to use classic flooding for any multicast packet with no
-	 *  optimizations.
+	 *  of multicast packets. If set to non-zero then this node is going to
+	 *  use classic flooding for any multicast packet with no optimizations.
 	 */
 	BATADV_ATTR_MULTICAST_FORCEFLOOD_ENABLED,
 
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index 0a2db658..a5cf4faf 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -280,7 +280,8 @@ struct batadv_hard_iface {
 struct batadv_orig_ifinfo_bat_iv {
 	/**
 	 * @bcast_own: bitfield which counts the number of our OGMs this
-	 * orig_node rebroadcasted "back" to us  (relative to last_real_seqno)
+	 * orig_node rebroadcasted "back" to us  (relative to
+	 * &batadv_hard_iface_bat_iv.ogm_seqno)
 	 */
 	DECLARE_BITMAP(bcast_own, BATADV_TQ_LOCAL_WINDOW_SIZE);
 
@@ -400,7 +401,7 @@ struct batadv_orig_bat_iv {
 	/**
 	 * @ogm_cnt_lock: lock protecting &batadv_orig_ifinfo_bat_iv.bcast_own,
 	 * &batadv_orig_ifinfo_bat_iv.bcast_own_sum,
-	 * &batadv_neigh_ifinfo_bat_iv.bat_iv.real_bits and
+	 * &batadv_neigh_ifinfo_bat_iv.real_bits and
 	 * &batadv_neigh_ifinfo_bat_iv.real_packet_count
 	 */
 	spinlock_t ogm_cnt_lock;
@@ -720,7 +721,7 @@ struct batadv_neigh_ifinfo_bat_iv {
 
 	/**
 	 * @real_bits: bitfield containing the number of OGMs received from this
-	 *  neigh node (relative to orig_node->last_real_seqno)
+	 *  neigh node (relative to &batadv_orig_ifinfo.last_real_seqno)
 	 */
 	DECLARE_BITMAP(real_bits, BATADV_TQ_LOCAL_WINDOW_SIZE);
 
@@ -1103,12 +1104,13 @@ struct batadv_priv_bla {
 
 	/**
 	 * @num_requests_lock: locks update num_requests +
-	 * batadv_backbone_gw::state + batadv_backbone_gw::wait_periods update
+	 * &batadv_bla_backbone_gw.state + &batadv_bla_backbone_gw.wait_periods
+	 * update
 	 */
 	spinlock_t num_requests_lock;
 
 	/**
-	 * @claim_hash: hash table containing mesh nodes this host has claimed
+	 * @claim_hash: hash table containing the claims of all backbone gws
 	 */
 	struct batadv_hashtable *claim_hash;
 
@@ -1375,7 +1377,10 @@ struct batadv_tp_unacked {
  * struct batadv_tp_vars_common - common tp meter private variables per session
  */
 struct batadv_tp_vars_common {
-	/** @list: list node for &bat_priv.tp_sender_list/&bat_priv.tp_receiver_list */
+	/**
+	 * @list: list node for &batadv_priv.tp_sender_list or
+	 *  &batadv_priv.tp_receiver_list
+	 */
 	struct hlist_node list;
 
 	/** @timer: timer for ack (receiver) and retry (sender) */
@@ -1530,7 +1535,7 @@ struct batadv_meshif_vlan {
 	/** @tt: TT private attributes (VLAN specific) */
 	struct batadv_vlan_tt tt;
 
-	/** @list: list node for &bat_priv.meshif_vlan_list */
+	/** @list: list node for &batadv_priv.meshif_vlan_list */
 	struct hlist_node list;
 
 	/**
@@ -1918,7 +1923,7 @@ struct batadv_tt_common_entry {
 
 	/**
 	 * @flags_lock: protect modifications of @flags and
-	 *  @batadv_tt_global_entry.roam_at
+	 *  &batadv_tt_global_entry.roam_at
 	 */
 	spinlock_t flags_lock;
 
@@ -2044,8 +2049,8 @@ struct batadv_tt_roam_node {
 	u16 vid;
 
 	/**
-	 * @counter: number of allowed roaming events per client within a single
-	 * OGM interval (changes are committed with each OGM)
+	 * @counter: number of allowed roaming events per client within
+	 * BATADV_ROAMING_MAX_TIME after @first_time
 	 */
 	atomic_t counter;
 
@@ -2068,12 +2073,13 @@ struct batadv_skb_cb {
 };
 
 /**
- * struct batadv_forw_packet - structure for bcast packets to be sent/forwarded
+ * struct batadv_forw_packet - structure for bcast and OGM packets to be
+ *  sent/forwarded
  */
 struct batadv_forw_packet {
 	/**
-	 * @list: list node for &batadv_priv.forw.bcast_list and
-	 *  &batadv_priv.forw.bat_list
+	 * @list: list node for &batadv_priv.forw_bcast_list and
+	 *  &batadv_priv.forw_bat_list
 	 */
 	struct hlist_node list;
 
@@ -2089,7 +2095,7 @@ struct batadv_forw_packet {
 	 */
 	bool own:1;
 
-	/** @skb: bcast packet's skb buffer */
+	/** @skb: packet's skb buffer */
 	struct sk_buff *skb;
 
 	/** @packet_len: size of aggregated OGM packet inside the skb buffer */
@@ -2117,7 +2123,7 @@ struct batadv_forw_packet {
 	struct batadv_hard_iface *if_incoming;
 
 	/**
-	 * @if_outgoing: packet where the packet should be sent to, or NULL if
+	 * @if_outgoing: interface where the packet should be sent to, or NULL if
 	 *  unspecified
 	 */
 	struct batadv_hard_iface *if_outgoing;

-- 
2.47.3

