Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321571;
	b=tmuD1s5JgAnlJB2t+TPnnMMaK16tHgzHS67rvoh+bd9egolp+xxovzVfbTXuO3H2ojjd
	 ZFSi+fjjzJkcNCDV7ufb/NbopwUYqob5Cin+yS90X3HFs81u98fyBtxjvCftQ1xXlSxcq
	 STTnZNpo3XpHR9IFskxBUgc6L+YwVUVy2vzsHBE7DAloUnQz8MYP6eMSFv/mr2J7dR2SR
	 WYuWKKqHVQjiCi2HqdmjJMSGVWI6sxj/f1+LdNe3YvszXy+7Nknpu3PR4QoBJkl5ehsA3
	 RECIi55hAepQyOrWa9MN632uLw+WeuINmj4+hFgV+l/8byhaC2Lr13a4WXi3cBMkjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XfaOkzwUxdPUYgunJnqwDV+YCrti7RYXtIiVcFaMK6I=;
	b=Kq12cBlo1ik6Sa1k1qZcJXweNeQLcVjX3fANePvetC4Gw2U/lbUCtZZv2mYYSwPYYox2
	 u8c0r+pUnzflKK8+Pw8Kux/pb6Jnc9vC6NzAs0G/F2LMx+NMRYxKLPDX9wpnm3grwffBM
	 rejpG1E8A8tH2B7XL8+/Vtgn5+yvhkVle2gvfiK3bR6cNjciQX4l0MhAFZi7cDHJa5GhJ
	 agon8EcJPVtR8bFq2jG0M43qBLbSDPcYnty0PE1By0qCe8ejLMUnuOkbOplFR49ae5OQi
	 525IsTeD9xAX98mirG2X4DNouFBJjklc4GunN4Ewlo4+tVY7XCZ7NuTYq2m/il/HdkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4hzO1Vk;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE1E606A326
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE1E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4hzO1Vk
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so29648665e9.0
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321570; x=1798926370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfaOkzwUxdPUYgunJnqwDV+YCrti7RYXtIiVcFaMK6I=;
        b=O4hzO1Vk2TsFvTFZo5uOdvmbLH1mazJgWME9oAlNAfhNGSF8glAHFwa/fegwlTjWXj
         FnQ+hlM3JUrFEsq1cK0r5HaK2Zru9ce7KJceT09UpFu6o3R5jpzsc6xHAmSB6XqGqr9h
         irAGkk4v81q+ZAunaDtouf1VFthAsex35M1SilMDTXktRG9ofnYucC7qIzbl2Qw5zNoL
         45wvo9RB9oPoln5mZxoennZ5I9Oj1XT+RlMYXGJkYkZpd44e8EJNL6bUy/ttv7qxsH0l
         591HC4ujCMSlN3J9WqduHKloFSzAIBV5DwUi/43k06APyIDl8F2KxuzUlzRe/GjQQ3wD
         kANw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321570; x=1798926370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfaOkzwUxdPUYgunJnqwDV+YCrti7RYXtIiVcFaMK6I=;
        b=zs/2nwqwy6xdq5y3CCNYmnpuCtvGZvnsokM0QzLbHDLJ0QF9oVGk6mkiKGN1ql2Jq0
         rFz8asDF3UBCLS4gilCg/F0HWpT1o1NNt+xdwYCtp0PZ6YWBoJxSOdbfyC4sJv3rQxhq
         w29Osrvk0xqA6WA9d/03i67gvquU3lG89wLoy6JxDquKH2v2Ow7KpbGT/1jHupctN4v+
         HpeBiKYvUfMlu+CqLWrCK7QsCla2D7iFs6Js6DoI7D+f1rTcShcFO3NOzMPWgLpLIs62
         rqYFuQvDeF0ZAO7IZAljDPnZnO9aC0lmEJXtUAlLgRlx6sVDndKpHgMy1mpGYWWJhi6T
         oHNA==
X-Gm-Message-State: AB4q+uEA6ldDyicNliuy7/14PfjyCQmzFg7oDX3vcNNpnvVcaU164RA4
	rEe8o48+oZCqt8jNdpG6WPDCyFwob3y1889eU12CyE2j9yRMn6n8G2r5
X-Gm-Gg: AZFdTZcLpp1JnNJcoiGfurPAHItCUMYtAyuSPRirZuLO4EcO+w6BOe7C2ptG8gKT6IE
	aAhEKQWSoxBb75USATSxv9n+tY+daeMwPCWHDXMOi3rfZJCHvMKJi8HsnSuVPFrO8fIoGVn1v10
	3dHdFy1p821aQRcZgHOAVvYXC3B3mOUOWdbn7VMzGxW/HCzq3dnTRmid31i4ZugNsBQFKR5t/5c
	q2c3/yhpLdq4owdSKr27FSBsAwYl7MrSIEbYbLA8LMzr4KQdr2Jv+/vBsVp9nKNewUV+YZKsmMe
	eS24qnXo+nWLtgaUhobJEj7ZncP1N1zlQ1H3LAUWonXplb4OrUUDv9hND8mOKTEWDejfrEkZzO2
	SZAAHDG346jAkKM5/ifHiVn1QEZZQ/KR5IxZrhTXyTvdoLLg6Vgk4EB+qFPDH+iUzzipJHRS5an
	Iiztwi0kD1t5pEHtPMLeebowFFkpySMxFWUpYAHz5EAyjcJ5fMPqMpYkBVj19jMBxXgcIMMmMAI
	i6DOBl5ZCHHgJ/vYBunxIxsOUMdTFiMAxdgF47DSR8v2GBRffMqFIDvrJGhnfbzThXOLlKlFJYN
	nPFRemhvVM4WAs6e4yF565dV7q1ya+LaAKA8lHwnWXMZjPgToWa3hqyLKx/SlisDWIkhL4s6lLu
	BPWYl3Tdb+8IQRiIjQ1crxF/0zuk=
X-Received: by 2002:a05:600c:4e4b:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdcf8a0e7dmr246762505e9.16.1798321569693;
        Sat, 26 Dec 2026 13:46:09 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm416653465e9.1.2026.12.26.13.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:09 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 05/13] wifi: rtw88: sdio: fix TX padding offset and status ordering
Date: Sat, 26 Dec 2026 22:45:55 +0100
Message-ID: <20261226214603.244693-4-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Record the full padded TX descriptor offset in rtw_sdio_tx_data so
rtw_sdio_indicate_tx_status() pulls any SDIO alignment padding before
handing the frame back to mac80211.

Also invoke rtw_sdio_indicate_tx_status() before releasing the MMC host
so TX report enqueueing cannot race with an incoming TX report
interrupt.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/sdio.c | 108 ++++++++++++----------
 drivers/net/wireless/realtek/rtw88/sdio.h |   1 +
 2 files changed, 59 insertions(+), 50 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 82d7de41b172..3742afcebaa5 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -822,9 +822,49 @@ static void rtw_sdio_8723bs_consume_txpg(struct rtw_dev *rtwdev, u8 queue,
 		atomic_set(&rtwsdio->free_pg_pub, 0);
 }
 
+static struct rtw_sdio_tx_data *rtw_sdio_get_tx_data(struct sk_buff *skb)
+{
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+
+	BUILD_BUG_ON(sizeof(struct rtw_sdio_tx_data) >
+		     sizeof(info->status.status_driver_data));
+
+	return (struct rtw_sdio_tx_data *)info->status.status_driver_data;
+}
+
+static void rtw_sdio_indicate_tx_status(struct rtw_dev *rtwdev,
+					struct sk_buff *skb)
+{
+	struct rtw_sdio_tx_data *tx_data = rtw_sdio_get_tx_data(skb);
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+	struct ieee80211_hw *hw = rtwdev->hw;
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
+	if (info->flags & IEEE80211_TX_CTL_NO_ACK)
+		info->flags |= IEEE80211_TX_STAT_NOACK_TRANSMITTED;
+	else
+		info->flags |= IEEE80211_TX_STAT_ACK;
+
+	ieee80211_tx_status_irqsafe(hw, skb);
+}
+
+/*
+ * When indicate_tx is true and the SDIO write succeeds, ownership of skb
+ * transfers to rtw_sdio_indicate_tx_status(). In all other cases the caller
+ * retains ownership of skb.
+ */
 static int rtw_sdio_write_to_port(struct rtw_dev *rtwdev, struct sk_buff *skb,
 				  enum rtw_tx_queue_type queue, u32 txaddr,
-				  size_t write_size)
+				  size_t write_size, bool indicate_tx)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	bool bus_claim;
@@ -841,6 +881,8 @@ static int rtw_sdio_write_to_port(struct rtw_dev *rtwdev, struct sk_buff *skb,
 
 	ret = sdio_memcpy_toio(rtwsdio->sdio_func, txaddr, skb->data,
 			       write_size);
+	if (!ret && indicate_tx)
+		rtw_sdio_indicate_tx_status(rtwdev, skb);
 
 	if (bus_claim)
 		sdio_release_host(rtwsdio->sdio_func);
@@ -856,7 +898,7 @@ static int rtw_sdio_write_to_port(struct rtw_dev *rtwdev, struct sk_buff *skb,
 static int rtw_sdio_write_port_8723bs(struct rtw_dev *rtwdev,
 				      struct sk_buff *skb,
 				      enum rtw_tx_queue_type queue, u32 txaddr,
-				      size_t write_size)
+				      size_t write_size, bool indicate_tx)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	unsigned int pages;
@@ -876,7 +918,8 @@ static int rtw_sdio_write_port_8723bs(struct rtw_dev *rtwdev,
 	if (ret)
 		return ret;
 
-	ret = rtw_sdio_write_to_port(rtwdev, skb, queue, txaddr, write_size);
+	ret = rtw_sdio_write_to_port(rtwdev, skb, queue, txaddr, write_size,
+				     indicate_tx);
 	if (ret) {
 		/* nothing was queued, so hand the output queue entry back */
 		atomic_inc(&rtwsdio->tx_oqt_free);
@@ -892,7 +935,7 @@ static int rtw_sdio_write_port_8723bs(struct rtw_dev *rtwdev,
 static int rtw_sdio_write_port_generic(struct rtw_dev *rtwdev,
 				       struct sk_buff *skb,
 				       enum rtw_tx_queue_type queue, u32 txaddr,
-				       size_t write_size)
+				       size_t write_size, bool indicate_tx)
 {
 	int ret;
 
@@ -900,11 +943,12 @@ static int rtw_sdio_write_port_generic(struct rtw_dev *rtwdev,
 	if (ret)
 		return ret;
 
-	return rtw_sdio_write_to_port(rtwdev, skb, queue, txaddr, write_size);
+	return rtw_sdio_write_to_port(rtwdev, skb, queue, txaddr, write_size,
+				      indicate_tx);
 }
 
 static int rtw_sdio_write_port(struct rtw_dev *rtwdev, struct sk_buff *skb,
-			       enum rtw_tx_queue_type queue)
+			       enum rtw_tx_queue_type queue, bool indicate_tx)
 {
 	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
 	size_t write_size;
@@ -931,10 +975,10 @@ static int rtw_sdio_write_port(struct rtw_dev *rtwdev, struct sk_buff *skb,
 
 	if (rtw_is_8723bs(rtwdev))
 		return rtw_sdio_write_port_8723bs(rtwdev, skb, queue, txaddr,
-						  write_size);
+						  write_size, indicate_tx);
 
 	return rtw_sdio_write_port_generic(rtwdev, skb, queue, txaddr,
-					   write_size);
+					   write_size, indicate_tx);
 }
 
 static void rtw_sdio_init(struct rtw_dev *rtwdev)
@@ -1215,16 +1259,6 @@ static void rtw_sdio_interface_cfg(struct rtw_dev *rtwdev)
 	rtw_write32(rtwdev, REG_SDIO_TX_CTRL, val);
 }
 
-static struct rtw_sdio_tx_data *rtw_sdio_get_tx_data(struct sk_buff *skb)
-{
-	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
-
-	BUILD_BUG_ON(sizeof(struct rtw_sdio_tx_data) >
-		     sizeof(info->status.status_driver_data));
-
-	return (struct rtw_sdio_tx_data *)info->status.status_driver_data;
-}
-
 static void rtw_sdio_tx_skb_prepare(struct rtw_dev *rtwdev,
 				    struct rtw_tx_pkt_info *pkt_info,
 				    struct sk_buff *skb,
@@ -1272,7 +1306,7 @@ static int rtw_sdio_write_data(struct rtw_dev *rtwdev,
 
 	rtw_sdio_tx_skb_prepare(rtwdev, pkt_info, skb, queue);
 
-	ret = rtw_sdio_write_port(rtwdev, skb, queue);
+	ret = rtw_sdio_write_port(rtwdev, skb, queue, false);
 	dev_kfree_skb_any(skb);
 
 	return ret;
@@ -1367,6 +1401,7 @@ static int rtw_sdio_tx_write(struct rtw_dev *rtwdev,
 
 	tx_data = rtw_sdio_get_tx_data(skb);
 	tx_data->sn = pkt_info->sn;
+	tx_data->offset = pkt_info->offset;
 
 	/* The TX worker may already have freed the skb, so do not touch it. */
 	skb_queue_tail(&rtwsdio->tx_queue[queue], skb);
@@ -1716,31 +1751,6 @@ static int rtw_sdio_request_irq(struct rtw_dev *rtwdev,
 	return 0;
 }
 
-static void rtw_sdio_indicate_tx_status(struct rtw_dev *rtwdev,
-					struct sk_buff *skb)
-{
-	struct rtw_sdio_tx_data *tx_data = rtw_sdio_get_tx_data(skb);
-	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
-	struct ieee80211_hw *hw = rtwdev->hw;
-
-	skb_pull(skb, rtwdev->chip->tx_pkt_desc_sz);
-
-	/* enqueue to wait for tx report */
-	if (info->flags & IEEE80211_TX_CTL_REQ_TX_STATUS) {
-		rtw_tx_report_enqueue(rtwdev, skb, tx_data->sn);
-		return;
-	}
-
-	/* always ACK for others, then they won't be marked as drop */
-	ieee80211_tx_info_clear_status(info);
-	if (info->flags & IEEE80211_TX_CTL_NO_ACK)
-		info->flags |= IEEE80211_TX_STAT_NOACK_TRANSMITTED;
-	else
-		info->flags |= IEEE80211_TX_STAT_ACK;
-
-	ieee80211_tx_status_irqsafe(hw, skb);
-}
-
 /*
  * Send one frame from @queue. Returns 0 when a frame was written, 1 when the
  * queue was empty and a negative errno when the write failed, in which case
@@ -1758,17 +1768,15 @@ static int rtw_sdio_process_tx_queue(struct rtw_dev *rtwdev,
 	if (!skb)
 		return 1;
 
-	ret = rtw_sdio_write_port(rtwdev, skb, queue);
+	/* rtw_sdio_write_port() consumes the skb on success, so read this first */
+	q_map = skb_get_queue_mapping(skb);
+
+	ret = rtw_sdio_write_port(rtwdev, skb, queue, true);
 	if (ret) {
 		skb_queue_head(&rtwsdio->tx_queue[queue], skb);
 		return ret;
 	}
 
-	/* rtw_sdio_indicate_tx_status() consumes the skb, so read this first */
-	q_map = skb_get_queue_mapping(skb);
-
-	rtw_sdio_indicate_tx_status(rtwdev, skb);
-
 	rtw_sdio_8723bs_wake_tx_queue(rtwdev, queue, q_map);
 
 	return 0;
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.h b/drivers/net/wireless/realtek/rtw88/sdio.h
index 64266b54f595..4f2c1fd530d0 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.h
+++ b/drivers/net/wireless/realtek/rtw88/sdio.h
@@ -153,6 +153,7 @@ struct sdio_device_id;
 
 struct rtw_sdio_tx_data {
 	u8 sn;
+	u8 offset;
 };
 
 struct rtw_sdio_work_data {
-- 
2.56.1

