Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173300;
	b=qGd2KY1pn2UdmZ2MQtz8MEXx0T/oeuhDmKuOLdzdSf2R8YBBG23CIGqNaY9KbIMbptLs
	 yj6gUSIi9oX1kAMmt2yB3FcCdE0XoZ49Fqbt+69gp+/QQPgmKPFMMiKis2vdmU51OHLm7
	 8Jb5DOGdWec1hlKgTx0Si63dVfiG1pveryIifiJVJCr1iyGOhu4XtnxIGO8ysPbYz76YO
	 UxvmVGomDC0P6mQNk3ZemMx1rLaelh8lfWzTgIIP+F6F8IHCt3ELDHUHWFnVVBoGRJk3u
	 YtcOTRp/upbV72Iq6i4tI2vyA2MHS/qxuGyW3Qg+r5+TxrQ7poCeKO3Bk1tOPVpzMPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=;
	b=uj+t0V8Cg5IXNmbcndwgvJhW/ip+Xri5aebuh/7Uke/XL/B7X4qui9LFkeg8X4N7SWuw
	 DggryLnDrXecbF5Sksr2DxxFkVaH37X3Mxkl5d6ZmpWlA8LhCFLcOHYCtdyGSanjy5x6p
	 61zBbX4zHzIngZyLm3CB1MAZgFpDoa0DjF+o1QBesSJdi/FOPvHfXK9sQ/rK3ST5I5ZjW
	 qt5pbuxOqhQtDEyf+ZP3n447g3eQeBdoScvnTdcIAYHAG8rv1OamuRINqbKSuZbCv9yXf
	 WwwvZjRlTanfYqoQcXvlXvshXRPwGwZe37p+TBNdVBtZMcXlHeXec0IFyPSBZt8cvgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VX+5lXuT;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3AA606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 01:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VX+5lXuT
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so18799034eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 17:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173299; x=1796778099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=;
        b=VX+5lXuT0ZgGA6SEfRb0gV1LNA2vJCXCdutCKRydlDKPn8/sdgB84xcMFkqAEd1rR5
         z1DTgKFXHEkmwIlPYda7rPHodo5e6ww0LghgmVG8NfQLVyfWij/aumzKaEU0A1qJjdC4
         Hui8OYxNamPC57/Nx8WV4SrhfpPyjbm2k7ks0xU+Hl1GWbH/Ztt5KSzVLJdVh5rI9r1J
         xXXTTZdq6u8sjN2hh70olU5UUwaFgohnGSXIely5D9ACmD5CKqCpYYcMbeX83tBbLgJK
         1uPtYLuCHfcH/rwqHFbDTMkFzIW8qAW//5VssEliJHS/A5RmjJ6tZILpe66Vc9jAOe7I
         MNvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173299; x=1796778099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=;
        b=lAfqQxJqu0bW3yb9G4/O1cWYA1PlvVLn/voOnBMIpgVUupEa9XtdY18h+YpJbxvNpr
         EDsqgzDvBrhLYDZrBgPFByqSrRSfshJ2X1aU3UuBjA4Zuv99HeE/aGmccMqzT0yjj6z2
         hwCM0oNto/+m8FKsW7ckWpD4wCh/uNZjB0kXlW3c+/ycMfqnntIIPpXP8ZpZNmlcH3UX
         MsueXyyP05kCJoW0S1CdPQvexecBTsJqMjrEOhiahzH87dsFIFUd8pjfDbajPET4uN2u
         b5ti9FAI4v9RZKNWdGugDBnWCJIJ5vi+CsNbohCoHOAip1dhJiPYY05gyiN1zHyv1cx0
         R0xQ==
X-Forwarded-Encrypted: i=1; AL+hErGSi6mCSiA8OYdkO6qTBAZIlphlF0/+flODXjN6WTe75wDsttqskNO/WJ5heO7jTaZP9tTG3FBTeV4nBDnlLA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+eptmAidIsalGOvL1zngM+l4M1kAmAnQfHNlIL8L4LKJO2nqE1
	dgjLabjk6cIi0lI3zJFWiYV1vqPiSaZ1pOKkddLWkYpGQSQ5n+H+PUEU17iQCg==
X-Gm-Gg: AZFdTZerLBj/noXZma5sV7EG1fIA5LkPBQGZFQrsXdcDrxObPhx9xZeiiWh89nP3coB
	/NscZpsiVLFB3wPhu8fDWJfR+gxxVlVmtcJPFngg5Gow30uA+js1Xqc3khRBOlwQRlT9fiqTSpb
	DFkNeTJA1lWeDDKJ36ijv2vuJeM4T8bVs/HbQqKY7NyQQBdNvh+IDrOhoJX7PnoyDaHgz1iijNE
	O2ZxRU/BCAebA6BRZM9q0UNJJkvzjWqeKUr+q3BiZJBAXLkVn73d4p1TvOmMHxM0KPfiuJiiFL7
	DAgBQlpgIlr7jR0HP8jkovz6N0JglfgGBu/44giKlsWpIXv6urebieCXeENQlvuDOpNtuBxZmGD
	q0I8GlQ5KK5GHCiLsBbNxIDpVkx8CycVArAuVnQwz1IWog47eX9pXqmRhsB5gjVkWWhh9jZgX53
	VhTAChIpHBC3qn7rFYeYfVb3Gwt1C9Tix4wsnT1pEc6SLKH6W5Aw/fb8gYrn1ZzlQyHm7bDfcUv
	kDbFzFkysSMuxCrlre63MVUzuDNlR0jTmerHZO2xmgWBYpXZBkxo8IH23MFDFLwezqoVkKg3KEL
	/vgddEiKPlU2ShC7Up8NH8SkEl6/SetJrWjHBOIZxSCZT9bkdk0nlw==
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr32610045eec.11.1796173298858;
        Tue, 01 Dec 2026 17:01:38 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:38 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76 1/3] wifi: mt76: mt7603: fix out-of-bounds read in mt7603_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:28 +0800
Message-Id: <20261202010130.442099-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202010130.442099-1-maoyixie.tju@gmail.com>
References: <20261202010130.442099-1-maoyixie.tju@gmail.com>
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

mt7603_queue_rx_skb() walks the TXS entries up to skb->len. A frame of
several DMA buffers is not linear, so skb->data only covers
skb_headlen(skb) bytes, and the loop reads past the head buffer of the
skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: c8846e101502 ("mt76: add driver for MT7603E and MT7628/7688")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7603/dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7603/dma.c b/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
index 491c8c937031..b7cddd3e56d8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
@@ -113,7 +113,7 @@ void mt7603_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7603_dev *dev = container_of(mdev, struct mt7603_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1

