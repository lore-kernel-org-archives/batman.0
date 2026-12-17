Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF40606A31D
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 12:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=eawls6Dh
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id C677780F8E
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 13:20:34 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797510034;
 b=ixLwJz7UmzMQwNE2Sy5pKIpPajWxeISkqiAU3Hyiv4DuZc3gg3cnpkRdmezeWJw1IUTlD
 sua4BfvB+XwDEQHkHTej7s7h6mvnB8w5uVFrVBOOzkNNKYzG9IsFhbrkj1h31p+iEvugNx6
 8yYDrL/mtsYOzEy8WECL8i+siyjenOE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797510034; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=/EbfZMEHtiktXKErt/rZqkb9+7ImkbPYOGXkHwU3W2s=;
 b=NRbaf1Eb2q6FtpPyA71+2M5nrksnspM+R6L2ESE/QIR6uomKrx+MZrOTaMLrGp6nF9qIC
 SiaOBrhBrsRJGL41Q1M0VX2E6pWPv9zVG6qVCRLuYF+67xim3OUO82OT1Lb844Yzu9sHLFa
 Ozw/S7HOswUnDvER1hnIQYTigAa2LNM=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 5D32A80CA1
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 13:19:38 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797509989;
	b=MN7YhP77vcdWt8gueEBAGJm8l0Ml6SU+/WJbfQYbm7HozYBYfEJ6GOkjRHld47vT8w34AR
	zfbshucS1hq6jqTYGy/xLNZVldxHuavXLE1ZbncryUcFducVqQDWFVJLik86E1qRV3k7Bs
	Bnm9bP5WWEydM+m+v71qq1lDpk+iWWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797509989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/EbfZMEHtiktXKErt/rZqkb9+7ImkbPYOGXkHwU3W2s=;
	b=4HcqCcKJRHcpek7O/BFQoEZUq/b2TmCySaklBh+VlaJeqyiLXQEIA1a/pm/2EnJOco/4Js
	7qVx0HHCdeLjlFRKipLe0IbUjI63IyrE56CI51LHRqsb2VMpjdNp2s1DbiOvX5Rj46F+/K
	FswUCxB0MHwR1EKGpfoRwaqQeEHup1c=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=eawls6Dh;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 243BB21DB2;
	Thu, 17 Dec 2026 12:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797509978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/EbfZMEHtiktXKErt/rZqkb9+7ImkbPYOGXkHwU3W2s=;
	b=eawls6Dh0Oyxy3MRJKMxUjs7rjoTAhCxOB+00nXlJ1ujFb4zRpz/KTmuMxP5XhxaUF6sc+
	aDkzRdAkJXKm6lh1Ihi5uBTqX1qEmuaj/a9N/2hamWAS0P+1SSRXGmOZIAyUpsEgDZxEHz
	IAaoQTTckQ2dWYUhXOR3BfJ3L84FwAg=
From: Sven Eckelmann <sven@narfation.org>
Date: Thu, 17 Dec 2026 13:19:31 +0100
Subject: [PATCH batadv v2 1/6] batman-adv: tt: avoid OGMs larger than the
 hard interface MTU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261217-tt-fallback-overfull-tvlv-v2-1-dc0e7e9f1e51@narfation.org>
References: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
In-Reply-To: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5586; i=sven@narfation.org;
 h=from:subject:message-id; bh=tRJJpmodooC93Q8ZAbzr5SH8tYtcwKBKkMfxYA2Ujo8=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnKl0MEDq3L/XzYY8WJOvFpu/80ZepemxGbtH3pXsWn/
 l1Zr6uMO0pZGMS4GGTFFFn2XMk/v5n9rfznaR+PwsxhZQIZwsDFKQATKfrGyHA7SVg0o9fZOv/d
 ul6GA3LS0bcS1v5Y4GZQNEGy6a+X1yaGX8xsPb843VUWnNxzNHNZWZHMycX7rHMtJxezpflFyby
 /yAcA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: YPSKNYZBMZS45UU2ZMQBPARPLFIZONHN
X-Message-ID-Hash: YPSKNYZBMZS45UU2ZMQBPARPLFIZONHN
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/YPSKNYZBMZS45UU2ZMQBPARPLFIZONHN/>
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

OGMs are never fragmented. They must fit in a single frame on each active
hard interface.

batadv_tt_tvlv_container_update() limits the TT changes to the MTU of the
mesh interface. The same changes are put in the OGM and kept for TT
responses. This doesn't limit the OGM:

- With fragmentation enabled, the mesh MTU is based on the fragmented
  packet size. It is 1500 by default, even on top of a hard interface with
  a 1500 MTU.
- The OGM header, the TVLV headers, the TT data header, the VLAN headers
  and the other OGM TVLV containers are not counted.

The OGM can therefore exceed the MTU of the hard interfaces:

 batadv_tt_tvlv_container_update()
 |-125 changes (1500 bytes) pass the mesh MTU check
 \-TT container with all changes is registered

 batadv_tvlv_container_ogm_append()
   OGM header + all TVLV containers > hard interface MTU
   OGM cannot be transmitted

Store the smallest MTU of the active hard interfaces. Leave the changes out
of the TT container when they don't fit in an OGM of this size. The other
nodes then request them and get them from the kept changeset in a TT
response, which can be fragmented. The maximum size of the GW, DAT and
MCAST containers is always kept free. They can be registered at any time,
also while the TT container with the changes is still announced. DAT and
MCAST are only counted when they are built.

This doesn't help when the VLAN headers alone don't fit in an OGM.

Fixes: e1bf0c14096f ("batman-adv: tvlv - convert tt data sent within OGMs")
Fixes: 7ea7b4a14275 ("batman-adv: make the TT CRC logic VLAN specific")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ca3ee971-2b2a-44c6-baca-30b9d85f1424
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/hard-interface.c    |  2 ++
 net/batman-adv/mesh-interface.c    |  1 +
 net/batman-adv/translation-table.c | 38 ++++++++++++++++++++++++++++++++++++++
 net/batman-adv/types.h             |  6 ++++++
 4 files changed, 47 insertions(+)

diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index e98ba020..5bf10765 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -676,6 +676,8 @@ int batadv_hardif_min_mtu(struct net_device *mesh_iface)
 	}
 	rcu_read_unlock();
 
+	WRITE_ONCE(bat_priv->ogm_size_max, min_mtu);
+
 	if (READ_ONCE(bat_priv->fragmentation) == 0)
 		goto out;
 
diff --git a/net/batman-adv/mesh-interface.c b/net/batman-adv/mesh-interface.c
index 4e41ad32..113ce790 100644
--- a/net/batman-adv/mesh-interface.c
+++ b/net/batman-adv/mesh-interface.c
@@ -860,6 +860,7 @@ static int batadv_meshif_init_late(struct net_device *dev)
 #endif
 	WRITE_ONCE(bat_priv->fragmentation, 1);
 	WRITE_ONCE(bat_priv->packet_size_max, BATADV_MAX_MTU);
+	WRITE_ONCE(bat_priv->ogm_size_max, ETH_MAX_MTU);
 	atomic_set(&bat_priv->bcast_queue_left, BATADV_BCAST_QUEUE_LEN);
 	atomic_set(&bat_priv->batman_queue_left, BATADV_BATMAN_QUEUE_LEN);
 
diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 7da466f5..dcc7495d 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1608,6 +1608,39 @@ batadv_tt_prepare_tvlv_local_data(struct batadv_priv *bat_priv,
 	return tvlv_len;
 }
 
+/**
+ * batadv_tt_ogm_tvlv_max() - get the maximum size of the TT TVLV in an OGM
+ * @bat_priv: the bat priv with all the mesh interface information
+ *
+ * The TT TVLV has to fit in an OGM next to the other OGM TVLV containers. These
+ * can be registered at any time when their feature is built. Their maximum size
+ * is therefore always kept free.
+ *
+ * Return: maximum size of the TT TVLV in an OGM
+ */
+static int batadv_tt_ogm_tvlv_max(struct batadv_priv *bat_priv)
+{
+	int tvlv_max = READ_ONCE(bat_priv->ogm_size_max);
+
+	tvlv_max -= max(sizeof(struct batadv_ogm_packet),
+			sizeof(struct batadv_ogm2_packet));
+	tvlv_max = min_t(int, tvlv_max, U16_MAX);
+
+	/* TVLV headers of TT and GW */
+	tvlv_max -= 2 * sizeof(struct batadv_tvlv_hdr);
+	tvlv_max -= sizeof(struct batadv_tvlv_gateway_data);
+
+	if (IS_ENABLED(CONFIG_BATMAN_ADV_DAT))
+		tvlv_max -= sizeof(struct batadv_tvlv_hdr);
+
+	if (IS_ENABLED(CONFIG_BATMAN_ADV_MCAST)) {
+		tvlv_max -= sizeof(struct batadv_tvlv_hdr);
+		tvlv_max -= sizeof(struct batadv_tvlv_mcast_data);
+	}
+
+	return tvlv_max;
+}
+
 /**
  * batadv_tt_tvlv_container_update() - update the translation table tvlv
  *  container after local tt changes have been committed
@@ -1716,6 +1749,11 @@ static void batadv_tt_tvlv_container_update(struct batadv_priv *bat_priv,
 
 	/* Remove extra packet space for OGM */
 	tvlv_len -= tt_extra_len;
+
+	/* the other nodes request the changes when they are not in the OGM */
+	if (tvlv_len > batadv_tt_ogm_tvlv_max(bat_priv))
+		tvlv_len -= tt_change_len;
+
 container_register:
 	batadv_tvlv_container_register(bat_priv, BATADV_TVLV_TT, 1, tt_data,
 				       tvlv_len);
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index beb2037d..a9433a5f 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -1634,6 +1634,12 @@ struct batadv_priv {
 	 */
 	int packet_size_max;
 
+	/**
+	 * @ogm_size_max: smallest MTU of the active hard interfaces. OGMs are
+	 * never fragmented and must fit in a single frame on each of them
+	 */
+	int ogm_size_max;
+
 	/**
 	 * @frag_seqno: incremental counter to identify chains of egress
 	 * fragments

-- 
2.47.3

