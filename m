Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980702;
	b=DHh7q14NUAjFCuS/R+xhRNW1gUuEga54p5EstELDw4PZYE3T0vRm4CGsaKKmIobCyJGS
	 mBYIi0E3gUySiMzvul6M3/N3yYfIsMNpDtF0DGT7+wF8d2y/sFrrGDXOtMkgho1xFSOF0
	 RJX9QqHsxYuPdz5ZZoLP3DJjch2PY8ggskK6YTrXc6Bhm1PRI7/+sWqza7TVNkbAIQMq1
	 IyqV1vPXj6xWcfunhHCp2gGNLVv3z7qwesDiZHh0FK5lse2a1e2EAQlLY6cYGE3/7aKnp
	 jyxvFx+RUdnFiBYpu+MhP05f5R4L8LiZnmEno7NWmzoG8gDR3XJXc6K1Tn+YCE4EElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980702;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S9SORfUB2lI/7WAzx8wMG/9o5wjaJ+I8v8iF7kUBAPg=;
	b=bA6Qvnkt4aVS4JWYFySpEVMd3meuYoj2gZy2ibqdQJVyDagtyEVLZUprM4+BNXH7R26m
	 kv5iitCLfnJKR6g9OotBMormTXMXxNo17Z6lkjtO4U1CyVCuoGvO0fTiofzT6x/NFOOgF
	 aSDRZ79PegDYqJiLW/rprmWOt/LqZ1e/44A0ccICwIUUGU4nrPzo22tZrWvss1lR8fckI
	 KenH8DjSsQn6RWLo1RIizc9JljopLX3gGNNXapaqAelxwhrt3OxnPt7+JfUB/b5XWF3DF
	 qpVjJ8dBy+TbAIzZWFSdz0bxUicKU90cBZPLO/6Uc9T+Z7LBA46rPyeWYN3EqYgvU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=Q9LsQ5uq;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8DD606A32A
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 19:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8DD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=Q9LsQ5uq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=S9SORfUB2lI/7WAzx8wMG/9o5wjaJ+I8v8iF7kUBAPg=; b=Q9LsQ5uqKMFnZjVBKgfwTUqTtA
	E3rl+7XF5SQc1BqFPMn9He4aner0oCwYW/v7ELgxLgZ8Y2JZhFxMmCRWKLp8+6Esc+rXKLuXXCbe8
	FTr8fCJvw/bzK7+hTh3oDXHqXouVMwEEB+xc6uh8/yw5j+JBqzpJD9+us2pDO+yrjCpQ=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcY-009vfL-0r
	for linux-wireless@vger.kernel.org;
	Sun, 29 Nov 2026 20:31:34 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 06/20] wifi: mt76: mt7925: send the HE capabilities of each link of a peer
Date: Sun, 29 Nov 2026 20:31:16 +0100
Message-ID: <20261129193131.3367661-6-nbd@nbd.name>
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

mt7925_mcu_sta_he_tlv() passes the station to
mt76_connac_mcu_sta_he_tlv_v2(), which reads the HE capabilities and the
bandwidth of sta->deflink, the association link. mac80211 fills the
capabilities of each link of an MLD peer from the elements of that link.
STA_REC_HE_V2 of every other link thus carries the HE capabilities, MCS
maps and bandwidth of the association link. A 5 GHz link of a peer that
associated on 2.4 GHz, for example, gets no 160 MHz map.

Take the HE capabilities and the bandwidth of the link station, like the
other STA_REC TLVs of mt7925. mt7921 has one link per station and passes
its deflink.

Fixes: e2f10f5bdd68 ("wifi: mt76: mt7925: extend mt7925_mcu_sta_he_tlv for per-link STA")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c | 9 +++++----
 drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h | 3 ++-
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c      | 2 +-
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
index afb5717a7825..3241e1ce2ef7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
@@ -822,9 +822,10 @@ mt76_connac_mcu_sta_he_tlv(struct sk_buff *skb, struct ieee80211_sta *sta)
 }
 
 void
-mt76_connac_mcu_sta_he_tlv_v2(struct sk_buff *skb, struct ieee80211_sta *sta)
+mt76_connac_mcu_sta_he_tlv_v2(struct sk_buff *skb,
+			      struct ieee80211_link_sta *link_sta)
 {
-	struct ieee80211_sta_he_cap *he_cap = &sta->deflink.he_cap;
+	struct ieee80211_sta_he_cap *he_cap = &link_sta->he_cap;
 	struct ieee80211_he_cap_elem *elem = &he_cap->he_cap_elem;
 	struct sta_rec_he_v2 *he;
 	struct tlv *tlv;
@@ -835,7 +836,7 @@ mt76_connac_mcu_sta_he_tlv_v2(struct sk_buff *skb, struct ieee80211_sta *sta)
 	memcpy(he->he_phy_cap, elem->phy_cap_info, sizeof(he->he_phy_cap));
 	memcpy(he->he_mac_cap, elem->mac_cap_info, sizeof(he->he_mac_cap));
 
-	switch (sta->deflink.bandwidth) {
+	switch (link_sta->bandwidth) {
 	case IEEE80211_STA_RX_BW_160:
 		if (elem->phy_cap_info[0] &
 		    IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_80PLUS80_MHZ_IN_5G)
@@ -962,7 +963,7 @@ void mt76_connac_mcu_sta_tlv(struct mt76_phy *mphy, struct sk_buff *skb,
 	/* starec he */
 	if (sta->deflink.he_cap.has_he) {
 		mt76_connac_mcu_sta_he_tlv(skb, sta);
-		mt76_connac_mcu_sta_he_tlv_v2(skb, sta);
+		mt76_connac_mcu_sta_he_tlv_v2(skb, &sta->deflink);
 		if (band == NL80211_BAND_6GHZ &&
 		    sta_state == MT76_STA_INFO_STATE_ASSOC) {
 			struct sta_rec_he_6g_capa *he_6g_capa;
diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 605030f70a02..a4d08b1f4ea3 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -2092,7 +2092,8 @@ void mt76_connac_mcu_wtbl_hdr_trans_tlv(struct sk_buff *skb,
 int mt76_connac_mcu_sta_update_hdr_trans(struct mt76_dev *dev,
 					 struct ieee80211_vif *vif,
 					 struct mt76_wcid *wcid, int cmd);
-void mt76_connac_mcu_sta_he_tlv_v2(struct sk_buff *skb, struct ieee80211_sta *sta);
+void mt76_connac_mcu_sta_he_tlv_v2(struct sk_buff *skb,
+				   struct ieee80211_link_sta *link_sta);
 u8 mt76_connac_get_phy_mode_v2(struct mt76_phy *mphy, struct ieee80211_vif *vif,
 			       enum nl80211_band band,
 			       struct ieee80211_link_sta *link_sta);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 0afe38348bc9..9a2d428a814a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1926,7 +1926,7 @@ mt7925_mcu_sta_he_tlv(struct sk_buff *skb, struct ieee80211_link_sta *link_sta)
 	if (!link_sta->he_cap.has_he)
 		return;
 
-	mt76_connac_mcu_sta_he_tlv_v2(skb, link_sta->sta);
+	mt76_connac_mcu_sta_he_tlv_v2(skb, link_sta);
 }
 
 static void
-- 
2.47.3

