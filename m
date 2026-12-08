Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290CF606A31D
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=RLFUiPXa
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id B45B68329F
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:21:11 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750471;
 b=NYuFWJIsrzOvOsN65RNKAfIjefWqzh01Tu2pzWQnmJIVurDInnz+NWwFNKQwgSe7hRJX/
 IGx4ToczZfx11W1GzvqYovIwud9WEo+iurJN+FghwWdl0MVW0op7SQvVoVJsxdNaUlDrVWo
 S/pa4YBRvzpXFypCeXvW/NR8jaeqx/U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750471; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=BoJ9OpSQhp+LBECtUbZTxb1LKleIhlBBNEJOsNUGGXo=;
 b=3Xdlx73dDAX/jE/rMzX+Y0W5cJwk/Cv/q+bKVvUDpeHZqecCMw4+NB4Kbl+TMrJsdI0YZ
 4nWei8vHvli4xvm3FFgyyM2Wfczvct+XiqZPhwinIP7Kt6bnD/AP5u9a+ljOO5FE03M8xkB
 hDx2lB2IO0uOTXrMBznezd8Pwb3NTXc=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 6AD9C84A9E
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:17:56 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750276;
	b=KCZBYW2alHGOsDN0m7g9k9M36GsbqdphrGuMSrUR3AC+Y6263Zrg3EpITUmfa+Msi3GROb
	75+DgQbEH+achkEySLOcIgAkdku5lArK2OQKty7qCIJTpwNx0Of/GZM/+pHcLvv9BMFq/8
	56o4wh9dxKj4b4e/nVjoVfA5GCkrSS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BoJ9OpSQhp+LBECtUbZTxb1LKleIhlBBNEJOsNUGGXo=;
	b=r9oOVcInaT16WirYGkT090SVKfMLbNZYWb6rmmiYLaTQT3Mjf7/Ff8xSRRJSROBA+1yQ+7
	UcVh9qo5kNwq+Rao08dTXGsPKxqvEJvmH8g7VbY65b9b8iWQAXzS5u+mH8u3sTA9Km9ixG
	PE4uyi4FEwMot1c/WDqwJoajX+j1FG0=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=RLFUiPXa;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id B920F203B7;
	Tue, 08 Dec 2026 17:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750275;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BoJ9OpSQhp+LBECtUbZTxb1LKleIhlBBNEJOsNUGGXo=;
	b=RLFUiPXaDbjC78JOx3WBNUK7wM8OI1aXp6LfthLMRtOg9D+YBJ+eM5ME5sZITe+4CBZKAu
	31RdhY2eYeyOsOdF8aKtnuX1M5ZN0Ne2E2zqZMdgFEIdOQHWDzi8OVBNgePntCixvYnDGw
	A37fTcmhgYRwKCBE3wtDeDll3oKf8/E=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:25 +0100
Subject: [PATCH batadv v2 07/11] batman-adv: move locking requirements to
 Context section of kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-7-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=31153; i=sven@narfation.org;
 h=from:subject:message-id; bh=F3x1ozveFb+QpJFU8G2aOX29Gd6xGeVXRxPCYLXz/AQ=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1ks1Zykfyz74UN13/v4/vf/5v613dl+7rlPm330+M
 +N34qZNHaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJpO1k+Gf1LyJpCsd6nvWH
 VtZxH177dhXfL/sFK0IPaD848GPCSmZVhj98i2U8/oj9Vn2ZFuCcs8Ze6/5ih9ZzjqaREw4FfYh
 55MwAAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: D3Y4OXL45YB2YUMJCSGDGQGYPDH7NVDV
X-Message-ID-Hash: D3Y4OXL45YB2YUMJCSGDGQGYPDH7NVDV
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/D3Y4OXL45YB2YUMJCSGDGQGYPDH7NVDV/>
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

Documentation/doc-guide/kernel-doc.rst expects the locks which a function
needs, takes or releases and whether it can sleep in a "Context:" section.
The batman-adv kernel-doc blocks had this information as free text in the
description, with a different wording in nearly every file.

Move these notes to a Context section in front of the Return section and
use the same wording for the simple ones. The longer requirements of the
translation table helpers keep their text.

Five functions in hard-interface.c check the rtnl lock with ASSERT_RTNL()
without documenting it. Add the Context section for them, too.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c        |  6 ++--
 net/batman-adv/bat_v.c             |  4 +--
 net/batman-adv/bat_v_ogm.c         |  8 ++---
 net/batman-adv/fragmentation.c     |  7 +++--
 net/batman-adv/fragmentation.h     |  2 +-
 net/batman-adv/gateway_client.c    |  3 +-
 net/batman-adv/hard-interface.c    | 21 ++++++++++---
 net/batman-adv/multicast.c         | 28 ++++++++---------
 net/batman-adv/send.c              |  4 +--
 net/batman-adv/tp_meter.c          | 12 ++++----
 net/batman-adv/translation-table.c | 62 ++++++++++++++++++++------------------
 net/batman-adv/tvlv.c              |  9 ++----
 12 files changed, 89 insertions(+), 77 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 3a5440464da3..275f62413857 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -896,7 +896,7 @@ batadv_iv_ogm_slide_own_bcast_window(struct batadv_hard_iface *hard_iface)
  * batadv_iv_ogm_schedule_buff() - schedule submission of hardif ogm buffer
  * @hard_iface: interface whose ogm buffer should be transmitted
  *
- * Caller needs to hold the hard_iface->bat_iv.ogm_buff_mutex.
+ * Context: The caller must hold the hard_iface->bat_iv.ogm_buff_mutex.
  */
 static void batadv_iv_ogm_schedule_buff(struct batadv_hard_iface *hard_iface)
 	__must_hold(&hard_iface->bat_iv.ogm_buff_mutex)
@@ -2104,7 +2104,7 @@ batadv_iv_ogm_orig_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
  * @orig_node: Originator to dump
  * @sub_s: Number of sub entries to skip
  *
- * This function assumes the caller holds rcu_read_lock().
+ * Context: The caller must hold rcu_read_lock().
  *
  * Return: Error code, or %0 on success
  */
@@ -2333,7 +2333,7 @@ batadv_iv_ogm_neigh_dump_neigh(struct sk_buff *msg, u32 portid, u32 seq,
  * @hard_iface: Hard interface to dump the neighbours for
  * @idx_s: Number of entries to skip
  *
- * This function assumes the caller holds rcu_read_lock().
+ * Context: The caller must hold rcu_read_lock().
  *
  * Return: Error code, or %0 on success
  */
diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 480501e8df97..aeb2bf6ce416 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -204,7 +204,7 @@ batadv_v_neigh_dump_neigh(struct sk_buff *msg, u32 portid, u32 seq,
  * @hard_iface: The hard interface to be dumped
  * @idx_s: Entries to be skipped
  *
- * This function assumes the caller holds rcu_read_lock().
+ * Context: The caller must hold rcu_read_lock().
  *
  * Return: Error code, or %0 on success
  */
@@ -361,7 +361,7 @@ batadv_v_orig_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
  * @orig_node: Originator to dump
  * @sub_s: Number of sub entries to skip
  *
- * This function assumes the caller holds rcu_read_lock().
+ * Context: The caller must hold rcu_read_lock().
  *
  * Return: Error code, or %0 on success
  */
diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index d9e027fdae2f..5fed32b903d2 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -157,7 +157,7 @@ static unsigned int batadv_v_ogm_len(struct sk_buff *skb)
  * @skb: the OGM to check
  * @hard_iface: the interface to use to send the OGM
  *
- * Caller needs to hold the hard_iface->bat_v.aggr_list.lock.
+ * Context: The caller must hold the hard_iface->bat_v.aggr_list.lock.
  *
  * Return: %true, if the given OGMv2 packet still fits, %false otherwise.
  */
@@ -180,7 +180,7 @@ static bool batadv_v_ogm_queue_left(struct sk_buff *skb,
  *
  * Empties the OGMv2 aggregation queue and frees all the skbs it contains.
  *
- * Caller needs to hold the hard_iface->bat_v.aggr_list.lock.
+ * Context: The caller must hold the hard_iface->bat_v.aggr_list.lock.
  */
 static void batadv_v_ogm_aggr_list_free(struct batadv_hard_iface *hard_iface)
 	__must_hold(&hard_iface->bat_v.aggr_list.lock)
@@ -200,7 +200,7 @@ static void batadv_v_ogm_aggr_list_free(struct batadv_hard_iface *hard_iface)
  *
  * The aggregation queue is empty after this call.
  *
- * Caller needs to hold the hard_iface->bat_v.aggr_list.lock.
+ * Context: The caller must hold the hard_iface->bat_v.aggr_list.lock.
  */
 static void batadv_v_ogm_aggr_send(struct batadv_hard_iface *hard_iface)
 	__must_hold(&hard_iface->bat_v.aggr_list.lock)
@@ -271,7 +271,7 @@ static void batadv_v_ogm_queue_on_if(struct sk_buff *skb,
  * batadv_v_ogm_send_meshif() - broadcast the own OGM
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Caller needs to hold the bat_priv->bat_v.ogm_buff_mutex.
+ * Context: The caller must hold the bat_priv->bat_v.ogm_buff_mutex.
  */
 static void batadv_v_ogm_send_meshif(struct batadv_priv *bat_priv)
 	__must_hold(&bat_priv->bat_v.ogm_buff_mutex)
diff --git a/net/batman-adv/fragmentation.c b/net/batman-adv/fragmentation.c
index c54245b1fc53..e66415c19a1c 100644
--- a/net/batman-adv/fragmentation.c
+++ b/net/batman-adv/fragmentation.c
@@ -34,7 +34,10 @@
  * @head: head of chain with entries.
  * @dropped: whether the chain is cleared because all fragments are dropped
  *
- * Free fragments in the passed hlist. Should be called with appropriate lock.
+ * Free fragments in the passed hlist.
+ *
+ * Context: The caller must hold the lock which protects @head or otherwise
+ * have exclusive access to @head.
  */
 static void batadv_frag_clear_chain(struct hlist_head *head, bool dropped)
 {
@@ -100,7 +103,7 @@ static size_t batadv_frag_size_limit(void)
  * Make @chain ready for a fragment with sequence number @seqno. Delete existing
  * entries if they have an "old" sequence number.
  *
- * Caller must hold chain->lock.
+ * Context: The caller must hold chain->lock.
  *
  * Return: %true if @chain is empty and the caller can just insert the new
  * fragment without searching for the right position.
diff --git a/net/batman-adv/fragmentation.h b/net/batman-adv/fragmentation.h
index 8e9015acc2e3..9a5663d242c9 100644
--- a/net/batman-adv/fragmentation.h
+++ b/net/batman-adv/fragmentation.h
@@ -32,7 +32,7 @@ int batadv_frag_send_packet(struct sk_buff *skb,
  * batadv_frag_check_entry() - check if a list of fragments has timed out
  * @frags_entry: table entry to check
  *
- * Caller must hold frags_entry->lock.
+ * Context: The caller must hold frags_entry->lock.
  *
  * Return: %true if the frags entry has timed out, %false otherwise.
  */
diff --git a/net/batman-adv/gateway_client.c b/net/batman-adv/gateway_client.c
index 103b2e6e43ec..6a314ea0bede 100644
--- a/net/batman-adv/gateway_client.c
+++ b/net/batman-adv/gateway_client.c
@@ -329,8 +329,7 @@ void batadv_gw_check_election(struct batadv_priv *bat_priv,
  * @orig_node: originator announcing gateway capabilities
  * @gateway: announced bandwidth information
  *
- * Has to be called with the appropriate locks being acquired
- * (gw.list_lock).
+ * Context: The caller must hold bat_priv->gw.list_lock.
  */
 static void batadv_gw_node_add(struct batadv_priv *bat_priv,
 			       struct batadv_orig_node *orig_node,
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 5792871feb42..dcb3e19f8330 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -73,7 +73,7 @@ void batadv_hardif_release(struct kref *ref)
  * batadv_hardif_get_by_netdev() - Get hard interface object of a net_device
  * @net_dev: net_device to search for
  *
- * Caller must hold the rtnl lock.
+ * Context: The caller must hold the rtnl lock.
  *
  * Return: &struct batadv_hard_iface of @net_dev, %NULL on errors.
  * The returned object has an increased refcounter.
@@ -234,8 +234,9 @@ static bool batadv_is_valid_iface(const struct net_device *net_dev)
  *  interface on top of another 'real' interface
  * @netdev: the device to check
  *
- * Callers must hold the rtnl semaphore. You may want batadv_get_real_netdev()
- * instead of this.
+ * You may want batadv_get_real_netdev() instead of this.
+ *
+ * Context: The caller must hold the rtnl lock.
  *
  * Return: the 'real' net device or the original net device and %NULL in case
  *  of an error.
@@ -545,6 +546,8 @@ static void batadv_primary_if_update_addr(struct batadv_priv *bat_priv,
  * Replace the currently selected primary interface with @new_hard_iface,
  * invoke the algorithm-specific primary_set hook and update the originator
  * MAC address.
+ *
+ * Context: The caller must hold the rtnl lock.
  */
 static void batadv_primary_if_select(struct batadv_priv *bat_priv,
 				     struct batadv_hard_iface *new_hard_iface)
@@ -795,7 +798,7 @@ batadv_hardif_deactivate_interface(struct batadv_hard_iface *hard_iface)
  * @net_dev: netdev struct of the interface to add to mesh interface
  * @mesh_iface: netdev struct of the mesh interface
  *
- * Caller must hold the rtnl lock.
+ * Context: The caller must hold the rtnl lock.
  *
  * Return: %0 on success or negative error number in case of failure
  */
@@ -907,7 +910,7 @@ int batadv_hardif_enable_interface(struct net_device *net_dev,
  * batadv_hardif_disable_interface() - Remove hard interface from mesh interface
  * @hard_iface: hard interface to be removed
  *
- * Caller must hold the rtnl lock.
+ * Context: The caller must hold the rtnl lock.
  */
 void batadv_hardif_disable_interface(struct batadv_hard_iface *hard_iface)
 {
@@ -981,6 +984,8 @@ static int batadv_hard_if_event_meshif(unsigned long event,
  * @net_dev: net_device to add to batadv_wifi_net_devices
  * @wifi_flags: extracted &enum batadv_hard_iface_wifi_flags of a net_device
  *
+ * Context: The caller must hold the rtnl lock.
+ *
  * Return: %0 on success, negative value on error
  */
 static int
@@ -1015,6 +1020,8 @@ batadv_wifi_net_device_insert(struct net_device *net_dev, u32 wifi_flags)
 /**
  * batadv_wifi_net_device_remove() - remove information about wifi net_device
  * @device_state: wifi net_device state to remove from batadv_wifi_net_devices
+ *
+ * Context: The caller must hold the rtnl lock.
  */
 static void
 batadv_wifi_net_device_remove(struct batadv_wifi_net_device_state *device_state)
@@ -1035,6 +1042,8 @@ batadv_wifi_net_device_remove(struct batadv_wifi_net_device_state *device_state)
  * it could be identified as wifi device. If the net_device is no
  * longer a wifi device, it is automatically removed from
  * batadv_wifi_net_devices.
+ *
+ * Context: The caller must hold the rtnl lock.
  */
 static void
 batadv_wifi_net_device_update(struct net_device *net_dev)
@@ -1062,6 +1071,8 @@ batadv_wifi_net_device_update(struct net_device *net_dev)
 /**
  * batadv_wifi_net_device_unregister() - remove wifi state of net_device
  * @net_dev: net_device to remove from batadv_wifi_net_devices
+ *
+ * Context: The caller must hold the rtnl lock.
  */
 static void
 batadv_wifi_net_device_unregister(struct net_device *net_dev)
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index 650010cfa672..9d1f3cc55eae 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -105,7 +105,7 @@ batadv_mcast_get_bridge(struct net_device *mesh_iface)
  *
  * Checks the presence of an IPv4 multicast router on this node.
  *
- * Caller needs to hold rcu read lock.
+ * Context: The caller must hold rcu_read_lock().
  *
  * Return: %BATADV_NO_FLAGS if present, %BATADV_MCAST_WANT_NO_RTR4 otherwise.
  */
@@ -127,7 +127,7 @@ static u8 batadv_mcast_mla_rtr_flags_meshif_get_ipv4(struct net_device *dev)
  *
  * Checks the presence of an IPv6 multicast router on this node.
  *
- * Caller needs to hold rcu read lock.
+ * Context: The caller must hold rcu_read_lock().
  *
  * Return: %BATADV_NO_FLAGS if present, %BATADV_MCAST_WANT_NO_RTR6 otherwise.
  */
@@ -685,7 +685,7 @@ static void batadv_mcast_mla_list_free(struct hlist_head *mcast_list)
  *
  * If @mcast_list is %NULL then all are retracted.
  *
- * Caller needs to hold bat_priv->mcast.mla_lock.
+ * Context: The caller must hold bat_priv->mcast.mla_lock.
  */
 static void batadv_mcast_mla_tt_retract(struct batadv_priv *bat_priv,
 					struct hlist_head *mcast_list)
@@ -718,7 +718,7 @@ static void batadv_mcast_mla_tt_retract(struct batadv_priv *bat_priv,
  * Adds multicast listener announcements from the given @mcast_list to the
  * translation table if they have not been added yet.
  *
- * Caller needs to hold bat_priv->mcast.mla_lock.
+ * Context: The caller must hold bat_priv->mcast.mla_lock.
  */
 static void batadv_mcast_mla_tt_add(struct batadv_priv *bat_priv,
 				    struct hlist_head *mcast_list)
@@ -767,7 +767,7 @@ static void batadv_mcast_mla_tt_add(struct batadv_priv *bat_priv,
  * This is only interesting for nodes with a bridge on top of their
  * mesh interface.
  *
- * Caller needs to hold bat_priv->mcast.mla_lock.
+ * Context: The caller must hold bat_priv->mcast.mla_lock.
  */
 static void
 batadv_mcast_querier_log(struct batadv_priv *bat_priv, char *str_proto,
@@ -816,7 +816,7 @@ batadv_mcast_querier_log(struct batadv_priv *bat_priv, char *str_proto,
  * outputs information about the querier state which is relevant for the
  * multicast flags this node is going to set.
  *
- * Caller needs to hold bat_priv->mcast.mla_lock.
+ * Context: The caller must hold bat_priv->mcast.mla_lock.
  */
 static void
 batadv_mcast_bridge_log(struct batadv_priv *bat_priv,
@@ -850,7 +850,7 @@ batadv_mcast_bridge_log(struct batadv_priv *bat_priv,
  * Whenever the multicast TVLV flags this node announces change, this function
  * should be used to notify userspace about the change.
  *
- * Caller needs to hold bat_priv->mcast.mla_lock.
+ * Context: The caller must hold bat_priv->mcast.mla_lock.
  */
 static void batadv_mcast_flags_log(struct batadv_priv *bat_priv, u8 flags)
 	__must_hold(&bat_priv->mcast.mla_lock)
@@ -886,7 +886,7 @@ static void batadv_mcast_flags_log(struct batadv_priv *bat_priv, u8 flags)
  * Updates the own multicast tvlv with our current multicast related settings,
  * capabilities and inabilities.
  *
- * Caller needs to hold bat_priv->mcast.mla_lock.
+ * Context: The caller must hold bat_priv->mcast.mla_lock.
  */
 static void
 batadv_mcast_mla_flags_update(struct batadv_priv *bat_priv,
@@ -1630,7 +1630,7 @@ int batadv_mcast_forw_send(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * @orig, has toggled then this method updates the counter and the list
  * accordingly.
  *
- * Caller needs to hold orig->mcast_handler_lock.
+ * Context: The caller must hold orig->mcast_handler_lock.
  */
 static void batadv_mcast_want_unsnoop_update(struct batadv_priv *bat_priv,
 					     struct batadv_orig_node *orig,
@@ -1676,7 +1676,7 @@ static void batadv_mcast_want_unsnoop_update(struct batadv_priv *bat_priv,
  * If the %BATADV_MCAST_WANT_ALL_IPV4 flag of this originator, @orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
- * Caller needs to hold orig->mcast_handler_lock.
+ * Context: The caller must hold orig->mcast_handler_lock.
  */
 static void batadv_mcast_want_ipv4_update(struct batadv_priv *bat_priv,
 					  struct batadv_orig_node *orig,
@@ -1722,7 +1722,7 @@ static void batadv_mcast_want_ipv4_update(struct batadv_priv *bat_priv,
  * If the %BATADV_MCAST_WANT_ALL_IPV6 flag of this originator, @orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
- * Caller needs to hold orig->mcast_handler_lock.
+ * Context: The caller must hold orig->mcast_handler_lock.
  */
 static void batadv_mcast_want_ipv6_update(struct batadv_priv *bat_priv,
 					  struct batadv_orig_node *orig,
@@ -1768,7 +1768,7 @@ static void batadv_mcast_want_ipv6_update(struct batadv_priv *bat_priv,
  * If the %BATADV_MCAST_WANT_NO_RTR4 flag of this originator, @orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
- * Caller needs to hold orig->mcast_handler_lock.
+ * Context: The caller must hold orig->mcast_handler_lock.
  */
 static void batadv_mcast_want_rtr4_update(struct batadv_priv *bat_priv,
 					  struct batadv_orig_node *orig,
@@ -1814,7 +1814,7 @@ static void batadv_mcast_want_rtr4_update(struct batadv_priv *bat_priv,
  * If the %BATADV_MCAST_WANT_NO_RTR6 flag of this originator, @orig, has
  * toggled then this method updates the counter and the list accordingly.
  *
- * Caller needs to hold orig->mcast_handler_lock.
+ * Context: The caller must hold orig->mcast_handler_lock.
  */
 static void batadv_mcast_want_rtr6_update(struct batadv_priv *bat_priv,
 					  struct batadv_orig_node *orig,
@@ -1860,7 +1860,7 @@ static void batadv_mcast_want_rtr6_update(struct batadv_priv *bat_priv,
  * If the %BATADV_MCAST_HAVE_MC_PTYPE_CAPA flag of this originator, @orig, has
  * toggled then this method updates the counter accordingly.
  *
- * Caller needs to hold orig->mcast_handler_lock.
+ * Context: The caller must hold orig->mcast_handler_lock.
  */
 static void batadv_mcast_have_mc_ptype_update(struct batadv_priv *bat_priv,
 					      struct batadv_orig_node *orig,
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index c56b6ba93962..1953192ce0e2 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -639,7 +639,7 @@ batadv_forw_packet_list_steal(struct hlist_head *forw_list,
  * waits for any possibly running packet forwarding thread to finish and
  * finally, safely frees this forward packet.
  *
- * This function might sleep.
+ * Context: May sleep.
  */
 static void batadv_forw_packet_list_free(struct hlist_head *head)
 {
@@ -1096,7 +1096,7 @@ static void batadv_send_outstanding_bcast_packet(struct work_struct *work)
  * @hard_iface. If @hard_iface is %NULL, broadcast and OGMv1 packets on all hard
  * interfaces will be canceled and purged.
  *
- * This function might sleep.
+ * Context: May sleep.
  */
 void
 batadv_purge_outstanding_packets(struct batadv_priv *bat_priv,
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index a84490d721da..f5e77f083301 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -147,7 +147,7 @@ static u32 batadv_tp_cwnd(u32 base, u32 increment, u32 min)
  * 2) if the session is in Congestion Avoidance, the CWND has to be
  *    increased by MSS * MSS / CWND for every unique received ACK
  *
- * Caller must hold tp_vars->cc_lock.
+ * Context: The caller must hold tp_vars->cc_lock.
  */
 static void batadv_tp_update_cwnd(struct batadv_tp_sender *tp_vars, u32 mss)
 	__must_hold(&tp_vars->cc_lock)
@@ -177,7 +177,7 @@ static void batadv_tp_update_cwnd(struct batadv_tp_sender *tp_vars, u32 mss)
  * @tp_vars: the private data of the current TP meter session
  * @new_rtt: new roundtrip time in msec
  *
- * Caller must hold tp_vars->cc_lock.
+ * Context: The caller must hold tp_vars->cc_lock.
  */
 static void batadv_tp_update_rto(struct batadv_tp_sender *tp_vars,
 				 u32 new_rtt)
@@ -297,7 +297,7 @@ batadv_tp_list_find_sender(struct batadv_priv *bat_priv, const u8 *dst)
  * @bat_priv: the bat priv with all the mesh interface information
  * @dst: the other endpoint MAC address to look for
  *
- * Caller must hold bat_priv->tp_list_lock.
+ * Context: The caller must hold bat_priv->tp_list_lock.
  *
  * Return: %true if a matching session with @dst was found, %false otherwise
  */
@@ -688,7 +688,7 @@ enum batadv_tp_ack_reaction {
  * @recv_ack: received ACK seqno
  * @mss: maximum segment size for transmission
  *
- * Caller must hold tp_vars->cc_lock.
+ * Context: The caller must hold tp_vars->cc_lock.
  *
  * Return: expected reaction to this ack
  */
@@ -1419,7 +1419,7 @@ static int batadv_tp_send_ack(struct batadv_priv *bat_priv, const u8 *dst,
  * packets are kept in this list so that they can be ACKed at once as soon as
  * all the previous packets have been received
  *
- * Caller must hold tp_vars->ack_seqno_lock.
+ * Context: The caller must hold tp_vars->ack_seqno_lock.
  *
  * Return: %true if the packet has been successfully processed, %false otherwise
  */
@@ -1535,7 +1535,7 @@ static bool batadv_tp_handle_out_of_order(struct batadv_tp_receiver *tp_vars,
  *  without gaps
  * @tp_vars: the private data of the current TP meter session
  *
- * Caller must hold tp_vars->ack_seqno_lock.
+ * Context: The caller must hold tp_vars->ack_seqno_lock.
  */
 static void batadv_tp_ack_unordered(struct batadv_tp_receiver *tp_vars)
 	__must_hold(&tp_vars->ack_seqno_lock)
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 6ead48adb9a8..b0b802304b99 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -665,8 +665,8 @@ static u16 batadv_tt_flags_get(struct batadv_tt_common_entry *common)
  * batadv_tt_local_set_pending(). Its entry is marked as del_unqueued to get the
  * DEL requeued by batadv_tt_local_purge_list().
  *
- * The caller must hold the flags_lock of @common. The events of an entry are
- * then queued in the same order in which its flags were modified.
+ * Context: The caller must hold the flags_lock of @common. The events of an
+ * entry are then queued in the same order in which its flags were modified.
  *
  * Return: %true if the event was stored, %false if the memory for it could not
  * be allocated.
@@ -1069,9 +1069,9 @@ batadv_tt_local_refresh_needed(struct batadv_tt_local_entry *tt_local,
  * hashed entry is simply refreshed again when the next packet of the client is
  * received.
  *
- * The caller must hold the hash bucket list_lock of the entry and must have
- * checked that the entry is still part of the local table or is inserting it
- * under this list_lock.
+ * Context: The caller must hold the hash bucket list_lock of the entry and must
+ * have checked that the entry is still part of the local table or is inserting
+ * it under this list_lock.
  *
  * Return: %true if the entry was refreshed, %false if the required ADD event
  * could not be queued.
@@ -1832,9 +1832,10 @@ int batadv_tt_local_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * @tt_local: the local TT entry to remove
  * @message: message to append to the log on deletion
  *
- * The caller must hold the hash bucket list_lock and the flags_lock of the
- * entry. It must have checked that the entry is still part of the local table
- * and has to drop the reference of the hash after it released the flags_lock.
+ * Context: The caller must hold the hash bucket list_lock and the flags_lock of
+ * the entry. It must have checked that the entry is still part of the local
+ * table and has to drop the reference of the hash after it released the
+ * flags_lock.
  */
 static void batadv_tt_local_unhash(struct batadv_priv *bat_priv,
 				   struct batadv_tt_local_entry *tt_local,
@@ -1880,14 +1881,13 @@ static void batadv_tt_local_unhash(struct batadv_priv *bat_priv,
  * retry it. Such an entry is marked as del_unqueued instead. It stays in the
  * local table until batadv_tt_local_purge_list() was able to queue its DEL.
  *
- * The caller must hold the flags_lock of @tt_local_entry and must not have
- * released it since it checked that the entry has to be removed. Both the
- * queue-then-mark order and this single flags_lock section are required.
- *
- * The caller must also hold the hash bucket list_lock of @tt_local_entry and
- * must have ensured that the entry is still part of the local table. A DEL for
- * an entry which was already purged could otherwise cancel the ADD of a new
- * entry for the same client.
+ * Context: The caller must hold the flags_lock of @tt_local_entry and must not
+ * have released it since it checked that the entry has to be removed. Both the
+ * queue-then-mark order and this single flags_lock section are required. The
+ * caller must also hold the hash bucket list_lock of @tt_local_entry and must
+ * have ensured that the entry is still part of the local table. A DEL for an
+ * entry which was already purged could otherwise cancel the ADD of a new entry
+ * for the same client.
  */
 static void
 batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
@@ -2025,7 +2025,7 @@ u16 batadv_tt_local_remove(struct batadv_priv *bat_priv, const u8 *addr,
  * @timeout: parameter deciding whether a given tt local entry is considered
  *  inactive or not
  *
- * The caller must hold the hash bucket list_lock of @head.
+ * Context: The caller must hold the hash bucket list_lock of @head.
  */
 static void batadv_tt_local_purge_list(struct batadv_priv *bat_priv,
 				       struct hlist_head *head,
@@ -2593,7 +2593,8 @@ static bool batadv_tt_global_add(struct batadv_priv *bat_priv,
  * @bat_priv: the bat priv with all the mesh interface information
  * @tt_global_entry: global translation table entry to be analyzed
  *
- * This function assumes the caller holds rcu_read_lock().
+ * Context: The caller must hold rcu_read_lock().
+ *
  * Return: best originator list entry or %NULL on errors.
  * The returned object has no increased refcounter and is only valid inside
  * the RCU read-side critical section of the caller.
@@ -2707,7 +2708,7 @@ batadv_tt_global_dump_subentry(struct sk_buff *msg, u32 portid, u32 seq,
  * @common: tt local & tt global common data
  * @sub_s: Number of orig entries to skip
  *
- * This function assumes the caller holds rcu_read_lock().
+ * Context: The caller must hold rcu_read_lock().
  *
  * Return: Error code, or %0 on success
  */
@@ -2850,8 +2851,8 @@ int batadv_tt_global_dump(struct sk_buff *msg, struct netlink_callback *cb)
  * Remove an orig_entry from its list in the given @tt_global_entry and
  * free this @orig_entry afterwards.
  *
- * Caller must hold tt_global_entry->list_lock and ensure orig_entry->list is
- * part of a list.
+ * Context: The caller must hold tt_global_entry->list_lock and ensure
+ * orig_entry->list is part of a list.
  */
 static void
 _batadv_tt_global_del_orig_entry(struct batadv_tt_global_entry *tt_global_entry,
@@ -4651,8 +4652,9 @@ void batadv_tt_free(struct batadv_priv *bat_priv)
  * stay in the local table until batadv_tt_local_purge_list() was able to queue
  * it.
  *
- * The caller must hold the hash bucket list_lock and the flags_lock of the
- * entry. It must have checked that the entry is still part of the local table.
+ * Context: The caller must hold the hash bucket list_lock and the flags_lock of
+ * the entry. It must have checked that the entry is still part of the local
+ * table.
  *
  * Return: %true if the entry was unhashed and the caller has to drop the
  * reference of the hash after it released the flags_lock, %false otherwise.
@@ -4702,8 +4704,8 @@ batadv_tt_local_unhash_pending(struct batadv_priv *bat_priv,
  * ADD which is queued for a later ttvn. It is brought back into the
  * %BATADV_TT_CLIENT_NEW state.
  *
- * The caller must hold tt->commit_lock. It is the one which took @change from
- * the queued changes of the new ttvn.
+ * Context: The caller must hold tt->commit_lock. It is the one which took
+ * @change from the queued changes of the new ttvn.
  */
 static void
 batadv_tt_local_commit_change(struct batadv_priv *bat_priv,
@@ -4799,10 +4801,10 @@ batadv_tt_local_commit_change(struct batadv_priv *bat_priv,
  * queued is removed. An entry which still waits for its DEL
  * (&batadv_tt_local_entry.del_unqueued) stays in the local table.
  *
- * The caller must hold tt->commit_lock and has to commit the queued changes
- * right away. The DEL of each removed entry is still queued because no commit
- * could have taken it since the entry was marked. All removals are therefore
- * announced with the next ttvn.
+ * Context: The caller must hold tt->commit_lock and has to commit the queued
+ * changes right away. The DEL of each removed entry is still queued because no
+ * commit could have taken it since the entry was marked. All removals are
+ * therefore announced with the next ttvn.
  */
 static void batadv_tt_local_purge_pending_clients(struct batadv_priv *bat_priv)
 	__must_hold(&bat_priv->tt.commit_lock)
@@ -4854,7 +4856,7 @@ static void batadv_tt_local_purge_pending_clients(struct batadv_priv *bat_priv)
  *  which have been queued in the time since the last commit
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Caller must hold tt->commit_lock.
+ * Context: The caller must hold tt->commit_lock.
  */
 static void batadv_tt_local_commit_changes_nolock(struct batadv_priv *bat_priv)
 	__must_hold(&bat_priv->tt.commit_lock)
diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index 55224e95a5c2..c705cc155081 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -128,8 +128,7 @@ static void batadv_tvlv_container_put(struct batadv_tvlv_container *tvlv)
  * @type: tvlv container type to look for
  * @version: tvlv container version to look for
  *
- * Has to be called with the appropriate locks being acquired
- * (tvlv.container_list_lock).
+ * Context: The caller must hold bat_priv->tvlv.container_list_lock.
  *
  * Return: tvlv container if found or %NULL otherwise.
  * The returned object has an increased refcounter.
@@ -163,8 +162,7 @@ batadv_tvlv_container_get(struct batadv_priv *bat_priv, u8 type, u8 version)
  *  list entries
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * Has to be called with the appropriate locks being acquired
- * (tvlv.container_list_lock).
+ * Context: The caller must hold bat_priv->tvlv.container_list_lock.
  *
  * Return: size of all currently registered tvlv containers in bytes.
  */
@@ -190,8 +188,7 @@ static size_t batadv_tvlv_container_list_size(struct batadv_priv *bat_priv)
  * @bat_priv: the bat priv with all the mesh interface information
  * @tvlv: the to be removed tvlv container
  *
- * Has to be called with the appropriate locks being acquired
- * (tvlv.container_list_lock).
+ * Context: The caller must hold bat_priv->tvlv.container_list_lock.
  */
 static void batadv_tvlv_container_remove(struct batadv_priv *bat_priv,
 					 struct batadv_tvlv_container *tvlv)

-- 
2.47.3

