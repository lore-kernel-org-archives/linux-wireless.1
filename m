Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465201;
	b=qQ+AHxB1uPHs8yZ6RbVObwlp+oNuOT3zt6tSswGFVz3g54Xdz+FzX/CQU74NA5co6UUr
	 u8LutNgzRPrmv8uOCArHUFn6gcUVubbYXRGFL5WQh2EcrFKxe9EDOa303YvaW0MbsGOKK
	 iknxS+i7J/3qpcA5zsUQsWrtB/mFOQ287ucFQyUmrmJIVi+OUHqEdx8IHWpUVsRh/ontn
	 PQt5MRtHolfno2ZyPBatGNityk8F7t+2TIriQVX9u9YWG60PSaBhYMCrIlw6tzB+xXjX9
	 6UvV6+hNhDFmR3qWuR9sIvEwNUpk9D0bPieu4WrSKhwJGZKr0vTAC52S701YNzmZQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jw7v9RghUj7vOFd/adYiJCfvHLOZWgbIPaNXhIaWEVw=;
	b=U44nJWPUxdMvuByqa9E92Hzr/elLFh/UIkDCY+Nv/dP4M8mJmbBCN+4TnANimhtlisrX
	 u3buhbCMk8cpM5T3M2Z4IagWzNkPZv2EfkoeFaO50uQuJ+D5QKt22LAeOgvPGHFOZh4Cs
	 pHwOHn0S+VL2oJCYOKzt0pjM9qHvLZlqX3l0C2b1gfKK+jXhq5GzqmPDJmvvKeLglNAbA
	 pTWTiGAYgMQY8gxbEC7EUbqWT+EI8jJBGhG4TFT8VrOuCG8fj3Qlqxf44ub5iVLOsfy5n
	 17QpU3qh/i44/jnuHmHdzMQjy5ayFlfbfEAKfXy25Kx3VAzcl/KgJmRoZwnMVEaPQBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tuYvsGju;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B838606A695
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B838606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tuYvsGju
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso5681237a12.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798465199; x=1799069999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jw7v9RghUj7vOFd/adYiJCfvHLOZWgbIPaNXhIaWEVw=;
        b=tuYvsGjuWm5NqwNZ7FxOH3ZFac7arlgN9xnneE/UQz1Xs/f3kEnidrnssFmF5smfTl
         X87IWlxPiXpVupuFxrovJC4eev/iH/VHC2NSoQ61rg+NI3LHvn9qTEzPEutebVculQHP
         ZzZmTFcwWOBgl2NP61WNiP7CfKV6NC0Dz+a0rBMlRqKDtw5zkCrRI4ZhcHGRGaR+eZCS
         f5SA+E7o5rLB3zKtBzHPNr0SFpE+9/feahpPrM4QuqgJeMj/LcnAKA8fVYVYowv2bzU+
         WrvudsmyJbUHXxKgjhTmLzss0tll56Ip+d4N6AmSFnWsdllUFYFxO1Uo+aX8gE9wggxL
         ffvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465199; x=1799069999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jw7v9RghUj7vOFd/adYiJCfvHLOZWgbIPaNXhIaWEVw=;
        b=r3IPZHrjYn6hfmqr0ty2dPpKWMbcnuCbLEukCG1Lns/7gZ3ZgQq6oNo+Kc4Ebux06M
         L3+h1n/H4qdCYRMex+2Xw/DB/Zwew0mJeZwp/9D3lmxvv1mRJbttwCemvu+hbPaI1B9g
         tNwhbRPolK+SNWIg+z9KpajKwvuhK8t3SF+ZZLGcdw8/oCvbgHiCHVHsEIkEmRkP8Vx3
         LmFCvGb8RDBp7uynUZLP5EPqUurSkS9Tm0tHzmOfr8oqpDvuSBauu3mrN48XcQ6kcGSz
         +72FCPqAwkrjgpz8sbY74ibdVxLZoW1eN6LIfodryBSRptrntx1MUhwT8SiQasv++Bo6
         5How==
X-Forwarded-Encrypted: i=1; AL+hErEE341UB+KdRTOTVFjLFjXDhuFOks4Af633VaDTQkMliV4vdqNTFWrJHXexBpOGd+mt5vQpCPz1RszBAI5kCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvuuPz0LuPS9xQW1XrAH1RCXZ2DhpeC7XnXIK+cMwWTHsD+yCP
	edEouPt1jigzM/RdknPQAkFL2ISSeG+yk3XfZ5sLMIlyyZsAth3x5MktRrLD66Gokw==
X-Gm-Gg: AZFdTZdJN7IIwRmV8N831bUx3iS2yniwF/G03GipGYVX9qDAtfUPPiMxp5ui9EddXEN
	UsMNatAbgM9qo+ODEeX4nlUYtby7+rKROknTPLRxfnMxYDFGv7jEk6qCNitkwIkl/4vGGwOQI+a
	ROgPHSTeHHHtvLNS/c8LDn1yXiAKL+Sg68YCgNUhvTG7qWm0mS76Y/k9O4qf9C1dxjpCHwzj/0s
	LDQsOzryaJKYIymieI9QaPeSMzg1QpyWnZdUl4dYWY7UTTCOHFFyxlkhQ2CRF552RJFYMeIcM+s
	Kn1yHDmX8ux6+c+Nlyciv2gKJfxkSghotnl75r9L6hDIHX4Z7is2b91LbFFfELRjseJeCVBxCDk
	93pl2nVEiC9wkxOL7Q1TEzX9VxjTBawqOPu8acK4NPuljQOt2Eae9hdu9hLgjJLcC9VFjz+9UmD
	nW11e3R/xLRlUnyY/h9O9Do9f/qbWn6Z1aVGkWVvvHSPPqaiu1dTJHcZrV2DiTtDtKgDTPHZATw
	uGwmAR41ma8pjRvgMNkR/SHh9eB2DZPnH7TCUb29uNS6+1SYMeyLsaTfh8/Gd46FfmcvOJ7b9ch
	IYgxQArSks2Tis8HMDgytSMiDo0uJyHITgEvJbljIT9vnGMd7YqB3N77Pj2uvJdi0JYlaB6ly3F
	o5ZrjDU9o0KUHdUMVXx3YdMEKkodCpErnKYWQg2wyWdVuR/hTcxPO78K+va2MIjuN+2/sl8AATX
	QtSfE0rCIOO+6XFBOfA4bZafaXxYEocmtLyb/4fqNsmhINAn7CS7HRiTvkvtFFqaauSSmk19dKg
	Ggw1vtym6OAoSqCA1efoZAgUMCOGvPLw6cKr5dSo/RrkUEPO25PjcjFpJ/jM0iUITSmr2m7JRWP
	lFlIC6mxJj8uusmEke7toezVs6TRnMaAhFFn5y281yo3TPBkrq2nOJDCZcnLy/4=
X-Received: by 2002:a05:6402:270e:b0:6cf:2d47:587 with SMTP id 4fb4d7f45d1cf-6d2fed382a4mr10607657a12.15.1798465199547;
        Mon, 28 Dec 2026 05:39:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm6115023a12.4.2026.12.28.05.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:39:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v2 2/2] wifi: mac80211: fix debugfs use-after-free after interface removal
Date: Mon, 28 Dec 2026 14:39:51 +0100
Message-ID: <b995d4c4db66baf7cee2a124c4c988a9edac030a.1798465182.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798465182.git.julius@bairaktaris.de>
References: <cover.1798465182.git.julius@bairaktaris.de>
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

drv_remove_interface() recreates the debugfs directory of the interface
to get rid of the driver's files. The links, stations and default keys
have entries in there too, and mac80211 keeps its pointers to them. If
the interface is only removed for suspend, or because a restart failed,
they still exist, and removing one of them later removes its freed
directory again, e.g. for a link of an AP MLD after resume:

 BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2c/0x40
 Call Trace:
  debugfs_remove+0x3f/0x60
  ieee80211_link_debugfs_remove+0x99/0x160
  ieee80211_vif_update_links+0x103a/0x2280
  ieee80211_vif_set_links+0x8e/0x110
  cfg80211_remove_link+0x146/0x4f0

Clear the pointers when the directory is removed, and add the link
directories and the default key symlinks again. A station has no
directory until it reconnects, don't warn about that. An MLD doesn't use
deflink, so don't add debugfs files for it when an MLD is added to the
driver again on resume.

Fixes: 0a3d898ee9a8 ("wifi: mac80211: add/remove driver debugfs entries as appropriate")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/debugfs_netdev.c | 41 +++++++++++++++++++++++++++++++----
 net/mac80211/debugfs_sta.c    |  4 ++--
 net/mac80211/driver-ops.c     |  5 +++--
 3 files changed, 42 insertions(+), 8 deletions(-)

diff --git a/net/mac80211/debugfs_netdev.c b/net/mac80211/debugfs_netdev.c
index 81d18ab835435..a309ee9eeccc2 100644
--- a/net/mac80211/debugfs_netdev.c
+++ b/net/mac80211/debugfs_netdev.c
@@ -21,6 +21,7 @@
 #include "rate.h"
 #include "debugfs.h"
 #include "debugfs_netdev.h"
+#include "debugfs_key.h"
 #include "driver-ops.h"
 
 struct ieee80211_if_read_sdata_data {
@@ -1012,23 +1013,48 @@ static void ieee80211_debugfs_add_netdev(struct ieee80211_sub_if_data *sdata,
 	sprintf(buf, "netdev:%s", sdata->name);
 	sdata->vif.debugfs_dir = debugfs_create_dir(buf,
 		sdata->local->hw.wiphy->debugfsdir);
-	/* deflink also has this */
-	sdata->deflink.debugfs_dir = sdata->vif.debugfs_dir;
 	sdata->debugfs.subdir_stations = debugfs_create_dir("stations",
 							sdata->vif.debugfs_dir);
 	add_files(sdata);
-	if (!mld_vif)
+	if (!mld_vif) {
+		/* deflink also has this */
+		sdata->deflink.debugfs_dir = sdata->vif.debugfs_dir;
 		add_link_files(&sdata->deflink, sdata->vif.debugfs_dir);
+	}
 }
 
 void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
 {
+	struct ieee80211_link_data *link;
+	struct link_sta_info *link_sta;
+	struct sta_info *sta;
+
 	if (!sdata->vif.debugfs_dir)
 		return;
 
+	/* these are all below vif.debugfs_dir */
+	sdata->deflink.debugfs_dir = NULL;
+	for_each_link_data(sdata, link)
+		link->debugfs_dir = NULL;
+
+	list_for_each_entry(sta, &sdata->local->sta_list, list) {
+		/* it doesn't follow a station that moves to a VLAN */
+		if (IS_ERR_OR_NULL(sta->debugfs_dir) ||
+		    sta->debugfs_dir->d_parent != sdata->debugfs.subdir_stations)
+			continue;
+
+		for (int i = 0; i < ARRAY_SIZE(sta->link); i++) {
+			link_sta = wiphy_dereference(sdata->local->hw.wiphy,
+						     sta->link[i]);
+			if (link_sta)
+				link_sta->debugfs_dir = NULL;
+		}
+		sta->debugfs_dir = NULL;
+	}
+
 	debugfs_remove_recursive(sdata->vif.debugfs_dir);
 	sdata->vif.debugfs_dir = NULL;
-	sdata->debugfs.subdir_stations = NULL;
+	memset(&sdata->debugfs, 0, sizeof(sdata->debugfs));
 }
 
 void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
@@ -1045,8 +1071,15 @@ void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
 void ieee80211_debugfs_recreate_netdev(struct ieee80211_sub_if_data *sdata,
 				       bool mld_vif)
 {
+	struct ieee80211_link_data *link;
+
 	ieee80211_debugfs_remove_netdev(sdata);
 	ieee80211_debugfs_add_netdev(sdata, mld_vif);
+	ieee80211_debugfs_key_update_default(sdata);
+
+	for_each_link_data(sdata, link)
+		if (link != &sdata->deflink)
+			ieee80211_link_debugfs_add(link);
 
 	if (sdata->flags & IEEE80211_SDATA_IN_DRIVER) {
 		drv_vif_add_debugfs(sdata->local, sdata);
diff --git a/net/mac80211/debugfs_sta.c b/net/mac80211/debugfs_sta.c
index 8d6b4a1bb8d66..bf89b077a2fcf 100644
--- a/net/mac80211/debugfs_sta.c
+++ b/net/mac80211/debugfs_sta.c
@@ -1328,7 +1328,7 @@ void ieee80211_sta_debugfs_remove(struct sta_info *sta)
 
 void ieee80211_link_sta_debugfs_add(struct link_sta_info *link_sta)
 {
-	if (WARN_ON(!link_sta->sta->debugfs_dir))
+	if (!link_sta->sta->debugfs_dir)
 		return;
 
 	/* For non-MLO, leave the files in the main directory. */
@@ -1379,7 +1379,7 @@ void ieee80211_link_sta_debugfs_remove(struct link_sta_info *link_sta)
 
 void ieee80211_link_sta_debugfs_drv_add(struct link_sta_info *link_sta)
 {
-	if (WARN_ON(!link_sta->debugfs_dir))
+	if (!link_sta->debugfs_dir)
 		return;
 
 	drv_link_sta_add_debugfs(link_sta->sta->local, link_sta->sta->sdata,
diff --git a/net/mac80211/driver-ops.c b/net/mac80211/driver-ops.c
index f810df400f6b3..573928efb4e9a 100644
--- a/net/mac80211/driver-ops.c
+++ b/net/mac80211/driver-ops.c
@@ -80,8 +80,9 @@ int drv_add_interface(struct ieee80211_local *local,
 		sdata->flags |= IEEE80211_SDATA_IN_DRIVER;
 
 		drv_vif_add_debugfs(local, sdata);
-		/* initially vif is not MLD */
-		ieee80211_link_debugfs_drv_add(&sdata->deflink);
+		/* initially vif is not MLD, but it can be on resume */
+		if (!sdata->vif.valid_links)
+			ieee80211_link_debugfs_drv_add(&sdata->deflink);
 	}
 
 	return 0;
-- 
2.53.0

