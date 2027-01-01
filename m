Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815824;
	b=37mK0DC027cUReckGOaz9bR85XLBIk1qFLyIrUoNVNVW5AJqEElHV5NQAlfR5qtLYK3f
	 R17sm8h6rc5mw+2oKdDvzlFHNtIGO9OC+Jqln+NoONYg881r6ArIXFV7PWJBoApXgI4mi
	 QenZoq8UdpJ/FocxENhhs8bfCQspSivNhmwzPFbzi2jiU72UszmVIuLVFSXAEBPN5dh59
	 DJ5uXbuEmKVfc5gwH09GQ3WxOLgXyaFqvBb4HJal3ymXRbbbBfg17wcuuieRkgWlthd6/
	 b4XdDKl+2kWYpLN4TrqRpaaQiQkigx8ZX6TsAgTFV/MB3af8HbiMHBUgbZXtcCO5nXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ibj2x5G6G0iTPTM8XT8yYwhF51EBg37QDOTXPbXvS4=;
	b=QkH0GwIwjh0IroLVHPud3vzdzqCfvu82w3w7e3eAZdFEwn1TJKYK8Nxmj48TnZ9WXIZ4
	 kacJ+LPwhRGxBV2E0pNYqdsqMNx95xVvzQay8NGiByIw1eulWOEA064LCIbUu2K4yCnjo
	 hn/mh+XXcFDhSc42ZHnWg2pX3ekDArU5HDQQdyw+xjD0Ou139+Nn32b9LIlZiNQrbtA8Q
	 bhMCiguK+fLXk+h0HKwLsaK96qsYXuX1Y3ER93EbttX4uk6WQFzPesGSF2QGHPVH8vjZM
	 eHoyvIFa+bUxnHrsxNlq6477w3uNMD2vZx42Gi5IZfYjoAcWrzO2bagkhevNOe9pGSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=iUNRzqvK;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B274606A683
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 15:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B274606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=iUNRzqvK
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 3C5BE240101
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 16:03:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798815822;
	bh=4ibj2x5G6G0iTPTM8XT8yYwhF51EBg37QDOTXPbXvS4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=iUNRzqvKOYXuHZ4vAHUX8aasHZ+W/JPThlruYX2jQRFxrgLeLC9daYBbHKP2nt+Uu
	 8rdWnKMuu9sl4ByjiYUcaftM7Qznqx7Dspw63Qp/88cZmAwmzWwT5pVENd2Qp1xOGC
	 bZumL3ZHfXD72a9c5iVw3IRcIxQK9n6aUlCe7k6ySX9MznkRWjGZzMU6l+wOFRKoji
	 C+cKH35hXIB5JaVjI019TCtlJRPZIB+Ky5uWjf0LmSGxDwdOf1loclADZqZG70trqI
	 AYlZHRIy+qu8/ny1gk/Lms9DUMzfxsS2e7rn9xksUrmY20yNR741qmWz+W2JSXtuHB
	 CBo2SZ6FcujFQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k16Wv0NLfz6v2b;
	Fri,  1 Jan 2027 16:03:39 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next 1/2] wifi: ath9k: read the descriptor status only after the done bit
Date: Fri, 01 Jan 2027 15:03:39 +0000
Message-ID: <20270101150307.572389-2-nick.hainke@posteo.de>
In-Reply-To: <20270101150307.572389-1-nick.hainke@posteo.de>
References: <20270101150307.572389-1-nick.hainke@posteo.de>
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

The TX and RX completion paths test the done bit of a status block that
the chip writes by DMA, and then read the status words that the chip
wrote before it set the bit. Nothing orders the two reads: on a weakly
ordered CPU the done bit can be seen set while a status word is still
read with its old content.

Add dma_rmb() between them, as Documentation/memory-barriers.txt
describes for this case, and read the done bit of the two RX paths
with READ_ONCE(), as the TX paths do.

Found by reading the code, no failure has been seen. On x86, where the
patch was run, the barrier adds no instruction. An arm64 build gains
one barrier instruction in each of the four places.

An AI coding assistant (Claude) helped to find the problem and to write
the patch.

Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath9k/ar9002_mac.c | 2 ++
 drivers/net/wireless/ath/ath9k/ar9003_mac.c | 6 +++++-
 drivers/net/wireless/ath/ath9k/mac.c        | 4 +++-
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/ar9002_mac.c b/drivers/net/wireless/ath/ath9k/ar9002_mac.c
index e355f94a9390..76e93331b4c2 100644
--- a/drivers/net/wireless/ath/ath9k/ar9002_mac.c
+++ b/drivers/net/wireless/ath/ath9k/ar9002_mac.c
@@ -323,6 +323,8 @@ static int ar9002_hw_proc_txdesc(struct ath_hw *ah, void *ds,
 	if ((status & AR_TxDone) == 0)
 		return -EINPROGRESS;
 
+	/* read the status only after the done bit */
+	dma_rmb();
 	ts->ts_tstamp = ads->AR_SendTimestamp;
 	ts->ts_status = 0;
 	ts->ts_flags = 0;
diff --git a/drivers/net/wireless/ath/ath9k/ar9003_mac.c b/drivers/net/wireless/ath/ath9k/ar9003_mac.c
index 97027d286317..ed37956f9902 100644
--- a/drivers/net/wireless/ath/ath9k/ar9003_mac.c
+++ b/drivers/net/wireless/ath/ath9k/ar9003_mac.c
@@ -377,6 +377,8 @@ static int ar9003_hw_proc_txdesc(struct ath_hw *ah, void *ds,
 	if ((status & AR_TxDone) == 0)
 		return -EINPROGRESS;
 
+	/* read the status only after the done bit */
+	dma_rmb();
 	ah->ts_tail = (ah->ts_tail + 1) % ah->ts_size;
 
 	if ((MS(ads->ds_info, AR_DescId) != ATHEROS_VENDOR_ID) ||
@@ -497,9 +499,11 @@ int ath9k_hw_process_rxdesc_edma(struct ath_hw *ah, struct ath_rx_status *rxs,
 	struct ar9003_rxs *rxsp = buf_addr;
 	unsigned int phyerr;
 
-	if ((rxsp->status11 & AR_RxDone) == 0)
+	if ((READ_ONCE(rxsp->status11) & AR_RxDone) == 0)
 		return -EINPROGRESS;
 
+	/* read the status only after the done bit */
+	dma_rmb();
 	if (MS(rxsp->ds_info, AR_DescId) != 0x168c)
 		return -EINVAL;
 
diff --git a/drivers/net/wireless/ath/ath9k/mac.c b/drivers/net/wireless/ath/ath9k/mac.c
index b070403e083f..95d4432066ad 100644
--- a/drivers/net/wireless/ath/ath9k/mac.c
+++ b/drivers/net/wireless/ath/ath9k/mac.c
@@ -528,9 +528,11 @@ int ath9k_hw_rxprocdesc(struct ath_hw *ah, struct ath_desc *ds,
 	struct ar5416_desc *adsp = AR5416DESC(ds);
 	u32 phyerr;
 
-	if ((adsp->ds_rxstatus8 & AR_RxDone) == 0)
+	if ((READ_ONCE(adsp->ds_rxstatus8) & AR_RxDone) == 0)
 		return -EINPROGRESS;
 
+	/* read the status only after the done bit */
+	dma_rmb();
 	ads.u.rx = adsp->u.rx;
 
 	rs->rs_status = 0;
-- 
2.98.0

