Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768202;
	b=T4Ud6BuUwOZrsQjXuxAmZRVbkYzUXkFG1wDksdm8TJrZujN+mH7Gh8WfAHfpKAAiwoRb
	 ADXAn4gm/U4rz07MJD8kvcb3c8b5un1qsyE4/cSop/cbrQopfhSG1ZwdVNKZy9rzCtnSQ
	 QwFVg6s6BszhyQNS8uL2LYHmgWlNO8Sd4vIi8+9F/rBN6tLDQWt0uH/j+N7QKMpeSCTTE
	 zEtIl/jXRZtWeitdx/l7HT7O2WG2KIVdz07Gqm6BSJO0FwCOs4CgDBwx3aPeSVK+Q4QAV
	 VrNMtYPV2U4nWCiZFLJrsLd+/ecKb4JL5vFFZ6xkW9GH6G169PIE+UrJTHusnGW7r0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G4aCD0+lvESobfN0LqkI9YfsgpW/a/E2dnDLye0OQyQ=;
	b=d32d3VCVSQIhoZqPHJDRiX/ZjXJ8v/OQ3D9aH9917tsG5iLlUPQvXo31YShAjAwOxLBC
	 i/mep0jglDRxhb1zHm8Z92dRA5cFZYPnhmmFES3xObbXyaJ+gBVp/Uq/F1NGbUGJYxkg3
	 wJMz2x8uJWD6GRjef7Rb/deD7Bxuz7FgZkMBD24XxCHHpLmi1uTb9srBkmQqnrxcn1wVU
	 5asrK8d6uQxgybw9aFgDyBelURSeo482ZLOsuraPzud5L+l265E/bH2yFocxwVOuAnbFx
	 ZHWewGrWGDF/KvqD+WS2/Dd5DKbrORy/yG2I4nYw+TdCW5ku+gS0sb0vbJG43p+L5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAm2ODmR;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B568606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 22:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B568606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAm2ODmR
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so154292b3a.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 14:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796768202; x=1797373002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G4aCD0+lvESobfN0LqkI9YfsgpW/a/E2dnDLye0OQyQ=;
        b=dAm2ODmR/zwM2tcifELPWNL0pnzYBEqFbhHyKhb6zau90cEX5uk+l4Nr9GucaJAXmv
         S6O0yVE6HbqDQMpJTfx981x5VQnHbX87GCThqXpqNphFSPBKv2eRSDAlnHfLD3GS3q+K
         fc+tG3JZMyJXZg8e24/bAG25S9B29DPSFglpIKrJqeBpnwL0T2979CAeTT3z9jIwezHc
         Q3TA/WbSHPY/dvDnEMAoAdBSV5dPOOCnHk+CGapsXX422oEHvsdmzbOz/xXHrPy3InFV
         PThWd7gmy0Nj2EU/UltCBQ12IgSVMupk12mQAts8nvml1ZpW2nxFO3fTa6BNHf1D1q8T
         SWVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768202; x=1797373002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G4aCD0+lvESobfN0LqkI9YfsgpW/a/E2dnDLye0OQyQ=;
        b=hY9OtjtBaSkhYyi0iQm4uq8obigztNNrmF3safSwguemTrCf1tP9fGn1KoRE/O6yj4
         dmLMOqqYbxinM7h2WYBGY4BTKdoXm79eyfN1KMp1Z2rcLGRH4nF6iBIeJS5APZr7NqDd
         m/emDe2TaHHdwB8Z4iyXeh+W5AxZexNbzeWZ0oRuL/frwfGf6yZBq3FwkgatmoRkX2m+
         Qynry5vnbNkDm021HUIJzPc/qHviEyVLV3YfSuGoU8hxgWoOq7OgzslNtzxRPE6Mrm4/
         yEwQwJgvj5+meHI6qpwblrFUpRi3lFaTJ5CFGCY2d81U3ix4mUipvvIxhmVSDqyaFNsS
         2XYQ==
X-Forwarded-Encrypted: i=1; AL+hErG4/yjwwDZBTplmQUuXXfbKuyFh11SLVCNZH812nIkOGDGHJWOxlAJUXklNgXj5QO2V23PLZ07E1NM+j2uodA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNWkXo70yOJiOvwSOX+IOaJmkqUkaAo8lz+Pjz8kg0boT9UZTF
	whjFO7RWdxzrTmCATySy2ktOziFK9sZSgUTmNqjtxnkBTu6mcPdbcSTP
X-Gm-Gg: AZFdTZeC5c2B47+Q8hmLpsIBnfHH5BqrtV1DVI+uhgrAA9vrkBKnEQ7wcSVBOCsmyBs
	Rq/Nit3zBV/0OCAzLUwRgnGkL3laNXSQMmk1UyH78HFzBj+9Io8yqArKa6Yvvf0X91go9qUsoLq
	BkEjXAjXPB9yxYHfqhmfZgTTCYiu+ivxYjYES717YBA+OicV8KuJJDfGtrsZmA3FsNJ60DyKKwV
	6iV5HsjC9mJR0tqdNi9nT0mpYYEQvPoFM33PPL2iF8te+j+UX/PyOG1QZZmwiek1lSAthEKOqf2
	7H+lUl6y2CyLYcGA/UIWmHL3+YO4fSRmWI6jPMW7JWvRUK6Gc5lyDQzYb23JC6QR/b+O6rv1G6r
	9mpw95FY/m+l8gXZ0LC+zpIMcfb0idk3zElQSgIzT4BodAR/5f2jj7PGijXsW7n19MUJPN93WV2
	Ptz44eNp3x2PCVHeMjiFhJUb235jnoaZxO17xr3b9Dyl1dbGcjaSKuAwOUWxW0NDy4c3gzH8bPM
	53muiS02ojQFyrFwrLasrOeN/R4z4oFgnVr9SaXamcS79lZT/BrBTuluzVA94po38/sjuvcNceC
	txJKUbzHXzY7invu36SGGsPM3szRKZTyxo+/iFCDOnor8AROXE3OlQxeFMYvw+jFFv1Yew==
X-Received: by 2002:a05:6a00:2d05:b0:8e1:8b:5138 with SMTP id d2e1a72fcca58-8e4f94a9301mr1085203b3a.13.1796768201589;
        Tue, 08 Dec 2026 14:16:41 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc76ef70sm449040b3a.46.2026.12.08.14.16.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 14:16:41 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	linux-wireless@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH wireless] wifi: cfg80211: wait for unlocked netdev operations in wiphy_unregister()
Date: Wed,  9 Dec 2026 06:16:21 +0800
Message-ID: <20261208221621.68148-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Unlocked nl80211 operations on a netdev hold only a netdev reference,
which no longer keeps the wiphy alive once the interface is deleted, and
wiphy_unregister() does not wait for them, so the rdev can be freed
while one is still running. The use-after-free is in cfg80211 itself and
no driver can prevent it: without a get_station_unlocked callback,
nl80211_get_station() still reads rdev->ops unlocked and then takes the
wiphy mutex, which is freed with the rdev.

Count these references in the rdev, and wait for them in
wiphy_unregister() once RTNL and the wiphy mutex are dropped, as an
operation may take either while holding one. Release them in
nl80211_post_doit() through the rdev saved by nl80211_pre_doit(), as
interface deletion may already have cleared dev->ieee80211_ptr.

Fixes: 8415816493b7 ("cfg80211: allow continuous radar monitoring on offchannel chain")
Fixes: 599b8a3c549b ("wifi: cfg80211: support unlocked station get/dump")
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Reproduced with KASAN on mac80211_hwsim, with a test-only msleep() in
ieee80211_get_station_unlocked(): GET_STATION racing interface deletion
and radio removal hits a use-after-free, and does not with this patch.

Before v7.4-rc1 only RADAR_DETECT is unlocked and there is no
wdev_hold(), so this patch does not apply to older kernels.

AI assistance was used.

 net/wireless/core.c    |  7 +++++++
 net/wireless/core.h    | 15 ++++++++++++++-
 net/wireless/nl80211.c | 11 ++++++++---
 3 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index 4e39db0c595c..48c7fc381cde 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -1410,6 +1410,13 @@ void wiphy_unregister(struct wiphy *wiphy)
 	mutex_unlock(&cfg80211_mutex);
 	rtnl_unlock();
 
+	/* Unlocked nl80211 operations on a netdev only hold the netdev, which
+	 * can outlive RTNL teardown above. Wait here rather than under RTNL,
+	 * as nl80211_pre_doit() may take RTNL while holding a wdev reference.
+	 */
+	wait_var_event(&rdev->netdev_wdev_holds,
+		       !atomic_read_acquire(&rdev->netdev_wdev_holds));
+
 	/* this has nothing to do now but make sure it's gone */
 	cancel_work_sync(&rdev->wiphy_work);
 
diff --git a/net/wireless/core.h b/net/wireless/core.h
index e70a4f679bf5..65093503bd21 100644
--- a/net/wireless/core.h
+++ b/net/wireless/core.h
@@ -77,6 +77,9 @@ struct cfg80211_registered_device {
 	int opencount;
 	wait_queue_head_t dev_wait;
 
+	/* netdev wdev_hold() users, wiphy_unregister() waits for them */
+	atomic_t netdev_wdev_holds;
+
 	struct list_head beacon_registrations;
 	spinlock_t beacon_registrations_lock;
 
@@ -266,6 +269,7 @@ static inline void wdev_hold(struct wireless_dev *wdev)
 {
 	if (wdev->netdev) {
 		dev_hold(wdev->netdev);
+		atomic_inc(&wiphy_to_rdev(wdev->wiphy)->netdev_wdev_holds);
 		return;
 	}
 
@@ -274,10 +278,19 @@ static inline void wdev_hold(struct wireless_dev *wdev)
 	refcount_inc(&wdev->refcnt);
 }
 
+static inline void wdev_put_netdev(struct cfg80211_registered_device *rdev,
+				   struct net_device *dev)
+{
+	dev_put(dev);
+	/* rdev may be freed once the count is zero */
+	if (atomic_dec_and_test(&rdev->netdev_wdev_holds))
+		wake_up_var(&rdev->netdev_wdev_holds);
+}
+
 static inline void wdev_put(struct wireless_dev *wdev)
 {
 	if (wdev->netdev)
-		dev_put(wdev->netdev);
+		wdev_put_netdev(wiphy_to_rdev(wdev->wiphy), wdev->netdev);
 	else if (refcount_dec_and_test(&wdev->refcnt))
 		wake_up_var(&wdev->refcnt);
 }
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 1059c4aa539f..2b093904b3b0 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -20298,10 +20298,15 @@ static void nl80211_post_doit(const struct genl_split_ops *ops,
 		}
 	}
 
-	if (wdev && nl80211_need_wdev_ref(internal_flags))
-		wdev_put(wdev);
-	else
+	if (nl80211_need_wdev_ref(internal_flags)) {
+		if (wdev)
+			wdev_put(wdev);
+		/* Interface deletion may have cleared dev->ieee80211_ptr. */
+		else if (dev)
+			wdev_put_netdev(info->user_ptr[0], dev);
+	} else {
 		dev_put(dev);
+	}
 
 	if (info->user_ptr[0] &&
 	    !(internal_flags & NL80211_FLAG_NO_WIPHY_MTX)) {

base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
-- 
2.56.1

