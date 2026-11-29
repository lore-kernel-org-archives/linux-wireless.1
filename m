Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980702;
	b=FdibotWuSsPkf1YbmvPu5MwiXpZee90/Caw7G5Y/XW77SBiFGW/Vy0xenD776pbh/2BM
	 GhMzUUUH4n8zO4b77oMWaDYmCKqeWygwLBBUFpwE8jxzI3JTGDyAGDJRpQas/AZqw6E9g
	 srebJSwj0KKDH10QY+MnqrwcqhV4MIFxdvJhX9AsIgp+pd4Bybje8frf7bBnRR88FBoca
	 x7IXjvzKilQQaIfV+43d+1UZwsSEULsLTg7CSgTESXqjM2unxrjlIp/IpTk1X+FF+EYHC
	 hGyAIwGSQz3MXABEoal7GI/raUPA/N7IIWgAVcDLE7sX1OYkVwic+UhD3cadhvbsPOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980702;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mWnd7ycKxDuOeVQaGjcPHishf3YhlgdgYLuebbe32U8=;
	b=Hb55hOBwkEy0YvlPtwIYJ5RS7Rhy9NbWuVev67P0f4UQ/giqTgZSUCCh8V3jQz746s72
	 xpZ09TmCnFPS+xKb9l+80IJIYSawC0TBKZ/BurWAO/2lFxz8Umi0qxx4h/aWVCD1ZmQCZ
	 hqnMCjclVRqkxeKODzgVavjFsCsV0o0h7a3QVGUslY+zuM4b9UOsPVL11N59VFHmI1YoJ
	 TpVvhaNf7i99fUvVJWkoYQ8MUSSogNj4rEvKZu2yfXE8S9+khiMpicDY3K18WY9S3TWBY
	 aFPW0P49Jm7VGww3Gzgn9MRSgef72CfL0O8AP2cdncfs4idkQwBrZxuvWa3aze4wg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=jeAUhT48;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A3B606A33D
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 19:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A3B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=jeAUhT48
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=mWnd7ycKxDuOeVQaGjcPHishf3YhlgdgYLuebbe32U8=; b=jeAUhT48xXxCJJyKrp/0PTiSzs
	zQgKnCFn4zCNXho4nntFAKU6hUGbYP+1dnnCCdPvgNBTjogY/ySFEueJhMa0I9whQaO/y/NIsqR+9
	ZbsL9ZW/qSDD3XF2HHrZCsvDrt1pfEiv5GtoM8pv80+8iYLXrY4zQgVmcwR0dfYCfsHA=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcY-009vfL-2O
	for linux-wireless@vger.kernel.org;
	Sun, 29 Nov 2026 20:31:34 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 09/20] wifi: mt76: mt7996: read the EHT capabilities of a station as LE
Date: Sun, 29 Nov 2026 20:31:19 +0100
Message-ID: <20261129193131.3367661-9-nbd@nbd.name>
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

mt7996_mcu_sta_eht_tlv() reads the EHT MAC and PHY capability bytes as
host integers. On a big-endian host the firmware thus gets these bytes
in reverse order. The casts also assume an alignment that the u8 arrays
do not guarantee.

Read both fields with the unaligned little-endian helpers.

Fixes: 92aa2da9fa49 ("wifi: mt76: mt7996: enable EHT support in firmware")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index ba0e2a266d0a..65f2563d856a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -1753,8 +1753,8 @@ mt7996_mcu_sta_eht_tlv(struct sk_buff *skb,
 
 	eht = (struct sta_rec_eht *)tlv;
 	eht->tid_bitmap = 0xff;
-	eht->mac_cap = cpu_to_le16(*(u16 *)elem->mac_cap_info);
-	eht->phy_cap = cpu_to_le64(*(u64 *)elem->phy_cap_info);
+	eht->mac_cap = cpu_to_le16(get_unaligned_le16(elem->mac_cap_info));
+	eht->phy_cap = cpu_to_le64(get_unaligned_le64(elem->phy_cap_info));
 	eht->phy_cap_ext = cpu_to_le64(elem->phy_cap_info[8]);
 
 	if (vif->type != NL80211_IFTYPE_STATION &&
-- 
2.47.3

