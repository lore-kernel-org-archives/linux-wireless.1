Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986898;
	b=vN+TfCwQ48P5nVNP8Z0KZ9PTVUPPDWrUH5uOV7ZH1KelVQUih9TrHuTGwhn6IhE7JNb8
	 2mch6HCnb7mDdAFFQJobbexw2LQU2VRGZ5yMQXaD9aSacUlnEo8Jieq8kb+J/2s8Vw8k6
	 k3ogVz+aV7R/yqFkXRBLqceJJ9gJw437GG1iGyI4CdazpW3yzf5XmLAlAplMwg4BakepO
	 3j5YQYaCX4e4wqveqHTojlSvVIzqJEHsEZ0B8kRqjOrXn69pjwn6L8kwuGfE3YR+qy/8c
	 CeSOnuuDeq+ykHO5plms9j0Q/LWxBfWnDTUgCDgSlOIOhtJP8OBwqxuLKwtMl/mGyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KbLYoSfyeij89VddTq+xq+HQOK/2Fh+Vjzz6a6IV3IQ=;
	b=3TToBO2q95DyR0FGav0U2iBrHKElWsZtOHnh9VM8JajtlLj2r8GFpVnS8KljAhey/NKi
	 5uoK8nY4fOQgUS19dy5M4nEOsjCh/qy8qDTyJ4CcDaD/2WK8YHOwtUCgS1QcFYiauRZ1r
	 v9CtJPSGhFIafVUTtxeWO2vhju10wWzpwegR6Nt5522n9OIzPYs3uo9HMXWN+kn5tFpvy
	 iyHlI1CLkFVTNxo4vn+Zkt4VeDGhlrDOqcMyjbKKyDsY9YI6GqHOYDpDz12OQWtiMEnBi
	 7v/2bYNQrYvjs6GVLxpqOr3PGyrS9ULHEjpyUaxChqZ40uPQdSskGtmG6eMUHOkGukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSn4zjoY;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F4A606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 11:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSn4zjoY
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3edaso324072f8f.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 03:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796986897; x=1797591697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbLYoSfyeij89VddTq+xq+HQOK/2Fh+Vjzz6a6IV3IQ=;
        b=rSn4zjoYGXIcWFD2PnvODOkjM0UHzwHYpxw087ZRYeZr3s/5e/q70ns4q1ZyHnQt+R
         J7j82lVXJL0wtcvng/DiAFYlxktOTaG4ZLjWGosQMqZKniiAUr2zOLIsXe8vbbHeRLBq
         sN9/puc+kQ5yXVXCSqpMpGcNjX6CUVz4JU/wvQsU7xdZohKUMItra2IC0UzpFd3kBk0/
         CXlXW9oE0skYiA7Z6yv6odzB/sNpq2s2ojlhzesXf7HoU/2yqdSc6J5BssxTKPbSrYEq
         dyQA4CxvllDqOfUTTB+dV1zAIM9HNeXwihZMasDLtDAB1GjHQBAlmbmvBTLQ0+yS0J9f
         YkyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986897; x=1797591697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KbLYoSfyeij89VddTq+xq+HQOK/2Fh+Vjzz6a6IV3IQ=;
        b=1y/r4DDnMA2RKZc5kSVGo0Y6HYcTnPvp70ACuqELvWmF/ycanK1HT/IpfHsajFijRP
         X91lcYXb0zzNlbHNjeQZg9AsHzUu2CM/d7831Be0bkZvlDaKyzwyIP8TFBbCUfyWOVBP
         PiOls9JcP9l4aH8iUDljFRr6/7n7GmXJ/YIpFWPfUq4MTcYS2Ko2YccweXakySlrVr33
         2MoKctKSeqyHY9lPXmg0MjMpNuHlMLHgR6WoHyOIbcgLVvoZcHihRN/9fgA/DRFdrsWJ
         b4PM5OdJyldEkh5yE/X4tgzz2/LCaI4o0tX7kn2nlpjpTEc2rjyzfW4ekb+cfCzxKd8q
         e3ZQ==
X-Gm-Message-State: AB4q+uGQi4E1lgLmUeBVIpbiXIliGmb9ckDoX5/WBXImsbytdjMUI1Q2
	2fIpX5GUldfwo++xljGFP1KdOP1vJiQ7InG1v4KX5VWuYPWbdm7tWYyW
X-Gm-Gg: AZFdTZdaUlOQetm5UVuldSZbxZJdJBPqxIfHMiLm5Dmeyxjhr81HRe+4mw4plIDG7vi
	qkJFs6W2QKHVtk03KyomwARWXsHaeOAZKIvCTcqHXi6tF4rkngeC6f3pEXvELNfTAILOX4+3G+F
	YdZJ99/1Hled1j9lM6VqlMPIGeY7dJVguM5wbHrN0Uk7mJK2tc4owI63mD+UE2aCzkBJTjsF8K+
	v1iIxXQX/yobuef3jPhNQmWYns9ODs22TlQWnGkAjYu9G9PzWWp+cLlbKtDLHL0Ya0z/Ib29lAw
	WLqiOJmt+vKJ8YrxjyJmRvFSOY+DzL9KBhen64LS5aOjgohmrYyk1VryldAD3TXf3kD+Ay2TRxC
	UvhValZlE9HEg3bjIVzokP6daxtkBrvdbyCboZgK7V7+JnTtxOyK1zTzX7nPXJNq79Yd4EQOMKq
	vw+guLzHcMf74U2gdDQcIkbswECCeAkzFPo0TLSENFhsC9lZW8AHm99pM1bxpfhIkWPulA822iO
	xLqJ/xVE67laYEnFCFj7GYKm2Uqb6WWsIf61gyvH7ZygO602J2Buwt/1de+HybHcTvloFPQ8AsS
	UJrRHP6Wgt0NI+0nbvkwvtozdl1u1Ko/0fX51/2aC5dDPJecFqHEPwSF1pvJhybT+w==
X-Received: by 2002:a5d:5d04:0:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4e393436a4cmr2449352f8f.20.1796986896894;
        Fri, 11 Dec 2026 03:01:36 -0800 (PST)
Received: from zenbook14 ([212.104.185.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm6371793f8f.39.2026.12.11.03.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:01:36 -0800 (PST)
From: HexTheCode <alopezgarcia380@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org,
	HexTheCode <alopezgarcia380@gmail.com>
Subject: [PATCH wireless-next 2/3] wifi: rt2x00: rt2800mmio: reset a stuck DMA engine before enabling the radio
Date: Fri, 11 Dec 2026 12:01:13 +0100
Message-ID: <20261211110114.21557-3-alopezgarcia380@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211110114.21557-1-alopezgarcia380@gmail.com>
References: <20261211110114.21557-1-alopezgarcia380@gmail.com>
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

When a DMA engine gets stuck (for example because the MCU was put to
sleep in the middle of a transfer), WPDMA_GLO_CFG stays busy forever.
rt2800_enable_radio() then fails in rt2800_wait_wpdma_ready(), before
rt2800_init_registers() is reached, so the DMA index and PBF resets in
rt2800mmio_init_registers() never run. Neither a hardware restart nor
a module reload can recover the device, only a power cycle.

On a stuck RT2790, disabling the DMA and resetting the DMA indexes is
not enough (WPDMA_GLO_CFG stays at 0x6a), but resetting the PBF through
PBF_SYS_CTRL releases the engine (0x60, TXRXQ_PCNT back to 0). After
that, reloading the driver works again.

Do that in rt2800mmio_enable_radio() when the DMA is busy, before
waiting for it, and print a warning.

Tested on a RT2790: the sequence was first applied by hand on a hung
device, then in a debug build that, with the fix from the previous
patch disabled, recovered a hang in about 3 seconds through
ieee80211_restart_hw(). This function is also used by rt2800soc, which
I could not test.

This patch was developed with the help of an AI coding assistant, see
the cover letter.

Signed-off-by: HexTheCode <alopezgarcia380@gmail.com>
---
 .../net/wireless/ralink/rt2x00/rt2800mmio.c   | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2800mmio.c b/drivers/net/wireless/ralink/rt2x00/rt2800mmio.c
index 45775ecdf..365c49ee3 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2800mmio.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2800mmio.c
@@ -777,8 +777,49 @@ EXPORT_SYMBOL_GPL(rt2800mmio_init_registers);
 /*
  * Device state switch handlers.
  */
+/*
+ * A DMA engine that got stuck (e.g. because the MCU was put to sleep in the
+ * middle of a transfer) keeps WPDMA_GLO_CFG busy forever. Then
+ * rt2800_enable_radio() fails in rt2800_wait_wpdma_ready() before reaching
+ * the PBF reset in rt2800mmio_init_registers(), and the device can only be
+ * recovered by a power cycle. Reset the DMA indexes and the PBF here, which
+ * releases the engine, so a hardware restart or module reload recovers it.
+ */
+static void rt2800mmio_unstick_dma(struct rt2x00_dev *rt2x00dev)
+{
+	u32 reg;
+
+	reg = rt2x00mmio_register_read(rt2x00dev, WPDMA_GLO_CFG);
+	if (!rt2x00_get_field32(reg, WPDMA_GLO_CFG_TX_DMA_BUSY) &&
+	    !rt2x00_get_field32(reg, WPDMA_GLO_CFG_RX_DMA_BUSY))
+		return;
+
+	rt2x00_warn(rt2x00dev, "WPDMA stuck busy [0x%08x], resetting PBF\n",
+		    reg);
+
+	rt2x00_set_field32(&reg, WPDMA_GLO_CFG_ENABLE_TX_DMA, 0);
+	rt2x00_set_field32(&reg, WPDMA_GLO_CFG_ENABLE_RX_DMA, 0);
+	rt2x00mmio_register_write(rt2x00dev, WPDMA_GLO_CFG, reg);
+
+	reg = rt2x00mmio_register_read(rt2x00dev, WPDMA_RST_IDX);
+	rt2x00_set_field32(&reg, WPDMA_RST_IDX_DTX_IDX0, 1);
+	rt2x00_set_field32(&reg, WPDMA_RST_IDX_DTX_IDX1, 1);
+	rt2x00_set_field32(&reg, WPDMA_RST_IDX_DTX_IDX2, 1);
+	rt2x00_set_field32(&reg, WPDMA_RST_IDX_DTX_IDX3, 1);
+	rt2x00_set_field32(&reg, WPDMA_RST_IDX_DTX_IDX4, 1);
+	rt2x00_set_field32(&reg, WPDMA_RST_IDX_DTX_IDX5, 1);
+	rt2x00_set_field32(&reg, WPDMA_RST_IDX_DRX_IDX0, 1);
+	rt2x00mmio_register_write(rt2x00dev, WPDMA_RST_IDX, reg);
+
+	rt2x00mmio_register_write(rt2x00dev, PBF_SYS_CTRL, 0x00000e1f);
+	udelay(10);
+	rt2x00mmio_register_write(rt2x00dev, PBF_SYS_CTRL, 0x00000e00);
+}
+
 int rt2800mmio_enable_radio(struct rt2x00_dev *rt2x00dev)
 {
+	rt2800mmio_unstick_dma(rt2x00dev);
+
 	/* Wait for DMA, ignore error until we initialize queues. */
 	rt2800_wait_wpdma_ready(rt2x00dev);
 
-- 
2.56.1

