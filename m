Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668034;
	b=blefsVqe3nj4znYa9axH3APBWeyzA18pUA9R0p3qF+4H7viPUaikp3hzW/4ago1+eN5b
	 3WNSggJUihygpSnjwja/+cBMNUrwZW9ytw8JFHh96qfhkSxo8AcN1+B++vNeA1YeES2g0
	 KjBflemJDk1FEzBjDLDL/ilYLLpdCxR0QGxreqaY5FK87dL1x/Uw3ZGgoF8TB/7SE0Os5
	 teFR3+l//AL83v3tvN+1D9MpShvd/cdVcvqGVfSX/fkcaiUXcjzvJd23nM+ccmjkDqC1h
	 HOTe9x0/sOc/xixHEYL7aDgGR7DY9F81aYb9aEGlavz5xuYeqCdX6zmuCdFgZw/yy7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FqVyC5UYxCmNGdB7/tg6ExcYCIvjj1UcnsFVnOqiMOM=;
	b=YU0FYgdM4seO/2zhaFTZkBumpK/q9jACV3sz2iPopyBKER3mGpBOA+USeRs5COxZXSYH
	 CrGMATVEKwTX9SAlE1M2X1TOUwiOpQ2QooYls7jnCL0VK2oxWlekrPOdjsZSAhnpGAwQF
	 i815AJ77fPdeBzh4iFqFcSVD4SecVtrtRYpaTSHJYpVibOGuvcKipXrmZTHeeUn1P9uon
	 HAdQJPTg3i8le756D28Nm/YzVNkZ0jliGqpBYPIbhjzV+BtBNNFVQUz9uezRHys0dZAQS
	 s/4wyKX1PC8DAF1THT4yxOCy6F5HS1yxeUYErc+a/MByWJh/1uQhyTCpeNEUyklgtmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APxmCfDn;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A182606A6A0
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 22:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A182606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APxmCfDn
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so3645240f8f.2
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668032; x=1799272832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqVyC5UYxCmNGdB7/tg6ExcYCIvjj1UcnsFVnOqiMOM=;
        b=APxmCfDniRmFrkF5FRETpkFI6CF+Z6+EnM04wv7Xg6BlxJ1PBBDEP17TGALbpsQ+/j
         wnDTjBXXZQXZqGtO5NhEFeYe7bsWYpsLao6VhhL66os1ggXSr/N9fKR647mtO5wAefG/
         +J7oDmyMPh61Rsl5GVKQKB7dtPtS0f1x+vq/vBjkagZMySxbMWhJL+fIvO36rW2f5uO/
         d5dZPX54qbSB5uiTREwSRnpuB6SQi/fDLlaLUedef+MaAoIuhVpZuD1Xnw8GrA/f4WwO
         q8mJiFOrfwzypRBtJutsEZbcjCqLWM+d5PdB4NSHUs51pBBQfCOploDjT/XIMQEioMw1
         oCeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668032; x=1799272832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqVyC5UYxCmNGdB7/tg6ExcYCIvjj1UcnsFVnOqiMOM=;
        b=qz9MFg5ZHhmpuMZwwmYCcVG20OJVoZt0A0hfMLoK/e0DiUqjFeDoOX0l4EMxVlASqW
         leGloavpB6qupGgR6OADbkFnhH+ZXUp6QgoMxrdabHRPIblcaGLWoAQH5tnNuDMOyH2U
         mY5nPkjK++QHt+bOBezbhiCTmgW8/T7meEAgyx2oPkmaGDfsSC06jCxHNAuy8YSfVOrr
         9qKXLPkFuimmKYQQpMgcUHuMTaPKoEmnsNtkNgxR1jYXzfYrpV5i2n6+vTlzCKSDLq9u
         wgbzeYkxxJJUX6mxobrLK8HXpbDgCVHFRy+xi2NIe+jnMCsNdzRIp8wyA1XBNdbXu3xO
         Hc8w==
X-Forwarded-Encrypted: i=1; AL+hErGuyFCPAwB2xKryumTOAdjiaJsv60BzVvz0kJYq9zJ6wm/YV8kMRsSSnxrdrUeExGjNBwwmv+td0ICyI3R3VA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXiR+TdpRP751jtueOen7tvOwMqNMO6l3tut+R3aFwothxvZvv
	u9LtdVDV8sSZs5JVLbSZ5iOQ2a/TdTznxulSdTRchcU17W5WTegAR60d
X-Gm-Gg: AZFdTZcTynbK8WY/kxeo6/bNz1aX6nnD3dp3cDeLVchaai/1MxddpXbsYoF55/ERBZE
	XdDG2qsiXZs4L+rkEd2hEvgcQ33FRx3JDItNujPlK7jQjJ5TYKvSc3UGcWcX7uLqtWtd0aUS/tz
	/++vGZ30QyYI2xhqud+wXNRKpHJbIue5YFlsB8eM76UoqwnCAOythPdXnrbYy9Q52eydRt8YPpS
	jTetIWokJF8zeHwgmCc7apGYU0el0XjNLflyyWPk9izLiEdowMmAnH83711+6PBgnS1EcVP5Vg7
	AVZsdFm7DbTCaQfEzJ+lHR4ZSQFAoQbyVvlbgynPBk+pswJoIi2Rh1FXncGy0XnR8yFhOB447Ln
	h4mtfajqQDIzb1fWr0Tu+recmPl6ByES8V9M8Wd8cR7816vekoxsTi9DG7AqcpOS2MiZc5ZsyYk
	athosSenxTNAq41fmD5W9hJJLCCzBOVfpLd9wHoqrRVc2uzrZ+tXKaOtEcWW2XvK5QVmcjVaDp1
	XNhK9ibdmPfJFyHp4cc8rpLG/65rNmBi7LML4/mnyXT3+qvHj65DF5zL25Qny+RDjUoEC08HJnk
	yQmid/og+tlv5kHF1RRCqwvtyMyI0+hqsrdU2FddvEyLVn0NKFZJ+MCR
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr21122204f8f.8.1798668032298;
        Wed, 30 Dec 2026 14:00:32 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm73525805f8f.9.2026.12.30.14.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:00:31 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Brooke Basile <brookebasile@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	"John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next 3/3] wifi: ath9k: hif_usb: do not leave the device with half a TX frame
Date: Wed, 30 Dec 2026 23:00:24 +0100
Message-ID: <20261230220024.3867650-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230220024.3867650-1-mehmet.fide@gmail.com>
References: <20261230220024.3867650-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

hif_usb_stop() kills the TX URB in flight in the middle of a frame of
the stream. The device takes the first bytes of the next transfer as
the rest of that frame, so the first frame after a channel change is
lost without a TX status, its skb is held for the three seconds of the
TX timeout and a TCP flow pauses for two to three seconds.

Let the URBs in flight finish before they are killed and send the rest
of a frame that was cut all the same before TX is started again.

Fixes: ff8f59b5bbdf ("ath9k_htc: Handle pending URBs properly")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    Same test: with 1/3 and 2/3 the flow paused for 2 to 2.5 s after 5 of
    70 channel switches, with this patch after none of 70.

 drivers/net/wireless/ath/ath9k/hif_usb.c | 47 ++++++++++++++++++++++--
 drivers/net/wireless/ath/ath9k/hif_usb.h |  3 ++
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index e71a9d2aac1a..e01ef1df5c0d 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -258,6 +258,25 @@ static inline void ath9k_skb_queue_complete(struct hif_device_usb *hif_dev,
 	}
 }
 
+/* The device still waits for the rest of the frame this transfer ends in */
+static void hif_usb_tx_cut(struct hif_device_usb *hif_dev,
+			   struct tx_buf *tx_buf, u32 sent)
+{
+	struct sk_buff *skb;
+	u32 start = 0, end;
+
+	skb_queue_walk(&tx_buf->skb_queue, skb) {
+		end = min_t(u32, start + round_up(skb->len + 4, 4),
+			    tx_buf->len);
+		if (sent > start && sent < end) {
+			hif_dev->tx.cut_buf = tx_buf->buf + sent;
+			hif_dev->tx.cut_len = end - sent;
+			return;
+		}
+		start += round_up(skb->len + 4, 4);
+	}
+}
+
 static void hif_usb_tx_cb(struct urb *urb)
 {
 	struct tx_buf *tx_buf = urb->context;
@@ -288,6 +307,8 @@ static void hif_usb_tx_cb(struct urb *urb)
 			ath9k_skb_queue_purge(hif_dev, &tx_buf->skb_queue);
 			return;
 		}
+		if (hif_dev->tx.flags & HIF_USB_TX_STOP)
+			hif_usb_tx_cut(hif_dev, tx_buf, urb->actual_length);
 		spin_unlock(&hif_dev->tx.tx_lock);
 
 		break;
@@ -434,6 +455,14 @@ static void hif_usb_start(void *hif_handle)
 
 	hif_dev->flags |= HIF_USB_START;
 
+	if (hif_dev->tx.cut_len) {
+		usb_bulk_msg(hif_dev->udev,
+			     usb_sndbulkpipe(hif_dev->udev, USB_WLAN_TX_PIPE),
+			     hif_dev->tx.cut_buf, hif_dev->tx.cut_len, NULL,
+			     100);
+		hif_dev->tx.cut_len = 0;
+	}
+
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	hif_dev->tx.flags &= ~HIF_USB_TX_STOP;
 	spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
@@ -441,10 +470,12 @@ static void hif_usb_start(void *hif_handle)
 
 static void hif_usb_stop(void *hif_handle)
 {
+	unsigned long end = jiffies + msecs_to_jiffies(HIF_USB_TX_STOP_WAIT);
 	struct hif_device_usb *hif_dev = hif_handle;
 	struct tx_buf *tx_buf;
 	unsigned long flags;
 	struct urb *urb;
+	bool pending;
 
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	ath9k_skb_queue_complete(hif_dev, &hif_dev->tx.tx_skb_queue, false);
@@ -452,11 +483,20 @@ static void hif_usb_stop(void *hif_handle)
 	hif_dev->tx.flags |= HIF_USB_TX_STOP;
 	spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
 
-	/* The pending URBs have to be canceled. */
+	/* A URB that is killed in flight ends in the middle of a frame. */
+	do {
+		spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
+		pending = !list_empty(&hif_dev->tx.tx_pending);
+		spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
+		if (pending)
+			usleep_range(500, 1000);
+	} while (pending && time_before(jiffies, end));
+
+	/* The pending URBs have to be canceled, the one in flight last. */
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	while (!list_empty(&hif_dev->tx.tx_pending)) {
-		tx_buf = list_first_entry(&hif_dev->tx.tx_pending,
-					  struct tx_buf, list);
+		tx_buf = list_last_entry(&hif_dev->tx.tx_pending,
+					 struct tx_buf, list);
 		urb = usb_get_urb(tx_buf->urb);
 		spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
 		usb_kill_urb(urb);
@@ -822,6 +862,7 @@ static void ath9k_hif_usb_dealloc_tx_urbs(struct hif_device_usb *hif_dev)
 
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	hif_dev->tx.flags |= HIF_USB_TX_FLUSH;
+	hif_dev->tx.cut_len = 0;
 	spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
 
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.h b/drivers/net/wireless/ath/ath9k/hif_usb.h
index b3e7b0fb54b8..7b75172f8dc5 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.h
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.h
@@ -55,6 +55,7 @@ extern int htc_use_dev_fw;
 #define MAX_TX_BUF_NUM  256
 #define MAX_TX_BUF_SIZE 32768
 #define MAX_TX_AGGR_NUM 20
+#define HIF_USB_TX_STOP_WAIT 200 /* ms */
 
 #define MAX_RX_URB_NUM  8
 #define MAX_RX_BUF_SIZE 16384
@@ -102,6 +103,8 @@ struct hif_usb_tx {
 	struct list_head tx_buf;
 	struct list_head tx_pending;
 	spinlock_t tx_lock;
+	u8 *cut_buf;
+	u32 cut_len;
 };
 
 struct cmd_buf {
-- 
2.56.0

