Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627441;
	b=p2Ku+JY8I9pZpq9QHdDmQYdMxEYL/sY5BFc3O4O5lUIbU5vnS1GAidQmYa2rFC0nrTCm
	 yFCCiQM6Yqzm9e+OwD0VwXN+VuC0x64pUkrDCvvzh8JJo3lsXEsM0yBuNRWrjslURjLGt
	 gGWbSJ3vo8IxUcKXTggZPv60NQsB0HRtEMb4zD2xAjReAm2oLpECqkNSu3tqcl/o8cRwK
	 K11bzPZarlMQcEVZdyjfN71/H3b4pyGTrABdZETrxqkn3fFVNzzheyPpwUWR3aFq15i7A
	 k+qH8fWtEYaCPcYhJMuanb6xgUD8iJEZH04soQxIrPDum/ARY1nHSRVNUCoaLis0Z2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627441;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=pkRLw8RzfZF33nudsbozF8RPdWoRZpKkU7R7ypCgjT8=;
	b=GUcrLq8gIK+u35aIdz4OnsPftDDw/QujjsHsfe03s9RGzUAmNEaaFcTNQEt34X787jgi
	 YCBWNEH3mKxHbGbVjbl0PllXC7RY9HzaWh+zW2xJcwTrycZM0nd7e5Bhzu1kAJlw0cLZ7
	 T8DKY17VaziI2PqmtTtPlyEGV8Rw1/Ahm1fYwPhCOrhdJVfyakM0ajdcxf0ouWakZbHoN
	 VdpYKzxnNcNq3gLG3MqjTKN7NitP3m/LVfQXUTS08jqVBnSvMMHRK8nLMCuu8PDJnho2L
	 95n1qS3wE3wPFRq3T5xtABPFehqKNS5Ss53b0wvRkiGz+uW+Gqjdf1eTxiiEJJ8wSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=aUEIlO90;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B439606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B439606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=aUEIlO90
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B77AZjgC709804, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796627436; bh=pkRLw8RzfZF33nudsbozF8RPdWoRZpKkU7R7ypCgjT8=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=aUEIlO90TmBca5fm71B09sDEgwPmcW2zrF6b89HffdSZ/bxXfkDNEUg7bj9kSyL8D
	 Xv+3d6CXrbCMxcHZd3Lq1qfzi6itwXKHllNd5LS2Q9dpIi74WzJmzDbonOUdrDphux
	 FCGoGTRnyb/J05XQEJIvNuF8Y+Tlu3qwkcxcBzxp9TDaiwzPZ4ePO0CJ6RziVxGhXn
	 7XprTtWzLtNnSM0A3foY1lkOoTkYpVnQmBgw3yhYlLWz8yisYtSQusYjSBR4qwvdfF
	 bKnRY2U9l2dmu6H+hQFODDry/tf/Xk2+yClYjv4txiDIKnM9uTI4Em7Hj6XwE7OnCt
	 oMazrXk7q6Uuw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B77AZjgC709804
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 15:10:35 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 15:10:36 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 15:10:36 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Mon, 7 Dec 2026 15:10:36 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <iacobcatalin@gmail.com>
Subject: [PATCH rtw] wifi: rtw89: correct reported RX freq to prevent dropping by mac80211
Date: Mon, 7 Dec 2026 15:10:06 +0800
Message-ID: <20261207071006.45778-1-pkshih@realtek.com>
X-Mailer: git-send-email 2.53.0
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
Content-Type: text/plain

The commit 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
validates rx_status->freq as frequency of primary channel, or RX packets
are dropped. However, the firmware of RTL8922A and RTL8922D report center
channel instead of primary channel once firmware enter power save mode.

The firmware will change to report primary channel as other chips do, but
we need a workaround to correct the frequency before that. Save the
code (encoded channel index) of primary and center channels, and recover
to the code of primary channel if center channel is reported. More, for
the MCC case, we can't simply recover it, so leave frequency to 0 and
let mac80211 to check the information.

Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
Reported-by: Catalin Iacob <iacobcatalin@gmail.com>
Closes: https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw89/core.h     |  6 ++++++
 drivers/net/wireless/realtek/rtw89/rtw8922a.c | 14 +++++++++++++-
 drivers/net/wireless/realtek/rtw89/rtw8922d.c | 14 +++++++++++++-
 3 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index 0d893b992a4a..f567954ce29c 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -6468,6 +6468,11 @@ struct rtw89_chanctx {
 	struct rtw89_chanctx_cfg *cfg;
 };
 
+struct rtw89_chan_idx_code {
+	u8 center_ch;
+	u8 primary_ch;
+};
+
 struct rtw89_edcca_bak {
 	u8 a;
 	u8 p;
@@ -7779,6 +7784,7 @@ struct rtw89_dev {
 		struct rtw89_tx_stat_info tx_stat;
 		struct rtw89_diag_bb diag;
 		struct rtw89_phy_path_diff path_diff;
+		struct rtw89_chan_idx_code chan_idx_code;
 	} bbs[RTW89_PHY_NUM];
 
 	struct wiphy_delayed_work track_work;
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922a.c b/drivers/net/wireless/realtek/rtw89/rtw8922a.c
index e48300287697..580155429c24 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922a.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922a.c
@@ -1491,6 +1491,8 @@ static void rtw8922a_ctrl_ch(struct rtw89_dev *rtwdev,
 			     const struct rtw89_chan *chan,
 			     enum rtw89_phy_idx phy_idx)
 {
+	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_idx);
+	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
 	static const u32 band_sel[2] = {0x4160, 0x4560};
 	u16 central_freq = chan->freq;
 	u8 central_ch = chan->channel;
@@ -1521,7 +1523,10 @@ static void rtw8922a_ctrl_ch(struct rtw89_dev *rtwdev,
 	if (band == RTW89_BAND_2G)
 		rtw8922a_set_cck_parameters(rtwdev, central_ch, phy_idx);
 
-	chan_idx = rtw89_encode_chan_idx(rtwdev, chan->primary_channel, band);
+	code->center_ch = rtw89_encode_chan_idx(rtwdev, chan->channel, band);
+	code->primary_ch = rtw89_encode_chan_idx(rtwdev, chan->primary_channel, band);
+
+	chan_idx = code->primary_ch;
 	rtw89_phy_write32_idx(rtwdev, R_MAC_PIN_SEL, B_CH_IDX_SEG0, chan_idx, phy_idx);
 }
 
@@ -3020,6 +3025,8 @@ static void rtw8922a_fill_freq_with_ppdu(struct rtw89_dev *rtwdev,
 					 struct rtw89_rx_phy_ppdu *phy_ppdu,
 					 struct ieee80211_rx_status *status)
 {
+	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_ppdu->phy_idx);
+	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
 	u8 chan_idx = phy_ppdu->chan_idx;
 	enum nl80211_band band;
 	u8 ch;
@@ -3027,6 +3034,11 @@ static void rtw8922a_fill_freq_with_ppdu(struct rtw89_dev *rtwdev,
 	if (chan_idx == 0)
 		return;
 
+	if (chan_idx == code->center_ch)
+		chan_idx = code->primary_ch;
+	else if (rtw89_get_entity_mode(rtwdev) == RTW89_ENTITY_MODE_MCC)
+		return;
+
 	rtw89_decode_chan_idx(rtwdev, chan_idx, &ch, &band);
 	status->freq = ieee80211_channel_to_frequency(ch, band);
 	status->band = band;
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922d.c b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
index bdf9bcf2cf22..ca180e9bf286 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922d.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
@@ -1912,6 +1912,8 @@ static void rtw8922d_ctrl_ch(struct rtw89_dev *rtwdev,
 			     const struct rtw89_chan *chan,
 			     enum rtw89_phy_idx phy_idx)
 {
+	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_idx);
+	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
 	u16 central_freq = chan->freq;
 	u8 band = chan->band_type;
 	u8 chan_idx;
@@ -1923,7 +1925,10 @@ static void rtw8922d_ctrl_ch(struct rtw89_dev *rtwdev,
 
 	rtw8922d_ctrl_ch_core(rtwdev, chan, phy_idx);
 
-	chan_idx = rtw89_encode_chan_idx(rtwdev, chan->primary_channel, band);
+	code->center_ch = rtw89_encode_chan_idx(rtwdev, chan->channel, band);
+	code->primary_ch = rtw89_encode_chan_idx(rtwdev, chan->primary_channel, band);
+
+	chan_idx = code->primary_ch;
 	rtw89_phy_write32_idx(rtwdev, R_MAC_PIN_SEL_BE4, B_CH_IDX_SEG0, chan_idx, phy_idx);
 
 	rtw8922d_set_gain(rtwdev, chan, RF_PATH_A, phy_idx);
@@ -3560,6 +3565,8 @@ static void rtw8922d_fill_freq_with_ppdu(struct rtw89_dev *rtwdev,
 					 struct rtw89_rx_phy_ppdu *phy_ppdu,
 					 struct ieee80211_rx_status *status)
 {
+	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_ppdu->phy_idx);
+	struct rtw89_chan_idx_code *encoded = &bb->chan_idx_code;
 	u8 chan_idx = phy_ppdu->chan_idx;
 	enum nl80211_band band;
 	u8 ch;
@@ -3567,6 +3574,11 @@ static void rtw8922d_fill_freq_with_ppdu(struct rtw89_dev *rtwdev,
 	if (chan_idx == 0)
 		return;
 
+	if (chan_idx == encoded->center_ch)
+		chan_idx = encoded->primary_ch;
+	else if (rtw89_get_entity_mode(rtwdev) == RTW89_ENTITY_MODE_MCC)
+		return;
+
 	rtw89_decode_chan_idx(rtwdev, chan_idx, &ch, &band);
 	status->freq = ieee80211_channel_to_frequency(ch, band);
 	status->band = band;

base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
-- 
2.53.0

