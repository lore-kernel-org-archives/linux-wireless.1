Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634275;
	b=4EUWRAQ9eT02ggWmkIEKCqSgPgfTeddP1O0p8Ef0ZXnRzfr+POOOiFVrt+H3K8L/o+0/
	 ysLHMuMgyfmxFrraOlXlrqliK8yvAwgdMUyFj2dPA2o0nOk58CAQu3TiMT4C4pb6QCYE8
	 RWu5V8GUWvkFxh/zL71aogcA/nlqkS8JwWs71064dkBO+WdEQD0FisEqf4bpXtF/k8YUo
	 iwIzcHy8c+jbI6dY3yEs/NeL+eSErG1F+AJPMmtYiW5EAJC9lNMQFzxW5ZwueEoEhd3dg
	 2H0hN/a6dlkpOi7EH4VS/jPCXuNtKZxGbSmV6UggNFuFQYzZ110ui2+TJlVMbS8XZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iLKMrwSr+/HHIJexj4JY6NVKy7OD6DtkdjXx7IbsfUs=;
	b=zIAH6w5Lfw8lKofZKpGgjNq/uVDOq9COCno4dHLEd/vD4l31tCqHGi3BO32wrpFfDUaf
	 cVTDTWubg0zzUsXDuEwZfAI8+iKvOEbfEGD3Hvbxm8Uv/TvxQH6Vqc5Q1OR5nTsd0rBWr
	 lVZRQTWQTQTEa8UxT9HSg3CojAsqV+bNglgO6ywK8ZvCf9oB8PPvXFdqtY9nb9wGjbn3b
	 PHbameVZjgRIu2nkfPDtqt+iJzsdGnsmLkRhcEY3YnzcjoVlv3Wf8J9IZFHl+RNST0vgE
	 R706qrrdKixhvKlZBYBFTiqIoYPgeazOca6jtRaivQ3dk+bp8MWFUj9ShhkUJKCMiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYQrmt7X;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BB3606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYQrmt7X
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so29827345e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 01:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634273; x=1797239073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iLKMrwSr+/HHIJexj4JY6NVKy7OD6DtkdjXx7IbsfUs=;
        b=UYQrmt7XWikRihlCqJHDJ9SHR0Mk1cTzVAuifFK9O0/jGb8uENHUWL5xKnV68JhbQf
         Mx3agREE9tDsIB6JgV/tN22ricFN7qVF9ifAB1yekxaczrcopG3PB3SDfkjbgNT06+/S
         x9ob0gfoHE3GpNb/vZz2c5qxelJrTyfYKGgo1GwiA9fPsE91onUXJZo3gFgLgRA2zB0s
         v0NtiUjAxPkK77MGCiXEhy0u/1COYL6l6HgtyTndF5m5Ooa2Vn5n6iP+HOt9j14y7sG0
         gkbIOyR1/oocCePmFk3QZ6tAuLsYw4T3EfeyTO9uTTDsk7EetbAJmCoU/4iOIZO1PLdl
         /Zqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634273; x=1797239073;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLKMrwSr+/HHIJexj4JY6NVKy7OD6DtkdjXx7IbsfUs=;
        b=kwNlyBUvcZ1EQoYryOLfeW5QWYYw89uDWo1F/MpXBHBRZoyMnTXsoTN2C4hudqKgXx
         6o0KSu9G9JzjglbYgBZBEfzQDuwtNNWAx7MkqIKJjAfXlwW24HBG0+WaKT6mclO1G2CC
         hHZsxj73UuO1J6K7HlhcPedM55FVkTKzX0vZ+wxdCvxOn+PBAvI67fn6MLO64jt8fYdT
         FOlFOv2Izq+nhkxDOGc8kgyrD4ZidlByRUCooyYoEfuRhcz2B3pRkRXQy7EtNSO1HHnz
         ic4XJUodlGrlQ7WqkGn0W0b9y/o5UWwzdmaWfjGU4o93DaGrUC7oM1td+OHoGg4kQYU+
         ft4A==
X-Forwarded-Encrypted: i=1; AL+hErFGbaNRMAlA261PHQ7HgMjkYcdHQ7fMwboZLMz52OXcqEdYqDLhuzRm1uNlgB1rMBsdKDGMWTa+5JCWDGFZpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/4CrTAH0TCM35Bu1IRcqEd9KtDa34tOmf4EYgZA0qxsnLGuo2
	eVkvF+tYPFxHpbw4p1GbGuLwGdrAXZrbQY2YwPSGAtboC422jo5a2UTp
X-Gm-Gg: AZFdTZeKVIEB35xgcweM53/OFBMcQP+DCf/kSmGVOD+4FS7bb/9D3wcfCKa59GByjhM
	pg4659utUfdojZmbguEc319WigOFnUORWErJRKZ8OIF9fkEAAXdhvdp+BlX77hsBFJX78Kqn97e
	UiF3muTosebrHNllMv7zgUADQfehOi6MA98PlDzAhyrFlRS7BANUpi1NZ7D0rUi715eAbSaGnym
	e5DstAl7pensJJ6X+Km3ANTqwa8vtmZns8vg34u5Q2KdpPSfG+y+GY0rrtNSRqORot+6zTmfwwX
	CAgaetcpMjIE/S2H2mZZ73Jw2pfx8x6hYXbUZ3TjdqwatL1yIFTD4ZMiCFKm6okQsJH6fAAerK5
	DAsEhip9la60/o/Rk+4sag+/eshFZHE24iJ4OiECKw9jlH00AaZ6UzFQe0ssUGC4kjduzIKmV22
	dCkzmdFQYKBaRHVKwdG+J3FEYjkXgzH/QDapXGzOeTFb+PEql1bveYb5LXwnr6Z5sQh8IDU1M0h
	8MkC4ssq/nIiaaj7XpLmLgotWtWjcVrUSTJi4in0onq2IwihMoWFWe2h9qJ6MdswO2H0XmcP0cV
	0idkXVaxPsHl2CqG6Sh9FAj2LBUGbpmskKs=
X-Received: by 2002:a05:600c:1f8c:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbeb8ae8cemr217388805e9.13.1796634273149;
        Mon, 07 Dec 2026 01:04:33 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm114249265e9.4.2026.12.07.01.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:04:32 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v2] wifi: rtw88: raise the TBTT hold time while beaconing
Date: Mon,  7 Dec 2026 10:04:31 +0100
Message-ID: <20261207090431.3520796-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A beacon that cannot start within the TBTT hold time (3.2 ms) is not
sent: next to a neighbour's 6.8 ms beacon an RTL8822BU AP lost 387 of
2210 beacons, 26 with 8.2 ms. Hold 8.2 ms while beaconing, at most a
quarter of the interval, and keep CSA downloads clear of the hold.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
v2: hold capped at a quarter of the interval, 0x064 during a scan;
CSA guard is the hold plus 1.8 ms instead of 5 ms; rebased on rtw-next

Neighbour beacon (1 Mb/s, 829 bytes) starting -6..+2 ms around our
TBTT, 300 s runs, and full CSA countdowns (count 5, 30 min), 0x064 vs
the new hold:

          lost beacons           full countdowns
  8822BU  387/2210 -> 26/2164    95/117 -> 104/120
  8821CU  170/738  -> 12/730     64/108 ->  91/115
  8822CE  149/752  -> 64/733     (third AP 3.4 ms after our TBTT)

Hold read back right at 15-100 TU, after a stop and a FW recovery.

RFC: https://lore.kernel.org/linux-wireless/20261119102953.4035731-1-mehmet.fide@gmail.com/

 drivers/net/wireless/realtek/rtw88/fw.c       | 12 ++++++---
 drivers/net/wireless/realtek/rtw88/mac80211.c |  6 ++++-
 drivers/net/wireless/realtek/rtw88/main.c     | 27 +++++++++++++++++++
 drivers/net/wireless/realtek/rtw88/main.h     |  2 ++
 drivers/net/wireless/realtek/rtw88/reg.h      |  4 +++
 5 files changed, 47 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index f13c68e622e7..a0b3ef0af321 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -1817,7 +1817,7 @@ bool rtw_fw_csa_active(struct rtw_dev *rtwdev)
 }
 
 #define RTW_CSA_TBTT_MARGIN_US	10000
-#define RTW_CSA_TBTT_AFTER_US	5000
+#define RTW_CSA_BCN_AIRTIME_US	1800
 
 static u64 rtw_fw_read_tsf(struct rtw_dev *rtwdev)
 {
@@ -1839,9 +1839,15 @@ static u32 rtw_fw_csa_margin(u32 interval)
 	return min_t(u32, RTW_CSA_TBTT_MARGIN_US, interval / 4);
 }
 
+static u32 rtw_fw_csa_guard(u32 interval)
+{
+	return rtw_tbtt_hold_us(interval) + RTW_CSA_BCN_AIRTIME_US;
+}
+
 static u32 rtw_fw_csa_after(u32 interval)
 {
-	return max_t(u32, rtw_fw_csa_margin(interval), RTW_CSA_TBTT_AFTER_US);
+	return max_t(u32, rtw_fw_csa_margin(interval),
+		     rtw_fw_csa_guard(interval));
 }
 
 static u32 rtw_fw_csa_hold(struct rtw_dev *rtwdev, u32 interval)
@@ -1849,7 +1855,7 @@ static u32 rtw_fw_csa_hold(struct rtw_dev *rtwdev, u32 interval)
 	u32 rem;
 
 	div_u64_rem(rtw_fw_read_tsf(rtwdev), interval, &rem);
-	if (rem < RTW_CSA_TBTT_AFTER_US)
+	if (rem < rtw_fw_csa_guard(interval))
 		return rtw_fw_csa_after(interval) - rem;
 	if (interval - rem < rtw_fw_csa_margin(interval))
 		return interval - rem + rtw_fw_csa_after(interval);
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index e2fe5e303bae..c094d5716d8a 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -460,9 +460,12 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 			coex_stat->wl_beacon_interval = conf->beacon_int;
 		else if ((vif->type == NL80211_IFTYPE_AP ||
 			  vif->type == NL80211_IFTYPE_ADHOC) &&
-			 rtwvif->port == RTW_PORT_0)
+			 rtwvif->port == RTW_PORT_0) {
 			rtw_write16(rtwdev, REG_MBSSID_BCN_SPACE,
 				    conf->beacon_int);
+			if (conf->enable_beacon)
+				rtw_core_set_tbtt_hold(rtwdev, true);
+		}
 	}
 
 	if (changed & BSS_CHANGED_BEACON) {
@@ -484,6 +487,7 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 		else
 			rtw_write32_clr(rtwdev, REG_FWHW_TXQ_CTRL,
 					BIT_EN_BCNQ_DL);
+		rtw_core_set_tbtt_hold(rtwdev, conf->enable_beacon);
 		if (!conf->enable_beacon)
 			rtw_fw_csa_stop(rtwdev, vif);
 		else if (conf->csa_active)
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..6c142b4f2672 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2484,17 +2484,44 @@ bool rtw_core_check_sta_active(struct rtw_dev *rtwdev)
 	return false;
 }
 
+static u32 rtw_tbtt_hold_time(u32 interval)
+{
+	return clamp_t(u32, interval / 4 / TBTT_HOLD_TIME_UNIT_US,
+		       TBTT_HOLD_TIME_STOP_BCN, TBTT_HOLD_TIME_BCN);
+}
+
+u32 rtw_tbtt_hold_us(u32 interval)
+{
+	return rtw_tbtt_hold_time(interval) * TBTT_HOLD_TIME_UNIT_US;
+}
+
+void rtw_core_set_tbtt_hold(struct rtw_dev *rtwdev, bool beaconing)
+{
+	u32 hold = TBTT_HOLD_TIME_STOP_BCN;
+	u16 bcn_int;
+
+	if (beaconing) {
+		bcn_int = rtw_read16(rtwdev, REG_MBSSID_BCN_SPACE);
+		hold = rtw_tbtt_hold_time(ieee80211_tu_to_usec(bcn_int));
+	}
+
+	rtw_write32_mask(rtwdev, REG_TBTT_PROHIBIT, BIT_MASK_TBTT_HOLD_TIME_AP,
+			 hold);
+}
+
 void rtw_core_enable_beacon(struct rtw_dev *rtwdev, bool enable)
 {
 	if (!rtwdev->ap_active)
 		return;
 
 	if (enable) {
+		rtw_core_set_tbtt_hold(rtwdev, true);
 		rtw_write32_set(rtwdev, REG_BCN_CTRL, BIT_EN_BCN_FUNCTION);
 		rtw_write8_clr(rtwdev, REG_TXPAUSE, BIT_HIGH_QUEUE);
 	} else {
 		rtw_write32_clr(rtwdev, REG_BCN_CTRL, BIT_EN_BCN_FUNCTION);
 		rtw_write8_set(rtwdev, REG_TXPAUSE, BIT_HIGH_QUEUE);
+		rtw_core_set_tbtt_hold(rtwdev, false);
 	}
 }
 
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..35eb5eedb2d9 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2305,6 +2305,8 @@ void rtw_update_channel(struct rtw_dev *rtwdev, u8 center_channel,
 			enum rtw_bandwidth bandwidth);
 void rtw_core_port_switch(struct rtw_dev *rtwdev, struct ieee80211_vif *vif);
 bool rtw_core_check_sta_active(struct rtw_dev *rtwdev);
+u32 rtw_tbtt_hold_us(u32 interval);
+void rtw_core_set_tbtt_hold(struct rtw_dev *rtwdev, bool beaconing);
 void rtw_core_enable_beacon(struct rtw_dev *rtwdev, bool enable);
 void rtw_set_ampdu_factor(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 			  struct ieee80211_bss_conf *bss_conf);
diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index fc717ff603e3..bf870947dfe2 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -492,6 +492,10 @@
 #define BIT_DIS_STBC_CFE	BIT(8)
 #define REG_TBTT_PROHIBIT	0x0540
 #define BIT_SHIFT_TBTT_HOLD_TIME_AP 8
+#define BIT_MASK_TBTT_HOLD_TIME_AP GENMASK(19, 8)
+#define TBTT_HOLD_TIME_UNIT_US	32
+#define TBTT_HOLD_TIME_STOP_BCN	0x064
+#define TBTT_HOLD_TIME_BCN	0x0ff
 #define REG_RD_NAV_NXT		0x0544
 #define REG_NAV_PROT_LEN	0x0546
 #define REG_BCN_CTRL		0x0550
-- 
2.56.0

