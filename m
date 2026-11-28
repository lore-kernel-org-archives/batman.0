Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EE1606A31C
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 20:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=jVQWVJaT
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 8E63381180
	for <batman@archiver.kernel.org>; Sat, 28 Nov 2026 21:47:26 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795898846;
 b=QQX9j6pFzQ9mlgZb3cQCYJVnfU2q3yKdVUDw3dNSnsUEZxHnTkPZBJ3IbZOf69vobH6Y+
 f3bMK0cXpFX8viMc1SPO85DT3bT9wbeOEYWxhGvHruOYXzsD7gJ2hBFG4KNgVMgtUkVKrE5
 l3YtPK3gL7osbjr/7uGl7ii8R3aItOA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795898846; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=dt7Owul9wxpksWQnRNgkQp3dEn13Kgk50RK3Z8H/Xi4=;
 b=S15SblJp6pA2mnWF9MAYSdmPA3VNmcyga32fGyupODL6xqJr5RgTrRMyP8bSKqmRkdic1
 dlkrmWr+YwjW+lWKNR8OjfT/vWRyJX41SEYaV0B/O2CloDxokRnYdtU8w+S+puIJ+YTouKo
 Wrws1C1Hcn4lG87nBDuL+NH7q0QyWGw=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 2A69F805DF
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sat, 28 Nov 2026 21:47:09 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795898839;
	b=HX9z/hyvdUnIzN1DyCkz9iwi3Vl2U0ooUIXsubC++qHc0jcvlmri1vgXPUW8LvMD67XcjR
	FjF/t+vxQLSZBIAFs/OhgGnmOlUxa0MMgdOjzTGFtrrqt5O/BhYJUe+/965fo8/RqlB/BN
	e4G5bWMiuKdSiQfLGOyNsV0MejFZe2E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795898839;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=dt7Owul9wxpksWQnRNgkQp3dEn13Kgk50RK3Z8H/Xi4=;
	b=S8aG1GxctpTSqeTwYkTnMRKJP6PR1ymStJG+dJ54i5JnND5qPZAWiwS+G7TLAElxSc2Vf7
	RbC6zs15tePvnHaw4UXZ3aiCMHO25BvCYudeAxc9msqqp8hGSIb1OO8xchrmpmUBAtyHhx
	CYB+GkcqihD9+spBGPya2UxKHr8Iizs=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=jVQWVJaT;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 1CEC1202E3;
	Sat, 28 Nov 2026 20:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795898828;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=dt7Owul9wxpksWQnRNgkQp3dEn13Kgk50RK3Z8H/Xi4=;
	b=jVQWVJaTBbhAFl8VGa8NN9LBVmrG43URQB7aawVxvF1DFDE+mWC1kIbW+6K2vqdAztcSHu
	ojRh/KH4nJsrRCEK7mQEaaN1iou+U+vUrD3w8NTGraASIexFKWOfeafRwbfplpTC7WivMA
	Dp2UuFD35DqFU8+JjvzFOWSpuyz86sQ=
From: Sven Eckelmann <sven@narfation.org>
Date: Sat, 28 Nov 2026 21:47:03 +0100
Subject: [PATCH batadv] batman-adv: tt: limit response for other node to
 single TVLV size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-limit-other_tt_response-v1-1-d980da719142@narfation.org>
X-B4-Tracking: v=1; b=H4sIAMY9C2sC/yWMWwrCMBAAr1L224CJ+MCriJRNsrErmpTsWoTSu
 zfWzxmYmUGoMglcuxkqTSxccgO76yAMmB9kODYGt3cna93FvPjNaooOVHvVvpKMJQsZG454Tgn
 RxwO0eqyU+Ludb+BRMU5w/3v5+CcF/W1hWVYAzI/dgwAAAA==
X-Change-ID: 20261128-limit-other_tt_response-1c5a7ffaabd3
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5068; i=sven@narfation.org;
 h=from:subject:message-id; bh=rjL00pJgUTXrDEoBOV23HuGX3lSzfbAKBt/hPgLcVEk=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnctieOL0p4fbHXJHBBTInqfEFrbWX+ja93sWnHX0kV/
 xpyQP5mRykLgxgXg6yYIsueK/nnN7O/lf887eNRmDmsTCBDGLg4BWAiLAqMDBtMTubIVhx6tOl4
 XpunhlLj95jNPo9SzqeFaPiFW/0++ovhn9KXc5fPrTOs+crDdzjQguFmp9a8UiOFRw9/zt6ybN8
 eY3YA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: HSA4NC276WYPORMWONIGS2C23WEUT45A
X-Message-ID-Hash: HSA4NC276WYPORMWONIGS2C23WEUT45A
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/HSA4NC276WYPORMWONIGS2C23WEUT45A/>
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

batadv_send_other_tt_response() answers a TT request on behalf of another
originator. It only checks the unicast TVLV header and the TT TVLV against
packet_size_max. The check has two problems:

* The TVLV header (struct batadv_tvlv_hdr) is not counted. The response
  can be 4 bytes larger than packet_size_max.

* The tvlv_len of the unicast TVLV packet covers the TVLV header and the
  TT TVLV. It is only 16 bit wide. A larger packet_size_max allows a
  response which doesn't fit. batadv_tvlv_unicast_send() then sends it
  with a truncated tvlv_len.

The size of the global table of another originator is not limited by the
reservation of the local table. The response must therefore be checked
before it is sent.

Count the TVLV header and use the limit which is already used for the local
table. The helper is no longer specific to the local table and is renamed
to batadv_tt_transmit_size_max().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030135105.2555887-1-sw%40simonwunderlich.de?part=14
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index e08bf88b..a5cf8899 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -313,17 +313,16 @@ static int batadv_tt_local_transmit_size(unsigned int num_vlan,
 }
 
 /**
- * batadv_tt_local_transmit_size_max() - get the maximum size of a full local table
- *  response
+ * batadv_tt_transmit_size_max() - get the maximum size of a TT response
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * The full table response is sent as a single unicast TVLV packet. Its
- * tvlv_len, which covers the TVLV header and the TT TVLV, is only 16 bit wide.
- * This limits the response size even when packet_size_max is larger.
+ * The TT response is sent as a single unicast TVLV packet. Its tvlv_len, which
+ * covers the TVLV header and the TT TVLV, is only 16 bit wide. This limits the
+ * response size even when packet_size_max is larger.
  *
- * Return: maximum size of a full local table response in bytes
+ * Return: maximum size of a TT response in bytes
  */
-static int batadv_tt_local_transmit_size_max(struct batadv_priv *bat_priv)
+static int batadv_tt_transmit_size_max(struct batadv_priv *bat_priv)
 {
 	int tvlv_size_max = sizeof(struct batadv_unicast_tvlv_packet) + U16_MAX;
 	int packet_size_max = READ_ONCE(bat_priv->packet_size_max);
@@ -355,7 +354,7 @@ static int batadv_tt_local_transmit_size_max(struct batadv_priv *bat_priv)
 static bool batadv_tt_local_reserve(struct batadv_priv *bat_priv, u16 num_vlan,
 				    u16 num_entries, int *table_size)
 {
-	int size_max = batadv_tt_local_transmit_size_max(bat_priv);
+	int size_max = batadv_tt_transmit_size_max(bat_priv);
 	unsigned int entries;
 	unsigned int vlans;
 
@@ -407,7 +406,7 @@ static bool batadv_tt_local_reserve_entry(struct batadv_priv *bat_priv,
 	net_ratelimited_function(batadv_info, bat_priv->mesh_iface,
 				 "Local translation table size (%i) exceeds maximum table response size (%i); Ignoring new local tt entry: %pM\n",
 				 table_size,
-				 batadv_tt_local_transmit_size_max(bat_priv),
+				 batadv_tt_transmit_size_max(bat_priv),
 				 addr);
 
 	return false;
@@ -443,7 +442,7 @@ bool batadv_tt_local_reserve_vlan(struct batadv_priv *bat_priv,
 	net_ratelimited_function(batadv_info, bat_priv->mesh_iface,
 				 "Local translation table size (%i) exceeds maximum table response size (%i); Ignoring new VLAN: %d\n",
 				 table_size,
-				 batadv_tt_local_transmit_size_max(bat_priv),
+				 batadv_tt_transmit_size_max(bat_priv),
 				 batadv_print_vid(vid));
 
 	return false;
@@ -4154,8 +4153,10 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 	}
 
 	/* Don't send the response, if larger than fragmented packet. */
-	tt_len = sizeof(struct batadv_unicast_tvlv_packet) + tvlv_len;
-	if (tt_len > READ_ONCE(bat_priv->packet_size_max)) {
+	tt_len = sizeof(struct batadv_unicast_tvlv_packet);
+	tt_len += sizeof(struct batadv_tvlv_hdr);
+	tt_len += tvlv_len;
+	if (tt_len > batadv_tt_transmit_size_max(bat_priv)) {
 		net_ratelimited_function(batadv_info, bat_priv->mesh_iface,
 					 "Ignoring TT_REQUEST from %pM; Response size exceeds max packet size.\n",
 					 res_dst_orig_node->orig);
@@ -5226,7 +5227,7 @@ void batadv_tt_local_resize_to_mtu(struct net_device *mesh_iface)
 	int table_size;
 	int size_max;
 
-	size_max = batadv_tt_local_transmit_size_max(bat_priv);
+	size_max = batadv_tt_transmit_size_max(bat_priv);
 
 	spin_lock_bh(&bat_priv->tt.commit_lock);
 

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261128-limit-other_tt_response-1c5a7ffaabd3

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

