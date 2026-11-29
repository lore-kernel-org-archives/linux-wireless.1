Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980703;
	b=PWkzD3Gd42GSh4vout3LTGX/sJUak3zVdyXCjVwb249MoAAMsbkElGKzrCJg0CaqxH0h
	 F+OizoLSTiDrmyUPsFppFY+stkrtqoS87znWg10UbwVJTBXCQSsS+qNXZ6cOU8jDnTkrp
	 K0Px5LvIkcb9c4kEPzfOsYy3Kqvb4dYgL4zLgLvavVoFhmBk9kVWFj6eBfOk3vyNWipAz
	 NQUJDL7GI/fLzRjDjIIgX3/+LX/aAubdsaQbMf1wanQsZkzRJBcn5q32dy+8EsYXqeYGh
	 za6WyQUhHag0AdbAIwwD5Q8uRGr3HM0dt7360ixR4hAPQXi8F37AA3h5RbRxKi88Klg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ObPM5t5PHpf6zuo7DN+hNWo3eBy05OoVlqnCVcqtlYE=;
	b=PfhGLftWH6mM4s9V3RjC2RtAIpywMjlQwdBwOXiAL7AonoklKXn1Sj38OO5l1Hnxvnv8
	 y2xtnqmpaulS060DM3uur5xKx21EsJf27djKj2K8/RG7zzbkQfxN+TSC3qwzOvt4M8OQ6
	 ujiySK3MMEd9lVBecXoUqC+E7w3R79EUZzD9d+s46a5MMbKty0pLG+ultiCS7Kr68o6Go
	 uMQTZLXreswwF/ZbGR9pI7tWM5pujvagF1mB5EYayA7yfi9pNrwvmC+2nXWvRGUyNyAyx
	 XJqe3Lg7xN4QtvhUQZch4vyf4v8Q1ErvzNEkpZ97fybB97k16+MNQfeQvMth2BlHw0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=l3a8WnSo;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594F3606A33E
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 19:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594F3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=l3a8WnSo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=ObPM5t5PHpf6zuo7DN+hNWo3eBy05OoVlqnCVcqtlYE=; b=l3a8WnSoxGCOIyM+B4Z84H3wuC
	JkqNEwrP1IxmkgrY4l9aSl50xzC++4nLhrLD5epNgkAHOA+7TwtZVXCv+O8ccRrFCz4ASn+GnxR8A
	znVhiC7EgmtL9nfFTU7P51gVA9E4XTLJMJNu9Cgd4ir9jaTeTIRWMEbt22wNGZgszmfk=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcY-009vfL-2t
	for linux-wireless@vger.kernel.org;
	Sun, 29 Nov 2026 20:31:34 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 10/20] wifi: mt76: mt7925: read the EHT capabilities of a station as LE
Date: Sun, 29 Nov 2026 20:31:20 +0100
Message-ID: <20261129193131.3367661-10-nbd@nbd.name>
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

mt7925_mcu_sta_eht_tlv() reads the EHT MAC and PHY capability bytes as
host integers. On a big-endian host the firmware thus gets these bytes
in reverse order. The casts also assume an alignment that the u8 arrays
do not guarantee.

Read both fields with the unaligned little-endian helpers.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 5eb6a2047045..86b01c522a55 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1965,8 +1965,8 @@ mt7925_mcu_sta_eht_tlv(struct sk_buff *skb, struct ieee80211_link_sta *link_sta)
 
 	eht = (struct sta_rec_eht *)tlv;
 	eht->tid_bitmap = 0xff;
-	eht->mac_cap = cpu_to_le16(*(u16 *)elem->mac_cap_info);
-	eht->phy_cap = cpu_to_le64(*(u64 *)elem->phy_cap_info);
+	eht->mac_cap = cpu_to_le16(get_unaligned_le16(elem->mac_cap_info));
+	eht->phy_cap = cpu_to_le64(get_unaligned_le64(elem->phy_cap_info));
 	eht->phy_cap_ext = cpu_to_le64(elem->phy_cap_info[8]);
 
 	if (link_sta->bandwidth == IEEE80211_STA_RX_BW_20)
-- 
2.47.3

