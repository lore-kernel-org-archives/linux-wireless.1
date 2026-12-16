Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429102;
	b=3EvgG96hdEIieAdNVZVQNKVaLfgT6Zlyv/6fHkXlbi5ad6RuupRmCvtMNLBN1SsyJNMl
	 IwvaUeVfaQaOtdcxXK90lPr1kfPBE/8kGLG9TAiLvY6HzXxoN3FoWLNQk0r0VXMV1gd4t
	 +z+9OK91h9vlZkjVkDNAYayi0NEW3QQ20PvCQlKPjsv4CcSxHuO0bkEyeTACcK71RzP+k
	 +jA7cJZoTCjYndkXHznTWabRFjjKQP9hRwUSsHedRKv1TFL4Tyt6yQWlNAIL8rmkXq6vi
	 BGJqwxgX8/ALRUOECdqvT7mgifleL0wYQpN8ogOqsBMMA74gNqe/eFuXHrOVaEJX2nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/5J2tTrnx8XvmWewgJU6j3Idrxo7Q4i4G8nRyPtOK+w=;
	b=jG0I1EFE1RqseYuEaTZWlm8y97w1NpeQUJAswG0K7u1c69pv6Bg6VFPimYz8WdT0LulI
	 PKSSZ26zqfgRhU79+v/KtPFXo8v/tnGAtvTzTPN/NjCY8vx8Lp605EU8Woacf+VtTPReM
	 LQrhxOB+70/9p9Gv2WxZ1gZ+wDhTKR2xQYcVJ0xaiMEVFMKmWRwvWXP2rRoS0iSGFJUJn
	 UGP7VFp0rixRPJmboFo2lWWchD8nKkBlRgJonxhHUvuwY4zaBN/IHKTFPTuULwcVJUXLC
	 k22AuMc0KbWdeua0Lf7QMOpw3+USs0uxYMMa/PBJH1bXWUWQyFBWIJ20IM5Vrv8XyDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okzYhPbF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E835606A320
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 13:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E835606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okzYhPbF
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923e8083cc7so16029836d6.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:51:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429101; cv=none;
        d=google.com; s=arc-20260327;
        b=TYwWVFN6xGDi6kGahDueSiM0BUc6Vr2Tww0CrEdQzBmUycV3l5tZZC/NPNuzTrYiW4
         qMO9O7uEZp+4m68vJrVGWkpya3FaBz0aEGkEFLVD9VVbo+GtkEuO64vv+4d5x75hcQ0f
         ug14M0tNZbU0bb4yfmUZDQiVgaihaIt1dB7iPgJXYYaGIC+KhWsCU9373GJbHcDQ3Au/
         30wD6AAiERnZq//k1fXfn62dkt43k7hmI/FDEsRt1PYm6Nq/KL6zYYqlL4RNsbicyCIG
         +GQLMHHCzK9IK33DaOGs2C+uCd5Z9QgeOmXCD2HNnkhdAHgcB37IPJ1ouc2x5dm5d7GW
         VeMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/5J2tTrnx8XvmWewgJU6j3Idrxo7Q4i4G8nRyPtOK+w=;
        fh=PkwnLaGTEOi8Vmf/5pXV+dfCAZBK6KTP773n7rTxt7A=;
        b=NbwPwd3KkBMR0TuVaFa8KsG54xK8bL5Gq40y+pn3Mgjzh691fWk5kzu8kULoJ9TRO3
         MNshIsFb+asyKDcALSqyV0W2vHOzJcdMuqpMttB9SkSa5wUqeuQoL6WGGHwfIO/Puyil
         VDxQN5YGFDeavhrSh9BYKfoNdupItyw+G78qkUzVZpMtl50k5g3khtGHG9Zton19/uZo
         HG08MXzfAgijeoMof9HOUv5Sg8lTnVTsjYpuWWGhNfSBfMu3JQNLoOTutUitVFHmIzB0
         I1GKW5CdGpRtzGp/4PI9Hsa0tp5q3IxzljxITbCIUr3k6FYXHRPDfDV3D7OJHE/xnBUc
         9Ttg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429101; x=1798033901; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5J2tTrnx8XvmWewgJU6j3Idrxo7Q4i4G8nRyPtOK+w=;
        b=okzYhPbF2WcpqOSNS5fG9tweNmhWKIFKqkPflirZbBN+UMZRClMqqkXumbkMnX+c1L
         JnoQsyl5bUsuY8DmQspSWkPgVh1ZvqqzbikDPIduteATqlKWkZo7t4PHa35I6L+uZXsr
         nRSur320Ni4Z4ijo4xP+e0btVxeGac57ezNM0nZvtks2A2HS2hLKT97yHDjAoXFqy7uB
         glr65g+9JhyKN/wA45ZxIgEu4lEqjgy9J6dTVuyxt793JUFHakiKNhrtQypWaZh73Vym
         H97gtRbuN3IKeP3oeovtgHLUUIvsJ2AxHCvJGibdKvwi49n++5LjPFqpDI2CelNIoEX4
         JmEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429101; x=1798033901;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/5J2tTrnx8XvmWewgJU6j3Idrxo7Q4i4G8nRyPtOK+w=;
        b=gtGv7suf4Mnpi53jjXCgPx6IOC6ztFfZpz+WcLoKZ+n71qrFLPYupNmaS6Bt+4ZSpU
         ZtGpSkHDUDNfxnUiXMUx9Zh8hSkPGs/tMGnyZGoA0QaxjcG0CaTNm8yCKwqRB684cPv4
         pQcyd7mn8aN/Gj/iMnoMCcG1QgJvmQqaHXjY036j3y6UGXd/7/zM8n5i6N0FVA4yH9US
         mtU2i+rjXO2bvHWZ6Lhzw59CbsADCMbxrSwBqjs6p8DymurfeDbKscEgMEpSh3qDWu9/
         ZwPWWFUL85W+H7e3QeDI/KQYyttr6zn/u6CC4f6/YRZ5yKB5gfvE48eqEJl/9lpye7Pe
         zlzw==
X-Gm-Message-State: AB4q+uFE0BCRo8qwlk7j91MTL6dwsrt4f434KU3hYU3Y3HHggrpbS0hQ
	N5vXkluaHvA26GjvxYjxBimUrhrIMyoMrmLuzBCbVBf/WFe4z4q59baMuMv0BVAgCzxK42G0L6f
	fLnjSneD2LQ8PxnzFPWYIsISecLuHTHk=
X-Gm-Gg: AZFdTZcErjwbQ03gR2ZFP7hlyXQuGRwsT+o0f4qswJGBBIHgSOhsl1kjijQOvbgCDpE
	r9Yic4h+wZ7/SMs+kC+OjEA9Y2EHsYcB4f6CWoRkREzfGeSNpeCp9ip+UsrwcAP6lZXKwldN3nU
	ML5cMFVqJFns/xC5pkQhViamadzIBL8k4v4Vk4JwiIYlOTRg6tqPlwqZ5P1540K8PFyoj0u6DNR
	C1GoH9xrS8FBFOBERrCrW1vU2OSJ2q1ozmRiFfxWGEwSORnpLl4EHsN5k/q7sFoW4CKzJrNgeUf
	a46Gt9SinQK9LUAYNRi1osW34JBkFogYdO7tmaGWoXqup5lBrrF5Btx/HIHJDfjbjbwRVC5BnZQ
	HUOwpIdqmGv+RRtp5Yf9gayJ/gv/kVW/EuxWknHIfLWxV3rzok9SHEeXVnUM=
X-Received: by 2002:a05:6214:4a83:b0:921:c407:de43 with SMTP id
 6a1803df08f44-9243588168dmr46876776d6.28.1797429101068; Wed, 16 Dec 2026
 05:51:41 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 05:51:40 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 08:39:24 -0500
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 16 Dec 2026 05:38:58 -0800
From: Yue Sun <samsun1006219@gmail.com>
Date: Wed, 16 Dec 2026 05:51:40 -0800
X-Gm-Features: Aa3M54pYl4gTrBDLvcCcwleyXvztTFTlAEbKld7S20tPPSd3uengt_0v0Wknmg8
Message-ID: <CAEkJfYM85fmpQB2NK2zaFqPpxo_m37CjiypnLku2QNhXZFhAQw@mail.gmail.com>
Subject: [PATCH] wifi: nl80211: check netlink credentials for wiphy moves
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, maoyi.xie@ntu.edu.sg
Content-Type: text/plain; charset="UTF-8"

GENL_UNS_ADMIN_PERM checks CAP_NET_ADMIN in the network namespace of
the socket. For a wiphy move, nl80211_wiphy_netns() checks the target
namespace separately. Its ns_capable() check covers only the sender.
The move can succeed when the sender is authorized in the target
namespace but the socket opener is not.

Use netlink_ns_capable() for the target check, as in
rtnl_link_get_net_capable(). This checks both the socket opener and
the sender for messages with an implicit destination. Messages with
an explicit destination retain the existing sender check.

AI-assisted code review identified the discrepancy. A QEMU test on
Linux 7.4-rc7 reproduced the move. The patched kernel rejected the
same request and allowed ordinary moves with mac80211_hwsim. No
physical wireless device was tested.

Fixes: 15994bb0cbb8 ("wifi: nl80211: require CAP_NET_ADMIN over the
target netns in SET_WIPHY_NETNS")
Cc: stable@vger.kernel.org
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
The reproducer is available to maintainers privately. AI tools helped
review the checks and draft the change and commit message. Codex also
checked the submission and rebuilt nl80211.o with Clang 18 and W=1.

 net/wireless/nl80211.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 1059c4aa539f..10db9f5dd7e2 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -14879,14 +14879,10 @@ static int nl80211_wiphy_netns(struct
sk_buff *skb, struct genl_info *info)
 		return PTR_ERR(net);

 	/*
-	 * The caller already has CAP_NET_ADMIN over the source netns
-	 * (enforced by GENL_UNS_ADMIN_PERM on the genl op). Mirror the
-	 * convention used by net/core/rtnetlink.c::rtnl_get_net_ns_capable()
-	 * and require CAP_NET_ADMIN over the target netns as well, so that
-	 * a caller that is privileged in their own user namespace cannot
-	 * push a wiphy into a netns where they have no privilege.
+	 * GENL_UNS_ADMIN_PERM checks CAP_NET_ADMIN in the source netns.
+	 * Check the netlink credentials in the target netns as well.
 	 */
-	if (!ns_capable(net->user_ns, CAP_NET_ADMIN)) {
+	if (!netlink_ns_capable(skb, net->user_ns, CAP_NET_ADMIN)) {
 		put_net(net);
 		return -EPERM;
 	}

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
