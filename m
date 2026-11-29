Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980702;
	b=cSGR/43DXlX062MkHxYfFogti8cHbEYIZQHPbGAMWfsQmCfT/4RODSJNIR3x+mXkGS12
	 oCxW1cNClskfNG/JuIZd0dtqD3LRKmdKLtkl2BJytA3l6I8pWFfiXcwWRBf3buWLzECOz
	 Xwa2EVz0EE2Wz4UYtDQXZW1Z+GaGukJYB0q+jNciyaScJebEAz9K2zWNPBG2EbHyKGwQd
	 Ac+H6IoWjzP9oKS/iech71QCg30cO7K7BMPSNe1gvBE95FPWXHGaDBRF4SkRxm5//2ABl
	 0ZJB53P+AvCMM24F7wT3QoWD06PQzijo9JSEALxtVQ0Kjs6zsDN1jG6cVI5Fq/SfTCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980702;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+PDSqYguIAmqlIgU3GA6xgsKbSGpIER94kNl8+QWRpI=;
	b=eMNZXyI8EJdVSAdsJhghhZXnhgJn3Hu0DJgPSsXLEsnzbsu2rQKIYorXauczn93eKRFO
	 q06+Dt2JQKWHwsQSWQ8486PYj/H9GQRWHpX09h5WqQYGMioO5s1pNmgxIuQUOI6vr+QT3
	 9LNAjXpyfM07rRmCZ2BPMbq3oLVb/PI7MiGfbZ8L9ojmpt2rXpPoleKkwMTZLQRVCwSoy
	 auQNUYGOPz+7xqZYjCsOHdWyVMTl4p7x2XvXfm/lYR/fugIcHT8sx41rRn7j5yGevzqYN
	 AKFmujHe9qo4xcCXmYiBRCk54Nx3Tjix6D8Iixzb5aUPwLwXbBa84PvVJZbbhyJdzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=M1X5NH4J;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF4B606A325
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 19:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF4B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=M1X5NH4J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=+PDSqYguIAmqlIgU3GA6xgsKbSGpIER94kNl8+QWRpI=; b=M1X5NH4JegUbabKp01KiIeA+Bz
	CsoIWWUlZBcdECq95SdWfIxGGS64Bpp7WCYBjdk03OKJE6pebd2nAN9lpNcYbx1G6neomAU9l5qPC
	EtdYj0BZMN3MKvihsk+pL5aGi8H263zLgidtiPSsKe6EiM1c9aBatwZ/8RswgDTO61WI=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcY-009vfL-0L
	for linux-wireless@vger.kernel.org;
	Sun, 29 Nov 2026 20:31:34 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 05/20] wifi: mt76: mt7996: name the link and the error of a failed key install
Date: Sun, 29 Nov 2026 20:31:15 +0100
Message-ID: <20261129193131.3367661-5-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129193131.3367661-1-nbd@nbd.name>
References: <20261129193131.3367661-1-nbd@nbd.name>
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

mt7996_key_iter() installs the keys of an interface or a station on a
link that is added. If an install fails, it warns without the key, the
link or the error. mac80211 still holds the key as uploaded, so it does
not encrypt frames for that link in software.

Print the key index, the link and the error in the warning.

Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 5b0f6f931de4..62b24f87d980 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -295,6 +295,7 @@ mt7996_key_iter(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		void *data)
 {
 	struct mt7996_key_iter_data *it = data;
+	int err;
 
 	if (sta != it->sta)
 		return;
@@ -302,7 +303,9 @@ mt7996_key_iter(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	if (key->link_id >= 0 && key->link_id != it->link_id)
 		return;
 
-	WARN_ON(mt7996_set_hw_key(hw, it->cmd, vif, sta, it->link_id, key));
+	err = mt7996_set_hw_key(hw, it->cmd, vif, sta, it->link_id, key);
+	WARN(err, "key %d not installed on link %u: %d\n", key->keyidx,
+	     it->link_id, err);
 }
 
 static void mt7996_vif_link_teardown(struct mt7996_phy *phy,
-- 
2.47.3

