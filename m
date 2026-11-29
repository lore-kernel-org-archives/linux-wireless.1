Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980702;
	b=p3Z/k+XIvONQ6HXlmf4p2zFS1e6Jc11EueAkxeaJ3f7AEpgaoLb43IwltquYaJyOrbBy
	 RF18n26+ZD8KELxHIXi9T2saj5EEs7sJPb/fzfo8ympb15ztLNIZ1VC37G+avRon9Hasq
	 FBb3oMlMZvTgmgSubEiSch7wgVcjYrdt2MVBZQAZazeIUZpUEYaN2BhZb15V9Mk6s9iKj
	 4FYdUDVzXRq3htLLbhjjyRvwKnvSoILVmKNrAF+6y88Wf/Hb/7p2Va6KGWyFWprjUUJmC
	 z5HysIqIG+cFU0vsjxTUByD4Ig8xWqwe4kFvej1ZNH8tWQ6VAUvxEMRfz4Su6VEWKsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980702;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UrOrQiRXLM0U2razGLyDDUOcqm71aboQNHajUzREp14=;
	b=UM0vRpyf5ORRUHsJTP2hR9gla7atxHxlXQv0Yd6/w+G95Su18ZoK0DMp9AaDNHypkqze
	 QG/Sg7oFKbu5S3cryVk+t0u/1u01xJlzTcOgGGbuSWVsRVgwJuGmRWf5AZJhE5IJl8nXk
	 9Ym9Db7CivE8qomBdB5O/a2qB5EMCCVQ0yBJ46kRxVtm7aSnCp2fje+B9e7WS0yFUqMBf
	 RZ0AV2eQUJJ5ACyHkULGEwiHE2F8mcU9wa8tdggmIx3CjSJH6+oTm7r61/l7gf91Xc2R5
	 uxbOWRx3x/P3d33Zcb+Cn8ty3WOK+fJOOh/nSYnTC7FG5ETYSw8VF+/xZGpsTdcCQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=PrxGx9X4;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAD6606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 19:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAD6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=PrxGx9X4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=UrOrQiRXLM0U2razGLyDDUOcqm71aboQNHajUzREp14=; b=PrxGx9X4UAneF0gqWVZt99hlVQ
	k4QeL6nCfX+KlOnCSM1hrdenWanaxYv/d0nOM5XVL/u5OhJC/BYfenw9l7jo1I7oFhWUJ3iL+ZhXm
	AxY6vqI285ZMpaS8R/qlzDDkn7hy5D0SO5r9JxBBuU2KV3zeg+sN3j2GywHoLCpHVfvU=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcX-009vfL-1Z
	for linux-wireless@vger.kernel.org;
	Sun, 29 Nov 2026 20:31:33 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 01/20] wifi: mt76: mt7996: hold the wiphy lock in the L1 SER reset work
Date: Sun, 29 Nov 2026 20:31:11 +0100
Message-ID: <20261129193131.3367661-1-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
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

Since the beacon restore after an L1 SER walks the links of each
interface, it reads vif->link_conf. mt7996_mac_reset_work() holds only
dev->mt76.mutex there, and ieee80211_iterate_active_interfaces() takes
only iflist_mtx. An L1 SER with a beaconing interface thus gives a
suspicious RCU usage report under CONFIG_PROVE_RCU.

Hold the wiphy lock across the locked section of the L1 SER path. Take
it before dev->mt76.mutex, as the mac80211 ops do; no caller flushes the
mt76 workqueue under the wiphy lock. The full reset path reads no
link_conf. An RCU read-side section cannot cover the walk, since the
template upload waits for the answer of the firmware.

Fixes: f30906c55a40 ("wifi: mt76: mt7996: disable beacons when going offchannel")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 1a9e2a2db7a5..b2e871b679dd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2711,6 +2711,7 @@ void mt7996_mac_reset_work(struct work_struct *work)
 		cancel_delayed_work_sync(&phy->mt76->mac_work);
 	}
 
+	wiphy_lock(hw->wiphy);
 	mutex_lock(&dev->mt76.mutex);
 
 	mt76_worker_disable(&dev->mt76.tx_worker);
@@ -2810,6 +2811,7 @@ void mt7996_mac_reset_work(struct work_struct *work)
 	mt7996_update_beacons(dev, bcn_restored);
 
 	mutex_unlock(&dev->mt76.mutex);
+	wiphy_unlock(hw->wiphy);
 
 	mt7996_for_each_phy(dev, phy)
 		ieee80211_queue_delayed_work(hw, &phy->mt76->mac_work,
-- 
2.47.3

