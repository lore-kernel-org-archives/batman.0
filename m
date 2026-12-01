Received: from diktynna.open-mesh.org (diktynna.open-mesh.org [136.243.236.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDD2606A31A
	for <batman@archiver.kernel.org>; Tue,  1 Dec 2026 18:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=ZcCYlogG
Received: from diktynna.open-mesh.org (localhost [IPv6:::1])
	by diktynna.open-mesh.org (Postfix) with ESMTP id 3D3BA84284
	for <batman@archiver.kernel.org>; Tue, 01 Dec 2026 19:30:42 +0100 (CET)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=open-mesh.org; s=20121;
 t=1796149842;
 b=O7Y7HYrMm6DUgiU1kTjNNEQ3xWacZp7Zy0ch9IsT7gJRlzgadZomZ5msonF/jnDxWQKfo
 gysUR5mV0LylimujJiAscyi/TZ1CmycAOaaibISArxY6FBrE2FrATE6GBhjfs2hkLbJLAZ1
 fgn540vr6jVN40MVBsf6DEAJ9KsBtt8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=open-mesh.org; s=20121; t=1796149842; h=from : sender : reply-to :
 subject : date : message-id : to : cc : mime-version : content-type :
 content-transfer-encoding : content-id : content-description :
 resent-date : resent-from : resent-sender : resent-to : resent-cc :
 resent-message-id : in-reply-to : references : list-id : list-help :
 list-unsubscribe : list-subscribe : list-post : list-owner :
 list-archive; bh=/uw4Kl4a7m/MglLkh9eFhXJ427J/4BdIBGsISltHrRo=;
 b=2awAwyeg8R8KbtBTcU3g3UK/DbL5EV3f62eNk6mGXgfxI/cLsZQ5mVWbq7vz/Kbx637tN
 fvJOTDetLrWKybCMIrOOSxdflnmlrDyI/u6Jgt2Hm76h5bjsMgC2huIo8A5CEOJHvzbZN7g
 GPzAGPvrTDZN/bFuR8foHwR9qV1VCf4=
ARC-Authentication-Results: i=2; open-mesh.org;
 dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass header.from=narfation.org policy.dmarc=none
Authentication-Results: open-mesh.org; dkim=pass header.d=narfation.org;
 arc=pass;
 dmarc=pass (Used From Domain Record) header.from=narfation.org policy.dmarc=none
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	by diktynna.open-mesh.org (Postfix) with UTF8SMTPS id 1115D8115C
	for <b.a.t.m.a.n@lists.open-mesh.org>; Tue, 01 Dec 2026 19:30:33 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; d=open-mesh.org; s=20121; cv=none; t=1796149834;
	b=AH0WKhnFQZo5Y0arZWKZ0Pfnedj+BxlkUae/WgqGyAVIYZQfvPhDyDANp5NOC9QoKeauBf
	RdHXQ03va3h3J+eRwwoyHuJQ3ZgM3OKM6ZQlUSjSc1cghShAD6oZwAUo+X1blxZGVro1Vm
	ZtoC+MwxyKFn3B5MXFsBy2+ZRbqyIWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=open-mesh.org;
	s=20121; t=1796149834;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:dkim-signature;
	bh=/uw4Kl4a7m/MglLkh9eFhXJ427J/4BdIBGsISltHrRo=;
	b=3tnN7Pj/DvsVW6RyHTdBl4ucrb+9pVu3uPF6VZohAfRoGrlNNnO3c2UkFoz7nowVhEXs4S
	UrcqHlx3tkEHr66xg37ssRiY++fPjWlQyI06r/PzF4ERf++IkOx65vZzCpbwiMYnDBkE4I
	Bay9R4sfAr/vuWIweQ2OZIAgQjEnn0A=
ARC-Authentication-Results: i=1;
	diktynna.open-mesh.org;
	dkim=pass header.d=narfation.org header.s=20121 header.b=ZcCYlogG;
	dmarc=pass (policy=none) header.from=narfation.org;
	spf=pass (diktynna.open-mesh.org: domain of sven@narfation.org designates
 213.160.73.56 as permitted sender) smtp.mailfrom=sven@narfation.org
Received: by dvalin.narfation.org (Postfix) id 073FF20241;
	Tue, 01 Dec 2026 18:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1796149833;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/uw4Kl4a7m/MglLkh9eFhXJ427J/4BdIBGsISltHrRo=;
	b=ZcCYlogGmMVMYwkpdQmKWYwYQO+EwyGq8iJOrOwTjlrzXy2NJ5qLSB7BABE1jerVE8t9Ax
	eAvvBmrne43H3Rdp2FhuduTUcHMMWgiwzdJP7zEa2zVpXeVDk95jMw5Qzr73UvL5atV9T6
	QdB9EyJJResW6JNjLEl+RAFEzg7+mTc=
From: Sven Eckelmann <sven@narfation.org>
Date: Tue, 01 Dec 2026 19:30:29 +0100
Subject: [PATCH batadv] batman-adv: Drop support for Linux < 6.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-compat-6-1-removal-v1-1-c8e35c1cb621@narfation.org>
X-B4-Tracking: v=1; b=H4sIAEQSD2sC/yWMwQrCMBAFf6Xs2YWmYCj+injYJK+6YpuSpEEo/
 XejHmdgZqeMpMh06XZKqJo1Lg3MqSP/kOUO1tCYhn6wxvRn9nFepbBlwwlzrPLicQowFqMAjlq
 4Jkz6/k2v5KRIqHT7+7y5J3z5Huk4PoppLcR+AAAA
X-Change-ID: 20261105-compat-6-1-removal-8fde16e8aeeb
To: b.a.t.m.a.n@lists.open-mesh.org
Cc: Sven Eckelmann <sven@narfation.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4877; i=sven@narfation.org;
 h=from:subject:message-id; bh=nsg9rmzXlj0QY28J2E1vhNKnWuquYmB6IaESNEb1xbs=;
 b=owGbwMvMwCXmy1+ufVnk62nG02pJDNn8Qq6Mm8ubLmqzrlGPXRBx93XySs/43R58RiXnJiu92
 nMpzuxdRykLgxgXg6yYIsueK/nnN7O/lf887eNRmDmsTCBDGLg4BWAiciEM/6zi65Mvyy1f+TV1
 g0G3qEuEUMSS37VsN5+vbFb59dxh4QlGhrb7W2WEVi8yFzI6+F31yKnwAo1zrEZ8f3Qf357O7d4
 UzwsA
X-Developer-Key: i=sven@narfation.org; a=openpgp;
 fpr=522D7163831C73A635D12FE5EC371482956781AF
Message-ID-Hash: GVGZXS3TA7GEEMMSWYFET7KEN6AVTY6G
X-Message-ID-Hash: GVGZXS3TA7GEEMMSWYFET7KEN6AVTY6G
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
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/message/GVGZXS3TA7GEEMMSWYFET7KEN6AVTY6G/>
List-Archive: 
 <https://lists.open-mesh.org/mailman3/hyperkitty/list/b.a.t.m.a.n@lists.open-mesh.org/>
List-Help: <mailto:b.a.t.m.a.n-request@lists.open-mesh.org?subject=help>
List-Owner: <mailto:b.a.t.m.a.n-owner@lists.open-mesh.org>
List-Post: <mailto:b.a.t.m.a.n@lists.open-mesh.org>
List-Subscribe: <mailto:b.a.t.m.a.n-join@lists.open-mesh.org>
X-Spam-Status: No, score=-23.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Linux Kernel 5.15 reached its end of life [1] after 5 years. Instead it
is recommended to use at least kernel 6.1. It is also nearly 4 years old
but still maintained by the stable kernel team. All older kernels (5.18 -
v6.0) will be dropped to reduce the support overhead.

[1] https://git.kernel.org/pub/scm/docs/kernel/website.git/commit/?id=88ab2aae5c0a747cc7cc5277466a24a99368e3d1

Signed-off-by: Sven Eckelmann <sven@narfation.org>
---
 README.external.rst                   |  2 +-
 compat-include/linux/netdevice.h      | 10 ----------
 compat-include/linux/overflow.h       | 17 -----------------
 compat-include/linux/string_choices.h |  2 --
 compat-include/linux/tracepoint.h     | 17 -----------------
 net/batman-adv/netlink.c              |  2 --
 6 files changed, 1 insertion(+), 49 deletions(-)

diff --git a/README.external.rst b/README.external.rst
index 6f78ef6b..d835787b 100644
--- a/README.external.rst
+++ b/README.external.rst
@@ -12,7 +12,7 @@ and as an external module. The external  module   allows  to  get
 new    features without  upgrading  to  a  newer  kernel  version
 and to get batman-adv specific bug fixes for  kernels  that   are
 not   supported   anymore.  It compiles  against  and should work
-with  Linux 5.18  -   7.4.  Supporting  older  versions  is   not
+with  Linux 6.1   -   7.4.  Supporting  older  versions  is   not
 planned,  but it's probably easy to backport it. If you work on a
 backport, feel free to contact us.  :-)
 
diff --git a/compat-include/linux/netdevice.h b/compat-include/linux/netdevice.h
index 992f1dcf..bdf4aff8 100644
--- a/compat-include/linux/netdevice.h
+++ b/compat-include/linux/netdevice.h
@@ -6,16 +6,6 @@
 #include <linux/version.h>
 #include_next <linux/netdevice.h>
 
-#if LINUX_VERSION_IS_LESS(6, 0, 0)
-
-#define netdev_hold(__dev, __tracker, __gfp) \
-	dev_hold_track(__dev, __tracker, __gfp)
-
-#define netdev_put(__dev, __tracker) \
-	dev_put_track(__dev, __tracker)
-
-#endif /* LINUX_VERSION_IS_LESS(6, 0, 0) */
-
 #if LINUX_VERSION_IS_LESS(6, 15, 0) && \
     !(LINUX_VERSION_IS_GEQ(6, 12, 114) && LINUX_VERSION_IS_LESS(6, 13, 0))
 
diff --git a/compat-include/linux/overflow.h b/compat-include/linux/overflow.h
deleted file mode 100644
index 0e9ee79f..00000000
--- a/compat-include/linux/overflow.h
+++ /dev/null
@@ -1,17 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-
-#ifndef _NET_BATMAN_ADV_COMPAT_LINUX_OVERFLOW_H_
-#define _NET_BATMAN_ADV_COMPAT_LINUX_OVERFLOW_H_
-
-#include <linux/version.h>
-#include_next <linux/overflow.h>
-
-#if LINUX_VERSION_IS_LESS(6, 1, 0)
-
-#undef check_add_overflow
-#define check_add_overflow(a, b, d)	\
-	__must_check_overflow(__builtin_add_overflow(a, b, d))
-
-#endif /* LINUX_VERSION_IS_LESS(6, 1, 0) */
-
-#endif	/* _NET_BATMAN_ADV_COMPAT_LINUX_OVERFLOW_H_ */
diff --git a/compat-include/linux/string_choices.h b/compat-include/linux/string_choices.h
index ff9783d0..5090342f 100644
--- a/compat-include/linux/string_choices.h
+++ b/compat-include/linux/string_choices.h
@@ -6,8 +6,6 @@
 #include <linux/version.h>
 #if LINUX_VERSION_IS_GEQ(6, 5, 0)
 #include_next <linux/string_choices.h>
-#elif LINUX_VERSION_IS_GEQ(5, 18, 0)
-#include <linux/string_helpers.h>
 #endif
 
 #endif /* _NET_BATMAN_ADV_COMPAT_LINUX_STRING_CHOICES_H_ */
diff --git a/compat-include/linux/tracepoint.h b/compat-include/linux/tracepoint.h
deleted file mode 100644
index 919535a5..00000000
--- a/compat-include/linux/tracepoint.h
+++ /dev/null
@@ -1,17 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-
-#ifndef _NET_BATMAN_ADV_COMPAT_LINUX_TRACEPOINT_H_
-#define _NET_BATMAN_ADV_COMPAT_LINUX_TRACEPOINT_H_
-
-#include <linux/version.h>
-#include_next <linux/tracepoint.h>
-
-#if LINUX_VERSION_IS_LESS(6, 0, 0)
-
-#define __vstring(item, fmt, ap) __dynamic_array(char, item, 256)
-#define __assign_vstr(dst, fmt, va) \
-	WARN_ON_ONCE(vsnprintf(__get_dynamic_array(dst), 256, fmt, *va) >= 256)
-
-#endif /* LINUX_VERSION_IS_LESS(6, 0, 0) */
-
-#endif	/* _NET_BATMAN_ADV_COMPAT_LINUX_TRACEPOINT_H_ */
diff --git a/net/batman-adv/netlink.c b/net/batman-adv/netlink.c
index 38adcc1d..36166037 100644
--- a/net/batman-adv/netlink.c
+++ b/net/batman-adv/netlink.c
@@ -1549,9 +1549,7 @@ struct genl_family batadv_netlink_family __ro_after_init = {
 	.module = THIS_MODULE,
 	.small_ops = batadv_netlink_ops,
 	.n_small_ops = ARRAY_SIZE(batadv_netlink_ops),
-#if LINUX_VERSION_IS_GEQ(6, 1, 0) // UGLY_HACK_NEW
 	.resv_start_op = BATADV_CMD_SET_VLAN + 1,
-#endif // UGLY_HACK_STOP
 	.mcgrps = batadv_netlink_mcgrps,
 	.n_mcgrps = ARRAY_SIZE(batadv_netlink_mcgrps),
 };

---
base-commit: 11431b38d0cd787a2e988416e7086dc1cf225055
change-id: 20261105-compat-6-1-removal-8fde16e8aeeb

Best regards,
--  
Sven Eckelmann <sven@narfation.org>

