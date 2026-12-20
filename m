Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762600;
	b=zeW84qfbsTgHgM0rnPQyyxdguVLvmW4FAipN8YIrJMH7T//8J8OCTLT5XbJu2dbCrgfI
	 Ob/KwNBLfHdAfe6LxAQdYo7rtNIQtXQa0PzP9TPJ8RN+4jJ1z6XmXxfftw0QxTQoc+OoM
	 AC0ieJskkLcUKrOOMTqjH4MUzVxCSEYpqQql8MLAbtulxWExuqlap+OrBzZUp5kRa5N0p
	 Lc8JK2qgemftA+YvtHKESVd78JqYFLAKoqKGi8B18lKW3FVTQhUSrEGb1Y/0sPWRa9ugq
	 g7URX1GUPzaTTgFZgrB7NYH7p9jdcNGEp/DOgWcFJlnT/C4b0EYMupko/TgHqxV+LEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762600;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=02qeGg06o6fSMXcnJZMy2vTKhQ0vaFyqz6NQorih18E=;
	b=o2afaobfCOPscwhpowwDDoAi7hTG0h8zbHwVKU7TfVDH81zWs2fYE875I7l9sxqzypKP
	 K7cZ/iKMVCfm1LAgP9DGjMDahOs/KVCOIPjtSxoGcr6KXEo+KZqT1JCB/DOTZ5Y+6EPon
	 Igmsw8SAQBg/UBr0jSAk0d4qjmdzMUu4q8AqtPXt3YpqoeKVb50ka8nW2CrpwH8Py0/dG
	 owASgC2ZA5KMUYt2lRvLPaXP8kLmvSLjrfbBdOm1vWiCPgTprYtH69EEEodha3ay0lmHn
	 EQYXZ4FP7hJMkE979z8qw/V/WJayG0y7ZbdYVI9yC4HI0+dt/oS4RjkI5B+soxfRA4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Eu4B75hq;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BfUkGRlm;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B631060A2630
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 10:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B631060A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Eu4B75hq;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BfUkGRlm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762595;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=CQn4jbbWfz1210JV5EoA3ixbfNgsKN+EKWi6RfYoRKQ=;
	b=Eu4B75hqReoEYhnlkfG1bbAiWxZOVl+LCDDM2kiSBo/6TIyi0OdBlSg6sQdO5Wkw
	bh5AyARHhVLFV/lbnIplWoVk2FwXQmRD67pBEdCold/BQ6YGRK7gXDOsE8s/zsdtZm9
	Mbb0/eZRVAENRz9Ht2lnfnZz1chR4E79alQ4sr+5HQ/EqNPvej3zjoYny/aMFFZ/YFD
	QzkuWq8qN682qlP6EXoBusQzi8IXHSyhSBPjr0UoInor02fBYpvV+SdwdNBM8VZ3GaQ
	7bc2LjRsCzo55K3jmhw2TOAwh9dWlfCRlSVdc74RgiQow+1D8kKXMFaJzp6tisNiaBf
	aVcY2iF1og==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762595;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=CQn4jbbWfz1210JV5EoA3ixbfNgsKN+EKWi6RfYoRKQ=;
	b=BfUkGRlmOyyVfHd6HsLrzxCaF2Rf0+7IvRmhc/Ybnm2A8UPhYVIpBcobGJjiBOYK
	OQEgz01eWgWZ9jAMfKx8y8nR0OXuSjRLJQ3kY9Nsxlf+/qR7l8F8gp0X34CCYYieIg+
	QJSRend5yyx0SgVqn4mvfm/ZGg31v4FNfyzDbrmA=
Message-ID: <010001a293003a3f-0c29db41-4c1f-4c8b-8aba-c9ea7ba545a6-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
References:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v5 07/11] wifi: rtw88: allow chip-specific TX/RX
 descriptors and report handling
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 10:29:55 +0000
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
X-SES-Outgoing: 2026.12.20-24.110.104.197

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
index 789134103460..08849f73088a 100644
--- a/drivers/net/wireless/realtek/=
rtw88/main.h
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
index fde21c840ac0..e17827d68fe5 =
100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -264,17 +264,10 @@ static =
void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 	}
 }
=20
-int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
-			 struct rtw_rx_pkt_stat *pkt_stat,
-			 struct ieee80211_rx_status =
*rx_status)
+static void rtw_rx_query_rx_desc_common(struct rtw_rx_desc =
*rx_desc,
+					struct rtw_rx_pkt_stat *pkt_stat)
 {
-	u32 desc_sz =3D rtwdev->chip->rx_pkt_desc_sz;
-	struct rtw_rx_desc =
*rx_desc =3D rx_desc8;
-	struct ieee80211_hdr *hdr;
 	u32 enc_type, swdec;
-	void *phy_status;
-
-	memset(pkt_stat, 0, sizeof(*pkt_stat));
=20
 	pkt_stat->pkt_len =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_PKT_LEN);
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
index 288de1eb0a01..=
4c92fd350eee 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1419,7 +1419,12 @@ =
static void rtw_sdio_rx_skb(struct rtw_dev *rtwdev, struct sk_buff *skb,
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
index b2d800535d0e..58f057acb52d =
100644
--- a/drivers/net/wireless/realtek/rtw88/tx.c
+++ b/drivers/net/wireless/realtek/rtw88/tx.c
@@ -40,6 +40,11 @@ void =
rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
 	struct rtw_tx_desc *tx_desc =
=3D (struct rtw_tx_desc *)skb->data;
 	bool more_data =3D false;
=20
+	if (rtwdev->chip->ops->fill_txdesc) {
+		rtwdev->chip->ops->fill_txdesc(r=
twdev, pkt_info, skb);
+		return;
+	}
+
 	if (pkt_info->qsel =3D=3D =
TX_DESC_QSEL_HIGH)
 		more_data =3D true;
=20
@@ -249,15 +254,31 @@ static =
void rtw_tx_report_tx_status(struct rtw_dev *rtwdev,
 	ieee80211_tx_status_irqsafe(rtwdev->hw, skb);
 }
=20
-void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct sk_buff *skb, int=
 src)
+void rtw_tx_report_ack(struct rtw_dev *rtwdev, u8 sn, bool acked)
 {
 	struct rtw_tx_report *tx_report =3D &rtwdev->tx_report;
-	struct rtw_c2h_cmd *c2h;
 	struct sk_buff *cur, *tmp;
 	unsigned long flags;
-	u8 sn, st;
 	u8 *n;
=20
+	spin_lock_irqsave(&tx_re=
port->q_lock, flags);
+	skb_queue_walk_safe(&tx_report->queue, cur, tmp) {
+		n =3D (u8 *)IEEE80211_SKB_CB(cur)->status.status_driver_data;
+		if (*n =3D=3D sn) {
+			__skb_unlink(cur, &tx_report->queue);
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
index f5f14d2610a7..8ebf046eb702 =
100644
--- a/drivers/net/wireless/realtek/rtw88/tx.h
+++ b/drivers/net/wireless/realtek/rtw88/tx.h
@@ -103,6 +103,7 @@ void =
rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
 			 struct rtw_tx_pkt_info =
*pkt_info, struct sk_buff *skb);
 void rtw_tx_report_purge(struct rtw_dev =
*rtwdev);
 void rtw_tx_report_enqueue(struct rtw_dev *rtwdev, struct =
sk_buff *skb, u8 sn);
+void rtw_tx_report_ack(struct rtw_dev *rtwdev, u8 sn=
, bool acked);
 void rtw_tx_report_handle(struct rtw_dev *rtwdev, struct =
sk_buff *skb, int src);
 void rtw_tx_rsvd_page_pkt_info_update(struct =
rtw_dev *rtwdev,
 				      struct rtw_tx_pkt_info *pkt_info,
--=20
2.56.1

