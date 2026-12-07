Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677843;
	b=46xftru/OZVes1sb/TrobVq0vwxNF8ZsBzpEOx1Uv534C7NE6ODJAtA7BF10p+ZzPlAH
	 /8gVqldGhsI6tnheQzaFl5FZBn1wUqkKYIwZejdZBNtPoIUA6jAflZPu1/paW66qehYNR
	 JJCxumELZAcMs3H98N9jw2iixaJiq94QE7yHogak1h+OohLp0wKI6NfkT8MwgkjvraHs1
	 izocSK6WD50e7o8SCWw8PU6nCIi1RbC6PpK+WWVoEG69awImGhlghG6eMxxx7jhY3cRxh
	 vMg33TtXkNwmEfvaSbATbJyKN6TK4esPoOrfq22JuyI6LyWJ/b0z1C7972sdKznEexQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ofKw+r2SEzHHLofsdFAG0ixLxEf6UGTFYgEnFsNm+RE=;
	b=S25kHe8kHkJv5oRbLI3SYYhxL22oLtsLZBCUPGUknnFqJtG7rv9+EOGOrZzGGDDzwwx3
	 HFKnfSzXysv3TobBW6gkO4mn7RyMy5EVGGIickJp5YPeBeWib5Eiju15K9cuNTBQWTufj
	 dm7mFOXPbS7tSDEqRBJOY6wDQOt2sMvjnpCaitNJ1p5wKf5ngrAPJYqj/r+4aEUWv0Q+3
	 KFqWRcVmo3BiB5lC+RAMWhSY987fiVHEqcTwm4+1cbqROvL5FDkp3NjkzuhPpN9NLfVsd
	 qRffC+iwDDXoyBJlB0SWXpq1g9QpKmuePGQjOhTbn6dtUt0wz/bD0+YCYKCChBNlxBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QqkvxQc;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A627B606A33A
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A627B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QqkvxQc
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo201341f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677841; x=1797282641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ofKw+r2SEzHHLofsdFAG0ixLxEf6UGTFYgEnFsNm+RE=;
        b=0QqkvxQcAL4TMXQigFwjmdXy0hOAgYfjYCQcBmhTc0bxIC5dnpD71ldsV82qT8aqBC
         x8OiMGy+OojhOBmtR093ME4O/W+JdKSUdDoYwhxtoanldtI0kWSWlVmqe3/BxyGt063g
         8qNKn/+Nnp8zkznyEO3QGyk6GWemQt+6gELixwTv9NSy1kkGpzGkbPB4WTeh8Dsbod8F
         ZwVrwdITHQb4ferP64Q9K+JEQ49gBK4t76uV34YOTxGlbduhNPxEbxGPcb+8fXM8IVnn
         rGQM6Jy1q7fl+g6KKFPtd+1nVbWVo8w4pNDbHCgsGWAAed1w9HD/yUjWtXZMnD1k4BgM
         hWGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677841; x=1797282641;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofKw+r2SEzHHLofsdFAG0ixLxEf6UGTFYgEnFsNm+RE=;
        b=bEhafBDN3boogifXSTGXBKbgAPsoq5Garov9vvn4WE3GM/sxVw8+xBtw6y549oHDn9
         dO/Z8cWXdtXkB5VoJobC+T8rbxb6Oj64pCMyp8EBtqT2fSjztAIub+i7Y7ol29XFONO/
         Bc1IkXlaaBg+CkcSZADepHRloTQ7dGUxP6sZdMtKyG4xcweT2TFAXATo1/ZUJKLYZJ5L
         FHoC7kGzOIeQ5n29mBh9JiEqI1LXn21NVz6JXNsndufoUTKl3d0KuquDcwJz4Jk0iioP
         +wC/5u7qinCJjz4XIKzXPFj0QKzs1WbwdBV32FhcBRkKqmbIaUPVaFqIpmVMspAFQbyQ
         +3hw==
X-Gm-Message-State: AB4q+uF/EbAuyVMrIVrSforVqAPJ4iV1gR74Gjh1Ko/a3kejAwdobYJP
	qkxpb8OYZSFqjIW5GRtFdxpv+6DDbrpKlsnHywWWQEOB2C5/Bi8Jcm+OPWuv7g==
X-Gm-Gg: AZFdTZd9J7vb3zTwY06aNmX0eM5CFSDvLX7uwsPqc0nnmU6NOspQ/hHmqY3lhRyZ0SB
	syB7Oqhq991RUpS7Z/dyYnnskRE/sUD6EU8gMwjz3+lfOrggVZJC8S+FAypO+HShPac02LJt+96
	roJU6jMkbC0VCQ8JcQ38URF92zOyudSVUAx599ew6vpXQJSXpWnT6DVDW4GuiamSxj/p+eQ8aJl
	Uv74f7QlVKuFiRirX5gt1A6YMZ0jPXwpwkp8SsGRul0kKq/iMvqsNtWhhBjUp1+GhPd55w1DvDl
	4hkhmiiI6Z2UUSb/FbxGCYKAs+6j761Mu9qId+Uq6Z4wECuHX6apNlpnXB0UbCMgNj0bs2voOnm
	xOliia42fvroY1gNYpCmqzR/hjC2OWcA2doKlJIjEe4JIBFsQVtB5HYnmvIqNialNOHsvkyrit3
	rb9VqTXwoK5D/T6nIT93m//ZXosy4CKa/6JDbK208ivtmVXuGdE4uFCAm7MtPZ96ppOy6LMtiCC
	1XTbros2oPvzf/JIylMbP9cwGuvvQDZYyZBUOiqrYvScqiYrbO+cBtg6WL5c/QB3q4i09XzPo9e
	plTxlp8TLeahkd5SBfhO3kz29drqxDX5ZX9tvA==
X-Received: by 2002:a05:6000:5c6:b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4dd80ec148amr1334682f8f.6.1796677840826;
        Mon, 07 Dec 2026 13:10:40 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm3189553f8f.42.2026.12.07.13.10.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:10:40 -0800 (PST)
Message-ID: <79fdfdc5-d97a-4d41-abe8-74cb85249ee1@gmail.com>
Date: Mon, 7 Dec 2026 23:10:38 +0200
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
Subject: [PATCH rtw-next 3/5] wifi: rtw88: wow: Support pattern matching with
 8051 chips
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
Content-Language: en-US
In-Reply-To: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

8051 chips need different code to write and clear the patterns.

Tested with RTL8821AE, RTL8812AE, and RTL8811AU:

iw phy0 wowlan enable magic-packet patterns
88:21:AE:AD:DR:ES:-:-:-:-:-:-:08:00:45:-:-:-:-:-:-:-:-:01:-:-:-:-:-:-:c0:a8:01:32

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/reg.h |   6 +
 drivers/net/wireless/realtek/rtw88/wow.c | 148 ++++++++++++++++++++++-
 2 files changed, 152 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index d73216f31e43..554858085a4c 100644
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
index 5df94ce047f8..fc9240412d0e 100644
--- a/drivers/net/wireless/realtek/rtw88/wow.c
+++ b/drivers/net/wireless/realtek/rtw88/wow.c
@@ -108,6 +108,81 @@ static void rtw_wow_pattern_write_cam_ent(struct rtw_dev *rtwdev, u8 id,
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
+			data = rtw_pattern->mask[(i - 2) * 4];
+			data |= rtw_pattern->mask[(i - 2) * 4 + 1] << 8;
+			data |= rtw_pattern->mask[(i - 2) * 4 + 2] << 16;
+			data |= rtw_pattern->mask[(i - 2) * 4 + 3] << 24;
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
@@ -238,7 +313,7 @@ static void rtw_wow_pattern_generate(struct rtw_dev *rtwdev,
 	rtw_pattern->crc = rtw_calc_crc(content, count);
 }
 
-static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
+static void __rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
 {
 	bool ret;
 
@@ -250,7 +325,54 @@ static void rtw_wow_pattern_clear_cam(struct rtw_dev *rtwdev)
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
@@ -260,6 +382,28 @@ static void rtw_wow_pattern_write(struct rtw_dev *rtwdev)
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

