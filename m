Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762589;
	b=GKPBFfUnESGSp5P3uSMj6D/IvtKuzc2DQf31vA4UCNQ8zXEwL7dLE8PoMtMnT4twgnv9
	 1wRCSU9ZwhgMERzhMqs5H4vk7vuK/H4GDaKHGoB4KI3Jp3BRf3qHVrwRPYE8VjRbCk3/6
	 1ivOwjjcFNJhiTxxIp1fIr0Xc/m53S3SCEyub87nEsOSDRdBts5JtvtdES3yyO5c9FVzG
	 /O7S5WFlpUQD9QSoGzDvwUbrL7ZDtB5kjuVrfRQzohbKgvhKIGsfxAnN9zJB/PFSFPUW0
	 6R2grXwlw2N7uJvKBCllziGq1+bpVFkr48Xw+CB+MRhV0+vMBhG/dX6Fe+KDFkykPGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762589;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=x+7F8ZldA756+xeowp2l92Wq3cRskXlqdPV+L0atvq8=;
	b=q/ZOzNBdV5wKxAeOgGdwbIqf87GWUn7XGCKU0AC/m54zk3xHvKNURnIG1XHSvKnrvZHg
	 mhkvUP1g2lZxDVIozr3pi2GoYAFt4b33peJlLJ30LoCrnmnlWaDHlMxjaSxA+zWiFHVsP
	 5hR//WZSXhcFmZpnhwoadc9ONdtBIfLpSPmDk9XYGYhY/Ae7QVZzQxQKH934PtuS+3nvm
	 fsq/bl7p56dchbmVq/Q2qQnVLkXgmu1Ps7sypFAMLDQiEHyO7mHba0f0Ukys1lXH47Mm1
	 JC4Ed0hbKiuaMw7n+Z/Qww31ya+rHwe/kzJsx7kuj+4h+hzSTaVu98K7Edix3l6iB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Jj7G3Bwk;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=I0EkiJAi;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D7A60A2604
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 10:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D7A60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Jj7G3Bwk;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=I0EkiJAi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762588;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=eqzaxSl9dP2nNu8sHsHumCE46FBwiOAhetnc5768aDE=;
	b=Jj7G3BwkiLnpd6WxwHMKI3bJ/f/HraVnoVKcgcZ5geSHMvBX9WmgcpTbRuqOq+2O
	KU/ocj1jwetYjbipxPxsrVm/jF8VV54nmnDv5zauEcBCC/q3BzFGkeF7ABjAicUFHiZ
	tSoTdJhOx5bqyN0lxRvmHKdhyzDmOD2wkTGbYj3nNR1pBuBW/hVddX2tYUrmLMZKzyp
	tNVHher6ylxhyQprM3My1SMBVaBVPopSzxxFILxoTpZ/weIxU41fJxCRyAiBW+wqnyv
	I+cpGAV63XhgU+DzLzqJxIKSDwt3ZgU44NYw1VnUJgq6JvRwGDTH42s/BeZ49ZFXL94
	XCbRQKzx6A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762588;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=eqzaxSl9dP2nNu8sHsHumCE46FBwiOAhetnc5768aDE=;
	b=I0EkiJAiwlDFYvhjEeFWEtaKB+8YqnBmjwOeGeBCT+hUcKfS32VGgA8BkkxvxoRa
	4uNNN+EI3FG821lkWmfuqq5bKC76aS95S1y+Pxd6h1c+bJtabWDKA6ngpZf3FISeJNS
	wni7hebESau4b65SzTNqt0Z0S0W0QkenZ8hEV0A4=
Message-ID: <010001a293001db6-7953c60b-2545-4e52-b164-f19f05f8c1f9-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
References:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v5 05/11] wifi: rtw88: sdio: fix TX padding offset
 and status ordering
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 10:29:48 +0000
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

Record the full padded TX descriptor offset in rtw_sdio_tx_data so
rtw_sdio_indicate_tx_status() pulls any SDIO alignment padding before
handing the frame back to mac80211.

Also invoke rtw_sdio_indicate_tx_statu=
s() before releasing the MMC host
so TX report enqueueing cannot race with =
an incoming TX report
interrupt.

Signed-off-by: Alex Novak =
<neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/sdio.c | =
103 +++++++++++-----------
 drivers/net/wireless/realtek/rtw88/sdio.h |   1=
 +
 2 files changed, 54 insertions(+), 50 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c =
b/drivers/net/wireless/realtek/rtw88/sdio.c
index 82d7de41b172..=
288de1eb0a01 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -822,9 +822,44 @@ static=
 void rtw_sdio_8723bs_consume_txpg(struct rtw_dev *rtwdev, u8 queue,
 		atomic_set(&rtwsdio->free_pg_pub, 0);
 }
=20
+static struct =
rtw_sdio_tx_data *rtw_sdio_get_tx_data(struct sk_buff *skb)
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
@@ -1716,31 +1746,6 @@ =
static int rtw_sdio_request_irq(struct rtw_dev *rtwdev,
 	return 0;
 }
=20
-static void rtw_sdio_indicate_tx_status(struct rtw_dev *rtwdev,
-					struct sk_buff *skb)
-{
-	struct rtw_sdio_tx_data *tx_data =3D =
rtw_sdio_get_tx_data(skb);
-	struct ieee80211_tx_info *info =3D =
IEEE80211_SKB_CB(skb);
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
@@ -1758,17 +1763,15 @@ static int rtw_sdio_process_tx_queue(struct =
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
index 64266b54f595..4f2c1fd530d0 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.h
+++ =
b/drivers/net/wireless/realtek/rtw88/sdio.h
@@ -153,6 +153,7 @@ struct =
sdio_device_id;
=20
 struct rtw_sdio_tx_data {
 	u8 sn;
+	u8 offset;
 };
=20
 struct rtw_sdio_work_data {
--=20
2.56.1

