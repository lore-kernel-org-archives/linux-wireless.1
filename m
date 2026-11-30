Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031321;
	b=49B00gBCqZosCI2iu03MiWlF71rsh8QHccd3b/Kq2Jr1SgUHNRDSbMT9A0Ge/YfG5N08
	 m/CMASEaPXgzypzrgbvPwUTe3GgEISb7E+8Nnr8DmvnlMdwsi/T/nH+punUu7Ec6C7avg
	 VaFgrZolIHsHy51OomKwy5DC+3576ISgEVaX1BdJDADTDdTKrfBwGo+nJe+LZePDwlzrC
	 sd7fHRJbO1JxezQh9gbG9wa2h6kaII+qQ1tjw/LxlycXdjrojQsJ00zVeEoU/G9i6M2CY
	 TJnMML0M5PAoSf5Z+c2ptkurpbeBIjn9DHslW5s+M0rbebPXNV2oy++mUFikId0afHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=zssFYuat6IN8BTfgDUPdb4ivU220WwqdX/MCJwKaPTo=;
	b=1LVbgGa1qpoKyKcxwnsYhjWXGhkrPOmtQ+99vfPIIMnEvFImZw2TCY56geg0dn//X+SD
	 LXkr91VVTpCupU/msjAx1GCmAV7Mv1LQ8I5rNyY9mQCUivRJhhHXEVpcWbPTzok869SY5
	 ImTI6vo2FSHWJoS7eYAJjEBQbLXkurAspiHgW4kj/zvrv8Zi6jVJZP40T5xB0M4bSkReF
	 SwmsjtXy6LBhA+GN3Gqwn6YmubNpO6k2sCfZ6ku7xwR73P1ARb0/OxrPdox3eSNJ2FPrn
	 B6Kyi45zFu9KOVwMwsMrsCwM9T8SNhZ9qLa2EKRVcWldZkZlJEGUIRHZ3PucysWwRRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZHbuY2R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E97606A33C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E97606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZHbuY2R
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5eab93a9862so2528677e0c.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031317; cv=none;
        d=google.com; s=arc-20260327;
        b=LLKq3fyjlU0/chJ26H1pWBQlX1tFYMwC5zuGl6vOUMMIGHipxkFpyIl9EwnS09NdAS
         tIFYu8b45DmsMf7+C/HKbqfiQ3cGkqMObN5p/uEKGtSfGCpRdw6JavnwaxkLAuSod9S3
         FKmOlao7FvGjU2GGYI67L7/x7jqiYzlmoIcwnasTRtCSts73MSZQ+KMfqVHxhjZ1lRhY
         N4pgQReyBHG7ehCUnx3jGChMYxjZN+3ZVkItYhKjpxaSL9jtZRDefVHRC8/UM7hFu627
         7zUNFtOhz4a58XAIj+FWgQnl2FN7ey2YBGxR0k+taPLTv97elRJ9n8NosU6tMiujKUVk
         qdgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zssFYuat6IN8BTfgDUPdb4ivU220WwqdX/MCJwKaPTo=;
        fh=kiH9BsJ+TyHZ/0f9lp96S1R8k/374lMiI4doNuDXH6k=;
        b=HfoPD6ezn2n60D+hrxF9CVNILDJ8diMydGLM9nXRInmfaR2dq/mCDVA6J+Z2rHS8E9
         nXKwMpMMR7lUpd/O3RNBBNR5qD09OwUiF6QP+KJYNPjAuDGO9P5HHdKJu99CcIXqM+69
         etPiq7ywMVPRNJHk8+Wd4X9o69UW7BwQAAA62LRIyggTlG6aAVakQP8cGTig0PFIZEji
         Z18MkpRJmyJFbtdn2AmwmszP1bLjiSmzsIvaYyFb1DyQ7N+t4E8SsQq9FmSNa9/QI3No
         asuz0Po2vnYfv4h2eFIMqjxKA8K2Z/g3DNks17jGJG1+Vt/mR1wDNt6tw+0COwscz5V4
         O6jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031317; x=1796636117; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zssFYuat6IN8BTfgDUPdb4ivU220WwqdX/MCJwKaPTo=;
        b=bZHbuY2R2zMDkHQMoRBYtmIAsCx/uLvLY7qVczpI0poF/LtPf2wFUirmWQ8tvMtKOJ
         HL3to1UUcNXho1zGcM8hYjj3XjBEaLsQRgoTpaqeOzJz89mdb43VmF+ZGlVKihlE19Ni
         W2YX4qENOi6/FbkF7TdrL//ItCqj7NmNbgtSR6kBQzD9XRASpSUciwOEHfqd4e9Ci7lJ
         Mb6H/uB9jHyi6Z7Yj6Jzgnij9HTed+DMwN60K7kbaB6EX02jwLO0RJetxKk73rsQddBH
         fq5TvHU21hnNYB6q1qgyGQha84OnTIbUNHa8HmFQwkJawIUwThs4lMLakFCQBe0H63Gh
         CGEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031317; x=1796636117;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zssFYuat6IN8BTfgDUPdb4ivU220WwqdX/MCJwKaPTo=;
        b=pH8iarEH6+i4FsYVl+F8Dr7evzKvP1ZiF1kmObLw3yzUr3AOcSCsMVj/+ML8skh0ih
         iBkoGBUPwcVF5XCyMiZB9euSIkRqoefSsLA0uLkOvjxu1FnlcL59GiQJ8COedALvi6IZ
         3U2iZbdzBmANZoSwes1aCsvh1uTIXXEvW/jF8xthhVtDAkrZirUcbertM2Jokb4qRRf0
         prpDdGX0TSYfVymWINsrlV1uQGlEV5BTbtB7NS2l7uY0XF+tzqM4eibJiDnilOvu+nj3
         a/tYLxdcejTZSfVTPnfEVPNJywEE50AeFfnkG01jqfeyMh6rOY+enhW5gvbTBhB2NWaf
         XsVA==
X-Gm-Message-State: APuU4Z9Qi053WmctJ05qeCM4Ya3aJE2Ic6KITnb1xqpr4ZHxAFLBmgCg
	LvmtZPKW+VYwq6dDsLh+1/BLZ2gdV9mWrlk+nqvV4PC3HqTNsTXoSAH0swRZMfyMJWG9dFWF62Z
	+jBCUL1mvs2AXqhxiavUSKZEnA437DsXhHA==
X-Gm-Gg: AZFdTZe21kXsA4FlMSPISRcYm9p9HsoCJcqUSgDyXOQkjWmGYYAj6y4SK/J+OamZShy
	vUAfYZdWgo3yNFGpm/mL38d/pxU1xbkluM1lRx/LfbRkmprKBe0mwrwMloAqcBVoUMRS5xQu6aI
	Bv2lP8vICfHL28iu1vNG1j5CJFUXeSoHacf0tb8N6ScUDyvs1IytXvYKCWVfIPSV/xSks2TJyFO
	1dj4wcLlcmo8sKxMiXfFravu3JZqS4789WnhJaZ0dYrQF5vVNRsdaq6p6uoZoesoSIeI2ouLC1l
	fCyT7qTimDAwakEyZPkshuJD46Sp0XFKwHsW60CWPnU1QfK4WUFMTdv1pzOS6ANqXo4MwMvtGUd
	zXVohxqQ4GIkQDE/LEQ9HqChrdZoegkoa
X-Received: by 2002:a05:6122:c99:b0:5ea:a0d9:e5d6 with SMTP id
 71dfb90a1353d-5ee8af3d595mr16994684e0c.17.1796031317392; Mon, 30 Nov 2026
 01:35:17 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 01:35:16 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: pocj8ur4in@gmail.com
Date: Mon, 30 Nov 2026 01:35:16 -0800
X-Gm-Features: Aa3M54oEhquyDIbLqhlxSJCviCJXhm4NmoFaTI5PLKTY8KKPrercG8SDa6934vI
Message-ID: <CAGDrb2URfrZyNjtE+042m4X26dv=agGh3SZpMc+vOeiPzh2d9g@mail.gmail.com>
Subject: [PATCH wireless] wifi: cfg80211: restore all moved interfaces on
 netns errors
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Moving a netdev to another namespace unregisters and re-registers
its wireless_dev at the head of wdev_list. When a later move or
wiphy rename fails, the reverse undo walk restores its first entry,
which is again reinserted at the head. The walk then reaches the list
head and skips other interfaces that were already moved. The wiphy may
remain in the old namespace while those interfaces remain in the new
one.

Keep the failed entry as the undo boundary and walk forward with a
cached next pointer. This restores each successful move once despite
notifier-driven list changes and leaves the failed and unvisited
entries alone.

Fixes: 463d01832385 ("cfg80211: make aware of net namespaces")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
---
On arm64 QEMU/KVM with mac80211_hwsim and an injected -ENOMEM at an
interface move or wiphy rename boundary, the original 7.4-rc5
kernel failed rollback in five of eleven completed cases. The
changed kernel restored all moved interfaces in all eleven. A
hook-free image passed four normal movement and teardown cases.
These runs used down virtual interfaces; real allocation failures
and physical Wi-Fi devices were not tested.

 net/wireless/core.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index 4e39db0c595c..cba215215862 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -168,7 +168,7 @@ static int __cfg80211_switch_netns(struct
cfg80211_registered_device *rdev,
 				   struct net *net, bool force)
 {
 	struct net *old_net = wiphy_net(&rdev->wiphy);
-	struct wireless_dev *wdev, *tmp;
+	struct wireless_dev *wdev, *tmp, *stop;
 	int err = 0;

 	/* make the whole switch atomic for cfg80211_mutex holders, e.g. dumps */
@@ -218,16 +218,20 @@ static int __cfg80211_switch_netns(struct
cfg80211_registered_device *rdev,
 	if (!err || force)
 		return err;

-	/* set to the last one to undo all of them */
+	/* use the list head as the undo boundary */
 	wdev = list_entry(&rdev->wiphy.wdev_list, typeof(*wdev), list);
 undo:
 	/*
-	 * Move back everything, if this fails again (allocation failures)
-	 * then things get stuck in different network namespaces.
+	 * Move back previously moved interfaces. Moving a netdev reinserts
+	 * its wdev at the list head, so cache the next entry before moving it.
+	 * If undo fails, interfaces may remain in different namespaces.
 	 */
-	list_for_each_entry_continue_reverse(wdev, &rdev->wiphy.wdev_list,
-					     list)
+	stop = wdev;
+	list_for_each_entry_safe(wdev, tmp, &rdev->wiphy.wdev_list, list) {
+		if (wdev == stop)
+			break;
 		WARN_ON(cfg80211_switch_wdev_netns(wdev, old_net));
+	}

 	return err;
 }
-- 
2.55.0
