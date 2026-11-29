Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0569A606A31C
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 06:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=VyfqxeQ6
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 8EE7C84497
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 07:49:21 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795934961;
 b=3/RwYgHxbEvQyYlO+gFv5eecQNuTDOCNIJaw4izWPva8d9+H59UKlWLck1Y1UgM5ODt71
 ss20BnE6938w90jY0MEXNUd7VrfjhykZOs+8YEfRIQpbOJNOQTlPDvZfUKe86v8rlM9XNW9
 mqUKS044hLCnYGy0QuCfVCxLoL2mXSA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795934961; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=Cmkgi/p1ifXhBzV1l7HOpPhFgAx/Zg6uFSdcMIlRVgM=;
 b=hT08wQhZqKQ4THDUrnfNxA/tptE3jmnsaUxb//WNH5f4C8DmQ9/K+lqMuN3AQETMfuN7z
 RpG2oiPcIksLzOoufTds4O7yvzf8ZFPhKjDKaKJJDu6hyWO6kZVK96DGcnZGN+VKTtsuFUQ
 T3BYV+oUbLKnN2dSIoXqhAgosrtTSWI=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 29D2881102
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 07:49:04 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795934954;
	b=JyboHLxf4gW/BQDLRzAYmJigu1OBQkuJxpEp9JaYx+vNvnaHpraKtfRHfWsoqopRbPvgKy
	FMbS8bg+9aXUlrH0eF/W5NN7Ygfu7NDh3tsK7wfqsw7ZIhCa3+H+HneuXUWxG+QwIZefDR
	kMtyQByX7hAnY1zccgLWi29taYgPHw8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795934954;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=Cmkgi/p1ifXhBzV1l7HOpPhFgAx/Zg6uFSdcMIlRVgM=;
	b=WvpX7EaBz2FnhPB6ims9gqjU8P/AT6pTftWG8tQZfzrnWW0OeCYc7JRcyI6rvZnO5F087a
	ANtBFkXIOfx5FLCuoNeWjAOhd98E7EmjwteUb2DIUPXTnbGyr/3t7qAtUuG1azUCg0OBut
	kloNhxENZCuasZzPs/bhq7CdGg2IsGU=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=VyfqxeQ6;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id DBA9B2026D;
	Sun, 29 Nov 2026 06:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795934943;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Cmkgi/p1ifXhBzV1l7HOpPhFgAx/Zg6uFSdcMIlRVgM=;
	b=VyfqxeQ6FvT7ZrwNiwsFRJMvH35jlMDd97Tk+OHayLTIzlkiZ7sZi1ljuNqsskpFBkYJ3A
	/0Mwh2SQNBQWUvj6datgpVr5VLzoBLyYDs8APaY+8KLQs+rKFp2+B1FmdoBSR4CgR+9R6N
	ZpujlxARrmz61zMfBP+slLjXfmthkmw=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 29 Nov 2026 07:48:59 +0100
Subject: [PATCH batadv] batman-adv: dat: snoop incoming DHCPACKs with VLAN
 tag
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-dat-dhcp-snoop-vlan-v1-1-fc7a43910600@narfation.org>
X-B4-Tracking: v=1; b=H4sIANrKC2sC/yWMQQrCMBAAv1L27EITpFa/Ih52s6uNSBKSGITSv
 xvrcQZmViiavRa4DCtkbb74GDqYwwBuofBQ9NIZ7GgnY+yMQhVlcQlLiDFhe1HA46hnnk8swgS
 9TFnv/rNfr8BUSRrc/r68+amu/pawbV8YSJuEfwAAAA==
X-Change-ID: 20261128-dat-dhcp-snoop-vlan-40e9b87bddba
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3305; i=sven@narfation.org;
 h=from:subject:message-id; bh=zzCD7iZhDwgy2lURkS29eykd8EbemnsZeBpqew2Nm/M=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNncp24X3UhTfSt0SzRO3CF12zq10FPOqe8VFh2/Mldk2
 TdXgX8OHaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJ3BRh+J+48/oxsX+TkzSE
 eKuyeJIDmgV6L4i1F3LkHyj5at//2o/hf4lR1y0Fv4I1mt11c/OCpybmac5z3nGewX5f+Mb1v3j
 +cQAA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: MV4Y2J5PUHC5GEATE67TJR3JKI4TWFCE
X-Message-ID-Hash: MV4Y2J5PUHC5GEATE67TJR3JKI4TWFCE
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/MV4Y2J5PUHC5GEATE67TJR3JKI4TWFCE/>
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

batadv_dat_snoop_incoming_dhcp_ack() takes the protocol directly from the
ethernet header of the received packet and expects the IP header right
behind it. For a packet with a VLAN tag, the protocol is ETH_P_8021Q and
the IP header starts 4 bytes later. batadv_dat_check_dhcp() therefore
rejects all these packets.

The DAT cache was never filled from incoming DHCPACKs of clients in a VLAN.
Only the entries stored by batadv_dat_snoop_outgoing_dhcp_ack() of the
sending node in the DHT were available for them.

Skip a VLAN header when the protocol and the network header offset are
determined. This is the same handling which batadv_interface_tx() does for
the outgoing direction.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260630134430.85786-1-sw@simonwunderlich.de?part=2
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/distributed-arp-table.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/net/batman-adv/distributed-arp-table.c b/net/batman-adv/distributed-arp-table.c
index a6145383..ad5ba22e 100644
--- a/net/batman-adv/distributed-arp-table.c
+++ b/net/batman-adv/distributed-arp-table.c
@@ -1885,7 +1885,7 @@ void batadv_dat_snoop_outgoing_dhcp_ack(struct batadv_priv *bat_priv,
  * field and DHCP Your IP Address field are added to the local DAT cache.
  *
  * Warning: This function may reallocate the skb data buffer via
- * pskb_may_pull()/batadv_dat_get_vid()/... Any pointer into the skb data
+ * pskb_may_pull()/batadv_get_vid()/... Any pointer into the skb data
  * (e.g.obtained from skb->data or eth_hdr()) before this call must be
  * considered invalid afterwards and has to be reacquired.
  */
@@ -1893,9 +1893,10 @@ void batadv_dat_snoop_incoming_dhcp_ack(struct batadv_priv *bat_priv,
 					struct sk_buff *skb, int hdr_size)
 {
 	u8 chaddr[BATADV_DHCP_CHADDR_LEN];
+	struct vlan_ethhdr *vhdr;
 	struct ethhdr *ethhdr;
 	unsigned short vid;
-	int hdr_size_tmp;
+	int network_offset;
 	__be32 ip_src;
 	__be32 yiaddr;
 	__be16 proto;
@@ -1907,15 +1908,27 @@ void batadv_dat_snoop_incoming_dhcp_ack(struct batadv_priv *bat_priv,
 	if (unlikely(!pskb_may_pull(skb, hdr_size + ETH_HLEN)))
 		return;
 
+	vid = batadv_get_vid(skb, hdr_size);
+
 	ethhdr = (struct ethhdr *)(skb->data + hdr_size);
-	skb_set_network_header(skb, hdr_size + ETH_HLEN);
+	network_offset = hdr_size + ETH_HLEN;
 	proto = ethhdr->h_proto;
 
+	/* the IP header is behind a potential vlan header */
+	if (proto == htons(ETH_P_8021Q)) {
+		if (unlikely(!pskb_may_pull(skb, hdr_size + VLAN_ETH_HLEN)))
+			return;
+
+		vhdr = (struct vlan_ethhdr *)(skb->data + hdr_size);
+		proto = vhdr->h_vlan_encapsulated_proto;
+		network_offset += VLAN_HLEN;
+	}
+
+	skb_set_network_header(skb, network_offset);
+
 	if (!batadv_dat_check_dhcp_ack(skb, proto, &ip_src, chaddr, &yiaddr))
 		return;
 
-	hdr_size_tmp = hdr_size;
-	vid = batadv_dat_get_vid(skb, &hdr_size_tmp);
 	ethhdr = (struct ethhdr *)(skb->data + hdr_size);
 	hw_src = ethhdr->h_source;
 

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261128-dat-dhcp-snoop-vlan-40e9b87bddba

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

