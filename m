Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173303;
	b=WB8yPyaSeOd39ELMyldFVzQ5ZW6q5kkzIYlSciZvEL9Ja9/B+JNN2W/wCVfwzrN2Lzz+
	 A9g2MUn/gEwjiSbRHYviYkc9PgHwYvFoTHloL48Gwy/cCMk4vhdF1wKcj8mPGeXOBgjnI
	 8qHugi67JlBE+QvGbgyOWsYKYqamvE3R/E49A1rLyLRyhY1qRwNmBe3UOF2bgCu1Al9X4
	 8ypLCYmDwBNJz7h1SMTEOm7W9qy7TVYKdEnwPvcCBwhrQf4zGTynNy7zYy8qj6hqy/axk
	 agTNaQtqPm/6dhfkEZmzVt+l5daGzWGP4Xs5wzb/uJ+ln4qhUKpfmn20+zhBVXhYpLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=;
	b=ujymcq1mYunsT2LOfWxOTk6od8UPSKXqadKlkpMBJmSViXiJM0epVbkcLHgeHi25Tt+h
	 tlSy4CU+1JlzihAlS6O8ouP/amJ1i18ia0EcZPeOr9MOYwrg8Re44aytZFJTYe7FnQoe9
	 hPiimaMtDqhupZC3nKSNDDwoDQjHOjQfZP95Frd3YTLODVNh0MyGi/Uvnk3mgSQkWf+89
	 JdZXYQt2t38xaTrrKmbpr+CA1YAoDV+ZxYzJgufCxBsRWINjWp1cRsM4UvvxOh2kgFlAV
	 myEU/avxiqPqW2pwvd4ptlvZ502K5C0q2hDLta95T08K8SRq3IqsKmlefkAsE1q/lXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsU8c24f;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C77606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 01:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsU8c24f
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so21480124eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 17:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173302; x=1796778102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=;
        b=HsU8c24fyqLmo+StWJ8h5vZhp0fI+rX0iW++ePXtoj3op/CWVebqQw04/cIwt6a4RI
         ywIJM4/dUtd58pU6rYnCbx1+PUKxwfy07Z3zMNgncDV8LAD3MAUi+N5DNfQlu1vfdqxQ
         2ay45vAB4JThdUbHQyK8Gx+HvvqnceozkZVmuUmEnQ6VJV9yLb+4T2kFSkYFmy0la7Sd
         XRJ9htLdCM4pkIjXjOdp2L7wHTz/L3JVv1kKut4Cy7in7t3Tf17IEBxFDBM+s2rJ9QQH
         6I0Ca7EBS6ebZ7d+44ImkmejK0VDO41YVQymtJYsMm7eSyGzJoRqLg3tsgZ/Ab+aBs3R
         CKWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173302; x=1796778102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r8fmjW+LzFouUh5KTovYS0ixgH3MdELEA3J4gb1cKqs=;
        b=PlhM2EPMOkGbzycBJ4zC9fmpPT9dAcv66ovBAuQ2baeeSdzayzTakcp8MF32q7QC+t
         6tyaY3ykFUAeizwi/SxYhqYwzIUUKhfAWcCdA/mIyMX3JdnE/v4reIUwux+Xo2Zl05A9
         zXnl8VlKrXpKLfLHLTkQLH11OogVQlSDfQqQzT29inWGFipHRAkP/Zh5LBG90rvtgieH
         KGvxWFNWEvasIEffwglDhNqEXjL0Yy1o2cQn6ba7SulwX3HQx9V3Lgqymtcmuu+hAhB6
         Hkujn7D260taz0wNN9scdSV5lZJWVXgXGt34RwpTutptayWP6U3ttkialTjTIEQqH3jQ
         i7yA==
X-Forwarded-Encrypted: i=1; AL+hErFlzqkqBEOqWpYJJlIa9/R8NOMDgyM2UdYOGuAi/IOtSpiHW84D46aZm+ePvcW1YfvbhaBxeoh516teFKla1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z80UfsySpWrZMGGrL3N4ULsGq86mvJm3e8wHEZw5su77cCE4aJ+
	6jg0z72pPi+QuJIZ+LCRrCXik4w4laXVpKoh9nFqT4gYa2FNu0TknQUm
X-Gm-Gg: AZFdTZdAtJlUfDlnPD/jNL9b6rCJQnM06ppFz4fi611ri8n5VQGsP3dAdiGnKd3cSuw
	Ln7iyvLYcjTNv+Yk13StO8+gU5oVmmGzef7ijCCRdQ7YDLvRJB4WbJGpN0cSKhJcyq1Dt9mtTMh
	TNxXynHwK2qMhpvvhEXClJjzIItjmQhiHTt+6EF+31KEAcNxetjbbto+tXZ4rK0bVCfjUdZMtXS
	ZoCgW6Lvlq84WUq1SA3Z7BEOuMrEc3nWNk523lT1vh3XLAn26uGjH1zdlykTqH6fYxOuT0s2v6a
	9QjdY71HViMoNngRCtQYQ8ajb+A8skTNURc6A6MpKJcC7GQ74mvc4XNU23c3MU2/B8nUREvkbYl
	8e/iXxlrYAH3Ne2litkc4BFhgxlCvOk73JtkD2uUksbKDbpxmHfLbK6OOI7hJ/y7iswXAlXCThJ
	qPWBVTw3z59nDx73nvAIG+E2h3QL9eT8t15Hpt4MmZ3lJliFTAyv61LS6/hjfEWw4VO+3WIrad7
	O02ugaHk8uwPqWs2OnjsvDbDS8nkoghHqlxY8yBOW0g6ZNh67ErtbqCXv5IFjIthAj6ZePbZ2r8
	h5PhKrqQopk3gN3C6o0c5QSmUcOLIu/LgGEdDWieHEaXYJb7BQFMjRU=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr28074326eec.4.1796173302001;
        Tue, 01 Dec 2026 17:01:42 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:41 -0800 (PST)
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
Subject: [PATCH mt76 2/3] wifi: mt76: mt7915: fix out-of-bounds read in mt7915_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:29 +0800
Message-Id: <20261202010130.442099-3-maoyixie.tju@gmail.com>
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

mt7915_queue_rx_skb() walks the TXS entries up to skb->len. A frame of
several DMA buffers is not linear, so skb->data only covers
skb_headlen(skb) bytes, and the loop reads past the head buffer of the
skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 3de4cb175656 ("mt76: mt7915: add support for tx status reporting")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index 334af60f543e..2265f9adb336 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -1060,7 +1060,7 @@ void mt7915_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7915_dev *dev = container_of(mdev, struct mt7915_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1

