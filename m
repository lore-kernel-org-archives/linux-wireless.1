Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097329;
	b=SVuiE051IYz76LLnxAMIgtYDsdsCpNmsXrbTZS1eWvAwHrMjMYVZnB04dHlAGXKywvr5
	 8dFKG8rnrjSGNGjmrjpjZMQAYEs9lsY3LqVnly3mKWIkzZcqMuTC6i2wRCMwPq7ihrF3D
	 mDpbCM7DFoKxV+F9Ia61lDXbfbyXsKIBM3AxdHilSAg1dpB25uSM3yktvyMnDjWBg6LUk
	 /e4kcC+py2Cd3uGgY29mY5WOQmHz5DiRKEXLyZ3ZbYngz6q64GYQpp7WPS1tJOTgvAZqg
	 AoA/92Y/I3SMqpHx4eIH8xTBcsYBsgS3FSYFX535K9c3P2rU0sziNrEquoBnoZ7Lbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=551bEeGOtrl/7ZlIzl56hIRkNYujWgg9bOch+SiPQyM=;
	b=a29kD4fwlQGTgAbWDJIJkE/631OQ26r3fML+9e01F6GRMyBkhpCpo7R39hyErXtuEX7r
	 i7JMzyfqM+r9fSVzp5LO2Tivfk4NVrV7eXtf+Qop2Z5MsMtPAMFyhh9Iekak9y7hf61oL
	 1e1/jnefaqVLMnhQCgE/bFC94uBz5gC31RgmH+BbdA/cq2O80VO5G8RVMoMFVDPUbcl8M
	 ATmsoC9SnDYFVYn1LFPT9UwZ+VRfR2Z/4uttVIv9HselCHL5/ZgWDJ/FYkeAeqlNnlvOv
	 Vx9H/Hb3q+4OA0KJ2UtdW5VYJfB4xukZ7FxV7cwpyqMVH3ETelgIDmi4AvW6H0kS4Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLzkxlZp;
	arc=none smtp.remote-ip=74.125.227.9
Received: from mail-vs2-f9.google.com (mail-vs2-f9.google.com [74.125.227.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6DE606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 17:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLzkxlZp
Received: by mail-vs2-f9.google.com with SMTP id ada2fe7eead31-7d2c85c55bcso2030414137.1
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 09:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097327; x=1797702127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=551bEeGOtrl/7ZlIzl56hIRkNYujWgg9bOch+SiPQyM=;
        b=kLzkxlZpt+RZZT5ruojRFc2ZYLMGfAnPmZ/nR7qVSKsY1cHDrt8PizW+j+peHDJGwe
         odfVMF+vp4tkenS0bIV6rBrctSTm9b9xWIWFTYWlblCWiAenF1acfKOgP747hozCymwP
         yBJDB4Sc8HJgGMaDkkJTx4J/blqkRdAI805CCTq6Jt0IzgBQjePg6RpgI7BCTugXmEag
         8eZc4A99MgUUsn11KVAfVxQtt4Ieojo+hzA/zpxpRRVz9tfoNwAg7iRe+AvwzBz8ct58
         UcrCCbC/Q8StXQprMPHZdAAtsytwo2dWQVtHD7YoHboxCmQsVSJcGhREPuT9gLeyWuot
         ZylA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097327; x=1797702127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=551bEeGOtrl/7ZlIzl56hIRkNYujWgg9bOch+SiPQyM=;
        b=fket84O9VWdXK79jbKnXGiPWGW1de0H8jFAK9npwFMF/Vmp+B9vwhy1z9qtQeXDPh2
         WUCCvBy4tEAkmwOFXSGe7JnImNcZqYFkZ2UA5M0R5ZBoBZoUr2V9RuMqxLAC/vcq0dCP
         t2gEwdMJ+JHbfVmoGRVp4gWc+VuVhPi5miPGDYrApi+cg8OfJf9ChKXn9/pvUt1g7ezD
         9E2uMvklxuTjrIKb3ahhVBubSQb8IDnoaGTzqLccL9gY9qPId0e/3gtX+YYQgbzSNrYo
         9wP04v/HJzylT22tvdxjgU9VUNBqiZHFTnBLQ2r5fqMf8Wr8hXD3KNviK36oUDli57uE
         4NKg==
X-Forwarded-Encrypted: i=1; AL+hErF2dUIsrT2j6lQ7c/LR9nc7tW/PfzTDk+h9lqI2SqgBEkZ2oKffU/8FR0fzgyU/IcBWKAoX8GeO67GnjTkWEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGlQDiWKC4SDezXzgSJzOPAUGOklX+YJPwC3E2OCVQ0Eb4w4Te
	ZsSkk7BHnbhE7VnX88tPHyGWXeDIbTFtUipYG+yo7sCj4xuJD0Lpgz/n
X-Gm-Gg: AZFdTZd7KhRvXT4XIeOGw8ANrCI0UqSMQHmIgqS1zvdtAMGDigUg9uDeP5uz7xhSkI+
	hMNdQrroab+54ZN7ZffdS0a5hU6nVryxJMbEeylcKnaH8636Xz6UjFuWltefTq3o6yY0LeqYn3U
	rd+G5AG3LykHcvXLRLVL67u31Y4aJ6o4za1upITBttgYgG2aYIpwqYZTJxIKUkZw1wGtiIkj9g/
	Ozat4vPzQ/e5A2WoJ5Tg8hVPMkAax8c2YA9fMmSQzYoz4KlMcUFH5u5eRS9ION5uQCYyszcGY16
	ZbMotnRFlk+PYuIqsNueyqcgz/exMfXdNGXjxkTsj2DVRG1TOQUeBo0Zo1rwqq+gs4XbUJNXfpD
	Iz4XmL5HV8K2bPpSsNmMUu9Nqq7jjHCScwtgwA8vAHQHO2jilCYLDHNDQpZhfCsVdzmuaudU/ZO
	Xp5wYj0AYTFM6edeZc7Lou/1MlDdXh0wZ0FmiDyUKNRnUE1oLHOJ32tnz4HDtWYD0NBIaD3JnVU
	GY1kir70Gip47KeXDeN8v4d50rWMetHL+StsvT7hV5bgZreDX3HHvwEyAMiuX7L6Gt7qfMRALyV
	6Hq9jfkUDJ936M+E/GMyCXxynPPQhhAAMqEpGNTCNWZfs522LRNSM8UPu3MXL59xpb6FYFZTOBc
	PHLjA6fhLPw==
X-Received: by 2002:a05:6102:38ce:b0:7cc:1b19:9258 with SMTP id ada2fe7eead31-7db88b23d54mr1801532137.3.1797097327567;
        Sat, 12 Dec 2026 09:42:07 -0800 (PST)
Received: from arch-live ([190.255.250.130])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91ad1c20sm261462137.6.2026.12.12.09.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:42:06 -0800 (PST)
From: Fabian Alessandro Amesty Tiniacos <914fabian2023914@gmail.com>
To: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com
Cc: shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	linux-wireless@vger.kernel.org,
	Fabian Alessandro Amesty Tiniacos <914fabian2023914@gmail.com>
Subject: [PATCH] wifi: mt76: mt7921: disable TX A-MPDU on 2.4 GHz for MT7902
Date: Sat, 12 Dec 2026 17:41:54 +0000
Message-ID: <20261212174154.16163-1-914fabian2023914@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On MediaTek MT7902 (14c3:7902, firmware build 20251212032046a), TX Block Ack on the 2.4 GHz band suffers from severe BA misses (>41% BA miss rate: 6192 ba_miss_count out of 14785 tx_ampdu_cnt), causing TX retries to spike to 394%-608%, rate control to collapse to 1-6 MBit/s, and 28%-42% packet loss.

Testing confirmed this is not caused by power save (608% retries with PS off), A-MSDU in A-MPDU or BA window size (537% retries with amsdu=0 and buf_size=64), TX encap offload (394% retries with SUPPORTS_TX_ENCAP_OFFLOAD disabled), or 802.11ax/HE (404% retries when forcing HT/VHT on 2.4 GHz).

Disable TX A-MPDU aggregation on 2.4 GHz for MT7902 by returning -EOPNOTSUPP in mt7921_ampdu_action() on IEEE80211_AMPDU_TX_START, while keeping 5 GHz TX A-MPDU unaffected.

Signed-off-by: Fabian Alessandro Amesty Tiniacos <914fabian2023914@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index 09574d441..6b37f5e9c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -983,6 +983,11 @@ mt7921_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		mt7921_mcu_uni_tx_ba(dev, params, false);
 		break;
 	case IEEE80211_AMPDU_TX_START:
+		if (is_mt7902(&dev->mt76) && dev->mphy.chandef.chan &&
+		    dev->mphy.chandef.chan->band == NL80211_BAND_2GHZ) {
+			ret = -EOPNOTSUPP;
+			break;
+		}
 		set_bit(tid, &msta->deflink.wcid.ampdu_state);
 		ret = IEEE80211_AMPDU_TX_START_IMMEDIATE;
 		break;
-- 
2.56.1

