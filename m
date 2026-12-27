Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798349567;
	b=QffF0NrAqEFvbllcTmkyHMEFdmHAXfYV10kNsaIUGoW+0QHzomTCFvyZdgtqL2CfuIfA
	 /kBhzuoG8kWdwzCoOOg2Gv+/+7YJJVA4rUNs6VesOgl0sqO9AdA/+n6yUyRePXdhLqeeo
	 dz2TnGVVe6R4kDJl+88GVGF07gl5zyL/m9gBL7vHcUlcYwjApa1YDO0k8K71ZhfqwIr27
	 btSfulzhdjvg96N0OQrnNdphfJvZBZIeq3OhY5ayDOGcA1zkZ8mu0MqePXdF8GrAmWQ/H
	 1N/bGM8jVY/vQBuy6O6tIllmVOg1wyxXWCogNoroRLJVxcOXP0U/eenVhjCHJXjEz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798349567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jNW1Oj1WhX2kY74vncuB9yke9+CQTE+w/7l/4beM4EE=;
	b=4kyH3MIfHMXR6u/AMknwq+mezAI6EAdw21Qir1i62nxMnDKd446eK7oEhPOZz15eyPay
	 eaH1juV9Kv8AZu6IacPQK6qR4u/RC/p8v/Accm4/eXJnP1ckCMtS4ZmQI0/WgQ1DiSRS/
	 prpVSyXVELYcgjGu7eVA9MxtTdMUbYqfXG9DF7twPZl5AlE7tWtj1M5kEpym0Fz6VLLgb
	 CCcm83RbpgY7tA44ShxXgZVrkh/dTRhmBXdtS0cjdXQKM5Mp5wR7sXcmI/FtlMKd71Q2U
	 mwczFOB/92rX5PsmR9M8eetm6/B/yRZOyU0NO2TdGFqPeDVev22GdqaattoSbauSPUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNAoiOBi;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B850B606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 05:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B850B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNAoiOBi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7417540eec.0
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798349566; x=1798954366; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNW1Oj1WhX2kY74vncuB9yke9+CQTE+w/7l/4beM4EE=;
        b=WNAoiOBiKblX0DZszrobKIA175+f5uwQvTg7nPV8o4uO6DsfcOaKpYAG5r8YtsCaWZ
         qcYfArbzmlvilEVq9wYweOd1TpckSYRVLscyzoC1tDCHZbFg7rbTToodG8rDwx92rCQn
         IRzhSHQok3mFTCG5rBVKXNCpEpDa/8kLi99VKgOPAllZ6wypmmjxbq66QWCbvsRKCbhz
         VajpxH14bIcI7jqMMaBU4wla1b2hAkzGmqCp1GYL9qJoqJ7siCGJv338IGbRCNp/0jjB
         zYiRyKXzndhbE9wVhnJzBvgfjtdOkpw8EEPTsJPF2ZX821GSchAF4hVAQ0vS/T8G/SB9
         3Gkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798349566; x=1798954366;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jNW1Oj1WhX2kY74vncuB9yke9+CQTE+w/7l/4beM4EE=;
        b=ZC6wyHyFz8wsI7U01coI5GHH0TJiODR9BUBRlv9cxnpB4/7mIPrIQELavELeVlz2xN
         hyONvcCVte0OzCrMlR7Q3B4+ff7MdZ1mEIIS0pss6jyBHsMZGrcTA7fayEbMcLRunm+f
         z2LIDALRjlWrt3onaTg7xNhLuwKecxtR2xAhKWJZ/JVsurzLyzz9n81kXVrCwBmjZeq+
         O5KlaDvXchm+9o7qbNhGNoinUNMfEzbqnclYlsvU3XDQYpjH7rjTmx+YIcGYhbqe48/0
         t8WJPdPJk/PUAjzsMCaFh7qY1/FfcvdGKK7QHsgqIRbY3bCSGw9XzmhADJvb32L5ToGQ
         kBIQ==
X-Gm-Message-State: AB4q+uEeNfOfuAk34zIiwhf+rMmi9wcYW9pbC3/Unr2gkObtFPumO25h
	8jqlibS+MxlSFdcDhmp8PKUt32oGdaKp6o+LTRKB5mlyHxFka9UlsG5P
X-Gm-Gg: AZFdTZftguXANKqXg57fqTcUijYsITOmxUoHbDp2H9XGomSQ4CyP7wAu86Z3b8hwBFy
	AIcyo80SywzT1UwkG+yU2N7TyU65FoPHDA8rxChpzNut4w/YfYy0/RcxrpztHC3WHko+gIhDJdL
	lDRonJlzf0aiZz+hZtCcynxBGPztYuUoEgKjrbWF7lhhzXYw08YMqkVoe0a2wi+B/Vj1wJnD1y9
	YF8B2GnGHmSG4kUkoZwtjrkowMD1+nP27sXgPUas+DWlq/04jv/JVHRQSqoA61jUUQ3QWzVnqy6
	B5LIbhjW6KYN5Wz4/GkUk3eCHNkgCsWqQEAMct9IZFVEAfnm5fT+kel0CzXewRQmXH3yVvW06p4
	emdZ6QHFzsv0HqkwKW6ntKpmRc3qott2/yHcCz3UYDtlBrjICezrXy02OCixqWsn525ipHkBDzi
	rB6DREst0ExVO/lBC23usAVe/HrlwtWQQ+5LeefxwSO2d62EpZ2OyczvW7ZOdkB9lInNLLwHCGZ
	1goGf3O3w0+ZUgJgTH9/6DImMhQ2fyiAaBW915VMbEo8UkbRhIzYnin5huPatWPLsW+fo8Vh3tR
	TX9bcrPFd8ESIQIS72Y/45jlofDxlDXSPU22XBrsIrEeIhp8cHDi5g5+NIRemV3e7iwuzb/jHmk
	7giM=
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr24898717eec.20.1798349565696;
        Sat, 26 Dec 2026 21:32:45 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm54641792eec.15.2026.12.26.21.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:32:45 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com
Subject: [PATCH] wifi: mac80211: check rate mask when starting AP, mesh, IBSS,
 or OCB
Date: Sun, 27 Dec 2026 13:32:31 +0800
Message-ID: <179834955123.31160.1372524242764139745@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit e8e4f5280ddd ("mac80211: reject/clear user rate mask if not
usable") added ieee80211_check_rate_mask() to reset an unusable user
bitrate mask when associating as a station or updating basic rates via
NL80211_CMD_SET_BSS, and validated active interfaces in
ieee80211_set_bitrate_mask().

However, an interface that is UP before starting operation (without a
chanctx yet) accepts NL80211_CMD_SET_TX_BITRATE_MASK with an empty
legacy rate mask (for example when HT/VHT/HE/EHT are supported). When
the interface subsequently starts beaconing or operating as AP, mesh,
IBSS, or OCB, ieee80211_check_rate_mask() is never called. For AP
beacons, ieee80211_beacon_get_finish() falls back to
sdata->rc_rateidx_mask[band] == 0 and triggers WARN_ONCE() in
__rate_control_send_low() ("no supported rates ... in rate_mask 0x0").

Moreover, AP (before SET_BSS), mesh (without basic rates), and OCB
can enter operation with link->conf->basic_rates == 0, where
ieee80211_check_rate_mask() previously warned and returned early
without clearing the unusable mask.

Update ieee80211_check_rate_mask() to fall back to all supported legacy
rates on the operating band when basic_rates is zero (preserving the
existing basic_rates overlap check whenever basic_rates is non-zero),
and call it from ieee80211_start_ap(), ieee80211_join_mesh(),
__ieee80211_sta_join_ibss(), and ieee80211_ocb_join() once the channel
context is configured.

Fixes: e8e4f5280ddd ("mac80211: reject/clear user rate mask if not usable")
Reported-by: syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2c25dc.17e21be8.380889.0512.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the warning in QEMU x86_64 with mac80211_hwsim using the
syzbot C reproducer, writing the fix and changelog, and verifying the
patch before and after the change.

 net/mac80211/cfg.c  |  4 ++++
 net/mac80211/ibss.c |  1 +
 net/mac80211/ocb.c  |  2 ++
 net/mac80211/rate.c | 16 ++++++++++------
 4 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9d7c03b6a..f07f79ba0 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -2037,6 +2037,8 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 			goto error;
 	}
 
+	ieee80211_check_rate_mask(link);
+
 	err = drv_start_ap(sdata->local, sdata, link_conf);
 	if (err) {
 		ap_tmpl_replace(link, link->u.ap.beacon, NULL);
@@ -3648,6 +3650,8 @@ static int ieee80211_join_mesh(struct wiphy *wiphy, struct net_device *dev,
 	if (err)
 		return err;
 
+	ieee80211_check_rate_mask(&sdata->deflink);
+
 	err = ieee80211_start_mesh(sdata);
 	if (err)
 		ieee80211_link_release_channel(&sdata->deflink);
diff --git a/net/mac80211/ibss.c b/net/mac80211/ibss.c
index 69c462c71..ec105088a 100644
--- a/net/mac80211/ibss.c
+++ b/net/mac80211/ibss.c
@@ -312,6 +312,7 @@ static void __ieee80211_sta_join_ibss(struct ieee80211_sub_if_data *sdata,
 	sdata->vif.bss_conf.enable_beacon = true;
 	sdata->vif.bss_conf.beacon_int = beacon_int;
 	sdata->vif.bss_conf.basic_rates = basic_rates;
+	ieee80211_check_rate_mask(&sdata->deflink);
 	sdata->vif.cfg.ssid_len = ifibss->ssid_len;
 	memcpy(sdata->vif.cfg.ssid, ifibss->ssid, ifibss->ssid_len);
 	bss_change = BSS_CHANGED_BEACON_INT;
diff --git a/net/mac80211/ocb.c b/net/mac80211/ocb.c
index 90c43eec6..e57bd7e8e 100644
--- a/net/mac80211/ocb.c
+++ b/net/mac80211/ocb.c
@@ -208,6 +208,8 @@ int ieee80211_ocb_join(struct ieee80211_sub_if_data *sdata,
 	if (err)
 		return err;
 
+	ieee80211_check_rate_mask(&sdata->deflink);
+
 	ieee80211_bss_info_change_notify(sdata, changed);
 
 	ifocb->joined = true;
diff --git a/net/mac80211/rate.c b/net/mac80211/rate.c
index 10e6ad537..6d4c8476b 100644
--- a/net/mac80211/rate.c
+++ b/net/mac80211/rate.c
@@ -296,6 +296,7 @@ void ieee80211_check_rate_mask(struct ieee80211_link_data *link)
 	struct ieee80211_local *local = sdata->local;
 	struct ieee80211_supported_band *sband;
 	u32 user_mask, basic_rates = link->conf->basic_rates;
+	u32 all_rates, req_rates;
 	enum nl80211_band band;
 
 	if (WARN_ON(!link->conf->chanreq.oper.chan))
@@ -307,19 +308,22 @@ void ieee80211_check_rate_mask(struct ieee80211_link_data *link)
 		return;
 	}
 
-	if (WARN_ON_ONCE(!basic_rates))
+	sband = local->hw.wiphy->bands[band];
+	if (WARN_ON_ONCE(!sband || !sband->n_bitrates))
 		return;
 
+	all_rates = (1 << sband->n_bitrates) - 1;
+	req_rates = basic_rates ?: all_rates;
 	user_mask = sdata->rc_rateidx_mask[band];
-	sband = local->hw.wiphy->bands[band];
 
-	if (user_mask & basic_rates)
+	if (user_mask & req_rates)
 		return;
 
 	sdata_dbg(sdata,
-		  "no overlap between basic rates (0x%x) and user mask (0x%x on band %d) - clearing the latter",
-		  basic_rates, user_mask, band);
-	sdata->rc_rateidx_mask[band] = (1 << sband->n_bitrates) - 1;
+		  "no overlap between %s rates (0x%x) and user mask (0x%x on band %d) - clearing the latter",
+		  basic_rates ? "basic" : "supported",
+		  req_rates, user_mask, band);
+	sdata->rc_rateidx_mask[band] = all_rates;
 }
 
 static bool rc_no_data_or_no_ack_use_min(struct ieee80211_tx_rate_control *txrc)

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

