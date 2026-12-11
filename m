Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986899;
	b=4hiiLdBaYzcZQ5dgTiLD9SnAnEO7IHyPb17U0P4yGZ6nFYj/X8NAmnCCbVg2/6dSUMZS
	 j4E1JqocOcm0sn3+kFOSuCcraWZm1Un2Icwd1vACvx2i6BB0Qm8TLzq0s1Fj2DVlbdilQ
	 AvoeINXI+3Ow04nqfW0zLOxM/Dv58Afh65MuZPALgJ/cumkwKtCtAFYb/JKzx3b/faKI1
	 UarjWBhppgvBVViYZ3n7acs5t80OjnUcj9xTpratoSufN7v9ElUKsTUanVuaGO55iOMFQ
	 U2NeJrWTwtrMBCZbYprWJBf/+DJI186/LIFfaB6LoNWiX4UCfziARKCnqQMmCvS/JJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1QNqtseNpiyAx61SE8ZPdARfWxU4F3nFyhcYE7LU2/E=;
	b=pr0OKQEJ0P13OgMKYn7cqDy1HU0ny0qPbhVo276xA8gthW+7f/ZJNp2Un5DsfCbRmvTv
	 mJGCWG5exORN0n1//U1H39j0KJ5YfFWg8xFjLnR4HV+BOuYrHcKqhoB1+6vtX9wJidXcT
	 YxQ0bNXP30a+SDt4XLY4lv539ukrN6OTrYbOXrapHKr5LKxBJJQVcMWMP0Yr7Ayed92YY
	 ZULL/x0MJNWotiSJdW6A19qSlqYz1X1tnri75DK0xi0cu+p/xGwxL2FeClNxrxqlpH+UA
	 Di9uhx04w6j/xO8Ei7n1+Q32OT1cOvmjy2VPaUK7AFgWreeKoOVXX1dl3uZVgsaPv/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN91qQi1;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1A7606A684
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 11:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1A7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN91qQi1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso435259f8f.2
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 03:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796986898; x=1797591698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1QNqtseNpiyAx61SE8ZPdARfWxU4F3nFyhcYE7LU2/E=;
        b=KN91qQi1my2SD1SH7RICOqSlNqO/CLcy8r9RpkZ/5EN3J1ntb477OwelN/QsuF7lH5
         1IBGR2ZaXjkFnP9LgOqm2/V4jFiOo3HdVuuIhEf4I1BTce+m4WcFvXS3pSOlmXsI+SUk
         NMfKSyII0ALVWS82ORFyMh5OJY2Sty0M3xBssiXO69wKOoaSfONf7zCMXR3DbF2e8W4S
         j5Td0YrADVDbKxa/flVUEjyFhZHKPKrtkx+MJH1ycnrgZvOYwqFMGhu4rHkYA8Opr1cF
         y5TLvWlF3DnQqf9hb1UbHYqgRSysTJ+48FF6CTjLCBncJPay0DyHsqBcOao92hv5eRET
         4zZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986898; x=1797591698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1QNqtseNpiyAx61SE8ZPdARfWxU4F3nFyhcYE7LU2/E=;
        b=vUaY0Gt0twibNt4IQMWyIyaGZhTNnF/ZsNR5FvpBtr14bgQYYLYy94SIEiA+Nd2fao
         XiF0WdVRU3vfizqQ3Bs2z+uywtMpV2fd2kp4CtOgvZegd6+wAO5BCf+MSNfFKreFhd0G
         8Lp1l6hkdW/vWAlO7PxIaHfJJ6w9sAiSEnGKmU0LgJmbJfVegOcZw14kLqn0oJwiLmwK
         8VXd3XLTaHmD+AJeledtvcoLy6BXb8NvJaEVWIa6wnAyyAjIoyjtE9NQ8zX0cRIvLhxR
         ZgyTtrCavuFiqTTcwdPxFEJf1bsq8b9iGwPRAwvs69gIoNjWsYskDlN7xeD2IhfQXJ1P
         zCqg==
X-Gm-Message-State: AB4q+uFhSpMBg1M8I/PAsVPFA/w+BTvQCGX1r18AIsL8DYB5LxxTAUDc
	yRbbmJfUBbb6fTntOa0CVxMiMUjOneAJ3dM6fe2OT+7WmlhxZIM8KCkKIkrDbRcl
X-Gm-Gg: AZFdTZeuk07t5B7FT6H5KP2R8quMGEMsu+FzSeWRpA+HBPlq9wOFjY5zmJsViBrx08m
	MFyaWK02oAny/ejsUb6r9kmLn6l0EfTQ9JiCHB5hd8qXHrYELGvn89Q1Ba4zdgF0AsmRfRjNKeG
	o4cW+vYT5IkS5T14IgNAiPppppQDCin5i/rTUN/Yc14pvAn2QfBiWjuQYgv/nIyYpoJhucKL+OQ
	BpOD9/9uMJ6H2s1g5W5/cqA73dcf4tgA6lO2CkExFGXdmupzbNMDKzH8i+SG6+eD5ek5aXPlTyr
	6xWJUd5cOVWXLLUg2dGe8/mBzKeXp+lWfkz9zuacVsXBfcsecc0eeidvRTgmA+7PO7kRCJlhtFw
	qMfYmzytTIcdpAVCo936gfsqFV913ctbg0BjaDCbIA0sZC78oBvugswIlyCWcWJw4JKHNDJVcFf
	B7ZW80iKIfQmXLTrxclFYU59TE4NtCMUghIrilfmpjGhCB6q7mk+O1grw93B9gp1x/hKHBnDe0D
	OtXAIxA8pL5eSvuxMrZ3TbnrUcI28S+qEtjMQ94xXgz9sfsyocoEvkCRbLCIAe74Jg7LsrWqy9K
	kLr2uyhYpq3nM2Xd38XFL8EYU3hAZh0F7kPCm/w7EbQN/DvSXyosH41CqVo1yWaYeg==
X-Received: by 2002:a5d:5d0a:0:b0:492:e1a6:90f9 with SMTP id ffacd0b85a97d-4e33e5a008amr3553785f8f.18.1796986897565;
        Fri, 11 Dec 2026 03:01:37 -0800 (PST)
Received: from zenbook14 ([212.104.185.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm6371793f8f.39.2026.12.11.03.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:01:37 -0800 (PST)
From: HexTheCode <alopezgarcia380@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org,
	HexTheCode <alopezgarcia380@gmail.com>
Subject: [PATCH wireless-next 3/3] wifi: rt2x00: rt2800lib: detect a DMA engine stuck without a coherent error
Date: Fri, 11 Dec 2026 12:01:14 +0100
Message-ID: <20261211110114.21557-4-alopezgarcia380@gmail.com>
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

The DMA watchdog only counts a busy DMA engine when INT_SOURCE_CSR also
flags a coherent error. A RT2790 whose DMA got stuck after MCU_SLEEP
was written in the middle of a transfer keeps WPDMA_GLO_CFG busy
(0x6f) without any coherent error, so the watchdog never fires and the
link stays dead.

Also count the engine as busy when its DMA index has not moved since
the previous watchdog run: RX_DRX_IDX for RX, and the sum of
TX_DTX_IDX0..5 for TX. A working engine always makes progress, and
transient busy states clear in well under the existing threshold of
30 runs (about 3 seconds). Once the watchdog restarts the hardware,
the previous patch resets the stuck engine.

The new detection could not be tested against a real hang: with this
series applied the hang no longer happens. A debug build with its own
detection, using the same idea (DMA busy and indexes not moving for
2 seconds), recovered a hang in about 3 seconds. No false positives
were seen in 75 minutes of video streaming with power save on.

This patch was developed with the help of an AI coding assistant, see
the cover letter.

Signed-off-by: HexTheCode <alopezgarcia380@gmail.com>
---
 .../net/wireless/ralink/rt2x00/rt2800lib.c    | 33 +++++++++++++++++--
 drivers/net/wireless/ralink/rt2x00/rt2x00.h   |  3 ++
 2 files changed, 33 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2800lib.c b/drivers/net/wireless/ralink/rt2x00/rt2800lib.c
index 4f7beca66..f12e96079 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2800lib.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2800lib.c
@@ -1311,20 +1311,47 @@ static bool rt2800_watchdog_hung(struct rt2x00_dev *rt2x00dev)
 	return true;
 }
 
+static u32 rt2800_tx_dma_idx(struct rt2x00_dev *rt2x00dev)
+{
+	unsigned int i;
+	u32 sum = 0;
+
+	/* The TX_DTX_IDX registers of the 6 TX rings are 0x10 apart */
+	for (i = 0; i < 6; i++)
+		sum += rt2800_register_read(rt2x00dev, TX_DTX_IDX0 + i * 0x10);
+
+	return sum;
+}
+
 static bool rt2800_watchdog_dma_busy(struct rt2x00_dev *rt2x00dev)
 {
-	bool busy_rx, busy_tx;
+	bool busy_rx, busy_tx, stalled_rx, stalled_tx;
 	u32 reg_cfg = rt2800_register_read(rt2x00dev, WPDMA_GLO_CFG);
 	u32 reg_int = rt2800_register_read(rt2x00dev, INT_SOURCE_CSR);
+	u32 rx_idx = rt2800_register_read(rt2x00dev, RX_DRX_IDX);
+	u32 tx_idx = rt2800_tx_dma_idx(rt2x00dev);
+
+	/*
+	 * A DMA engine can also get stuck busy without ever flagging a
+	 * coherent error (e.g. when the MCU was put to sleep in the middle
+	 * of a transfer). Count it as well when its DMA index has not moved
+	 * since the previous run: a working engine always makes progress.
+	 */
+	stalled_rx = rx_idx == rt2x00dev->rxdma_idx;
+	stalled_tx = tx_idx == rt2x00dev->txdma_idx;
+	rt2x00dev->rxdma_idx = rx_idx;
+	rt2x00dev->txdma_idx = tx_idx;
 
 	if (rt2x00_get_field32(reg_cfg, WPDMA_GLO_CFG_RX_DMA_BUSY) &&
-	    rt2x00_get_field32(reg_int, INT_SOURCE_CSR_RX_COHERENT))
+	    (rt2x00_get_field32(reg_int, INT_SOURCE_CSR_RX_COHERENT) ||
+	     stalled_rx))
 		rt2x00dev->rxdma_busy++;
 	else
 		rt2x00dev->rxdma_busy = 0;
 
 	if (rt2x00_get_field32(reg_cfg, WPDMA_GLO_CFG_TX_DMA_BUSY) &&
-	    rt2x00_get_field32(reg_int, INT_SOURCE_CSR_TX_COHERENT))
+	    (rt2x00_get_field32(reg_int, INT_SOURCE_CSR_TX_COHERENT) ||
+	     stalled_tx))
 		rt2x00dev->txdma_busy++;
 	else
 		rt2x00dev->txdma_busy = 0;
diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00.h b/drivers/net/wireless/ralink/rt2x00/rt2x00.h
index 7d313e86d..5a5cb92d5 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00.h
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00.h
@@ -919,6 +919,9 @@ struct rt2x00_dev {
 	/* Rx/Tx DMA busy watchdog counter */
 	u16 rxdma_busy, txdma_busy;
 
+	/* Rx/Tx DMA indexes seen by the previous watchdog run */
+	u32 rxdma_idx, txdma_idx;
+
 	/**
 	 * Timestamp of last received beacon
 	 */
-- 
2.56.1

