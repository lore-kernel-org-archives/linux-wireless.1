Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404777;
	b=CMN8fAOiLpgWu4f17mfSh9wkHa/BokC+rBXFRgVOvltFOQo6wDN+UpV6uDOGhtZns5Xa
	 jWIm41qA6vID9PSs7tpe08ybhqMRtwmff3tWw/8u/cnJBQJ1oFkDLbeUINk/rarIrI0uT
	 KpPwY9ss0fFZC5nWgSLt7AUTk2njcf13pdzr0ArK9TbS03SK95YiR85DnMZbzJAWL9bNd
	 bBkikcriW9iWAb3iRCvWV0Z98WlWgfntbjbsMu/fk3QqyofaMSqeYjAZCCkQHzIpXhGPF
	 E8Es1Ob6yN3DQZG/ySWdlR1F3prI3yTfRHXiVP131vNRJU+FHgi5iobnLiTCw0wkEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=il+Tc5uIw4nqV3mI+GmkqVz6sI1bdvnHA0SzmY14UaI=;
	b=rtkZT+BUO+Tl+rj5MzNqFLDYAyRooPinLegZDvjhZ5Du7c0rBzoUaHIfzWspVLPXeGPL
	 K10mCHq60Wx7IdcsAK1eCozmKYg7XnGf2TsrMCnRD9yBs/fLvRnQpYuGEux5QNlo1N8pp
	 3AIDFXpsLUATjg5YEdEVf5CsO8DQ+IcwCDbmvifVApQHwLvITr4GU5LxNi34QdRoYlalM
	 Twr1Ezz34mHv5Hd9UdxROJqk6Ki2ZYan0H118tmTFz5czs0Iqhmq4HmTrAAnriBqG3KwG
	 Sy8ffByFKxYTLFklv7WNZA6o8RCuXHqjICGr/1tpdO6gLEgo1s1RE3s6xLLWkVdISDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSFGqeS0;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BE4606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSFGqeS0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so8266951eec.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404776; x=1799009576; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=il+Tc5uIw4nqV3mI+GmkqVz6sI1bdvnHA0SzmY14UaI=;
        b=fSFGqeS0Va0paqoQlIELM3OXVB1dswCucKozqdUtSXEPILPeaoV8DfrTKrQJKMJN8Q
         6hownBic4avGrQOpivlGu6ea/w8vRGWN9nmSNHQr7YyGrR8JnM4irShY1tRXg4tANLC0
         FrX+DW9hqTxqW1LAryFP+eCptr6QqNW6kGXcXLnt9+mI4GvNbMGd+PC4JCOJlDrsI60d
         zsUdbn9RtgwYYqB3U48gtmAXrXgfqRy2XneFsFe6h8TFDsKBmEd8PiisJGLsmEngCas3
         J7cDHux3qcPbTqFmZPBuCqQs4WolSvX22l9byn+/6TARH0hyhNVgjTXJUEyfeswmXSaB
         n+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404776; x=1799009576;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=il+Tc5uIw4nqV3mI+GmkqVz6sI1bdvnHA0SzmY14UaI=;
        b=fzVFBGI+gkXVvAiiNd42OIftu8vAPjBR6Hz6TlA9uEiQRTB7A4344/YfYElIzP3S9/
         QriubvSra4z1a3kbDAEkNatbxN8Ua56LmOYUDtWJuweHANXprR12jYttnC80LBs4qC8z
         8HCZwS8hGWupFuwAD0BIFBeRF7BoTLURyoNSFnHDSe4+a27IdxQNXrhi1uIZ7ZZZAtSG
         uG5s5XeQ1aOTHPtSDy9nAPBC1XH2p2UPC6gxagRR2sOuPzrJvVQvxdhzZzdLSRyjgK49
         O2DEuuShWzq2KMs1188lYqfZ+hV4NnBBYe2z8LNVNT53ddiYFdJVLBocYq37JI5O9LTt
         23DQ==
X-Forwarded-Encrypted: i=1; AL+hErHwW6nTczb6C2CLLhCRJ7CDL+HIyWbkh/7FsLrpq4bXzvtUuedZ3sCYumHtrA2xKioS+BWk6AMUJc8O1vLsoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEujka3Sc+opPugvwSoqoRYr0ScssOFCWHpPkTY7Uj/IVLWeyEI
	a9MkV29NNYjrQ6wTg+StE0tGQ6IjQYvulXTVhv1JU60iAerYJ0NC5pHS0IxDdDBEHfo=
X-Gm-Gg: AZFdTZcd4UqrZbjIXDaNqxbAQslBwpk2PMugSBUw4OcbxsxglhICkWHuLBYTbugBI0V
	yctTOFw/fZdf5opPez/5QubchTjFxUB1vHTUYJ+DrvR+G+ART/zMUa6IifAuUSG0ZZvogqjTiDg
	USKp6BGS3T8qP/kiY445qMPr48ctwRuY3rkmQSmYRlzdmZLQhLVwNY+xsefTZSp9+nyonDtDZzv
	x2mvXtrxA//WfeJjoOkoF17yB1IYN6OdPlb4hOX9Vw0srEKwivNJJLxNbRvuIM0FIeTlW5XADDk
	5N1JeNJpd7dbo4mlqmwW96Kuxprqprw0rHpHO9zuyUgsFuvNsJk8ZI6qv5upqg637Vaxsf6D+7/
	QSATNNAjn3eMxD8myk9aN1FXqSz8i466/PxoboB0O8WAQo79WghpEKycFdp8fKDVlUBlt7pnp6k
	JKrCGQXUmHOFJbZxWe/DqonhfRUYeq9RhAh8/BZ7ayYhnFHIMPMGbDjuge/6p/bjkOw6kbG/kps
	9bLjepXLJ77bttrq43fDQkKGpQvvCvZyZXKk27Yc4h3priNNKmtPNnesQyi6hP5Ez5Z2W3xhaM5
	LigaXtqD+/9cVqZksSK0Fq87xXqeKJvzCAVjmasIEmdKcxvYQSm4IO63ps73
X-Received: by 2002:a05:7300:2383:b0:389:acac:40f1 with SMTP id 5a478bee46e88-38b27b00d42mr26754700eec.29.1798404775978;
        Sun, 27 Dec 2026 12:52:55 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm42630613eec.8.2026.12.27.12.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:52:55 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sun, 27 Dec 2026 17:52:50 -0300
Subject: [PATCH] wifi: ath10k: snoc: always disable and enable the
 interrupts
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-ath10k-snoc-irq-balance-v1-1-5ccd6928317d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTtJ25Tx5yqGRSmjjJoiHSAkh
 Ltbdfkt3ttAOQsrXKoNMi+iMqQCe6gg9iHdGaUrBmccWeeOGKbemidqGiJKHrENr5Aioz+T78h
 SfSIDpX5nvsn6O1+bv3VuHxyn7w72/QMcU48sewAAAA==
X-Change-ID: 20261227-ath10k-snoc-irq-balance-4964d6165860
To: Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Douglas Anderson <dianders@chromium.org>, 
 Casey Connolly <casey.connolly@linaro.org>, Kalle Valo <kvalo@kernel.org>, 
 Kang Yang <kang.yang@oss.qualcomm.com>, linux-wireless@vger.kernel.org, 
 ath10k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798404772; l=3166;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=V7SHXZ2g6vdZCBbQJw0p4roP8MGlgSQfiFVroA85+FA=;
 b=V3oNW4Ov+TIja7lQn1T3oMLviJUmxuL+4wiGKrAu5yCoLfHGOA/3QnxYWOVYbVA4qUImyfJrm
 ripYmrRg7klAgfFyCp06/Of1bgk8OmFlvzkS1o25JagnCBp+pn9f4QH
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

When the modem restarts while the interface is down, bringing the
interface up fails, and so does every later attempt:

  ath10k_snoc 18800000.wifi: failed to connect htt (-110)

ath10k_snoc_hif_stop() skips disable_irq() if ATH10K_FLAG_CRASH_FLUSH is
set, and ath10k_snoc_hif_start() skips enable_irq() if
ATH10K_SNOC_FLAG_RECOVERY is set. With the interface down the interrupts
are already disabled when the firmware goes away and the driver sets both
flags, so the next start leaves them disabled. That start fails and its
error path disables them once more, so later starts fail the same way.

A restart without a firmware crash, as from debugfs, sets only the first
flag, and each interrupt then warns "Unbalanced enable for IRQ".

The stop skipped the disable because it used to write copy engine
registers, which must not be accessed once the firmware is down. Since
commit 170c75d43a77 ("wifi: ath10k: Don't touch the CE interrupt
registers after power up"), ath10k_snoc_irq_disable() only calls
disable_irq(). Drop both conditions.

Fixes: 170c75d43a77 ("wifi: ath10k: Don't touch the CE interrupt registers after power up")
Fixes: 1650d32b92b0 ("ath10k: snoc: fix unbalanced IRQ enable in crash recovery")
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Tested on a Motorola Moto X4 (SDM630, WCN3990, firmware
WLAN.HL.1.0.1.c2-00498-QCAHLSWMTPLZ-1), on a 7.3-based tree: after a modem
restart with the interface down, bringing it up failed in every boot
without this patch, and with it Wi-Fi associates again. The unbalanced
enable warnings after a restart from debugfs are gone too.

Patch 1 of Kang Yang's recovery series [1] fixes a separate problem after
the same modem restart: the next firmware crash is not recovered.

[1] https://lore.kernel.org/ath10k/20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com/
---
 drivers/net/wireless/ath/ath10k/snoc.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/snoc.c b/drivers/net/wireless/ath/ath10k/snoc.c
index 356d9c61d5a7..1593e4c6c550 100644
--- a/drivers/net/wireless/ath/ath10k/snoc.c
+++ b/drivers/net/wireless/ath/ath10k/snoc.c
@@ -925,8 +925,7 @@ static void ath10k_snoc_buffer_cleanup(struct ath10k *ar)
 
 static void ath10k_snoc_hif_stop(struct ath10k *ar)
 {
-	if (!test_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags))
-		ath10k_snoc_irq_disable(ar);
+	ath10k_snoc_irq_disable(ar);
 
 	ath10k_core_napi_sync_disable(ar);
 	ath10k_snoc_buffer_cleanup(ar);
@@ -941,9 +940,7 @@ static int ath10k_snoc_hif_start(struct ath10k *ar)
 
 	netif_threaded_enable(ar->napi_dev);
 	ath10k_core_napi_enable(ar);
-	/* IRQs are left enabled when we restart due to a firmware crash */
-	if (!test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags))
-		ath10k_snoc_irq_enable(ar);
+	ath10k_snoc_irq_enable(ar);
 	ath10k_snoc_rx_post(ar);
 
 	clear_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-ath10k-snoc-irq-balance-4964d6165860

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

