Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED25E606A31F
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=TOJykGIf
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 7667584498
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:35:44 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876544;
 b=xTuXVbS3ebBbBgmEpn0Uft30auQFDzZMJvyAYjiRZWDU7dIWUFGF/JKfI5AXOKsSA0fRk
 OfndPASLTW0P1pmzGiJTI3q+l/orQ3ZE3IDxqqgxHG+A3c3Era0k7TfvaEibxYWEl62vXRw
 TBrY2e0KMX+22JjT65sz+HuuAQToQos=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876544; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=54csGfkPl8JY2hafJigWT5ilUQlC747DF8HMabT1omM=;
 b=WRy+rc19GhWfKMHTTrZNN+hm8E8B5QNM6e3SUvkdFXULKCW66PBDeZOCiHjf4MP0P9hXP
 /ZDoDkbvpOQ7pnuMcggoNbmNyJ15djX6GiCh3eIETV5xjPhxUkZFrF1R2D+H8Y8B1KncO2D
 WVDu3pde6Svqms6VXFATYBSEUhFxIFo=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id D900B8443A
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:33:16 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876396;
	b=uN/zcO0TD6aDwngaGM+qyunC39JJG/wqxQFzlGVW7CcDrjOiEx0oL8FT8eewb8HevZMpiD
	GoV3uofxz4JA8G0r4sUgcZVYLefNUqCvVHywnel27ylNqFrL6jGtmho+wtXdCvLOiHJhqR
	YDBShsDVetZadQ0vJzmImFwaNmCiEL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876396;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=54csGfkPl8JY2hafJigWT5ilUQlC747DF8HMabT1omM=;
	b=YnxD5Rlv90QX/JxYbCupPuL0BmT1E6p6UvkyiQB4eORKHScP6saGHlZdGEH6UkLnBalnqX
	T3vMW9gvsz3VLU+zofiqs9lEuZDMfAFN1Li56/WIkLPsQKlRS8A39sJSSww7HmXlGvfzxp
	60ltAAWKp6oVxzEfjC/xoFyd3ks1n2U=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=TOJykGIf;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 60CE21FEB6;
	Sat, 28 Nov 2026 14:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876396;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54csGfkPl8JY2hafJigWT5ilUQlC747DF8HMabT1omM=;
	b=TOJykGIfaeC5HQBssTJ7XzH86zijCa8k+rj0I5XEBL8EkW5UcbhsxqzFCmAD+0x4d6eEPM
	ciW6mG4AXhZ0AT88rE+foYWvNptQ7ocjsm4TaQpQcOE2jJpWbzoX0j+EwbRomsUmrYk3kY
	MjXHZWZ4m2XSUYjphT/o+VJfU8X4a+I=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 15:32:44 +0100
Subject: [PATCH batadv 9/9] batman-adv: document locking requirements in
 kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kdoc-further-cleanups-v1-9-625367a19853@narfation.org>
References: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
In-Reply-To: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11045; i=sven@narfation.org;
 h=from:subject:message-id; bh=a5KJakJO+Q5jFPy4QWdq8ef+zS08vaot3u03mfB6VsA=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlcz9gsw075BApqxfzrKZ4/N9lpBWc798p1y/fOXLhlX
 W+pxzzDjlIWBjEuBlkxRZY9V/LPb2Z/K/952sejMHNYmUCGMHBxCsBEjIsZGY71pVW/DTXP+5dj
 dsfx0Lr9bFL87mar/y9xb7r7Ki/C/TfDP13Jhs89HHuEf6jIT3z2m+Ny3+9dC5l37k3aOcvQdZt
 kMg8A
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: JGVYCNR2VK4KYYHGWQFO7WHS3I6A366Y
X-Message-ID-Hash: JGVYCNR2VK4KYYHGWQFO7WHS3I6A366Y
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/JGVYCNR2VK4KYYHGWQFO7WHS3I6A366Y/>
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

Some functions have a __must_hold(), lockdep_assert_held() or
ASSERT_RTNL(). But their kernel-doc doesn't mention the lock which the
caller must hold. Add the missing notes.

Also drop the note about the non-parallel execution of the worker from
__batadv_mcast_mla_update(). The accesses to mcast.mla_list are
serialized by mcast.mla_lock.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c        |  2 ++
 net/batman-adv/bat_v_ogm.c         |  2 ++
 net/batman-adv/fragmentation.h     |  2 ++
 net/batman-adv/hard-interface.c    |  6 ++++++
 net/batman-adv/multicast.c         | 19 ++++++++++++++-----
 net/batman-adv/tp_meter.c          | 12 ++++++++++++
 net/batman-adv/translation-table.c |  2 ++
 net/batman-adv/types.h             |  2 +-
 8 files changed, 41 insertions(+), 6 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index dde91e8f..604e3ed2 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -892,6 +892,8 @@ batadv_iv_ogm_slide_own_bcast_window(struct batadv_hard_iface *hard_iface)
 /**
  * batadv_iv_ogm_schedule_buff() - schedule submission of hardif ogm buffer
  * @hard_iface: interface whose ogm buffer should be transmitted
+ *
+ * Caller needs to hold the hard_iface->bat_iv.ogm_buff_mutex.
  */
 static void batadv_iv_ogm_schedule_buff(struct batadv_hard_iface *hard_iface)
 	__must_hold(&hard_iface->bat_iv.ogm_buff_mutex)
diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index 87e0a24a..a2a8f043 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -270,6 +270,8 @@ static void batadv_v_ogm_queue_on_if(struct sk_buff *skb,
 /**
  * batadv_v_ogm_send_meshif() - broadcast the own OGM
  * @bat_priv: the bat priv with all the mesh interface information
+ *
+ * Caller needs to hold the bat_priv->bat_v.ogm_buff_mutex.
  */
 static void batadv_v_ogm_send_meshif(struct batadv_priv *bat_priv)
 	__must_hold(&bat_priv->bat_v.ogm_buff_mutex)
diff --git a/net/batman-adv/fragmentation.h b/net/batman-adv/fragmentation.h
index a0b93a4c..7243c0ca 100644
--- a/net/batman-adv/fragmentation.h
+++ b/net/batman-adv/fragmentation.h
@@ -32,6 +32,8 @@ int batadv_frag_send_packet(struct sk_buff *skb,
  * batadv_frag_check_entry() - check if a list of fragments has timed out
  * @frags_entry: table entry to check
  *
+ * Caller must hold frags_entry->lock.
+ *
  * Return: true if the frags entry has timed out, false otherwise.
  */
 static inline bool
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 743b0d96..e8f52f05 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -73,6 +73,8 @@ void batadv_hardif_release(struct kref *ref)
  * batadv_hardif_get_by_netdev() - Get hard interface object of a net_device
  * @net_dev: net_device to search for
  *
+ * Caller must hold the rtnl lock.
+ *
  * Return: batadv_hard_iface of net_dev, NULL on errors.
  * The returned object has an increased refcounter.
  */
@@ -793,6 +795,8 @@ batadv_hardif_deactivate_interface(struct batadv_hard_iface *hard_iface)
  * @net_dev: netdev struct of the interface to add to mesh interface
  * @mesh_iface: netdev struct of the mesh interface
  *
+ * Caller must hold the rtnl lock.
+ *
  * Return: 0 on success or negative error number in case of failure
  */
 int batadv_hardif_enable_interface(struct net_device *net_dev,
@@ -902,6 +906,8 @@ int batadv_hardif_enable_interface(struct net_device *net_dev,
 /**
  * batadv_hardif_disable_interface() - Remove hard interface from mesh interface
  * @hard_iface: hard interface to be removed
+ *
+ * Caller must hold the rtnl lock.
  */
 void batadv_hardif_disable_interface(struct batadv_hard_iface *hard_iface)
 {
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index b24ddaa9..655d2e2a 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -684,6 +684,8 @@ static void batadv_mcast_mla_list_free(struct hlist_head *mcast_list)
  * translation table except the ones listed in the given mcast_list.
  *
  * If mcast_list is NULL then all are retracted.
+ *
+ * Caller needs to hold bat_priv->mcast.mla_lock.
  */
 static void batadv_mcast_mla_tt_retract(struct batadv_priv *bat_priv,
 					struct hlist_head *mcast_list)
@@ -715,6 +717,8 @@ static void batadv_mcast_mla_tt_retract(struct batadv_priv *bat_priv,
  *
  * Adds multicast listener announcements from the given mcast_list to the
  * translation table if they have not been added yet.
+ *
+ * Caller needs to hold bat_priv->mcast.mla_lock.
  */
 static void batadv_mcast_mla_tt_add(struct batadv_priv *bat_priv,
 				    struct hlist_head *mcast_list)
@@ -762,6 +766,8 @@ static void batadv_mcast_mla_tt_add(struct batadv_priv *bat_priv,
  *
  * This is only interesting for nodes with a bridge on top of their
  * mesh interface.
+ *
+ * Caller needs to hold bat_priv->mcast.mla_lock.
  */
 static void
 batadv_mcast_querier_log(struct batadv_priv *bat_priv, char *str_proto,
@@ -809,6 +815,8 @@ batadv_mcast_querier_log(struct batadv_priv *bat_priv, char *str_proto,
  * removed from a mesh interface. And when a bridge is present, it further
  * outputs information about the querier state which is relevant for the
  * multicast flags this node is going to set.
+ *
+ * Caller needs to hold bat_priv->mcast.mla_lock.
  */
 static void
 batadv_mcast_bridge_log(struct batadv_priv *bat_priv,
@@ -841,6 +849,8 @@ batadv_mcast_bridge_log(struct batadv_priv *bat_priv,
  *
  * Whenever the multicast TVLV flags this node announces change, this function
  * should be used to notify userspace about the change.
+ *
+ * Caller needs to hold bat_priv->mcast.mla_lock.
  */
 static void batadv_mcast_flags_log(struct batadv_priv *bat_priv, u8 flags)
 	__must_hold(&bat_priv->mcast.mla_lock)
@@ -875,6 +885,8 @@ static void batadv_mcast_flags_log(struct batadv_priv *bat_priv, u8 flags)
  *
  * Updates the own multicast tvlv with our current multicast related settings,
  * capabilities and inabilities.
+ *
+ * Caller needs to hold bat_priv->mcast.mla_lock.
  */
 static void
 batadv_mcast_mla_flags_update(struct batadv_priv *bat_priv,
@@ -904,11 +916,6 @@ batadv_mcast_mla_flags_update(struct batadv_priv *bat_priv,
  *
  * Updates the own multicast listener announcements in the translation
  * table as well as the own, announced multicast tvlv container.
- *
- * Note that non-conflicting reads and writes to bat_priv->mcast.mla_list
- * in batadv_mcast_mla_tt_retract() and batadv_mcast_mla_tt_add() are
- * ensured by the non-parallel execution of the worker this function
- * belongs to.
  */
 static void __batadv_mcast_mla_update(struct batadv_priv *bat_priv)
 {
@@ -1850,6 +1857,8 @@ static void batadv_mcast_want_rtr6_update(struct batadv_priv *bat_priv,
  *
  * If the BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag of this originator, orig, has
  * toggled then this method updates the counter accordingly.
+ *
+ * Caller needs to hold orig->mcast_handler_lock.
  */
 static void batadv_mcast_have_mc_ptype_update(struct batadv_priv *bat_priv,
 					      struct batadv_orig_node *orig,
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index e9b62cf2..42076a13 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -146,6 +146,8 @@ static u32 batadv_tp_cwnd(u32 base, u32 increment, u32 min)
  * MSS every unique received ACK
  * 2) if the session is in Congestion Avoidance, the CWND has to be
  * increased by MSS * MSS / CWND for every unique received ACK
+ *
+ * Caller must hold tp_vars->cc_lock.
  */
 static void batadv_tp_update_cwnd(struct batadv_tp_sender *tp_vars, u32 mss)
 	__must_hold(&tp_vars->cc_lock)
@@ -174,6 +176,8 @@ static void batadv_tp_update_cwnd(struct batadv_tp_sender *tp_vars, u32 mss)
  * batadv_tp_update_rto() - calculate new retransmission timeout
  * @tp_vars: the private data of the current TP meter session
  * @new_rtt: new roundtrip time in msec
+ *
+ * Caller must hold tp_vars->cc_lock.
  */
 static void batadv_tp_update_rto(struct batadv_tp_sender *tp_vars,
 				 u32 new_rtt)
@@ -293,6 +297,8 @@ batadv_tp_list_find_sender(struct batadv_priv *bat_priv, const u8 *dst)
  * @bat_priv: the bat priv with all the mesh interface information
  * @dst: the other endpoint MAC address to look for
  *
+ * Caller must hold bat_priv->tp_list_lock.
+ *
  * Return: true if a matching session with @dst was found, false otherwise
  */
 static bool batadv_tp_list_active(struct batadv_priv *bat_priv, const u8 *dst)
@@ -682,6 +688,8 @@ enum batadv_tp_ack_reaction {
  * @recv_ack: received ACK seqno
  * @mss: maximum segment size for transmission
  *
+ * Caller must hold tp_vars->cc_lock.
+ *
  * Return: expected reaction to this ack
  */
 static enum batadv_tp_ack_reaction
@@ -1411,6 +1419,8 @@ static int batadv_tp_send_ack(struct batadv_priv *bat_priv, const u8 *dst,
  * packets are kept in this list so that they can be ACKed at once as soon as
  * all the previous packets have been received
  *
+ * Caller must hold tp_vars->ack_seqno_lock.
+ *
  * Return: true if the packet has been successfully processed, false otherwise
  */
 static bool batadv_tp_handle_out_of_order(struct batadv_tp_receiver *tp_vars,
@@ -1524,6 +1534,8 @@ static bool batadv_tp_handle_out_of_order(struct batadv_tp_receiver *tp_vars,
  * batadv_tp_ack_unordered() - update number received bytes in current stream
  *  without gaps
  * @tp_vars: the private data of the current TP meter session
+ *
+ * Caller must hold tp_vars->ack_seqno_lock.
  */
 static void batadv_tp_ack_unordered(struct batadv_tp_receiver *tp_vars)
 	__must_hold(&tp_vars->ack_seqno_lock)
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index a4642bfb..dc7b3679 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -2139,6 +2139,8 @@ u16 batadv_tt_local_remove(struct batadv_priv *bat_priv, const u8 *addr,
  * @head: pointer to the list containing the local tt entries
  * @timeout: parameter deciding whether a given tt local entry is considered
  *  inactive or not
+ *
+ * The caller must hold the hash bucket list_lock of @head.
  */
 static void batadv_tt_local_purge_list(struct batadv_priv *bat_priv,
 				       struct hlist_head *head,
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index a5cf4faf..15cffcaa 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -1278,7 +1278,7 @@ struct batadv_priv_mcast {
 	 * @mla_list: list of multicast addresses we are currently announcing
 	 *  via TT
 	 */
-	struct hlist_head mla_list; /* see __batadv_mcast_mla_update() */
+	struct hlist_head mla_list;
 
 	/**
 	 * @want_all_unsnoopables_list: a list of orig_nodes wanting all

-- 
2.47.3

