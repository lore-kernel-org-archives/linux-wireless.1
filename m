Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274077;
	b=WA9pdeQlPpS4lQxpUXLxn8zp4Gk0iJvohlYW9sunBEquWR2iV0Dbz/4FHNW5byjpe3/F
	 o+4xamMSi8S3D3vY6CsVu/NyQ+vXM5Zal1bkgbuecXKRDb7v3dAOVUBmQCFVRmHPQpODv
	 azfqPi1zTHXeLvDwT7QPWMLMVViOLctr8eBgxs9MBulcPRhoTDFjzryyKYCuytD+JdF+m
	 hmjjUqNGR4xeEBw45wvAtPSpdNy8FHlfxAv4ij2wGN9DguncSanYgctR1gm23iimMp9zO
	 jSboWp4TX+TZRXCLXC0Hm7wGytTA7Guv4TId5AHiS0Q1kyyAETTk8wZ+thL3LbuS+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LSulfQMO5uGflE7IQLEi+uWDg3OJIf75mB/Nv+OtM5Y=;
	b=oD0N/ltHSjlHEJhlETP6cnKm0kuQCi57Mr8itX3zfodhZriU3M4S8NpWNdJrIhLi+/kh
	 0M3YlQAhalhmWLgLLvNGh/yvxydZTRycOms354sTs03YDrrVLPfuDygJ+3gtbYFjnwaTb
	 ekhHI+lJL6gbXbp8IPUOvyW3WtAbQo5IP1kB1Cj+XyEQ3R6CRCeq2kGiT3iQztx+oQbLK
	 p8M2iseSt3377FEu0IoMooA5cYcM3A1dkRk8B50zal0L9aCnscXkRA5W0Rxl1RZ5htOjB
	 2DTUtHI5mD+4IMfnGn/XpO+nPbqKvSpYM+BeupPP0v7qtpU/QkK1mMhK4SHabS/4PGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2tSJtKR;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D32606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 05:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2tSJtKR
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so6225117b3a.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 21:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274076; x=1796878876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSulfQMO5uGflE7IQLEi+uWDg3OJIf75mB/Nv+OtM5Y=;
        b=Q2tSJtKRF8SFfKnmfUEoe7dleaNz4jhbeuObuqIHDOujCri/UmizFPk59C4BacPED3
         +qGLOrNmY8xdkJxQc9MNcbu3Rc4jhsXSWyIK8vycQ+LnQQz1Js3tURVuHBp1NtJpWz2m
         uoLwpfCnvUhIZZCv8E7sD/js2zcoo4ashZi82CtCFl0GBeF4H/Cq/SI41zW/p3fbWocN
         WGMGg5UeAjdAhH5hBZwI7A+7hMquGjCZAN/9UHcU3jXqAs0bVObR2G/inLy0ZlpnPhrK
         C1YuVPwIDJcTxPLuVSclI53j49CNNHN5DYsv5Fqr65RbHTxKiFZrvnGqIuk3lvCdhxzV
         /rNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274076; x=1796878876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSulfQMO5uGflE7IQLEi+uWDg3OJIf75mB/Nv+OtM5Y=;
        b=d7EyOioI6thnZwVsfhhxBWfRxA7aI/Q4W6C2gm5PGAfVaRD5et2aUKi3q8At8ghIdj
         7vd7GJtYIpxMgVYGryQTjWNW5s173rms2enYDb4ewLMBfkEspRrvlnwg5pDb3VAEBlj/
         Oa+x//1blvNedg0sGUBQPKhvxfCE2p/IjHaePoHdQIvZl9TtbQ8zzt3dGYJm8N3dsW/4
         VAJ1znTxYQ0ybY4vXh60Z9ttp5jQvWB01cv1nqzEFim9KqB2ceEm6o0Kn3eZHTsJYgtw
         PubkeMfKnVHdSawus2Yy3rX9WZCXJE0VJpG0fWeQOWDLFJdpeKpJhdJCs+aN/9sjMpX+
         5aGg==
X-Forwarded-Encrypted: i=1; AL+hErExn17hmH1vqCtKJVp7Ver/qqKXantoxe764RBlplNmt8c4ykG7axbmeCzPsZvBvDCevvUpfbJqnSZaLrB1Qw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ITkLW4hgvubg/TW2S5VgGev2dQ4wNrHRmaM8ScfIybWdAby1p
	HoEC5j6hdaF996xCihpOrXQKiF/j3WBAp+JvFxxPBrk/3f52YSfStPl2
X-Gm-Gg: AZFdTZcX/hwblGQJo56iMfnDGPZoz90UCfoCNBGjwGWhqsj8bN96zjqtjdKn/hxZOD+
	BRc65IwbpBdfFdfswco9/0bZXPT3YIapVSsI8IxLL9laRByVr3IMLg1vAzWtonFts2xlJMi2KOy
	6XScbXDb8qZ/68GA1nNT8trs6bgjdcAecQqbTasC3wasujMt7c/c7DDBWM2PQmQM4vGL6hv7Y9R
	UXReTA/acPqtn3og9RmF19kz6BzbxuB0dSjWCAh5/a8FSE8QnJatQIbBnMMXnoWfn2NJ/O+Gl9A
	c8Z4u1ZQxeqQDTmuWBF76i/+ilXU0cgsaO7cCtyUggA90Lzqs21oMsUf2B9f8oeuXFDnSTMC4Fh
	rUVgPiPyhUIVQGq8Lnz4Fpg+7nG5M0ypODKGk1cvfXTXPzo/L9BUmJYeOO7Gya++TXeQkgjXBu6
	tAeroY3gYYuGwzkz/5RjUcD3MguxLEojcmFwZkAP3h/mF2PbBneY4MvJu8uGPnaSsKpLdzEuwxp
	dYs8uPTCYtpHTdvVbxSYqNhrSg5s8I9nEIHlf3QZoUvbRdTmIjJuP662o4UraNGmVlnGVyI2H8I
	GuavqYkzHwUhg3UMBQDsKFOhzwpqdBt0V4nmW7rfmFoUYReeZSBVDhA4/erkvDKTzGN+2b4Bsld
	gle0mOVuJ2UlH7Dm2K/LI1PmVEKs=
X-Received: by 2002:a05:6a00:b90:b0:888:4f06:903f with SMTP id d2e1a72fcca58-8c87cb4bb44mr39963547b3a.38.1796274075863;
        Wed, 02 Dec 2026 21:01:15 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:2cb0:9e6f:8e7d:c2f1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285ccf4sm22257417b3a.12.2026.12.02.21.01.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:01:15 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: pkshih@realtek.com
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH RFT] wifi: rtw88: usb: use a threaded NAPI and GRO for RX
Date: Thu,  3 Dec 2026 13:00:56 +0800
Message-ID: <20261203050057.1768294-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Process the RX URBs in a threaded NAPI poll, so that the receive
path can take advantage of GRO.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
RFT because the RTL8812AU I have does not enumerate over USB3, so the
full impact of this patch could not be tested.

 drivers/net/wireless/realtek/rtw88/usb.c | 37 +++++++++++++++++++-----
 drivers/net/wireless/realtek/rtw88/usb.h |  4 ++-
 2 files changed, 32 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index ef2a0686b7..a552ccb7fc 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -673,9 +673,9 @@ static void rtw_usb_tx_kick_off(struct rtw_dev *rtwdev)
 	queue_work(rtwusb->txwq, &rtwusb->tx_work);
 }
 
-static void rtw_usb_rx_handler(struct work_struct *work)
+static int rtw_usb_napi_poll(struct napi_struct *napi, int budget)
 {
-	struct rtw_usb *rtwusb = container_of(work, struct rtw_usb, rx_work);
+	struct rtw_usb *rtwusb = container_of(napi, struct rtw_usb, napi);
 	struct rtw_dev *rtwdev = rtwusb->rtwdev;
 	struct ieee80211_rx_status rx_status;
 	struct rtw_rx_pkt_stat pkt_stat;
@@ -685,14 +685,16 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 	u32 max_skb_len = pkt_desc_sz + PHY_STATUS_SIZE * 8 +
 			  IEEE80211_MAX_MPDU_LEN_VHT_11454;
 	u32 pkt_offset, next_pkt, skb_len;
-	int limit, ret;
+	int done = 0, ret;
 	u8 *rx_desc;
 
-	for (limit = 0; limit < 200; limit++) {
+	while (done < budget) {
 		rx_skb = skb_dequeue(&rtwusb->rx_queue);
 		if (!rx_skb)
 			break;
 
+		done++;
+
 		if (skb_queue_len(&rtwusb->rx_queue) >= RTW_USB_MAX_RXQ_LEN) {
 			dev_dbg_ratelimited(rtwdev->dev, "failed to get rx_queue, overflow\n");
 			dev_kfree_skb_any(rx_skb);
@@ -749,7 +751,7 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 							       &pkt_stat);
 				rtw_rx_stats(rtwdev, pkt_stat.vif, skb);
 				memcpy(skb->cb, &rx_status, sizeof(rx_status));
-				ieee80211_rx_irqsafe(rtwdev->hw, skb);
+				ieee80211_rx_napi(rtwdev->hw, NULL, skb, napi);
 			}
 
 skip_packet:
@@ -762,6 +764,11 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 		else
 			skb_queue_tail(&rtwusb->rx_free_queue, rx_skb);
 	}
+
+	if (done < budget)
+		napi_complete_done(napi, done);
+
+	return done;
 }
 
 static void rtw_usb_read_port_complete(struct urb *urb);
@@ -840,7 +847,7 @@ static void rtw_usb_read_port_complete(struct urb *urb)
 		} else {
 			skb_put(skb, urb->actual_length);
 			skb_queue_tail(&rtwusb->rx_queue, skb);
-			queue_work(rtwusb->rxwq, &rtwusb->rx_work);
+			napi_schedule(&rtwusb->napi);
 		}
 		rtw_usb_rx_resubmit(rtwusb, rxcb, GFP_ATOMIC);
 	} else {
@@ -1062,10 +1069,20 @@ static int rtw_usb_init_rx(struct rtw_dev *rtwdev)
 		return -ENOMEM;
 	}
 
+	rtwusb->netdev = alloc_netdev_dummy(0);
+	if (!rtwusb->netdev) {
+		destroy_workqueue(rtwusb->rxwq);
+		return -ENOMEM;
+	}
+
+	strscpy(rtwusb->netdev->name, "rtw88-usb-rx");
+	rtwusb->netdev->threaded = 1;
+	netif_napi_add(rtwusb->netdev, &rtwusb->napi, rtw_usb_napi_poll);
+	napi_enable(&rtwusb->napi);
+
 	skb_queue_head_init(&rtwusb->rx_queue);
 	skb_queue_head_init(&rtwusb->rx_free_queue);
 
-	INIT_WORK(&rtwusb->rx_work, rtw_usb_rx_handler);
 	INIT_WORK(&rtwusb->rx_urb_work, rtw_usb_rx_resubmit_work);
 
 	for (i = 0; i < RTW_USB_RX_SKB_NUM; i++) {
@@ -1093,6 +1110,10 @@ static void rtw_usb_deinit_rx(struct rtw_dev *rtwdev)
 {
 	struct rtw_usb *rtwusb = rtw_get_usb_priv(rtwdev);
 
+	napi_disable(&rtwusb->napi);
+	netif_napi_del(&rtwusb->napi);
+	free_netdev(rtwusb->netdev);
+
 	skb_queue_purge(&rtwusb->rx_queue);
 
 	destroy_workqueue(rtwusb->rxwq);
@@ -1456,7 +1477,7 @@ void rtw_usb_disconnect(struct usb_interface *intf)
 	rtwusb = rtw_get_usb_priv(rtwdev);
 
 	rtw_usb_cancel_rx_bufs(rtwusb);
-	cancel_work_sync(&rtwusb->rx_work);
+	napi_synchronize(&rtwusb->napi);
 
 	rtw_unregister_hw(rtwdev, hw);
 	rtw_usb_deinit_tx(rtwdev);
diff --git a/drivers/net/wireless/realtek/rtw88/usb.h b/drivers/net/wireless/realtek/rtw88/usb.h
index 04f835ea28..9a6e205e19 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.h
+++ b/drivers/net/wireless/realtek/rtw88/usb.h
@@ -84,8 +84,10 @@ struct rtw_usb {
 	struct rx_usb_ctrl_block rx_cb[RTW_USB_RXCB_NUM];
 	struct sk_buff_head rx_queue;
 	struct sk_buff_head rx_free_queue;
-	struct work_struct rx_work;
 	struct work_struct rx_urb_work;
+
+	struct net_device *netdev;
+	struct napi_struct napi;
 };
 
 static inline struct rtw_usb_tx_data *rtw_usb_get_tx_data(struct sk_buff *skb)

base-commit: f496c65cc2870f2342ff37736dd31d0748588c72
-- 
2.53.0

