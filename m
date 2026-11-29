Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980701;
	b=CE3c7nveQ9WLNrDu8CCBpfb43I6miPb2FSz5xhxh4tfN8ChckNC8ep0HuIUPYdzSAHBF
	 ERVcqWqT0lXjr/Gh67B7w+riEOGRhFDiqyHCuAkFYbfwS5NtEW34AvRD2YsoseuD7N/ot
	 nCZFlvdlsuH1qNtK/YIP3nYgryJ7yYhiKm59aMoAEvjBx3fRsxQRjToz9vYFW8hRwUHrF
	 TiHsyM/hubEcbMqcPyaTILlVcHgGDHN3vdzel8E0SIiZEjbfm5tmr7yG8Y2N3Z5DXHJzP
	 5yuZrqaNH3AKrDnIuFYm+nPjAk+q4cigFqFlJIW6HCTzQ0mCGscoeJAl26w+pu4RoYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980701;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/wsEnHbTA/qpgNnIQmkTiMNWw2wjlgeV8pEIGYfefVs=;
	b=Qy0/cdEZIhMy/mFU7jSu/GZR8nkMLOlYdvZ5bkIEtpWcfkeuvID7jBv+/OsX1sUbnJj+
	 2JwJ0np/Fuji/RAI5pp8X1xAtLesM3QVtb7QSUxVjr69UqoSOyc692itTgWyN2k65WMps
	 diXT/fWp304e7LQ5DTqowMEAhaPktuBtEvBRHBYH9X1pg+Xx4yBJkfJ3qDhLLyNedt4Vr
	 qMNT85+JQOY2mMUHQJF6DoGS0Kc2ixgme2wvjWHl4VvXQ0eI98JxmmIEMy5cP3RSeQhks
	 yspNxg6lCQHlePxmATdNTON7eWP219bFaO6GcAimzLCpP86dWXTnlVLSiqVGvqhEbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=ehpkNkUK;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1EE606A329
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 19:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1EE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=ehpkNkUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=/wsEnHbTA/qpgNnIQmkTiMNWw2wjlgeV8pEIGYfefVs=; b=ehpkNkUK8gWzm8GJ6yZ8Vufv2O
	ws4Z1vctSRO3/uYJ2d4uUcPxMjCUTCrlU6Q0MDe/njekNuw7vYZVn0jx/UKrJdsVDkWqflpG3HvkU
	JFCWYC/cfDf/4YxLoQAMHzL02rtiIJhZCdE3s19rFF/BxYQpLGXlua/mX3V/xCNJmogE=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcX-009vfL-36
	for linux-wireless@vger.kernel.org;
	Sun, 29 Nov 2026 20:31:34 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 04/20] wifi: mt76: mt7996: clean up the DMA when the NPU RX queue init fails
Date: Sun, 29 Nov 2026 20:31:14 +0100
Message-ID: <20261129193131.3367661-4-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129193131.3367661-1-nbd@nbd.name>
References: <20261129193131.3367661-1-nbd@nbd.name>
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

mt7996_dma_init() returns an error of mt7996_npu_rx_queues_init() after
mt76_init_queues() enabled the RX NAPIs, and the probe then frees the
device. The RX NAPIs stay in the global NAPI hash inside the freed
memory, and their threads, page pools and dummy netdevs leak.

On this error, disable the RX NAPIs and clean up the DMA, as the stop of
the hardware does. Set up the TX NAPI before the NPU RX queues, since
mt76_dma_cleanup() needs it.

Fixes: 377aa17d2aed ("wifi: mt76: mt7996: Add NPU offload support to MT7996 driver")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 .../net/wireless/mediatek/mt76/mt7996/dma.c   | 21 +++++++++++++++----
 .../net/wireless/mediatek/mt76/mt7996/init.c  |  7 +------
 .../wireless/mediatek/mt76/mt7996/mt7996.h    |  1 +
 3 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
index 4450d35e9439..46d213c196a5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
@@ -945,14 +945,17 @@ int mt7996_dma_init(struct mt7996_dev *dev)
 	if (ret < 0)
 		return ret;
 
-	ret = mt7996_npu_rx_queues_init(dev);
-	if (ret)
-		return ret;
-
 	netif_napi_add_tx(dev->mt76.tx_napi_dev, &dev->mt76.tx_napi,
 			  mt7996_poll_tx);
 	napi_enable(&dev->mt76.tx_napi);
 
+	ret = mt7996_npu_rx_queues_init(dev);
+	if (ret) {
+		mt7996_dma_rx_napi_disable(dev);
+		mt7996_dma_cleanup(dev);
+		return ret;
+	}
+
 	mt7996_dma_enable(dev, false);
 
 	return 0;
@@ -1072,6 +1075,16 @@ void mt7996_dma_reset(struct mt7996_dev *dev, bool force)
 	mt7996_dma_enable(dev, !force);
 }
 
+void mt7996_dma_rx_napi_disable(struct mt7996_dev *dev)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
+		if (dev->mt76.napi[i].dev)
+			napi_disable(&dev->mt76.napi[i]);
+	}
+}
+
 void mt7996_dma_cleanup(struct mt7996_dev *dev)
 {
 	mt7996_dma_disable(dev, true);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 0363476ea708..8962d4dab678 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -1272,14 +1272,9 @@ int mt7996_global_wcid_init(struct mt7996_dev *dev)
 
 static void mt7996_stop_hardware(struct mt7996_dev *dev)
 {
-	int i;
-
 	cancel_work_sync(&dev->dump_work);
 	cancel_work_sync(&dev->reset_work);
-	for (i = 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
-		if (dev->mt76.napi[i].dev)
-			napi_disable(&dev->mt76.napi[i]);
-	}
+	mt7996_dma_rx_napi_disable(dev);
 	mt7996_mcu_exit(dev);
 	mt7996_tx_token_put(dev);
 	mt7996_dma_cleanup(dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index 86c718d6ec82..fda43d2ae620 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -732,6 +732,7 @@ bool mt7996_eeprom_has_background_radar(struct mt7996_dev *dev);
 int mt7996_dma_init(struct mt7996_dev *dev);
 void mt7996_dma_reset(struct mt7996_dev *dev, bool force);
 void mt7996_dma_prefetch(struct mt7996_dev *dev);
+void mt7996_dma_rx_napi_disable(struct mt7996_dev *dev);
 void mt7996_dma_cleanup(struct mt7996_dev *dev);
 void mt7996_dma_start(struct mt7996_dev *dev, bool reset, bool wed_reset);
 int mt7996_init_tx_queues(struct mt7996_phy *phy, int idx,
-- 
2.47.3

