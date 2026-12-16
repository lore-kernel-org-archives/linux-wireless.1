Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403045;
	b=IVLE0FvkSsS+JmCx4LH1DhAzb+wXrM8GTe+VSOSNx4CQoLTEwX6lVYtDiX7I1LmUdGzt
	 2zy4F319+35ksH5eSht/RyBFJuNbaTHqmfFIiFiOVqJJ+CdD6oyLXCt0hUMNv8mV8l3Rq
	 3GlO74/WTd+TnzobjqhGnCXZXlyRKZ1SXOpFG4PKUpKHTXYQR7HAGV4vFHKFn6I5C1GsT
	 mfrnJXgYTH201Q6VqjXB7wKRY41y6dalCE/f2EztohG5MdoVoRvvv8cHi9xs46hGjpexV
	 w8MkVmqKOqr+tLNCbjCHXpNgfAC9y0T184PCo7tnO6jM7jmzrWw9tZoFelAP/dDPcTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403045;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=iLY/jMuGvG1Kj1CXVbMcMOmba/43KVeJGtOSy/0XGDE=;
	b=TEoLKvVkS+agDSYl4HM3A4McXAR60JNMC6ml7VUerewZuYOG+rk6BGDGewi445o2gq34
	 PRCB1FubQJzCpWPQhIGIgtVaxm1Kn0URoMNT4FW9g4qbB5E6yLHnnOQIYD27K0FFwkWRJ
	 u7+9+cuxtUNCogAmj+ZWBc0c1nDPzf2Lz+CEuPW5fr99rDYpqUz7k8a+zY7X/Y8Vyoi/w
	 kjqBfHT0eRc+r+J418lBV9pc4ehaJEERzRNOaSKTFvhITaBvjbuVF1rfMzUJzVVZttsId
	 Ez9kwyNZMFNkcvPSKDe3+voKdNx3bghVWRbrfsiQRE6f0D3Fa8gH9ZTBIxivKJDXIwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=jhvWikIp;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8525606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 06:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8525606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=jhvWikIp
X-UUID: 20a0083ef91b11f1a7aecdb2598be72c-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=iLY/jMuGvG1Kj1CXVbMcMOmba/43KVeJGtOSy/0XGDE=;
	b=jhvWikIpvrUNQKlL0745JcKDx4/AgHFUvfIYRQNwYb33cgCb9+YGU/Q81/jWwHoPcO2DWpVu4CZeXeczrjINcIZ0RY6ZKb4hY861Hf9gyXX4kU94bgm0JNkUrD4l0Pp9mlKhy8owarOn/nBX10NiPxgX5cylB++7Arga5OckJlg=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:73bbe892-6edd-4034-bdde-f2ebe556b231,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:acc363d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 20a0083ef91b11f1a7aecdb2598be72c-20261216
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 673855655; Wed, 16 Dec 2026 14:37:13 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 14:37:11 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 14:37:11 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <jared.huang@mediatek.com>, <jb.tsai@mediatek.com>
Subject: [PATCH 2/2] wifi: mt76: mt7925: fix ANT_SAR command layout
Date: Wed, 16 Dec 2026 14:36:33 +0800
Message-ID: <20261216063633.1084132-2-jb.tsai@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261216063633.1084132-1-jb.tsai@mediatek.com>
References: <20261216063633.1084132-1-jb.tsai@mediatek.com>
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

The firmware gained a fourth control dword in the ANT_SAR command,
moving the per-antenna limit table from payload offset 12 to 16.
mt7925_ant_sar_tlv still describes the old layout, so the firmware
reads the table four bytes early and the last four 6 GHz groups of
each antenna pick up the next antenna's entries.

Signed-off-by: Jared Huang <jared.huang@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index eaf5389c3528..c3af6f024a3d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -584,6 +584,9 @@ struct mt7925_ant_sar_tlv {
 	u8 rsv2;
 	u8 limit_type;
 	u8 alpha2[4];
+	/* FW DWORD_3: must stay to keep sar_limit at payload offset 16 */
+	u8 lg_mode_en;
+	u8 pad1[3];
 	s8 sar_limit[MT76_SAR_ANT_NUM][MT76_SAR_BAND_GRP_NUM];
 	u8 rsv3[2];
 } __packed;
-- 
2.45.2

