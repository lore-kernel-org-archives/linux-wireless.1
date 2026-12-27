Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404533;
	b=g3tDqYh5tRan0U7FvO0lwsDspoHlnnUyf2j2r/B4u5MQnwC0AU14lmRaiQii/nF/cUhX
	 mFQGxx1FLjbh6+Tc5mkBsklZkDOgs5lX6k1wVR0BAfj4fWRtb4HQvLAwaSqmWxojUt/H7
	 1PvOmoJmJ+HqvCyOwKTFWfpMEoIYQx12nSUp7Tp3fD7APfkqhtT+acDkLAF/qRoFMitTj
	 86SFV2sUvdTMe63pZHvvDFfUhCV0WiMLus0tluRf9qQd4wRjZLiMhCcELVms9Z1yB2XqS
	 7LHpSrxs2R3tcfKsNxdCEeLRiA18lnb9zNMxOGJuwTF++UVK+PNL3FGOQhylhugKj4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=trfqc20SrFlJSvAtQrubQ0c68x3SlKoVBpxdjskgzuE=;
	b=OutESCVx0QeymZcUoxhPpFU1n4rP6qxmRhe9/j1x7qR7/8dXOi2wNxWxoW3mHTpreZPv
	 Rcn2CYeirlNitlH9bglZWfHHaJ7Xm3Lpzcw729jiF+AUDmD/5iqucFXDrCDvcx6Ry+spA
	 T+g/UvQp3oz3v7S84SLkV1/bEL8B0xumOMv3FExgcQoc6gWNDxzhyAZ6eBn0AiwOHo65O
	 5PknpzKRbJ0TIWpdBMCQT/KAQbhVBo+XgOBLlhcKOaAdETHdywdbngKDpRClC5piuda1g
	 M+bVCUUFI/iwgSIAW4zFEtqk/U+XwFCfjOVwmUtrZQkJYxpMlwt5rp1K94lzWXpFAQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06ITZgY1;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEAF606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 20:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06ITZgY1
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7939940eec.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 12:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404532; x=1799009332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=trfqc20SrFlJSvAtQrubQ0c68x3SlKoVBpxdjskgzuE=;
        b=06ITZgY170CZCuqy45su4ZHqRAU2oXmpHzxjXGd76Suh3qhGpAk2BksdYC2YZlfve4
         3k1ryBIbR87enVM6Vsvnd58WENQraMxc3lGVGl9Gq9mC+7GkEEok0gXWumMmeIv204Iw
         tOzvvIkwVICY5vN5XxSWeJeUTpHf1sLJMAhWlUOa5WUC6rLyb6fRrvtfsqewXjxXRDKz
         ZVgZ31Lx6mkubttgEDDTIJgcPkALkAEipwCggTaN3C74Fs5WsUB+JzVvqThZuJ0tg816
         7OhhdYHB0ss/7TtZ6LQy7LOICyfkYMlzrZ4JNPgc8vTM4pszomCGqHnIk/yCQzNghWTt
         n8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404532; x=1799009332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trfqc20SrFlJSvAtQrubQ0c68x3SlKoVBpxdjskgzuE=;
        b=sjYCo9uh9lnBG5Hv4lXRH5GTIRh2qXMVGiEzufNAf3acqx1EU99X4whOWp7tXv77Ck
         Nk6f7KPTFFT4al81P6dj4UFYSfKmDWxZABcDyaTGUvht7GgVgjJlY3NQ7qkHKfw7RhqF
         yKiLfb3CKHxlIw/2FIFSMdiTOCBxb41gNXAmdd3SMG5jqkSIosGe8DiQZ63VF65m8+XE
         MTTU88kIwqcG1gKhGE6ioNhHvWm+J7fUcxp9qw6i15E/T+CiNw/ZIv4McPnAElVifboE
         2OpTgPWxzruDH3hDy1pIe7jITCmqNupFPJ1HL9DpSXUYtKd7Q/a0DcT+4pakY5eSQB1i
         RHeQ==
X-Gm-Message-State: AB4q+uFZlYNpRiehEwONoX7NHAlu4jUpzwiYZYOwlMn3yJjt/ZPvh7lL
	A7DgoHEFElSLXqJLyVfomgSKle/NRPAmlTJfBc8bTQXpaPAc1d6Mggzuy3LlgZMOtCw=
X-Gm-Gg: AZFdTZflm0N6zRqyqaZs8re311H3E7NxpSq0HXrGQgLh36fnvJx+ZLFquCN9BuQ+Wey
	M71yjLrt4FShP1oWI3JRGBD91CrfoDpDM3/9ZLMu87AOXvn2Qq9oLXWUVlmw63LBi0yapHu/9Pt
	OE8WSJ9sNaCk0IZgyFVQHAnNC65rYS9xSvBUXdATdmV373RW/XgncaNoFazDMR1alJ/6apvMTaY
	DuSQqWVxgBZXMYqtIP5kz3bt11GE94RZxwOBwti0ou9fB1fYnWqfrHQwlhcZuMqp9QHXRtz8FSL
	txF+oI8uCP/xfogZ74fvW9G8LgdunWv3JQiMCQ49UAS8YybM6OwhAvegOBJzZk3FY2lhzu+JNgZ
	bxIOY91n60i8pbBgCKtEA7meemav8bbYKoP256/twIhJuQ/ljrw/xm8g9qLP74HQBkMChIyn2Ad
	dImbpl2Bc3iHnFjxTrQAZgkCfvxIKTu9+nLXCLQFmMa4HTfLWERl0JcXezKsdGkxIvcT5FUzEyO
	1SKSDw27bXQKG7FuwOYw+Z8NCAxDwiEiEX6GZBlMXprmcUX/J7vnrlXk3uTLNNxVkG2qcTqy29e
	pmRWA3VBHySYW6FmKGNCWKDHN0EH8LiNH5LVoyKb2AyZqarB7x5K9vxjeF4L7cEHdVuEfc3pKZn
	zRhbIQuO+oAlT5AKbu1wwHuaj6wTlWQ==
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr22956145eec.4.1798404532039;
        Sun, 27 Dec 2026 12:48:52 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:228a:43c4:3cad:b7aa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm33878014eec.22.2026.12.27.12.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:48:51 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>,
	Mehmet Fide <mehmet.fide@gmail.com>
Subject: [RFC PATCH rtw-next] wifi: rtl8xxxu: advance the DTIM count and buffer group frames on 8188e
Date: Mon, 28 Dec 2026 02:18:22 +0530
Message-ID: <20261227204822.831800-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In AP mode the driver uploads a beacon once and the chip repeats it. The
DTIM count in it never changes, the multicast bit of the TIM is never set,
and group addressed frames are sent right away. Stations in power save
sleep through most of them, ARP requests included.

rtw88 lets the hardware count (REG_DTIM_COUNTER_ROOT, 0x5a8), but the
8188e does not have that counter: 0x5a8 always reads back 0. What it does
have is a high queue that holds frames until the next beacon, whatever the
DTIM count of that beacon is.

So do it like mt76x02u: get a new beacon from mac80211 for every beacon
interval, halfway between two beacons according to the TSF, and let
mac80211 buffer the group addressed frames
(IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING). Once a DTIM beacon has been
uploaded, put the buffered frames in the high queue, and the chip sends
them right after it.

Limit how much is queued per DTIM to what fits in the 12 ms ATIM window.
The frames go out at 1 Mbps, and about 10 frames with 60 bytes of payload
or a single one with 1400 bytes were seen per beacon. The rest waits in
mac80211, so it cannot fill the TX buffer of the chip.

This is only enabled for the 8188e, the other chips are not tested.

Tested on RTL8188EUS (TL-WN722N v2/v3) with a DTIM period of 2:

- On air, the DTIM count is right in 419 of 419 beacons and all held frames
  follow a DTIM beacon that has the multicast bit set.
- A phone with the screen locked answers 45 and 48 of 50 broadcast ARP
  requests in two runs, and 5 of 50 without this change.
- With a station asleep and 50 broadcast frames per second offered,
  mac80211 fills its buffer of 128 frames, no beacon update fails, and
  after that a station still joins in 0.4 s and answers 25 of 25 pings.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
Sent as RFC because it applies on top of the AP mode series for the 8188e,
which is not merged yet:
https://patchwork.kernel.org/project/linux-wireless/list/?series=1244196

The tests also had these two patches applied, except that the phone run
without this change did not have the second one:
https://patchwork.kernel.org/project/linux-wireless/patch/15113361/
https://patchwork.kernel.org/project/linux-wireless/patch/15129169/

Not tested: channel switch announcements, other beacon intervals than 100,
and AP mode together with a second interface.

 8188e.c    |  1 +
 core.c     | 90 ++++++++++++++++++++++++++++++++++++++++++++++++++----
 rtl8xxxu.h |  7 +++++
 3 files changed, 92 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index 226bf74..4de51c9 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1909,6 +1909,7 @@ struct rtl8xxxu_fileops rtl8188eu_fops = {
 	.gen2_thermal_meter = 1,
 	.hw_feature_report = 0,
 	.supports_ap = 1,
+	.sw_dtim = 1,
 	.max_macid_num = 32,
 	.max_sec_cam_num = 32,
 	.adda_1t_init = 0x0b1b25a0,
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 713ab67..9cdc7ac 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -4530,7 +4530,9 @@ static int rtl8xxxu_set_tim(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 
-	schedule_delayed_work(&priv->update_beacon_work, 0);
+	/* With sw_dtim the next periodic update picks up the new TIM. */
+	if (!priv->fops->sw_dtim)
+		schedule_delayed_work(&priv->update_beacon_work, 0);
 
 	return 0;
 }
@@ -5022,11 +5024,13 @@ rtl8xxxu_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			rtl8xxxu_start_tx_beacon(priv);
 			schedule_delayed_work(&priv->update_beacon_work, 0);
 		} else {
+			if (priv->fops->sw_dtim)
+				cancel_delayed_work_sync(&priv->update_beacon_work);
 			rtl8xxxu_stop_tx_beacon(priv);
 		}
 	}
 
-	if (changed & BSS_CHANGED_BEACON)
+	if (changed & BSS_CHANGED_BEACON && bss_conf->enable_beacon)
 		schedule_delayed_work(&priv->update_beacon_work, 0);
 
 error:
@@ -5072,12 +5076,17 @@ static u32 rtl8xxxu_80211_to_rtl_queue(u32 queue)
 	return rtlqueue;
 }
 
-static u32 rtl8xxxu_queue_select(struct ieee80211_hdr *hdr, struct sk_buff *skb)
+static u32 rtl8xxxu_queue_select(struct rtl8xxxu_priv *priv,
+				 struct ieee80211_hdr *hdr, struct sk_buff *skb)
 {
+	struct ieee80211_tx_info *tx_info = IEEE80211_SKB_CB(skb);
 	u32 queue;
 
 	if (unlikely(ieee80211_is_beacon(hdr->frame_control)))
 		queue = TXDESC_QUEUE_BEACON;
+	else if (priv->fops->sw_dtim &&
+		 tx_info->flags & IEEE80211_TX_CTL_SEND_AFTER_DTIM)
+		queue = TXDESC_QUEUE_HIGH;
 	else if (ieee80211_is_mgmt(hdr->frame_control))
 		queue = TXDESC_QUEUE_MGNT;
 	else
@@ -5698,7 +5707,7 @@ static void rtl8xxxu_tx(struct ieee80211_hw *hw,
 	if (control && control->sta)
 		sta = control->sta;
 
-	queue = rtl8xxxu_queue_select(hdr, skb);
+	queue = rtl8xxxu_queue_select(priv, hdr, skb);
 
 	tx_desc = skb_push(skb, tx_desc_size);
 
@@ -5843,6 +5852,67 @@ static void rtl8xxxu_send_beacon_frame(struct ieee80211_hw *hw,
 		dev_err(dev, "%s: Failed to read beacon valid bit\n", __func__);
 }
 
+/*
+ * The chip sends the frames in the high queue right after the next beacon,
+ * whatever its DTIM count is, so hand them over only once the DTIM beacon is
+ * in place. What does not fit in the ATIM window stays in mac80211 until the
+ * next DTIM, otherwise the high queue fills up the TX buffer of the chip.
+ */
+static void rtl8xxxu_send_buffered_bc(struct ieee80211_hw *hw,
+				      struct ieee80211_vif *vif)
+{
+	struct sk_buff *skb, *next;
+	struct ieee80211_hdr *hdr;
+	u32 bytes = 0;
+
+	skb = ieee80211_get_buffered_bc(hw, vif);
+
+	while (skb) {
+		bytes += skb->len + RTL8XXXU_BC_OVERHEAD;
+		next = bytes < RTL8XXXU_BC_BYTES_PER_DTIM ?
+		       ieee80211_get_buffered_bc(hw, vif) : NULL;
+
+		if (!next) {
+			hdr = (struct ieee80211_hdr *)skb->data;
+			hdr->frame_control &= ~cpu_to_le16(IEEE80211_FCTL_MOREDATA);
+		}
+
+		IEEE80211_SKB_CB(skb)->control.vif = vif;
+		rtl8xxxu_tx(hw, NULL, skb);
+		skb = next;
+	}
+}
+
+static u64 rtl8xxxu_read_tsf(struct rtl8xxxu_priv *priv)
+{
+	u32 low, high, high2;
+
+	high = rtl8xxxu_read32(priv, REG_TSFTR + 4);
+	low = rtl8xxxu_read32(priv, REG_TSFTR);
+	high2 = rtl8xxxu_read32(priv, REG_TSFTR + 4);
+	if (high != high2)
+		low = rtl8xxxu_read32(priv, REG_TSFTR);
+
+	return (u64)high2 << 32 | low;
+}
+
+/*
+ * The chip repeats the beacon it has been given, so mac80211 can only advance
+ * the DTIM count if the driver fetches a new beacon for every interval. The
+ * beacons are sent when the TSF is a multiple of the interval; do the next
+ * update halfway between two of them.
+ */
+static void rtl8xxxu_schedule_next_beacon(struct rtl8xxxu_priv *priv,
+					  struct ieee80211_vif *vif)
+{
+	u32 interval = ieee80211_tu_to_usec(vif->bss_conf.beacon_int);
+	u32 phase;
+
+	div_u64_rem(rtl8xxxu_read_tsf(priv), interval, &phase);
+	mod_delayed_work(system_percpu_wq, &priv->update_beacon_work,
+			 usecs_to_jiffies(interval + interval / 2 - phase));
+}
+
 static void rtl8xxxu_update_beacon_work_callback(struct work_struct *work)
 {
 	struct rtl8xxxu_priv *priv =
@@ -5860,10 +5930,16 @@ static void rtl8xxxu_update_beacon_work_callback(struct work_struct *work)
 			ieee80211_csa_finish(vif, 0);
 			return;
 		}
-		schedule_delayed_work(&priv->update_beacon_work,
-				      msecs_to_jiffies(vif->bss_conf.beacon_int));
+		if (!priv->fops->sw_dtim)
+			schedule_delayed_work(&priv->update_beacon_work,
+					      msecs_to_jiffies(vif->bss_conf.beacon_int));
 	}
 	rtl8xxxu_send_beacon_frame(hw, vif);
+
+	if (priv->fops->sw_dtim) {
+		rtl8xxxu_send_buffered_bc(hw, vif);
+		rtl8xxxu_schedule_next_beacon(priv, vif);
+	}
 }
 
 static inline bool rtl8xxxu_is_packet_match_bssid(struct rtl8xxxu_priv *priv,
@@ -8180,6 +8256,8 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 	ieee80211_hw_set(hw, AMPDU_AGGREGATION);
 	ieee80211_hw_set(hw, MFP_CAPABLE);
 	ieee80211_hw_set(hw, RX_INCLUDES_FCS);
+	if (priv->fops->sw_dtim)
+		ieee80211_hw_set(hw, HOST_BROADCAST_PS_BUFFERING);
 
 	wiphy_ext_feature_set(hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
 
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index aebff0e..7d34b45 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1786,6 +1786,12 @@ struct rtl8xxxu_cfo_tracking {
 #define RTL8XXXU_MAX_MAC_ID_NUM	128
 #define RTL8XXXU_BC_MC_MACID	0
 #define RTL8XXXU_BC_MC_MACID1	1
+/*
+ * Group addressed frames go out at 1 Mbps, so a byte takes 8 us. This fills
+ * most of the 12 ms ATIM window. The overhead covers preamble and contention.
+ */
+#define RTL8XXXU_BC_BYTES_PER_DTIM	1200
+#define RTL8XXXU_BC_OVERHEAD		48
 #define RTL8XXXU_MAX_SEC_CAM_NUM	64
 
 struct rtl8xxxu_hw_feature {
@@ -2028,6 +2034,7 @@ struct rtl8xxxu_fileops {
 	u8 ustime_tsf_edca;
 	u16 max_aggr_num;
 	u8 supports_ap:1;
+	u8 sw_dtim:1;
 	u16 max_macid_num;
 	u16 max_sec_cam_num;
 	u32 adda_1t_init;
-- 
2.43.0

