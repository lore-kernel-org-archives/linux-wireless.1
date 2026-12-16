Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405543;
	b=detkFhFleJvOkx97x0vJtsYQwH4a4VCOj77f62B0vMA1sGxGMG9Pz5Om74Ba9EMZrJWX
	 bUf1wXcG4Lz1F/hAnrS8XBs5ujY0+wKx48IeoFwzzeOvsw+nHWoyHdZIF/zJND9bpAApP
	 yhjJJPFALirTVZYYzpau/WRaDrjk7H6x09v8c1ezapPauBvJcT2n892vsyYGY7tr+F0ee
	 R4S8dNf8JcfUvgxsP0TXUyd+VcFn26LgnyvjPe/ya2m5cInsU90zX1HGH0tgU+9MhXBFJ
	 ff5S3yM1sCj8rtNBp4rCrc3JjD0D5I+GUTrfovfs5Yiv+wiqAiTR828IKMNxptYEYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405543;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=dmFtD8ltWvEwVG1dLmOyOloPm25ZhEn0SMR2M74muKg=;
	b=zD4YZVlWsosv2Ml3TTBYS9q+/vdQeLMguTnEp6U2vlmAkungSn3fpXq0zGXHXnYPZugO
	 LwrvsFNcKTrv0yO4DXi5EtYgN2XBVBwJccnbLpqcuAeMzFzJ46kwPwEW7K+ECgZLE5HY1
	 Qx99x5BsRZ3pLl90waqst50z+Bn4qBceRy7INukh35h+35TdvKp33XfCe9pbwbOBQjYB2
	 qBLMX8r5y2npF1M37koIhsGJPvY9ticxBVYbiDy1gKPl1jD3JOXXiHUTqOhd1VbwCTxNU
	 pvzdKRx42BH2a1E96HkNENGALipWT72phOhEGQ+fleR/lRoeAIj0LW8Epi610Eq1XRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XLM7JB87;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDAC606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 07:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XLM7JB87
X-UUID: f30e715cf92011f1a7aecdb2598be72c-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=dmFtD8ltWvEwVG1dLmOyOloPm25ZhEn0SMR2M74muKg=;
	b=XLM7JB87+oKI9TDWzc3yP9X3i+9Q3bnL0le12EI0Bb4U1ZHHT79NvyYbpxxDLFobliORR8iR1AuB81ul44VORyLiQP145Gu+bE7h5ulpMTiOe6j/jXYDcuCtFtylfZhiUihBzMxcUQMt8AP4UHlUX6R5MTcJvOWNxhMckFZPS1A=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:59927e95-31c2-436c-99ed-cc2078f7747d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b3b9a14a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f30e715cf92011f1a7aecdb2598be72c-20261216
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 310996870; Wed, 16 Dec 2026 15:18:53 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 15:18:52 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 15:18:52 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <Tony-TC.Lee@mediatek.com>, <jb.tsai@mediatek.com>,
	Tony-TC Lee <tony-tc.lee@mediatek.com>
Subject: [PATCH] wifi: mt76: clear ret_skb on early return in mt76_mcu_send_and_get_msg()
Date: Wed, 16 Dec 2026 15:18:51 +0800
Message-ID: <20261216071851.1105865-1-jb.tsai@mediatek.com>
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

From: Tony-TC Lee <tony-tc.lee@mediatek.com>

Callers of mt76_mcu_send_and_get_msg() commonly declare the response skb
without an initializer and rely on the helper to set it. The helper does
not do so on every path: it can return early through mcu_send_msg or on
an allocation failure without touching *ret_skb at all.

Existing callers only use the skb on success, so this is not a runtime
bug today, but it leaves the out parameter undefined on error and makes
every caller look like an uninitialized read. Clear *ret_skb up front so
it is always valid on return, matching mt76_mcu_skb_send_and_get_msg().

Assisted-by: LLM
Signed-off-by: Tony-TC Lee <tony-tc.lee@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mcu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mcu.c b/drivers/net/wireless/mediatek/mt76/mcu.c
index 7149b2f7aafd..377c495eb6a1 100644
--- a/drivers/net/wireless/mediatek/mt76/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mcu.c
@@ -58,6 +58,9 @@ int mt76_mcu_send_and_get_msg(struct mt76_dev *dev, int cmd, const void *data,
 {
 	struct sk_buff *skb;
 
+	if (ret_skb)
+		*ret_skb = NULL;
+
 	if (dev->mcu_ops->mcu_send_msg)
 		return dev->mcu_ops->mcu_send_msg(dev, cmd, data, len, wait_resp);
 
-- 
2.45.2

