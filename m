Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953817;
	b=zijAYZt/a34Bf9U4X9vkCRRRbpfbgJw2wjrkufpf1CLkouYutvLNJuxa5uBgF50S+WPX
	 U/apUSGr9TFzHkAIrcvDXJIOIVsuTkZuHRd7tFK4JEKLGMtGG2lDhl0pg6obfHgqDDmRu
	 Ya9drzg6Hz+E2Vb0K7066VUS5sJZCr0zJCHP+jRcTZ/nwqhuJuwtLOHsQ2I96RdpuFoxC
	 Gxj8HEcYE3jYOxoVVSJuLiuuS2Cb8cDOKyumI707ERSclF0jQJJAi654mP2kN17PCjkyC
	 dwJYJ3h2RR/Fh2+N/2W5U6CbrZ0SqK+ssp/m2ug87MHGR8RCJabECUeoUVEPcy3lwpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=;
	b=RNqamz2n0XyxHYEcOt2TjcapykkL1JreaHdSEoh8Yn6J3milcT0uLgmyh2O5CZc6di8W
	 Jpe+W4TzEktGKiEtYtSjJVEz7YxmZ2XZ8wuIRLNuG1KbIYq4oc0fi8i+BQJMDS+gnpEm+
	 +gh2H6YHWpAJRnIZ8F/t/3nsr5X9yLPO0OKKJy8W5pp9w8bPQozAe26wGyBW/tFhyeR7Q
	 DeTl23quQemvDEGnFwJTKv2OQxKygyeKfCLkrXTMrc4UsTx1SWzffHk9bC+6Lwbq/Xt38
	 GHlJP0HZUxyl6d76iFOxfmUvH1Y4Y3Gxf2oJvCAuPrZE9ZYCcuyz3FbuWLBpH8GhP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRvXvp3w;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A62606A327
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A62606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRvXvp3w
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so293125eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953816; x=1797558616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=;
        b=MRvXvp3wHro2dNYVfMlznfMRP0hqSLSfWwvMikcU+/jw60o1yZpM5T9m7OTSOTGYYr
         3GVt3QRu0pmZpoSP90qMhZcr7f7OtaZPyrz5VINQ9cV1SEJSgshqSxmDYqz/xg44+gAh
         /aOIrpbSTGC6nVJcx639x3PK9K4jf+XA8PXGcYYZhqSIXCwnqG2MPm4h0dfTy2ciX2Om
         ilw6SwElJgrg82xbtIYyC/pUNR9uzhhBcbsc0uWV082849QMsiAvt4+AKb3x5LCxiM/o
         cGDw1qR+gqRilsZKpl4lgi61dnvZHqOPsw+7sgN7jxDU6tCmLQpOgyYUcWgfZO9s0LrJ
         CIrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953816; x=1797558616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=;
        b=msUzYwCJAd+uss6imB266ydpkw1S4bu87LE28dTO33ehPnhpsm03W+R8+IKaezMihG
         FSohuG+CN0aagEXZiUOxAfWWW3iFnYtuEOkqQ25/kXpDsL8lTUyTCgGVc1zWiKwf41TO
         ksYgnJqgpci0HPfCzMWwN4igHIEjr/ShWz1e4i0VyHVdoj5tx/9WqaVCu3GySQRixYW7
         /4nrw9D8PrmjBIyus6P9dEgh9x8MZMo9eowVv992/FAFT3SLQR+lMpznXY26tzAE+wve
         uhQVp8hPuBgQ6pVN26p8nvDqoXwuPf3sSst/QekFtTk7L4c66YGy4vIJ7opuu2Cwe7yB
         5JjQ==
X-Forwarded-Encrypted: i=1; AL+hErEbn/nUFBbJzHBKpHun45Gj1QzEjlX6gpSvk6PK5PlTRQ+Jqiun+KZo1VseCGXJOyACrIEL7VzkY/s7ZS4pbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ5xiPz1k3qkALwmD4vNMg8/ShM3Vojdv3OBWaHd4Yqpnle/6v
	qYuoAByHfhXD2WmpoXC/ZF/0lnnRblbOtIAhdx+IgoSQBoRDI4pIPcxL
X-Gm-Gg: AZFdTZc4IAbsf4DLrOoJ+4w46AZPin85e3xR0tU8zcrHitTUlFLbZ3+PuOTygE/K3BM
	l8lr6kuST2vWw7F6NBBYKfxb8aYPOnoSfMpL2Wnn2cW/WTMoWo/UK96l9V7J04K0IodNqwV3DDB
	2vcgUecQM3uiDrSLU6e5ckDreWdIIkd5AOmg+KDAGIDVnnFl6OejJ1qNRg4VbhIEoqZAsgmSc/w
	ayoLMGn80kaiq5gGe9MHTHrAdViFHEWDgcO2JOezS0xA9C5cNmJokGoTWe6CSl3J2Q561j6jF8F
	ZQlRG7ISNq5zlif+4ZHPiq2olAP0gJrUM+ZleuZ8zBCGSZ77ygGZ3ISG8D1dnTzsXsxZOlIhh81
	sEhm7ZriLtqF8p16KfoameqC09R0a27TzYXG/SGZIHhV7D1vSdhL45NEuVgP4/4VTO6/hMK+rGs
	XWXLit66BVcDveaOv7Wwnn0AtvI/UJS1dDTP72Co9EHT0dyUkPgZnzRMX9W155gHBbIX9aayuEq
	KHtwqN0T9T1eIt238Ach7E/g+6AzGRpjAtf9HTWEcSZXx8wH6nwqHThgJH2dFRRPzv3Z7d+yWD9
	SCvbrKYojjpF4lPwiAUzzEf77fV8ZP4P2LMv
X-Received: by 2002:a05:7300:4306:b0:386:319b:fb0f with SMTP id 5a478bee46e88-389e36af8aemr1095704eec.38.1796953816176;
        Thu, 10 Dec 2026 17:50:16 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1be4sm389445eec.27.2026.12.10.17.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:15 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7996: bound short firmware log events before parsing
Date: Thu, 10 Dec 2026 17:50:11 -0800
Message-ID: <20261211015011.2959371-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mt7996_mcu_rx_log_message() only validates sizeof(*rxd) + 4 + sizeof(*tlv)
for unified firmware log events, then advances four more bytes past the
TLV header when computing data and len. A truncated event between those
two lengths yields a negative len passed to %.*s and
mt7996_debugfs_rx_log(). Likewise, mt7996_debugfs_rx_log() reads a 4-byte
magic without checking len >= sizeof(u32), and fragmented skbs can leave
header or log bytes outside the linear area.

Linearize the log event skb once with skb_linearize(), validate the full
4-byte post-TLV offset, and check len < (int)sizeof(u32) before reading
FW_BIN_LOG_MAGIC.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c     | 8 ++++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index a39ceba..3019726 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -1036,7 +1036,7 @@ void mt7996_debugfs_rx_fw_monitor(struct mt7996_dev *dev, const void *data, int
 
 bool mt7996_debugfs_rx_log(struct mt7996_dev *dev, const void *data, int len)
 {
-	if (get_unaligned_le32(data) != FW_BIN_LOG_MAGIC)
+	if (len < (int)sizeof(u32) || get_unaligned_le32(data) != FW_BIN_LOG_MAGIC)
 		return false;
 
 	if (dev->relay_fwlog)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107d..a934428 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -682,21 +682,25 @@ static void
 mt7996_mcu_rx_log_message(struct mt7996_dev *dev, struct sk_buff *skb)
 {
 #define UNI_EVENT_FW_LOG_FORMAT 0
-	struct mt7996_mcu_rxd *rxd = (struct mt7996_mcu_rxd *)skb->data;
+	struct mt7996_mcu_rxd *rxd;
 	const char *data, *type;
 	struct tlv *tlv;
 	int len;
 
+	if (skb_linearize(skb))
+		return;
+
 	if (skb->len < sizeof(*rxd))
 		return;
 
+	rxd = (struct mt7996_mcu_rxd *)skb->data;
 	if (!(rxd->option & MCU_UNI_CMD_EVENT)) {
 		data = (char *)&rxd[1];
 		len = skb->len - sizeof(*rxd);
 		goto out;
 	}
 
-	if (skb->len < sizeof(*rxd) + 4 + sizeof(*tlv))
+	if (skb->len < sizeof(*rxd) + 4 + sizeof(*tlv) + 4)
 		return;
 
 	tlv = (struct tlv *)((char *)&rxd[1] + 4);
-- 
2.43.0

