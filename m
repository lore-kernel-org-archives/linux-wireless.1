Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556966;
	b=nUGqCuzEaEjKddvb8FpBV6TBxiEQmwyLr9apHKq26TSo4nWFsvfctspb1wUWuu4GWb17
	 gDDRub6PLhTT+8auYRHF3okvXUoEt5XQvPUCVeF4gDbaDF2kRfIk+y/HYNtoBtUrjODYg
	 ncqioZ+qro0QHb8JlYAJwDLEekP5iVz8IoWctQ/gErl1lWXuMJvvSJnws9Gba/Duy77qy
	 tPzqJT3I1efPVnii0MwcIHlUIe5sPoQ+OQ837pkptGOT9zm3jNzIoSlmqaNkM/XmsGNA9
	 ja9o/JULeOFny/+45mfK+Xyt7j/eEUZQGfFtvJz4i6xoLm7cife8j98R569F7kiHdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556966;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=UnHEbEthmwOD35p8ukBvUYCm6klb3Eo64bb3zqZUuCI=;
	b=b1PxQjACODR+4ipy9ChHuYz0fqk6aU9w3vXqADVjZevO/8s5MNELtdD7odT6F/xSpQjh
	 zf68Px9xg1sa4qve3k3nZ7wA/PTycbYuEeMhf1Vd0uWJDTYOwHtJLk4U8TgaAdA/r1BqH
	 g4j+V/uT+kKhrbLLJJObs3RSGOaRb5pOKYK4Wi9qHK6K6NzRSgezd2SlPem7hw9+DwiPQ
	 7yskZFqwBwJJZCpR1mIrOcfhD1Sn95HZFmLl7637zTjdVcP2fx61ucRRhpCbxA3rN6oof
	 K0pPJNRNbZZpWnqdwRMmSe9SOYYG3prkmg0z94Of3wv9gXZQWzGrhBp4yZL9j3D1eRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=FJpL37wK;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Fgg5EBA5;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473B5606A693
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473B5606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=FJpL37wK;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Fgg5EBA5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796556962;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=JJpAh7bMK3ChbR/9Wc79JTFI81wu1xGIlHcJNOfUCj0=;
	b=FJpL37wKKtUREZWYktg7y3ogRAwvEGFhpZq9g1x8l/HWDW8uT+wLT+xRf7tVFEq8
	K/2e7es989uz1rEh9COtICUqO6ZwB9smVb9X+M8VfVaeNkTgrdrxxOPMXau4pskFqE9
	8Fl84sOYm7DxT0j1ZsWGZLw65McuC69v8/qWOW+KqYpdVlSYumc1qrJGlO3s52DFstS
	Q4PaPH7GFq98nNywnR0Ec8+2MrZP1S+CVn4voB7x/bFZKS/lebsiKuR3tAuF9SX8+l1
	KJMhHFiUO9l7k2L/yoWrpiC6CkUS7Cba5tABASp6MEL3ZioHGZIY2ZqhbURla/nvn3M
	rhyM2RGu/Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796556962;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=JJpAh7bMK3ChbR/9Wc79JTFI81wu1xGIlHcJNOfUCj0=;
	b=Fgg5EBA5tRN0utkYxM/8H69/xdEEGdXnR9Zh3jLpPZCoZgz/qh18Zglr5KyUFLKs
	QacPSMPzhqqIMUqW/3yO3U9nZnRXNgJgXN4mqMl1fW9fW0eHuvdRip47LyS7fHwv2Cm
	orYaeP78/zbrlewAPGP5h6yRzU2I5B6lR/HCvF2c=
Message-ID: <010001a24b23b873-870d4d19-1ebd-40fc-a167-7139c890bea9-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v1 4/8] wifi: rtw88: allow chip-specific TX/RX
 descriptors and report handling
Content-Transfer-Encoding: quoted-printable
Date: Sun, 6 Dec 2026 11:36:01 +0000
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
X-SES-Outgoing: 2026.12.06-24.110.104.197

Add fill_txdesc, query_rx_desc (descriptor decode only, keeping shared
validation, PHY status lookup, and rx_status population in rx.c), and
rx_rpt_handle callbacks to struct rtw_chip_ops, along with rpt_sel in
struct rtw_rx_pkt_stat. Export rtw_rx_query_rx_desc_common() and wire it
into all existing chip_ops tables so query_rx_desc is called uniformly.
Factor rtw_tx_report_ack() out of rtw_tx_report_handle() so chip report
handlers can dispatch CCX ACK status.

Signed-off-by: Alex Novak =
<neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/main.h     =
|  8 ++++
 drivers/net/wireless/realtek/rtw88/rtw8703b.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8723b.c |  2 +
 drivers/net/wireless/realtek/rtw88/rtw8723d.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |  2 +
 drivers/net/wireless/realtek/rtw88/rtw8814a.c |  2 +
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |  2 +
 drivers/net/wireless/realtek/rtw88/rtw8821c.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8822b.c |  1 +
 drivers/net/wireless/realtek/rtw88/rtw8822c.c |  1 +
 drivers/net/wireless/realtek/rtw88/rx.c       | 33 ++++++++++------
 drivers/net/wireless/realtek/rtw88/rx.h       |  2 +
 drivers/net/wireless/realtek/rtw88/sdio.c     |  7 +++-
 drivers/net/wireless/realtek/rtw88/tx.c       | 38 ++++++++++++-------
 drivers/net/wireless/realtek/rtw88/tx.h       |  1 +
 15 files changed, 77 insertions(+), 25 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.h =
b/drivers/net/wireless/realtek/rtw88/main.h
index 9e9aa2cc..f5a6f39d 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ =
b/drivers/net/wireless/realtek/rtw88/main.h
@@ -657,6 +657,7 @@ struct =
rtw_rx_pkt_stat {
 	u8 mac_id;
 	u8 cam_id;
 	u8 ppdu_cnt;
+	u8 rpt_sel;
 	u32 tsf_low;
 	s8 rx_power[RTW_RF_PATH_MAX];
 	u8 rssi;
@@ -918,6 +919,13 @@ struct rtw_chip_ops {
 	void (*config_txrx_mode)(struc=
t rtw_dev *rtwdev, u8 tx_path,
 				 u8 rx_path, bool is_tx2_path);
 	void (*led_set)(struct led_classdev *led, enum led_brightness =
brightness);
+	void (*fill_txdesc)(struct rtw_dev *rtwdev,
+			    struct rtw_tx_pkt_info *pkt_info,
+			    struct sk_buff *skb);
+	void (*query_rx_desc)(struct rtw_dev *rtwdev, void *rx_desc8,
+			      struct rtw_rx_pkt_stat *pkt_stat);
+	void (*rx_rpt_handle)(struct=
 rtw_dev *rtwdev, struct sk_buff *skb,
+			      u32 pkt_offset, u8 =
rpt_sel);
 	/* for USB/SDIO only */
 	void (*fill_txdesc_checksum)(struct =
rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8703b.c =
b/drivers/net/wireless/realtek/rtw88/rtw8703b.c
index bf2dde05..440bbd5b =
100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8703b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8703b.c
@@ -1872,6 +1872,7 @@ static const struct rtw_chip_ops rtw8703b_ops =3D {
 	.phy_set_param		=3D rtw8703b_phy_set_param,
 	.set_channel		=3D =
rtw8703b_set_channel,
 	.query_phy_status	=3D query_phy_status,
+	.query_rx_desc		=3D rtw_rx_query_rx_desc_common,
 	.read_rf		=3D =
rtw_phy_read_rf_sipi,
 	.write_rf		=3D rtw_phy_write_rf_reg_sipi,
 	.set_tx_power_index	=3D rtw8723x_set_tx_power_index,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8723b.c =
b/drivers/net/wireless/realtek/rtw88/rtw8723b.c
index 19bb9fd7..587d2b53 =
100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8723b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723b.c
@@ -11,6 +11,7 @@
 #include "phy.h"
 #include "rtw8723b.h"
 #include "rtw8723b_table.h"
+#include "rx.h"
 #include "sdio.h"
 #include "tx.h"
=20
@@ -2428,6 +2429,7 @@ static const struct rtw_chip_ops rtw8723b_ops =3D {
 	.set_channel		=3D rtw8723b_set_channel,
=20
 	.query_phy_status	=3D =
rtw8723b_query_phy_status,
+	.query_rx_desc		=3D rtw_rx_query_rx_desc_commo=
n,
 	.read_rf		=3D rtw_phy_read_rf_sipi,
 	.write_rf		=3D =
rtw_phy_write_rf_reg_sipi,
 	.set_tx_power_index	=3D =
rtw8723x_set_tx_power_index,
diff --git a/drivers/net/wireless/realtek/rtw8=
8/rtw8723d.c b/drivers/net/wireless/realtek/rtw88/rtw8723d.c
index a2b3e7a2..2106ddcb 100644
--- a/drivers/net/wireless/realtek/rtw88/rt=
w8723d.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8723d.c
@@ -1395,6 +1395,7 @@ static const struct rtw_chip_ops rtw8723d_ops =3D {
 	.phy_set_param		=3D rtw8723d_phy_set_param,
 	.read_efuse		=3D =
rtw8723x_read_efuse,
 	.query_phy_status	=3D query_phy_status,
+	.query_rx_desc		=3D rtw_rx_query_rx_desc_common,
 	.set_channel		=3D =
rtw8723d_set_channel,
 	.mac_init		=3D rtw8723x_mac_init,
 	.mac_postinit		=3D rtw8723x_mac_postinit,
diff --git =
a/drivers/net/wireless/realtek/rtw88/rtw8812a.c b/drivers/net/wireless/real=
tek/rtw88/rtw8812a.c
index 781b66cc..79eb9a80 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8812a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
@@ -9,6 +9,7 @@
 #include "rtw88xxa.h"
 #include "rtw8812a.h"
 #include "rtw8812a_table.h"
+#include "rx.h"
 #include "tx.h"
=20
 static void rtw8812a_power_off(struc=
t rtw_dev *rtwdev)
@@ -917,6 +918,7 @@ static const struct rtw_chip_ops =
rtw8812a_ops =3D {
 	.phy_set_param		=3D NULL,
 	.read_efuse		=3D =
rtw88xxa_read_efuse,
 	.query_phy_status	=3D rtw8812a_query_phy_status,
+	.query_rx_desc		=3D rtw_rx_query_rx_desc_common,
 	.set_channel		=3D =
rtw88xxa_set_channel,
 	.mac_init		=3D NULL,
 	.mac_postinit		=3D NULL,
diff --git a/drivers/net/wireless/realtek/rtw88/rtw8814a.c =
b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
index b6916d3d..be2fa530 =
100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8814a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8814a.c
@@ -5,6 +5,7 @@
 #include <linux/usb.h>
 #include "main.h"
 #include "coex.h"
+#include "rx.h"
 #include "tx.h"
 #include "phy.h"
 #include "rtw8814a.h"
@@ -2054,6 +2055,7 @@ static const struct rtw_chip_ops rtw8814a_ops =3D {
 	.phy_set_param		=3D rtw8814a_phy_set_param,
 	.read_efuse		=3D =
rtw8814a_read_efuse,
 	.query_phy_status	=3D rtw8814a_query_phy_status,
+	.query_rx_desc		=3D rtw_rx_query_rx_desc_common,
 	.set_channel		=3D =
rtw8814a_set_channel,
 	.mac_init		=3D rtw8814a_mac_init,
 	.mac_postinit		=3D NULL,
diff --git a/drivers/net/wireless/realtek/rtw88/=
rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
index 6096d3b8..b10876dc 100644
--- a/drivers/net/wireless/realtek/rtw88/rt=
w8821a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
@@ -9,6 +9,7 @@
 #include "rtw88xxa.h"
 #include "rtw8821a.h"
 #include "rtw8821a_table.h"
+#include "rx.h"
 #include "tx.h"
=20
 static void rtw8821a_power_off(struct rtw_dev *rtwdev)
@@ -863,6 +864,7 @@ static const struct rtw_chip_ops rtw8821a_ops =3D {
 	.phy_set_param		=3D NULL,
 	.read_efuse		=3D rtw88xxa_read_efuse,
 	.query_phy_status	=3D rtw8821a_query_phy_status,
+	.query_rx_desc		=3D =
rtw_rx_query_rx_desc_common,
 	.set_channel		=3D rtw88xxa_set_channel,
 	.mac_init		=3D NULL,
 	.mac_postinit		=3D NULL,
diff --git =
a/drivers/net/wireless/realtek/rtw88/rtw8821c.c b/drivers/net/wireless/real=
tek/rtw88/rtw8821c.c
index 83ac6b73..9be9ee78 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821c.c
@@ -1663,6 +1663,7 @@ static const struct rtw_chip_ops rtw8821c_ops =3D {
 	.phy_set_param		=3D rtw8821c_phy_set_param,
 	.read_efuse		=3D =
rtw8821c_read_efuse,
 	.query_phy_status	=3D query_phy_status,
+	.query_rx_desc		=3D rtw_rx_query_rx_desc_common,
 	.set_channel		=3D =
rtw8821c_set_channel,
 	.mac_init		=3D rtw8821c_mac_init,
 	.mac_postinit		=3D NULL,
diff --git a/drivers/net/wireless/realtek/rtw88/=
rtw8822b.c b/drivers/net/wireless/realtek/rtw88/rtw8822b.c
index cb05891c..516239a5 100644
--- a/drivers/net/wireless/realtek/rtw88/rt=
w8822b.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822b.c
@@ -2162,6 +2162,7 @@ static const struct rtw_chip_ops rtw8822b_ops =3D {
 	.phy_set_param		=3D rtw8822b_phy_set_param,
 	.read_efuse		=3D =
rtw8822b_read_efuse,
 	.query_phy_status	=3D query_phy_status,
+	.query_rx_desc		=3D rtw_rx_query_rx_desc_common,
 	.set_channel		=3D =
rtw8822b_set_channel,
 	.mac_init		=3D rtw8822b_mac_init,
 	.mac_postinit		=3D NULL,
diff --git a/drivers/net/wireless/realtek/rtw88/=
rtw8822c.c b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
index 830dea81..47ae9318 100644
--- a/drivers/net/wireless/realtek/rtw88/rt=
w8822c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
@@ -4968,6 +4968,7 @@ static const struct rtw_chip_ops rtw8822c_ops =3D {
 	.phy_set_param		=3D rtw8822c_phy_set_param,
 	.read_efuse		=3D =
rtw8822c_read_efuse,
 	.query_phy_status	=3D query_phy_status,
+	.query_rx_desc		=3D rtw_rx_query_rx_desc_common,
 	.set_channel		=3D =
rtw8822c_set_channel,
 	.mac_init		=3D rtw8822c_mac_init,
 	.mac_postinit		=3D NULL,
diff --git a/drivers/net/wireless/realtek/rtw88/=
rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index fde21c84..aa24b57c =
100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -264,39 +264,50 @@ static =
void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 	}
 }
=20
-int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
-			 struct rtw_rx_pkt_stat *pkt_stat,
-			 struct ieee80211_rx_status =
*rx_status)
+void rtw_rx_query_rx_desc_common(struct rtw_dev *rtwdev, void =
*rx_desc8,
+				 struct rtw_rx_pkt_stat *pkt_stat)
 {
-	u32 desc_sz =3D rtwdev->chip->rx_pkt_desc_sz;
 	struct rtw_rx_desc =
*rx_desc =3D rx_desc8;
-	struct ieee80211_hdr *hdr;
 	u32 enc_type, swdec;
-	void *phy_status;
-
-	memset(pkt_stat, 0, sizeof(*pkt_stat));
=20
 	pkt_stat->pkt_len =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_PKT_LEN);
 	pkt_stat->crc_err =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_CRC32);
-	pkt_stat->icv_err =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_ICV_ERR);
+	pkt_stat->icv_err =3D le32_get_bits(rx_desc->w0,
+					  =
RTW_RX_DESC_W0_ICV_ERR);
 	pkt_stat->drv_info_sz =3D =
le32_get_bits(rx_desc->w0,
 					      RTW_RX_DESC_W0_DRV_INFO_SIZE);
 	enc_type =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_ENC_TYPE);
 	pkt_stat->shift =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_SHIFT);
-	pkt_stat->phy_status =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_PHYST);
+	pkt_stat->phy_status =3D le32_get_bits(rx_desc->w0=
,
+					     RTW_RX_DESC_W0_PHYST);
 	swdec =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_SWDEC);
 	pkt_stat->decrypted =3D !swdec && enc_type !=3D =
RX_DESC_ENC_NONE;
=20
 	pkt_stat->cam_id =3D le32_get_bits(rx_desc->w1, =
RTW_RX_DESC_W1_MACID);
=20
 	pkt_stat->is_c2h =3D le32_get_bits(rx_desc->w2=
, RTW_RX_DESC_W2_C2H);
-	pkt_stat->ppdu_cnt =3D le32_get_bits(rx_desc->w2, =
RTW_RX_DESC_W2_PPDU_CNT);
+	pkt_stat->ppdu_cnt =3D le32_get_bits(rx_desc->w=
2,
+					   RTW_RX_DESC_W2_PPDU_CNT);
=20
 	pkt_stat->rate =3D =
le32_get_bits(rx_desc->w3, RTW_RX_DESC_W3_RX_RATE);
=20
 	pkt_stat->bw =3D le32_get_bits(rx_desc->w4, RTW_RX_DESC_W4_BW);
=20
 	pkt_stat->tsf_low =3D le32_get_bits(rx_desc->w5, RTW_RX_DESC_W5_TSFL);
+}
+EXPORT_SYMBOL(rtw_rx_query_rx_desc_common);
+
+int =
rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
+			 struct rtw_rx_pkt_stat *pkt_stat,
+			 struct ieee80211_rx_status =
*rx_status)
+{
+	u32 desc_sz =3D rtwdev->chip->rx_pkt_desc_sz;
+	struct ieee80211_hdr *hdr;
+	void *phy_status;
+
+	memset(pkt_stat, 0, =
sizeof(*pkt_stat));
+
+	rtwdev->chip->ops->query_rx_desc(rtwdev, rx_desc8, =
pkt_stat);
=20
 	if (unlikely(pkt_stat->rate >=3D DESC_RATE_MAX))
 		return -EINVAL;
diff --git a/drivers/net/wireless/realtek/rtw88/rx.h =
b/drivers/net/wireless/realtek/rtw88/rx.h
index 74359f64..36207db1 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.h
+++ b/drivers/net/wireless/re=
altek/rtw88/rx.h
@@ -45,6 +45,8 @@ struct rtw_rx_desc {
=20
 void rtw_rx_stats(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 		  struct sk_buff *skb);
+void rtw_rx_query_rx_desc_common(struct rtw_dev=
 *rtwdev, void *rx_desc8,
+				 struct rtw_rx_pkt_stat *pkt_stat);
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 			 struct rtw_rx_pkt_stat *pkt_stat,
 			 struct ieee80211_rx_status =
*rx_status);
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c =
b/drivers/net/wireless/realtek/rtw88/sdio.c
index 82d7de41..7e83abd8 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ =
b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1389,7 +1389,12 @@ static =
void rtw_sdio_rx_skb(struct rtw_dev *rtwdev, struct sk_buff *skb,
 {
 	if (pkt_stat->is_c2h) {
 		skb_put(skb, pkt_stat->pkt_len + pkt_offset);
-		rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, skb);
+		if (rtwdev->chip->ops->rx_rpt_handle)
+			rtwdev->chip->ops->rx_rpt_hand=
le(rtwdev, skb,
+							 pkt_offset,
+							 pkt_stat->rpt_sel);
+		else
+			rtw_fw_c2h_cmd_rx_irqsafe(rtwdev, pkt_offset, skb);
 		return;
 	}
=20
diff --git a/drivers/net/wireless/realtek/rtw88/tx.c =
b/drivers/net/wireless/realtek/rtw88/tx.c
index b2d80053..58f057ac 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.c
+++ b/drivers/net/wireless/re=
altek/rtw88/tx.c
@@ -40,6 +40,11 @@ void rtw_tx_fill_tx_desc(struct rtw_dev=
 *rtwdev,
 	struct rtw_tx_desc *tx_desc =3D (struct rtw_tx_desc =
*)skb->data;
 	bool more_data =3D false;
=20
+	if (rtwdev->chip->ops->fill_=
txdesc) {
+		rtwdev->chip->ops->fill_txdesc(rtwdev, pkt_info, skb);
+		return;
+	}
+
 	if (pkt_info->qsel =3D=3D TX_DESC_QSEL_HIGH)
 		more_data =3D true;
=20
@@ -249,15 +254,31 @@ static void =
rtw_tx_report_tx_status(struct rtw_dev *rtwdev,
 	ieee80211_tx_status_irqsa=
fe(rtwdev->hw, skb);
 }
=20
-void rtw_tx_report_handle(struct rtw_dev =
*rtwdev, struct sk_buff *skb, int src)
+void rtw_tx_report_ack(struct =
rtw_dev *rtwdev, u8 sn, bool acked)
 {
 	struct rtw_tx_report *tx_report =
=3D &rtwdev->tx_report;
-	struct rtw_c2h_cmd *c2h;
 	struct sk_buff *cur, =
*tmp;
 	unsigned long flags;
-	u8 sn, st;
 	u8 *n;
=20
+	spin_lock_irqsave(&tx_report->q_lock, flags);
+	skb_queue_walk_safe(&tx_r=
eport->queue, cur, tmp) {
+		n =3D (u8 *)IEEE80211_SKB_CB(cur)->status.=
status_driver_data;
+		if (*n =3D=3D sn) {
+			__skb_unlink(cur, =
&tx_report->queue);
+			rtw_tx_report_tx_status(rtwdev, cur, acked);
+			break;
+		}
+	}
+	spin_unlock_irqrestore(&tx_report->q_lock, flags);
+}
+EXPORT_SYMBOL(rtw_tx_report_ack);
+
+void rtw_tx_report_handle(struct =
rtw_dev *rtwdev, struct sk_buff *skb, int src)
+{
+	struct rtw_c2h_cmd =
*c2h;
+	u8 sn, st;
+
 	c2h =3D get_c2h_from_skb(skb);
=20
 	if (src =3D=3D C2H_CCX_TX_RPT) {
@@ -268,16 +289,7 @@ void =
rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int src)
 		st =3D GET_CCX_REPORT_STATUS_V1(c2h->payload);
 	}
=20
-	spin_lock_irqsave(&tx_report->q_lock, flags);
-	skb_queue_walk_safe(&tx_r=
eport->queue, cur, tmp) {
-		n =3D (u8 *)IEEE80211_SKB_CB(cur)->status.=
status_driver_data;
-		if (*n =3D=3D sn) {
-			__skb_unlink(cur, =
&tx_report->queue);
-			rtw_tx_report_tx_status(rtwdev, cur, st =3D=3D 0);
-			break;
-		}
-	}
-	spin_unlock_irqrestore(&tx_report->q_lock, flags);
+	rtw_tx_report_ack(rtwdev, sn, st =3D=3D 0);
 }
=20
 static u8 rtw_get_mgmt_rate(struct rtw_dev *rtwdev, struct sk_buff *skb,
diff --git a/drivers/net/wireless/realtek/rtw88/tx.h =
b/drivers/net/wireless/realtek/rtw88/tx.h
index f5f14d26..8ebf046e 100644
--- a/drivers/net/wireless/realtek/rtw88/tx.h
+++ b/drivers/net/wireless/re=
altek/rtw88/tx.h
@@ -103,6 +103,7 @@ void rtw_tx_fill_tx_desc(struct =
rtw_dev *rtwdev,
 			 struct rtw_tx_pkt_info *pkt_info, struct sk_buff =
*skb);
 void rtw_tx_report_purge(struct rtw_dev *rtwdev);
 void rtw_tx_report_enqueue(struct rtw_dev *rtwdev, struct sk_buff *skb, u8=
 sn);
+void rtw_tx_report_ack(struct rtw_dev *rtwdev, u8 sn, bool acked);
 void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int=
 src);
 void rtw_tx_rsvd_page_pkt_info_update(struct rtw_dev *rtwdev,
 				      struct rtw_tx_pkt_info *pkt_info,
--=20
2.56.1


