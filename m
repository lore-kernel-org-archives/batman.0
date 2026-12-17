Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07F2606A31D
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 12:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=JdEFMf0N
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 8C920848D8
	for <batman@archiver.kernel.org>; Thu, 17 Dec 2026 13:20:04 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1797510004;
 b=w3w7V7pTrqkz1/GVb4b6BEKlfvN3fAAVK5BLIMhaB0yOQEYYYaZFASZvPvlseLamfYnhz
 ZFgTWoytYOFeVujgcuP/yGg+yXXlpZwoWspxhbcCz9iVtijSdAroH8hFrY2ukr8oInCmo62
 x2nJVLSBr5/yej48SA9y0v1+oFZhiG0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1797510004; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=289ftPthtlEIQY9SD0DaifWJ4SxIg99DApEHTHBhyO4=;
 b=2UqPyTAKwe4QPQ69eDosXPapYrvaEzZ73RhsbSi3PMbGxOlkvUMwlBUs3G7vlQBX6xszS
 8xejK9GubXBAkz2836kc2B1yAaM3cnOC1qPkx7BQLwqBA+qXK+SnvSSZVE3vLCDicCK6WWm
 bivut2klolW7+fitUiqkOjcLOYPcIXw=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org
 [IPv6:2a00:17d8:100::8b1])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 5E9568454A
	for <b.a.t.m.a.n@lists.open-mesh.org>; Thu, 17 Dec 2026 13:19:38 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1797509989;
	b=AQHINyIT+YrmrcA9sjy+U7X+hPbfjfDLBtO7AUuqMDbVhW4S7e76OTgdhDbIuhPZHX+sSv
	MZI/P+isCzfKlee1ywjNJ+S9qVTWlibWf/seHN6iZ99dAFtHVOphqYe6QTwdoAFvX4b4jo
	FiprLafNvwxWSzu4qL9NBFM4AWlYQCo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1797509989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=289ftPthtlEIQY9SD0DaifWJ4SxIg99DApEHTHBhyO4=;
	b=vk0g/hil6MN8Yzj+UxXXrkyptkEbf5R/18XUkUi/FLudnH8VSohHkR+ll/gcaNy1V7Usj7
	ND+kpPZJ7BcAwu40uq/FXqLnz3qhGrSC0bn69lYnTd3PZKlxGxPaycYDCZJoOSVIp3uRGw
	X49xVFZLiJmhaBwLjzdOMtfYWKc3F28=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=JdEFMf0N;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 2a00:17d8:100::8b1 as permitted sender) smtp.mailfrom=sven@narfation.org;
	dmarc=pass (policy=none) header.from=narfation.org
Received: by dvalin.narfation.org (Postfix) id C839B1FE39;
	Thu, 17 Dec 2026 12:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797509975;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=289ftPthtlEIQY9SD0DaifWJ4SxIg99DApEHTHBhyO4=;
	b=JdEFMf0NJ1HEg/Azj7qy/RzT/uz6gSnC1zelJSC9ZPWdp/Hd4gFaV+4iX9P0G+UcpH4F54
	91FGUAip/eraeiU3uXh/hdXwCtE5QoNRn+MZhFWypNoIqtI3p6aeznpPYTUVN4i0P6E8HX
	P2+hixQro94OXo7hXIavcXimdWLzRlI=
From: Sven Eckelmann <sven@narfation.org>
Subject: [PATCH batadv v2 0/6] batman-adv: tt: fix size limits of the TT
 changes
Date: Thu, 17 Dec 2026 13:19:30 +0100
Message-Id: 
 <20261217-tt-fallback-overfull-tvlv-v2-0-dc0e7e9f1e51@narfation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFLTI2sC/42PwQ6CMBBEf4Xs2TW0JYR48j8MhwW2UG2oaUuDI
 fy7BX/A40zezOxuENgbDnArNvCcTDBuzkJeCugnmkdGM2QNspS1kEJhjKjJ2o76F7rEXi/WYkw
 2YamVFopYc1VDzr89a7Oe3Q/oKNKQoP35Yeme3Mej+CAnE6Lzn/OIJE7+j70kUCDVQ9MoIavM3
 mfymmL+4Or8CO2+71+wtl1U4AAAAA==
X-Change-ID: 20261213-tt-fallback-overfull-tvlv-0f3f13aefe46
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3596; i=sven@narfation.org;
 h=from:subject:message-id; bh=R3AQZfEQ8J1Yg0CGhz4sSj+BMWB2E6L/EIMSqbMdq0w=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNnKl0NWNC84nmDpLLanUksn/Z2fv92UD3s0bl0WP3jU+
 MCq/b3PO0pZGMS4GGTFFFn2XMk/v5n9rfznaR+PwsxhZQIZwsDFKQATaRFkZJhU+kMkytL4Lw/7
 zMRZ2/3OnLp0iKVngtSnxS+iwrbu+vOOkeFW3bzV5c1HV/6yr7AyfnRT3idnOf9R9tA9krLWp+3
 MxPgA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: 7NDRQAL42DG4NCWQW6UQMWDIOUQIYYZS
X-Message-ID-Hash: 7NDRQAL42DG4NCWQW6UQMWDIOUQIYYZS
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/7NDRQAL42DG4NCWQW6UQMWDIOUQIYYZS/>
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

batadv_tt_tvlv_container_update() checks the TT changes only against the
MTU of the mesh interface. But the same changes are sent in two packets
with different limits:

- OGM: Never fragmented. Must fit in the smallest MTU of the active hard
  interfaces
- TT responses: kept changeset from last TTVN commit. Can be fragmented.
  Must fit in batadv_tt_transmit_size_max().

The mesh MTU is the right limit for neither of them. It ignores the headers
around the changes. With fragmentation, it is 1500 by default, even on hard
interfaces with a 1500 MTU. The OGM or the TT response can then be too
large to be sent.

- Patch 1 leaves the changes out of the OGM when they don't fit. The other
  nodes then request them.
- Patch 3 rebuilds the TT container when the limit shrinks while the
  changes are still repeated in the OGMs.
- Patch 5 sends the full table when the kept changes don't fit in a TT
  response.
- Patch 6 limits the kept changes by the TT response size instead of the
  mesh MTU. With fragmentation, they can use a TT TVLV of up to 20136
  bytes. The whole OGM is now limited to the mesh MTU.

Patches 2 and 4 prepare patches 3 and 5.

Not covered: the VLAN headers alone might still not fit in an OGM.

Reported by Sashiko:
https://sashiko.dev/#/bug/linux-ca3ee971-2b2a-44c6-baca-30b9d85f1424

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
Changes in v2:
- Split into 6 patches
- Limit the OGM by the smallest MTU of the active hard interfaces, not only
  by the 16 bit TVLV length. OGMs are never fragmented (patch 1).
- Reserve the maximum size of the GW, DAT and MCAST containers instead of
  the size of the registered ones. They can be registered while the TT
  container with the changes is still repeated. DAT and MCAST only count
  when they are built. Drop batadv_tvlv_container_ogm_room() (patch 1).
- Keep the changes for TT responses when they don't fit in the OGM. The
  other nodes request them instead of the full table (patch 1).
- Report failures of batadv_tvlv_container_register() (new patch 2).
- Rebuild the TT container when the OGM limit shrinks (new patch 3).
- Check the size limit only after VLANs without entries are left out
  (patch 4).
- Limit the kept changes in a TT response by
  batadv_tt_transmit_size_max() instead of U16_MAX. Send the full table
  when they don't fit (patch 5).
- Limit the kept changes by the TT response size instead of the mesh MTU
  (new patch 6).
- Link to v1: https://patch.msgid.link/20261213-tt-fallback-overfull-tvlv-v1-1-a6d883124213@narfation.org

---
Sven Eckelmann (6):
      batman-adv: tt: avoid OGMs larger than the hard interface MTU
      batman-adv: tvlv: report failure of batadv_tvlv_container_register()
      batman-adv: tt: rebuild TT container when the OGM limit shrinks
      batman-adv: tt: add size limit to batadv_tt_prepare_tvlv_local_data()
      batman-adv: tt: avoid oversized TT responses for local changes
      batman-adv: tt: limit kept changes by the TT response size

 net/batman-adv/hard-interface.c    |   2 +
 net/batman-adv/mesh-interface.c    |   1 +
 net/batman-adv/translation-table.c | 183 ++++++++++++++++++++++++++++++-------
 net/batman-adv/tvlv.c              |  15 ++-
 net/batman-adv/tvlv.h              |   6 +-
 net/batman-adv/types.h             |  12 +++
 6 files changed, 178 insertions(+), 41 deletions(-)
---
base-commit: 61e708e14d1e07c1cdd20923c17ffcfa5b71151b
change-id: 20261213-tt-fallback-overfull-tvlv-0f3f13aefe46

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

