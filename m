Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F951606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 14:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=2RYHJgjD
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id A99D781C70
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 15:37:56 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795876676;
 b=W2x07iLxqZ3W+HMNwW88yXjZWnZXqH03Dv/AVCk53qd4Tkc1Jaf8lWY9P3JpXdcyZ0nhs
 DyKwb4XwSjIIYw6aNViVtGVUd7EhEJJtNsiw+BdDyXTL2U+4TO82nmGGuamqZk8JrMfpZDY
 m8agsHRi9/KzEg//+hJCvLLgDaLIfjc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795876676; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=2tMfUlGhH+z0GVu/Hmp7i5bTt4GUpwxrVyujup6osJw=;
 b=Kz9C7dBdtgilbQOvnTEjA2BVJSIz+JFGrhEooHqsRsIt3ZopGq1TVSW1UxJNUSCzX76uV
 aVubjkxdhsiXdfkD5Vrj3xA/O91zSTat2N+Ol0BMBRyUcwbKVhyHAkmxYmg2OZo3w6OoTct
 CS1OBsl9RZH2z2w5esO9Cf+8Ciixi9c=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 8F18F844DB
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 15:33:14 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795876404;
	b=NF6htqEnAm25m31zURq5VwP1MZP8hdEGfHJ/cTXAFDuBdKnDaC+ds8fXT0+meug4f76zaH
	LzX0BH9UfwWaUCimQmm8bfNIb1lr/J9zVWmsXQffkOUCQoVw0qwd+QdnD/wacZyDr2iQGD
	J5M6aNgBuvM7wpXl0ePkruG9OiEiwFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795876404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2tMfUlGhH+z0GVu/Hmp7i5bTt4GUpwxrVyujup6osJw=;
	b=QeltGBRR1Nvqqzupi68b9ICOQoLsLVLs0xrprGRsVsEFVDOo8d98TS0YYLfZzcSU0qo+wC
	964w9OUO2OPByI2CyTPeFdtnHpYk949gCyLu9ScJGmBCAEikTUbGScq6zbwA70GOnSWSnB
	QcR7Ej2HBwhV07p8QFqTi33tT+y5Ado=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=2RYHJgjD;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 163BF205CC;
	Sat, 28 Nov 2026 14:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795876394;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2tMfUlGhH+z0GVu/Hmp7i5bTt4GUpwxrVyujup6osJw=;
	b=2RYHJgjDAvpQ72v0ynC4uYod0TqG957E2edAVfrJqUcOO5qBanAVzc8X6jGymaY7+AvPzo
	4y0hRoS/BHyaTN5nY1NfnjAyfQJUeBG7LiTsmaoyFrWHrlwmUOEOpeM5im9W3O9lt+zexC
	9qwbKH6gssY+c/2TNGDyoBrxoyYJT2I=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 15:32:43 +0100
Subject: [PATCH batadv 8/9] batman-adv: document skb ownership in
 kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kdoc-further-cleanups-v1-8-625367a19853@narfation.org>
References: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
In-Reply-To: <20261128-kdoc-further-cleanups-v1-0-625367a19853@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3717; i=sven@narfation.org;
 h=from:subject:message-id; bh=aQehB3jF5BAotzTS8Hbfi+Kk7O96pcehVeYAG4fkvrw=;
 b=kA0DAAoWTQ93K9MU9csByyZiAGsK5gbIy7TLAXBhrLWqxJnVcAydNlUCetfvqbL2oepq2rSMd
 4h1BAAWCgAdFiEEvNRvz7MH7R/zlvHFTQ93K9MU9csFAmsK5gYACgkQTQ93K9MU9csxagEA48Wq
 lFmfMilzzMLMMRiVBF6R1EbCJaGKBo01NFEqVFQA/jX+3DcozF6CEZXohVx9jieotu6KwEd8edH
 IUBI48ScG
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: ERVM4P6QV3XZVNVFVHDYH2ZOKV7DUUDN
X-Message-ID-Hash: ERVM4P6QV3XZVNVFVHDYH2ZOKV7DUUDN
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/ERVM4P6QV3XZVNVFVHDYH2ZOKV7DUUDN/>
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

The kernel-doc of some functions doesn't say whether the skb is consumed.
Add this information.

Also mention that batadv_mcast_netlink_get_primary() returns the primary
interface with an increased refcounter.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/fragmentation.c | 2 ++
 net/batman-adv/multicast.c     | 3 +++
 net/batman-adv/send.c          | 2 ++
 net/batman-adv/send.h          | 4 ++++
 net/batman-adv/tp_meter.c      | 2 ++
 5 files changed, 13 insertions(+)

diff --git a/net/batman-adv/fragmentation.c b/net/batman-adv/fragmentation.c
index 9a529694..b39e06fc 100644
--- a/net/batman-adv/fragmentation.c
+++ b/net/batman-adv/fragmentation.c
@@ -512,6 +512,8 @@ batadv_frag_create(struct net_device *net_dev, struct sk_buff *skb,
  * @orig_node: final destination of the created fragments
  * @neigh_node: next-hop of the created fragments
  *
+ * The skb is always consumed by this function.
+ *
  * Return: the netdev tx status or a negative errno code on a failure
  */
 int batadv_frag_send_packet(struct sk_buff *skb,
diff --git a/net/batman-adv/multicast.c b/net/batman-adv/multicast.c
index 147bb39b..b24ddaa9 100644
--- a/net/batman-adv/multicast.c
+++ b/net/batman-adv/multicast.c
@@ -2125,6 +2125,9 @@ __batadv_mcast_flags_dump(struct sk_buff *msg, u32 portid,
  * @cb: netlink callback structure
  * @primary_if: the primary interface pointer to return the result in
  *
+ * On success, the interface stored in @primary_if has an increased
+ * refcounter.
+ *
  * Return: 0 or error code.
  */
 static int
diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 84fac90d..821680c0 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -966,6 +966,8 @@ static int __batadv_forw_bcast_packet(struct batadv_priv *bat_priv,
  * after that. Furthermore, queues additional retransmissions on wireless
  * interfaces.
  *
+ * The skb is not consumed by this function.
+ *
  * Return: NETDEV_TX_OK on success and NETDEV_TX_BUSY on errors.
  */
 int batadv_forw_bcast_packet(struct batadv_priv *bat_priv,
diff --git a/net/batman-adv/send.h b/net/batman-adv/send.h
index ebf57751..d789166a 100644
--- a/net/batman-adv/send.h
+++ b/net/batman-adv/send.h
@@ -77,6 +77,8 @@ int batadv_send_skb_via_gw(struct batadv_priv *bat_priv, struct sk_buff *skb,
  * header via the translation table. Wrap the given skb into a batman-adv
  * unicast header. Then send this frame to the according destination node.
  *
+ * The skb is always consumed by this function.
+ *
  * Return: NET_XMIT_DROP in case of error or NET_XMIT_SUCCESS otherwise.
  */
 static inline int batadv_send_skb_via_tt(struct batadv_priv *bat_priv,
@@ -100,6 +102,8 @@ static inline int batadv_send_skb_via_tt(struct batadv_priv *bat_priv,
  * unicast-4addr header. Then send this frame to the according destination
  * node.
  *
+ * The skb is always consumed by this function.
+ *
  * Return: NET_XMIT_DROP in case of error or NET_XMIT_SUCCESS otherwise.
  */
 static inline int batadv_send_skb_via_tt_4addr(struct batadv_priv *bat_priv,
diff --git a/net/batman-adv/tp_meter.c b/net/batman-adv/tp_meter.c
index a18d1173..e9b62cf2 100644
--- a/net/batman-adv/tp_meter.c
+++ b/net/batman-adv/tp_meter.c
@@ -1708,6 +1708,8 @@ static void batadv_tp_recv_msg(struct batadv_priv *bat_priv,
  * batadv_tp_meter_recv() - main TP Meter receiving function
  * @bat_priv: the bat priv with all the mesh interface information
  * @skb: the buffer containing the received packet
+ *
+ * The skb is always consumed.
  */
 void batadv_tp_meter_recv(struct batadv_priv *bat_priv, struct sk_buff *skb)
 {

-- 
2.47.3

