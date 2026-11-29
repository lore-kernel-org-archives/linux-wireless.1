Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953762;
	b=oyPBDbsYOkDyB7Eb1ut8xlCIgMzk2TP4jHp/u/w+6J7r1CxUfoMT0rk0USjgtZGxCD9B
	 CSSYE4zCNUmuADJQUXBLnknoYk3tq75ykvj9i254Wgtx29E0YoY7UNY0n5rEz6ZZ09Qu8
	 yMGgfM3cX5V7h/7eAXdvVsrDngZ8EgBeXDZ9Oukha+xe8NnNe8WfUoNT8wKwrG6rPORFt
	 rcQmKje4lF7Me1rSvfOP4NZTQQL6u/UHFKDRIJvcdAtpYUkbcJVnp/Qm38YOpLw+yghGH
	 5i4xn7Hz6UkzgGQ3GdulEymZx/jSIRHkQuC5jAHRb+kEz3opXRlceYpOCFLFLfOMfzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ElKoyLnUERz9cjuRgt1qGMst0x6q/XMpx8fo8G4C2bA=;
	b=NdtGaq7DWnuYjF7JvRrKR8nuITEKlMb73QRYHwTZI8V4QxLwxARLYrIQ2+zrt/T7G9yE
	 CjVDjoDJCwpBIYW3qcNxe8NOpwvBhcGhMXP9rxmuWmrfvIlbf+y5GiSBdhALQUDXxRMJq
	 5TqwD4varIcik2yG9qfcsnVgXtMnfdID1ws1t1h+/2dKHU9VyWchMibVauRPDfphgp0B3
	 69f1zNAeDZOzpMoQLivzpm5yivU1HENAp+efTmYPa/JCU8i9HsLGmleo5PVWwx2v/Viwy
	 p8EPqefHNUEHt8p1ikzQYjEiEaLy8TsYeTjfZtW90ReTQlNMwlF9O0aKo0vYvgn1bDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getfabric.com;
	spf=pass smtp.mailfrom=getfabric.com;
	dkim=pass header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b="FAA/utck";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F79B606A336
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F79B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getfabric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getfabric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=FAA/utck
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso39105245e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 04:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=getfabric.com; s=google; t=1795953759; x=1796558559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ElKoyLnUERz9cjuRgt1qGMst0x6q/XMpx8fo8G4C2bA=;
        b=FAA/utck9nKyB0IpRl4tW3K/UTV6/RJ/BjkA4JlG7qRulCtP1DgiLnD6fAVWzyOwfP
         D+MfkrpDPzV7KMghopIGcfOa0XmsnKLD5kQFRGRMDTaskBMjkMi4is+tY6DO6tEBIxqd
         tQ/irSJ6vufR4Z+xG1eW3RH+b5f7j7Z6R+IwiDSgItEs0x8RJjiTc+XL7aLmtqEKTg0/
         U61MkW9TeoDFpF+r+VwuJJqKeDIhz/ISVV+OPH7q+cI4rAzCtLR4e12cSoUO8/Dto2tq
         Wi4Kpje4EgaSyh1XdfNCL8w8IZV3ctRMdUYgY59l2LwQisU2cZezfUE+EE6fc02/rSLh
         JMeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953759; x=1796558559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ElKoyLnUERz9cjuRgt1qGMst0x6q/XMpx8fo8G4C2bA=;
        b=PyF+kyC6XBGvym0KriTEK5i9eZZ4zdhq4ibtlBW6m/xJVTCN4SbLYRjY8Ee0BWigb9
         G+STI/+Y1LlKeWpI3UAm2kFaGhVsU5YiGjB0T+PCTfkATbXjD/w2F79t0ommbwVApir+
         no1a91bcDBlQDeT+HId73AeECdfX1cx+aWjuqHEOIbjoVbMZjD7/UQpdNl3jLjD4p3m+
         B2ekc5Q9OEuiY6SWhP+9rCqlcpsQyNBdgaBWfJr8WMZ+Qxc4y0W5YLXoCc8Jkh3J2PiQ
         bqnq3N7v96vpLUpKmjbGGMm6SisY9Nc95HmShUkcmiPFRN3oUYNMwSJtdjGtBWatBanx
         6aiw==
X-Gm-Message-State: APuU4Z9uFS+tOqqZ5hrYtvR7lLx8NbjcnOua38gAKkAWShywyJqlkdz1
	4dcjOd6IdDnkIv+f/860itYqB5I39sLPP/N385xwsFUjnMjPzggdUL+I+VNUQLO+H4tF5nWHrAb
	7NnvCK+8=
X-Gm-Gg: AZFdTZdTd3qC1JyvxsRo3joQPKr7a6ADdf65b4tPGxuvk4+qIDW9qek3VOwY5tM3Mys
	IorTt9fU85G5LPOonzjdZD7xMzd1jEkpFP8Q/Lj1WGNJKL0IVQR2rGzkr8EI8eGs5s6WUnOGDns
	0c77sc2iszyqLlLf7cI00f2DSDKK+XwdZC8AQzoBZO4+GVt/VH/xADLnbx6voNXl5M6rn2IeRIN
	e1n0e3Ub4g/7UudF66wJSRkx2vmdsoRWgvvVmzhXE4TYa4tR+trZLaJ9rgxKHRRrhRXDZKdBy2v
	q2B4QpVMKCFopXn+PKSNQMwwXV4KBSpegw/Rp8qPkU1oczJXsuBvDLR696x4n4NhwRhps4qU/nA
	c9li9D9yuR3obVbOVMCjOQkvueypSkNoFuy8nagrRA9TpSxkiJJFE8lUAfCz8BmZ8keYGKwboiw
	e1WNvsw/lJOOy/byQWLVKpEgEbn/QxMR7HqmqsHQX3Cp8xyp37/FeGPHHdco0tR60JIb47Ly+wn
	+Mh7Pn1ogIMgn9bGkZt/azqq/XUtse9TMZ/b/ziP00G+qCHa/Io4CtdhFCXBy00aJIKoyhZ8fLv
	z2uEcFLTp5foqBoqx4JuDSLTk+Bwr6/ogXSjn9qUt/6d4wmq295gQG9BUOc21Lv8efpUuak4oA1
	w44YWwjuUMWMEBt9IqU4XTFsNPlKEYpFmlhxK1CsGiOH/CJ+vQXleDA==
X-Received: by 2002:a05:600c:3491:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bb8880014dmr630763975e9.10.1795953759209;
        Sun, 29 Nov 2026 04:02:39 -0800 (PST)
Received: from LeavOa-P3591.cs-robotics.com (bzq-79-177-131-204.red.bezeqint.net. [79.177.131.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm947769255e9.3.2026.11.29.04.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:02:38 -0800 (PST)
From: Leav Oz-Ari <leav.oz-ari@getfabric.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Leav Oz-Ari <leav.oz-ari@getfabric.com>
Subject: [PATCH wireless-next 2/2] wifi: wlcore: don't report the FW RSSI average right after association
Date: Sun, 29 Nov 2026 14:02:31 +0200
Message-ID: <20261129120231.255314-3-leav.oz-ari@getfabric.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129120231.255314-1-leav.oz-ari@getfabric.com>
References: <20261129120231.255314-1-leav.oz-ari@getfabric.com>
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

For several seconds after association, the station signal reported by
wlcore is wrong, often far above 0 dBm. signal_poll every ~120 ms on a
WL1807MOD, 100 TU beacon interval, real signal -36 dBm (the first
reading is left over from the previous connection):

    after assoc   signal      after assoc   signal
       0.03 s     -37 dBm        1.26 s     -20 dBm
       0.15 s     -89 dBm        1.38 s     -24 dBm
       0.27 s     125 dBm        1.50 s     -26 dBm
       0.40 s      92 dBm        1.63 s     -28 dBm
       0.52 s      44 dBm        1.75 s     -32 dBm
       0.64 s      27 dBm        1.87 s     -33 dBm
       0.77 s      13 dBm        2.00 s     -34 dBm
       0.89 s       2 dBm        2.12 s     -35 dBm
       1.01 s      -5 dBm        2.24 s     -35 dBm
       1.13 s     -16 dBm        2.37 s     -36 dBm

This happens on every reconnect; the first reading can also be 0 dBm
or about -100 dBm. wpa_supplicant's bgscan picks its scan interval from
a single signal_poll right after connecting, and the FW CQM only
reports crossings, so a bad first reading sticks for the whole
connection. With the stock driver the first poll was wrong in 13 of 35
reconnects.

The signal comes from the FW beacon RSSI average
(ACX_ROAMING_STATISTICS_TBL), which restarts from about +125 dBm after
association and moves 20% per beacon (avg_weight_rssi_beacon = 20).
It was within 3 dB after 15-21 beacons, and within 1 dB after 18-26
at 300 TU, so the time scales with the beacon interval: about 2 s at
100 TU, 6 s at 300 TU.

Leave the signal unset for 30 beacon intervals after association, so
mac80211 reports the last RX signal instead. The FW filters beacons,
so the driver can't count them and uses beacon intervals instead. 30
covers a weak -90 dBm link (about 26 beacons to within 1 dB) plus a
few missed beacons.

With both patches, no reading was more than 5 dB off in 20 of 20
reconnects at 100 and 300 TU; a fixed 3 s window still let wrong
readings through in 10 of 10 reconnects at 300 TU.

Tested on WL1807MOD (wl18xx, PG 2.2), FW 8.9.1.0.2, on 5.15 with the
patches backported; build-tested on wireless-next. wl12xx shares this
code but was not tested.

An AI assistant (Claude) helped analyse the code and draft this patch.

Fixes: 0a9ffac09f77 ("wlcore: report rssi from roaming statistics")
Signed-off-by: Leav Oz-Ari <leav.oz-ari@getfabric.com>
---
 drivers/net/wireless/ti/wlcore/main.c     | 14 ++++++++++++++
 drivers/net/wireless/ti/wlcore/wlcore_i.h |  3 +++
 2 files changed, 17 insertions(+)

diff --git a/drivers/net/wireless/ti/wlcore/main.c b/drivers/net/wireless/ti/wlcore/main.c
index 26aabf4ea..87396ba31 100644
--- a/drivers/net/wireless/ti/wlcore/main.c
+++ b/drivers/net/wireless/ti/wlcore/main.c
@@ -31,6 +31,8 @@
 
 #define WL1271_BOOT_RETRIES 3
 #define WL1271_WAKEUP_TIMEOUT 500
+/* FW beacon RSSI average: ~26 beacons to settle from its post-join garbage */
+#define WLCORE_RSSI_SETTLE_BEACONS 30
 
 static const u32 cipher_suites[] = {
 	WLAN_CIPHER_SUITE_WEP40,
@@ -69,6 +71,9 @@ static int wl12xx_set_authorized(struct wl1271 *wl, struct wl12xx_vif *wlvif)
 	if (ret < 0)
 		return ret;
 
+	wlvif->sta.fw_rssi_valid_at = jiffies +
+		usecs_to_jiffies(WLCORE_RSSI_SETTLE_BEACONS *
+				 ieee80211_tu_to_usec(wlvif->beacon_int));
 	wl1271_info("Association completed.");
 	return 0;
 }
@@ -5809,6 +5814,15 @@ static void wlcore_op_sta_statistics(struct ieee80211_hw *hw,
 	if (unlikely(wl->state != WLCORE_STATE_ON))
 		goto out;
 
+	/*
+	 * The FW beacon RSSI average is garbage until enough beacons have
+	 * been averaged after association. Leave the signal unset so
+	 * mac80211 reports the last RX signal instead.
+	 */
+	if (wlvif->bss_type == BSS_TYPE_STA_BSS &&
+	    time_before(jiffies, wlvif->sta.fw_rssi_valid_at))
+		goto out;
+
 	ret = pm_runtime_resume_and_get(wl->dev);
 	if (ret < 0)
 		goto out_sleep;
diff --git a/drivers/net/wireless/ti/wlcore/wlcore_i.h b/drivers/net/wireless/ti/wlcore/wlcore_i.h
index 5bdcb3416..6d9329e31 100644
--- a/drivers/net/wireless/ti/wlcore/wlcore_i.h
+++ b/drivers/net/wireless/ti/wlcore/wlcore_i.h
@@ -370,6 +370,9 @@ struct wl12xx_vif {
 			bool qos;
 			/* channel type we started the STA role with */
 			enum nl80211_channel_type role_chan_type;
+
+			/* FW beacon RSSI average is valid from this time on */
+			unsigned long fw_rssi_valid_at;
 		} sta;
 		struct {
 			u8 global_hlid;
-- 
2.53.0

