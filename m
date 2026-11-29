Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0238E606A692
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 17:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=zggjeuxV
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 8CADC80BF0
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 18:57:50 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795975070;
 b=Lqd4BXX0qbXjZNyLs1BWx7x7KaMMArPnYEhLfoPS/sOV3rpYcJHMpmsI/t2kzBThTvP5V
 OCKXYibDPyLziDLmU+Nt9KLtTJA6/rt7FW1zn4S724V/HUKJ9KCfIPh8LU9jyRGvw83OSHz
 E9uFgHUCESGMyaUE97UOTC8t4G8zg7s=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795975070; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=ad93cs4UXlI0tkcivF7dXoy55qUZGQUOZTrjP/YtJLs=;
 b=DEZ0cC3lBxSsiRRVCZrHaJK4H/9ZRz9r7b/LrNdK07GFvVAlnFCjBMPxkkj4Pq0lEjyWx
 OnPFWL7WuoshgYLN7l7HLY+tw9aO7NQverS93D3vbaIHuUfURna4/DELHFO0+y10wrqjy/D
 RDDVxVQ+B0Bd7DpoOjS2Rx1/EWe7f2k=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id E052A84386
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 18:56:32 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795975003;
	b=PG26cPjTe0xqp7eUzk3ysLm4osIwKv3pynUPntcN3ZiF0pAQnnyvevvBJnRePQ3n6oSzq9
	jpMTzOunN45iSEKG4+kcJiQYv6qtoZaQZtQH4B7mc5w/76lS+dPIeDiY5/em3KjnoidFDd
	6GoyTy3CIhhum8hY0MOxqFJ1Oxf/yNE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795975003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ad93cs4UXlI0tkcivF7dXoy55qUZGQUOZTrjP/YtJLs=;
	b=MY3Kev0dqvbuWvew9RCFVMI2IJG5D4rMVI/a7iTPkD4Q2SfQ+RoptbpI25/Kwm8fcNjyEV
	7pq15J7UyyPze6OSYFRLjVnynYJxRZWAdZ/fvHXrky84+h6HD52Kn/A7c1fsUZ2bEGX7DL
	sjgOxIN2Z1d7yd5Dbs4xeNv/Qzflztg=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=zggjeuxV;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 0FC012059E;
	Sun, 29 Nov 2026 17:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795974991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ad93cs4UXlI0tkcivF7dXoy55qUZGQUOZTrjP/YtJLs=;
	b=zggjeuxV5PX2u7tgyfGA8jT+WDXD/fvQ9zE0EC/1SHC63BhKPaj1/xGFH2XgedvT4vkvqn
	Pb0c/UkwDZ0vos1xNr4meeq24CNMy5NNvSeq5OsDZEEZMJEmge47JY0NZwp2+NlX94rsi9
	Px9PbCMEGvQtG4+IMOZ0cZXs97ExoPE=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 29 Nov 2026 18:56:24 +0100
Subject: [PATCH batadv 2/2] batman-adv: tighten over-explaining kernel-doc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-kdoc-less-rumbabbeln-v1-2-df77471e3c34@narfation.org>
References: <20261129-kdoc-less-rumbabbeln-v1-0-df77471e3c34@narfation.org>
In-Reply-To: <20261129-kdoc-less-rumbabbeln-v1-0-df77471e3c34@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4591; i=sven@narfation.org;
 h=from:subject:message-id; bh=rBRYTsuTe8G7jd0JujXzOlnXVdlFDSHn1+KNkzFetbc=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNk86R6Z1ZMnh86ysalwvmSlZBG9WWLZ3M454Rd7H7BvM
 Z947kFeRykLgxgXg6yYIsueK/nnN7O/lf887eNRmDmsTCBDGLg4BWAiIh8ZGQ5Xik1x7T17hJfz
 aYyX3LxznPWKvHenhmZEsN8PTCy3XMXIcLtX7d/7xXWX77wOPLht4Wc/t2TLAzU+mz9FP8w+/XV
 NOxMA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: M2PEX34X7EIFUN7KFJM7HDVOPD477AK4
X-Message-ID-Hash: M2PEX34X7EIFUN7KFJM7HDVOPD477AK4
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/M2PEX34X7EIFUN7KFJM7HDVOPD477AK4/>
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

Some kernel-doc descriptions only repeat the summary line or list the steps
of the function body. This doesn't help the caller and gets stale when the
code changes.

Drop them or reduce them to the information for the caller, like the skb
ownership in batadv_iv_ogm_send_to_if() and batadv_iv_ogm_receive().

batadv_check_known_mac_addr() was also described as only comparing with
in-use interfaces. But it compares with all hard interfaces of the mesh
interface.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/bat_iv_ogm.c     | 11 +++--------
 net/batman-adv/hard-interface.c |  3 +--
 net/batman-adv/originator.c     |  3 ---
 net/batman-adv/routing.c        |  4 ----
 4 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/net/batman-adv/bat_iv_ogm.c b/net/batman-adv/bat_iv_ogm.c
index 7b47c253..f66fd568 100644
--- a/net/batman-adv/bat_iv_ogm.c
+++ b/net/batman-adv/bat_iv_ogm.c
@@ -402,9 +402,8 @@ batadv_iv_ogm_aggr_packet(int buff_pos, int packet_len,
  * @forw_packet: forward packet containing the OGM(s) to be transmitted
  * @hard_iface: interface to send the OGM out on
  *
- * Update the direct link flags of each aggregated OGM for the outgoing
- * interface, log the transmission and finally hand a clone of the skb to the
- * lower layer for broadcast.
+ * The direct link flag of each aggregated OGM is updated for @hard_iface. The
+ * skb of @forw_packet is not consumed, only a clone of it is sent.
  */
 static void batadv_iv_ogm_send_to_if(struct batadv_forw_packet *forw_packet,
 				     struct batadv_hard_iface *hard_iface)
@@ -1000,8 +999,6 @@ static void batadv_iv_ogm_schedule_buff(struct batadv_hard_iface *hard_iface)
  * batadv_iv_ogm_schedule() - schedule the next OGM transmission on an
  *  interface
  * @hard_iface: interface for which the next OGM should be scheduled
- *
- * Take the OGM buffer mutex and prepare the next OGM for transmission.
  */
 static void batadv_iv_ogm_schedule(struct batadv_hard_iface *hard_iface)
 {
@@ -1942,9 +1939,7 @@ static void batadv_iv_send_outstanding_bat_ogm_packet(struct work_struct *work)
  * @skb: skb containing the OGM packet
  * @if_incoming: interface where the packet was received
  *
- * Validate the packet, then split the aggregated OGM packet into individual
- * OGMs and hand each of them to batadv_iv_ogm_process(). Ownership of @skb is
- * always taken over by this function.
+ * @skb is always consumed by this function.
  *
  * Return: NET_RX_SUCCESS or NET_RX_DROP
  */
diff --git a/net/batman-adv/hard-interface.c b/net/batman-adv/hard-interface.c
index 02b0040b..85c12430 100644
--- a/net/batman-adv/hard-interface.c
+++ b/net/batman-adv/hard-interface.c
@@ -587,8 +587,7 @@ batadv_hardif_is_iface_up(const struct batadv_hard_iface *hard_iface)
  *  addresses
  * @hard_iface: hard interface that was just added or had its MAC changed
  *
- * Iterate over all hard interfaces of the same mesh interface and emit a
- * warning if another in-use interface shares the same MAC address as
+ * Only the hard interfaces of the same mesh interface are checked against
  * @hard_iface.
  */
 static void batadv_check_known_mac_addr(const struct batadv_hard_iface *hard_iface)
diff --git a/net/batman-adv/originator.c b/net/batman-adv/originator.c
index 25a3f78a..3ba5bc89 100644
--- a/net/batman-adv/originator.c
+++ b/net/batman-adv/originator.c
@@ -1321,9 +1321,6 @@ void batadv_purge_orig_ref(struct batadv_priv *bat_priv)
 /**
  * batadv_purge_orig() - periodic worker to purge stale originator entries
  * @work: delayed work embedded in the bat_priv
- *
- * Invoke batadv_purge_orig_ref() to drop stale originators and reschedule the
- * next run after BATADV_ORIG_WORK_PERIOD milliseconds.
  */
 static void batadv_purge_orig(struct work_struct *work)
 {
diff --git a/net/batman-adv/routing.c b/net/batman-adv/routing.c
index 821fb5ad..108a0817 100644
--- a/net/batman-adv/routing.c
+++ b/net/batman-adv/routing.c
@@ -732,10 +732,6 @@ batadv_find_router(struct batadv_priv *bat_priv,
  * @skb: the received unicast packet
  * @recv_if: interface on which the packet was received
  *
- * Decrement the TTL, look up the originator for the destination address and
- * hand the packet over to batadv_send_skb_to_orig() for transmission. Drop
- * the packet when the TTL is exhausted or no route exists.
- *
  * Return: NET_RX_SUCCESS if the packet was forwarded, NET_RX_DROP otherwise
  */
 static int batadv_route_unicast_packet(struct sk_buff *skb,

-- 
2.47.3

