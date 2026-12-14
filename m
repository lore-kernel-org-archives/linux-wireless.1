Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245179;
	b=UHtZM2WVfdLqhE4VaAwkRu0SHHWij4ZmCWIGNu8G5uLEzc5T4YGj0NKZstvgYGdpXB6n
	 Nq0wV9/QorrLalZ7WAE8vHaHuO1SwTCvK1j/B8VqmZz0oMtrxDnObks7utBqud+83By3i
	 22Rb+ilrNNeYFXY56w4YiYZbj1AsZ+ONrkA732SGTWR7474hMML5UakMbPvdB3c7ZvcMN
	 QxNs1ujVQoS6fL1thbCSqLmSA2Mp3WmcsgmZw3i80wASg/+BsRmrx9GLx0+B8nqoSFy8f
	 OIkvUiKdfhLzaCiySUsjIsYfUBjl7EBFUKn64/Xt4yEYhAiiCpBBPy8okxy7NnAMNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245179;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=o15GqQ94AovJgbBM+/IehkdO0tNIjRBhqww40gDClLA=;
	b=WMxmEIy9SJHg+hGXcAlz18jngcWIDBMk76ZeSQjxzblA8Lx8qMuYyGzVcqKkjeRkekG8
	 6id53LfBTE4s5JKXNnx42paOTRJ+H73zPSZJfTuL4NeJEoiamU7+fczzu3iGgHTpED2qf
	 Agd4ETWAjokTVIs5oEouJt/+z4hHA++ilpAe3RupAAo2eeT0vTWGPP2cjbtSf8VSQS8rh
	 w5tvbnTr1BHvb4hisfBpVvPL8bbEsznhNi2LpJi4cfP5uZwQGUFD2jpJXYAjlvlVN3FAq
	 t8N+BTG7h29EgRfw8zvGB20Kmbeh2xVKP39k2RDPimbp/U4kxb3Kf67A2ZR13C6tBwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=GuNISiCS;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=qXb8USkR;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941A1606A6AD
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941A1606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=GuNISiCS;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=qXb8USkR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245177;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=dbjS1m0Q/7tKISrpdAJeElNIPoPxRw895FFovt7yBSI=;
	b=GuNISiCSmsv+JtEctnE4CVIengM97rK0Q7z6XUdL/EjXGpmFgca+82g32N4Be76F
	JkY2WIy/Q86zZVyqf1qpcJuUksAU7COCTGF1q+o310n0hCLNcZPUS6dqKCcxuuyR1eY
	VwfP1FA5aOS7y6rIaaBAdMZKBuwDhAc2F90AQJGZnqcXOo6ZBUirZU5VdAc0OAzHneE
	5d81XnEkPUdUU9a3GuWA+6KEk6LCVCJ3u35AEhjvA9AOkHK3BjhgD7O/wwMyqw0VF84
	Exk0olCsKUrqMn0BsRLf1oqOLJux/jNXS/UO81FUH2TsM1U5USkZvR3kaCRrRYdIzYn
	cbbUDW1xJg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245177;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=dbjS1m0Q/7tKISrpdAJeElNIPoPxRw895FFovt7yBSI=;
	b=qXb8USkRZAs+MlOOiuro71w53U+oSkNVHSgqD1rVstwOtgKAF5+ZOD8sq9HNoZUw
	+x/h+aIGniGA5xTAD04VzFsGGfQG9WTFVTKdBiSdg2l/umUXqpsficdiUznZTaW+KBp
	KgnNz8XsbBNNWzUKUUcTzexVcvmQuipLoyL5EtWY=
Message-ID: <010001a274290da4-c58590ef-0c70-439f-b466-5f07ad316d2a-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v3 07/11] wifi: rtw88: allow chip-specific TX/RX
 descriptors and report handling
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 10:46:17 +0000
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
X-SES-Outgoing: 2026.12.14-24.110.104.197

Add fill_txdesc, query_rx_desc, and rx_rpt_handle callbacks to
struct rtw_chip_ops and rpt_sel to struct rtw_rx_pkt_stat for legacy
chips that use different TX/RX descriptor layouts or report selection
modes.

Factor the standard RX descriptor decoding into
rtw_rx_query_rx_desc_common() so rtw_rx_query_rx_desc() keeps its
shared validation and indentation.

Signed-off-by: Alex Novak =
<neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/main.h | 12=
 +++++++
 drivers/net/wireless/realtek/rtw88/rx.c   | 27 ++++++++++------
 drivers/net/wireless/realtek/rtw88/sdio.c |  7 ++++-
 drivers/net/wireless/realtek/rtw88/tx.c   | 38 +++++++++++++++--------
 drivers/net/wireless/realtek/rtw88/tx.h   |  1 +
 5 files changed, 62 =
insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/realtek/r=
tw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 78913410..08849f73 100644
--- a/drivers/net/wireless/realtek/rtw88/ma=
in.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -657,6 +657,7 @@ struct rtw_rx_pkt_stat {
 	u8 mac_id;
 	u8 cam_id;
 	u8 ppdu_cnt;
+	u8 rpt_sel;
 	u32 tsf_low;
 	s8 rx_power[RTW_RF_PATH_MAX];
 	u8 rssi;
@@ -920,7 +921,18 @@ struct rtw_chip_ops {
 	void (*config_txrx_mode)(struct rtw_dev *rtwdev, u8 tx_path,
 				 u8 rx_path, bool is_tx2_path);
 	void (*led_set)(struct led_classdev =
*led, enum led_brightness brightness);
+	void (*fill_txdesc)(struct rtw_dev=
 *rtwdev,
+			    struct rtw_tx_pkt_info *pkt_info,
+			    struct sk_buff *skb);
+	void (*query_rx_desc)(struct rtw_dev =
*rtwdev, void *rx_desc8,
+			      struct rtw_rx_pkt_stat *pkt_stat);
 	/* for USB/SDIO only */
+	/*
+	 * Called with MMC host claimed when =
handling chip-specific RX/TX
+	 * reports instead of standard C2H; always =
consumes @skb.
+	 */
+	void (*rx_rpt_handle)(struct rtw_dev *rtwdev, struct=
 sk_buff *skb,
+			      u32 pkt_offset, u8 rpt_sel);
 	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
 				     u8 *txdesc);
diff --git a/drivers/net/wireless/realtek/rtw88/rx.c =
b/drivers/net/wireless/realtek/rtw88/rx.c
index fde21c84..e17827d6 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/re=
altek/rtw88/rx.c
@@ -264,17 +264,10 @@ static void rtw_rx_fill_rx_status(st=
ruct rtw_dev *rtwdev,
 	}
 }
=20
-int rtw_rx_query_rx_desc(struct rtw_dev =
*rtwdev, void *rx_desc8,
-			 struct rtw_rx_pkt_stat *pkt_stat,
-			 struct ieee80211_rx_status *rx_status)
+static void =
rtw_rx_query_rx_desc_common(struct rtw_rx_desc *rx_desc,
+					struct rtw_rx_pkt_stat *pkt_stat)
 {
-	u32 desc_sz =3D =
rtwdev->chip->rx_pkt_desc_sz;
-	struct rtw_rx_desc *rx_desc =3D rx_desc8;
-	struct ieee80211_hdr *hdr;
 	u32 enc_type, swdec;
-	void *phy_status;
-
-	memset(pkt_stat, 0, sizeof(*pkt_stat));
=20
 	pkt_stat->pkt_len =3D =
le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_PKT_LEN);
 	pkt_stat->crc_err =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_CRC32);
@@ -297,6 +290,22 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void =
*rx_desc8,
 	pkt_stat->bw =3D le32_get_bits(rx_desc->w4, =
RTW_RX_DESC_W4_BW);
=20
 	pkt_stat->tsf_low =3D le32_get_bits(rx_desc->w5, =
RTW_RX_DESC_W5_TSFL);
+}
+
+int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev=
, void *rx_desc8,
+			 struct rtw_rx_pkt_stat *pkt_stat,
+			 struct ieee80211_rx_status *rx_status)
+{
+	u32 desc_sz =3D =
rtwdev->chip->rx_pkt_desc_sz;
+	struct ieee80211_hdr *hdr;
+	void *phy_status;
+
+	memset(pkt_stat, 0, sizeof(*pkt_stat));
+
+	if (rtwdev->chip->ops->query_rx_desc)
+		rtwdev->chip->ops->query_rx_desc=
(rtwdev, rx_desc8, pkt_stat);
+	else
+		rtw_rx_query_rx_desc_common(rx_desc=
8, pkt_stat);
=20
 	if (unlikely(pkt_stat->rate >=3D DESC_RATE_MAX))
 		return -EINVAL;
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c =
b/drivers/net/wireless/realtek/rtw88/sdio.c
index 288de1eb..4c92fd35 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ =
b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1419,7 +1419,12 @@ static =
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

