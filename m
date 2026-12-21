Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860198;
	b=UuZ3UmtgosJzbyjElxe1WcvUZ6MhvMnFse6MD+OXoDtP6ETlwKAXo/RGPdhO8MjT57Av
	 4e3/JkAF7xwJmeAMRKjULbQ1iwStbQCMXR4N4t/XWStkKlP912i0/AqN9dyxmdZK3iAac
	 aICEvMpXWgidrlWMHQU+S7f2z017e6vxBNn1Bc09cpjQZlYvkJV9qWiDo2xL1briyB9Gd
	 doRRrbq/shmgsLwtKjx1rSgSsEh+hCzJ2uWkuZ/q/lk9bZh4RUAdzFHMrBodIAPJ4jDS0
	 hY/17PHjxqnhB4CuOB/FXj8jToKrUv+a2AQ4BKHEIDnHJ9GFI9YVmJPk+7+yGklLNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860198;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=qMnVV7NVtEtom67HDEce33xzx6xDXXYrlfAthnqCk/E=;
	b=AR+9/JKMIlqXsWyjYdLQBRZJy7zh+vQEfAdGmiRQRvzwrwY7amrhQmQegS++89FjS7Po
	 CPQ78A0yhOKiCeBtgw4kJVA2MEYFZeY+BOsgdggVO+IWDU0SNgTiE52FbFA0L8xW3EOUZ
	 6uH/ZsVeHQUGny/h4POXiyZmnN/d8vWHjPbjAjPgFJWwW5OKZkz+kgBbZwdqGF0YGIiQ7
	 4z5aFxTAEoF5toPYt/BT2iTDkbYXYL2Lu50TNakJ6JvbRI9wABzn8WPqoBaYkmcvVMtR1
	 fDPKT5fkmwDgGRPPDw2iKq2sIbZG4zZfp2kb8oAZioQjKfgtLBK0zUh7Ol3q9+BQIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=NmIEWGo3;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=IirlaSXd;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC38A60A2623
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC38A60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=NmIEWGo3;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=IirlaSXd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860188;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=2hYbPdQmoiKc/7SVVQZg3LEwhEAJmJpJAjW8zuX+jNs=;
	b=NmIEWGo3ljkKVOzlQdGIF2HzTVtpqCHzJJlMM4TA/u94NaSPnzw/x/BhUM3gldwN
	KQBMclsMj5s0aqn91Ktcj1IRmTj4YoA4sJFdznoBQbiZa4QIQmdortLp8SZA5xRi41Y
	Xd31cWZqfm0Qy3zEwuudVQXh2ZNWhbRafdKzC5vJyQKAkVbY9tIwV4qOvUhuWqNxVwX
	Px6ss+qKzS6ckuKOdOiQfBcFV1T7PXhg9+f5aBzPSbqMWqzoYDDPFS+J7Ecr4kYi/5T
	9vHwJ5Bmvql6D43K2RVAxmPvTYYuNgjbbRwEB03AsqUu5FRMIeTB+dQ7877xTXP1ylG
	C3QSPLpefw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860188;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=2hYbPdQmoiKc/7SVVQZg3LEwhEAJmJpJAjW8zuX+jNs=;
	b=IirlaSXdYqoKjD3DBoO1SAgsRsaTLOhPb7OK7XbAt6QIyJMzs8AkDIChQdSTjbUk
	A7S7t7yaleYVD2mHBMI026iBvMoox224jLykFL8Cj+NUNp2CFMqio5ums8lWHO9niH/
	TXLruSU+JM2gj+OuNm5NnuLGvm7n3b8dLPkJwqbA=
Message-ID: <010001a298d16118-bdc5092d-549a-455a-9a5e-86f830bb8322-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
References:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v6 12/13] wifi: rtw88: add 8189e chip core
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 13:36:28 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.21-24.110.104.197

Add the core RTL8189E chip driver for S9082C (bit-scrambled 8189ES
derivative), reusing rtw8723x common helpers for efuse parsing,
LDO25, TX power index setting, and false alarm statistics, plus
rtw_phy_cck_pd_set() and empty BT-coexistence stubs.

Firmware is referenced as rtw88/rtw8189e_fw.bin (matching standard
rtw88 naming), and TX/RX queue mapping, TX_REPORT1 handling, DATA_SC
subchannel selection, CMD52-only ranges (including H2C mailboxes), and
SDIO TX credit/OQT checks (returning -EAGAIN on empty OQT) are unified
around the logical register space. Implement .set_ampdu_factor to cap
REG_AMPDU_MAX_LENGTH nibbles per peer HT AMPDU factor, and sign-extend
IQK results via iqkxy_to_s32() before abs() in similarity checks.

Set c2h_ra_report_size to 0, skip per-STA RRSR rate clamping in
rtw_phy_rrsr_update(), and omit NL80211_STA_INFO_TX_BITRATE in
rtw_ops_sta_statistics(), and reject rtw_ops_set_bitrate_mask() with
-EOPNOTSUPP when c2h_ra_report_size is 0, since 8189E does not emit
C2H_RA_RPT frames.

Restrict interface_modes for RTW_CHIP_TYPE_8189E to
NL80211_IFTYPE_STATION until AP and IBSS beaconing are validated on
hardware.

Document c2h_ra_report_size =3D=3D 0 in struct rtw_chip_info, =
map rtw88
RTW_RATEID_* values to the 8188E hardware RATE_ID table, and =
force
USE_RATE =3D 1 in rtw8189e_fill_txdesc() so TX starts from =
W5_DATARATE
with hardware fallback when firmware RA is unavailable.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/Kconfig    |    4 +
 drivers/net/wireless/realtek/rtw88/Makefile   |    3 +
 drivers/net/wireless/realtek/rtw88/mac80211.c |   10 +-
 drivers/net/wireless/realtek/rtw88/main.c     |    9 +-
 drivers/net/wireless/realtek/rtw88/main.h     |    2 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    3 +-
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1684 +++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rtw8189e.h |   11 +
 8 files changed, 1720 insertions(+), 6 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h

diff --git a/drivers/net/wireless/realtek/rtw88/Kconfig =
b/drivers/net/wireless/realtek/rtw88/Kconfig
index 6434db3250ad..=
7a9ddb7b3228 100644
--- a/drivers/net/wireless/realtek/rtw88/Kconfig
+++ b/drivers/net/wireless/realtek/rtw88/Kconfig
@@ -33,6 +33,10 @@ config =
RTW88_8822C
 config RTW88_8723X
 	tristate
=20
+config RTW88_8189E
+	tristate
+	select RTW88_8723X
+
 config RTW88_8703B
 	tristate
 	select RTW88_8723X
diff --git a/drivers/net/wireless/realtek/rtw88/Makefi=
le b/drivers/net/wireless/realtek/rtw88/Makefile
index 6889b3796449..=
8e7aa4b383a2 100644
--- a/drivers/net/wireless/realtek/rtw88/Makefile
+++ b/drivers/net/wireless/realtek/rtw88/Makefile
@@ -49,6 +49,9 @@ =
rtw88_8822cu-objs		:=3D rtw8822cu.o
 obj-$(CONFIG_RTW88_8723X)	+=3D =
rtw88_8723x.o
 rtw88_8723x-objs		:=3D rtw8723x.o
=20
+obj-$(CONFIG_RTW88_8189E)	+=3D rtw88_8189e.o
+rtw88_8189e-objs		:=3D =
rtw8189e.o rtw8189e_table.o
+
 obj-$(CONFIG_RTW88_8703B)	+=3D rtw88_8703b.o
 rtw88_8703b-objs		:=3D rtw8703b.o rtw8703b_tables.o
=20
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c =
b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..=
c3c1db8f588a 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -797,9 +797,12 @@ static void rtw_ops_sta_statistics(struct ieee80211_hw=
 *hw,
 				   struct station_info *sinfo)
 {
 	struct rtw_sta_info *si =3D =
(struct rtw_sta_info *)sta->drv_priv;
+	struct rtw_dev *rtwdev =3D =
hw->priv;
=20
-	sinfo->txrate =3D si->ra_report.txrate;
-	sinfo->filled |=3D BIT_ULL(NL80211_STA_INFO_TX_BITRATE);
+	if (rtwdev->chip->c2h_ra_report_size) {
+		sinfo->txrate =3D =
si->ra_report.txrate;
+		sinfo->filled |=3D BIT_ULL(NL80211_STA_INFO_TX_BIT=
RATE);
+	}
 }
=20
 static void rtw_ops_flush(struct ieee80211_hw *hw,
@@ -861,6 +864,9 @@ static int rtw_ops_set_bitrate_mask(struct ieee80211_hw=
 *hw,
 {
 	struct rtw_dev *rtwdev =3D hw->priv;
=20
+	if (!rtwdev->chip->c2h_ra_report_size)
+		return -EOPNOTSUPP;
+
 	mutex_lock(&rtwdev->mutex);
 	rtw_ra_mask_info_update(rtwdev, vif, mask);
 	mutex_unlock(&rtwdev->mutex);
diff --git a/drivers/net/wireless/realtek/r=
tw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index 49318da67de3..5da552649b85 100644
--- a/drivers/net/wireless/realtek/=
rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2307,9 +2307,12 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct =
ieee80211_hw *hw)
 	ieee80211_hw_set(hw, TX_AMSDU);
 	ieee80211_hw_set(hw, SINGLE_SCAN_ON_ALL_BANDS);
=20
-	hw->wiphy->interface_modes =3D BIT(NL80211_IFTYPE_STATION) |
-				     BIT(NL80211_IFTYPE_AP) |
-				     BIT(NL80211_IFTYPE_ADHOC);
+	if (rtwdev->chip->id =3D=3D RTW_CHIP_TYPE_8189E)
+		=
hw->wiphy->interface_modes =3D BIT(NL80211_IFTYPE_STATION);
+	else
+		hw->wiphy->interface_modes =3D BIT(NL80211_IFTYPE_STATION) |
+					     BIT(NL80211_IFTYPE_AP) |
+					     BIT(NL80211_IFTYPE_ADHOC);
 	hw->wiphy->available_antennas_tx =3D hal->antenna_tx;
 	hw->wiphy->available_antennas_rx =3D hal->antenna_rx;
=20
diff --git a/drivers/net/wireless/realtek/rtw88/main.h =
b/drivers/net/wireless/realtek/rtw88/main.h
index 3df2d5f79b0d..=
61e54e8a78db 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -199,6 +199,7 @@ enum =
rtw_chip_type {
 	RTW_CHIP_TYPE_8821A,
 	RTW_CHIP_TYPE_8812A,
 	RTW_CHIP_TYPE_8814A,
+	RTW_CHIP_TYPE_8189E,
 };
=20
 enum rtw_tx_queue_type {
@@ -1271,6 +1272,7 @@ struct rtw_chip_info {
 	bool amsdu_in_ampdu;
 	u8 usb_tx_agg_desc_num;
 	bool hw_feature_report;
+	/* 0 if the chip does not emit C2H RA reports; also gates RA/RRSR */
 	u8 c2h_ra_report_size;
 	bool old_datarate_fb_limit;
=20
diff --git a/drivers/net/wireless/realtek/rtw88/phy.c =
b/drivers/net/wireless/realtek/rtw88/phy.c
index 65ae342b24dd..0ab32f19b667=
 100644
--- a/drivers/net/wireless/realtek/rtw88/phy.c
+++ b/drivers/net/wireless/realtek/rtw88/phy.c
@@ -660,7 +660,8 @@ static =
void rtw_phy_rrsr_update(struct rtw_dev *rtwdev)
 	struct rtw_dm_info =
*dm_info =3D &rtwdev->dm_info;
=20
 	dm_info->rrsr_mask_min =3D =
RRSR_RATE_ORDER_MAX;
-	rtw_iterate_stas(rtwdev, rtw_phy_rrsr_mask_min_iter,=
 rtwdev);
+	if (rtwdev->chip->c2h_ra_report_size)
+		=
rtw_iterate_stas(rtwdev, rtw_phy_rrsr_mask_min_iter, rtwdev);
 	rtw_write32_mask(rtwdev, REG_RRSR, RRSR_RATE_ORDER_MAX,
 			 dm_info->rrsr_val_init & dm_info->rrsr_mask_min);
 }
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8189e.c =
b/drivers/net/wireless/realtek/rtw88/rtw8189e.c
new file mode 100644
index 000000000000..e7f021f96218
--- /dev/null
+++ b/drivers/net/wireless/r=
ealtek/rtw88/rtw8189e.c
@@ -0,0 +1,1684 @@
+// SPDX-License-Identifier: =
GPL-2.0 OR BSD-3-Clause
+/* Copyright(c) 2026 Realtek Corporation
+ * Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to>
+ */
+
+#include <linux/bitops.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/unaligned.h>
+#include "main.h"
+#include "coex.h"
+#include "fw.h"
+#include "mac.h"
+#include "phy.h"
+#include "reg.h"
+#include "rtw8189e.h"
+#include "rtw8189e_table.h"
+#include "rtw8723x.h"
+#include "rx.h"
+#include "sdio.h"
+#include "tx.h"
+
+struct rtw8189e_tx_desc {
+	__le32 w0;
+	__le32 w1;
+	__le32 w2;
+	__le32 w3;
+	__le32 w4;
+	__le32 w5;
+	__le32 w6;
+	__le32 w7;
+} __packed;
+
+#define RTW8189E_TXD_W0_FS			BIT(27)
+#define RTW8189E_TXD_W0_OWN			BIT(31)
+#define RTW8189E_TXD_W1_MACID			=
GENMASK(5, 0)
+#define RTW8189E_TXD_W1_RATE_ID			GENMASK(19, 16)
+#define RTW8189E_TXD_W1_NAVUSEHDR		BIT(20)
+#define =
RTW8189E_TXD_W1_PKT_OFFSET		GENMASK(30, 26)
+#define RTW8189E_TXD_W2_BK			=
BIT(16)
+#define RTW8189E_TXD_W3_SW_SEQ			GENMASK(27, 16)
+#define RTW8189E_TXD_W3_EN_HWSEQ		BIT(31)
+#define RTW8189E_TXD_W4_RTSRATE=
			GENMASK(4, 0)
+#define RTW8189E_TXD_W4_HW_SSN_SEL		GENMASK(7, 6)
+#define RTW8189E_TXD_W4_USE_RATE		BIT(8)
+#define RTW8189E_TXD_W4_DISDATAF=
B		BIT(10)
+#define RTW8189E_TXD_W4_USE_RTS			BIT(12)
+#define RTW8189E_TXD_W4_HW_RTS_EN		BIT(13)
+#define =
RTW8189E_TXD_W4_DATA_SC			GENMASK(21, 20)
+#define RTW8189E_TXD_W4_DATA_STB=
C		GENMASK(23, 22)
+#define RTW8189E_TXD_W4_DATA_SHORT		BIT(24)
+#define RTW8189E_TXD_W4_DATA_BW			BIT(25)
+#define =
RTW8189E_TXD_W4_RTS_SHORT		BIT(26)
+#define RTW8189E_TXD_W5_DATARATE		=
GENMASK(5, 0)
+#define RTW8189E_TXD_W5_SGI			BIT(6)
+#define RTW8189E_TXD_W5_DATARATE_FB_LIMIT	GENMASK(12, 8)
+#define RTW8189E_TXD_W5_RTS_FB_LIMIT		GENMASK(16, 13)
+#define RTW8189E_TXD_W6_MAX_AGG_NUM		GENMASK(15, 11)
+#define RTW8189E_TXD_W7_SW_DEFINE		GENMASK(27, 16)
+
+#define RTW8189E_RXD_W0_TXRPT2_LEN		GENMASK(9, 0)
+#define =
RTW8189E_RXD_W1_MACID			GENMASK(4, 0)
+#define RTW8189E_RXD_W3_RX_RATE			=
GENMASK(5, 0)
+#define RTW8189E_RXD_W3_BW			BIT(9)
+#define =
RTW8189E_RXD_W3_RPT_SEL			GENMASK(15, 14)
+
+#define RTW8189E_RX_RPT_NORMAL=
			0
+#define RTW8189E_RX_RPT_TX1			1
+#define RTW8189E_RX_RPT_TX2			2
+#define RTW8189E_RX_RPT_HIS			3
+#define RTW8189E_TX_RPT1_LEN			8
+#define RTW8189E_TX_RPT1_CCX_INT		BIT(7)
+#define RTW8189E_TX_RPT1_PKT_OK	=
		BIT(6)
+#define RTW8189E_TX_RPT1_SW_DEFINE_OFF		7
+
+#define RTW8189E_FW_HDR_SIG_MASK		0xfff0
+#define RTW8189E_FW_HDR_SIG			=
0x88e0
+#define RTW8189E_FW_MAX_SIZE			16384
+
+#define =
RTW8189E_SDIO_LOCAL_BASE		0x2000
+#define RTW8189E_SDIO_MAC_OFFSET		0x4000
+#define RTW8189E_SDIO_IOREG_DIRECT_MAX		0x100
+#define =
RTW8189E_SDIO_OQT_FREE_PG		(SDIO_LOCAL_OFFSET + 0x0025)
+
+#define REG_ANT_SW_SEL				0x0016
+#define BIT_ANT_SW_SEL_MAIN			0x09
+#define REG_MCU_IO_RST				(REG_RSV_CTRL + 1)
+#define BIT_MCU_IO_RST				=
BIT(3)
+#define BIT_RSV_CTRL_WL_ISO			BIT(1)
+
+#define =
RTW8189E_RQPN_HPQ_NUM			0
+#define RTW8189E_RQPN_LPQ_NUM			9
+#define RTW8189E_RQPN_PUBQ_NUM			238
+#define RTW8189E_SDIO_HQ_MAX_LEN		=
0x7777
+#define RTW8189E_SDIO_NQ_MAX_LEN		0x7777
+#define =
RTW8189E_SDIO_LQ_MAX_LEN		0x7c7c
+#define RTW8189E_RX_AGG_PG_TH			0x24
+#define RTW8189E_RX_AGG_TO			0x06
+
+#define RTW8189E_SC_DONT_CARE			0
+#define RTW8189E_SC_LOWER			1
+#define RTW8189E_SC_UPPER			2
+
+#define REG_TRXFF_BNDY_8189E			(REG_TRXFF_BNDY + 2)
+#define BITS_LLT_ADDR				GENMASK(15, 8)
+#define BITS_LLT_DATA				=
GENMASK(7, 0)
+#define BITS_LLT_OP				GENMASK(31, 30)
+#define REG_SDIO_HQ_MAX_LEN			0x0218
+#define REG_SDIO_NQ_MAX_LEN			0x021a
+#define REG_SDIO_LQ_MAX_LEN			0x021c
+#define BIT_TX_RPT1_EN				BIT(0)
+#define BIT_TX_RPT2_EN				BIT(1)
+#define REG_SPUR_CTRL				0x04d3
+#define REG_BWOPMODE				0x0603
+#define BIT_BW_20MHZ				BIT(2)
+
+#define REG_FPGA0_XA_HSSI_PARM1			0x0820
+#define REG_FPGA0_XB_HSSI_PARM1	=
		0x0828
+#define REG_FPGA0_XA_LSSI_PARM			0x0840
+#define =
REG_FPGA0_XAB_RF_PARM			0x0878
+#define REG_FPGA0_ANT_SWITCH			0x0914
+#define REG_CONFIG_ANT_A			0x0b68
+#define REG_OFDM1_CSI_FIX			0x0d3c
+#define BIT_MASK_CSI_FIX			GENMASK(8, 6)
+
+#define BIT_HSSI1_PI_EN				=
BIT(8)
+#define BIT_HSSI2_ADDR_MSK			GENMASK(30, 23)
+#define BIT_HSSI2_TRIG				BIT(31)
+#define BIT_SIPI_ADDR_MSK			GENMASK(27,=
 20)
+#define BIT_RFCFGCH_CH_MSK			GENMASK(9, 0)
+#define =
BIT_RFCFGCH_BW_MSK			GENMASK(11, 10)
+#define BIT_RFCFGCH_TX_MSK			=
GENMASK(14, 12)
+#define BIT_XTAL_CAP_MSK			GENMASK(5, 0)
+#define BIT_XTAL_CAP_LO_MSK			GENMASK(5, 0)
+#define BIT_XTAL_CAP_HI_MSK		=
	GENMASK(11, 6)
+#define BIT_XTAL_CTRL_MSK			GENMASK(22, 11)
+/* bitrev8 per byte yields 0xac82 on the bus */
+#define =
S9082C_XTAL_PLL_FIX			0x3541
+#define BIT_CCK_AGC_LNA_MSK			GENMASK(7, 5)
+#define BIT_CCK_AGC_VGA_MSK			GENMASK(4, 0)
+#define BIT_OFDM_GAIN_MSK			=
GENMASK(5, 0)
+#define BIT_OFDM_PWDB_MSK			GENMASK(7, 1)
+#define BIT_OFDM_BW40_RES_MSK			GENMASK(11, 10)
+#define =
BIT_BB_PWR_SAV5_BW40_MSK		GENMASK(27, 26)
+#define BIT_BB_CCK_OFDM_EN_MSK		=
	GENMASK(25, 24)
+#define BIT_IQK_TX0_EXT_A			BIT(24)
+#define BIT_IQK_TX0_EXT_C			BIT(26)
+#define BIT_IQK_A_PI_MOD_MSK			=
GENMASK(31, 8)
+#define BIT_IQK_RX_PATH_MSK			GENMASK(27, 24)
+
+static const struct rtw_pwr_seq_cmd rtw8189e_enable_seq[] =3D {
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_WRITE, BIT_HCI_SUS_REQ, 0x00},
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_POLLING, BIT_HCI_RESUME_RDY, BIT_HCI_RESUME_RDY},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(3) | BIT(4), 0x00},
+	{0x0006,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_POLLING, BIT(1), BIT(1)},
+	{0x0002,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, =
BIT_FEN_BB_RSTB | BIT_FEN_BB_GLB_RST, 0x00},
+	{0x0026,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(7), BIT(7)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(7),=
 0x00},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(3) | BIT(4), 0x00},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(0), BIT(0)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_POLLING, BIT(0), 0x00},
+	{0x0023,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(4),=
 0x00},
+	{0xFFFF,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 0,
+	 RTW_PWR_CMD_END, 0, 0},
+};
+
+static const struct rtw_pwr_seq_cmd =
rtw8189e_disable_seq[] =3D {
+	{0x001F,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0xff, =
0x00},
+	{0x0023,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(4), BIT(4)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(1), BIT(1)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_POLLING, =
BIT(1), 0x00},
+	{0x0026,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(7), BIT(7)},
+	{0x0005,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(3) | BIT(4), BIT(3)},
+	{0x0007,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, 0xff, 0x00},
+	{0x0041,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_MAC,
+	 RTW_PWR_CMD_WRITE, BIT(4)=
, 0x00},
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_WRITE, BIT_HCI_SUS_REQ, =
BIT_HCI_SUS_REQ},
+	{0x0086,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_SDIO_MSK,
+	 RTW_PWR_ADDR_SDIO,
+	 RTW_PWR_CMD_POLLING, =
BIT_HCI_RESUME_RDY, 0x00},
+	{0xFFFF,
+	 RTW_PWR_CUT_ALL_MSK,
+	 RTW_PWR_INTF_ALL_MSK,
+	 0,
+	 RTW_PWR_CMD_END, 0, 0},
+};
+
+static const struct rtw_pwr_seq_cmd * const rtw8189e_card_enable_flow[] =
=3D {
+	rtw8189e_enable_seq,
+	NULL
+};
+
+static const struct =
rtw_pwr_seq_cmd * const rtw8189e_card_disable_flow[] =3D {
+	rtw8189e_disable_seq,
+	NULL
+};
+
+static const struct rtw_rfe_def =
rtw8189e_rfe_defs[] =3D {
+	[0] =3D { .phy_pg_tbl =3D &rtw8189e_bb_pg_tbl,
+		.txpwr_lmt_tbl =3D &rtw8189e_txpwr_lmt_tbl, },
+};
+
+static const struct rtw_rqpn rtw8189e_rqpn_table[] =3D {
+	{
+		.dma_map_vo =3D RTW_DMA_MAPPING_HIGH,
+		.dma_map_vi =3D =
RTW_DMA_MAPPING_NORMAL,
+		.dma_map_be =3D RTW_DMA_MAPPING_LOW,
+		.dma_map_bk =3D RTW_DMA_MAPPING_LOW,
+		.dma_map_mg =3D =
RTW_DMA_MAPPING_HIGH,
+		.dma_map_hi =3D RTW_DMA_MAPPING_HIGH,
+	},
+};
+
+static u32 rtw8189e_read_rf(struct rtw_dev *rtwdev, enum rtw_rf_path =
rf_path,
+			    u32 addr, u32 mask)
+{
+	const struct rtw_rf_sipi_addr =
*sipi;
+	u32 tmplong, tmplong2, val;
+	u8 pi_en;
+
+	sipi =3D =
&rtwdev->chip->rf_sipi_read_addr[rf_path];
+	addr &=3D 0xff;
+
+	tmplong =3D rtw_read32(rtwdev, sipi->hssi_2) & ~BIT_HSSI2_TRIG;
+	tmplong2 =3D tmplong | BIT_HSSI2_TRIG;
+	u32p_replace_bits(&tmplong2, =
addr, BIT_HSSI2_ADDR_MSK);
+
+	rtw_write32(rtwdev, sipi->hssi_2, tmplong);
+	usleep_range(10, 20);
+	rtw_write32(rtwdev, sipi->hssi_2, tmplong2);
+	usleep_range(110, 150);
+
+	pi_en =3D rtw_read32_mask(rtwdev, =
sipi->hssi_1, BIT_HSSI1_PI_EN);
+	if (pi_en)
+		val =3D =
rtw_read32_mask(rtwdev, sipi->lssi_read_pi, RFREG_MASK);
+	else
+		val =3D rtw_read32_mask(rtwdev, sipi->lssi_read, RFREG_MASK);
+
+	if (mask !=3D RFREG_MASK)
+		val =3D (val & mask) >> __ffs(mask);
+
+	return val;
+}
+
+static bool rtw8189e_write_rf(struct rtw_dev *rtwdev, =
enum rtw_rf_path rf_path,
+			      u32 addr, u32 mask, u32 data)
+{
+	const struct rtw_chip_info *chip =3D rtwdev->chip;
+	u32 orig, val;
+
+	addr &=3D 0xff;
+	if (mask !=3D RFREG_MASK) {
+		orig =3D =
rtw8189e_read_rf(rtwdev, rf_path, addr, RFREG_MASK);
+		data =3D (orig & ~mask) | ((data << __ffs(mask)) & mask);
+	}
+
+	val =3D u32_encode_bits(addr, BIT_SIPI_ADDR_MSK) | (data & RFREG_MASK);
+	rtw_write32(rtwdev, chip->rf_sipi_addr[rf_path], val);
+
+	return true;
+}
+
+static int rtw8189e_read_efuse(struct rtw_dev *rtwdev, u8 *log_map, =
u8 *phy_map)
+{
+	struct rtw_efuse *efuse =3D &rtwdev->efuse;
+	int ret;
+
+	ret =3D rtw8723x_read_efuse(rtwdev, log_map, phy_map);
+	if (ret)
+		return ret;
+
+	efuse->hw_cap.nss =3D 1;
+	efuse->hw_cap.bw =3D =
BIT(RTW_CHANNEL_WIDTH_20) |
+			   BIT(RTW_CHANNEL_WIDTH_40);
+
+	return 0;
+}
+
+static void rtw8189e_mcu_io_reset(struct rtw_dev *rtwdev, bool reset)
+{
+	rtw_write8_clr(rtwdev, REG_RSV_CTRL, BIT_RSV_CTRL_WL_ISO);
+
+	if (reset)
+		rtw_write8_clr(rtwdev, REG_MCU_IO_RST, BIT_MCU_IO_RST);
+	else
+		rtw_write8_set(rtwdev, REG_MCU_IO_RST, BIT_MCU_IO_RST);
+}
+
+static void rtw8189e_8051_reset(struct rtw_dev *rtwdev)
+{
+	rtw8189e_mcu_io_reset(rtwdev, true);
+	rtw_write8_clr(rtwdev, =
REG_SYS_FUNC_EN + 1, BIT_FEN_CPUEN);
+	rtw8189e_mcu_io_reset(rtwdev, =
false);
+	rtw_write8_set(rtwdev, REG_SYS_FUNC_EN + 1, BIT_FEN_CPUEN);
+}
+
+static void rtw8189e_write_fw_page(struct rtw_dev *rtwdev, u32 page,
+				   const u8 *data, u32 size)
+{
+	u32 write_addr =3D =
FW_START_ADDR_LEGACY;
+	u8 buf[DLFW_BLK_SIZE_LEGACY];
+	u32 block_nr, remain, i, j;
+	__le32 tmp;
+
+	rtw_write32_mask(rtwdev, =
REG_MCUFW_CTRL, BIT_ROM_PGE, page);
+
+	block_nr =3D size >> =
DLFW_BLK_SIZE_SHIFT_LEGACY;
+	remain =3D size & (DLFW_BLK_SIZE_LEGACY - 1);
+
+	for (i =3D 0; i < block_nr; i++) {
+		for (j =3D 0; j < =
DLFW_BLK_SIZE_LEGACY; j++)
+			buf[j] =3D rol8(data[j], 4);
+
+		memcpy(&tmp, buf, DLFW_BLK_SIZE_LEGACY);
+		rtw_write32(rtwdev, =
write_addr, le32_to_cpu(tmp));
+		write_addr +=3D DLFW_BLK_SIZE_LEGACY;
+		data +=3D DLFW_BLK_SIZE_LEGACY;
+	}
+
+	for (i =3D 0; i < remain; i++)
+		rtw_write8(rtwdev, write_addr + i, rol8(data[i], 4));
+}
+
+static int rtw8189e_download_fw(struct rtw_dev *rtwdev, struct =
rtw_fw_state *fw)
+{
+	u32 total_pages, last_page_size, page, val32;
+	const struct rtw_fw_hdr_legacy *hdr;
+	const u8 *data =3D =
fw->firmware->data;
+	u32 size =3D fw->firmware->size;
+	int ret;
+
+	if (size >=3D sizeof(*hdr)) {
+		hdr =3D (const struct rtw_fw_hdr_legacy =
*)data;
+		if ((le16_to_cpu(hdr->signature) & RTW8189E_FW_HDR_SIG_MASK) =
=3D=3D
+		    RTW8189E_FW_HDR_SIG) {
+			data +=3D sizeof(*hdr);
+			size -=3D sizeof(*hdr);
+		}
+	}
+
+	if (!size || size > =
RTW8189E_FW_MAX_SIZE) {
+		rtw_err(rtwdev, "invalid firmware size %u\n", =
size);
+		return -EINVAL;
+	}
+
+	if (rtw_read8(rtwdev, REG_MCUFW_CTRL) & =
BIT_RAM_DL_SEL) {
+		rtw_write8(rtwdev, REG_MCUFW_CTRL, 0x00);
+		rtw8189e_8051_reset(rtwdev);
+	}
+
+	rtw_write32_set(rtwdev, =
REG_MCUFW_CTRL, BIT_MCUFWDL_EN);
+	rtw_write32_clr(rtwdev, REG_MCUFW_CTRL, =
BIT_ROM_DLEN);
+	rtw_write32_set(rtwdev, REG_MCUFW_CTRL, BIT_FWDL_CHK_RPT);
+
+	total_pages =3D size >> DLFW_PAGE_SIZE_SHIFT_LEGACY;
+	last_page_size =3D size & (DLFW_PAGE_SIZE_LEGACY - 1);
+
+	for (page =3D 0; page < total_pages; page++) {
+		=
rtw8189e_write_fw_page(rtwdev, page, data,
+				       =
DLFW_PAGE_SIZE_LEGACY);
+		data +=3D DLFW_PAGE_SIZE_LEGACY;
+	}
+	if (last_page_size)
+		rtw8189e_write_fw_page(rtwdev, page, data, =
last_page_size);
+
+	ret =3D read_poll_timeout(rtw_read32, val32,
+				val32 =3D=3D U32_MAX || (val32 & BIT_FWDL_CHK_RPT),
+				50, 50000, false, rtwdev, REG_MCUFW_CTRL);
+	if (val32 =3D=3D U32_MAX)=
 {
+		rtw_err(rtwdev, "firmware checksum read error\n");
+		return -EIO;
+	}
+
+	rtw_write32_clr(rtwdev, REG_MCUFW_CTRL, BIT_MCUFWDL_EN);
+	rtw_write8(rtwdev, REG_MCUFW_CTRL + 1, 0x00);
+	if (ret) {
+		rtw_err(rtwdev, "firmware checksum timeout\n");
+		return -EBUSY;
+	}
+
+	val32 =3D rtw_read32(rtwdev, REG_MCUFW_CTRL);
+	if (val32 =3D=3D U32_MAX)
+		return -EIO;
+	val32 =3D (val32 | BIT_MCUFWDL_RDY) & ~BIT_WINTINI_RDY;
+	rtw_write32(rtwdev, REG_MCUFW_CTRL, val32);
+	rtw8189e_8051_reset(rtwdev)=
;
+
+	ret =3D read_poll_timeout(rtw_read32, val32,
+				val32 =3D=3D =
U32_MAX || (val32 & BIT_WINTINI_RDY),
+				50, 200000, false, rtwdev, =
REG_MCUFW_CTRL);
+	if (val32 =3D=3D U32_MAX) {
+		rtw_err(rtwdev, "firmware=
 ready read error\n");
+		return -EIO;
+	}
+	if (ret) {
+		rtw_err(rtwdev, "firmware ready timeout\n");
+		return -EBUSY;
+	}
+
+	rtw_write8(rtwdev, REG_HMETFR, BIT_INT_BOX_ALL);
+	rtw_hci_setup(rtwdev);
+	rtwdev->h2c.last_box_num =3D 0;
+	rtwdev->h2c.seq =3D 0;
+	set_bit(RTW_FLAG_FW_RUNNING, rtwdev->flags);
+
+	return 0;
+}
+
+static int rtw8189e_llt_write(struct rtw_dev *rtwdev, u32 addr, u32 data)
+{
+	u32 val;
+	int ret;
+
+	val =3D BIT_LLT_WRITE_ACCESS |
+	      u32_encode_bits(addr, BITS_LLT_ADDR) |
+	      u32_encode_bits(data=
, BITS_LLT_DATA);
+	rtw_write32(rtwdev, REG_LLT_INIT, val);
+
+	ret =3D read_poll_timeout(rtw_read32, val,
+				val =3D=3D U32_MAX || !=
(val & BITS_LLT_OP),
+				5, 100, false, rtwdev, REG_LLT_INIT);
+	if (val =3D=3D U32_MAX)
+		return -EIO;
+	if (ret) {
+		rtw_err(rtwdev, "failed to write LLT at %u\n", addr);
+		return -EBUSY;
+	}
+
+	return 0;
+}
+
+static int rtw8189e_init_trx_cfg(struct rtw_dev =
*rtwdev)
+{
+	const struct rtw_rqpn *rqpn =3D &rtwdev->chip->rqpn_table[0];
+	const struct rtw_chip_info *chip =3D rtwdev->chip;
+	struct rtw_fifo_conf *fifo =3D &rtwdev->fifo;
+	u16 last_entry, val16;
+	u8 boundary;
+	int ret;
+	u32 i;
+
+	boundary =3D (chip->txff_size / =
chip->page_size) -
+		   chip->rsvd_drv_pg_num;
+	last_entry =3D =
(chip->txff_size / chip->page_size) - 1;
+
+	fifo->rqpn =3D rqpn;
+	fifo->rsvd_drv_pg_num =3D chip->rsvd_drv_pg_num;
+	fifo->rsvd_pg_num =3D =
chip->rsvd_drv_pg_num;
+	fifo->txff_pg_num =3D chip->txff_size >> =
TX_PAGE_SIZE_SHIFT;
+	fifo->rsvd_boundary =3D boundary;
+	fifo->acq_pg_num =3D boundary;
+	fifo->rsvd_h2c_info_addr =3D boundary;
+	fifo->rsvd_drv_addr =3D boundary;
+
+	/* Reserve HPQ, LPQ, and PUBQ pages=
 and configure queue page limits */
+	rtw_write8(rtwdev, REG_RQPN_NPQ, =
0x00);
+	rtw_write32(rtwdev, REG_RQPN,
+		    BIT_RQPN_HLP(RTW8189E_RQPN_HP=
Q_NUM, RTW8189E_RQPN_LPQ_NUM,
+				 RTW8189E_RQPN_PUBQ_NUM));
+	rtw_write16(rtwdev, REG_SDIO_HQ_MAX_LEN, RTW8189E_SDIO_HQ_MAX_LEN);
+	rtw_write16(rtwdev, REG_SDIO_NQ_MAX_LEN, RTW8189E_SDIO_NQ_MAX_LEN);
+	rtw_write16(rtwdev, REG_SDIO_LQ_MAX_LEN, RTW8189E_SDIO_LQ_MAX_LEN);
+
+	val16 =3D rtw_read16(rtwdev, REG_TXDMA_PQ_MAP) & GENMASK(2, 0);
+	val16 |=3D BIT_TXDMA_HIQ_MAP(rqpn->dma_map_hi) |
+		 =
BIT_TXDMA_MGQ_MAP(rqpn->dma_map_mg) |
+		 BIT_TXDMA_BKQ_MAP(rqpn->dma_map_b=
k) |
+		 BIT_TXDMA_BEQ_MAP(rqpn->dma_map_be) |
+		 BIT_TXDMA_VIQ_MAP(rqpn->=
dma_map_vi) |
+		 BIT_TXDMA_VOQ_MAP(rqpn->dma_map_vo);
+	rtw_write16(rtwdev, REG_TXDMA_PQ_MAP, val16);
+
+	rtw_write16(rtwdev, =
REG_TRXFF_BNDY_8189E, 0x3dff);
+	rtw_write8(rtwdev, REG_PBP,
+		   u8_encode_bits(PBP_128, PBP_RX_MASK) |
+		   u8_encode_bits(PBP_128, =
PBP_TX_MASK));
+
+	rtw_write8(rtwdev, REG_SDIO_TX_CTRL, =
BIT_SDIO_TX_CTRL_INT_CLR);
+	rtw_write8(rtwdev, REG_SDIO_HRPWM1, 0x00);
+
+	for (i =3D 0; i < boundary - 1; i++) {
+		ret =3D =
rtw8189e_llt_write(rtwdev, i, i + 1);
+		if (ret)
+			return ret;
+	}
+
+	ret =3D rtw8189e_llt_write(rtwdev, boundary - 1, 0xff);
+	if (ret)
+		return ret;
+
+	for (i =3D boundary; i < last_entry; i++) {
+		ret =3D rtw8189e_llt_write(rtwdev, i, i + 1);
+		if (ret)
+			return ret;
+	}
+
+	return rtw8189e_llt_write(rtwdev, last_entry, =
boundary);
+}
+
+static void rtw8189e_enable_trx_mac(struct rtw_dev *rtwdev=
, u16 cr_bits)
+{
+	rtw_write16_set(rtwdev, REG_APS_FSMCO, BIT_EN_PDN);
+	rtw_write16_set(rtwdev, REG_CR, cr_bits);
+}
+
+static int =
rtw8189e_init_system_cfg(struct rtw_dev *rtwdev)
+{
+	rtw8189e_enable_trx_mac(rtwdev, BIT_32K_CAL_TMR_EN | BIT_MAC_SEC_EN |
+				BIT_SCHEDULE_EN | BIT_PROTOCOL_EN |
+				BIT_RXDMA_EN | BIT_TXDMA_EN |
+				BIT_HCI_RXDMA_EN | BIT_HCI_TXDMA_EN);
+
+	return 0;
+}
+
+static int rtw8189e_mac_init(struct rtw_dev *rtwdev)
+{
+	size_t i;
+
+	for (i =3D 0; i < rtw8189e_mac_init_seq_len; i++) {
+		rtw_write32(rtwdev, rtw8189e_mac_init_seq[i].reg,
+			    rtw8189e_mac_init_seq[i].val);
+		udelay(1);
+	}
+
+	rtw_write16(rtwdev, REG_MAX_AGGR_NUM, 0x0707);
+
+	return 0;
+}
+
+static void rtw8189e_set_rf_path_switch(struct rtw_dev *rtwdev)
+{
+	rtw_write8_set(rtwdev, REG_LEDCFG2, BIT(7));
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_XAB_RF_PARM, BIT(13), 1);
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_XA_RF_SW_CTRL, GENMASK(9, 8), 0);
+	rtw_write16(rtwdev, =
REG_FPGA0_ANT_SWITCH, 0x0201);
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_XA_RF_INT_OE, GENMASK(14, 12), 1);
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_XB_RF_INT_OE, GENMASK(5, 3), 1);
+}
+
+static int =
rtw8189e_mac_postinit(struct rtw_dev *rtwdev)
+{
+	static const u32 =
pa_bias[] =3D { 0x0f406, 0x4f406, 0x8f406, 0xcf406 };
+	u8 boundary =3D rtwdev->fifo.rsvd_boundary;
+	size_t i;
+	u8 val8;
+
+	rtw_write8(rtwdev, REG_BCNQ_BDNY, boundary);
+	rtw_write8(rtwdev, =
REG_MGQ_BDNY, boundary);
+	rtw_write8(rtwdev, REG_WMAC_LBK_BF_HD, =
boundary);
+	rtw_write8(rtwdev, REG_TRXFF_BNDY, boundary);
+	rtw_write8(rtwdev, REG_DWBCN0_CTRL + 1, boundary);
+
+	rtwdev->hal.rxfltmap1 =3D 0x0400;
+	rtw_write16(rtwdev, REG_RXFLTMAP1, =
rtwdev->hal.rxfltmap1);
+	rtw_write16(rtwdev, REG_RXFLTMAP0, 0xffff);
+	rtw_write16(rtwdev, REG_RXFLTMAP2, 0xffff);
+
+	rtw_write16(rtwdev, =
REG_SPEC_SIFS, 0x100a);
+	rtw_write16(rtwdev, REG_MAC_SPEC_SIFS, 0x100a);
+	rtw_write16(rtwdev, REG_SIFS, 0x100a);
+	rtw_write16(rtwdev, REG_SIFS + 2=
, 0x100a);
+	rtw_write16(rtwdev, REG_RETRY_LIMIT, 0x3030);
+	rtw_write8_set(rtwdev, REG_FWHW_TXQ_CTRL, BIT(7));
+	rtw_write8(rtwdev, REG_ACKTO, 0x40);
+	rtw_write32(rtwdev, =
REG_PKT_VO_VI_LIFE_TIME, 0x04000400);
+	rtw_write32(rtwdev, =
REG_BAR_MODE_CTRL, 0x0201ffff);
+
+	rtw_write8(rtwdev, REG_FWHW_TXQ_CTRL + =
1, WLAN_TXQ_RPT_EN);
+	rtw_write8_set(rtwdev, REG_TX_RPT_CTRL,
+		       BIT_TX_RPT1_EN | BIT_TX_RPT2_EN);
+	rtw_write8(rtwdev, =
REG_TX_RPT_CTRL + 1, 0x02);
+	rtw_write16(rtwdev, REG_TX_RPT_TIME, 0xcdf0);
+	val8 =3D rtw_read8(rtwdev, REG_SPUR_CTRL);
+	rtw_write8(rtwdev, =
REG_SPUR_CTRL, (val8 & ~BIT(7)) | BIT(0));
+
+	rtw_write16_set(rtwdev, =
REG_TXDMA_OFFSET_CHK, BIT_DROP_DATA_EN);
+	rtw_write8(rtwdev, =
REG_HWSEQ_CTRL, 0xff);
+	rtw_write32_mask(rtwdev, REG_RRSR, =
RRSR_RATE_ORDER_MAX, RRSR_INIT_2G);
+	rtwdev->dm_info.rrsr_val_init =3D =
RRSR_INIT_2G;
+	rtw_write8_set(rtwdev, REG_CR, BIT_MACTXEN | BIT_MACRXEN);
+
+	/* PA bias on RF 0x15 across synthesizer sub-bands 0..3 */
+	for (i =3D 0; i < ARRAY_SIZE(pa_bias); i++)
+		rtw8189e_write_rf(rtwdev, =
RF_PATH_A, 0x15, RFREG_MASK,
+				  pa_bias[i]);
+
+	val8 =3D =
rtw_read8(rtwdev, REG_ANT_SW_SEL);
+	rtw_write8(rtwdev, REG_ANT_SW_SEL, =
(val8 & 0x0f) | 0x80);
+	rtw_write8(rtwdev, REG_ANT_SW_SEL,
+		   (val8 & 0x0f) | (BIT_ANT_SW_SEL_MAIN << 4));
+
+	return 0;
+}
+
+static void rtw8189e_phy_set_param(struct rtw_dev *rtwdev)
+{
+	u32 cap =3D u8_get_bits(rtwdev->efuse.crystal_cap, BIT_XTAL_CAP_MSK);
+	u32 rfintfs;
+
+	rtw_write16_set(rtwdev, REG_SYS_FUNC_EN,
+			BIT_FEN_EN_25_1 | BIT_FEN_BB_GLB_RST | BIT_FEN_BB_RSTB);
+	rtw_write8(rtwdev, REG_RF_CTRL,
+		   BIT_RF_EN | BIT_RF_RSTB | =
BIT_RF_SDM_RSTB);
+	rtw_write8(rtwdev, REG_SYS_FUNC_EN,
+		   BIT_FEN_PPLL | BIT_FEN_PCIEA | BIT_FEN_DIO_PCIE |
+		   BIT_FEN_BB_GLB_RST | BIT_FEN_BB_RSTB);
+
+	rtw_load_table(rtwdev, =
rtwdev->chip->bb_tbl);
+	rtw_load_table(rtwdev, rtwdev->chip->agc_tbl);
+
+	/* Set crystal cap before XTAL PLL quirk (0x0024 mask overlaps 0x0026) */
+	cap =3D u32_encode_bits(cap, BIT_XTAL_CAP_LO_MSK) |
+	      u32_encode_bits(cap, BIT_XTAL_CAP_HI_MSK);
+	=
rtw_write32_mask(rtwdev, REG_AFE_XTAL_CTRL, BIT_XTAL_CTRL_MSK, cap);
+	rtw_write16(rtwdev, REG_AFE_XTAL_CTRL + 2, S9082C_XTAL_PLL_FIX);
+
+	rfintfs =3D rtw_read32_mask(rtwdev, REG_FPGA0_XA_RF_SW_CTRL, BIT(4));
+	rtw_write32_mask(rtwdev, REG_FPGA0_XA_RF_INT_OE, BIT(20), 1);
+	udelay(1);
+	rtw_write32_mask(rtwdev, REG_FPGA0_XA_RF_INT_OE, BIT(4), 1);
+	udelay(1);
+	rtw_write32_clr(rtwdev, REG_FPGA0_XA_HSSI_PARM2, BIT(10) | =
BIT(11));
+	udelay(1);
+
+	rtw_load_table(rtwdev, rtwdev->chip->rf_tbl[RF_P=
ATH_A]);
+
+	rtw_write32_mask(rtwdev, REG_FPGA0_XA_RF_SW_CTRL, BIT(4), =
rfintfs);
+	rtwdev->hal.ch_param[0] =3D 0x07407;
+
+	/* Enable CCK and OFDM=
 baseband RX blocks after PHY table init */
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_RFMOD, BIT_BB_CCK_OFDM_EN_MSK, 0x3);
+
+	rtw8189e_set_rf_path_swi=
tch(rtwdev);
+	rtw_phy_init(rtwdev);
+}
+
+static void =
rtw8189e_set_channel(struct rtw_dev *rtwdev, u8 channel,
+				 u8 bw, u8 primary_chan_idx)
+{
+	u8 offset40 =3D =
RTW8189E_SC_DONT_CARE;
+	struct rtw_hal *hal =3D &rtwdev->hal;
+	u32 val;
+
+	if (!channel)
+		channel =3D 1;
+
+	/* Mask LCK bit 15 so channel =
switches do not re-trigger VCO cal */
+	val =3D hal->ch_param[0];
+	if (!(val & BIT_RFCFGCH_TX_MSK))
+		val |=3D 0x07400;
+	val &=3D ~BIT_LCK;
+	u32p_replace_bits(&val, channel, =
BIT_RFCFGCH_CH_MSK);
+	hal->ch_param[0] =3D val;
+	rtw8189e_write_rf(rtwdev=
, RF_PATH_A, RF_CFGCH, RFREG_MASK, val);
+
+	if (bw =3D=3D =
RTW_CHANNEL_WIDTH_20) {
+		rtw_write8_set(rtwdev, REG_BWOPMODE, =
BIT_BW_20MHZ);
+		rtw_write32_mask(rtwdev, REG_FPGA0_RFMOD, BIT_MASK_RFMOD,=
 0x0);
+		rtw_write32_mask(rtwdev, REG_FPGA1_RFMOD, BIT_MASK_RFMOD, 0x0);
+		u32p_replace_bits(&val, 0x3, BIT_RFCFGCH_BW_MSK);
+	} else {
+		if (primary_chan_idx =3D=3D RTW_SC_20_LOWER)
+			offset40 =3D =
RTW8189E_SC_LOWER;
+		else if (primary_chan_idx =3D=3D RTW_SC_20_UPPER)
+			offset40 =3D RTW8189E_SC_UPPER;
+
+		rtw_write8_clr(rtwdev, =
REG_BWOPMODE, BIT_BW_20MHZ);
+		rtw_write32_mask(rtwdev, REG_RRSR, =
BITS_RRSR_RSC, offset40);
+		rtw_write32_mask(rtwdev, REG_FPGA0_RFMOD, =
BIT_MASK_RFMOD, 0x1);
+		rtw_write32_mask(rtwdev, REG_FPGA1_RFMOD, =
BIT_MASK_RFMOD, 0x1);
+		rtw_write32_mask(rtwdev, REG_CCK0_SYS, =
BIT_CCK_SIDE_BAND,
+				 u8_get_bits(offset40, BIT(1)));
+		rtw_write32_mask(rtwdev, REG_OFDM_FA_RSTD_11N,
+				 =
BIT_OFDM_BW40_RES_MSK, offset40);
+		rtw_write32_mask(rtwdev, =
REG_BB_PWR_SAV5_11N,
+				 BIT_BB_PWR_SAV5_BW40_MSK,
+				 offset40 =3D=3D RTW8189E_SC_LOWER ?
+				 RTW8189E_SC_UPPER : =
RTW8189E_SC_LOWER);
+		u32p_replace_bits(&val, 0x1, BIT_RFCFGCH_BW_MSK);
+	}
+	hal->ch_param[0] =3D val;
+	rtw8189e_write_rf(rtwdev, RF_PATH_A, =
RF_CFGCH, RFREG_MASK, val);
+
+	/* Spur calibration for channels 13/14 or =
40 MHz channel 11 */
+	if (channel =3D=3D 13 || channel =3D=3D 14 ||
+	    (bw =3D=3D RTW_CHANNEL_WIDTH_40 && channel =3D=3D 11)) {
+		rtw_write32_mask(rtwdev, REG_OFDM0_RXDSP, BIT_EN_RXDSP, 1);
+		rtw_write32_mask(rtwdev, REG_OFDM1_CSI_FIX, BIT_MASK_CSI_FIX,
+				 2);
+	} else {
+		rtw_write32_mask(rtwdev, REG_OFDM0_RXDSP, BIT_EN_RXDSP, 0);
+	}
+}
+
+static void rtw8189e_query_phy_status_cck(struct rtw_dev *rtwdev,=
 void *phy_raw,
+					  struct rtw_rx_pkt_stat *pkt_stat)
+{
+	static const s8 lna_gain_smic[8] =3D { 17, -1, -13, 0, -32, -35, -38, -36=
 };
+	static const s8 lna_gain_tsmc[8] =3D { 29, 20, 12, 3, -6, -15, -24, =
-33 };
+	struct phy_status_8723x *phy_status =3D phy_raw;
+	s8 min_rx_power =3D -120;
+	s8 lna_gain, rx_power;
+	u8 lna_idx, vga_idx;
+
+	lna_idx =3D u8_get_bits(phy_status->cck_agc_rpt_ofdm_cfosho_a,
+			      BIT_CCK_AGC_LNA_MSK);
+	vga_idx =3D u8_get_bits(phy_status->cck_a=
gc_rpt_ofdm_cfosho_a,
+			      BIT_CCK_AGC_VGA_MSK);
+
+	if (rtwdev->hal.cut_version >=3D 8)
+		lna_gain =3D =
lna_gain_smic[lna_idx];
+	else
+		lna_gain =3D lna_gain_tsmc[lna_idx];
+
+	rx_power =3D lna_gain - (2 * vga_idx);
+
+	pkt_stat->bw =3D =
RTW_CHANNEL_WIDTH_20;
+	pkt_stat->rx_power[RF_PATH_A] =3D rx_power;
+	pkt_stat->rssi =3D rtw_phy_rf_power_2_rssi(pkt_stat->rx_power, 1);
+	pkt_stat->signal_power =3D max(pkt_stat->rx_power[RF_PATH_A],
+				     min_rx_power);
+	rtwdev->dm_info.rssi[RF_PATH_A] =3D =
pkt_stat->rssi;
+}
+
+static void rtw8189e_query_phy_status_ofdm(struct =
rtw_dev *rtwdev, void *phy_raw,
+					   struct rtw_rx_pkt_stat *pkt_stat)
+{
+	struct rtw_dm_info *dm_info =3D &rtwdev->dm_info;
+	struct phy_status_8723x *phy_status =3D phy_raw;
+	s8 val_s8;
+
+	val_s8 =3D u8_get_bits(phy_status->path_agc[RF_PATH_A].gain,
+			     BIT_OFDM_GAIN_MSK);
+	pkt_stat->rx_power[RF_PATH_A] =3D (val_s8 * =
2) - 110;
+	pkt_stat->rssi =3D rtw_phy_rf_power_2_rssi(pkt_stat->rx_power, =
1);
+	pkt_stat->rx_snr[RF_PATH_A] =3D phy_status->path_rxsnr[RF_PATH_A];
+
+	val_s8 =3D u8_get_bits(phy_status->cck_sig_qual_ofdm_pwdb_all,
+			     BIT_OFDM_PWDB_MSK);
+	pkt_stat->signal_power =3D val_s8 - 110;
+
+	pkt_stat->rx_evm[RF_PATH_A] =3D phy_status->stream_rxevm[RF_PATH_A];
+	pkt_stat->cfo_tail[RF_PATH_A] =3D phy_status->path_cfotail[RF_PATH_A];
+
+	dm_info->curr_rx_rate =3D pkt_stat->rate;
+	dm_info->rssi[RF_PATH_A] =3D =
pkt_stat->rssi;
+	dm_info->rx_snr[RF_PATH_A] =3D pkt_stat->rx_snr[RF_PATH_A=
] >> 1;
+	dm_info->cfo_tail[RF_PATH_A] =3D (pkt_stat->cfo_tail[RF_PATH_A] *=
 5) >> 1;
+}
+
+static void rtw8189e_query_phy_status(struct rtw_dev =
*rtwdev, u8 *phy_status,
+				      struct rtw_rx_pkt_stat *pkt_stat)
+{
+	if (pkt_stat->rate <=3D DESC_RATE11M)
+		rtw8189e_query_phy_status_cck(rt=
wdev, phy_status, pkt_stat);
+	else
+		rtw8189e_query_phy_status_ofdm(rtwde=
v, phy_status, pkt_stat);
+}
+
+static void rtw8189e_lc_calibrate(struct =
rtw_dev *rtwdev)
+{
+	u32 rf_amode =3D 0, lc_cal;
+	u8 tmpreg;
+
+	tmpreg =3D rtw_read8(rtwdev, REG_CTX);
+	if (tmpreg & BIT_MASK_CTX_TYPE)
+		rtw_write8(rtwdev, REG_CTX, tmpreg & ~BIT_MASK_CTX_TYPE);
+	else
+		rtw_write8(rtwdev, REG_TXPAUSE, 0xff);
+
+	if (tmpreg & =
BIT_MASK_CTX_TYPE) {
+		rf_amode =3D rtw8189e_read_rf(rtwdev, RF_PATH_A, =
RF_MODE,
+					    RFREG_MASK);
+		rtw8189e_write_rf(rtwdev, RF_PATH_A, =
RF_MODE, RFREG_MASK,
+				  (rf_amode & 0x8ffff) | 0x10000);
+	}
+
+	lc_cal =3D rtw8189e_read_rf(rtwdev, RF_PATH_A, RF_CFGCH, RFREG_MASK);
+	rtw8189e_write_rf(rtwdev, RF_PATH_A, RF_CFGCH, RFREG_MASK,
+			  lc_cal | BIT_LCK);
+
+	msleep(100);
+
+	if (tmpreg & =
BIT_MASK_CTX_TYPE) {
+		rtw_write8(rtwdev, REG_CTX, tmpreg);
+		rtw8189e_write_rf(rtwdev, RF_PATH_A, RF_MODE, RFREG_MASK,
+				  rf_amode);
+	} else {
+		rtw_write8(rtwdev, REG_TXPAUSE, 0x00);
+	}
+
+	rtw8189e_write_rf(rtwdev, RF_PATH_A, RF_CFGCH, RFREG_MASK, lc_cal);
+}
+
+static u8 rtw8189e_path_a_tx_iqk(struct rtw_dev *rtwdev)
+{
+	u32 eac, e94, e9c;
+
+	rtw_write32(rtwdev, REG_TXIQK_TONE_A_11N, =
0x10008c1c);
+	rtw_write32(rtwdev, REG_RXIQK_TONE_A_11N, 0x30008c1c);
+	rtw_write32(rtwdev, REG_TXIQK_PI_A_11N, 0x8214032a);
+	rtw_write32(rtwdev, REG_RXIQK_PI_A_11N, 0x28160000);
+	rtw_write32(rtwdev, REG_IQK_AGC_RSP_11N, 0x00462911);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0xf9000000);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0xf8000000);
+	fsleep(10000);
+
+	eac =3D rtw_read32(rtwdev, REG_IQK_RES_RY);
+	e94 =3D rtw_read32(rtwdev, =
REG_IQK_RES_TX);
+	e9c =3D rtw_read32(rtwdev, REG_IQK_RES_TY);
+
+	if (!(eac & BIT_IQK_TX_FAIL) &&
+	    u32_get_bits(e94, BIT_MASK_RES_TX) =
!=3D IQK_TX_X_ERR &&
+	    u32_get_bits(e9c, BIT_MASK_RES_TY) !=3D =
IQK_TX_Y_ERR)
+		return IQK_TX_OK;
+
+	return 0;
+}
+
+static u8 rtw8189e_path_a_rx_iqk(struct rtw_dev *rtwdev)
+{
+	u32 eac, e94, e9c, ea4, u4tmp;
+
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_IQK_11N, BIT_IQK_A_PI_MOD_MSK, 0);
+	rtw8189e_write_rf(rtwdev, =
RF_PATH_A, RF_LUTWE, RFREG_MASK, 0x800a0);
+	rtw8189e_write_rf(rtwdev, =
RF_PATH_A, 0x30, RFREG_MASK, 0x30000);
+	rtw8189e_write_rf(rtwdev, =
RF_PATH_A, 0x31, RFREG_MASK, 0x0000f);
+	rtw8189e_write_rf(rtwdev, =
RF_PATH_A, 0x32, RFREG_MASK, 0xf117b);
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_IQK_11N, BIT_IQK_A_PI_MOD_MSK,
+			 EN_IQK);
+	rtw_write32(rtwdev, REG_TXIQK_11N, 0x01007c00);
+	rtw_write32(rtwdev, =
REG_RXIQK_11N, 0x81004800);
+	rtw_write32(rtwdev, REG_TXIQK_TONE_A_11N, =
0x10008c1c);
+	rtw_write32(rtwdev, REG_RXIQK_TONE_A_11N, 0x30008c1c);
+	rtw_write32(rtwdev, REG_TXIQK_PI_A_11N, 0x82160804);
+	rtw_write32(rtwdev, REG_RXIQK_PI_A_11N, 0x28160000);
+	rtw_write32(rtwdev, REG_IQK_AGC_RSP_11N, 0x0046a911);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0xf9000000);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0xf8000000);
+	fsleep(10000);
+
+	eac =3D rtw_read32(rtwdev, REG_IQK_RES_RY);
+	e94 =3D rtw_read32(rtwdev, =
REG_IQK_RES_TX);
+	e9c =3D rtw_read32(rtwdev, REG_IQK_RES_TY);
+
+	if ((eac & BIT_IQK_TX_FAIL) ||
+	    u32_get_bits(e94, BIT_MASK_RES_TX) =
=3D=3D IQK_TX_X_ERR ||
+	    u32_get_bits(e9c, BIT_MASK_RES_TY) =3D=3D =
IQK_TX_Y_ERR)
+		return 0;
+
+	u4tmp =3D BIT_SET_TXIQK_11N(u32_get_bits(e94=
, BIT_MASK_RES_TX),
+				  u32_get_bits(e9c, BIT_MASK_RES_TY));
+	rtw_write32(rtwdev, REG_TXIQK_11N, u4tmp);
+	rtw_write32(rtwdev, =
REG_FPGA0_IQK_11N, RST_IQK);
+	rtw8189e_write_rf(rtwdev, RF_PATH_A, =
RF_LUTWE, RFREG_MASK, 0x800a0);
+	rtw8189e_write_rf(rtwdev, RF_PATH_A, 0x30=
, RFREG_MASK, 0x30000);
+	rtw8189e_write_rf(rtwdev, RF_PATH_A, 0x31, =
RFREG_MASK, 0x0000f);
+	rtw8189e_write_rf(rtwdev, RF_PATH_A, 0x32, =
RFREG_MASK, 0xf7ffa);
+	rtw_write32_mask(rtwdev, REG_FPGA0_IQK_11N, =
BIT_IQK_A_PI_MOD_MSK,
+			 EN_IQK);
+	rtw_write32(rtwdev, REG_RXIQK_11N, =
0x01004800);
+	rtw_write32(rtwdev, REG_TXIQK_TONE_A_11N, 0x30008c1c);
+	rtw_write32(rtwdev, REG_RXIQK_TONE_A_11N, 0x10008c1c);
+	rtw_write32(rtwdev, REG_TXIQK_PI_A_11N, 0x82160c05);
+	rtw_write32(rtwdev, REG_RXIQK_PI_A_11N, 0x28160c05);
+	rtw_write32(rtwdev, REG_IQK_AGC_RSP_11N, 0x0046a911);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0xf9000000);
+	rtw_write32(rtwdev, REG_IQK_AGC_PTS_11N, 0xf8000000);
+	fsleep(10000);
+
+	eac =3D rtw_read32(rtwdev, REG_IQK_RES_RY);
+	ea4 =3D rtw_read32(rtwdev, =
REG_IQK_RES_RX);
+
+	if (!(eac & BIT_IQK_RX_FAIL) &&
+	    u32_get_bits(ea4, BIT_MASK_RES_RX) !=3D IQK_RX_X_ERR &&
+	    u32_get_bits(eac, BIT_MASK_RES_RY) !=3D IQK_RX_Y_ERR)
+		return IQK_TX_OK | IQK_RX_OK;
+
+	return IQK_TX_OK;
+}
+
+static void rtw8189e_iqk_single(struct rtw_dev *rtwdev, s32 result[][8], =
u8 t,
+				u32 *adda_backup, u32 *iqk_bb_backup,
+				u8 *raw_txpause, u8 =
*raw_bcn_ctrl,
+				u8 *raw_bcn_clint0, u32 *gpio_muxcfg_backup,
+				u8 *pi_mode)
+{
+	const u32 *iqk_bb_regs =3D rtw8723x_common.=
iqk_bb_regs;
+	const u32 *adda_regs =3D rtw8723x_common.iqk_adda_regs;
+	u8 i, patha_ok;
+
+	if (t =3D=3D 0) {
+		for (i =3D 0; i < =
RTW8723X_IQK_ADDA_REG_NUM; i++)
+			adda_backup[i] =3D rtw_read32(rtwdev, =
adda_regs[i]);
+		*raw_txpause =3D rtw_read8(rtwdev, REG_TXPAUSE);
+		*raw_bcn_ctrl =3D rtw_read8(rtwdev, REG_BCN_CTRL);
+		*raw_bcn_clint0 =3D rtw_read8(rtwdev, REG_BCN_CTRL_CLINT0);
+		*gpio_muxcfg_backup =3D rtw_read32(rtwdev, REG_GPIO_MUXCFG);
+		for (i =3D 0; i < RTW8723X_IQK_BB_REG_NUM; i++)
+			iqk_bb_backup[i] =3D=
 rtw_read32(rtwdev, iqk_bb_regs[i]);
+	}
+
+	rtw_write32(rtwdev, =
adda_regs[0], 0x0b1b25a0);
+	for (i =3D 1; i < RTW8723X_IQK_ADDA_REG_NUM; =
i++)
+		rtw_write32(rtwdev, adda_regs[i], 0x0bdb25a0);
+
+	if (t =3D=3D 0)
+		*pi_mode =3D rtw_read32_mask(rtwdev, REG_FPGA0_XA_HSSI_PARM1,
+					   BIT_HSSI1_PI_EN);
+
+	if (!(*pi_mode)) {
+		rtw_write32(rtwdev, =
REG_FPGA0_XA_HSSI_PARM1, 0x01000100);
+		rtw_write32(rtwdev, =
REG_FPGA0_XB_HSSI_PARM1, 0x01000100);
+	}
+
+	rtw_write8(rtwdev, =
REG_TXPAUSE, 0x3f);
+	rtw_write8(rtwdev, REG_BCN_CTRL, (*raw_bcn_ctrl) & =
~BIT(3));
+	rtw_write8(rtwdev, REG_BCN_CTRL_CLINT0, (*raw_bcn_clint0) & =
~BIT(3));
+	rtw_write8(rtwdev, REG_GPIO_MUXCFG,
+		   =
((u8)(*gpio_muxcfg_backup)) & ~BIT(5));
+
+	rtw_write32_mask(rtwdev, =
REG_CCK_ANT_SEL_11N, BIT_IQK_RX_PATH_MSK,
+			 0xf);
+	rtw_write32(rtwdev, REG_BB_RX_PATH_11N, 0x03a05600);
+	rtw_write32(rtwdev, REG_TRMUX_11N, 0x000800e4);
+	rtw_write32(rtwdev, =
REG_BB_PWR_SAV1_11N, 0x22204000);
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_XA_RF_SW_CTRL, BIT(10), 1);
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_XA_RF_SW_CTRL, BIT(26), 1);
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_XA_RF_INT_OE, BIT(10), 0);
+	rtw_write32_mask(rtwdev, =
REG_FPGA0_XB_RF_INT_OE, BIT(10), 0);
+	rtw_write32(rtwdev, REG_CONFIG_ANT_A=
, 0x0f600000);
+	rtw_write32_mask(rtwdev, REG_FPGA0_IQK_11N, =
BIT_IQK_A_PI_MOD_MSK,
+			 EN_IQK);
+	rtw_write32(rtwdev, REG_TXIQK_11N, =
0x01007c00);
+	rtw_write32(rtwdev, REG_RXIQK_11N, 0x81004800);
+
+	for (i =3D 0; i < PATH_IQK_RETRY; i++) {
+		patha_ok =3D =
rtw8189e_path_a_tx_iqk(rtwdev);
+		if (patha_ok =3D=3D IQK_TX_OK) {
+			result[t][0] =3D rtw_read32_mask(rtwdev, REG_IQK_RES_TX,
+						       BIT_MASK_RES_TX);
+			result[t][1] =3D rtw_read32_mask(rtwdev=
, REG_IQK_RES_TY,
+						       BIT_MASK_RES_TY);
+			break;
+		}
+	}
+
+	for (i =3D 0; i < PATH_IQK_RETRY; i++) {
+		patha_ok =3D =
rtw8189e_path_a_rx_iqk(rtwdev);
+		if (patha_ok =3D=3D (IQK_TX_OK | =
IQK_RX_OK)) {
+			result[t][2] =3D rtw_read32_mask(rtwdev, REG_IQK_RES_RX,
+						       BIT_MASK_RES_RX);
+			result[t][3] =3D rtw_read32_mask(rtwdev=
, REG_IQK_RES_RY,
+						       BIT_MASK_RES_RY);
+			break;
+		}
+	}
+
+	rtw_write32_mask(rtwdev, REG_FPGA0_IQK_11N, BIT_IQK_A_PI_MOD_MSK, 0);
+	rtw8189e_write_rf(rtwdev, RF_PATH_A, RF_LUTWE, RFREG_MASK, 0x000a0);
+
+	if (t !=3D 0) {
+		if (!(*pi_mode)) {
+			rtw_write32(rtwdev, =
REG_FPGA0_XA_HSSI_PARM1,
+				    0x01000000);
+			rtw_write32(rtwdev, =
REG_FPGA0_XB_HSSI_PARM1,
+				    0x01000000);
+		}
+		for (i =3D 0; i < RTW8723X_IQK_ADDA_REG_NUM; i++)
+			rtw_write32(rtwdev, adda_regs[i], adda_backup[i]);
+		rtw_write8(rtwdev, REG_TXPAUSE, *raw_txpause);
+		rtw_write8(rtwdev, =
REG_BCN_CTRL, *raw_bcn_ctrl);
+		rtw_write8(rtwdev, REG_BCN_CTRL_CLINT0, =
*raw_bcn_clint0);
+		rtw_write32(rtwdev, REG_GPIO_MUXCFG, =
*gpio_muxcfg_backup);
+		for (i =3D 0; i < RTW8723X_IQK_BB_REG_NUM; i++)
+			rtw_write32(rtwdev, iqk_bb_regs[i], iqk_bb_backup[i]);
+		rtw_write8(rtwdev, REG_FPGA0_XA_LSSI_PARM, 0x00);
+		rtw_write32(rtwdev, REG_FPGA0_XA_LSSI_PARM, 0x00032ed3);
+		rtw_write32(rtwdev, REG_TXIQK_TONE_A_11N, 0x01008c00);
+		rtw_write32(rtwdev, REG_RXIQK_TONE_A_11N, 0x01008c00);
+	}
+}
+
+static bool rtw8189e_iqk_similarity(s32 result[][8], u8 c1, u8 c2)
+{
+	u32 i, j, diff, sim_bitmap =3D 0;
+	u8 final_candidate =3D 0xff;
+
+	for (i =3D 0; i < 4; i++) {
+		s32 v1 =3D iqkxy_to_s32(result[c1][i]);
+		s32 v2 =3D iqkxy_to_s32(result[c2][i]);
+
+		diff =3D abs(v1 - v2);
+		if (diff > MAX_TOLERANCE) {
+			if (i =3D=3D 2 && !sim_bitmap) {
+				if (result[c1][i] + result[c1][i + 1] =3D=3D 0)
+					final_candidate =3D c2;
+				else if (result[c2][i] + result[c2][i + =
1] =3D=3D 0)
+					final_candidate =3D c1;
+				else
+					sim_bitmap |=3D BIT(i);
+			} else {
+				sim_bitmap |=3D BIT(i);
+			}
+		}
+	}
+
+	if (sim_bitmap =3D=3D 0) {
+		if (final_candidate !=3D =
0xff) {
+			for (j =3D 0; j < 2; j++)
+				result[3][j] =3D =
result[final_candidate][j];
+			return false;
+		}
+		return true;
+	}
+
+	return false;
+}
+
+static void rtw8189e_iq_calibrate(struct rtw_dev =
*rtwdev)
+{
+	u32 adda_backup[RTW8723X_IQK_ADDA_REG_NUM];
+	u32 iqk_bb_backup[RTW8723X_IQK_BB_REG_NUM];
+	u8 raw_bcn_ctrl =3D 0, =
raw_bcn_clint0 =3D 0;
+	u8 t, idx, final_candidate =3D 0xff;
+	u8 raw_txpause =3D 0, pi_mode =3D 0;
+	u32 gpio_muxcfg_backup =3D 0;
+	s32 result[4][8] =3D {};
+	s32 reg_tmp =3D 0;
+
+	for (t =3D 0; t < 3; =
t++) {
+		rtw8189e_iqk_single(rtwdev, result, t, adda_backup,
+				    iqk_bb_backup, &raw_txpause, &raw_bcn_ctrl,
+				    &raw_bcn_clint0, &gpio_muxcfg_backup,
+				    &pi_mode);
+		if (t =3D=3D 1) {
+			if (rtw8189e_iqk_similarity(result, 0, 1)) {
+				final_candidate =3D 0;
+				break;
+			}
+		} else if (t =3D=3D 2) {
+			if (rtw8189e_iqk_similarity(result, 0, 2)) {
+				final_candidate =3D =
0;
+				break;
+			}
+			if (rtw8189e_iqk_similarity(result, 1, 2)) {
+				final_candidate =3D 1;
+				break;
+			}
+			for (idx =3D 0; idx < 4; =
idx++)
+				reg_tmp +=3D result[3][idx];
+			final_candidate =3D reg_tmp ? =
3 : 0xff;
+		}
+	}
+
+	if (final_candidate !=3D 0xff && =
result[final_candidate][0] !=3D 0) {
+		s32 oldval_0 =3D =
rtw_read32_mask(rtwdev,
+					       REG_OFDM_0_XA_TX_IQ_IMBALANCE,
+					       BIT_MASK_TXIQ_ELM_D);
+		s32 x =3D iqkxy_to_s32(result[final_c=
andidate][0]);
+		s32 y =3D iqkxy_to_s32(result[final_candidate][1]);
+		s32 tx0_a_ext, tx0_c_ext, tx0_a, tx0_c;
+		u32 c4c;
+
+		tx0_a =3D iqk_mult(x, oldval_0, &tx0_a_ext);
+		tx0_c =3D iqk_mult(y, =
oldval_0, &tx0_c_ext);
+
+		rtw_write32_mask(rtwdev, =
REG_OFDM_0_XA_TX_IQ_IMBALANCE,
+				 BIT_MASK_TXIQ_ELM_A,
+				 tx0_a & BIT_MASK_TXIQ_ELM_A);
+
+		c4c =3D rtw_read32(rtwdev, =
REG_OFDM_0_ECCA_THRESHOLD);
+		u32p_replace_bits(&c4c, tx0_a_ext, =
BIT_IQK_TX0_EXT_A);
+		u32p_replace_bits(&c4c, tx0_c_ext, =
BIT_IQK_TX0_EXT_C);
+
+		rtw_write32_mask(rtwdev, REG_TXIQK_MATRIXA_LSB2_11=
N,
+				 GENMASK(31, 28), BIT_SET_TXIQ_ELM_C1(tx0_c));
+		rtw_write32_mask(rtwdev, REG_OFDM_0_XA_TX_IQ_IMBALANCE,
+				 BIT_MASK_TXIQ_ELM_C,
+				 BIT_SET_TXIQ_ELM_C2(tx0_c));
+
+		rtw_write32(rtwdev, REG_OFDM_0_ECCA_THRESHOLD, c4c);
+
+		if (result[final_candidate][2] !=3D 0) {
+			u32 rx_x =3D =
result[final_candidate][2];
+			u32 rx_y =3D result[final_candidate][3];
+
+			rtw_write32_mask(rtwdev, REG_A_RXIQI,
+					 BIT_MASK_RXIQ_S1_X, rx_x);
+			rtw_write32_mask(rtwdev, REG_A_RXIQI,
+					 BIT_MASK_RXIQ_S1_Y1,
+					 BIT_SET_RXIQ_S1_Y1(rx_y));
+			rtw_write32_mask(rtwdev, =
REG_RXIQK_MATRIX_LSB_11N,
+					 BIT_MASK_RXIQ_S1_Y2,
+					 BIT_SET_RXIQ_S1_Y2(rx_y));
+		}
+	}
+}
+
+static void =
rtw8189e_phy_calibration(struct rtw_dev *rtwdev)
+{
+	rtw8189e_iq_calibrate(rtwdev);
+	rtw8189e_lc_calibrate(rtwdev);
+	rtw8189e_set_rf_path_switch(rtwdev);
+}
+
+static void =
rtw8189e_pwr_track(struct rtw_dev *rtwdev)
+{
+}
+
+static u8 =
rtw8189e_rate_id(u8 rate_id)
+{
+	switch (rate_id) {
+	case RTW_RATEID_BGN_40M_2SS:
+	case RTW_RATEID_BGN_40M_1SS:
+	case RTW_RATEID_BGN_20M_2SS:
+	case RTW_RATEID_BGN_20M_1SS:
+		return 0; /* BGN */
+	case RTW_RATEID_GN_N2SS:
+	case =
RTW_RATEID_GN_N1SS:
+		return 1; /* GN */
+	case RTW_RATEID_BG:
+		return 4; /* BG */
+	case RTW_RATEID_G:
+		return 5; /* G */
+	case RTW_RATEID_B_20M:
+		return 6; /* B */
+	default:
+		return 0;
+	}
+}
+
+static void rtw8189e_fill_txdesc(struct rtw_dev *rtwdev,
+				 struct rtw_tx_pkt_info *pkt_info,
+				 struct sk_buff *skb)
+{
+	struct rtw8189e_tx_desc *tx_desc =3D (struct rtw8189e_tx_desc =
*)skb->data;
+	bool bw40 =3D pkt_info->bw =3D=3D RTW_CHANNEL_WIDTH_40;
+	u8 data_sc =3D RTW8189E_SC_DONT_CARE;
+	struct rtw_hal *hal =3D =
&rtwdev->hal;
+
+	if (hal->current_band_width =3D=3D RTW_CHANNEL_WIDTH_40 =
&& !bw40) {
+		if (hal->current_primary_channel_index =3D=3D =
RTW_SC_20_LOWER)
+			data_sc =3D RTW8189E_SC_LOWER;
+		else if (hal->current_primary_channel_index =3D=3D RTW_SC_20_UPPER)
+			data_sc =3D RTW8189E_SC_UPPER;
+	}
+
+	tx_desc->w0 =3D =
le32_encode_bits(pkt_info->tx_pkt_size, RTW_TX_DESC_W0_TXPKTSIZE) |
+		      le32_encode_bits(pkt_info->offset, RTW_TX_DESC_W0_OFFSET) |
+		      le32_encode_bits(pkt_info->bmc, RTW_TX_DESC_W0_BMC) |
+		      le32_encode_bits(pkt_info->ls, RTW_TX_DESC_W0_LS) |
+		      le32_encode_bits(1, RTW8189E_TXD_W0_FS) |
+		      =
le32_encode_bits(1, RTW8189E_TXD_W0_OWN);
+
+	tx_desc->w1 =3D =
le32_encode_bits(pkt_info->mac_id, RTW8189E_TXD_W1_MACID) |
+		      le32_encode_bits(pkt_info->qsel, RTW_TX_DESC_W1_QSEL) |
+		      le32_encode_bits(rtw8189e_rate_id(pkt_info->rate_id),
+				       RTW8189E_TXD_W1_RATE_ID) |
+		      le32_encode_bits(pkt_info->=
nav_use_hdr, RTW8189E_TXD_W1_NAVUSEHDR) |
+		      le32_encode_bits(pkt_inf=
o->sec_type, RTW_TX_DESC_W1_SEC_TYPE) |
+		      le32_encode_bits(pkt_info-=
>pkt_offset, RTW8189E_TXD_W1_PKT_OFFSET);
+
+	tx_desc->w2 =3D =
le32_encode_bits(pkt_info->ampdu_en, RTW_TX_DESC_W2_AGG_EN) |
+		      le32_encode_bits(!pkt_info->ampdu_en, RTW8189E_TXD_W2_BK) |
+		      le32_encode_bits(pkt_info->report, RTW_TX_DESC_W2_SPE_RPT) |
+		      le32_encode_bits(pkt_info->ampdu_density, RTW_TX_DESC_W2_AMPDU_DEN=
) |
+		      le32_encode_bits(pkt_info->bt_null, RTW_TX_DESC_W2_BT_NULL);
+
+	tx_desc->w3 =3D le32_encode_bits(pkt_info->seq, RTW8189E_TXD_W3_SW_SEQ) |
+		      le32_encode_bits(pkt_info->en_hwseq, RTW8189E_TXD_W3_EN_HWSEQ);
+
+	/*
+	 * Without FW RA, pick the starting rate via W5_DATARATE and let HW
+	 * fall back when DISDATAFB =3D=3D 0 (matching rtl8xxxu and vendor code).
+	 */
+	tx_desc->w4 =3D le32_encode_bits(pkt_info->hw_ssn_sel, =
RTW8189E_TXD_W4_HW_SSN_SEL) |
+		      le32_encode_bits(1, =
RTW8189E_TXD_W4_USE_RATE) |
+		      le32_encode_bits(pkt_info->dis_rate_fa=
llback, RTW8189E_TXD_W4_DISDATAFB) |
+		      le32_encode_bits(pkt_info->rt=
s, RTW8189E_TXD_W4_USE_RTS) |
+		      le32_encode_bits(pkt_info->rts, =
RTW8189E_TXD_W4_HW_RTS_EN) |
+		      le32_encode_bits(data_sc, =
RTW8189E_TXD_W4_DATA_SC) |
+		      le32_encode_bits(pkt_info->stbc, =
RTW8189E_TXD_W4_DATA_STBC) |
+		      le32_encode_bits(pkt_info->short_gi, =
RTW8189E_TXD_W4_DATA_SHORT) |
+		      le32_encode_bits(bw40, =
RTW8189E_TXD_W4_DATA_BW);
+
+	tx_desc->w5 =3D le32_encode_bits(pkt_info->ra=
te, RTW8189E_TXD_W5_DATARATE) |
+		      le32_encode_bits(pkt_info->short_g=
i && pkt_info->rate >=3D DESC_RATEMCS0,
+				       RTW8189E_TXD_W5_SGI) |
+		      le32_encode_bits(0xf, RTW8189E_TXD_W5_RTS_FB_LIMIT);
+
+	if (rtwdev->chip->old_datarate_fb_limit)
+		tx_desc->w5 |=3D =
le32_encode_bits(0x1f, RTW8189E_TXD_W5_DATARATE_FB_LIMIT);
+
+	tx_desc->w6 =3D le32_encode_bits(pkt_info->ampdu_factor,
+				       RTW8189E_TXD_W6_MAX_AGG_NUM);
+
+	tx_desc->w7 =3D =
le32_encode_bits(pkt_info->sn, RTW8189E_TXD_W7_SW_DEFINE);
+
+	if (pkt_info->rts) {
+		tx_desc->w4 |=3D le32_encode_bits(DESC_RATE24M, =
RTW8189E_TXD_W4_RTSRATE) |
+			       le32_encode_bits(1, =
RTW8189E_TXD_W4_RTS_SHORT);
+	}
+}
+
+static void rtw8189e_query_rx_desc(st=
ruct rtw_dev *rtwdev, void *rx_desc8,
+				   struct rtw_rx_pkt_stat =
*pkt_stat)
+{
+	struct rtw_rx_desc *rx_desc =3D rx_desc8;
+	u32 enc_type, swdec;
+	u8 rpt_sel;
+
+	rpt_sel =3D =
le32_get_bits(rx_desc->w3, RTW8189E_RXD_W3_RPT_SEL);
+	pkt_stat->rpt_sel =3D rpt_sel;
+	pkt_stat->is_c2h =3D rpt_sel !=3D =
RTW8189E_RX_RPT_NORMAL;
+
+	if (rpt_sel =3D=3D RTW8189E_RX_RPT_TX1) {
+		pkt_stat->pkt_len =3D RTW8189E_TX_RPT1_LEN;
+		return;
+	}
+
+	if (rpt_sel =3D=3D RTW8189E_RX_RPT_TX2) {
+		pkt_stat->pkt_len =3D =
le32_get_bits(rx_desc->w0,
+						  RTW8189E_RXD_W0_TXRPT2_LEN);
+		return;
+	}
+
+	if (rpt_sel =3D=3D RTW8189E_RX_RPT_HIS) {
+		pkt_stat->pkt_len =3D =
le32_get_bits(rx_desc->w0,
+						  RTW_RX_DESC_W0_PKT_LEN);
+		return;
+	}
+
+	pkt_stat->pkt_len =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_PKT_LEN);
+	pkt_stat->crc_err =3D le32_get_bits(rx_desc->w0,=
 RTW_RX_DESC_W0_CRC32);
+	pkt_stat->icv_err =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_ICV_ERR);
+	pkt_stat->drv_info_sz =3D =
le32_get_bits(rx_desc->w0,
+					      RTW_RX_DESC_W0_DRV_INFO_SIZE);
+	enc_type =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_ENC_TYPE);
+	pkt_stat->shift =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_SHIFT);
+	pkt_stat->phy_status =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_PHYST);
+	swdec =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_SWDEC);
+	pkt_stat->decrypted =3D !swdec && enc_type !=3D =
RX_DESC_ENC_NONE;
+
+	pkt_stat->cam_id =3D le32_get_bits(rx_desc->w1, =
RTW8189E_RXD_W1_MACID);
+	pkt_stat->rate =3D le32_get_bits(rx_desc->w3, =
RTW8189E_RXD_W3_RX_RATE);
+	pkt_stat->bw =3D le32_get_bits(rx_desc->w3, =
RTW8189E_RXD_W3_BW) ?
+		       RTW_CHANNEL_WIDTH_40 : =
RTW_CHANNEL_WIDTH_20;
+	pkt_stat->tsf_low =3D le32_get_bits(rx_desc->w5, =
RTW_RX_DESC_W5_TSFL);
+}
+
+static void rtw8189e_rx_rpt_handle(struct =
rtw_dev *rtwdev, struct sk_buff *skb,
+				   u32 pkt_offset, u8 rpt_sel)
+{
+	/*
+	 * 8189E/S9082C delivers TX ACK status as TX_REPORT1 and 8051 =
rate
+	 * statistics as TX_REPORT2 instead of standard rtw88 C2H packets.
+	 */
+	if (rpt_sel =3D=3D RTW8189E_RX_RPT_TX1 &&
+	    skb->len >=3D =
pkt_offset + RTW8189E_TX_RPT1_LEN) {
+		const u8 *rpt =3D skb->data + =
pkt_offset;
+
+		if (rpt[0] & RTW8189E_TX_RPT1_CCX_INT)
+			rtw_tx_report_ack(rtwdev,
+					  rpt[RTW8189E_TX_RPT1_SW_DEFINE_OFF],
+					  !!(rpt[1] & RTW8189E_TX_RPT1_PKT_OK));
+	}
+
+	dev_kfree_skb_any(skb);
+}
+
+static void rtw8189e_fill_txdesc_checksum(s=
truct rtw_dev *rtwdev,
+					  struct rtw_tx_pkt_info *pkt_info,
+					  u8 *txdesc)
+{
+	fill_txdesc_checksum_common(txdesc, 16);
+}
+
+static enum rtw_dma_mapping rtw8189e_tx_queue_to_prio(const struct =
rtw_rqpn *rqpn,
+						      enum rtw_tx_queue_type queue)
+{
+	switch (queue) {
+	case RTW_TX_QUEUE_VO:
+		return rqpn->dma_map_vo;
+	case RTW_TX_QUEUE_VI:
+		return rqpn->dma_map_vi;
+	case RTW_TX_QUEUE_BE:
+		return rqpn->dma_map_be;
+	case RTW_TX_QUEUE_BK:
+		return rqpn->dma_map_bk;
+	case RTW_TX_QUEUE_MGMT:
+		return rqpn->dma_map_mg;
+	case RTW_TX_QUEUE_BCN:
+	case RTW_TX_QUEUE_HI0:
+	case RTW_TX_QUEUE_H2C:
+		return =
rqpn->dma_map_hi;
+	default:
+		return RTW_DMA_MAPPING_UNDEF;
+	}
+}
+
+static u32 rtw8189e_sdio_to_bus_offset(struct rtw_dev *rtwdev, u32 addr)
+{
+	switch (addr & RTW_SDIO_BUS_MSK) {
+	case WLAN_IOREG_OFFSET:
+		addr &=3D WLAN_IOREG_REG_MSK;
+		if (addr < RTW8189E_SDIO_MAC_OFFSET)
+			addr +=3D RTW8189E_SDIO_MAC_OFFSET;
+		addr |=3D =
FIELD_PREP(REG_SDIO_CMD_ADDR_MSK,
+				   REG_SDIO_CMD_ADDR_MAC_REG);
+		break;
+	case SDIO_LOCAL_OFFSET:
+		addr &=3D SDIO_LOCAL_REG_MSK;
+		addr |=3D RTW8189E_SDIO_LOCAL_BASE;
+		break;
+	default:
+		rtw_warn(rtwdev, "Cannot convert addr 0x%08x to bus offset",
+			 addr);
+	}
+
+	return addr;
+}
+
+/*
+ * S9082C routes internal HIGH/NORMAL/LOW =
hardware queues to SDIO bus ports
+ * LOW/HIGH/NORMAL while still reporting=
 free pages in standard
+ * BIT_FREE_TXPG_{HIGH,NORMAL,LOW} fields.
+ */
+static u32 rtw8189e_sdio_get_tx_addr(struct rtw_dev *rtwdev, size_t size,
+				     enum rtw_tx_queue_type queue)
+{
+	enum rtw_dma_mapping prio =3D =
rtw8189e_tx_queue_to_prio(rtwdev->fifo.rqpn,
+							      queue);
+	u32 port;
+
+	switch (prio) {
+	case RTW_DMA_MAPPING_HIGH:
+		port =3D REG_SDIO_CMD_ADDR_TXFF_LOW;
+		break;
+	case =
RTW_DMA_MAPPING_NORMAL:
+		port =3D REG_SDIO_CMD_ADDR_TXFF_HIGH;
+		break;
+	case RTW_DMA_MAPPING_LOW:
+		port =3D REG_SDIO_CMD_ADDR_TXFF_NORMAL;
+		break;
+	default:
+		rtw_warn(rtwdev, "Unsupported queue for TX addr: =
0x%02x\n",
+			 queue);
+		return 0;
+	}
+
+	return =
FIELD_PREP(REG_SDIO_CMD_ADDR_MSK, port) + DIV_ROUND_UP(size, 4);
+}
+
+static int rtw8189e_sdio_check_tx_credits(struct rtw_dev *rtwdev,
+					  enum rtw_tx_queue_type queue,
+					  size_t count)
+{
+	enum rtw_dma_mapping prio =3D rtw8189e_tx_queue_to_prio(rtwdev->fifo.rqpn=
,
+							      queue);
+	unsigned int pages_free, pages_needed;
+	u32 free_txpg;
+
+	/* Reserved-page/beacon FIFO downloads bypass OQT =
scheduling */
+	if (queue !=3D RTW_TX_QUEUE_BCN &&
+	    !rtw_read8(rtwdev,=
 RTW8189E_SDIO_OQT_FREE_PG)) {
+		rtw_dbg(rtwdev, RTW_DBG_SDIO, "No free =
OQT space for queue %u\n",
+			queue);
+		return -EAGAIN;
+	}
+
+	free_txpg =3D rtw_read32(rtwdev, REG_SDIO_FREE_TXPG);
+
+	switch (prio) {
+	case RTW_DMA_MAPPING_HIGH:
+		pages_free =3D u32_get_bits(free_txpg, =
BIT_FREE_TXPG_HIGH);
+		break;
+	case RTW_DMA_MAPPING_NORMAL:
+		pages_free =3D u32_get_bits(free_txpg, BIT_FREE_TXPG_NORMAL);
+		break;
+	case RTW_DMA_MAPPING_LOW:
+		pages_free =3D u32_get_bits(free_txpg, =
BIT_FREE_TXPG_LOW);
+		break;
+	default:
+		rtw_warn(rtwdev, "Unknown =
mapping for queue %u\n", queue);
+		return -EINVAL;
+	}
+
+	pages_free +=3D u32_get_bits(free_txpg, BIT_FREE_TXPG_PUB);
+	pages_needed =3D DIV_ROUND_UP(count, rtwdev->chip->page_size);
+	if (pages_needed > pages_free) {
+		rtw_dbg(rtwdev, RTW_DBG_SDIO,
+			"Not enough free pages (%u needed, %u free) in queue %u for %zu =
bytes\n",
+			pages_needed, pages_free, queue, count);
+		return -EBUSY;
+	}
+
+	return 0;
+}
+
+static void rtw8189e_sdio_enable_rx_agg(struct =
rtw_dev *rtwdev)
+{
+	rtw_write16(rtwdev, REG_RXDMA_AGG_PG_TH,
+		    FIELD_PREP(BIT_RXDMA_AGG_PG_TH, RTW8189E_RX_AGG_PG_TH) |
+		    FIELD_PREP(BIT_DMA_AGG_TO_V1, RTW8189E_RX_AGG_TO));
+	rtw_write8_set(rtwdev, REG_TXDMA_PQ_MAP, BIT_RXDMA_AGG_EN);
+	rtw_write8_set(rtwdev, REG_RXDMA_MODE, BIT_DMA_MODE);
+}
+
+static bool rtw8189e_sdio_use_cmd52(u32 addr)
+{
+	u32 mac_bus_addr =3D =
FIELD_PREP(REG_SDIO_CMD_ADDR_MSK,
+				      REG_SDIO_CMD_ADDR_MAC_REG) +
+			   RTW8189E_SDIO_MAC_OFFSET;
+	u32 fw_bus_addr =3D mac_bus_addr + =
FW_START_ADDR_LEGACY;
+	u32 base =3D addr & ~SDIO_LOCAL_REG_MSK;
+	u32 off =3D addr & SDIO_LOCAL_REG_MSK;
+
+	if (base =3D=3D =
RTW8189E_SDIO_LOCAL_BASE || base =3D=3D fw_bus_addr)
+		return true;
+
+	if (base =3D=3D mac_bus_addr &&
+	    (off < RTW8189E_SDIO_IOREG_DIRECT_M=
AX ||
+	     (off >=3D REG_HMEBOX0 && off <=3D REG_HMEBOX3_EX + 3)))
+		return true;
+
+	return false;
+}
+
+static void =
rtw8189e_coex_cfg_init(struct rtw_dev *rtwdev)
+{
+}
+
+static void rtw8189e_coex_cfg_gnt_fix(struct rtw_dev *rtwdev)
+{
+}
+
+static void rtw8189e_coex_cfg_gnt_debug(struct rtw_dev *rtwdev)
+{
+}
+
+static void rtw8189e_coex_cfg_rfe_type(struct rtw_dev *rtwdev)
+{
+}
+
+static void rtw8189e_coex_cfg_wl_tx_power(struct rtw_dev *rtwdev, u8 =
wl_pwr)
+{
+}
+
+static void rtw8189e_coex_cfg_wl_rx_gain(struct rtw_dev =
*rtwdev, bool low_gain)
+{
+}
+
+static const u8 wl_rssi_step_8189e[] =3D =
{101, 45, 101, 40};
+static const u8 bt_rssi_step_8189e[] =3D {101, 101, =
101, 101};
+
+static const struct coex_rf_para rf_para_tx_8189e[] =3D {
+	{0, 0, false, 7},
+	{0, 20, false, 7},
+	{8, 17, true, 4},
+	{7, 18, true, 4},
+	{6, 19, true, 4},
+	{5, 20, true, 4}
+};
+
+static const struct coex_rf_para rf_para_rx_8189e[] =3D {
+	{0, 0, false, 7},
+	{0, 20, false, 7},
+	{3, 24, true, 5},
+	{2, 26, true, 5},
+	{1, 27, true, 5},
+	{0, 28, true, 5}
+};
+
+static_assert(ARRAY_SIZE(rf_para_tx_8189e) =3D=3D ARRAY_SIZE(rf_para_rx_81=
89e));
+
+static void rtw8189e_set_ampdu_factor(struct rtw_dev *rtwdev, u8 =
factor)
+{
+	u8 vals[4] =3D { 0x41, 0xa8, 0x72, 0xb9 };
+	u8 limit;
+	int i;
+
+	if (factor <=3D IEEE80211_HT_MAX_AMPDU_64K) {
+		limit =3D min_t(u8, 1 << (factor + 2), 0xf);
+		for (i =3D 0; i < =
ARRAY_SIZE(vals); i++) {
+			u8 lo =3D min_t(u8, vals[i] & 0x0f, limit);
+			u8 hi =3D min_t(u8, vals[i] >> 4, limit);
+
+			vals[i] =3D (hi << 4) |=
 lo;
+		}
+	}
+
+	rtw_write32(rtwdev, REG_AMPDU_MAX_LENGTH, =
get_unaligned_le32(vals));
+}
+
+static const struct rtw_chip_ops =
rtw8189e_ops =3D {
+	.power_on		=3D rtw_power_on,
+	.power_off		=3D =
rtw_power_off,
+	.mac_init		=3D rtw8189e_mac_init,
+	.mac_postinit		=3D =
rtw8189e_mac_postinit,
+	.read_efuse		=3D rtw8189e_read_efuse,
+	.init_system_cfg	=3D rtw8189e_init_system_cfg,
+	.download_fw		=3D =
rtw8189e_download_fw,
+	.init_trx_cfg		=3D rtw8189e_init_trx_cfg,
+	.phy_set_param		=3D rtw8189e_phy_set_param,
+	.set_channel		=3D =
rtw8189e_set_channel,
+	.query_phy_status	=3D rtw8189e_query_phy_status,
+	.read_rf		=3D rtw8189e_read_rf,
+	.write_rf		=3D rtw8189e_write_rf,
+	.set_tx_power_index	=3D rtw8723x_set_tx_power_index,
+	.cfg_ldo25		=3D rtw8723x_cfg_ldo25,
+	.efuse_grant		=3D =
rtw8723x_efuse_grant,
+	.false_alarm_statistics	=3D =
rtw8723x_false_alarm_statistics,
+	.phy_calibration	=3D =
rtw8189e_phy_calibration,
+	.cck_pd_set		=3D rtw_phy_cck_pd_set,
+	.pwr_track		=3D rtw8189e_pwr_track,
+	.set_ampdu_factor	=3D =
rtw8189e_set_ampdu_factor,
+	.fill_txdesc		=3D rtw8189e_fill_txdesc,
+	.query_rx_desc		=3D rtw8189e_query_rx_desc,
+	.rx_rpt_handle		=3D =
rtw8189e_rx_rpt_handle,
+	.fill_txdesc_checksum	=3D =
rtw8189e_fill_txdesc_checksum,
+	.sdio_to_bus_offset	=3D =
rtw8189e_sdio_to_bus_offset,
+	.sdio_get_tx_addr	=3D =
rtw8189e_sdio_get_tx_addr,
+	.sdio_check_tx_credits	=3D =
rtw8189e_sdio_check_tx_credits,
+	.sdio_enable_rx_agg	=3D =
rtw8189e_sdio_enable_rx_agg,
+	.sdio_use_cmd52		=3D rtw8189e_sdio_use_cmd52=
,
+	.coex_set_init		=3D rtw8189e_coex_cfg_init,
+	.coex_set_gnt_fix	=3D =
rtw8189e_coex_cfg_gnt_fix,
+	.coex_set_gnt_debug	=3D =
rtw8189e_coex_cfg_gnt_debug,
+	.coex_set_rfe_type	=3D =
rtw8189e_coex_cfg_rfe_type,
+	.coex_set_wl_tx_power	=3D =
rtw8189e_coex_cfg_wl_tx_power,
+	.coex_set_wl_rx_gain	=3D =
rtw8189e_coex_cfg_wl_rx_gain,
+};
+
+const struct rtw_chip_info =
rtw8189e_hw_spec =3D {
+	.ops =3D &rtw8189e_ops,
+	.id =3D =
RTW_CHIP_TYPE_8189E,
+	.fw_name =3D "rtw88/rtw8189e_fw.bin",
+	.wlan_cpu =3D RTW_WCPU_8051,
+	.tx_pkt_desc_sz =3D 32,
+	.tx_buf_desc_sz =3D 16,
+	.rx_pkt_desc_sz =3D 24,
+	.rx_buf_desc_sz =3D 8,
+	.phy_efuse_size =3D 512,
+	.log_efuse_size =3D 512,
+	.ptct_efuse_size =3D 0,
+	.txff_size =3D 32768,
+	.rxff_size =3D 10240,
+	.rsvd_drv_pg_num =3D 8,
+	.txgi_factor =3D 1,
+	.is_pwr_by_rate_dec =3D true,
+	.max_power_index =3D 0x3f,
+	.csi_buf_pg_num =3D 0,
+	.band =3D RTW_BAND_2G,
+	.page_size =3D TX_PAGE_SIZE,
+	.dig_min =3D 0x20,
+	.hw_feature_report =3D false,
+	.c2h_ra_report_size =3D 0,
+	.old_datarate_fb_limit =3D true,
+	.path_div_supported =3D false,
+	.ht_supported =3D true,
+	.vht_supported =3D false,
+	.lps_deep_mode_supported =3D 0,
+	.sys_func_en =3D 0xfd,
+	.pwr_on_seq =3D rtw8189e_card_enable_flow,
+	.pwr_off_seq =3D rtw8189e_card_disable_flow,
+	.rqpn_table =3D =
rtw8189e_rqpn_table,
+	.prioq_addrs =3D &rtw8723x_common.prioq_addrs,
+	.dig =3D rtw8723x_common.dig,
+	.rf_sipi_addr =3D {0x840, 0x844},
+	.rf_sipi_read_addr =3D rtw8723x_common.rf_sipi_addr,
+	.agc_tbl =3D &rtw8189e_agc_tbl,
+	.bb_tbl =3D &rtw8189e_bb_tbl,
+	.rf_tbl =3D {&rtw8189e_rf_a_tbl},
+	.rfe_defs =3D rtw8189e_rfe_defs,
+	.rfe_defs_size =3D ARRAY_SIZE(rtw8189e_rfe_defs),
+	.iqk_threshold =3D 8,
+	.rx_ldpc =3D false,
+	.tx_stbc =3D false,
+	.ampdu_density =3D =
IEEE80211_HT_MPDU_DENSITY_16,
+	.max_scan_ie_len =3D IEEE80211_MAX_DATA_LEN=
,
+	.sdio_reg_scrambling =3D true,
+	.sdio_rx_align =3D 128,
+
+	.coex_para_ver =3D 0,
+	.wl_rssi_step =3D wl_rssi_step_8189e,
+	.bt_rssi_step =3D bt_rssi_step_8189e,
+	.wl_rf_para_num =3D =
ARRAY_SIZE(rf_para_tx_8189e),
+	.wl_rf_para_tx =3D rf_para_tx_8189e,
+	.wl_rf_para_rx =3D rf_para_rx_8189e,
+	.coex_info_hw_regs_num =3D 0,
+	.coex_info_hw_regs =3D NULL,
+};
+EXPORT_SYMBOL(rtw8189e_hw_spec);
+
+MODULE_AUTHOR("Alex Novak <neur-alx@agentmail.to>");
+MODULE_DESCRIPTION("Realtek 802.11n wireless 8189e (S9082C) chip core");
+MODULE_LICENSE("Dual BSD/GPL");
+MODULE_FIRMWARE("rtw88/rtw8189e_fw.bin");
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8189e.h =
b/drivers/net/wireless/realtek/rtw88/rtw8189e.h
new file mode 100644
index 000000000000..91d46b7d21d8
--- /dev/null
+++ b/drivers/net/wireless/r=
ealtek/rtw88/rtw8189e.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2=
.0 OR BSD-3-Clause */
+/* Copyright(c) 2026 Realtek Corporation
+ * Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to>
+ */
+
+#ifndef __RTW8189E_H__
+#define __RTW8189E_H__
+
+extern const struct =
rtw_chip_info rtw8189e_hw_spec;
+
+#endif
--=20
2.56.1

