Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109064;
	b=vKRj9ilvWz5rZ1BeROsxiRUCWdq1i+jePdTKovzYn5POYkhFadflleVjlVkt80Feywpq
	 tEFbZ7WV2rqY0jolVXVeLdTnHpP3OL/vJ23PiiFI8xW566T/QYWtR45qXGuZzxyZ8l2Z2
	 Jyc5AIvgL4mi9J7al0a9OSOMG3drjQi4rodq+ZUAba8yGltJhII/1v+jgCgpn2+GPLOU1
	 PD3kjN+QiKzb2LCDrlT7lbN3+HXtq+9as4DJCYVdYDTzJNiYWFUegPJ34J+ZTk9KROeVJ
	 eYMsPnACiJ/zZUfsfJhqbipwW6A7icOFxPoqBwq4E9c1v/TmWvasHNppsOS5c5EHcIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109064;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xtlQ/mePFrof14qmJIYVa/d2MMa6GEWGufQm680qzqk=;
	b=OABsdEX4AJioOLP0ZQGKiuh6clTaPd5x0vEgDJns5df7VGzBuHWYBWoSbvoOoiI8u2VK
	 UHnvOjxuWzjpiMizhzf8bCyfiYhCYJZwxze8eMyFdJA+rfqA6q0m2UChsH2li+JWraH9V
	 MF3DPPQ22ESNRr9w+XYN6ZNIsK2pv+5i0eAtD/nvGm4C0XXAH0so+rRqCK2/X95ju6uLu
	 8HqMQO53Mox2I3w/92lXF+RtUvJQIphqnx8+hOw29WwTacMzj5kuZLVEaAEIFJ2bjlXHB
	 jd72Y8yVYqSpq9lZZRwht0sGRbBW1S+jV235lJN+eaYTpz4z9YF8ahw2CdltZBc3aIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=sv4lMzLm;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F4B606A6A9
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F4B606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=sv4lMzLm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=xtlQ/mePFrof14qmJIYVa/d2MMa6GEWGufQm680qzqk=; b=sv4lMzLmQkuLiPnOBZx+QxWOid
	2eZ86JC/gCLhYq79iIbAPfF14SFLOwlINrUe8K6eBEy2Y88Oejf5JqwkvkWOV1FVx6l8YyXRV2g+h
	eJ/hp2oUkbymHr1+oBQLbb7CKp8XWtW0qfsSXmt4EexRE/gSyR3ViF7qxlbRWKaktdLk=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA2-0025QI-2z
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:43 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 18/18] wifi: mt76: mt7915: mark a protected Action frame that WM forwards
Date: Sat, 12 Dec 2026 21:57:38 +0100
Message-ID: <20261212205738.3482172-18-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212205738.3482172-1-nbd@nbd.name>
References: <20261212205738.3482172-1-nbd@nbd.name>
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

The hardware reads the first two body bytes of an Action frame as
category and action. It does not skip the CCMP header, so a PN that
starts with 0x15 0x00 or 0x1e 0x00 matches a VHT or HE Compressed
Beamforming report. WM forwards such a frame to the host on the MCU
ring, which is not ordered with the band ring. The PN check then drops
the frames that it overtook as replays.

Every pairwise key passes such PNs early after the association, when
Action frames are common. Mark a decrypted MCU ring frame with the
beamforming report bit if its PN starts with one of these values, and
let the core accept it. Real beamforming reports are not protected, and
WM keeps them.

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chipsets")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c  | 14 ++++++++++++++
 drivers/net/wireless/mediatek/mt76/mt7915/mmio.c |  3 ++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index 0ca5b36af159..d1f610e2d435 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -259,6 +259,15 @@ mt7915_wed_check_ppe(struct mt7915_dev *dev, struct mt76_queue *q,
 				 FIELD_GET(MT_DMA_PPE_ENTRY, info));
 }
 
+/* The hardware reads PN0 and PN1 of a protected Action frame as category and
+ * action. These match a VHT or an HE Compressed Beamforming report.
+ */
+static bool
+mt7915_mac_rx_pn_bf_report(const u8 *iv)
+{
+	return !iv[4] && (iv[5] == 0x15 || iv[5] == 0x1e);
+}
+
 static int
 mt7915_mac_fill_rx(struct mt7915_dev *dev, struct sk_buff *skb,
 		   enum mt76_rxq_id q, u32 *info)
@@ -404,6 +413,11 @@ mt7915_mac_fill_rx(struct mt7915_dev *dev, struct sk_buff *skb,
 			return -EINVAL;
 	}
 
+	status->misrouted = q == MT_RXQ_MCU &&
+			    (rxd2 & MT_RXD2_NORMAL_BF_REPORT) &&
+			    (status->flag & RX_FLAG_DECRYPTED) &&
+			    mt7915_mac_rx_pn_bf_report(status->iv);
+
 	if (rxd1 & MT_RXD1_NORMAL_GROUP_2) {
 		status->timestamp = le32_to_cpu(rxd[0]);
 		status->flag |= RX_FLAG_MACTIME_START;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mmio.c b/drivers/net/wireless/mediatek/mt76/mt7915/mmio.c
index c22943d9d4b8..548dfecd2397 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mmio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mmio.c
@@ -923,7 +923,8 @@ struct mt7915_dev *mt7915_mmio_probe(struct device *pdev,
 		.drv_flags = MT_DRV_TXWI_NO_FREE | MT_DRV_HW_MGMT_TXQ |
 			     MT_DRV_AMSDU_OFFLOAD |
 			     MT_DRV_HW_PS_BUFFERING |
-			     MT_DRV_TX_INFLIGHT_LIMIT,
+			     MT_DRV_TX_INFLIGHT_LIMIT |
+			     MT_DRV_RX_MGMT_PN_EARLY,
 		.survey_flags = SURVEY_INFO_TIME_TX |
 				SURVEY_INFO_TIME_RX |
 				SURVEY_INFO_TIME_BSS_RX,
-- 
2.47.3

