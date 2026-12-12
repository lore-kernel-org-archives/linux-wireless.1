Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109064;
	b=5OpTCOeAriZl+ktxvicqmzfJwf4M5ExNGNHr4K6cyA25U+6jMYo1Ubw5GwHSwcznGLjv
	 twt6YqPD0oBX+SHWL1MUmEmeuOKoDnkeyoTIlxej7adgWEkeiprVM7Rpz2jYbEuBtpWfO
	 aXS4o2i1McUIYD9ggb+S3gqquUIDehnCH3aFM/XkCDx9AqW2lBf8i13pgz4grCu8f86Xc
	 PQGmJ1dJC8XFO9Pg6gKnklWJUZc28yv3WRpF1nRKGN5NW8cFPYYi2aWU75di7TSzy5SDz
	 4sDlux6ScWVpH+qdfSS4zdkTbyYc4A7WWfg+0yNiUyLyqKLI0kmernqU6F5zo5AekFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109064;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R5+P5FZhKuhHfTmXiS3QGtuSRA2axrLhKYimE7vQgwM=;
	b=Qlo4SKVXjPh7dCPtbQrcrIL1BR0RgEpj+kGDF+M2plOj7S1V2Q6btQCpVvMm5FdJwFnT
	 Rcl5V4lMbXa0BwjuhnpWnSU0rdOXnPjCcj/QS8GBwXvF5u+9AgY3d3bwLqJvzTrjzGWkv
	 aJTwsd3cJOJF6CxZS7K9H9ybfRoUnJcudgzuhXX/HoMU/sN3qkTfuJZOSKIFmriAITVQZ
	 5zs91KBa2uaaQ3xllyFa0Zgd54NvhlGcllh4Yl7M+vh8LcvULDOthGrMY9cj3SqMrZ95u
	 S6KJR+DGNubB+D0zlh4a7euEZSoFx6CC0b6z4O3Tm1xVUpS1tgXQB+c7PT9YaTUyfWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=SZebu5to;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7D2606A693
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7D2606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=SZebu5to
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=R5+P5FZhKuhHfTmXiS3QGtuSRA2axrLhKYimE7vQgwM=; b=SZebu5toKo1give6Zv1bEi7w3/
	T2cwAmkRECJGW1rDrlqGgNaqm/tecBzYalQJKEU2ZJVJBvy8GLSw+3Nk3oy2O8SP293lVcnHUtcDQ
	r5m0dAcMLAhSyawMl03kPBFpqOThAk2THjHuTZS+IMvfCreur453Toqo2S+/K1xM4H9o=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA0-0025QI-2Q
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:40 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 05/18] wifi: mt76: derive a distinct address for bands sharing one MAC
Date: Sat, 12 Dec 2026 21:57:25 +0100
Message-ID: <20261212205738.3482172-5-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212205738.3482172-1-nbd@nbd.name>
References: <20261212205738.3482172-1-nbd@nbd.name>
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

mt76_eeprom_override() gives each band without a band node the DT
address of the device, and factory data can repeat the band 0 address
for the other bands. mt7996 publishes the address of each band in
wiphy->addresses, so user space gets one address several times and
assigns it to more than one BSS.

Derive a locally administered address for a band whose address another
band already uses, as mt7996_register_phy() and
mt7915_register_ext_phy() do when the EEPROM has none. Band 0 keeps its
address. On mt7615 and mt7915 DBDC boards with a DT address, the second
wiphy now also gets its own permanent address.

Fixes: 3c004f73d68b ("wifi: mt76: mt7996: expose per-band MAC addresses to cfg80211")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/eeprom.c | 38 +++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/eeprom.c b/drivers/net/wireless/mediatek/mt76/eeprom.c
index 63a3d0d6ca94..be14c88755c1 100644
--- a/drivers/net/wireless/mediatek/mt76/eeprom.c
+++ b/drivers/net/wireless/mediatek/mt76/eeprom.c
@@ -170,6 +170,42 @@ static int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len)
 	return mt76_get_of_data_from_nvmem(dev, eep, "eeprom", len);
 }
 
+static bool
+mt76_macaddr_taken(struct mt76_phy *phy)
+{
+	struct mt76_dev *dev = phy->dev;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dev->phys); i++) {
+		struct mt76_phy *other = dev->phys[i];
+
+		if (!other || other == phy)
+			continue;
+
+		if (ether_addr_equal(other->macaddr, phy->macaddr))
+			return true;
+	}
+
+	return false;
+}
+
+static void
+mt76_macaddr_deduplicate(struct mt76_phy *phy)
+{
+	int i;
+
+	if (!mt76_macaddr_taken(phy))
+		return;
+
+	phy->macaddr[0] |= 2;
+	phy->macaddr[0] ^= BIT(7);
+	if (phy->band_idx == MT_BAND2)
+		phy->macaddr[0] ^= BIT(6);
+
+	for (i = 0; i < ARRAY_SIZE(phy->dev->phys) && mt76_macaddr_taken(phy); i++)
+		phy->macaddr[5]++;
+}
+
 int
 mt76_eeprom_override(struct mt76_phy *phy)
 {
@@ -188,6 +224,8 @@ mt76_eeprom_override(struct mt76_phy *phy)
 			 phy->macaddr);
 	}
 
+	mt76_macaddr_deduplicate(phy);
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(mt76_eeprom_override);
-- 
2.47.3

