Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A8F606A31D
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 16:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=GGMN/P1r
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 6B66C8485F
	for <batman@archiver.kernel.org>; Sun, 13 Dec 2026 17:55:17 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797180917;
 b=3NYQlkNUkDThxYbTBkf5pDiXbgkQejKzARU9tlvyG/Sqgr2Jk7zm0irRYVM8NzVOMh0RL
 CWly/T7WG/ZKC6POadM4z1D3FiKhkvFqBdT+1EJ+ZkaPdAUXOVoN29nOXTVO8jtqh+5pfEY
 Tb/cpkWpZIQu2Y1+xEizZQmIbwak2bA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797180917; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=kR9ASNSpmuF80HzF7N97KyXUART19kESuuboJqs+JNU=;
 b=bCUkySaAbap9hDlajhIL5j8Mb4FD44F93sI7LoCz2lx/VEjWaIQKNzda2u1W2wH/SmWEW
 XjvwjemQ8XBPthXLmw/9WKfioWNKjwn/k/GGWyTJNkrcQMilfnBavevyyYqU11zg6l9jwfV
 UDRk2LQjWFRMYI0vCo6QZFAMmrW7TBM=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 8875E8027C
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 13 Dec 2026 17:55:03 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797180903;
	b=Xtp+J0/dOqc371t4L37lhWX5+KKcvSdUMcRNXnmqDpjbQfBNq1k/YT1HNkXca1Tgj5b1+T
	KJ7YvELTh/hwiFl3wZPQZiQ4kvw/q2b1laNkEzMon9S8nKC26UWaFiGOsZbQa/cpFttj+3
	HB6rBi8th+CUENmCcWvY3YPpfX7IpzA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797180903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=kR9ASNSpmuF80HzF7N97KyXUART19kESuuboJqs+JNU=;
	b=PDcp2/wrvaTx2R/MlB1Nr8SPchw209pLn4d8exG3Umpd6m4wXQJg6Zxf9V978PJe1xnlI2
	hkCvQWDXeO18bUERror6dqnh5I4tslCVrH5+3ifhRwV30eAxdudJkdEf1l6LwQHsKiD9Az
	zaF4TKuiIxoJN7xLcXdFYtH50+FIftk=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b="GGMN/P1r";
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 830E82026D;
	Sun, 13 Dec 2026 16:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797180902;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=kR9ASNSpmuF80HzF7N97KyXUART19kESuuboJqs+JNU=;
	b=GGMN/P1rzAgKVtoxi9b55lSt14rKTNNjsDIK/qM947d6vbt3R2k+VqbZYydIyFxYbrandr
	vdHSwZMomk1ekXS7EB4HnOTDg8BPJLVOYhHBSbVgOdMpkLC1Hlmt0G0nHI88IqfBR4zJ5c
	bR0JnicGzcBRJCJwEXypHrCMBoSLhy0=
From: Sven Eckelmann <sven@narfation.org>
Date: Sun, 13 Dec 2026 17:54:27 +0100
Subject: [PATCH batadv] batman-adv: tt: avoid oversized TT TVLV for local
 changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: 
 <20261213-tt-oversized-local-answer-v1-1-407b0daf0f6a@narfation.org>
X-B4-Tracking: v=1; b=H4sIAMLNHmsC/yWMQQrCMBAAv1L27EKSQhG/Ih42yVZXSiLZmIqlf
 zfqcQZmNlAuwgqnYYPCTVRy6mAPA4QbpSujxM7gjJussyPWirlxUXlzxCUHWpCSrlzQH/1kzDg
 7igF6/yg8y+v3PoOnSrHB5e/16e8c6ncM+/4BFBQrfIUAAAA=
X-Change-ID: 20261213-tt-oversized-local-answer-b8b6003f2adc
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sashiko <sashiko-bot@kernel.org>, Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2589; i=sven@narfation.org;
 h=from:subject:message-id; bh=+liZt2yITziI3p4k0CJQ0R3/BlBRtn1NOxXyCK8NpP0=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNlyZ4/09+lcFd/0LfKg5UEV+17NGpUvtdo8IT93szdeC
 GYslFnVUcrCIMbFICumyLLnSv75zexv5T9P+3gUZg4rE8gQBi5OAZjIvFkM/0yvR+xqu645fQJ7
 x6FryQcOqicbSD1btOXf3+31D+7smajKyLD8Zta0/XyPLXj+3Z593zDB3rnIVWjzXSfmTbwPaqa
 FNPMDAA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: TNCSD3XNKHPELTCCOHYJ35U6UBUMGTSU
X-Message-ID-Hash: TNCSD3XNKHPELTCCOHYJ35U6UBUMGTSU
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/TNCSD3XNKHPELTCCOHYJ35U6UBUMGTSU/>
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

batadv_tt_prepare_tvlv_local_data() only checks that the TT TVLV fits
in 16 bit. But the TVLV header in front of it is counted in the same 16
bit length, in the OGM and in the TT response.

batadv_tt_tvlv_container_update() limits the local changes to the MTU of
the mesh interface. It ignores the TT data header and the per VLAN headers.
With jumbo frames, disabled fragmentation and several VLANs, the TT TVLV of
the changes can therefore reach 65532..65535 bytes:

 batadv_tt_tvlv_container_update()
 |-changes pass the MTU check
 \-batadv_tt_prepare_tvlv_local_data()
   TT TVLV with VLAN headers is 65532..65535 bytes
 ...
 batadv_tvlv_container_ogm_append()
   TT TVLV + TVLV header > U16_MAX
   -E2BIG, the OGM is not sent

A TT response with these changes runs into the same 16 bit limit.

The changes of one TT round must exceed the table which fits in one TT
response for this. This can happen when batadv_tt_local_resize_to_mtu()
already returns the room of purged entries while their DELs are still
queued, and new clients are added in parallel.

Keep room for the TVLV header in the check of
batadv_tt_prepare_tvlv_local_data(). It counts the VLANs under the VLAN
list lock, so the check uses the real number of VLAN headers. The oversized
changes are then dropped and the other nodes request the full table.

Fixes: 7ea7b4a14275 ("batman-adv: make the TT CRC logic VLAN specific")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ca3ee971-2b2a-44c6-baca-30b9d85f1424
Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 net/batman-adv/translation-table.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 1a140056..4d96a26c 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1460,7 +1460,11 @@ batadv_tt_prepare_tvlv_global_data(struct batadv_orig_node *orig_node,
 	if (*tt_len < 0)
 		*tt_len = batadv_tt_len(total_entries);
 
-	if (check_add_overflow(*tt_len, change_offset, &tvlv_len)) {
+	/* the TVLV header in front of the TT TVLV is counted in the same
+	 * 16 bit length
+	 */
+	if (check_add_overflow(*tt_len, change_offset, &tvlv_len) ||
+	    tvlv_len > U16_MAX - sizeof(struct batadv_tvlv_hdr)) {
 		tvlv_len = 0;
 		*tt_len = 0;
 		goto out;

---
base-commit: ce42346a7ee6625cb73b79d96667bdf028c4f17a
change-id: 20261213-tt-oversized-local-answer-b8b6003f2adc

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

