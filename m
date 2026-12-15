Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316238;
	b=0dy7HtyuUAQI0SNMTQBYtiyX4nh0yk0eQvsRc9yz4WdW4ulSUaPV/8kE4l1di6iU8QOG
	 WhpbWAEG64MWqSy+K33v6uDhhYt9pq/JYTWrbQjbVNIKNuVLGvtlPM0xeqKZBthHtcXFo
	 UKh5f+P7KdJfPlC2VI3cVk5mFq7O27b+Mh704+2KSwlRiQ/aSyDNygbRVdKb8VOkbxKPJ
	 W4NlxPB5DSIoJNfeI8Pw07WrdPSbeJ0pq+QS5jtvYBER799++v2pRG3qyimjCTnbSW05q
	 RDTGcGl2T6wjAqzESztziVjmur1FETOa2qESTwx7b+sPh3/jNqOqiXmL0b6OW8OTgTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316238;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=1CYpyUyu4aY1P2dvd931YgfrT6n8Tk3ojdRkmGRmcg4=;
	b=cC75iAqBXR10++jeK3bXDPXH6tfIwHZHbGTiJxMzK91/gWyMds/V5TCdI9CcAi5H6NHl
	 IYGX9FBpyeXO4iHphZ9YjhypAFD+bjz4tzEYcG4JO5ihzZquNdwmW2E8Wcsc67lYA5geV
	 JxxLqRkQU72pFw8yS64hLQ2ofVfzDBgwTB/7OnAdeaW6nhu8iFlOnlEHNLoq43bo6Cu2X
	 wVb/+5jUWTqSb5iwPAPBAzx4hAfJNGHfJq/CXwS5J6mB3BizzXCuf+DcgGRf36P5uUe+Y
	 HdDNBYC2/ZpEJTGoi/ICOT0oIZblQHlYRDC7wyVgAL6D8yhNlXvZlGDYx9tOBDZZaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="gcfM5/kC";
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F55606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gcfM5/kC
X-UUID: 07111e46f85111f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=1CYpyUyu4aY1P2dvd931YgfrT6n8Tk3ojdRkmGRmcg4=;
	b=gcfM5/kCkuHWLFO5YW3KbASjwZEQnpFGHfw8E8abOxw9Zwx9qcAvidqMLNx8y7AlYZiOGXvKh00CJe0Jfha5QQLhdnktvC+l2cqbJM1bwBsqkdBcXUpu3HkqIBemEAo0HvnU9qcx7Nkwcz4so/YM2Qh5U6WavlBQRDcJBHgJNd4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1b3effe4-b710-4c16-83b3-e8217975171c,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:4ca95895-eedd-4f4d-b128-fe947648c8c6,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 07111e46f85111f1a7aecdb2598be72c-20261215
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 566691607; Tue, 15 Dec 2026 14:30:31 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 14:30:30 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 14:30:30 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>, <eason.lai@mediatek.com>
Subject: [PATCH v1] wifi: mt76: mt792x: fix RX race against mt792x_stop()
Date: Tue, 15 Dec 2026 14:30:26 +0800
Message-ID: <20261215063026.358242-1-eason.lai@mediatek.com>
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

From: "eason.lai" <eason.lai@mediatek.com>

mt792x_stop() clears MT76_STATE_RUNNING but does not wait for an RX
poll that is already running. Frames that passed the RUNNING check in
mt76_rx() before the bit was cleared are still handed to mac80211 from
mt76_rx_complete() after .stop returned and mac80211 cleared
local->started, triggering:

  WARNING: net/mac80211/rx.c at ieee80211_rx_list+0x73c/0xf88 [mac80211]
  Call trace:
   ieee80211_rx_list+0x73c/0xf88 [mac80211]
   mt76_rx_complete+0x1cc/0x3a0 [mt76]
   mt76_rx_poll_complete+0x314/0x5e8 [mt76]
   mt76_dma_rx_poll+0x1f0/0x8b0 [mt76]
   mt792x_poll_rx+0x74/0x150 [mt792x_lib]
   __napi_poll+0x44/0x328

Call synchronize_net() after clearing the bit so any in-flight RX poll
completes before .stop returns.

Tested on mt7925e: toggling a monitor interface down/up on a busy
channel hit the warning twice in 1000 cycles before the change and
never in 3000 cycles after it.

Signed-off-by: eason.lai <eason.lai@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt792x_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_core.c b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
index fc96ea5805c5..2b3792cc7479 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
@@ -277,6 +277,9 @@ void mt792x_stop(struct ieee80211_hw *hw, bool suspend)
 	}
 
 	clear_bit(MT76_STATE_RUNNING, &phy->mt76->state);
+
+	/* wait for in-flight RX polls that passed the RUNNING check in mt76_rx() */
+	synchronize_net();
 }
 EXPORT_SYMBOL_GPL(mt792x_stop);
 
-- 
2.45.2

