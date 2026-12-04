Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369374;
	b=xtMZw2ICHQJvBDtKaFQaBE21Hufc2St1LQhqUGLniOJtGY/oCpwillBxeeOUEmVzLpcN
	 JRX5ucR7x+gUHrqZaa0hXpOrJL1PcEMzV7AHdu/X8tc9vTEUblIFmZoH6xkENmaAI0AMW
	 uwiIrxKxC9LBkgLfSQGxZah97J9PhFwFShMZoK5jP3t3YAkxBk9X6A54OLI3iWeByBQ+2
	 V2WQiZqMv/6QTnHKo7J1kSms8ew+qKOMH2sJpPldJWOSn5zBIutdGS5j1J2PrArHL5A2G
	 RfDmU0R3KQDLK3P3S6fi32lY6gjl5LApIIKiYYf0bKM0Qso59f22gyf/E9U/F/P+F+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369374;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=OzVEPt/CotSUnIbiAk3lEIUK46Dgfbjd1v4Ten+h8uk=;
	b=y7fRWfjR6XTkuehl+lVlOoKax2tb3r74R8SaHqYiENalkBINsNZI6dbNISZM9ek6SQ9C
	 RA/afXdaiYOCKuH2KRxED+peSMlHCAWyTHEDfcEtWLhU65Nk7++4o3e67gcZOqNJWkq9h
	 QJbvsAe+bS3Mt3AaKB8MZac0r5no/mpuss2+T46MYpieRShpR3MhJ7a4tiSuVVKFj822u
	 AIvBjKQUOCpYsmYWRgt4fcl0JrRnGOFduw2OosfbeQFHVWfntXpgxTDzwSrDhDPl8c942
	 ykH8vQbWZUSGZa5U2rMyy5ShsQKYStoEGlsQSXr9RR7w+vxJ+H3RLo4xw7adKHlWcMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mA8scjvB;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AB6606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AB6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mA8scjvB
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B47TVY402626932, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796369371; bh=OzVEPt/CotSUnIbiAk3lEIUK46Dgfbjd1v4Ten+h8uk=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=mA8scjvBOivmZQQqoDgGgi2SAfKT/2SRo+esWV7rhPVofjTs1i4eHvqEOfKCSHCG2
	 VU/2UpJmggd/CGSoChvqLde7njepKgd8jg1Xi+IPt9K7IXZLhwyMcmRlwDJbLj/l+7
	 GvHfEkCTpFeXtaeUNTQZnNC5knnsFRYJ4Pz79F81okHgNufHV+My6CLwhFZoBHaasA
	 Dv7XO4TfwFD0YOvzuUUt7FzYE3GfNJQHjPRS71V3JvoyvhZo85bHiiuNAA6fsxZ2CN
	 M+d5S/RNtcFmaH+l77PJG/YAHgJ5EjrjGFFCvD93LHGUmkc1Jlj8o8YBBkGgKr2Qhw
	 qikreDFLXyq1w==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B47TVY402626932
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 15:29:31 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 15:29:31 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 15:29:31 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 15:29:31 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <gary.chang@realtek.com>, <timlee@realtek.com>
Subject: [PATCH rtw-next 1/2] wifi: rtw89: recover from RFK overflow on RTL8852B/RTL8852BT
Date: Fri, 4 Dec 2026 15:28:57 +0800
Message-ID: <20261204072858.56688-2-pkshih@realtek.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204072858.56688-1-pkshih@realtek.com>
References: <20261204072858.56688-1-pkshih@realtek.com>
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

From: Chih-Kang Chang <gary.chang@realtek.com>

The RTL8852B/RTL8852BT may occasionally encounter an RFK overflow
condition, preventing the device from transmitting or receiving
packets, including beacon frames.

To recover from this condition, check the RFK status upon beacon loss
and trigger an RF reset if an overflow is detected.

Signed-off-by: Chih-Kang Chang <gary.chang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw89/core.h          | 9 +++++++++
 drivers/net/wireless/realtek/rtw89/mac.c           | 3 +++
 drivers/net/wireless/realtek/rtw89/rtw8851b.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852a.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852b.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c  | 4 ++--
 drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.h  | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt.c     | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.c | 4 ++--
 drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.h | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8852c.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8922a.c      | 1 +
 drivers/net/wireless/realtek/rtw89/rtw8922d.c      | 1 +
 13 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index 8425bd0b3b83..f326f5b26911 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -5017,6 +5017,7 @@ struct rtw89_chip_ops {
 	void (*rfk_scan)(struct rtw89_dev *rtwdev, struct rtw89_vif_link *rtwvif_link,
 			 bool start);
 	void (*rfk_track)(struct rtw89_dev *rtwdev);
+	void (*lck_check)(struct rtw89_dev *rtwdev);
 	void (*power_trim)(struct rtw89_dev *rtwdev);
 	void (*set_txpwr)(struct rtw89_dev *rtwdev,
 			  const struct rtw89_chan *chan,
@@ -8918,6 +8919,14 @@ static inline void rtw89_chip_rfk_hw_init(struct rtw89_dev *rtwdev)
 		chip->ops->rfk_hw_init(rtwdev);
 }
 
+static inline void rtw89_chip_lck_check(struct rtw89_dev *rtwdev)
+{
+	const struct rtw89_chip_info *chip = rtwdev->chip;
+
+	if (chip->ops->lck_check)
+		chip->ops->lck_check(rtwdev);
+}
+
 static inline
 void rtw89_chip_bb_preinit(struct rtw89_dev *rtwdev)
 {
diff --git a/drivers/net/wireless/realtek/rtw89/mac.c b/drivers/net/wireless/realtek/rtw89/mac.c
index 598ce5e93ad7..7d10367705e5 100644
--- a/drivers/net/wireless/realtek/rtw89/mac.c
+++ b/drivers/net/wireless/realtek/rtw89/mac.c
@@ -5425,6 +5425,9 @@ rtw89_mac_bcn_fltr_rpt(struct rtw89_dev *rtwdev, struct rtw89_vif_link *rtwvif_l
 			if (start_detect)
 				return;
 
+			rtw89_leave_lps(rtwdev);
+			rtw89_chip_lck_check(rtwdev);
+
 			ieee80211_beacon_loss(vif);
 		}
 
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8851b.c b/drivers/net/wireless/realtek/rtw89/rtw8851b.c
index a089af82aca1..2eee16af80bf 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8851b.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8851b.c
@@ -2519,6 +2519,7 @@ static const struct rtw89_chip_ops rtw8851b_chip_ops = {
 	.rfk_band_changed	= rtw8851b_rfk_band_changed,
 	.rfk_scan		= rtw8851b_rfk_scan,
 	.rfk_track		= rtw8851b_rfk_track,
+	.lck_check		= NULL,
 	.power_trim		= rtw8851b_power_trim,
 	.set_txpwr		= rtw8851b_set_txpwr,
 	.set_txpwr_ctrl		= rtw8851b_set_txpwr_ctrl,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852a.c b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
index 5ff73cfde329..890ce6fb71bb 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852a.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
@@ -2298,6 +2298,7 @@ static const struct rtw89_chip_ops rtw8852a_chip_ops = {
 	.rfk_band_changed	= rtw8852a_rfk_band_changed,
 	.rfk_scan		= rtw8852a_rfk_scan,
 	.rfk_track		= rtw8852a_rfk_track,
+	.lck_check		= NULL,
 	.power_trim		= rtw8852a_power_trim,
 	.set_txpwr		= rtw8852a_set_txpwr,
 	.set_txpwr_ctrl		= rtw8852a_set_txpwr_ctrl,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852b.c b/drivers/net/wireless/realtek/rtw89/rtw8852b.c
index 82f131ac77a5..5120c4d79998 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852b.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852b.c
@@ -891,6 +891,7 @@ static const struct rtw89_chip_ops rtw8852b_chip_ops = {
 	.rfk_band_changed	= rtw8852b_rfk_band_changed,
 	.rfk_scan		= rtw8852b_rfk_scan,
 	.rfk_track		= rtw8852b_rfk_track,
+	.lck_check		= rtw8852b_lck_check,
 	.power_trim		= rtw8852bx_power_trim,
 	.set_txpwr		= rtw8852bx_set_txpwr,
 	.set_txpwr_ctrl		= rtw8852bx_set_txpwr_ctrl,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c
index 29a82b1c4457..3abbe5e7b22e 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c
@@ -4015,7 +4015,7 @@ static bool _set_s0_arfc18(struct rtw89_dev *rtwdev, u32 val)
 	return !!ret;
 }
 
-static void _lck_check(struct rtw89_dev *rtwdev)
+void rtw8852b_lck_check(struct rtw89_dev *rtwdev)
 {
 	u32 tmp;
 
@@ -4069,7 +4069,7 @@ static void _set_ch(struct rtw89_dev *rtwdev, u32 val)
 
 	timeout = _set_s0_arfc18(rtwdev, val);
 	if (!timeout)
-		_lck_check(rtwdev);
+		rtw8852b_lck_check(rtwdev);
 }
 
 static void _ch_setting(struct rtw89_dev *rtwdev, enum rtw89_rf_path path,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.h b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.h
index 5fae980d5e2c..7fd7fddcdab7 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.h
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.h
@@ -7,6 +7,7 @@
 
 #include "core.h"
 
+void rtw8852b_lck_check(struct rtw89_dev *rtwdev);
 void rtw8852b_rck(struct rtw89_dev *rtwdev);
 void rtw8852b_dack(struct rtw89_dev *rtwdev, enum rtw89_chanctx_idx chanctx_idx);
 void rtw8852b_iqk(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy_idx,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852bt.c b/drivers/net/wireless/realtek/rtw89/rtw8852bt.c
index 00c4cde28be9..fba0595daf2b 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852bt.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852bt.c
@@ -739,6 +739,7 @@ static const struct rtw89_chip_ops rtw8852bt_chip_ops = {
 	.rfk_band_changed	= rtw8852bt_rfk_band_changed,
 	.rfk_scan		= rtw8852bt_rfk_scan,
 	.rfk_track		= rtw8852bt_rfk_track,
+	.lck_check		= rtw8852bt_lck_check,
 	.power_trim		= rtw8852bx_power_trim,
 	.set_txpwr		= rtw8852bx_set_txpwr,
 	.set_txpwr_ctrl		= rtw8852bx_set_txpwr_ctrl,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.c b/drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.c
index 433807e712e4..91c0beb984e2 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.c
@@ -4074,7 +4074,7 @@ static bool _set_s0_arfc18(struct rtw89_dev *rtwdev, u32 val)
 	return !!ret;
 }
 
-static void _lck_check(struct rtw89_dev *rtwdev)
+void rtw8852bt_lck_check(struct rtw89_dev *rtwdev)
 {
 	u32 tmp;
 
@@ -4132,7 +4132,7 @@ static void _set_ch(struct rtw89_dev *rtwdev, u32 val)
 	timeout = _set_s0_arfc18(rtwdev, val);
 	rtw89_write_rf(rtwdev, RF_PATH_A, RR_LDO, RFREG_MASK, bak);
 	if (!timeout)
-		_lck_check(rtwdev);
+		rtw8852bt_lck_check(rtwdev);
 }
 
 static void _ch_setting(struct rtw89_dev *rtwdev, enum rtw89_rf_path path,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.h b/drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.h
index a663bbda4075..55d316327a23 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.h
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.h
@@ -7,6 +7,7 @@
 
 #include "core.h"
 
+void rtw8852bt_lck_check(struct rtw89_dev *rtwdev);
 void rtw8852bt_rck(struct rtw89_dev *rtwdev);
 void rtw8852bt_dack(struct rtw89_dev *rtwdev, enum rtw89_chanctx_idx chanctx_idx);
 void rtw8852bt_iqk(struct rtw89_dev *rtwdev, enum rtw89_phy_idx phy_idx,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852c.c b/drivers/net/wireless/realtek/rtw89/rtw8852c.c
index 5ad1bef0f3ea..28fcdd4dc233 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852c.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852c.c
@@ -3099,6 +3099,7 @@ static const struct rtw89_chip_ops rtw8852c_chip_ops = {
 	.rfk_band_changed	= rtw8852c_rfk_band_changed,
 	.rfk_scan		= rtw8852c_rfk_scan,
 	.rfk_track		= rtw8852c_rfk_track,
+	.lck_check		= NULL,
 	.power_trim		= rtw8852c_power_trim,
 	.set_txpwr		= rtw8852c_set_txpwr,
 	.set_txpwr_ctrl		= rtw8852c_set_txpwr_ctrl,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922a.c b/drivers/net/wireless/realtek/rtw89/rtw8922a.c
index d8c7675e413c..837d8f61ce5d 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922a.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922a.c
@@ -3149,6 +3149,7 @@ static const struct rtw89_chip_ops rtw8922a_chip_ops = {
 	.rfk_band_changed	= rtw8922a_rfk_band_changed,
 	.rfk_scan		= rtw8922a_rfk_scan,
 	.rfk_track		= rtw8922a_rfk_track,
+	.lck_check		= NULL,
 	.power_trim		= rtw8922a_power_trim,
 	.set_txpwr		= rtw8922a_set_txpwr,
 	.set_txpwr_ctrl		= rtw8922a_set_txpwr_ctrl,
diff --git a/drivers/net/wireless/realtek/rtw89/rtw8922d.c b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
index f86bc0657c60..74047c2630a1 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8922d.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8922d.c
@@ -3726,6 +3726,7 @@ static const struct rtw89_chip_ops rtw8922d_chip_ops = {
 	.rfk_band_changed	= rtw8922d_rfk_band_changed,
 	.rfk_scan		= rtw8922d_rfk_scan,
 	.rfk_track		= rtw8922d_rfk_track,
+	.lck_check		= NULL,
 	.power_trim		= rtw8922d_power_trim,
 	.set_txpwr		= rtw8922d_set_txpwr,
 	.set_txpwr_ctrl		= rtw8922d_set_txpwr_ctrl,
-- 
2.53.0

