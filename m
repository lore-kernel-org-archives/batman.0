Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D79E606A325
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 17:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=rVOhSbrc
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id A3B3F844DB
	for <batman@archiver.kernel.org>; Sun, 29 Nov 2026 18:56:43 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1795975003;
 b=cYgSyH44/1tZ72U++ZWnp5NUZ4gbicZkTL19axdGXiV8gZ6UjH5jPDbv/9XL32NlA5M8t
 VRzDIKNJlec0UgqFShgCC4N2Qph2j9prqCIs8b3JK38BSDiiLGBQAAGr4KqHOBFhIBmnwA6
 Z/KIeXBQjo2dCrE+v8EUKp5BZfel94Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1795975003; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=AWRpzDeG+blgCAVqE4nM+U05vM8ciz7JgWnb+05SGDk=;
 b=xB6wOlc0tYGSA/yrVoofek/PtUHvNrZUYyFxnVIHxu/eMaEOEcerUln97InvX5WqHimIH
 pQYPiIYNS70yezDiyT5fJZ1EyPrCobpGVUuDYZdMWZTEtj4HfRHHPUa2v5mbyc0kz419LGv
 PjkUG//Np5AanCPs1fpMRg5/Dj5Veic=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 67FDC816A7
	for <b.a.t.m.a.n@lists.open-mesh.org>; Sun, 29 Nov 2026 18:56:27 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1795974997;
	b=HL7HjsotuWS79sTPwRA4MkeaiO7k4eLkyZaq3WpViix6jN6qSKgqWikG1PSwQYQ8w5qR1b
	3L1lITjhPorTJnm73JAVkAnl3TzwTFWf/YK92R94uM9WmK5sWveH6+6LxflI8TaXMvqdqP
	TaK9AExCIxoOWDI5tdURVpIBrKJmWd4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1795974997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=AWRpzDeG+blgCAVqE4nM+U05vM8ciz7JgWnb+05SGDk=;
	b=HAKJFHADwdKSn6g3z7+t7eHD3tzrnouGi2VYIR+nigC7q1LJp7Kg/C+NfEe5djGpMDb0Cc
	NKOLp6kY9o59/Q0LfxqzSZT+VY1L2xZ0UwSPaxcfcYVlx3xnMjINzNNW9egUiSoJhWL8gK
	w2TEuWx3wo6SANxNvIJuu+jBpcns074=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=rVOhSbrc;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id 8CCD220324;
	Sun, 29 Nov 2026 17:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1795974986;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=AWRpzDeG+blgCAVqE4nM+U05vM8ciz7JgWnb+05SGDk=;
	b=rVOhSbrc56vK0txd7Dv2Db/mM3nJzJH9Q8SkXacL7v12RUjD4fkMOnTvaFghg5FO8yg+AQ
	CkkYKPuaaG9oggVlnnxLmNCGENRqvLvom31+5fEGLXuJbgQeXlnrNkE8tL+PC6Mztq5Sg2
	bBOJUyHEOLsge2WvKJHR0poLt7iBQJ4=
From: Sven Eckelmann <sven@narfation.org>
Subject: [PATCH batadv 0/2] batman-adv: tighten over-explaining kernel-doc
Date: Sun, 29 Nov 2026 18:56:22 +0100
Message-Id: <20261129-kdoc-less-rumbabbeln-v1-0-df77471e3c34@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEZnDGsC/yWMQQrCQAwAv1JyNuCuVKxfEQ9JNmq0bmXTFqH07
 656nIGZBVyLqcOxWaDobG5DrhA2DciN8lXRUmWI27gPIXb4SINgr+5YpicTs/YZpSOJ1IbdIbV
 Q01fRi71/2xMwjZRmOP+9T3xXGb9PWNcPU0fscIAAAAA=
X-Change-ID: 20261129-kdoc-less-rumbabbeln-c9ac2a5138d5
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1199; i=sven@narfation.org;
 h=from:subject:message-id; bh=+3gNB5ETsEyGO5ahLKEW5XMrXGTTIh+yDO2Uwuv6TFs=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNk86e4xhqeWH/5ZcHHq3GCeKwxpvDf3ZGxwvW77QjxLs
 yP5wpe3HaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJKFswMiwzWcByvqrpjlzh
 jcTC2W87Ai85Xc4uT75Y6vKoTmgKx3ZGhmuRB39kz1zkV34s7WHImr4b0rzvNC39H+8OXfjeRak
 olRkA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: LEUZAKFDBONENMSNKN5XBV6ROIQ55DIP
X-Message-ID-Hash: LEUZAKFDBONENMSNKN5XBV6ROIQ55DIP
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/LEUZAKFDBONENMSNKN5XBV6ROIQ55DIP/>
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

During the last months, various patches needed to get past the Sashiko
kernel review. In this process, also more kernel-doc were added because
there were always complains about it during the review. On hindsight, some
of them were only there to convince Sashiko but didn't actually help the
actual developers.

Drop things which are just duplicate previous statements or are trying to
narrate the obvious. We are not writing poetry here but try to transfer the
relevant information.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
Sven Eckelmann (2):
      batman-adv: tt: tighten over-explaining kernel-doc and comments
      batman-adv: tighten over-explaining kernel-doc

 net/batman-adv/bat_iv_ogm.c        | 11 +++------
 net/batman-adv/hard-interface.c    |  3 +--
 net/batman-adv/originator.c        |  3 ---
 net/batman-adv/routing.c           |  4 ----
 net/batman-adv/translation-table.c | 48 ++++++++++++--------------------------
 5 files changed, 19 insertions(+), 50 deletions(-)
---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261129-kdoc-less-rumbabbeln-c9ac2a5138d5

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

