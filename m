Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680264;
	b=trT78sFy+94Y301z8+4q2qMKn/kHoaB2fYqsk9KtOuolSMaQSR9HldIQ7mYs3z6PfJTi
	 i1m1IHyfsdsgNHdMEa0wcaht3L/9PxTA5IBa6TnAh/Xq3FyaVB3ti/4da42mSyODX4UoU
	 Y7mHExr/gRwj9j/JdYIafRPNxoOSy/Pi1uskO28LxWHlWZm08BERG9g3MfwVMdfDXHXsL
	 910vJcvkWw+eceOgqsjsUCPX8DlHKlMYVfOpxPgy9dBUsn4vScJER/kAmPCf50tKod1Zn
	 /fQa95bpvjN1hLmY74DQkI/3ntmMRlciFXkMS4npKJ7/Nk4cqo0yG14cKJ+eB4bFx+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=z/E6h5KKmX1KM9VIFYKnsxSeCgGBNzOBXsWlKZB7q4c=;
	b=bJV3hFP+vq0v+qFfct7v2eNNqRXAsS0J6I6/0iRDjZgiLYcUYU7HIpnubWHtWvZtXA/q
	 0q1LIhn+8kJvOyCCsO9nzf2vMqcLHlXPOySXtDP+tjzZX6TiIAYJNm6h1cOGdfaoiD8RL
	 cPte4Q35tvWJwNdW6XwTzw895Gu83OK9cgUmUehUddQPhdzEyyKuXJXWl6yMBHb+BUrXR
	 iVN3YgAC2zi+ohvUoK/vU141+Vb9gYmOp0i+XbY0SqsqzDycQ8NSHI9Xla8IDEAQDlynT
	 ToAkPQ1/Dk4IXa++ZnBqwNBM1mviAwEs3mjPQbMtrBiQ6ondxlYkSPdDEm+KRmVGpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAbP3V2g;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B32606A31C
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B32606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAbP3V2g
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so26151035e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680262; x=1797285062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z/E6h5KKmX1KM9VIFYKnsxSeCgGBNzOBXsWlKZB7q4c=;
        b=FAbP3V2gFmZq0VDn9kwiR3VMz7HQp0r+HG0H5TLX4H6LqAWQ2Ihy+wngrwYlAzodoP
         gLaKiRdLn2mYMjXQ6VkYkeo2OBIkhMqQGmIjU/09L8iYxUhtf0/qcGPNczTv1VcpN/Yx
         D6TLDqFCyvfd3GAB9de8cXl7Ti9d1wV6j+Lhvy5TOdRErpnBbsfDAJontnj5vTobYaV6
         jD6J80ks1UWJLgVAtnukkePiYpfkQXLeNSH+i/dU/dZjOYS8oldosLIDr3HW0zQYlNRP
         /9JjjVkBR7h8f4wyPWaudbpAGAXCEK7Egsn/9REqN8+mnUKV2Ai2oXC5+uMsd/j8zfTS
         MCGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680262; x=1797285062;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/E6h5KKmX1KM9VIFYKnsxSeCgGBNzOBXsWlKZB7q4c=;
        b=ePlVK+y2Tt9RK0D7LIEX/8XMOYrENV+QamHZmfQOJwX8FAr2/WjVyKtMZjQVzmwplD
         CL+O50QRmf4vyHHTw7utNqPL34y6QEkkGWKB9aa2vQXdOBg3bKYwDxFjG62/toeEML8c
         SJXnSdx4R6GRR4LZ7d9L+0L/9+1S+Bovpp6NC6mTO5/uMY35XfpfTM7OZX5yr/rr3mkT
         UnQrPHDPO5ec0un8xKg41+hPV7HJrQ0RncV2nYv15IPnmSYQ04RW5lpR3Rhuf70UvoXn
         aMrF3L8QP6I+69j00XTBsuTucZ5KSsbbJ+FPgA+M40qF3xTDT0ZQobTslxjxVWGVYxBa
         i8ng==
X-Gm-Message-State: APuU4Z9+/Wm0+FtknSXd8xHDewpcEiXji262pAw9JaEfOO3Zp4D08MNd
	Uvly4F+px8gzwC87YAgA6Pc0/xA/mJRMBIR4HNEHLHM08HwOnnSx6snRp6tjow==
X-Gm-Gg: AZFdTZcSZCWOxKfD6bnxPL0DZsf0MabbON0hGFyXgSz5W23eZH6vXltbULJS0T8jqTw
	JdSwIuQ6gpCjYJuwDEF8UZlPYoBFiqcs8Ycz7tkDgNe9d1iL/6mnHXSvu0SUBPkZMiy3uPbS1XC
	Q0SJZHXQ+21XzvElfTiTVNVv++h4PnG97/db2ui4x2WWW6l/kY4i+GsGpQQbz07splcKp87Noog
	1YbRyKv34CcdRQ9NsgxMD9RbOObJDTJA8z2ew8o4cLGFFY/XyMdev9kWy/rFAJlFHtg/35fUB72
	nCXnj0A/FZafdH4SAbkQEk8y9jKwIAJhIyhdZT5jTsqmYSRM9pAHNrpPX5v7gpZvP6/JvqDrocB
	zkRmJk27alv7oR6QelDMSWjM6NY1dAA1xdtKNt8OHf5Iez6TXvlSOx9PRkinhfU03iffaiSgNox
	AgyZ5AhLwyOl++BL4AB/7lqgWIq3SuM81oMWxyMWzgmI2Zse5KIOPsyngqvQs9uS+Jq8a8LlLYt
	iOikZ4ttln08C4tRZJPGbPlaJKS60xkZqXJgfgNEs535aCI6NypsSKTYhydhqN0OIUwmldhTQxs
	QgSlRUyjMemJG0leadrGr2CYUGVsz+peWPgS
X-Received: by 2002:a05:600c:4746:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bbeb8f8a2emr242279855e9.33.1796680262068;
        Mon, 07 Dec 2026 13:51:02 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c12652sm18562475e9.5.2026.12.07.13.51.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:51:01 -0800 (PST)
Message-ID: <a7e88cc7-5bea-4889-88a2-7b866a794f6b@gmail.com>
Date: Mon, 7 Dec 2026 23:51:00 +0200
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
Subject: [PATCH rtw-next v2 5/5] wifi: rtw88: pci: Handle more RX interrupts
 for RTL8821AE
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Content-Language: en-US
In-Reply-To: <a3e4d1f4-5376-4cd2-b000-06cd9b91c9a7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

RTL8821AE can raise IMR_RDU (RX descriptor unavailable) and IMR_RXFOVW
(RX FIFO overflow). If they are not handled, RX stops. Based on the
vendor driver and rtlwifi, the way to handle these is the same as the
normal IMR_ROK, so do that.

Move irq_mask from struct rtw_pci to struct rtw_pci_gen in order to
enable these new interrupts only for RTL8821AE and RTL8812AE.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
Perhaps moving irq_mask is not necessary. The RTL8822CE, RTL8822BE,
RTL8821CE, RTL8723DE, and RTL8814AE vendor drivers enable these
interrupts, so maybe they can be enabled for all the chips.

v2:
 - No change.
---
 drivers/net/wireless/realtek/rtw88/pci.c     | 41 +++++++++-----------
 drivers/net/wireless/realtek/rtw88/pci.h     |  3 +-
 drivers/net/wireless/realtek/rtw88/pci_old.c |  7 ++++
 3 files changed, 28 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 9e022cff2e83..6fa4c90e1712 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -375,20 +375,6 @@ static int rtw_pci_init(struct rtw_dev *rtwdev)
 	struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
 	int ret = 0;
 
-	rtwpci->irq_mask[0] = IMR_HIGHDOK |
-			      IMR_MGNTDOK |
-			      IMR_BKDOK |
-			      IMR_BEDOK |
-			      IMR_VIDOK |
-			      IMR_VODOK |
-			      IMR_ROK |
-			      IMR_BCNDMAINT_E |
-			      IMR_C2HCMD |
-			      0;
-	rtwpci->irq_mask[1] = IMR_TXFOVW |
-			      0;
-	rtwpci->irq_mask[3] = IMR_H2CDOK |
-			      0;
 	spin_lock_init(&rtwpci->irq_lock);
 	spin_lock_init(&rtwpci->hwirq_lock);
 	ret = rtw_pci_init_trx_ring(rtwdev);
@@ -484,15 +470,17 @@ static void rtw_pci_reset_trx_ring(struct rtw_dev *rtwdev)
 static void rtw_pci_enable_interrupt(struct rtw_dev *rtwdev,
 				     struct rtw_pci *rtwpci, bool exclude_rx)
 {
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
+	u32 imr0_unmask = exclude_rx ? IMR_ROK | IMR_RDU : 0;
+	u32 imr1_unmask = exclude_rx ? IMR_RXFOVW : 0;
 	unsigned long flags;
-	u32 imr0_unmask = exclude_rx ? IMR_ROK : 0;
 
 	spin_lock_irqsave(&rtwpci->hwirq_lock, flags);
 
-	rtw_write32(rtwdev, RTK_PCI_HIMR0, rtwpci->irq_mask[0] & ~imr0_unmask);
-	rtw_write32(rtwdev, RTK_PCI_HIMR1, rtwpci->irq_mask[1]);
+	rtw_write32(rtwdev, RTK_PCI_HIMR0, pci_gen->irq_mask[0] & ~imr0_unmask);
+	rtw_write32(rtwdev, RTK_PCI_HIMR1, pci_gen->irq_mask[1] & ~imr1_unmask);
 	if (rtw_chip_wcpu_3081(rtwdev))
-		rtw_write32(rtwdev, RTK_PCI_HIMR3, rtwpci->irq_mask[3]);
+		rtw_write32(rtwdev, RTK_PCI_HIMR3, pci_gen->irq_mask[3]);
 
 	rtwpci->irq_enabled = true;
 
@@ -1171,6 +1159,7 @@ static u32 rtw_pci_rx_napi(struct rtw_dev *rtwdev, struct rtw_pci *rtwpci,
 static void rtw_pci_irq_recognized(struct rtw_dev *rtwdev,
 				   struct rtw_pci *rtwpci, u32 *irq_status)
 {
+	const struct rtw_pci_gen *pci_gen = rtwpci->gen;
 	unsigned long flags;
 
 	spin_lock_irqsave(&rtwpci->hwirq_lock, flags);
@@ -1181,9 +1170,9 @@ static void rtw_pci_irq_recognized(struct rtw_dev *rtwdev,
 		irq_status[3] = rtw_read32(rtwdev, RTK_PCI_HISR3);
 	else
 		irq_status[3] = 0;
-	irq_status[0] &= rtwpci->irq_mask[0];
-	irq_status[1] &= rtwpci->irq_mask[1];
-	irq_status[3] &= rtwpci->irq_mask[3];
+	irq_status[0] &= pci_gen->irq_mask[0];
+	irq_status[1] &= pci_gen->irq_mask[1];
+	irq_status[3] &= pci_gen->irq_mask[3];
 	rtw_write32(rtwdev, RTK_PCI_HISR0, irq_status[0]);
 	rtw_write32(rtwdev, RTK_PCI_HISR1, irq_status[1]);
 	if (rtw_chip_wcpu_3081(rtwdev))
@@ -1235,7 +1224,8 @@ static irqreturn_t rtw_pci_interrupt_threadfn(int irq, void *dev)
 		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_VI);
 	if (irq_status[3] & IMR_H2CDOK)
 		pci_gen->tx_isr(rtwdev, rtwpci, RTW_TX_QUEUE_H2C);
-	if (irq_status[0] & IMR_ROK) {
+	if (irq_status[0] & (IMR_ROK | IMR_RDU) ||
+	    irq_status[1] & IMR_RXFOVW) {
 		rtw_pci_rx_isr(rtwdev);
 		rx = true;
 	}
@@ -2044,6 +2034,13 @@ const struct rtw_pci_gen rtw_pci_gen_new = {
 	.rx_napi = rtw_pci_rx_napi,
 	.dbi_read8 = rtw_dbi_read8,
 	.dbi_write8 = rtw_dbi_write8,
+
+	.irq_mask = { IMR_HIGHDOK | IMR_MGNTDOK | IMR_BKDOK |
+		      IMR_BEDOK | IMR_VIDOK | IMR_VODOK | IMR_ROK |
+		      IMR_BCNDMAINT_E | IMR_C2HCMD,
+		      IMR_TXFOVW,
+		      0,
+		      IMR_H2CDOK, }
 };
 EXPORT_SYMBOL(rtw_pci_gen_new);
 
diff --git a/drivers/net/wireless/realtek/rtw88/pci.h b/drivers/net/wireless/realtek/rtw88/pci.h
index b0216ab7a134..9eaf8bb5dd72 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.h
+++ b/drivers/net/wireless/realtek/rtw88/pci.h
@@ -230,6 +230,8 @@ struct rtw_pci_gen {
 		       u8 hw_queue, u32 limit);
 	int (*dbi_read8)(struct rtw_dev *rtwdev, u16 addr, u8 *value);
 	void (*dbi_write8)(struct rtw_dev *rtwdev, u16 addr, u8 data);
+
+	u32 irq_mask[4];
 };
 
 struct rtw_pci {
@@ -240,7 +242,6 @@ struct rtw_pci {
 	spinlock_t hwirq_lock;
 	/* Used for PCI TX ring/queueing, and enable INT. */
 	spinlock_t irq_lock;
-	u32 irq_mask[4];
 	bool irq_enabled;
 	bool running;
 
diff --git a/drivers/net/wireless/realtek/rtw88/pci_old.c b/drivers/net/wireless/realtek/rtw88/pci_old.c
index dbf6ebbd506f..6a64d34f1284 100644
--- a/drivers/net/wireless/realtek/rtw88/pci_old.c
+++ b/drivers/net/wireless/realtek/rtw88/pci_old.c
@@ -557,5 +557,12 @@ const struct rtw_pci_gen rtw_pci_gen_old = {
 	.rx_napi = rtw_pci_old_rx_napi,
 	.dbi_read8 = rtw_pci_old_dbi_read8,
 	.dbi_write8 = rtw_pci_old_dbi_write8,
+
+	.irq_mask = { IMR_HIGHDOK | IMR_MGNTDOK | IMR_BKDOK |
+		      IMR_BEDOK | IMR_VIDOK | IMR_VODOK | IMR_ROK |
+		      IMR_BCNDMAINT_E | IMR_C2HCMD | IMR_RDU,
+		      IMR_TXFOVW | IMR_RXFOVW,
+		      0,
+		      0, }
 };
 EXPORT_SYMBOL(rtw_pci_gen_old);
-- 
2.56.1

