Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966683;
	b=HFC4oY628lAfIlcRt4T+zJm0LlpsYnXvHI+bwLimRSm/CYlEj9KV3A13FMxe3r/WwOFg
	 qahV/guZdl/Hwp7seamjJY5XbR1kz9QAPHg8616RE6crtd5gQxAz6116EvFGlvA72aUy7
	 TBP+JLVJjcM0Xdak4mxCRZwtiH3Shdkcxm7eZlA1FOUeXlq2fpVt5Ue0qIVHJ/Vn2duCb
	 GFlKL5xI0MXnN/6SoZGdmBOWSufxcnykRTeiLIHG491w1NrSWv9E0hIDC9oUI1JyTIPUb
	 Ov2631rYm9s00tPCkwb+JCMQDkj9wjE0rx0Ye+2b+gqmeHNi/tDNzINuC//d1wLKBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966683;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=Ors2ZBTiJLUom7iy1Cf4CpgGWRCTzlB+nMI4WCwrHsQ=;
	b=pZR1q8wxEabJxn9LHGzQ3J5AosSxz/z4p7h/+GVWSlMNZNDhMDbzv3oKKFsU3LFEFCOG
	 AHSzaOIgV0bnQy0/DJbhy+dudnlamuYpmbNpxSDQeZP6/5mtecp0aHVaRfRjL5RzSk6vd
	 lELDi3NhDCcVNdlq+OhlF+tbAa8M+LC2ASGlSAWFh+4rqWIHxzpu7bmYLCiSd9UG9b3Hm
	 y/0ThXd6DmiAezg5usWIVWiSaOb3L/Q/teKgcb8cEGnhPR0Te/VHju+g9N2Ae6MEq5qdm
	 FFW42UFQR5piexao327vfjIC2VI7NGeHS9s8vBn+xBBaha22Dfuqccugy3vlxjjUbTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KjCmgr2x;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2085606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2085606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KjCmgr2x
X-UUID: d4f894aeec0a11f1a7aecdb2598be72c-20261129
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=Ors2ZBTiJLUom7iy1Cf4CpgGWRCTzlB+nMI4WCwrHsQ=;
	b=KjCmgr2x1H+Qw9YecKY60zle24nbz2rd/5jOo/HXkzH9Xhggin6PeUxDiOMKEweahTGbwwJ4GqAnYTvaNL+9cS8j+UMDH3XPyZXXcQqy9JetQ6QEHv2GTh63DHUbEjD+wknnw8v2PpBkpomBxk0RCEYdQOPJ6jUUmVV9vRcwkfk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:615e331f-8621-49f9-9ea0-ae6ecd232cc7,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:379f371a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d4f894aeec0a11f1a7aecdb2598be72c-20261129
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2083290797; Sun, 29 Nov 2026 23:37:49 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 29 Nov 2026 23:37:47 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 29 Nov 2026 23:37:47 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [mt76-next,0/2] wifi: mt76: mt7921: use the BSS chandef for ROC
Date: Sun, 29 Nov 2026 23:37:33 +0800
Message-ID: <20261129153735.2141924-1-emery.hsin@mediatek.com>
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

The mt7921 ROC request always carried a 20 MHz bandwidth, the center
channel of the control channel and a secondary channel offset that was
never set, even when joining a wider BSS channel.

Patch 1 moves the mt7925 chandef to firmware channel width mapping to
mt792x so mt7921 can reuse it. Patch 2 fills the ROC request from the
BSS channel context chandef on join, as mt7925 does, and from a 20 MHz
no-HT chandef otherwise.

Emery Hsin (2):
  wifi: mt76: mt792x: factor out FW channel width mapping
  wifi: mt76: mt7921: use the BSS channel definition for ROC requests

 .../net/wireless/mediatek/mt76/mt7921/mcu.c   | 51 +++++++++++++++----
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 22 +-------
 .../wireless/mediatek/mt76/mt7925/mt7925.h    | 11 ----
 drivers/net/wireless/mediatek/mt76/mt792x.h   | 12 +++++
 .../net/wireless/mediatek/mt76/mt792x_core.c  | 21 ++++++++
 5 files changed, 76 insertions(+), 41 deletions(-)

-- 
2.45.2

