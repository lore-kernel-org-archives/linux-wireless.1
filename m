Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209498;
	b=eqNZK+mQsZWTMCUwTVqdL9oL8HrItacz7G3H4GTjcME5+TuhRD+ckt1cxg83jisdq4+e
	 Ib22lx372wNoRNlw2LatobNfkIf76617mFJyfjbq4/mrx88ofVD+XHezTk+6TnRtFsp5G
	 TpRw1AxGHDUsGfUyybkFIjdoO3M2lE2Q3qadPu+t8INPY1+aB/F+qYUsMCs9YeMRe7WEP
	 +1TgChcLzJW01EAQYAMzid9xgJbiUU7V72pe5mkKRHXQARZ1Vb4HpbV+JR/OfXk4/eKiz
	 S/FVh21ZftLQjQgP7vdDaZPY6MldbSnsri2OicQ98sCf3p7VFZT2XOQHHqWckq2mGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=52eqdQiiiRQUM3tkJIWlXCsKU32NdiYaMGh8VfYY4Rs=;
	b=SBn88JFrwRKVzTTFFxP7/GvchKcDDYEmeEHxfMY4oTADzLwhkP+yz6ZpQD7fgjgd5pnr
	 wg5VeLl5wraYrlMDEDMUCVR6g6uJqn4qgZO6pSXkeXCXfLAk4zyiAE/wfy7miLwZMfJmN
	 F2RCqQZMo3ruH4ykRBFjcM9s9EAQBjSTDxnH6BmG62QpN5g4B4TWsc+5ulAYDTCHJsdqK
	 KdJutIUepNl5rYrLnT27uZ+TxYXbsaZe0xhheWIFwm1u4Wxe4hfcXevZSYy7Y5Geow3Ux
	 iboL0j75yujheCm3sEAMN8beJzrCost/hR6HVVavtzpPNO1ddy+wXQzMxoe51Tf9snA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=piQ+usTd;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F355606A33B
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 14:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F355606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=piQ+usTd
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso2064382f8f.2
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 06:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209496; x=1798814296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52eqdQiiiRQUM3tkJIWlXCsKU32NdiYaMGh8VfYY4Rs=;
        b=piQ+usTdW5FJlrB+egDk8o+CzK+SpDxqRrp3Qv8yh3f7rxXL7EoOvR3g27AVefEc3G
         SagdLv8iYHPWinpvVq2hIpZxdvqDpHSiaszIgf8Bd/WqT2Kfn9MYaGutHvEe5DVf0aaL
         rLTpqiyx51NCtOonsBlmgKA5qs1vGeOvWX9tHBiNBIkoZpp6qcp5lVNv2WY8TFItKM/f
         wG/wYZggS9CPAMiDjQoh40/T+I2gOpz6WkBcSfR0VKoRZg9V1KjRDl3h1PXPJHQfUOYg
         VBzImVyGYv+beuKQWtoJ1A5pkfEmXRSZIQzBiCwDOJcwjRo7Dc2iEPo6+UecRFLUDXxp
         mxPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209496; x=1798814296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=52eqdQiiiRQUM3tkJIWlXCsKU32NdiYaMGh8VfYY4Rs=;
        b=WaXSPlLbA86nPmECFyDH9sEAIQEuhjgsPxPwDA76yMNhf2oPjFLY+Vjr08SuVYpeov
         1tx2ECKcCe/JSnrKiGhc2S59nJmmNJZIc868ThhLevAsfSsVkUf9AtsPKWOK6J4IZYJG
         ZlDEYVP5XoHvKwxxyEzYE5JbSEjukC/qqdr1Dztf3r0H/A4SS1BkfvAbZ9LhAE0rSo6A
         evvCD/TMv6qDmTUtq3NycjxZtbMtgWUsGBguKAeS3JMBTmVWzkNUmtRGmwA1BPbkJYM9
         WeBFZZIupzQuB4Ctu4xn2KwQyCzjhToucQ1USi1cLIq9+Y1xrf/JGbfx+eNt3tJd2eTs
         K0Qg==
X-Gm-Message-State: AB4q+uHThS33pVfegCydpIZdGv+WXWOc/Qft+0Cpe6Zphw81PLQN0J5Y
	Iyz6GjsGK9b4vnC98asqJ2SY20wK7R/vgOh12t1RzOjL1QwPM5Qx4g0P
X-Gm-Gg: AZFdTZeGFLEh4j5Iop4+VK8YFDD9orWmnoC8hc7myRq/3iZZ2k29fTwo/NdHpbSXngZ
	OzYBXDJmX+QDTr4Jnsa4Vqa7WJqmI9v+ji/c4nhw7gfpbGaNNpJMWWCUFR7wJ8V8ezpkPMrsAK9
	ZMqafZF/TW2d48wbzSISWPAv3Np4KJOgrs8FkRkFLR+4gX1rtjsKilcIAxgHsu7I9DqiuoEr1Wj
	vJ2kyMGcd8nmpviyMZW3HsFAe7h7GlVM0DxRFPEbbD0QgDtpa8pQn32GLUBzYLa808llcBA0Rg7
	wcLIlLX/Jno+GqTYmTBwZjk0RnORBN9qS499jT+KmX3NpjLzflLmIivPyrKMc9U+kz1zFjX0896
	+MuvrARglve0v1Q2qARV54fSXQC+YPPIxIE4Ct6347cXVbRNFzYV/dsOfI1Ce1J0M5Llc+YAjTV
	qvaN80LIcAvczRTROvrZYclyeiDDLylYgxIN3lHbMdthwdjhtYGbSHWHMk7z4Da3W6grmLNHnpf
	2hETtqDM7b2pL/A3cvRAeWfd7D0dUtDq9q8cs0BlCz5oNCkBkSzqeu+dB1k/gcC3X+OyXbMtuCQ
	4fCugTug2Z13vh7/myPTA7smXw2v0OY5XVW/qB11Kbs6X9krlRsfh2U/0kJtTeEGJXms9JZth5z
	Vsk/tclML1PHCT5ytf3Fwy/CGIJskiJAlhsqXjW0YbQY3GvxlLDs7Z0mqZZ5Qvjb2BKF8XEv1oD
	ThJV8jSPDZYJpgSfMUYs71AENQsflD3qjLS/N85ASsb73IWlA/GmSlZC5K65zHUolF9SG8xaxah
	3BZ
X-Received: by 2002:a05:6000:290d:b0:4f1:3f1a:c866 with SMTP id ffacd0b85a97d-4f13f1aca3cmr13854736f8f.41.1798209496359;
        Fri, 25 Dec 2026 06:38:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: [PATCH 6.12.y 3/4] wifi: rtw88: usb: Preallocate and reuse the RX skbs
Date: Fri, 25 Dec 2026 15:38:12 +0100
Message-ID: <20261225143813.23176-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

From: Bitterblue Smith <rtl8821cerfe2@gmail.com>

commit 3e3aa566dd1803f1697530de6c8489a8350765b3 upstream.

The USB driver uses four USB Request Blocks for RX. Before submitting
one, it allocates a 32768 byte skb for the RX data. This allocation can
fail, maybe due to temporary memory fragmentation. When the allocation
fails, the corresponding URB is never submitted again. After four such
allocation failures, all RX stops because the driver is not requesting
data from the device anymore.

Don't allocate a 32768 byte skb when submitting a USB Request Block
(which happens very often). Instead preallocate 8 such skbs, and reuse
them over and over. If all 8 are busy, allocate a new one. This is
pretty rare. If the allocation fails, use a work to try again later.
When there are enough free skbs again, free the excess skbs.

Also, use WQ_BH for the RX workqueue. With a normal or high priority
workqueue the skbs are processed too slowly when the system is even a
little busy, like when opening a new page in a browser, and the driver
runs out of free skbs and allocates a lot of new ones.

This is more or less what the out-of-tree Realtek drivers do, except
they use a tasklet instead of a BH workqueue.

Tested with RTL8723DU, RTL8821AU, RTL8812AU, RTL8812BU, RTL8822CU,
RTL8811CU.

Closes: https://lore.kernel.org/linux-wireless/6e7ecb47-7ea0-433a-a19f-05f88a2edf6b@gmail.com/
Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/9cee7a34-c38d-4128-824d-0ec139ca5a4e@gmail.com
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/usb.c | 79 +++++++++++++++++++-----
 drivers/net/wireless/realtek/rtw88/usb.h |  3 +
 2 files changed, 67 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index 94e2a36..4ac1dc0 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -705,7 +705,7 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 				goto skip_packet;
 			}
 
-			skb = alloc_skb(skb_len, GFP_KERNEL);
+			skb = alloc_skb(skb_len, GFP_ATOMIC);
 			if (!skb) {
 				rtw_dbg(rtwdev, RTW_DBG_USB,
 					"failed to allocate RX skb of size %u\n",
@@ -732,32 +732,70 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 			rx_desc += next_pkt;
 		} while (rx_desc + pkt_desc_sz < rx_skb->data + rx_skb->len);
 
-		dev_kfree_skb_any(rx_skb);
+		if (skb_queue_len(&rtwusb->rx_free_queue) >= RTW_USB_RX_SKB_NUM)
+			dev_kfree_skb_any(rx_skb);
+		else
+			skb_queue_tail(&rtwusb->rx_free_queue, rx_skb);
 	}
 }
 
 static void rtw_usb_read_port_complete(struct urb *urb);
 
-static void rtw_usb_rx_resubmit(struct rtw_usb *rtwusb, struct rx_usb_ctrl_block *rxcb)
+static void rtw_usb_rx_resubmit(struct rtw_usb *rtwusb,
+				struct rx_usb_ctrl_block *rxcb,
+				gfp_t gfp)
 {
 	struct rtw_dev *rtwdev = rtwusb->rtwdev;
+	struct sk_buff *rx_skb;
 	int error;
 
-	rxcb->rx_skb = alloc_skb(RTW_USB_MAX_RECVBUF_SZ, GFP_ATOMIC);
-	if (!rxcb->rx_skb)
-		return;
+	rx_skb = skb_dequeue(&rtwusb->rx_free_queue);
+	if (!rx_skb)
+		rx_skb = alloc_skb(RTW_USB_MAX_RECVBUF_SZ, gfp);
+
+	if (!rx_skb)
+		goto try_later;
+
+	skb_reset_tail_pointer(rx_skb);
+	rx_skb->len = 0;
+
+	rxcb->rx_skb = rx_skb;
 
 	usb_fill_bulk_urb(rxcb->rx_urb, rtwusb->udev,
 			  usb_rcvbulkpipe(rtwusb->udev, rtwusb->pipe_in),
 			  rxcb->rx_skb->data, RTW_USB_MAX_RECVBUF_SZ,
 			  rtw_usb_read_port_complete, rxcb);
 
-	error = usb_submit_urb(rxcb->rx_urb, GFP_ATOMIC);
+	error = usb_submit_urb(rxcb->rx_urb, gfp);
 	if (error) {
-		kfree_skb(rxcb->rx_skb);
+		skb_queue_tail(&rtwusb->rx_free_queue, rxcb->rx_skb);
+
 		if (error != -ENODEV)
 			rtw_err(rtwdev, "Err sending rx data urb %d\n",
 				error);
+
+		if (error == -ENOMEM)
+			goto try_later;
+	}
+
+	return;
+
+try_later:
+	rxcb->rx_skb = NULL;
+	queue_work(rtwusb->rxwq, &rtwusb->rx_urb_work);
+}
+
+static void rtw_usb_rx_resubmit_work(struct work_struct *work)
+{
+	struct rtw_usb *rtwusb = container_of(work, struct rtw_usb, rx_urb_work);
+	struct rx_usb_ctrl_block *rxcb;
+	int i;
+
+	for (i = 0; i < RTW_USB_RXCB_NUM; i++) {
+		rxcb = &rtwusb->rx_cb[i];
+
+		if (!rxcb->rx_skb)
+			rtw_usb_rx_resubmit(rtwusb, rxcb, GFP_ATOMIC);
 	}
 }
 
@@ -773,15 +811,16 @@ static void rtw_usb_read_port_complete(struct urb *urb)
 		    urb->actual_length < 24) {
 			rtw_err(rtwdev, "failed to get urb length:%d\n",
 				urb->actual_length);
-			if (skb)
-				dev_kfree_skb_any(skb);
+			skb_queue_tail(&rtwusb->rx_free_queue, skb);
 		} else {
 			skb_put(skb, urb->actual_length);
 			skb_queue_tail(&rtwusb->rx_queue, skb);
 			queue_work(rtwusb->rxwq, &rtwusb->rx_work);
 		}
-		rtw_usb_rx_resubmit(rtwusb, rxcb);
+		rtw_usb_rx_resubmit(rtwusb, rxcb, GFP_ATOMIC);
 	} else {
+		skb_queue_tail(&rtwusb->rx_free_queue, skb);
+
 		switch (urb->status) {
 		case -EINVAL:
 		case -EPIPE:
@@ -799,8 +838,6 @@ static void rtw_usb_read_port_complete(struct urb *urb)
 			rtw_err(rtwdev, "status %d\n", urb->status);
 			break;
 		}
-		if (skb)
-			dev_kfree_skb_any(skb);
 	}
 }
 
@@ -961,16 +998,26 @@ static struct rtw_hci_ops rtw_usb_ops = {
 static int rtw_usb_init_rx(struct rtw_dev *rtwdev)
 {
 	struct rtw_usb *rtwusb = rtw_get_usb_priv(rtwdev);
+	struct sk_buff *rx_skb;
+	int i;
 
-	rtwusb->rxwq = create_singlethread_workqueue("rtw88_usb: rx wq");
+	rtwusb->rxwq = alloc_workqueue("rtw88_usb: rx wq", WQ_BH, 0);
 	if (!rtwusb->rxwq) {
 		rtw_err(rtwdev, "failed to create RX work queue\n");
 		return -ENOMEM;
 	}
 
 	skb_queue_head_init(&rtwusb->rx_queue);
+	skb_queue_head_init(&rtwusb->rx_free_queue);
 
 	INIT_WORK(&rtwusb->rx_work, rtw_usb_rx_handler);
+	INIT_WORK(&rtwusb->rx_urb_work, rtw_usb_rx_resubmit_work);
+
+	for (i = 0; i < RTW_USB_RX_SKB_NUM; i++) {
+		rx_skb = alloc_skb(RTW_USB_MAX_RECVBUF_SZ, GFP_KERNEL);
+		if (rx_skb)
+			skb_queue_tail(&rtwusb->rx_free_queue, rx_skb);
+	}
 
 	return 0;
 }
@@ -983,7 +1030,7 @@ static void rtw_usb_setup_rx(struct rtw_dev *rtwdev)
 	for (i = 0; i < RTW_USB_RXCB_NUM; i++) {
 		struct rx_usb_ctrl_block *rxcb = &rtwusb->rx_cb[i];
 
-		rtw_usb_rx_resubmit(rtwusb, rxcb);
+		rtw_usb_rx_resubmit(rtwusb, rxcb, GFP_KERNEL);
 	}
 }
 
@@ -995,6 +1042,8 @@ static void rtw_usb_deinit_rx(struct rtw_dev *rtwdev)
 
 	flush_workqueue(rtwusb->rxwq);
 	destroy_workqueue(rtwusb->rxwq);
+
+	skb_queue_purge(&rtwusb->rx_free_queue);
 }
 
 static int rtw_usb_init_tx(struct rtw_dev *rtwdev)
diff --git a/drivers/net/wireless/realtek/rtw88/usb.h b/drivers/net/wireless/realtek/rtw88/usb.h
index 36a57a0..94ff21d 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.h
+++ b/drivers/net/wireless/realtek/rtw88/usb.h
@@ -38,6 +38,7 @@
 #define RTW_USB_RXAGG_TIMEOUT		10
 
 #define RTW_USB_RXCB_NUM		4
+#define RTW_USB_RX_SKB_NUM		8
 
 #define RTW_USB_EP_MAX			4
 
@@ -86,7 +87,9 @@ struct rtw_usb {
 
 	struct rx_usb_ctrl_block rx_cb[RTW_USB_RXCB_NUM];
 	struct sk_buff_head rx_queue;
+	struct sk_buff_head rx_free_queue;
 	struct work_struct rx_work;
+	struct work_struct rx_urb_work;
 };
 
 static inline struct rtw_usb_tx_data *rtw_usb_get_tx_data(struct sk_buff *skb)
-- 
2.54.0 (Apple Git-157)

