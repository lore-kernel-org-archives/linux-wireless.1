Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346653;
	b=mb7iEKZWp+AbGmznTVeaodBsmYVAalYUXzHTyBCLzgLOPB1DZtpZ1Hk3SpcUPul3o74t
	 aqIaV3NYBjm5jOXJfbQdfsYr4VQExIM8misY5zzLxsQ2RZz1Qh2PqcxHbYFKEjGNuMZtS
	 AA042Ya2MIr20sXbz+3xg+ezO78NlyfcJuGTryt7VmAGpRpMk2vuOITFXHNHBaBw309JG
	 eVOtMzT6EqX+NDnqgfR3nIb35gjP6TZYEHxG7HaKJvDvnIw68qvcpjpat9fmRa1O5/WEy
	 Tj6OvJEq0FpLnMCG8rx7XY4bZeJ27paXJyLUM29Nxt9x03vmxeaQPFOPI1PQFqNj7rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346653;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=pgtrZM0Y8ZNy21lJsABpvBrO6+pHrRXRkXsbAO4Jqw8=;
	b=1F4hSWNuvOrvDWCjPYL3C8QTzGrh10aMS6yH0OcUBjXYWCWgV+Ow1SO2uOlf6fiF/Sg7
	 /fhjmB34ddm2qFiJZpLc3rbQc/ev8BtIAV/UilxPOlzXeou8LmxeFIJw81r/p8veYtFDg
	 N7oisjT1Tsf7N/+5AGS6AsRbRAWfYwP7fNS5NPU5x1YeXamfCakdPAUcr+U2a6rmWcEQC
	 WYJfxhDnm8v32PXrJ6Jr6Xwf2sOFdwk9JGcdmEEwmcL5oBGPjPmOnyBV1gQouAVY5O5bY
	 HyBgeyYBF2wb59fBUE2FW6RHUb9dr23pycBm88R/hnZn4MTOJLe56E57bIeWD5jlAIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=noAU3PL+;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D22606A6B5
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D22606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=noAU3PL+
X-UUID: d69e4562f89711f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=pgtrZM0Y8ZNy21lJsABpvBrO6+pHrRXRkXsbAO4Jqw8=;
	b=noAU3PL+gVHyCalCsQLuNh9B0tGj78liUfOjqcdjYZA9Av50s9CVJTeS5Nnl4go6pWsvafRpuWK206RImgO3gTS6sJOcj19YjGq/f5wvZRCmVorboxGJn8GLoaN1FPIiXBFdBWGGvrJTuO2XFjU+DekgfyclvM4zg5MHNX0pZXw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:5403b2bb-489f-4054-b014-068dcb8b719d,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:939dd665-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d69e4562f89711f1a7aecdb2598be72c-20261215
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 759118238; Tue, 15 Dec 2026 22:57:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:23 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 22/22] wifi: mt76: mt7925: add hm_alg_ctrl debugfs to override the MLO link plan
Date: Tue, 15 Dec 2026 22:57:11 +0800
Message-ID: <20261215145712.635341-23-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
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
Content-Type: text/plain
X-MTK: N

Add a debugfs knob to override the firmware hybrid-MLO link plan for
validation. Writing "<manual>-<obss>-<bt>-<plan>-<obss%>-<bt%>" to
/sys/kernel/debug/ieee80211/phyN/mt76/hm_alg_ctrl sends the ALG_CTRL TLV
of the hybrid-MLO UNI command (0x7d) to the firmware.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  1 +
 .../wireless/mediatek/mt76/mt7925/debugfs.c   | 39 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 18 +++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 17 ++++++++
 4 files changed, 75 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 35ed60962066..2e2cf2b8822c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -1367,6 +1367,7 @@ enum {
 	MCU_UNI_CMD_ASSERT_DUMP = 0x6f,
 	MCU_UNI_CMD_EXT_EEPROM_CTRL = 0x74,
 	MCU_UNI_CMD_FACT_CAL = 0x7c,
+	MCU_UNI_CMD_HYBRID_MLO = 0x7d,
 	MCU_UNI_CMD_RADIO_STATUS = 0x80,
 	MCU_UNI_CMD_MLD = 0x82,
 	MCU_UNI_CMD_PEER_MLD = 0x83,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7925/debugfs.c
index e98d8f543c76..ad025fc26471 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/debugfs.c
@@ -340,6 +340,44 @@ mt7925_vefuse_read(struct seq_file *s, void *data)
 	return 0;
 }
 
+/* Override the hybrid-MLO link plan of the firmware, for validation:
+ * echo <manual>-<obss>-<bt>-<plan>-<obss%>-<bt%> > hm_alg_ctrl
+ * <manual> is 0 or 1, <obss%> and <bt%> are percentages.
+ */
+static ssize_t
+mt7925_hm_alg_ctrl_set(struct file *file, const char __user *user_buf,
+		       size_t count, loff_t *ppos)
+{
+	struct mt792x_dev *dev = file->private_data;
+	struct mt7925_hybrid_mlo_ctrl ctrl = {};
+	char buf[32];
+	int ret;
+
+	if (count >= sizeof(buf))
+		return -EINVAL;
+	if (copy_from_user(buf, user_buf, count))
+		return -EFAULT;
+	buf[count] = '\0';
+
+	if (sscanf(buf, "%hhu-%hhu-%hhu-%hhu-%hhu-%hhu",
+		   &ctrl.manual_mode_en, &ctrl.force_obss, &ctrl.force_bt,
+		   &ctrl.force_plan, &ctrl.obss_time_pct, &ctrl.bt_pct) != 6)
+		return -EINVAL;
+
+	mt792x_mutex_acquire(dev);
+	ret = mt7925_mcu_set_hybrid_mlo_ctrl(dev, &ctrl);
+	mt792x_mutex_release(dev);
+
+	return ret ? ret : count;
+}
+
+static const struct file_operations fops_hm_alg_ctrl = {
+	.write = mt7925_hm_alg_ctrl_set,
+	.open = simple_open,
+	.owner = THIS_MODULE,
+	.llseek = default_llseek,
+};
+
 int mt7925_init_debugfs(struct mt792x_dev *dev)
 {
 	struct dentry *dir;
@@ -373,6 +411,7 @@ int mt7925_init_debugfs(struct mt792x_dev *dev)
 	debugfs_create_devm_seqfile(dev->mt76.dev, "runtime_pm_stats", dir,
 				    mt792x_pm_stats);
 	debugfs_create_file("deep-sleep", 0600, dir, dev, &fops_ds);
+	debugfs_create_file("hm_alg_ctrl", 0200, dir, dev, &fops_hm_alg_ctrl);
 
 	/* PERF_IND is supported on MT7928 PCIe version */
 	if (mt76_is_mmio(&dev->mt76) && is_mt7928(&dev->mt76)) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index b9312c7f6077..17f266b2b9d5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -4895,3 +4895,21 @@ int mt7925_mcu_set_rssimonitor(struct mt792x_dev *dev, struct ieee80211_vif *vif
 	return mt76_mcu_send_msg(&dev->mt76, MCU_UNI_CMD(RSSI_MONITOR), &req,
 				 sizeof(req), false);
 }
+
+int mt7925_mcu_set_hybrid_mlo_ctrl(struct mt792x_dev *dev,
+				   const struct mt7925_hybrid_mlo_ctrl *ctrl)
+{
+	struct {
+		u8 rsv[4];
+		__le16 tag;
+		__le16 len;
+		struct mt7925_hybrid_mlo_ctrl ctrl;
+	} __packed req = {
+		.tag = cpu_to_le16(UNI_CMD_HYBRID_MLO_ALG_CTRL),
+		.len = cpu_to_le16(sizeof(req) - offsetof(typeof(req), tag)),
+		.ctrl = *ctrl,
+	};
+
+	return mt76_mcu_send_msg(&dev->mt76, MCU_UNI_CMD(HYBRID_MLO), &req,
+				 sizeof(req), true);
+}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index d6d3cc3b0099..ebfff298d9c4 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -815,4 +815,21 @@ int mt7925_mcu_update_arp_filter(struct mt76_dev *dev,
 int
 mt7925_mcu_uni_bss_bcnft(struct mt792x_dev *dev,
 			 struct ieee80211_bss_conf *link_conf, bool enable);
+/* Override of the firmware hybrid-MLO link plan, for validation */
+enum {
+	UNI_CMD_HYBRID_MLO_ALG_CTRL = 0,
+};
+
+struct mt7925_hybrid_mlo_ctrl {
+	u8 manual_mode_en;
+	u8 force_obss;
+	u8 force_bt;
+	u8 force_plan;
+	u8 obss_time_pct;
+	u8 bt_pct;
+	u8 rsv[6];
+} __packed;
+
+int mt7925_mcu_set_hybrid_mlo_ctrl(struct mt792x_dev *dev,
+				   const struct mt7925_hybrid_mlo_ctrl *ctrl);
 #endif
-- 
2.45.2

