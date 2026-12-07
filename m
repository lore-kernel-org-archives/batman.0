Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB37606A682
	for <batman@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=eSg/C9Un
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 46F4884330
	for <batman@archiver.kernel.org>; Mon, 07 Dec 2026 20:05:42 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796670342;
 b=vtohVnNQzZRMKsklUZmrTZA5vAYMBY+wNxgeWgQgVNPp8m0wkfzvjTbviuvq5kmByT4kV
 vlxtlvBQ7fF+wZPXS/xi5qnSgJFqCnJHHCitsgev1phadXLoVhK0GalObZ1BwG8eQmPHrnq
 Nn3v+1xihGiTKXj3qgOAx1oN6OfFk3c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796670342; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=b8GBYLJ83XDL3ssuGGcLUw5zjrR7cpFDeeWMShT67KE=;
 b=iMpyJM5m02nXb6AMFRAfHZmANHdS3xsLhAHZd2JirMI8bsx+RXEqdYOSZsccWRcrV2yE5
 9+rVJI8AlpTNdWvTscHxQ+dlzu4FaX4NjEe69BCdydKdjTsVPl7SSnaDG6wvd0iSD1+QS/M
 fA14DtJgfDonBx2diSTDZWuRJ9xg3VE=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id D770E81E09
	for <b.a.t.m.a.n@lists.open-mesh.org>; Mon, 07 Dec 2026 20:05:24 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796670335;
	b=R6P4tc53pWETaeL3h63slCk5GfUsQtSFDrxg9W5pT4TXLmUmLCSoo22bfmkKwD7Y5al+XM
	ozHg2LxDkWObSo5JNV4Ypt3fejXnPb+XRkyb55QUSc/USsEnOHkqZxQXq41AaTb7a/OVca
	TNjxXzh0gNKxRtFWkTNqUjEmKcfAzqQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796670335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=b8GBYLJ83XDL3ssuGGcLUw5zjrR7cpFDeeWMShT67KE=;
	b=NzsoS2oaFEjtscG+pl2rmQdsjJp2AlDZTefNXZ2M0BTxVazorXOgp2u4dAiHW7dFs6+LA9
	qpLnzVXAPBIbIm1xjvKQWmB0vaBeQpb8HwzwwL/pOHPi4CMvUDwEX7gARzY1+7+OM8S2se
	Zufxgn+7dVsPIczGydIu2lRx3w/z2rM=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b="eSg/C9Un";
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 644731FD43;
	Mon, 07 Dec 2026 19:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796670323;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=b8GBYLJ83XDL3ssuGGcLUw5zjrR7cpFDeeWMShT67KE=;
	b=eSg/C9Uny6WBY+csUV89AP3KUwnBfv2Bhr66onMuOvI34Qfb1XixTsB9A+TLxBGVaF1gQd
	MvGRhKmhA4c7GwlL0TwdjwwzoiZQdszIGYdChHG2HRI3CMY0nqQy6uVjPnZ8sxIFRzqZYL
	ASSMXcQ81/JE3Zei60CJPbtixZmgvEk=
From: Sven Eckelmann <sven@narfation.org>
Subject: [PATCH batadv 0/3] batman-adv: Sashiko 2026-12-06 follow-ups
Date: Mon, 07 Dec 2026 20:05:12 +0100
Message-Id: 
 <20261207-shashiko-follow-up-2026-12-06-v1-0-b70552d81128@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGkDF2sC/yXMywqDMBCF4VeRWXcgCWJsX6V0kZixmVaMZLwUx
 HdvbJf/OfDtIJSZBG7VDplWFk5jCX2poItufBJyKA1GmUYbZVGik8jvhH0ahrThMuH5oTaoGvT
 atvZqW12HGooxZer58/Pv4N3swgqP/y6Lf1E3nzgcxxea4eG7iQAAAA==
X-Change-ID: 20261207-shashiko-follow-up-2026-12-06-b178797814d4
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=999; i=sven@narfation.org;
 h=from:subject:message-id; bh=gYvHnOtX9Q861x1gby+yX+bngkqrsbQPyvdR0dMchXw=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnizPmTVxofkZnxdF9jbXM9Q5eFcrdl//OVf2fKzFlw8
 tX1ia1cHaUsDGJcDLJiiix7ruSf38z+Vv7ztI9HYeawMoEMYeDiFICJ7HzEyDDTSnHHrn/zl535
 vfL3s+2JYuaP2HY+jFYKZeHU2cx/nNeBkWFa28aqis9c/yZcPen7y+PiwkkbJh++7/rHhK2kYM1
 lVnt2AA==
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: QPWXQNGAEW6KAEKMXMCBE2A2FSQYZPML
X-Message-ID-Hash: QPWXQNGAEW6KAEKMXMCBE2A2FSQYZPML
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/QPWXQNGAEW6KAEKMXMCBE2A2FSQYZPML/>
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

There were again a couple of complains by Sashiko for the latest pull
request [1]. A couple of them are already handled by pending patches.
The remaining ones were aggregated in this PR.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206163954.1957972-1-sw%40simonwunderlich.de

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
Sven Eckelmann (3):
      batman-adv: tt: name TT response limit in check of response for other node
      batman-adv: bla: document missing primary interface in claim check
      batman-adv: dat: limit fallback requirement to broadcast ARP requests

 net/batman-adv/bridge_loop_avoidance.c | 5 +++--
 net/batman-adv/distributed-arp-table.c | 4 ++--
 net/batman-adv/translation-table.c     | 4 ++--
 3 files changed, 7 insertions(+), 6 deletions(-)
---
base-commit: 66887a4581c2d295353580db40606c37bd38cb7f
change-id: 20261207-shashiko-follow-up-2026-12-06-b178797814d4

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

