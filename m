Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737A3606A32F
	for <batman@archiver.kernel.org>; Tue,  8 Dec 2026 17:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=u5r/VVIb
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 0BD4A81C2A
	for <batman@archiver.kernel.org>; Tue, 08 Dec 2026 18:23:16 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796750596;
 b=pux6GgXuhwEFc+AFsOW6hKilgGWcT+A9DSkSu2piNNz7vrGaKeXC6j8fg/Ug8PPTYDkRo
 wHECuzPsDhG3TGclvZdRTMcEJ1kO3GATxPUnZexu4+hn+ylUvnLhWUU8YfUWkgwxXg19HrU
 rCl1uZMVSox0TQjrShqNRVSyvE1hCZw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796750596; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=ifh+wqidnw4sUs1OnLZjbUH0yDJNYgh4pyw3+S8NOVA=;
 b=DVTD0bygsOJT94kssp8uVAvcpD+Egzb/Zw+Bz7dXMoBS3WzD/PuqxXJp+OlG5hz6Q8GcW
 RqSIQcW8N/bm5CuMYSLlh8aGzelomOMzEt4BrpAhT5YoAQ2EWbYWhw+lwAJViwyljOeaPHy
 9MJs1nZlZYqOi0n7CoBjReyTu9l32nk=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id B917B84AD4
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 08 Dec 2026 18:18:03 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796750283;
	b=SQlq1Ugyqw/dPwHyvYBcF/Nh50D/redpGj1HQPR7TUkBZsob8UVA7l6yxx/W0+6NDfOzCM
	2v5nvAxp8OeHV+hQPj9Bi1YIBW366UGTst+1zNPhvEsrhkOfpOCEhugVWETHIaneha67FI
	iPe8E5/nvO7Z+4fYyr06p9UWvprSGzo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796750283;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ifh+wqidnw4sUs1OnLZjbUH0yDJNYgh4pyw3+S8NOVA=;
	b=VpHxV4g91Rn4ZCKxDqgOBjP1QeSFvFTYNlSj90FkOwTb2R0hp462S4T6YITuBK0zNSJAHY
	fx4YA4gGORt89mR4vXLT6QBkFdU0BLw1Xugg8HMldvYATruHMNkDlIw9k+ZvW3Q02Ouefp
	hdTmcIJ3EGdCp7qRS85yaYlD0RZHGQw=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b="u5r/VVIb";
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 7D319203B7;
	Tue, 08 Dec 2026 17:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796750283;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ifh+wqidnw4sUs1OnLZjbUH0yDJNYgh4pyw3+S8NOVA=;
	b=u5r/VVIb/lBSCmUyg+9znoRBSubMS5e6xAEygQ/8SaA7Rsmqxm5kT00CKzlmvMLnYD2B7F
	gYYGYfrH9eEZRvJu7TR4iT2P6eWSQulf993MZ+SagXlYDVHP2tg3FweQ5BuxVopEPTRJpu
	UEHjGemhw8XWMWZxFMvIazPXmST0TwU=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 08 Dec 2026 18:17:29 +0100
Subject: [PATCH batadv v2 11/11] batman-adv: fix ReST markup in kernel-doc
 descriptions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-kdoc-highlights-v2-11-189059f3aa61@narfation.org>
References: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
In-Reply-To: <20261208-kdoc-highlights-v2-0-189059f3aa61@narfation.org>
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2106; i=sven@narfation.org;
 h=from:subject:message-id; bh=1IR03RewEVHrOwUJasptxOxZuggasHskPh4Ei5B6eVA=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNkS1ktXNH1Qm32H6enDyc+Vcrd/MDBb+UTfwnyu0W4nY
 e5Jh9kfd5SyMIhxMciKKbLsuZJ/fjP7W/nP0z4ehZnDygQyhIGLUwAm0vaPkaHP+w27SuEMAR5B
 HqV83+BiX/7sxXnLb92QeGH1oUTn+SmGv7Irw5QZD5w/L9dx0Fq358/WC6fYX+5b4Xe6rvnxWaF
 VkfwA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: EDBDOIYMFOR7HSIPDVXMDMHZGYKYZOB4
X-Message-ID-Hash: EDBDOIYMFOR7HSIPDVXMDMHZGYKYZOB4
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/EDBDOIYMFOR7HSIPDVXMDMHZGYKYZOB4/>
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

Two kernel-doc descriptions contain text which ReST parses as markup:

* batadv_frag_skb_buffer(): "*skb" starts an emphasis which is never
  closed.
* enum batadv_tt_client_flags: "_remote flags_" and "_local flags_" use
  Markdown style emphasis. ReST parses "flags_" as a reference to an
  unknown target.

Use a literal for "*skb" and ReST emphasis for the flag names.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 include/uapi/linux/batman_adv.h | 4 ++--
 net/batman-adv/fragmentation.c  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/batman_adv.h b/include/uapi/linux/batman_adv.h
index 3462adddaf8c..20512c98274f 100644
--- a/include/uapi/linux/batman_adv.h
+++ b/include/uapi/linux/batman_adv.h
@@ -15,8 +15,8 @@
 /**
  * enum batadv_tt_client_flags - TT client specific flags
  *
- * Bits from 0 to 7 are called _remote flags_ because they are sent on the wire.
- * Bits from 8 to 15 are called _local flags_ because they are used for local
+ * Bits from 0 to 7 are called *remote flags* because they are sent on the wire.
+ * Bits from 8 to 15 are called *local flags* because they are used for local
  * computations only.
  *
  * Bits from 4 to 7 - a subset of remote flags - are ensured to be in sync with
diff --git a/net/batman-adv/fragmentation.c b/net/batman-adv/fragmentation.c
index e66415c19a1c..4cbb646fe28c 100644
--- a/net/batman-adv/fragmentation.c
+++ b/net/batman-adv/fragmentation.c
@@ -348,8 +348,8 @@ static bool batadv_skb_is_frag(struct sk_buff *skb)
  * Add fragment to buffer and merge fragments if possible.
  *
  * There are three possible outcomes: 1) Packet is merged: Return %true and
- * set *skb to merged packet; 2) Packet is buffered: Return %true and set *skb
- * to %NULL; 3) Error: Return %false and free skb.
+ * set ``*skb`` to merged packet; 2) Packet is buffered: Return %true and set
+ * ``*skb`` to %NULL; 3) Error: Return %false and free skb.
  *
  * Return: %true when the packet is merged or buffered, %false when skb is not
  * used.

-- 
2.47.3

