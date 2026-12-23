Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042469;
	b=YLu+DCJlymKwN0mPEICgzaqQZcm7e+BGHlApZUIbuVB2eXS5V6BzzriBhPIMz9D4qssU
	 Q3kcDUGWxvIoSVR5EjIVmAuJ3HW9dq1nNUUJlOMXIi8oBkfIHVY5AefL22cdag27kPk0L
	 +RPUk7MknX8f2CWjZBpuCc7V24H1K4YgoUJfwjNoLBdHKR3GOjJ+KSXvLXsvIHcpbnugx
	 NrrWbOynNV+Fy2mwQa3GKjJtyBjyDzHBw5SpOHVxD/5teW/oYZK5AFIIi8GHXwP08Pjp/
	 XbWO+bQBkLIwtGOVB9kGzlydBR4x4736N0VxIixG3ty4Sopi+uHC3FCPRkJV28Yc/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fZokjxzJ3UPKWPomFjXY0yIdQWMWh7QVP091ElGYxGQ=;
	b=gwpWzfIWoh0uBqS3Kqv2NSuJ3VkCw+T/Txf9CQhd1onvOOdjwOLIuPMK5+rKj5qUZZ9t
	 tTv6knoQvjsS2Xg+B7hwThdafkkZpPFVi4GSGPhEJbyS6WO7BEiKJ+ZSoPr836kXKjDEz
	 ncwwdMFhKuo8JBrjeinWFrQLfFdIWgVGH0Q7RSBf1KOkkMkUG0w85NpNDqt47FZ6xlY9/
	 PQl76apK6FBX9MIQZUZCrYdmppdwTfTTaBh5uAFKiGVHYXy9bv7Dfdt6VvS1THOdoR+xj
	 Bl9vuZYKeN32PzLQV2gcAQNG3ofNgZGFgQJZJ6V94Uc3cwvAtjxnjUBWWxoSeuS4EUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBf6zsHO;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DAA606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37DAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBf6zsHO
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so983869b3a.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798042468; x=1798647268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fZokjxzJ3UPKWPomFjXY0yIdQWMWh7QVP091ElGYxGQ=;
        b=pBf6zsHOoJUWprmdvZnKJ7jEmml8XMK8KllaL67C8kWhAyaIhlCcUn4d7yL0xnRQxO
         xTbYBfNCWutC4lRXD+tWZQPeIFV8/Hxhh2j40Mfo2EcsVJUqWs+uCeO7wDEG92a6oYC7
         yKmO5cFwyiI8SCEyUS9mmtWk4BQPrFQdJTMtH50Boo9edfog2xn9mVrjapB5+xRBy6Za
         n3SReQFKm/ycmpEVSRFkXCHKP5IWKIb/LNtwfpTSShaLkQ5oPKAPZ+rfDtgIp4DnUM4I
         23q2iCn5UoalFOetjAp92j/l8LIrqQ9jlzd0OnYxtxSMlYizmXbV3GBvP2YT70Mf0GnW
         5Wlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042468; x=1798647268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZokjxzJ3UPKWPomFjXY0yIdQWMWh7QVP091ElGYxGQ=;
        b=s2x6vUUGGjrgkwK3QW7kTVwEgh4xs/ld46pKHSevd6hCvFRVpUsyhhLlcKB52yAXPO
         xhr8QXynLDSDzg1R0oVKwS+S37shlEUAU/UJy+GihoJWGSYGSRmljdQiXqrVH39wrvLt
         kOl42cmw08Lj7GcDOcNg/VvzCR4oc4ztSi1tbKjgGAUi2Abw8d3uPRe2vHhZhm0DaIuy
         hARwgAAbpoNdrDlcwNVbC3LVjYve2IPM9TVxMScpVJ5UwPN7fjf5cVnc71m7cDP2LfJo
         uhmj0ZfCdZQa2Jy1wj5VsivgSO8s/mSv7DudfVMNWdP1ZlLNNUgwkMgPlvJfmjz59yVG
         elag==
X-Gm-Message-State: AB4q+uH2KyV+zvcx5PLBxq/51vuucv0dZbRKI8WNwaxr7y9LoCHt6xV5
	3n/IwmaDUC856x83T+llUhS9YcUjzZb0YwML7QfwetywiPf0PNUcAeTG
X-Gm-Gg: AZFdTZdQzBA41+U9U9iCw4DAZ6Hk/MxJQyC9Vvbva4W5YQ/Yu+Jt77XCPKC08SPF2DO
	r/8LoDSs7bKgUZHf8SQlZIuzSddMsKkhCLDvM8vInOZhwP+de1tFSq1qFs9t/A+64j/LVen2tjL
	qiFcFTNo19NkIerVRfQYxm/OVhEAc/8dPKUhfUQQ/B2VizIF4sixGvD+PDwM4pRbDmc5M0bwYLh
	b63/ceEG/zGofajVGh+BFyzImhQJpDL9erMRy3SJjWcts16Ju8MLEUIDizf0/nS6fHu7YE7OZ9e
	zNKLveMmB2qhNJgwKck1+eIFw9UGRWTIXYYzOLaJsLahCDkja/vhAmoU82axgEYsmiKrVATKQ9X
	EENxTu5xNsgweYolshAHrck5P//9m33LbVRhZ/LApDc+FeyDgGGGH1CnFKAo5RcIkd50aVMHGhb
	C/1qjThSI5H8qsQiJdd1mXOq3Cbi/wZNWPBPTvfQZoqw3nXeL5IwJac43wCaweojbElHfEsqee7
	Ne82PXVho3yT8opkDYmMiT5rO2c5ehGlKy87WyKm/6ag2iw1+X0q7R+Qr5wdBRKRoWT5m9Q5XJF
	oGEw2IC09TC0fgeqzEtbh0sjZvdpucOwCiDGCVUehqOxjAgAH3TqaN4j4CKzDhCiINdLSUdViOs
	T
X-Received: by 2002:a17:902:fc85:b0:2f7:7005:bafd with SMTP id d9443c01a7336-2f7722eb4e8mr58003085ad.40.1798042468125;
        Wed, 23 Dec 2026 08:14:28 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm95497355ad.37.2026.12.23.08.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:14:27 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Ilan Peer <ilan.peer@intel.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless] wifi: mac80211: free add_links_data when ML reconf rejects all links
Date: Thu, 24 Dec 2026 00:14:23 +0800
Message-ID: <20261223161423.2826485-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

In ieee80211_process_ml_reconf_resp(), when the AP rejects a requested
link addition, its bit is cleared from sdata->u.mgd.reconf.added_links.
If the AP rejects every requested link and no links were being removed,
reconf.added_links becomes zero and the function jumps to out:, calling
ieee80211_ml_reconf_reset().

However, ieee80211_ml_reconf_reset() returns early whenever
(reconf.added_links | reconf.removed_links) is zero.  As a result, it
skips cancelling sdata->u.mgd.reconf.wk, skips notifying cfg80211 via
cfg80211_mlo_reconf_add_done() (leaking the BSS references held for
the requested links), and leaves sdata->u.mgd.reconf.add_links_data
allocated and non-NULL, even across a subsequent disconnect, since
ieee80211_set_disassoc() calls the same ieee80211_ml_reconf_reset().

On the next MLO authentication, ieee80211_mgd_setup_link() sees
assoc_data == NULL and reconf.add_links_data != NULL, so it copies
the zeroed add_links_data->link[0].addr (00:00:00:00:00:00) into
link->conf->addr instead of generating a valid link address.  The
interface then transmits frames with an all-zero source MAC,
cfg80211_rx_assoc_resp() warns about the invalid local link address,
and mac80211_hwsim_config_mac_nl() warns again when the links are
torn down.

Reproduced with mac80211_hwsim and KASAN on v7.4-rc5+ (d14d00a5fea1,
no out-of-tree modules loaded, with local tracing instrumentation
outside net/mac80211 and net/wireless) by authenticating and
associating on link 0, requesting link 2 via
NL80211_CMD_ASSOC_MLO_RECONF, replying with status 37 for link 2, and
re-authenticating and associating:

  WARNING: drivers/net/wireless/virtual/mac80211_hwsim_main.c:1544 at mac80211_hwsim_config_mac_nl+0x2a5/0x360
  Call Trace:
   mac80211_hwsim_change_vif_links+0xd6/0x320
   drv_change_vif_links+0x353/0x7e0
   ieee80211_vif_set_links+0x1c0f/0x2790
   ieee80211_set_disassoc+0x12f4/0x1a00

Do not return early from ieee80211_ml_reconf_reset() when
add_links_data is still non-NULL so that the timeout work is cancelled,
cfg80211_mlo_reconf_add_done() releases the BSS references and notifies
userspace, and add_links_data is freed and cleared.

Fixes: 36e05b0b8390 ("wifi: mac80211: Support dynamic link addition and removal")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/mlme.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index b5efc6ccc..6cf600ddc 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -4482,8 +4482,9 @@ static void ieee80211_ml_reconf_reset(struct ieee80211_sub_if_data *sdata)
 		sdata->u.mgd.reconf.add_links_data;
 
 	if (!ieee80211_vif_is_mld(&sdata->vif) ||
-	    !(sdata->u.mgd.reconf.added_links |
-	      sdata->u.mgd.reconf.removed_links))
+	    (!add_links_data &&
+	     !(sdata->u.mgd.reconf.added_links |
+	       sdata->u.mgd.reconf.removed_links)))
 		return;
 
 	wiphy_delayed_work_cancel(sdata->local->hw.wiphy,

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
-- 
2.49.0

