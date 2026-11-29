Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980701;
	b=cCYU76ovXitq9q16TTOC0CbdhcY6zt48ZtkWuxta/c88yLdu+VZCdUIsB9eefEnnxsEb
	 8TRJwUKLrDD1JNf2HvNw9mfXrPa/xiM20t6AZpLSt6OV8XNTLCFblxrxz3+JdJKbWHafA
	 JWBy6IJqfz4/CcKH+di25huQnvf2IXVymMaUXKR9PnTBLu426U4X8XHpGeYygCEwnrquk
	 OVEo/+X08r/GJf6sjeebfjNx56FTZ96Ij3I0N+N+l7rxXoweFF5N0nrfV8gRvEE9PWWYs
	 6vnwsRJKzw7kGROrTmh2Qnl7aIiUH4D3zi+OP2auAEYDVzlFK80aHzRqk5upYSoXLjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980701;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=biuLwINohrNtqrrbNHLBs8nYhGska+TIEtP15QPg2R8=;
	b=f648UAHAnHuHmzuMVxg2SqRGWuUtRhdkcpKEmZXbJXxHtKNPRuFvtDHzSTDvvv2v8jMO
	 DjJgcGyC+b/2ctR1R5gY9DiZPnM89qp8eKX3HznlWGSCGsLbXUVfPGERao+teXph5l0E9
	 VXCrw5yBBHSq4nAi8uXK/Wxzn24gacXlTKws9RsBT8wMFkaXAU2nmIhCkgrAf5B80HxYX
	 jw36TdaSLi3W2ALqQtDqt3FobJtQzhpj+I8y5b9WAe1CW87MGtJCGGoGurSYGlyaPbl4r
	 Uhu0kBUcmQZuP4SbDrFYDpY9TssmUMdPiDQ4smQZzP0bYtBImub8otcIAd2JX/1Y9QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=mZC2hnaZ;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F92606A323
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 19:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F92606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=mZC2hnaZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=biuLwINohrNtqrrbNHLBs8nYhGska+TIEtP15QPg2R8=; b=mZC2hnaZ9Fa0+hYJWn6/etOrs7
	cx0ACiJCFTyNocgeX/ChEYHpCdjBKEKdhXh158iwo5skYiQsMRlGvnAXwkONyR8JaGsrBqt3W//py
	/QmpyLtVI+vxeVwE37MngiFEg+G8OEMRER1p6lEFMFcI8UJ6lGxqcMjN9oqhAgOp8r+E=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcX-009vfL-2a
	for linux-wireless@vger.kernel.org;
	Sun, 29 Nov 2026 20:31:33 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 03/20] wifi: mt76: mt7996: stop the hardware when the probe fails
Date: Sun, 29 Nov 2026 20:31:13 +0100
Message-ID: <20261129193131.3367661-3-nbd@nbd.name>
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

mt7996_register_device() returns every error after mt7996_dma_init()
with no teardown, and the probe then frees the device. A missing
firmware or default EEPROM file is enough. The RX NAPIs stay enabled
and thus stay in the global NAPI hash inside the freed memory. Each
later napi_enable() whose id falls into one of their buckets then reads
and writes freed memory. The DMA, the firmware and the NAPI threads are
left running. An error of mt7996_coredump_register() also frees a
registered hw.

Stop the hardware on these errors as the remove path does. Where the hw
was registered, unregister it first, like mt7915. Clear hw_init_done
before that, so that no reset or dump work is queued during the
teardown.

Initialise the RRO MSDU page lists before the DMA init, since the
teardown walks them also after a failed firmware load. Free the RRO
buffers in the teardown after the DMA stop. With WED or NPU they are
devres memory of that device, which the release of the PCI device does
not free.

The remove path shares the teardown. It thus frees the RRO buffers
after the DMA stop, no longer before the NAPI disable. It also cancels
reset_work and dump_work once more after the hw is unregistered.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 .../net/wireless/mediatek/mt76/mt7996/init.c  | 85 ++++++++++++-------
 1 file changed, 54 insertions(+), 31 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index dd7755f3258b..0363476ea708 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -878,10 +878,6 @@ void mt7996_rro_hw_init(struct mt7996_dev *dev)
 	if (!mt7996_has_hwrro(dev))
 		return;
 
-	INIT_LIST_HEAD(&dev->wed_rro.page_cache);
-	for (i = 0; i < ARRAY_SIZE(dev->wed_rro.page_map); i++)
-		INIT_LIST_HEAD(&dev->wed_rro.page_map[i]);
-
 	if (!is_mt7996(&dev->mt76)) {
 		reg = MT_RRO_MSDU_PG_SEG_ADDR0;
 
@@ -1274,9 +1270,29 @@ int mt7996_global_wcid_init(struct mt7996_dev *dev)
 	return 0;
 }
 
+static void mt7996_stop_hardware(struct mt7996_dev *dev)
+{
+	int i;
+
+	cancel_work_sync(&dev->dump_work);
+	cancel_work_sync(&dev->reset_work);
+	for (i = 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
+		if (dev->mt76.napi[i].dev)
+			napi_disable(&dev->mt76.napi[i]);
+	}
+	mt7996_mcu_exit(dev);
+	mt7996_tx_token_put(dev);
+	mt7996_dma_cleanup(dev);
+	if (mt7996_has_hwrro(dev) &&
+	    !mtk_wed_device_active(&dev->mt76.mmio.wed))
+		mt7996_rro_msdu_page_map_free(dev);
+	tasklet_disable(&dev->mt76.irq_tasklet);
+	mt7996_wed_rro_free(dev);
+}
+
 static int mt7996_init_hardware(struct mt7996_dev *dev)
 {
-	int ret;
+	int i, ret;
 
 	mt76_wr(dev, MT_INT_SOURCE_CSR, ~0);
 	if (is_mt7992(&dev->mt76)) {
@@ -1287,6 +1303,9 @@ static int mt7996_init_hardware(struct mt7996_dev *dev)
 	INIT_WORK(&dev->init_work, mt7996_init_work);
 	INIT_WORK(&dev->wed_rro.work, mt7996_wed_rro_work);
 	INIT_LIST_HEAD(&dev->wed_rro.poll_list);
+	INIT_LIST_HEAD(&dev->wed_rro.page_cache);
+	for (i = 0; i < ARRAY_SIZE(dev->wed_rro.page_map); i++)
+		INIT_LIST_HEAD(&dev->wed_rro.page_map[i]);
 	spin_lock_init(&dev->wed_rro.lock);
 
 	ret = mt7996_variant_type_init(dev);
@@ -1301,21 +1320,30 @@ static int mt7996_init_hardware(struct mt7996_dev *dev)
 
 	ret = mt7996_mcu_init(dev);
 	if (ret)
-		return ret;
+		goto error;
 
 	ret = mt7996_wed_rro_init(dev);
 	if (ret)
-		return ret;
+		goto error;
 
 	ret = mt7996_variant_fem_init(dev);
 	if (ret)
-		return ret;
+		goto error;
 
 	ret = mt7996_eeprom_init(dev);
 	if (ret < 0)
-		return ret;
+		goto error;
 
-	return mt7996_global_wcid_init(dev);
+	ret = mt7996_global_wcid_init(dev);
+	if (ret)
+		goto error;
+
+	return 0;
+
+error:
+	mt7996_stop_hardware(dev);
+
+	return ret;
 }
 
 void mt7996_set_stream_vht_txbf_caps(struct mt7996_phy *phy)
@@ -1777,22 +1805,22 @@ int mt7996_register_device(struct mt7996_dev *dev)
 
 	ret = mt7996_register_phy(dev, MT_BAND1);
 	if (ret)
-		return ret;
+		goto stop_hw;
 
 	ret = mt7996_register_phy(dev, MT_BAND2);
 	if (ret)
-		return ret;
+		goto stop_hw;
 
 	ret = mt7996_npu_hw_init(dev);
 	if (ret)
-		return ret;
+		goto stop_hw;
 
 	mt7996_dma_rro_start(dev);
 
 	ret = mt76_register_device(&dev->mt76, true, mt76_rates,
 				   ARRAY_SIZE(mt76_rates));
 	if (ret)
-		return ret;
+		goto stop_hw;
 
 	mt7996_for_each_phy(dev, phy)
 		mt7996_thermal_init(phy);
@@ -1803,24 +1831,30 @@ int mt7996_register_device(struct mt7996_dev *dev)
 
 	ret = mt7996_init_debugfs(dev);
 	if (ret)
-		goto error;
+		goto unregister;
 
 	ret = mt7996_coredump_register(dev);
 	if (ret)
-		goto error;
+		goto unregister;
 
 	return 0;
 
-error:
+unregister:
+	mt7996_set_hw_init_done(dev, false);
 	cancel_work_sync(&dev->init_work);
+	cancel_work_sync(&dev->dump_work);
+	cancel_work_sync(&dev->reset_work);
+	mt7996_for_each_phy(dev, phy)
+		mt7996_unregister_thermal(phy);
+	mt76_unregister_device(&dev->mt76);
+stop_hw:
+	mt7996_stop_hardware(dev);
 
 	return ret;
 }
 
 void mt7996_unregister_device(struct mt7996_dev *dev)
 {
-	int i;
-
 	mt7996_set_hw_init_done(dev, false);
 	cancel_work_sync(&dev->dump_work);
 	cancel_work_sync(&dev->wed_rro.work);
@@ -1831,18 +1865,7 @@ void mt7996_unregister_device(struct mt7996_dev *dev)
 	mt7996_unregister_thermal(&dev->phy);
 	mt7996_coredump_unregister(dev);
 	mt76_unregister_device(&dev->mt76);
-	mt7996_wed_rro_free(dev);
-	for (i = 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
-		if (dev->mt76.napi[i].dev)
-			napi_disable(&dev->mt76.napi[i]);
-	}
-	mt7996_mcu_exit(dev);
-	mt7996_tx_token_put(dev);
-	mt7996_dma_cleanup(dev);
-	if (mt7996_has_hwrro(dev) &&
-	    !mtk_wed_device_active(&dev->mt76.mmio.wed))
-		mt7996_rro_msdu_page_map_free(dev);
-	tasklet_disable(&dev->mt76.irq_tasklet);
+	mt7996_stop_hardware(dev);
 
 	mt76_free_device(&dev->mt76);
 }
-- 
2.47.3

