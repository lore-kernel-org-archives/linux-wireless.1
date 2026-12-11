Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950020;
	b=UxiVxHEighNpgj8fSUhZCsclq3VsccVsClL1kLfD2aVdpSKQsY3jPlO/G/IuZLX37NkE
	 JXFJDYolMwk1K5jbAW+9r6c2gUd9O0sqph9JJG2cZCKFKT1oZSOAQItINI98iT5fp6W5o
	 atKDasvRG8qHzmw80in98MgNLKQQl/DfxsStYad7weOeZN9q/hrl4pmQ0YE2uD/ztdz3o
	 U8iW/DJyyEkx4yZLgDOb6KnI+UpaVqbxl1Aus/OIUzD4mLMzvxhcDXcMDYOHMwrm2wNuw
	 bfOQDQhND5vIR74qMjdT/Vp+xHyskvD8w+pgWpROHr+3iBXn2PyQ7RkTKzghIFrwtog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950020;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=jD3x36dXTEi8VFhEpf+NKvCQgFl+FpUuIx+0CK2NkGA=;
	b=yQ6hKFLo5OYTAUbWatrNVoI6xvBO7P7W7pT/EZwdHzVTjveYyEaknBjoczM7Id9qK/wz
	 g5o5lVZXYNAjpob10AeJ7hGbT+CNpyPIJZh/O6cmVxWyI/K1BvRhLRBKCOM7EUB2geHXK
	 McqNkpuOnRPXNfJlmj1e31DZIxA7QLQsAfjE6BiBFAaOGdSnzs6vbGMJ4/EWLWGhI6zWw
	 AcBJzF7ItRlqzOgZhRF+LTtXjNUxixrnIi5ZRlExSdj2qtk8gMK7tUq4SVZ+XssO/yJ9z
	 OpmYD6PdCdgRIrOKxlbA7lwqpOl4vnWRdkemM8I9wfJAGYExqbCbyzn2VxFN5BMSEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="m/uZoO0R";
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0BC606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 00:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=m/uZoO0R
X-UUID: 5877f410f4fc11f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=jD3x36dXTEi8VFhEpf+NKvCQgFl+FpUuIx+0CK2NkGA=;
	b=m/uZoO0RBPEy4bpWdRZf/nwacf/yNxUUrLt2Z8RWPbjxlK9v8f6nfNYRi/wCjca0C6a9DE1OkLBpw0U6NrVX9/pRDkJyF2lVRhFK4QxK5UMA3jJUDqjOLHr/S/bw9RS8wVxGrJ1jZc86lY3rTMYDDfrgwgYZN604FST0u2EC2jI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:7b360c95-9fdf-4fb8-a503-dd21b78f684f,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:26572dd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5877f410f4fc11f1b9cf3d4034dccee2-20261211
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1282170474; Fri, 11 Dec 2026 08:46:47 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 08:46:46 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 08:46:46 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <Evan-ym.Li@mediatek.com>, <jb.tsai@mediatek.com>,
	Evan <evan-ym.li@mediatek.com>, Sean Wang <sean.wang@mediatek.com>
Subject: [PATCH] wifi: mt76: cancel CSA timer and work on interface removal
Date: Fri, 11 Dec 2026 08:46:45 +0800
Message-ID: <20261211004645.2080614-1-jb.tsai@mediatek.com>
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

From: Evan <evan-ym.li@mediatek.com>

Both drivers initialise the per-vif CSA timer and work in add_interface,
but removal does not drain them. Channel-context unassignment only
cancels them while csa_active is set, and the callback is disabled for
firmware without CNM support. A pending timer or queued work can therefore
outlive removal and access driver private data after mac80211 clears,
reinitialises or frees it.

Synchronously delete the timer before cancelling its work in both
interface removal paths. Do this before acquiring the device mutex
because the work also takes it. Keep the existing CSA abort and
channel-context cleanup for earlier cancellation.

Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
Fixes: 7900da40e315 ("wifi: mt76: mt7925: introduce CSA support in non-MLO mode")
Co-developed-by: Sean Wang <sean.wang@mediatek.com>
Signed-off-by: Evan <evan-ym.li@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 3 +++
 drivers/net/wireless/mediatek/mt76/mt792x_core.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 387e0b898661..155c0cfe626b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -536,6 +536,9 @@ mt7925_remove_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct mt792x_bss_conf *mconf;
 
+	timer_delete_sync(&mvif->csa_timer);
+	cancel_work_sync(&mvif->csa_work);
+
 	mt792x_mutex_acquire(dev);
 
 	if (dev->nan_vif == vif)
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_core.c b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
index fc96ea5805c5..87ca1098d9d9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
@@ -325,6 +325,9 @@ void mt792x_remove_interface(struct ieee80211_hw *hw,
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct mt792x_bss_conf *mconf;
 
+	timer_delete_sync(&mvif->csa_timer);
+	cancel_work_sync(&mvif->csa_work);
+
 	mt792x_mutex_acquire(dev);
 
 	mconf = mt792x_link_conf_to_mconf(&vif->bss_conf);
-- 
2.45.2
