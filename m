Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820555;
	b=O07hdVr3ftJZc3vnCgrL5Ley1ve0Ix40JghifKEbqAC7sbB8jRO4r0QWiJoAHuljaQO3
	 9/djFssQtJpnJE7pkGUYDB3GzKtQ0wYyeQZfEdvMmHHPUakGY+VCb4wKJDlCJKrvxJI/Z
	 tDq4WVc++unaQhvDmis+7YnKs6MgjNKAwBBCa8/G24nifner6YQyGI9CGdmjsyU/LDyY4
	 EoAOfwrsIDCazf7sQuGctqVe7siBXKn95HX7MPt28lS1+MtAMLBHh2VQaqyq8ouphlvdd
	 z66wCe6fKEXbNEptF0Some+3Mw4OUCK30DidHMqJ6GqHPXl5s6RK9o1sfDqo82HjwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820555;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=M5vwPNwCtI0bdtCZx2Fac4tQw1teOAvw/tCiGVd9suY=;
	b=JoiLOAS7Qq9K6WHQvOSBoOTIGzgS6td1451KGPSAZAo4QNS7hbO3xmfwIv3Qb7Va613a
	 M28fZ4x6Gu4dgZY+wSwaXmT7ZUqdpHGOpgnp0gnj+6kEYhwptXmjre0jOEmbGC3GX31Fy
	 D7NJU4tJRFAxK3/oZk006nWGLzIrGzz4Ai35yQ4hEGyRMJ29PyJBSQMjLFTQzjYiTjk1A
	 JyhFkx7Mk7LbnyKwxuqQyDvd8gC+qZYHbk1oOkwwRUSTNkyAkM+ngQtpz5okirDipg6hr
	 9yRuzXnErrvlt+EGgRYB/epDwWSpaH0S/13gymR9nBC/dPoyzpZS5mBiUxHOlMXJ9sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=QKoVftiA;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=KWYcF7V2;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E22606A33F
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E22606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=QKoVftiA;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=KWYcF7V2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820553;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=7UxfV0G1BOJfNThIiqiu5RIIZ1EM/n85PBzO3+FvPXU=;
	b=QKoVftiAReq16NeqGwSPjJzBLVmtApYHXW6FlJ/xZPVi60ivNHSdLrnhe00FhUCJ
	fv0V7ldN1h3GCM6ViNWeRI+w3BYBw8iWD1Kz3/47fJjqpFH20W6q7jBCxo1pEt/SvIa
	9UpLtgRrj0Uj8n2svcIZpLp2cjfTjy/Z7se0y377VAArTinT4zP/xnRur11KrchR37F
	0nTd/qQwJiUojQxqNlgdA6rwqiTpJVpbU048ZZv9SqaQSyfr+xgaXJstZu1umf+vH/a
	uez5+IdwD6/pKAdasXq79r+aptKvCEeSjBRZY1MZCxC0ZOeveSNWqbcKkPeLqKZSvrR
	skyXNGwb8g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820553;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=7UxfV0G1BOJfNThIiqiu5RIIZ1EM/n85PBzO3+FvPXU=;
	b=KWYcF7V2xIiY589Uv/vIddK82TkwMM12VpKbj3aCyozbfJ/VTLYkRUXiDisuJ8/2
	eM1g81WivpJ6O5uulaqvImgtCxSCMRY3N9UjXmxK8MXdGp+rgNgKK0bJYPIN2tpOprE
	lFLPR5FctvGaR4ykEhvowlxM3vfpStiaz3uBWwTo=
Message-ID: <010001a25ad9cfea-31947d6f-1a83-4aab-b556-c8ee5fbd2f3a-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v2 06/10] wifi: rtw88: allow chip-specific TX/RX
 descriptors and report handling
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 12:49:13 +0000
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
X-SES-Outgoing: 2026.12.09-24.110.104.197

Add fill_txdesc, query_rx_desc, and rx_rpt_handle callbacks to
struct rtw_chip_ops and rpt_sel to struct rtw_rx_pkt_stat for legacy
chips that use different TX/RX descriptor layouts or report selection
modes.

Also record the full padded TX descriptor offset in =
rtw_sdio_tx_data so
rtw_sdio_indicate_tx_status() pulls any SDIO alignment =
padding before
handing the frame back to mac80211, and invoke
rtw_sdio_indicate_tx_status() before releasing the MMC host so TX
report enqueueing cannot race with an incoming TX report interrupt.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/main.h |  12 +++
 drivers/net/wireless/realtek/rtw88/rx.c   |  55 ++++++-----
 drivers/net/wireless/realtek/rtw88/sdio.c | 110 ++++++++++++----------
 drivers/net/wireless/realtek/rtw88/sdio.h |   1 +
 =
drivers/net/wireless/realtek/rtw88/tx.c   |  38 +++++---
 drivers/net/wireless/realtek/rtw88/tx.h   |   1 +
 6 files changed, 132 =
insertions(+), 85 deletions(-)

diff --git a/drivers/net/wireless/realtek/r=
tw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index aada0989..b0bc59b6 100644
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
@@ -917,6 +918,17 @@ struct rtw_chip_ops {
 				 u8 rx_path, bool is_tx2_path);
 	void (*led_set)(struct led_classdev =
*led, enum led_brightness brightness);
 	/* for USB/SDIO only */
+	void (*fill_txdesc)(struct rtw_dev *rtwdev,
+			    struct =
rtw_tx_pkt_info *pkt_info,
+			    struct sk_buff *skb);
+	void (*query_rx_desc)(struct rtw_dev *rtwdev, void *rx_desc8,
+			      struct rtw_rx_pkt_stat *pkt_stat);
+	/*
+	 * Called with MMC host=
 claimed when handling chip-specific RX/TX
+	 * reports instead of standard=
 C2H; always consumes @skb.
+	 */
+	void (*rx_rpt_handle)(struct rtw_dev =
*rtwdev, struct sk_buff *skb,
+			      u32 pkt_offset, u8 rpt_sel);
 	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
 				     u8 *txdesc);
diff --git a/drivers/net/wireless/realtek/rtw88/rx.c =
b/drivers/net/wireless/realtek/rtw88/rx.c
index fde21c84..652964f5 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/re=
altek/rtw88/rx.c
@@ -276,27 +276,40 @@ int rtw_rx_query_rx_desc(struct =
rtw_dev *rtwdev, void *rx_desc8,
=20
 	memset(pkt_stat, 0, =
sizeof(*pkt_stat));
=20
-	pkt_stat->pkt_len =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_PKT_LEN);
-	pkt_stat->crc_err =3D le32_get_bits(rx_desc->w0,=
 RTW_RX_DESC_W0_CRC32);
-	pkt_stat->icv_err =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_ICV_ERR);
-	pkt_stat->drv_info_sz =3D =
le32_get_bits(rx_desc->w0,
-					      RTW_RX_DESC_W0_DRV_INFO_SIZE);
-	enc_type =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_ENC_TYPE);
-	pkt_stat->shift =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_SHIFT);
-	pkt_stat->phy_status =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_PHYST);
-	swdec =3D le32_get_bits(rx_desc->w0, =
RTW_RX_DESC_W0_SWDEC);
-	pkt_stat->decrypted =3D !swdec && enc_type !=3D =
RX_DESC_ENC_NONE;
-
-	pkt_stat->cam_id =3D le32_get_bits(rx_desc->w1, =
RTW_RX_DESC_W1_MACID);
-
-	pkt_stat->is_c2h =3D le32_get_bits(rx_desc->w2, =
RTW_RX_DESC_W2_C2H);
-	pkt_stat->ppdu_cnt =3D le32_get_bits(rx_desc->w2, =
RTW_RX_DESC_W2_PPDU_CNT);
-
-	pkt_stat->rate =3D le32_get_bits(rx_desc->w3,=
 RTW_RX_DESC_W3_RX_RATE);
-
-	pkt_stat->bw =3D le32_get_bits(rx_desc->w4, =
RTW_RX_DESC_W4_BW);
-
-	pkt_stat->tsf_low =3D le32_get_bits(rx_desc->w5, =
RTW_RX_DESC_W5_TSFL);
+	if (rtwdev->chip->ops->query_rx_desc) {
+		rtwdev->chip->ops->query_rx_desc(rtwdev, rx_desc8, pkt_stat);
+	} else {
+		pkt_stat->pkt_len =3D le32_get_bits(rx_desc->w0,
+						  RTW_RX_DESC_W0_PKT_LEN);
+		pkt_stat->crc_err =3D =
le32_get_bits(rx_desc->w0,
+						  RTW_RX_DESC_W0_CRC32);
+		pkt_stat->icv_err =3D le32_get_bits(rx_desc->w0,
+						  RTW_RX_DESC_W0_ICV_ERR);
+		pkt_stat->drv_info_sz =3D =
le32_get_bits(rx_desc->w0,
+						      RTW_RX_DESC_W0_DRV_INFO_SIZE);
+		enc_type =3D le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_ENC_TYPE);
+		pkt_stat->shift =3D le32_get_bits(rx_desc->w0,
+						=
RTW_RX_DESC_W0_SHIFT);
+		pkt_stat->phy_status =3D le32_get_bits(rx_desc->w=
0,
+						     RTW_RX_DESC_W0_PHYST);
+		swdec =3D le32_get_bits(rx_desc->w=
0, RTW_RX_DESC_W0_SWDEC);
+		pkt_stat->decrypted =3D !swdec && enc_type !=
=3D RX_DESC_ENC_NONE;
+
+		pkt_stat->cam_id =3D le32_get_bits(rx_desc->w1,
+						 RTW_RX_DESC_W1_MACID);
+
+		pkt_stat->is_c2h =3D =
le32_get_bits(rx_desc->w2, RTW_RX_DESC_W2_C2H);
+		pkt_stat->ppdu_cnt =3D =
le32_get_bits(rx_desc->w2,
+						   RTW_RX_DESC_W2_PPDU_CNT);
+
+		pkt_stat->rate =3D le32_get_bits(rx_desc->w3,
+					       =
RTW_RX_DESC_W3_RX_RATE);
+
+		pkt_stat->bw =3D le32_get_bits(rx_desc->w4, =
RTW_RX_DESC_W4_BW);
+
+		pkt_stat->tsf_low =3D le32_get_bits(rx_desc->w5,
+						  RTW_RX_DESC_W5_TSFL);
+	}
=20
 	if (unlikely(pkt_stat->rate >=3D =
DESC_RATE_MAX))
 		return -EINVAL;
diff --git a/drivers/net/wireless/realte=
k/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 82d7de41..4c92fd35 100644
--- a/drivers/net/wireless/realtek/rtw88/sd=
io.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -822,9 +822,44 @@ static void rtw_sdio_8723bs_consume_txpg(struct =
rtw_dev *rtwdev, u8 queue,
 		atomic_set(&rtwsdio->free_pg_pub, 0);
 }
=20
+static struct rtw_sdio_tx_data *rtw_sdio_get_tx_data(struct sk_buff *skb)
+{
+	struct ieee80211_tx_info *info =3D IEEE80211_SKB_CB(skb);
+
+	BUILD_BUG_ON(sizeof(struct rtw_sdio_tx_data) >
+		     =
sizeof(info->status.status_driver_data));
+
+	return (struct =
rtw_sdio_tx_data *)info->status.status_driver_data;
+}
+
+static void rtw_sdio_indicate_tx_status(struct rtw_dev *rtwdev,
+					struct sk_buff *skb)
+{
+	struct rtw_sdio_tx_data *tx_data =3D =
rtw_sdio_get_tx_data(skb);
+	struct ieee80211_tx_info *info =3D =
IEEE80211_SKB_CB(skb);
+	struct ieee80211_hw *hw =3D rtwdev->hw;
+
+	skb_pull(skb, tx_data->offset);
+
+	/* enqueue to wait for tx report */
+	if (info->flags & IEEE80211_TX_CTL_REQ_TX_STATUS) {
+		rtw_tx_report_enqueue(rtwdev, skb, tx_data->sn);
+		return;
+	}
+
+	/* always ACK for others, then they won't be marked as drop */
+	ieee80211_tx_info_clear_status(info);
+	if (info->flags & =
IEEE80211_TX_CTL_NO_ACK)
+		info->flags |=3D IEEE80211_TX_STAT_NOACK_TRANSM=
ITTED;
+	else
+		info->flags |=3D IEEE80211_TX_STAT_ACK;
+
+	ieee80211_tx_status_irqsafe(hw, skb);
+}
+
 static int =
rtw_sdio_write_to_port(struct rtw_dev *rtwdev, struct sk_buff *skb,
 				  enum rtw_tx_queue_type queue, u32 txaddr,
-				  size_t write_size)
+				  size_t write_size, bool indicate_tx)
 {
 	struct rtw_sdio *rtwsdio =
=3D (struct rtw_sdio *)rtwdev->priv;
 	bool bus_claim;
@@ -841,6 +876,8 @@ static int rtw_sdio_write_to_port(struct rtw_dev =
*rtwdev, struct sk_buff *skb,
=20
 	ret =3D sdio_memcpy_toio(rtwsdio->sdio_=
func, txaddr, skb->data,
 			       write_size);
+	if (!ret && indicate_tx)
+		rtw_sdio_indicate_tx_status(rtwdev, skb);
=20
 	if (bus_claim)
 		sdio_release_host(rtwsdio->sdio_func);
@@ -856,7 +893,7 @@ static int =
rtw_sdio_write_to_port(struct rtw_dev *rtwdev, struct sk_buff *skb,
 static int rtw_sdio_write_port_8723bs(struct rtw_dev *rtwdev,
 				      struct sk_buff *skb,
 				      enum rtw_tx_queue_type queue, =
u32 txaddr,
-				      size_t write_size)
+				      size_t write_size, =
bool indicate_tx)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio =
*)rtwdev->priv;
 	unsigned int pages;
@@ -876,7 +913,8 @@ static int =
rtw_sdio_write_port_8723bs(struct rtw_dev *rtwdev,
 	if (ret)
 		return ret;
=20
-	ret =3D rtw_sdio_write_to_port(rtwdev, skb, queue, =
txaddr, write_size);
+	ret =3D rtw_sdio_write_to_port(rtwdev, skb, queue, =
txaddr, write_size,
+				     indicate_tx);
 	if (ret) {
 		/* nothing was queued, so hand the output queue entry back */
 		atomic_inc(&rtwsdio->tx_oqt_free);
@@ -892,7 +930,7 @@ static int =
rtw_sdio_write_port_8723bs(struct rtw_dev *rtwdev,
 static int =
rtw_sdio_write_port_generic(struct rtw_dev *rtwdev,
 				       struct sk_buff *skb,
 				       enum rtw_tx_queue_type queue, =
u32 txaddr,
-				       size_t write_size)
+				       size_t write_size, =
bool indicate_tx)
 {
 	int ret;
=20
@@ -900,11 +938,12 @@ static int =
rtw_sdio_write_port_generic(struct rtw_dev *rtwdev,
 	if (ret)
 		return ret;
=20
-	return rtw_sdio_write_to_port(rtwdev, skb, queue, =
txaddr, write_size);
+	return rtw_sdio_write_to_port(rtwdev, skb, queue, =
txaddr, write_size,
+				      indicate_tx);
 }
=20
 static int rtw_sdio_write_port(struct rtw_dev *rtwdev, struct sk_buff *skb=
,
-			       enum rtw_tx_queue_type queue)
+			       enum =
rtw_tx_queue_type queue, bool indicate_tx)
 {
 	struct rtw_sdio *rtwsdio =
=3D (struct rtw_sdio *)rtwdev->priv;
 	size_t write_size;
@@ -931,10 +970,10 @@ static int rtw_sdio_write_port(struct rtw_dev *rtwdev=
, struct sk_buff *skb,
=20
 	if (rtw_is_8723bs(rtwdev))
 		return rtw_sdio_write_port_8723bs(rtwdev, skb, queue, txaddr,
-						  write_size);
+						  write_size, indicate_tx);
=20
 	return rtw_sdio_write_port_generic(rtwdev, skb, queue, txaddr,
-					   write_size);
+					   write_size, indicate_tx);
 }
=20
 static void rtw_sdio_init(struct rtw_dev *rtwdev)
@@ -1215,16 +1254,6 @@ =
static void rtw_sdio_interface_cfg(struct rtw_dev *rtwdev)
 	rtw_write32(rtwdev, REG_SDIO_TX_CTRL, val);
 }
=20
-static struct rtw_sdio_tx_data *rtw_sdio_get_tx_data(struct sk_buff *skb)
-{
-	struct ieee80211_tx_info *info =3D IEEE80211_SKB_CB(skb);
-
-	BUILD_BUG_ON(sizeof(struct rtw_sdio_tx_data) >
-		     =
sizeof(info->status.status_driver_data));
-
-	return (struct =
rtw_sdio_tx_data *)info->status.status_driver_data;
-}
-
 static void rtw_sdio_tx_skb_prepare(struct rtw_dev *rtwdev,
 				    struct rtw_tx_pkt_info *pkt_info,
 				    struct sk_buff *skb,
@@ -1272,7 +1301,7 @@ static int rtw_sdio_write_data(struct rtw_dev *rtwdev=
,
=20
 	rtw_sdio_tx_skb_prepare(rtwdev, pkt_info, skb, queue);
=20
-	ret =3D rtw_sdio_write_port(rtwdev, skb, queue);
+	ret =3D =
rtw_sdio_write_port(rtwdev, skb, queue, false);
 	dev_kfree_skb_any(skb);
=20
 	return ret;
@@ -1367,6 +1396,7 @@ static int rtw_sdio_tx_write(struct=
 rtw_dev *rtwdev,
=20
 	tx_data =3D rtw_sdio_get_tx_data(skb);
 	tx_data->sn =3D pkt_info->sn;
+	tx_data->offset =3D pkt_info->offset;
=20
 	/* The TX worker may already have freed the skb, so do not touch it. */
 	skb_queue_tail(&rtwsdio->tx_queue[queue], skb);
@@ -1389,7 +1419,12 @@ =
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
@@ -1716,31 +1751,6 @@ static int rtw_sdio_request_irq(struct rtw_dev =
*rtwdev,
 	return 0;
 }
=20
-static void rtw_sdio_indicate_tx_status(struct=
 rtw_dev *rtwdev,
-					struct sk_buff *skb)
-{
-	struct rtw_sdio_tx_data =
*tx_data =3D rtw_sdio_get_tx_data(skb);
-	struct ieee80211_tx_info *info =
=3D IEEE80211_SKB_CB(skb);
-	struct ieee80211_hw *hw =3D rtwdev->hw;
-
-	skb_pull(skb, rtwdev->chip->tx_pkt_desc_sz);
-
-	/* enqueue to wait for =
tx report */
-	if (info->flags & IEEE80211_TX_CTL_REQ_TX_STATUS) {
-		rtw_tx_report_enqueue(rtwdev, skb, tx_data->sn);
-		return;
-	}
-
-	/* always ACK for others, then they won't be marked as drop */
-	ieee80211_tx_info_clear_status(info);
-	if (info->flags & =
IEEE80211_TX_CTL_NO_ACK)
-		info->flags |=3D IEEE80211_TX_STAT_NOACK_TRANSM=
ITTED;
-	else
-		info->flags |=3D IEEE80211_TX_STAT_ACK;
-
-	ieee80211_tx_status_irqsafe(hw, skb);
-}
-
 /*
  * Send one frame from =
@queue. Returns 0 when a frame was written, 1 when the
  * queue was empty and a negative errno when the write failed, in which =
case
@@ -1758,17 +1768,15 @@ static int rtw_sdio_process_tx_queue(struct =
rtw_dev *rtwdev,
 	if (!skb)
 		return 1;
=20
-	ret =3D =
rtw_sdio_write_port(rtwdev, skb, queue);
+	/* rtw_sdio_write_port() =
consumes the skb on success, so read this first */
+	q_map =3D =
skb_get_queue_mapping(skb);
+
+	ret =3D rtw_sdio_write_port(rtwdev, skb, =
queue, true);
 	if (ret) {
 		skb_queue_head(&rtwsdio->tx_queue[queue], =
skb);
 		return ret;
 	}
=20
-	/* rtw_sdio_indicate_tx_status() consumes =
the skb, so read this first */
-	q_map =3D skb_get_queue_mapping(skb);
-
-	rtw_sdio_indicate_tx_status(rtwdev, skb);
-
 	rtw_sdio_8723bs_wake_tx_que=
ue(rtwdev, queue, q_map);
=20
 	return 0;
diff --git =
a/drivers/net/wireless/realtek/rtw88/sdio.h b/drivers/net/wireless/realtek/=
rtw88/sdio.h
index 64266b54..4f2c1fd5 100644
--- a/drivers/net/wireless/rea=
ltek/rtw88/sdio.h
+++ b/drivers/net/wireless/realtek/rtw88/sdio.h
@@ -153,6 +153,7 @@ struct sdio_device_id;
=20
 struct rtw_sdio_tx_data {
 	u8 sn;
+	u8 offset;
 };
=20
 struct rtw_sdio_work_data {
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

