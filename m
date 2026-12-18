Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557813;
	b=O7QM3Cucet3qw82moVQjt0hJrd0JkxEjflMeDpLfygZ1WVBYGbtf8+fhttu/mZtR8qWT
	 0QGShYg75AT7TVN+cHvkazeEtklQLHuKhYiN/Ip15inOcNqDpbevGN508EsEIVs4GaAt2
	 u40GJupKxFyydzsZ5iAF4vtY6XGZ25yW4eK2d4ONNpXMthGBP4H0+3Nl96Avj5q/kcnXc
	 9gTKHnI+hECvQNDf22Y1XiHzGTqkMWu0DKzOPP28psYApQnPl/YTiC5bQWbYUrQXm+XjA
	 N6954llmOn6dVj+/Scic0ZvrUKYpXHY9fPyBhQF+Nnpvy3Uc6nxy7h79LIzeeKBgdJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557813;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=iQ/pzyfu6F1FUV/I3BMrou23p3S0m7NUJAnaI6wqWf8=;
	b=RRpCv417L/E2cNS+QR5vKbk5Huclnk0rmhtyuIs+msXkbfOWe6BCaNvoCGz0e46s1VOA
	 Eq249flmrgshjrZgFG3vvaCpEU0xcmRA6weX7lkNl+Ef3koORToHeDRMqL8Pssg2Q/U3s
	 6ztUbuJSjHrAtYrCk6m655Aaj3cvdwU92t9M/4jVNuZD/lvTJuc4bLjv+CfvGgjgCfxtU
	 H1ETM7M+DT9xKHm8MiwOGNwm8P3WbjuZbW8WYILqJiVoT2V94V8/q3KhyznfpZc9ut5g/
	 k7RJQHDE+AFaclQd6Tly+LKQhIQeTmbX/Ll9ARaX1uKwOwBXATs28jJm7dYuR1ExDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KDEZBW2t;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF74606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 01:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KDEZBW2t
X-UUID: 7ba59ff0fa8311f1a7aecdb2598be72c-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=iQ/pzyfu6F1FUV/I3BMrou23p3S0m7NUJAnaI6wqWf8=;
	b=KDEZBW2t3H+7v6QVeyPqcHKajLZnnQ9iOizpe2q8N9mD6rOpdw4CyxL9UYFrYTgiOos377BRm9INDIigxlpNS5OBRCt3eaqzIaqtf3OQvAoYNo2WKbhc79n62QzA4LnGGJmhwHwVFLWcNv74UkLkCz+aBYHuU8cHWy2Zch1IKIo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8309c83c-de52-4d79-bb51-f159bb5cabaa,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:d3dfb44a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7ba59ff0fa8311f1a7aecdb2598be72c-20261218
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 494421639; Fri, 18 Dec 2026 09:36:44 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 09:36:43 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 09:36:43 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>, <jeff.hsu@mediatek.com>,
	Jeff Hsu <Jeff.Hsu@mediatek.com>
Subject: [PATCH RESEND] wifi: mt76: Fix coverity issue for dma init
Date: Fri, 18 Dec 2026 09:36:41 +0800
Message-ID: <20261218013642.3307950-1-eason.lai@mediatek.com>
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

From: Jeff Hsu <Jeff.Hsu@mediatek.com>

Check the snprintf return value writing napi_dev->name
free both netdevs and return -EINVAL when < 0

Signed-off-by: Jeff Hsu <Jeff.Hsu@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index a67880a9281c..2c5d67a5bb81 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -1157,8 +1157,12 @@ mt76_dma_init(struct mt76_dev *dev,
 	priv = netdev_priv(dev->tx_napi_dev);
 	*priv = dev;
 
-	snprintf(dev->napi_dev->name, sizeof(dev->napi_dev->name), "%s",
-		 wiphy_name(dev->hw->wiphy));
+	if (snprintf(dev->napi_dev->name, sizeof(dev->napi_dev->name), "%s",
+		     wiphy_name(dev->hw->wiphy)) < 0) {
+		free_netdev(dev->tx_napi_dev);
+		free_netdev(dev->napi_dev);
+		return -EINVAL;
+	}
 	dev->napi_dev->threaded = 1;
 	init_completion(&dev->mmio.wed_reset);
 	init_completion(&dev->mmio.wed_reset_complete);
-- 
2.45.2

