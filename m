Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.129.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536466;
	b=Z2zzq1YgYZvMkAEiNmy70i5HToiXZHwOczmtgaM/iXfUolSu178wDeJm9OfWqhoksmNq
	 +6zRS/jTKS2Rb6NK5fqh00FTTzk17e5EAGOOqxW9LXh4Nwe9GfTOWayKnsl1qT4zQ3s3W
	 HDG8gqDyrsQbTn5v0tAcfeLMRfihnecDchs0MFF29NlKmlKaG4pxfKley7/jqFo/p6Sxr
	 yVUGDjlRt+Mc2UncM3Vt2Orod+jG3h3/cm471vIZ8zhf6HaH1357mBtaUAmMWrW9e+gcr
	 Nig3PYag4VgdLKi9jmQudsN34Kl03f4I8YMh5BfK3U4A9aqYHYjbHmaCLzh9LYbLhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536466;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-MDID:X-PPE-STACK:X-MDID-O:X-PPE-TRUSTED;
	bh=1yY+y2am33YTG0a51gc+AnS/tzATrsidm9r4XZXo3TU=;
	b=hernSPXgfqY6+g64RboZwTRYxXGNNY2tDxMIUrqeSjHXQbbxOpThuurK1YVIWsNg3w3p
	 kaZ5oN701qhvvcsK0rtMmjvbnRGpRr4JPmbu312jYImrwJmZBpATQHrr3niTUxCERg3Fu
	 WIaIZiaGc2VDJJ9lZ6Sux+1l9RNogiTj7L6WDyS0Dnsv/cHKJbdXMO5yV/bHaC/dLJ2p6
	 w/cBHCor01GtrdsBk/RoTW9dm555hrREorpufZ2dtninSUNBPToIvNw8Hw/cnHiqwIi2K
	 VbVFRtIQG2JXE2LZUuvF6LQXFUDL7zeWL7DzdEUTnXAzeu5cu7D2RL3HW7Eg/3FeAog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=candelatech.com;
	spf=pass smtp.mailfrom=candelatech.com;
	dkim=pass header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=lPpw6Mih;
	arc=none smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106BD606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 19:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=candelatech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candelatech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=lPpw6Mih
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=1yY+y2am33YTG0a51gc+AnS/tzATrsidm9r4XZXo3TU=;
 b=lPpw6Mih494sUUJ5FxnWYNis6svZUI6Ef2F/kBimYhD4b2Ahk9O0DhU/a5ZXGmuA2D4NUe9neK7Sp7gdpFygksWD71nTuCf9+Mb0lkpj9NFNi4VQN7Q7cXjOMj7sYiTds6euQ71OVBcWJ691/cmAt2Gn0rKgVGj4YzAeLXW7J3W6z9+0f8yHsz+6eLjyKBKvfbWDQWs3qqHLw6TUkBdqsuU/jWZJuMZwnY5gMF+vY77EABhhnp7WrBq7ud7V5ZaWFvhMaVwzz92/HONZrTCbXXZ/kBNShGYygmLSeUEx9Sce/95GaLCBkRwqS4XEeFdhX7TLYLaSBl0GUXd2sDNX6Q==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 42F417000D8;
	Thu, 17 Dec 2026 19:41:03 +0000 (UTC)
Received: from pk3.candelatech.com (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTPSA id A2C7D60364;
	Thu, 17 Dec 2026 11:41:02 -0800 (PST)
From: dylan.eskew@candelatech.com
To: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com
Cc: shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	linux-wireless@vger.kernel.org,
	Dylan Eskew <dylan.eskew@candelatech.com>
Subject: [mt76 PATCH] wifi: mt76: mt7915: Fix reported signal at 160Mhz
Date: Thu, 17 Dec 2026 11:40:47 -0800
Message-ID: <20261217194047.3917110-1-dylan.eskew@candelatech.com>
X-Mailer: git-send-email 2.52.0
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
X-MDID: 1797536464-C_H2fC3OaXva
X-PPE-STACK: {"stack":"us5"}
X-MDID-O:
 us5;ut7;1797536464;C_H2fC3OaXva;<dylan.eskew@candelatech.com>;f49eb8a899f4a60c9b856bf22a60d609
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Dylan Eskew <dylan.eskew@candelatech.com>

The mt7915 when operating at 160Mhz can only do 2x2 operation, however
the signal would still be reported for 4 chains, causing the values for
chains 3 and 4 to be useless (around -100dBm). When setting the chain
mask, mask out chains 3 and 4 if operating at 160Mhz bandwidth.

Fixes: ea891799eccc ("wifi: mt76: mt7915: fix chainmask handling for non-dbdc phys on band 1")
Signed-off-by: Dylan Eskew <dylan.eskew@candelatech.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h b/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
index 8d1a7cc36482..7943f85e86b7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
@@ -449,7 +449,14 @@ static inline u8 mt7915_band_chainshift(struct mt7915_phy *phy)
 
 static inline u16 mt7915_band_chainmask(struct mt7915_phy *phy)
 {
-	return phy->mt76->chainmask >> mt7915_band_chainshift(phy);
+	u8 chainmask = phy->mt76->chainmask >> mt7915_band_chainshift(phy);
+
+	/* If the mt7915 is operating at 160Mhz BW, it's only operating at 2x2 */
+	if (is_mt7915(&phy->dev->mt76) &&
+	    phy->mt76->main_chandef.width >= NL80211_CHAN_WIDTH_80P80)
+		chainmask &= 0x3;
+
+	return chainmask;
 }
 
 static inline u32 mt7915_check_adie(struct mt7915_dev *dev, bool sku)
-- 
2.52.0

