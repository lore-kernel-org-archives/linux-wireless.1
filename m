Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321577;
	b=DFJKrCaopVyRXzBzvgTuySXEc7H7J/D8ITbkjmI6XYmqXh5FJspNB9tfo1tbg/6ldFTs
	 MnIcl4r2AAGOsEBbSTM8itxRxynEOHrA3qVAJJ/N/+9q9kQb3WbGmaA6icdinGHwRJ8Vd
	 hK14d1DRE/3tZktCVAabmKTlbwoZ2DZUOR0bAVJVk/cGHWZnK+FLVuciCv4E5T26Jqx7I
	 tq1cF8LMndYzPv13SYLD8oMdH9eaMflniLpDqyUb0XMdS7qsGf31g6Bef0kn+KzdO/z3j
	 pDsFJpKEY+Tne5oP7o3DwtqYh7UatXpgQ4H5FpVFfNoDzfXq5zUjKKyH3SiZ0G0CUEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=88KVnnxoe/gjSDig2BU481z9MFN+5rH8woHdyr2/pRg=;
	b=JOtTh9uieti7MOCD0Z+X1gLNH259OTEhbTkS3mkuSQ/ZfyzkkmTilVGFm6OeZw05TW0Y
	 BQC/O8fpCcIsVEFe2P4Afvam0Mhu34r7gDxj31HL7yf664bhmSPnkd11/OSFkXGVXNW8B
	 vHvDWqxh9telyW8VIWiFw9pdu284yihv7Z6JQMZcSaEKse81U3OHXd91bqKgXEFsqOknl
	 fDRp4sPVsZTIEF8M0ZuogXEKrhvH48UF6UEYSApYHZ/yePYuN0EKScHnKty8RCjubvxDw
	 MqEWeVebreLXqjJjaKgA4Ov8mqS7B8rg/hU4yRE0vW/R64IlbYigRtWIy3F9++e0JRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMG8muOb;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78226606A321
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78226606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMG8muOb
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1685645f8f.3
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321576; x=1798926376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88KVnnxoe/gjSDig2BU481z9MFN+5rH8woHdyr2/pRg=;
        b=vMG8muObYc0U0Sja/7ylCjBF+BOAm9fOpGTaAy/DIldP/nIzc1G+XgeZyQonipXmf0
         YaFpb1nTpioRLprUDIDUDGD05IreKeKo/TN8FLPAYCaysaIfJsG8Sc53V+HBogCF0PMa
         3qfPpZ8z5FAdD379PgK6mUs+VU6PEgGMWsWUHvZU7PjCDlf9tYAfQ+O/llYC7zdc6Icg
         tt9mCBIvssofSYTm+FINQzYgQ5vlM2lAofOo2/Y1d2KF8YwSVo7engU2LUifOTQ8xa2U
         KoiK5pcQ+2WcNnvSCib/rZtRmpViwZaHOoelspKqj7gx1rxBVOfKX70NZliY+IIc14gC
         CQHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321576; x=1798926376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=88KVnnxoe/gjSDig2BU481z9MFN+5rH8woHdyr2/pRg=;
        b=y/89Pz1uz8+OSLEGROVoG4kl4Mz6dqkJYrZ1P/6dAMDRAORH+ZCRlSjVcjRtgIHl5q
         9EJ/4Cpncif6zMW5WgwjsX9n6uMktyi7k0QSbTAXrNzkgY11gfpWIrslGf3FbKM/WjME
         qDtoJZRV3aCjMODbSRnScEbdu6jDyZYrY+dMUrx2AITlNdQmlAUq6gk3Vbln6ag5Qq1Q
         xUJmF9yO/DfGACuZrhrARlymNhs4eq8g+/0JNFCwFDmny0GsL2K6mV1RZ7ow+yuS5U0w
         jB0rCwIbw9hDjgG+mz5lVIm5rDjGg2Wz9ygRgKGcW3f1H+67z9fjdK9QRrFUBoe042Gd
         7/1A==
X-Gm-Message-State: AB4q+uEJPhrOMLlR7IZOK7N4hOA6ijlM19upUKelMsYRarzLLSCKztrs
	dJQBQVmyPpIGaRAkLr3z0MRUL+4rfbVfmBmqNoFL+85QrKR4TtUILcQN
X-Gm-Gg: AZFdTZcTOckpVC3wKFfbt7oNbMtAlDOe2Meb+ix+aLgTfnDtfN6hOHuEIM4j7wHVSfm
	/8Ib8I073cSfBE76hKkF8EKfmkOt3p/Xg9fK8iMDv8ZIgEfojtL5owbCxGSYe6DX3dT9EF0y2gL
	C/kEIk6BCuTwnpbzDasiSjdUJofg0QTxqfF5bRqniywce1pf2stZ5rOKyx94Z5ltSXOmnuje1l5
	xyBXihPlGQBnkW3Rtru3Mo7NEqCxIB1Np66HgVPGWwM0IUq21PDQiYp1fGqKRZsgYRfhR73U0Ou
	4biwCM+Lc1R2vvhtX8We5enIWkf2kmw61K2wwCoSvo4zMGxOYbi1K3mq7f/+v2mkPBNrH6F/cUq
	ST3LcLV+3KqYFF2WoqDUlG5eASxMIcBmsDTHVc6NeuxbcmGf9ETONnjdorNfQDgZHQ9E7V5+1sw
	AOzlGtvaeHpJeBNRxm701OWi4GoZzm1RS0bUVyWaK/Jb7M3g+ttfOSPvh0bDDOvfixVI+JToX8P
	qs29TkLx0ZBna4FUkVgclOy2b6RfW0ww9Aa/ww0dXB+vWucDdkFYq6D5UInEPf648zjL26eV+5M
	ppXMyonQJm9iqaO4S8rqJA/WhmKuMUJLX0RDHmJdrFXkvPfxp2aI4X5YUnvYSLjbAjGM1h20KaC
	WZ5azVlpis55FVlhxeuidrwiY278=
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr234850605e9.1.1798321575696;
        Sat, 26 Dec 2026 13:46:15 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm367667175e9.1.2026.12.26.13.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:15 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 07/13] wifi: rtw88: sdio: abort queue scan on 8723bs OQT timeout
Date: Sat, 26 Dec 2026 22:45:57 +0100
Message-ID: <20261226214603.244693-6-alx.linux.dev@gmail.com>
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

Return -ETIMEDOUT instead of -EBUSY from rtw_sdio_8723bs_wait_tx_oqt()
so rtw_sdio_tx_handler() can abort the outer queue scan immediately and
schedule a delayed retry rather than polling lower queues while OQT is
depleted.

For transient -EBUSY or -ENOMEM errors, break out of the inner loop so
lower queues are still attempted before scheduling the delayed retry.
Keep rescheduling immediately with delay 0 after RTW_TX_QUEUE_MGMT.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/sdio.c | 59 +++++++++--------------
 1 file changed, 22 insertions(+), 37 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index a42836924eda..40cd0c8d72ad 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -796,7 +796,7 @@ static int rtw_sdio_8723bs_wait_tx_oqt(struct rtw_dev *rtwdev)
 		usleep_range(1000, 2000);
 	} while (time_before(jiffies, deadline));
 
-	return -EBUSY;
+	return -ETIMEDOUT;
 }
 
 static void rtw_sdio_8723bs_consume_txpg(struct rtw_dev *rtwdev, u8 queue,
@@ -1903,39 +1903,6 @@ static int rtw_sdio_process_tx_queue(struct rtw_dev *rtwdev,
 	return 0;
 }
 
-/*
- * A page or output queue shortage, and a failed skb expansion, are transient
- * and leave the frame queued, so come back for it shortly. That matters once
- * the mac80211 queue can be stopped: a stopped queue is handed no further
- * frames, so nothing else would kick this work item and the access category
- * would stay stopped for good. The remaining errors are logged where they
- * happen and are not retried.
- *
- * After a management frame, restart from the highest priority queue so the
- * join sequence is not held up behind a data backlog.
- */
-static bool rtw_sdio_8723bs_reschedule_tx(struct rtw_dev *rtwdev,
-					  struct rtw_sdio_work_data *work_data,
-					  enum rtw_tx_queue_type queue, int ret)
-{
-	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
-	unsigned long delay;
-
-	if (!rtw_is_8723bs(rtwdev))
-		return false;
-
-	if (ret == -EBUSY || ret == -ENOMEM)
-		delay = RTW_SDIO_TX_RETRY_DELAY;
-	else if (ret == 0 && queue == RTW_TX_QUEUE_MGMT)
-		delay = 0;
-	else
-		return false;
-
-	queue_delayed_work(rtwsdio->txwq, &work_data->work, delay);
-
-	return true;
-}
-
 static void rtw_sdio_tx_handler(struct work_struct *work)
 {
 	struct rtw_sdio_work_data *work_data =
@@ -1944,6 +1911,7 @@ static void rtw_sdio_tx_handler(struct work_struct *work)
 	struct rtw_sdio *rtwsdio;
 	struct rtw_dev *rtwdev;
 	int limit, queue, ret;
+	bool retry = false;
 
 	rtwdev = work_data->rtwdev;
 	rtwsdio = (struct rtw_sdio *)rtwdev->priv;
@@ -1962,14 +1930,31 @@ static void rtw_sdio_tx_handler(struct work_struct *work)
 			if (ret > 0)
 				break;
 
-			if (rtw_sdio_8723bs_reschedule_tx(rtwdev, work_data,
-							  queue, ret))
-				return;
+			if (rtw_is_8723bs(rtwdev)) {
+				if (ret == -ETIMEDOUT) {
+					retry = true;
+					goto out;
+				}
+				if (ret == -EBUSY || ret == -ENOMEM) {
+					retry = true;
+					break;
+				}
+				if (ret == 0 && queue == RTW_TX_QUEUE_MGMT) {
+					queue_delayed_work(rtwsdio->txwq,
+							   &work_data->work, 0);
+					return;
+				}
+			}
 
 			if (skb_queue_empty(&rtwsdio->tx_queue[queue]))
 				break;
 		}
 	}
+
+out:
+	if (retry)
+		queue_delayed_work(rtwsdio->txwq, &work_data->work,
+				   RTW_SDIO_TX_RETRY_DELAY);
 }
 
 static void rtw_sdio_free_irq(struct rtw_dev *rtwdev,
-- 
2.56.1

