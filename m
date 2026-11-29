Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F125A606A31C
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 08:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=Kh5O4yAC
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 7FDF2844DF
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 09:06:03 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795939563;
 b=e7I2DV6r0sFoqGsExzwwfP2JM6+dThrn69M+1QrPpX+ACjGtrGmrOYYhV0+S9LSe04UHg
 clCbUkrdWVuwE/skJNgfcPer4xY/pDQv06BdQKFcuaXV4nIFXjvtl0XZRQII0eyl3MPMX8l
 jGEhVaKy3k+I4dLQyl2HNZ5gPfrg/gA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795939563; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=xZ4F/BcEeFw5l7qRAIEHNX3LDVKtezhbL3kpsjbd9Ng=;
 b=x0BipPyuAKHMq5feVLnb6pvR0MSG0Fzyz042dBJdi5Kya09DZJj0MHIOjqMrVDu3UOIYu
 L7IcEIvuSzLOrcArwxWJPx1dPy8UmIaEnmcA0uHY8zMn//I/pweVOQZ/FswwK5ZR6fZD2NW
 vd3oQt2D9bgjNlloS3XtXLtgj+qHAWk=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 39943811E3
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 09:05:45 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795939556;
	b=pm0sZ2RUVT6GJSNqTDcrQcvFJ/v3DYU6dz3LDVEK16XsSik6Cbe+k8w/6ugCKRywqwArDy
	XusPfKxOi3+YSs1q1VqKs2OtoajcNHoG9BNTNkNcJwWNPlbRt7EuugYHYZ1dYnlI/JPBV/
	/nxH09xVq3kmtNFAJLYvC9YNAowrO10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795939556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=xZ4F/BcEeFw5l7qRAIEHNX3LDVKtezhbL3kpsjbd9Ng=;
	b=XzjTx0ECynkqbtzXA35kglYk+/buGgAKpv35KD3z6X87tzAq2elydGLJGZqHW1moy60yAt
	t1m5baA57Y1wQuQXvcJszMuG4pjlI5evYkKgy0Bk673snrm33CgeXgHenj5/fmiO5RDKRR
	f60MY7D+X0ih7D+/ZahAxRhvuLK7gQg=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=Kh5O4yAC;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 079611FEC4;
	Sun, 29 Nov 2026 08:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795939544;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xZ4F/BcEeFw5l7qRAIEHNX3LDVKtezhbL3kpsjbd9Ng=;
	b=Kh5O4yACHUtoztiZpRkX5xMEY1WlSJr1+i6bW7mo/eC/N5sD/WiWfWTLaKEmOWBITLc7SZ
	AW2oiVciAcWNqicVtwrBPbDkOdwMhkuiyjVDzSM7eheucvm2Q/bDJ7QkrmzIrp5iSzfuFo
	bUeWAd27kzdvPnw4e1auMH/yTBPAs+A=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 29 Nov 2026 09:05:40 +0100
Subject: [PATCH RFC batadv] batman-adv: bat_v: remove dead route check for
 OGM2 sender
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261129-bat-v-ogm-route-update-dead-check-v1-1-5d7f2ec6d327@narfation.org>
X-B4-Tracking: v=1; b=H4sIANPcC2sC/yWNzQqDMBCEX0X23IUkiK29FvoAXksPcbNqWmokf
 wjiuze2p+GbgW82COwtB7hWG3jONlg3F5CnCmjS88hoTWFQQjVSqhZ7HTGjGz/oXYqMaTG6hGF
 tkCamN4ozkagvLdVqgOJZPA92/X08oLvfjq5YtMnw/M8h9S+mePzAvn8BVQ1u/JQAAAA=
X-Change-ID: 20261129-bat-v-ogm-route-update-dead-check-07cc0489c42f
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8618; i=sven@narfation.org;
 h=from:subject:message-id; bh=+n3sqxyVCqJaH84Q90AEtjfXJWp9pXkmBVXTRZvtG1M=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNncd66etGAzXVhfp/H2FYfT8ctFIufcntz7aPVA/bJki
 80fn1THjlIWBjEuBlkxRZY9V/LPb2Z/K/952sejMHNYmUCGMHBxCsBEJP4w/LOKkTqwKFGH70rl
 ljccfsIS7QmmViUlE+ZNTl17K9GhcAfD/xrRg6Xv2JLumDqoyFzW6NRaeVBpr9taJ83OLt9Nx+f
 fYwYA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 5D3WYIG5H6B7FN55HGBZDVGX3XCPJAEG
X-Message-ID-Hash: 5D3WYIG5H6B7FN55HGBZDVGX3XCPJAEG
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/5D3WYIG5H6B7FN55HGBZDVGX3XCPJAEG/>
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

batadv_v_ogm_route_update() wants to drop an OGM2 which was forwarded by a
neighbor we do not route towards:

  router = batadv_orig_router_get(orig_node, if_outgoing);
  if (router && router->orig_node != orig_node && !orig_neigh_router)

The router of an originator is always taken from the neigh_list of the same
originator. And the orig_node back pointer of such a neigh_node is the
originator which owns the list. The comparison can never be "not equal".
The check never dropped a packet since B.A.T.M.A.N. V exists.

The check is also not needed. batadv_v_ogm_process() already drops the OGM2
when no ELP neighbor is known for the sender. The link throughput comes
from this ELP neighbor. No data of the originator of the sender is used.

Activating it in the B.A.T.M.A.N. IV form would even break setups with
multiple interfaces. The originator of the sender is searched via the
ethernet source address. But an OGM2 always carries the primary address as
originator, also when it is sent on a secondary interface. There is never a
route towards the address of a secondary interface. All OGM2s received from
it would be dropped.

Remove the check and everything which only existed for it.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_v_ogm.c  | 57 ++++++++-------------------------------------
 net/batman-adv/originator.c |  4 ----
 net/batman-adv/types.h      | 10 --------
 3 files changed, 10 insertions(+), 61 deletions(-)

diff --git a/net/batman-adv/bat_v_ogm.c b/net/batman-adv/bat_v_ogm.c
index 108bb144..e3d7efb6 100644
--- a/net/batman-adv/bat_v_ogm.c
+++ b/net/batman-adv/bat_v_ogm.c
@@ -694,56 +694,29 @@ static int batadv_v_ogm_metric_update(struct batadv_priv *bat_priv,
 /**
  * batadv_v_ogm_route_update() - update routes based on OGM
  * @bat_priv: the bat priv with all the mesh interface information
- * @ethhdr: the Ethernet header of the OGM2
  * @ogm2: OGM2 structure
  * @orig_node: Originator structure for which the OGM has been received
  * @neigh_node: the neigh_node through which the OGM has been received
  * @if_incoming: the interface where this packet was received
  * @if_outgoing: the interface for which the packet should be considered
- *
- * Return: true if the packet should be forwarded, false otherwise
  */
-static bool batadv_v_ogm_route_update(struct batadv_priv *bat_priv,
-				      const struct ethhdr *ethhdr,
+static void batadv_v_ogm_route_update(struct batadv_priv *bat_priv,
 				      const struct batadv_ogm2_packet *ogm2,
 				      struct batadv_orig_node *orig_node,
 				      struct batadv_neigh_node *neigh_node,
 				      struct batadv_hard_iface *if_incoming,
 				      struct batadv_hard_iface *if_outgoing)
 {
-	struct batadv_neigh_node *orig_neigh_router = NULL;
 	struct batadv_neigh_ifinfo *router_ifinfo = NULL;
 	struct batadv_neigh_ifinfo *neigh_ifinfo = NULL;
-	struct batadv_orig_node *orig_neigh_node;
-	struct batadv_neigh_node *router = NULL;
+	struct batadv_neigh_node *router;
 	u32 router_throughput;
 	u32 router_last_seqno;
 	u32 neigh_throughput;
 	u32 neigh_last_seqno;
-	bool forward = false;
 	s32 neigh_seq_diff;
 
-	orig_neigh_node = batadv_v_ogm_orig_get(bat_priv, ethhdr->h_source);
-	if (!orig_neigh_node)
-		goto out;
-
-	orig_neigh_router = batadv_orig_router_get(orig_neigh_node,
-						   if_outgoing);
-
-	/* drop packet if sender is not a direct neighbor and if we
-	 * don't route towards it
-	 */
 	router = batadv_orig_router_get(orig_node, if_outgoing);
-	if (router && ACCESS_PRIVATE(router, orig_node_id) != orig_node && !orig_neigh_router) {
-		batadv_dbg(BATADV_DBG_BATMAN, bat_priv,
-			   "Drop packet: OGM via unknown neighbor!\n");
-		goto out;
-	}
-
-	/* Mark the OGM to be considered for forwarding, and update routes
-	 * if needed.
-	 */
-	forward = true;
 
 	batadv_dbg(BATADV_DBG_BATMAN, bat_priv,
 		   "Searching and updating originator entry of received packet\n");
@@ -780,18 +753,13 @@ static bool batadv_v_ogm_route_update(struct batadv_priv *bat_priv,
 	batadv_update_route(bat_priv, orig_node, if_outgoing, neigh_node);
 out:
 	batadv_neigh_node_put(router);
-	batadv_neigh_node_put(orig_neigh_router);
-	batadv_orig_node_put(orig_neigh_node);
 	batadv_neigh_ifinfo_put(router_ifinfo);
 	batadv_neigh_ifinfo_put(neigh_ifinfo);
-
-	return forward;
 }
 
 /**
  * batadv_v_ogm_process_per_outif() - process a batman v OGM for an outgoing if
  * @bat_priv: the bat priv with all the mesh interface information
- * @ethhdr: the Ethernet header of the OGM2
  * @ogm2: OGM2 structure
  * @orig_node: Originator structure for which the OGM has been received
  * @neigh_node: the neigh_node through which the OGM has been received
@@ -800,7 +768,6 @@ static bool batadv_v_ogm_route_update(struct batadv_priv *bat_priv,
  */
 static void
 batadv_v_ogm_process_per_outif(struct batadv_priv *bat_priv,
-			       const struct ethhdr *ethhdr,
 			       const struct batadv_ogm2_packet *ogm2,
 			       struct batadv_orig_node *orig_node,
 			       struct batadv_neigh_node *neigh_node,
@@ -808,7 +775,6 @@ batadv_v_ogm_process_per_outif(struct batadv_priv *bat_priv,
 			       struct batadv_hard_iface *if_outgoing)
 {
 	int seqno_age;
-	bool forward;
 
 	/* first, update the metric with according sanity checks */
 	seqno_age = batadv_v_ogm_metric_update(bat_priv, ogm2, orig_node,
@@ -827,14 +793,11 @@ batadv_v_ogm_process_per_outif(struct batadv_priv *bat_priv,
 					       ntohs(ogm2->tvlv_len));
 
 	/* if the metric update went through, update routes if needed */
-	forward = batadv_v_ogm_route_update(bat_priv, ethhdr, ogm2, orig_node,
-					    neigh_node, if_incoming,
-					    if_outgoing);
+	batadv_v_ogm_route_update(bat_priv, ogm2, orig_node, neigh_node,
+				  if_incoming, if_outgoing);
 
-	/* if the routes have been processed correctly, check and forward */
-	if (forward)
-		batadv_v_ogm_forward(bat_priv, ogm2, orig_node, neigh_node,
-				     if_incoming, if_outgoing);
+	batadv_v_ogm_forward(bat_priv, ogm2, orig_node, neigh_node,
+			     if_incoming, if_outgoing);
 }
 
 /**
@@ -948,7 +911,7 @@ static void batadv_v_ogm_process(const struct sk_buff *skb, int ogm_offset,
 	path_throughput = min_t(u32, link_throughput, ogm_throughput);
 	ogm_packet->throughput = htonl(path_throughput);
 
-	batadv_v_ogm_process_per_outif(bat_priv, ethhdr, ogm_packet, orig_node,
+	batadv_v_ogm_process_per_outif(bat_priv, ogm_packet, orig_node,
 				       neigh_node, if_incoming,
 				       BATADV_IF_DEFAULT);
 
@@ -989,9 +952,9 @@ static void batadv_v_ogm_process(const struct sk_buff *skb, int ogm_offset,
 			continue;
 		}
 
-		batadv_v_ogm_process_per_outif(bat_priv, ethhdr, ogm_packet,
-					       orig_node, neigh_node,
-					       if_incoming, hard_iface);
+		batadv_v_ogm_process_per_outif(bat_priv, ogm_packet, orig_node,
+					       neigh_node, if_incoming,
+					       hard_iface);
 
 		batadv_hardif_put(hard_iface);
 	}
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index 25a3f78a..92b1397e 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -710,10 +710,6 @@ batadv_neigh_node_create(struct batadv_orig_node *orig_node,
 	neigh_node->if_incoming = hard_iface;
 	WRITE_ONCE(neigh_node->last_seen, jiffies);
 
-#ifdef CONFIG_BATMAN_ADV_BATMAN_V
-	ACCESS_PRIVATE(neigh_node, orig_node_id) = orig_node;
-#endif
-
 	/* increment unique neighbor refcount */
 	kref_get(&hardif_neigh->refcount);
 	neigh_node->hardif_neigh = hardif_neigh;
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index 0a2db658..0210962e 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -667,16 +667,6 @@ struct batadv_neigh_node {
 	/** @list: list node for &batadv_orig_node.neigh_list */
 	struct hlist_node list;
 
-#ifdef CONFIG_BATMAN_ADV_BATMAN_V
-	/**
-	 * @orig_node_id: pointer to corresponding orig_node. It must only be used
-	 * to identify the node but must NEVER be dereferenced. The reference counter
-	 * was not increased when this was assigned because it would otherwise create
-	 * a reference cycle.
-	 */
-	struct batadv_orig_node *__private orig_node_id;
-#endif
-
 	/** @addr: the MAC address of the neighboring interface */
 	u8 addr[ETH_ALEN] __aligned(2);
 

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261129-bat-v-ogm-route-update-dead-check-07cc0489c42f

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

