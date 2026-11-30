Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047130;
	b=hQfZNS9Umm1A0vHeIlh5G3fXeIKqkV5+5IShmbhU0EVlRqmXcumGMXGtjj69PIzcHxNx
	 kpkCqgbZNGzIuts2QZ/Wu3fgw1dqxTdslQOW9Z3GfRWc6n5bHTCHyJfQcj/afvv0eGSvk
	 ZATAkiVX8GdZn57EbOsCx+6KxtYIjNuTjcRvMTHl01a4TF4oo8mH2hm7N6NJiezVgR6Pa
	 QqYOMFUhV3PiwCTXUSADcfIeR3DlTGLVC2pczQmnup2Panqwo//wkPxBAmJyz6D2bzZhV
	 MNJHIpI2L5LK3LlpRG9LsDxdTBGsK1P+mUGJt5SVycf0aFXlcnKj3AacbJwnJmOcmfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=;
	b=0H75s0JsIeozxYWVrbMxb6aHHtfpiXxaYqueieocFE4JDYu+/F8+jyx4ohilji0NnDoJ
	 QtWIMqOV9RqwWAZYuvmdscD4hgN94VmVg86VnXkUB644qUHAqaSIDc+QeOF9kdqhQfB76
	 LL/xclMIoNBzxxDFDJAqiCfd/EKBb6RzLex7e1ty+t9ANSUMYxpCBZoRLeitLI81ShbSx
	 mCU88W+6+gTBNBRW4JaId0DJsU3osTS0Rj3dIGJA99EyMtbiqyBMLhmHmEJy4fGRtllnJ
	 NTr9vS1BRHd5LrHO5VA/9F/ZneOY0IJXkd3hv3tKnyM1Ev2u6Gfnw1GEt7/dR9v+MDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJZKJGNx;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F740606A32D
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F740606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJZKJGNx
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f06ff94acfso49251955ad.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047130; x=1796651930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=;
        b=vJZKJGNx0rH1W57qoI4rdY3/OvMY4nEiRwzpEKFx2zZKffvzQNPFOhEc7zRT0Lm+4S
         Ln4JgQhoY9PxKV5YSKFTQHLHRgCljpKhlBox/bsuQENMxluVQmjYmrFVkJf5URpFMbEC
         c5zYpnmOvIEDqkMV7Q0So/R4dG4n5+sio5Vtgfzc5A5OL68+0eOpWNLNVrs4kJZm2pWK
         /F81Z7DBnoUDT/XcLhTSg00bkTW+Z9ZaX1FBYBASvqsVJ0hmrc8IA1KjaEpHAZT14ZIi
         2yL12ZQ26ykWeM5+vt4HkLAGfFRT6kqA8ZJHLFCGHFT/D4femYCv+pgbBhZ5cm03E2Qy
         gSvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047130; x=1796651930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=;
        b=DGALAiKfppmD+Zh2g6qV3mKAPsMX6Drwcvdv/qvVcbqRgi5f+ucr+nnTk8MSOqI5oS
         UvOW2Kk1h/B0SBJH1qGj3xCmgL6VGvbPemFbZSbix+x65FyFkmHgpU6doKKboczYu1Hj
         q2CkPBD6PwnqaeL+1x2KIPgmhZxpbO8+Yzel2XyvieqLDCycAuIFADuUs1aSSUnNyh3h
         g0LcPcx+FjqTS+3qaoDg+7KZEv6O6Y8Fq8pH7BC/de/HRSbYNcLjdc8xwJA1PK/ZoPI/
         +y1UrnH8bgfFtwRGuBZNDewcvIEP0U4LwaN7mAkOWwDO1jzGjPAlb15BIUdf6AyH/qWb
         6yjQ==
X-Forwarded-Encrypted: i=1; AL+hErG18O/Pu8Ckm7aDE8PF0KHjBRRScqhdAqPd9j6hkYYFVj41hZ1Uep2OK++e1nl/pQswu4XihLNQHglOsLGMBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9wP5r6FM4oLA7FnqdybZm7WUMCaHYRv32jmLAy8inroG9KQLgS
	+8Gsx/h+ZrkWcKIgW961aBXFpoHpPijYwumxh9XCtpio9goqr0hWvBCk
X-Gm-Gg: AZFdTZe7IwM491GFmPvNirqE10G5FAc8son4raP5iHJvZidI6FxBCeF3B4YPyjoJLnV
	F5bRnDcbbh0Z6ni59cRdbf9MHLdI0jPhHSk1+Jwkq5z3DzhfFgODQX8dPQU3Zfy4/3SGH3ciZe3
	fAaxy29qJwENcaTmrTLKHSzwHrdYsqabgwog9b2CYcPLwQSrvEWlR/QLuUwb/6cXYwXE4nKf+G8
	A07xAVSZwxx42n/krLW6OPs71d7gP0ch7mhQyXwxE69bf4gKGFPHDibYKiJnn3uCRc/GnTNPyce
	Gq+/SXtTt3bwU87XIhJNfKt24wMvUrYratEmQF1x+NVoILHVrMHJKwtvmKx9OfdPmfAVSyGtCTY
	uqNWBKhx0ySQO4M28b29bDADBDmfY7PIjPFys9T+fuyqlzMeeE0x10NvUoGBWu/ClCoB39VGRop
	Av2CEOiTeJXqAEfw+40ckelHpp+N66MpYK+3VW/ODg5dgLGaGnEdPHj7qCJ0KyyIuAIqeHNT+9J
	w8BzKoK2KOXlXsjmvL0+oWlGvBn9zgvqwNwE4KNyVYPWx8U5josgufTgXleWtvoMxMeYNMA3XBX
	jBEr+p7171WtS0XJbBWuVAXyhR1DcRyH62TPxDjDbR2JZtJdAZt0rg==
X-Received: by 2002:a17:903:3b8d:b0:2ef:e946:cdd with SMTP id d9443c01a7336-2f03f17f019mr301587155ad.53.1796047129638;
        Mon, 30 Nov 2026 05:58:49 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm167744975ad.63.2026.11.30.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:58:49 -0800 (PST)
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
Subject: [PATCH mt76] wifi: mt76: mt7603: drop RX frame with a header gap past its end
Date: Mon, 30 Nov 2026 21:58:43 +0800
Message-Id: <20261130135843.2678300-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

mt7603_mac_fill_rx() does not check the header gap against the linear
data of the skb. A frame of several DMA buffers is not linear, and the
hardware sets the length of the first buffer. If the header gap is too
large, skb_pull() hits the BUG() in __skb_pull(), or fails and leaves no
headroom, so the __skb_push() in mt76_insert_ccmp_hdr() writes before
skb->head.

Drop the frame if the header gap is not within the linear data.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: c8846e101502 ("mt76: add driver for MT7603E and MT7628/7688")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
This is the same check as the mt7915 patch at [1], for mt7603.

I used an LLM to help write the harness and this patch.

[1] https://lore.kernel.org/linux-wireless/20261129193131.3367661-13-nbd@nbd.name/

 drivers/net/wireless/mediatek/mt76/mt7603/mac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7603/mac.c b/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
index c884576c9385..a1a2aa5b47a0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
@@ -692,6 +692,9 @@ mt7603_mac_fill_rx(struct mt7603_dev *dev, struct sk_buff *skb)
 		return -EINVAL;
 	}
 
+	if ((u8 *)rxd - skb->data + 2 * remove_pad >= skb_headlen(skb))
+		return -EINVAL;
+
 	skb_pull(skb, (u8 *)rxd - skb->data + 2 * remove_pad);
 
 	if (insert_ccmp_hdr) {

base-commit: 87868333220b542ff6237c93abdca84c71337f59
-- 
2.34.1

