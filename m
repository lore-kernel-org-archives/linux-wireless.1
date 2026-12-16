Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403045;
	b=erdlsYefiRzSKEpo6+ItQHX+/6++FopLmTcq9CCOVBOuzvyXVnoE9FsO/lN/5fLcW6ej
	 o2HNjvkYMdixHwoiSpzN9aC1e+pQXyw3dyccDdDZDgYiNaKbJQXq1915DeJJlDU7402/T
	 joqXSNMqOsL69ruL6mkNWZk6uOkvtAHcJAIQg52dHY3D86s/PVZKZw0Ztp27XwI0qGuX8
	 KGe95p66Whwi8M/3ZfuEsz3SrRIPXh7dtXqifastibTT3p5xVJG0ZSy8/xA4TK252roJ3
	 fACAkHa3Yrzp3VpRSReALGchT6NnCDe8voMUi+kF0fr8+a8RFTQyqc881qpkST2WvDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403045;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=j9yBTPAyrvcGw9WfnOklZ56gfgYW4eXSFLs29KUZ2aQ=;
	b=kUM5gagUMTa2qO7vPbtdpRcPruLfvKnt4l83qZl8sNdIT8QfJ8titKWp/xFSwv74M4RC
	 kcbVhuO2p5EhAjUQrHR3QSLx52aneTNPa9GRffSsg/2hQaptzoKbS1/LkKXXSHmMomkpb
	 iotAweGGJzyAQBrmuxhMyrU4gF3g9XsrXuyH3Z8Vwf9GseXJyBRMd3cvTJm1pko0n2775
	 w3dg4cPRFQxPYsCZr4JA608wBaJBG6F9lNUenAJP/uKkOOlhoXlLYu6IZPQDV2CD8CpSa
	 IvR0Q4Sn62IzzubfPZU8HHnoo7GCCYHsEtGLg2ztzkGuG6T5Efj2gQO6/5UAeNeRRjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=W7YqsvTG;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87EE606A322
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 06:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=W7YqsvTG
X-UUID: 24d1703cf91b11f1a7aecdb2598be72c-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=j9yBTPAyrvcGw9WfnOklZ56gfgYW4eXSFLs29KUZ2aQ=;
	b=W7YqsvTG5hIZfv8pZAK07g/KbI+JrxbnamBYU4ozVG26vAkQkC53Q+jSNeQ9bglhkgQZaAqVScDze8QetNFDytkmf/K6KfZ8RLRQeoUane3galTsdWLgdfuiW6mzN3fbMqrO+/Y7vKryzgGY0U56VQ1tWhdmuLIOWMIbsMEfePU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:eb7ac1eb-386c-4958-b303-3a5a1b82c943,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:b774de65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:102|136|160|836|865|888|898,TC:-5,Content:0|15
	|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 24d1703cf91b11f1a7aecdb2598be72c-20261216
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 841988925; Wed, 16 Dec 2026 14:37:20 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 14:36:34 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 14:36:34 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <jared.huang@mediatek.com>, <jb.tsai@mediatek.com>
Subject: [PATCH 1/2] wifi: mt76: mt7925: add per-antenna SAR power limit support
Date: Wed, 16 Dec 2026 14:36:32 +0800
Message-ID: <20261216063633.1084132-1-jb.tsai@mediatek.com>
X-Mailer: git-send-email 2.45.2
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

From: Jared Huang <jared.huang@mediatek.com>

The SKU rate table carries a single SAR limit per frequency range, which
forces the same limit on every antenna. Add support for the firmware's
per-antenna SAR limit command so that WF0 and WF1 can be limited
independently.

The firmware replaces its whole per-antenna table on each command, so
every antenna has to be described and partial updates are rejected with
-EINVAL. The limits must also reach the firmware before the SKU rate
table, so mt7925_mcu_send_ant_sar() is called from the callers of
mt7925_mcu_set_rate_txpower() rather than from inside it.

The limits come from a new vendor command, MTK_VENDOR_SUBCMD_ANT_SAR, as
the cfg80211 SAR framework gives platform userspace no way to express
them: it carries only one value per frequency range. Each command holds
one entry per antenna, an antenna index plus eleven limits in 0.5 dBm
units (127 = no limit) for the 2 GHz (1), 5 GHz (4) and 6 GHz (6) band
groups. Until a complete set arrives has_per_ant stays clear and the
command is a no-op, so the existing single-value path is unchanged.

Signed-off-by: Jared Huang <jared.huang@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt76.h     |   6 +
 .../wireless/mediatek/mt76/mt7925/Makefile    |   2 +-
 .../net/wireless/mediatek/mt76/mt7925/init.c  |   2 +
 .../net/wireless/mediatek/mt76/mt7925/main.c  |   8 +-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  63 ++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |  21 +++
 .../mediatek/mt76/mt7925/vendor_cmd.c         | 143 ++++++++++++++++++
 .../mediatek/mt76/mt7925/vendor_cmd.h         |  34 +++++
 8 files changed, 276 insertions(+), 3 deletions(-)
 create mode 100644 drivers/net/wireless/mediatek/mt76/mt7925/vendor_cmd.c
 create mode 100644 drivers/net/wireless/mediatek/mt76/mt7925/vendor_cmd.h

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index d82d22c14c9f..b7b64193239c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -783,9 +783,15 @@ struct mt76_rx_status {
 	s8 chain_signal[IEEE80211_MAX_CHAINS];
 };
 
+/* must match SAR_LIMIT_CMD_ENTRY_SIZE in firmware: 1(2G) + 4(5G) + 6(6G) */
+#define MT76_SAR_BAND_GRP_NUM	11
+#define MT76_SAR_ANT_NUM	2
+
 struct mt76_freq_range_power {
 	const struct cfg80211_sar_freq_ranges *range;
 	s8 power;
+	s8 power_ant[MT76_SAR_ANT_NUM]; /* per-antenna SAR limits; [0]=WF0, [1]=WF1 */
+	bool has_per_ant; /* set: all antennas in power_ant are valid */
 };
 
 struct mt76_testmode_ops {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/Makefile b/drivers/net/wireless/mediatek/mt76/mt7925/Makefile
index 697a2bbce46c..635df01d8221 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/Makefile
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/Makefile
@@ -4,7 +4,7 @@ obj-$(CONFIG_MT7925_COMMON) += mt7925-common.o
 obj-$(CONFIG_MT7925E) += mt7925e.o
 obj-$(CONFIG_MT7925U) += mt7925u.o
 
-mt7925-common-y := mac.o mcu.o regd.o main.o init.o debugfs.o nan.o p2p.o
+mt7925-common-y := mac.o mcu.o regd.o main.o init.o debugfs.o nan.o p2p.o vendor_cmd.o
 mt7925-common-$(CONFIG_NL80211_TESTMODE) += testmode.o
 mt7925e-y := pci.o pci_mac.o pci_mcu.o cached_cal.o
 mt7925u-y := usb.o
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index ad51f71babd7..01b154bd4961 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -10,6 +10,7 @@
 #include "regd.h"
 #include "mac.h"
 #include "mcu.h"
+#include "vendor_cmd.h"
 
 static ssize_t mt7925_thermal_temp_show(struct device *dev,
 					struct device_attribute *attr,
@@ -354,6 +355,7 @@ int mt7925_register_device(struct mt792x_dev *dev)
 		return ret;
 
 	hw->wiphy->max_sched_scan_ie_len = MT76_CONNAC_SCAN_IE_LEN;
+	mt7925_init_vendor_cmd(hw->wiphy);
 
 	hw->wiphy->reg_notifier = mt7925_regd_notifier;
 	dev->mphy.sband_2g.sband.ht_cap.cap |=
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index d99d86bf5be8..77259235343f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -2166,15 +2166,19 @@ int mt7925_set_tx_sar_pwr(struct ieee80211_hw *hw,
 			  const struct cfg80211_sar_specs *sar)
 {
 	struct mt76_phy *mphy = hw->priv;
+	int err = 0;
 
 	if (sar) {
-		int err = mt76_init_sar_power(hw, sar);
-
+		err = mt76_init_sar_power(hw, sar);
 		if (err)
 			return err;
 	}
 	mt792x_init_acpi_sar_power(mt792x_hw_phy(hw), !sar);
 
+	err = mt7925_mcu_send_ant_sar(mphy);
+	if (err < 0)
+		return err;
+
 	return mt7925_mcu_set_rate_txpower(mphy);
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 5514a5284af4..50615c027e1f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -4244,6 +4244,69 @@ mt7925_mcu_rate_txpower_band(struct mt76_phy *phy,
 	return err;
 }
 
+/*
+ * mt7925_mcu_send_ant_sar - send per-antenna SAR limits to firmware (type=1)
+ *
+ * Callers must send this before the SKU table (mt7925_mcu_set_rate_txpower).
+ * If no frp entry has has_per_ant set the function returns 0 immediately and
+ * the existing SKU path is unchanged.
+ *
+ * frp index -> firmware band group mapping (matches mt76_sar_freq_ranges[]):
+ *   [0]      2G  -> grp 0
+ *   [1..4]   5G  -> grp 1..4
+ *   [5..10]  6G  -> grp 5..10
+ */
+int mt7925_mcu_send_ant_sar(struct mt76_phy *phy)
+{
+	const struct cfg80211_sar_capa *capa = phy->hw->wiphy->sar_capa;
+	struct mt76_dev *dev = phy->dev;
+	struct mt7925_ant_sar_tlv req = {};
+	bool has_data = false;
+	int i, ant;
+
+	/* only MT7928 needs per-antenna limits */
+	if (!is_mt7928(dev))
+		return 0;
+
+	if (!capa || !phy->frp)
+		return 0;
+
+	for (i = 0; i < capa->num_freq_ranges; i++) {
+		if (phy->frp[i].range && phy->frp[i].has_per_ant) {
+			has_data = true;
+			break;
+		}
+	}
+	if (!has_data)
+		return 0;
+
+	memset(req.sar_limit, 127, sizeof(req.sar_limit));
+
+	req.tag = cpu_to_le16(MT7925_ANT_SAR_TAG);
+	/* TLV len covers tag..end; the leading rsv[4] is not part of it. */
+	req.len = cpu_to_le16(sizeof(req) - sizeof(req.rsv));
+	req.limit_type = MT7925_TXPWR_LIMIT_ANT_SAR;
+	BUILD_BUG_ON(sizeof(dev->alpha2) > sizeof(req.alpha2));
+	memcpy(req.alpha2, dev->alpha2, sizeof(dev->alpha2));
+
+	/* frp[i] maps 1:1 to firmware band group i; copy directly.
+	 * Unset groups keep the 127 (no limit) from memset above.
+	 */
+	for (i = 0; i < capa->num_freq_ranges && i < MT76_SAR_BAND_GRP_NUM; i++) {
+		if (!phy->frp[i].range || !phy->frp[i].has_per_ant)
+			continue;
+
+		/* has_per_ant guarantees every antenna in power_ant is valid
+		 * (the vendor cmd rejects partial updates), so copy them all.
+		 */
+		for (ant = 0; ant < MT76_SAR_ANT_NUM; ant++)
+			req.sar_limit[ant][i] = phy->frp[i].power_ant[ant];
+	}
+
+	return mt76_mcu_send_msg(dev, MCU_UNI_CMD(SET_POWER_LIMIT),
+				 &req, sizeof(req), true);
+}
+
 int mt7925_mcu_set_rate_txpower(struct mt76_phy *phy)
 {
 	struct mt76_dev *mdev = phy->dev;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index fe40873e6107..eaf5389c3528 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -568,6 +568,26 @@ struct bss_rlm_tlv {
 					 sizeof(struct tlv))
 
 #define MT_CONNAC3_SKU_POWER_LIMIT      449
+
+#define MT7925_TXPWR_LIMIT_ANT_SAR	1
+#define MT7925_ANT_SAR_TAG	0x1
+
+struct mt7925_ant_sar_tlv {
+	u8 rsv[4];
+	__le16 tag;
+	__le16 len;
+	u8 ver;
+	u8 pad0;
+	__le16 rsv1;
+	u8 n_chan;
+	u8 band;
+	u8 rsv2;
+	u8 limit_type;
+	u8 alpha2[4];
+	s8 sar_limit[MT76_SAR_ANT_NUM][MT76_SAR_BAND_GRP_NUM];
+	u8 rsv3[2];
+} __packed;
+
 struct mt7925_sku_tlv {
 	u8 channel;
 	s8 pwr_limit[MT_CONNAC3_SKU_POWER_LIMIT];
@@ -766,6 +786,7 @@ int mt7925_mcu_set_eht_pp(struct mt76_phy *phy, struct mt76_vif_link *mvif,
 			  struct ieee80211_bss_conf *link_conf,
 			  struct ieee80211_chanctx_conf *ctx);
 int mt7925_mcu_set_rate_txpower(struct mt76_phy *phy);
+int mt7925_mcu_send_ant_sar(struct mt76_phy *phy);
 int mt7925_mcu_update_arp_filter(struct mt76_dev *dev,
 				 struct ieee80211_bss_conf *link_conf);
 int
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/vendor_cmd.c b/drivers/net/wireless/mediatek/mt76/mt7925/vendor_cmd.c
new file mode 100644
index 000000000000..ead6a921456d
--- /dev/null
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/vendor_cmd.c
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: BSD-3-Clause-Clear
+/* Copyright (C) 2026 MediaTek Inc. */
+
+#include <net/netlink.h>
+#include <net/mac80211.h>
+
+#include "../mt76.h"
+#include "mt7925.h"
+#include "mcu.h"
+#include "vendor_cmd.h"
+
+static const struct nla_policy
+mt7925_ant_sar_policy[NUM_MT7925_VENDOR_ATTR_ANT_SAR] = {
+	[MT7925_VENDOR_ATTR_ANT_SAR_ENTRY] = { .type = NLA_NESTED },
+};
+
+static const struct nla_policy
+mt7925_ant_sar_entry_policy[NUM_MT7925_VENDOR_ATTR_ANT_SAR_ENTRY] = {
+	[MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_ANT_IDX] = { .type = NLA_U8 },
+	[MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_LIMITS]  = {
+		.type = NLA_BINARY,
+		.len  = MT76_SAR_BAND_GRP_NUM,
+	},
+};
+
+static int
+mt7925_vendor_set_ant_sar(struct wiphy *wiphy, struct wireless_dev *wdev,
+			  const void *data, int data_len)
+{
+	struct ieee80211_hw *hw = wiphy_to_ieee80211_hw(wiphy);
+	struct mt792x_dev *dev = mt792x_hw_dev(hw);
+	struct mt76_phy *mphy = hw->priv;
+	const struct cfg80211_sar_capa *capa = wiphy->sar_capa;
+	struct nlattr *entry, *tb[NUM_MT7925_VENDOR_ATTR_ANT_SAR_ENTRY];
+	u8 ant_seen = 0;
+	int rem, err, i;
+
+	if (!is_mt7928(&dev->mt76))
+		return -EOPNOTSUPP;
+
+	if (!capa)
+		return -EOPNOTSUPP;
+
+	if (!data)
+		return -EINVAL;
+
+	mt792x_mutex_acquire(dev);
+
+	/* Reset per-antenna state so a repeated command fully replaces the
+	 * previous limits rather than accumulating stale values for band
+	 * groups not present in the new call.
+	 */
+	for (i = 0; i < capa->num_freq_ranges && i < MT76_SAR_BAND_GRP_NUM; i++) {
+		mphy->frp[i].has_per_ant = false;
+		memset(mphy->frp[i].power_ant, 0, sizeof(mphy->frp[i].power_ant));
+	}
+
+	/*
+	 * VENDOR_DATA carries one ENTRY attr per antenna and a single command
+	 * must describe ALL antennas: the firmware overwrites every antenna's
+	 * limits atomically on each command, so a partial update would leave
+	 * the un-described antennas with stale/garbage values.  nla_parse()
+	 * would overwrite duplicates, so iterate the raw stream instead.
+	 */
+	nla_for_each_attr(entry, (void *)data, data_len, rem) {
+		const s8 *limits;
+		u8 ant_idx;
+
+		if (nla_type(entry) != MT7925_VENDOR_ATTR_ANT_SAR_ENTRY)
+			continue;
+
+		err = nla_parse_nested(tb, MAX_MT7925_VENDOR_ATTR_ANT_SAR_ENTRY,
+				       entry, mt7925_ant_sar_entry_policy,
+				       NULL);
+		if (err)
+			goto out;
+
+		if (!tb[MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_ANT_IDX] ||
+		    !tb[MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_LIMITS]) {
+			err = -EINVAL;
+			goto out;
+		}
+
+		ant_idx = nla_get_u8(tb[MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_ANT_IDX]);
+		if (ant_idx >= MT76_SAR_ANT_NUM) {
+			err = -EINVAL;
+			goto out;
+		}
+
+		if (nla_len(tb[MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_LIMITS]) !=
+		    MT76_SAR_BAND_GRP_NUM) {
+			err = -EINVAL;
+			goto out;
+		}
+		limits = nla_data(tb[MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_LIMITS]);
+
+		for (i = 0; i < capa->num_freq_ranges && i < MT76_SAR_BAND_GRP_NUM; i++) {
+			mphy->frp[i].range = &capa->freq_ranges[i];
+			mphy->frp[i].power_ant[ant_idx] = limits[i];
+		}
+		ant_seen |= BIT(ant_idx);
+	}
+
+	/* Every antenna must be described so the atomic firmware update never
+	 * pushes a stale value for an antenna omitted from this command.
+	 */
+	if (ant_seen != GENMASK(MT76_SAR_ANT_NUM - 1, 0)) {
+		err = -EINVAL;
+		goto out;
+	}
+
+	/* All antennas present -> mark populated ranges as per-antenna. */
+	for (i = 0; i < capa->num_freq_ranges && i < MT76_SAR_BAND_GRP_NUM; i++) {
+		if (mphy->frp[i].range)
+			mphy->frp[i].has_per_ant = true;
+	}
+
+	err = mt7925_mcu_send_ant_sar(mphy);
+
+out:
+	mt792x_mutex_release(dev);
+	return err;
+}
+
+static const struct wiphy_vendor_command mt7925_vendor_commands[] = {
+	{
+		.info = {
+			.vendor_id = MTK_OUI,
+			.subcmd    = MTK_VENDOR_SUBCMD_ANT_SAR,
+		},
+		.flags   = WIPHY_VENDOR_CMD_NEED_WDEV |
+			   WIPHY_VENDOR_CMD_NEED_RUNNING,
+		.doit    = mt7925_vendor_set_ant_sar,
+		.policy  = mt7925_ant_sar_policy,
+		.maxattr = MAX_MT7925_VENDOR_ATTR_ANT_SAR,
+	},
+};
+
+void mt7925_init_vendor_cmd(struct wiphy *wiphy)
+{
+	wiphy->vendor_commands   = mt7925_vendor_commands;
+	wiphy->n_vendor_commands = ARRAY_SIZE(mt7925_vendor_commands);
+}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/vendor_cmd.h b/drivers/net/wireless/mediatek/mt76/mt7925/vendor_cmd.h
new file mode 100644
index 000000000000..02648ca21921
--- /dev/null
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/vendor_cmd.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/* Copyright (C) 2026 MediaTek Inc. */
+
+#ifndef __MT7925_VENDOR_CMD_H
+#define __MT7925_VENDOR_CMD_H
+
+#define MTK_OUI		0x0000000e	/* IEEE OUI for MediaTek Inc. */
+
+enum mt7925_vendor_subcmd {
+	MTK_VENDOR_SUBCMD_ANT_SAR = 0x01,
+};
+
+enum mt7925_vendor_attr_ant_sar {
+	MT7925_VENDOR_ATTR_ANT_SAR_UNSPEC = 0,
+
+	MT7925_VENDOR_ATTR_ANT_SAR_ENTRY,	/* NLA_NESTED, one per antenna */
+
+	NUM_MT7925_VENDOR_ATTR_ANT_SAR,
+	MAX_MT7925_VENDOR_ATTR_ANT_SAR = NUM_MT7925_VENDOR_ATTR_ANT_SAR - 1,
+};
+
+enum mt7925_vendor_attr_ant_sar_entry {
+	MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_UNSPEC = 0,
+
+	MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_ANT_IDX,	/* NLA_U8: 0=WF0, 1=WF1 */
+	MT7925_VENDOR_ATTR_ANT_SAR_ENTRY_LIMITS,	/* NLA_BINARY: s8[MT76_SAR_BAND_GRP_NUM] */
+
+	NUM_MT7925_VENDOR_ATTR_ANT_SAR_ENTRY,
+	MAX_MT7925_VENDOR_ATTR_ANT_SAR_ENTRY = NUM_MT7925_VENDOR_ATTR_ANT_SAR_ENTRY - 1,
+};
+
+void mt7925_init_vendor_cmd(struct wiphy *wiphy);
+
+#endif /* __MT7925_VENDOR_CMD_H */
-- 
2.45.2

