Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679940;
	b=w2tyL3Bk/j8RQ1Exn66WF3z7O/g/Sh/dST0oXckvp+IUHsNrnoWFkzU6Wc20+SqgWWTl
	 KbN5f3Y0nn/DRnremA+dTqlBI0gaGXu2RcXPcrOBjnyyzYsZo4mh6xCboLj95ghL0SD+q
	 RmrCgxVGeg8UNlW5EAOVMxT2uSBPAP/8hJjyh5WypKejHQ20CWoOu8tpYvdPKcfyBbt66
	 q2EXQQTogtxFWIv/aj9R4+KWJJSgVCXidb5NwG9pJ+s42aizxEXXQ6kuImr6tbthU3AXa
	 ZKq/hID0NCLCwF8yZmzM7LioaQkXjaGg0o5MgRQCW8u+lThNfbkj6zHv3518CjYX3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FBy7MOPzqu01kOLz1cF5RM4kVyAHN3/843e2ErXStAI=;
	b=kbfGiT64+q0dAVHS/6tEdUQfCWul0GOhTXmw5x427tpZSm4tNQ5wDazRsPoNATrhyy89
	 1C7pFu3mSKQdK0P5274Ndop/YGAnmRRlFX2yLNRv16u93Ynp+UI3RDs5N08U++IJKN9hj
	 HUvVXQ6Zv1v5/wzSzRXNo5J1ZAOroGWGTjObWl3IdY5RbAW69mv5Tdb9L2tG0LTBqfZV6
	 OmeXJ+HeCT0waqZYvka2KM1KnLCCKrHew0/Tsw/zeFXvUgye5DY7HQ+MyxOAOEtslIPPT
	 8nYi58HdGTqU0OUtNmTvfRiO06YNNJooQONywSRDxk74z7huRpY4a/aqPqseDbedK9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F33G00J0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615D4606A335
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F33G00J0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so24316045e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679939; x=1797284739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FBy7MOPzqu01kOLz1cF5RM4kVyAHN3/843e2ErXStAI=;
        b=F33G00J0m5O7jj0G3RMjYNxeCItLz3XYkSsEUVTQTiKaa5ZR/NxOQIE+1PnXM8+IUJ
         HaJNXPgqMhSF+uchGfrDZnY11fHn9qKs/lQ07+ywUeOFYfpzZQqn2k/qJtrnvCkTZThR
         jBsL5H7/5qpBNOLJgBRgjdD9M60gL2Bz2uFnAhATYbLYexM1/9Njkm/KMvlI1J80b5w1
         P2nUA4mSy8kCdi49qKnBbTOqf3kwL/lpFxGEVpf0JbyYz4cj0voZ8/0gTU8ijPxzLyWr
         kIIbVWL14rvMlboKS8l/498XIEXuvDDzJeHpJ5Au66fRPm3L8EIk8N0K0ZQ93D41X+/q
         zCgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679939; x=1797284739;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBy7MOPzqu01kOLz1cF5RM4kVyAHN3/843e2ErXStAI=;
        b=TOggHPT748EjhVghzI3UBzaPL5BXqaf1jj0hW7+wYl4mzFv1CbS5mEbjvPLekHyxbc
         nO8bWxQ9CJKWo+RJXtmtpxGFjvvanpgvozQR+Jp07z/+5eU7q/BXxk6rJPEe4gbM2xK6
         L5S0P8G21UBRnoBl9hSekEq3pQEP907VjlEXyb86a5cXulC5bxiH9o8AOwCJtaXC2D7U
         b9HPU9bEWKsAU6DarK2pyJauegNOv/taGGTOu902cW+BKFFdmi2NTFyxns/vTwkXY12D
         CxH9S2tKAVKPN/XcTgL6RTckf11KTYF/V8zZ/7WFdgfrZEc58WttzonPSRu46aa0x0Ke
         BObg==
X-Gm-Message-State: APuU4Z9cTW9/wf5Fpqb6T7FPmpJLxgJNy6wsmZhcUhsLGF/FIvR42ozs
	t40WFjhqyZTYXjogDbgOTbElJfLLVjlvD+Vl1HsXru1J3FlSO4tMfGNufKybNw==
X-Gm-Gg: AZFdTZfLp2SzIVXWjjpG0QbuKiGhbRZFRGbIJHgufxguDBZ4hB1Mh6R74J1No1gHUsi
	xHUbilOe+Hkt+ecDFOR104WGz2u/CRIwfpy4dC2jBw2hP6sC31vxYQWUFQUxbIoQmeWRaBCHiJ4
	84Vunt4Mie+TRIPBEnbMR+jDLwpeQVrtgG2olrGeUwcV1Hbss93bf20OfQqOpS8Euxuwb1wSf/T
	ud+bmsDJzvxODcpo/g+2K/H+aO4op8ZJrrY+n50mTnz1qzLEoHSyb4XlJIuwcQ1+Ay1eGprP9Bo
	uoOgr4HtF+x8W7+kIIFyIjOhm4RPPWwfMnLxR8qYDXA5PqROT/2SazGDJT9h7Zr5chr0fb3D4Cx
	AdpWhENmt1ToHtLjvXcF2ieFXa3VjMrQannetL1Fl29xniugv1ljOYoQhsa5okjj1hNAx81zru+
	QpwWUQzuxTOZWxHaUVkfEqKs4qHFUk1a+qWDfNxyfUMKi8fhD3T8NoGrSxoNrDYa6NBZ+aotVEe
	rB4yML6sm3TVkQtAIJTmFf6pS5mRr1/X+GFGlWn0x8CRO6ahnsFYn214xjmnPN7A+DbN3TiLyU2
	5sCSdHJXJ9U+QQkbYG6G68zdcl1/AKayyLB41bLNck8/0X8O8txAO3b+Tw8=
X-Received: by 2002:a05:600c:3acb:b0:4bb:6f45:2a6d with SMTP id 5b1f17b1804b1-4bbeb88b930mr219394255e9.12.1796679938693;
        Mon, 07 Dec 2026 13:45:38 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm10153265e9.2.2026.12.07.13.45.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:45:38 -0800 (PST)
Message-ID: <bec0ff78-53c7-42d7-a79d-c13a6266bb0b@gmail.com>
Date: Mon, 7 Dec 2026 23:45:37 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH rtw-next v2 1/5] wifi: rtw88: Pass RX buffer to
 rtw_rx_query_rx_desc()
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Content-Language: en-US
In-Reply-To: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

rtw_rx_query_rx_desc() assumes that the RX descriptor and the 802.11
frame are in the same buffer, but that's not true for the RTL8821AE.
It uses an older design which keeps the RX descriptor in the RX ring.

In order to support the RTL8821AE (PCIe) pass the RX buffer as a
separate pointer.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - No change.
---
 drivers/net/wireless/realtek/rtw88/pci.c  | 4 +++-
 drivers/net/wireless/realtek/rtw88/rx.c   | 6 +++---
 drivers/net/wireless/realtek/rtw88/rx.h   | 2 +-
 drivers/net/wireless/realtek/rtw88/sdio.c | 4 +++-
 drivers/net/wireless/realtek/rtw88/usb.c  | 4 +++-
 5 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index d961e25b45a7..f030cf0ab55f 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1078,6 +1078,7 @@ static u32 rtw_pci_rx_napi(struct rtw_dev *rtwdev, struct rtw_pci *rtwpci,
 	dma_addr_t dma;
 	u32 new_len;
 	u8 *rx_desc;
+	u8 *rx_buf;
 	int ret;
 
 	count = rtw_pci_get_hw_rx_ring_nr(rtwdev, rtwpci);
@@ -1090,7 +1091,8 @@ static u32 rtw_pci_rx_napi(struct rtw_dev *rtwdev, struct rtw_pci *rtwpci,
 		dma_sync_single_for_cpu(rtwdev->dev, dma, RTK_PCI_RX_BUF_SIZE,
 					DMA_FROM_DEVICE);
 		rx_desc = skb->data;
-		ret = rtw_rx_query_rx_desc(rtwdev, rx_desc,
+		rx_buf = rx_desc + pkt_desc_sz;
+		ret = rtw_rx_query_rx_desc(rtwdev, rx_desc, rx_buf,
 					   &pkt_stat, &rx_status);
 		if (ret)
 			goto next_rp;
diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index fde21c840ac0..0555e2e5c1ac 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -265,10 +265,9 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 }
 
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
-			 struct rtw_rx_pkt_stat *pkt_stat,
+			 void *rx_buf, struct rtw_rx_pkt_stat *pkt_stat,
 			 struct ieee80211_rx_status *rx_status)
 {
-	u32 desc_sz = rtwdev->chip->rx_pkt_desc_sz;
 	struct rtw_rx_desc *rx_desc = rx_desc8;
 	struct ieee80211_hdr *hdr;
 	u32 enc_type, swdec;
@@ -321,7 +320,8 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 	if (unlikely(pkt_stat->pkt_len <= FCS_LEN))
 		return -EINVAL;
 
-	phy_status = rx_desc8 + desc_sz + pkt_stat->shift;
+	phy_status = rx_buf + pkt_stat->shift;
+
 	hdr = phy_status + pkt_stat->drv_info_sz;
 	pkt_stat->hdr = hdr;
 
diff --git a/drivers/net/wireless/realtek/rtw88/rx.h b/drivers/net/wireless/realtek/rtw88/rx.h
index 74359f641c76..ebef85a3f848 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.h
+++ b/drivers/net/wireless/realtek/rtw88/rx.h
@@ -46,7 +46,7 @@ struct rtw_rx_desc {
 void rtw_rx_stats(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 		  struct sk_buff *skb);
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
-			 struct rtw_rx_pkt_stat *pkt_stat,
+			 void *rx_buf, struct rtw_rx_pkt_stat *pkt_stat,
 			 struct ieee80211_rx_status *rx_status);
 void rtw_update_rx_freq_from_ie(struct rtw_dev *rtwdev, struct sk_buff *skb,
 				struct ieee80211_rx_status *rx_status,
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 82d7de41b172..b1a04e8f2a1f 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1414,6 +1414,7 @@ static int rtw_sdio_rxfifo_recv(struct rtw_dev *rtwdev, u32 rx_len)
 	u32 pkt_offset, curr_pkt_len;
 	size_t bufsz;
 	u8 *rx_desc;
+	u8 *rx_buf;
 	int ret;
 
 	bufsz = sdio_align_size(rtwsdio->sdio_func, rx_len);
@@ -1430,7 +1431,8 @@ static int rtw_sdio_rxfifo_recv(struct rtw_dev *rtwdev, u32 rx_len)
 
 	while (true) {
 		rx_desc = skb->data;
-		ret = rtw_rx_query_rx_desc(rtwdev, rx_desc,
+		rx_buf = rx_desc + pkt_desc_sz;
+		ret = rtw_rx_query_rx_desc(rtwdev, rx_desc, rx_buf,
 					   &pkt_stat, &rx_status);
 		if (ret) {
 			dev_kfree_skb_any(skb);
diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index caf0a303f54e..47d2f6805f77 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -687,6 +687,7 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 	u32 pkt_offset, next_pkt, skb_len;
 	int limit, ret;
 	u8 *rx_desc;
+	u8 *rx_buf;
 
 	for (limit = 0; limit < 200; limit++) {
 		rx_skb = skb_dequeue(&rtwusb->rx_queue);
@@ -702,7 +703,8 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 		rx_desc = rx_skb->data;
 
 		do {
-			ret = rtw_rx_query_rx_desc(rtwdev, rx_desc,
+			rx_buf = rx_desc + pkt_desc_sz;
+			ret = rtw_rx_query_rx_desc(rtwdev, rx_desc, rx_buf,
 						   &pkt_stat, &rx_status);
 			if (ret)
 				break;
-- 
2.56.1

