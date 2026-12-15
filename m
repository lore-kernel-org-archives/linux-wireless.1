Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368612;
	b=NeSwy8tXNbSTg5gPD4t0nBnoXr1xGRBgHMnbyZx9Zd34CxZ5eUrXUWqVinSKQIh/9u8t
	 pfTXXs03DFq8+h8Im88lRsk89oK3UV0MX4SifFFlEqb0hjer2QzyGQKjy/NkKYSuC2eQW
	 CEXva4StzH/BVoJdlJhcwYmrvTXUlV1tzKUHSXgEAc1NTvBHwH5Bg54Rm4dffhFEDJeZI
	 uuk9f31j70Cu9bozfHjOwoWubjJxy31oTszCUyDre1O9f8Rq/Gk11KqK5oG3Mp39lj5PV
	 VZgWQM3f3+2mCWpYukwbkO0vfqjFGeBPxd3hRAJ0zNRk4n8/u/LnFX1jMQef6me2ltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LWFQu9W2k1NNkbCxy6xY4Yw2Wi2SL9K38W9Aj1AkIPE=;
	b=XN5rheVFW5mdkb/kL0qywCYjglIZdAJqq59rJQKsofTSaXus7UVdJg4SQ2KIpoKQNgVy
	 8Xz4skgGpGAF0JflORCHONOiG4FhEShrhS0IUlSdPWkU2yFES09UX2mIVzgLYXmADTOva
	 3ru4+qMF1yhrffyWloRD2JGNE+cDqBaGZxY4vMN8su952NFzTMG2iOpNTpLeQlRh6vVgZ
	 XM24zuXnpoG5ocPiqJes80iQ6Tj9PZYviiM3uthszw/43MkJM6XHQJ9VU5Dp2tDUMEE+E
	 j+7Dj1PMOiJB1h7bqHOBdeRGwVTfe6jwX/R9NcxXB0BjQyZcWuwZ59XoegWvngYtbdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riWp58PQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF0D606A33D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF0D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riWp58PQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso11237095e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368610; x=1797973410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWFQu9W2k1NNkbCxy6xY4Yw2Wi2SL9K38W9Aj1AkIPE=;
        b=riWp58PQ9od1XlNutY8oLvVUAmRrX+UoyrideDvLRsb9hw1fF2SWcOU/w8fCzF1qtv
         wfoRlzQpbPjEAG4dVcbMUoLpVCwAAK6eC9lVz4bzLwCWrBWi6FmenF2bQxDWtHc+cqF5
         ZUgO0OTpfSOFiooiiZ53CMYU9/dK4iQxTtGxXg7gM/g+Sdc1jb0fMhHKubBsbclbbgmc
         Dme7eFNdtQKaE1DhzuaOzw2L6/HA8/gtvDTmdiaqSUc0/4o/XEOPjOZnzBznoMuCTSG7
         FrO6o7N0TpQStYJ1rOt3xH7+h4fkqmjFtpMqr3gygMsA+k++q8Z5/MWpuBEPoTBvbqRn
         DR5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368610; x=1797973410;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWFQu9W2k1NNkbCxy6xY4Yw2Wi2SL9K38W9Aj1AkIPE=;
        b=i2QivWoWGeyQPqDfs+QwMpxIIQashQHqYHy2od6QCqqx7eILtsn0gJcRwRujtDDGnO
         ihWr9j10kM35doNzF/nPYq90tYIfG8v+P7Gh8TODaor9Jyt0uUT0KbA65zk853tFRnmd
         7kt7LC0t2VHBYmaaS0Oo7w8iic60QmseETgZ6qXRslggonJyW1nMZsQBl6a1FYgqgFID
         k4GSywdyGk1BfahSxeLSPQ/BqHpX8NBWJ79uNoDrpN+mXIG5pg2n8yKvHQD47XNnzCBn
         G3BEwH3vPBM7tSRdJt/7oIEK2iCE2jgz+K9vGTRFdvujljTOtG+l/2UMrMb2wFZkhkzP
         Wi0w==
X-Gm-Message-State: AB4q+uG9faGOXHm7UZ6phdt6Zhuai/l4plRBEsxh+W5Mv0+LYCKU3vsR
	zaPkTYNmQFCPsThoKvCj055uuo3B39pih5tniVjvF0CGQ1OJD2pW4pO7iLGmAw==
X-Gm-Gg: AZFdTZeQzXAY5RtQCW7daS5ABz1HoDrZ0vU+ZgMERyVn2I3rdZLT8d1SJQt9GLihX3/
	xCyOz5QrG5EiHqRD6d0iA/ivxcnywjg9yTegGbSnAgIr+uAcyFL/V7kHtF/zSKcjFN1thyagkVV
	Ctwp53C5COgOWRlCwyPmsv5+SMs6CsJAz5Ydl2Bvx5VmLydSZTWVEBs/1t38/E/3wemUCk8CTlN
	HcZMvip+rJ8IrprCXPqecP8CVNrQdyfpVVp/t6Lg0OSoxsBefy2qqMUnzty7+ElOHM+iw1PNszZ
	1luxIm/yVn1uzLOVdQ5vDBO/gc9o7Xs+p3L6sdZVxaGS/AiECfXXop46xCuFcwXuXvM0NiUC4jQ
	xChAbtY1KLlO8UbcrEjDJU+oUdqkZeZ3tqg/D80Q1+lKDqZlBN9lpbMLU4sI4iX4yc+KTYJY/Ub
	tPy//J2IprFaDhs+z2+y1OETrzuZzNjqcvSZsCrmbby3PzwXjRSDylUA2dPc/V6IMvN1MeLG5dx
	f94412gCzAwtUtmwwQlH4XEk3UYmpEOb4bAupD8bT9PlDIT37v2Hniz9p0nQmvZNlI0+2AweXvo
	jE3RyJUtbcpCMXDy/7kbb/4+v5FrLXQ5dx6Z
X-Received: by 2002:a05:600c:c0c6:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bd92d246f5mr7460065e9.21.1797368610325;
        Tue, 15 Dec 2026 13:03:30 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm269672445e9.4.2026.12.15.13.03.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:03:29 -0800 (PST)
Message-ID: <76a97eb1-a8ab-4d10-96c6-29bd252a576e@gmail.com>
Date: Tue, 15 Dec 2026 23:03:27 +0200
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
Subject: [PATCH rtw-next v2 3/5] wifi: rtw88: wow: Support pattern matching
 with 8051 chips
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Language: en-US
In-Reply-To: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

8051 chips need different code to write and clear the patterns.

Tested with RTL8821AE, RTL8812AE, and RTL8811AU:

iw phy0 wowlan enable magic-packet patterns
88:21:AE:AD:DR:ES:-:-:-:-:-:-:08:00:45:-:-:-:-:-:-:-:-:01:-:-:-:-:-:-:c0:a8:01:32

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - Use get_unaligned_le32()
---
 drivers/net/wireless/realtek/rtw88/reg.h |   6 +
 drivers/net/wireless/realtek/rtw88/wow.c | 145 ++++++++++++++++++++++-
 2 files changed, 149 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index 7be5320b4106..2d6967269999 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -239,6 +239,9 @@
 #define PBP_256			0x2
 #define PBP_512			0x3
 #define PBP_1024		0x4
+#define REG_PKT_BUFF_ACCESS_CTRL	0x0106
+#define RXPKT_BUF_SELECT	0xA5
+#define DISABLE_TRXPKT_BUF_ACCESS	0x0
 
 #define BIT_SHIFT_TXDMA_VOQ_MAP	4
 #define BIT_MASK_TXDMA_VOQ_MAP	0x3
@@ -296,6 +299,9 @@
 #define BIT_FS_H2CCMD_INT	BIT(4)
 #define BIT_FS_HRCV_INT		BIT(5)
 #define REG_PKTBUF_DBG_CTRL	0x0140
+#define REG_RXPKTBUF_CTRL	0x0142
+#define REG_PKTBUF_DBG_DATA_L	0x0144
+#define REG_PKTBUF_DBG_DATA_H	0x0148
 #define REG_C2HEVT		0x01A0
 #define REG_MCUTST_1		0x01C0
 #define REG_MCUTST_II		0x01C4
diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
index 7d5070d6b56c..6dee65f9092e 100644
--- a/drivers/net/wireless/realtek/rtw88/wow.c
+++ b/drivers/net/wireless/realtek/rtw88/wow.c
@@ -108,6 +108,78 @@ static void rtw_wow_pattern_write_cam_ent(struct rtw_dev *rtwdev, u8 id,
 	rtw_wow_pattern_write_cam(rtwdev, addr, wdata);
 }
 
+#define MAX_WKFM_CAM_NUM	16
+#define WKFMCAM_ADDR_NUM	6
+#define WKFMCAM_SIZE		24
+#define RESV_FMWF		(WKFMCAM_SIZE * MAX_WKFM_CAM_NUM)
+
+static void
+rtw_wow_pattern_write_cam_ent_legacy(struct rtw_dev *rtwdev, u8 id,
+				     struct rtw_wow_pattern *rtw_pattern)
+{
+	u32 data, rx_dma_buff_sz, page_sz;
+	u16 rx_buf_ptr, cam_start_offset;
+	u8 tmp;
+	int i;
+
+	if (id >= MAX_WKFM_CAM_NUM) {
+		rtw_err(rtwdev, "pattern index %d should be less than %d\n",
+			id, MAX_WKFM_CAM_NUM);
+		return;
+	}
+
+	rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF - RESV_FMWF;
+	page_sz = 8;
+
+	cam_start_offset = round_up(rx_dma_buff_sz, page_sz);
+
+	rtw_write8(rtwdev, REG_PKT_BUFF_ACCESS_CTRL, RXPKT_BUF_SELECT);
+
+	for (i = 0; i < WKFMCAM_ADDR_NUM; i++) {
+		/*
+		 * Set Rx packet buffer offset.
+		 * RxBufer pointer increases 1, we can access 8 bytes in Rx packet buffer.
+		 * CAM start offset (unit: 1 byte) =  Index*WKFMCAM_SIZE
+		 * RxBufer pointer addr = (CAM start offset + per entry offset of a WKFMCAM)/8
+		 * * Index: The index of the wake up frame mask
+		 * * WKFMCAM_SIZE: the total size of one WKFM CAM
+		 * * per entry offset of a WKFM CAM: Addr i * 4 bytes
+		 */
+		rx_buf_ptr = (cam_start_offset + id * WKFMCAM_SIZE + i * 4) >> 3;
+		rtw_write16(rtwdev, REG_PKTBUF_DBG_CTRL, rx_buf_ptr);
+
+		if (i == 0) {
+			data = rtw_pattern->crc;
+
+			if (rtw_pattern->type == RTW_PATTERN_VALID)
+				data |= BIT_WKFMCAM_VALID;
+			else if (rtw_pattern->type == RTW_PATTERN_BROADCAST)
+				data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_BC;
+			else if (rtw_pattern->type == RTW_PATTERN_MULTICAST)
+				data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_MC;
+			else if (rtw_pattern->type == RTW_PATTERN_UNICAST)
+				data |= BIT_WKFMCAM_VALID | BIT_WKFMCAM_UC;
+		} else if (i == 1) {
+			data = 0;
+		} else {
+			data = get_unaligned_le32(&rtw_pattern->mask[(i - 2) * 4]);
+		}
+
+		if (i % 2) {
+			rtw_write32(rtwdev, REG_PKTBUF_DBG_DATA_H, data);
+			rtw_write16(rtwdev, REG_RXPKTBUF_CTRL, 0xf001);
+		} else {
+			rtw_write32(rtwdev, REG_PKTBUF_DBG_DATA_L, data);
+			rtw_write16(rtwdev, REG_RXPKTBUF_CTRL, 0x0f01);
+		}
+
+		read_poll_timeout(rtw_read8, tmp, !tmp, 2, 200,
+				  false, rtwdev, REG_RXPKTBUF_CTRL);
+	}
+
+	rtw_write8(rtwdev, REG_PKT_BUFF_ACCESS_CTRL, DISABLE_TRXPKT_BUF_ACCESS);
+}
+
 /* RTK internal CRC16 for Pattern Cam */
 static u16 __rtw_cal_crc16(u8 data, u16 crc)
 {
@@ -238,7 +310,7 @@ static void rtw_wow_pattern_generate(struct rtw_dev *rtwdev,
 	rtw_pattern->crc = rtw_calc_crc(content, count);
 }
 
-static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
+static void __rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
 {
 	bool ret;
 
@@ -250,7 +322,54 @@ static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
 		rtw_err(rtwdev, "failed to clean pattern cam\n");
 }
 
-static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
+static void rtw_wow_set_rxff_boundary(struct rtw_dev *rtwdev, bool wow_enable)
+{
+	u16 rx_dma_buff_sz;
+	u8 val8;
+
+	val8 = rtw_read8(rtwdev, REG_FIFOPAGE_CTRL_2 + 3);
+	if (val8)
+		rtw_warn(rtwdev, "some pkts in TXPKTBUF: %#x=%d\n",
+			 REG_FIFOPAGE_CTRL_2 + 3, val8);
+
+	rtw_write8_clr(rtwdev, REG_CR,
+		       BIT_HCI_RXDMA_EN | BIT_RXDMA_EN | BIT_MACRXEN);
+	rtw_write8_set(rtwdev, REG_CR,
+		       BIT_HCI_RXDMA_EN | BIT_RXDMA_EN | BIT_MACRXEN);
+
+	if (wow_enable)
+		rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF - RESV_FMWF;
+	else
+		rx_dma_buff_sz = rtwdev->chip->rxff_size - REPORT_BUF;
+
+	rtw_write16(rtwdev, REG_TRXFF_BNDY + 2, rx_dma_buff_sz - 1);
+}
+
+static void __rtw_wow_pattern_clear_cam_legacy(struct rtw_dev *rtwdev)
+{
+	struct rtw_wow_param *rtw_wow = &rtwdev->wow;
+	struct rtw_wow_pattern zero_pattern = {};
+	int i = 0;
+
+	zero_pattern.type = RTW_PATTERN_INVALID;
+
+	for (i = 0; i < rtw_wow->pattern_cnt; i++)
+		rtw_wow_pattern_write_cam_ent_legacy(rtwdev, i, &zero_pattern);
+
+	rtw_write8(rtwdev, REG_WKFMCAM_CMD, 0);
+
+	rtw_wow_set_rxff_boundary(rtwdev, false);
+}
+
+static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
+{
+	if (rtw_chip_wcpu_3081(rtwdev))
+		__rtw_wow_pattern_clear_cam(rtwdev);
+	else
+		__rtw_wow_pattern_clear_cam_legacy(rtwdev);
+}
+
+static void __rtw_wow_pattern_write(struct rtw_dev *rtwdev)
 {
 	struct rtw_wow_param *rtw_wow = &rtwdev->wow;
 	struct rtw_wow_pattern *rtw_pattern = rtw_wow->patterns;
@@ -260,6 +379,28 @@ static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
 		rtw_wow_pattern_write_cam_ent(rtwdev, i, rtw_pattern + i);
 }
 
+static void __rtw_wow_pattern_write_legacy(struct rtw_dev *rtwdev)
+{
+	struct rtw_wow_param *rtw_wow = &rtwdev->wow;
+	struct rtw_wow_pattern *rtw_pattern = rtw_wow->patterns;
+	int i = 0;
+
+	rtw_wow_set_rxff_boundary(rtwdev, true);
+
+	for (i = 0; i < rtw_wow->pattern_cnt; i++)
+		rtw_wow_pattern_write_cam_ent_legacy(rtwdev, i, rtw_pattern + i);
+
+	rtw_write8(rtwdev, REG_WKFMCAM_CMD, rtw_wow->pattern_cnt);
+}
+
+static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
+{
+	if (rtw_chip_wcpu_3081(rtwdev))
+		__rtw_wow_pattern_write(rtwdev);
+	else
+		__rtw_wow_pattern_write_legacy(rtwdev);
+}
+
 static void rtw_wow_pattern_clear(struct rtw_dev *rtwdev)
 {
 	struct rtw_wow_param *rtw_wow = &rtwdev->wow;
-- 
2.56.1

