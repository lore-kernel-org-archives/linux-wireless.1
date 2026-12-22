Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906018;
	b=NRKrLSdSuD2LgoPRtTMnGt710r/O5ykRDwDYddbv7DBSE9BBle1jHMEFjBHpbpK6l6Dd
	 nzrSIkfsiddDIZPU4pHqWi0ZowGTCQMu6hfowTGkINLVAolr1qbt0HpYyr9KpMzr03BtB
	 Rn6LqlHHPK1V6LOaC8VQPyYePcZFGs2ikZERkwFUHqY7yuPFmy4Le168vBixx1O54+Jcx
	 gQ/Q0TMHCGbYwhIjSF8CcwE89NWzaQriZWW0Wt73F7G6BLyQT+CVpSnj9O2BMv2HMphjU
	 rM9wMprtlHAJuDNRC3Mbo/TkJRUU+/TxCRQQDlcZH/R5CCrNsRmMw/2HTuVPl1MSDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906018;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=S/6JG1K43j+doIV9r2miKFbxs9K9LSq+wgTA60aJziY=;
	b=vfXYGaLEDQot3RXIQjnwvE8QsoVk2b4PfFZ8VYFUfsKU8yPpsePdG8KrGK4qg98Enz3H
	 fxK3bQB8fHs0SN7PiSn0wFNTqVWDQ7gN349P1pxa9tRzqefpM6esi3HNGeAeUwAG3Ao39
	 8XVIBGKc+oCtlCcQqrYsueQsQDII9a7rWjE69l0fzCttmWHoaRXgTKLAVcMJebDe091Bc
	 0edB6iEZIVQuolZd7WIrbiblzsgN9PBeoziKYg/qr4nhhECaHptHFw2YSDbESpScIljHI
	 Qsj5E+GiEVAW0i7putHQxsixsS8dEXAO8L/GkwiAeWbMwFKIHXcSBNQIrVFuXuY10gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=P8jKRvtf;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0291C606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 02:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0291C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=P8jKRvtf
X-UUID: 336fe8acfdae11f1a7aecdb2598be72c-20261222
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=S/6JG1K43j+doIV9r2miKFbxs9K9LSq+wgTA60aJziY=;
	b=P8jKRvtf7ANDh1MmT2L5eFK0XhAIaQih1+hpfxR+SA4Zqs3hBidnc8qFuvx4vPkMdnNWBtJ2uH5B4lxSf/PwPVC2fQBN2HIyuvEopB1cclxHgiRyPYkulHFrLRSiy/AAMpH0tJeeuTXMcmsHU9Ytb1fNjKrwp0waC+dIt/yGQw8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:43f39471-5bfa-423e-9a95-c4cf07777da2,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:8220bd38-fd43-420b-8d3b-9ffa86b11dda,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 336fe8acfdae11f1a7aecdb2598be72c-20261222
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2009047559; Tue, 22 Dec 2026 10:20:05 +0800
Received: from mtkmbs13n2.mediatek.inc (172.21.101.108) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 10:20:04 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 22 Dec 2026 10:20:04 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <Evan-ym.Li@mediatek.com>, <jb.tsai@mediatek.com>,
	Evan <evan-ym.li@mediatek.com>, Sean Wang <sean.wang@mediatek.com>
Subject: [PATCH] wifi: mt76: cancel CSA timer and work on interface removal
Date: Tue, 22 Dec 2026 10:20:03 +0800
Message-ID: <20261222022003.428005-1-jb.tsai@mediatek.com>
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
Signed-off-by: Sean Wang <sean.wang@mediatek.com>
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
