Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830103;
	b=dnzbcwd2DBmKAEGDme3BvnFRJ/XjHheE6KoYhrnPq2HFvgrgshMkJjywlqNElJfzqddv
	 xboLnV8U7GiFTJfnP5Ca+vVrSEDYpiN9CGCvZIq0itTiETYnb1yJkrBbGRSGU4LQTkdzD
	 lDFTJNXOFTHPuCn+1neLXSUXXmGiyTVBTVwiDEXb25hB7UcCrrKymbuRCr39t+Ccss225
	 zR0Bf2CclalpjIJ70NguQKWvfwIMWsy4YxychkmkcGGHt5E8BD5lap+fwC2CeVyECbeND
	 VK34C7XX+4DD+c44u+Ur0LYFgxHxkvRAP3AO5S3qwiudt/lZoauRXfGyB10IfTQlgJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mdLj6BsE+aYatM8+6OtAi35bRBxIIszD3UlIQIDOGtY=;
	b=XkqQSgegizc0hmZisicHGOVP6NuxvpAHIIBIgR9fDhV1wDEq51BAueabLvIl9F8Zfn5p
	 MBmTuHqJ+Aq//cQkkneA3dhogAoiKqnieRRmqNmQStsNYUjCs+7eayjsW4RmYZoNZuPXt
	 ez17l20wQWzESNiUXDzBZa3VDNUKjwh7ES+tX6fvGNVHF3F1CcRuilefiOjshMpgmZLGU
	 7+j96YBmuk2n4KwCiBw5GMRmepODnrCsS6tYjLB7123Wn5Fc5D8NRQpqw+Kg/09Sa3Bq+
	 40/yXUIE3m5QVjSOHekLCYWryhYYiYorMTJGE0kJK8wZr8f5nnGtlXDv5zO09WvVtHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9E7acz6;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BEB606A335
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BEB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9E7acz6
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so964205f8f.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830101; x=1797434901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdLj6BsE+aYatM8+6OtAi35bRBxIIszD3UlIQIDOGtY=;
        b=I9E7acz6bY9FD09GD7Kx2kVZCqxO8iNXJBeav21uAKiG3mTl7e2rwQHMCFZzvXn65T
         Zb6OoLNBBkc8NxBdjVaXf2JtqHo1Vc9Aiw8rnQg/QYR68wtGaAbfeMb5rOhBxaNwBcH8
         qQhNNKl0R9xh3TOiEOKtmiCvDIiaIa44ztvAZyVq8w/XPp5tL5xhlzXOPXteUIsL+px2
         9DdVwWFjnWkJJyAzGH2mIUZpPZa5gueTrVQJrMozTLjXlBfnhYsxZTYPRsZCmwKwebZG
         RGdl/f5uOkbFjVmMNBB232Lf/tzbUT9jnJOFZ1lMppjIr0t44fAB6eCWPuGJEYu4BjQN
         ZqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830101; x=1797434901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdLj6BsE+aYatM8+6OtAi35bRBxIIszD3UlIQIDOGtY=;
        b=szg0g3wKs10VeB8I62WDkzjMPCjso8M2cG2UYqvrzKe0R3VnQi03T/grK3GNiphUgE
         /rDO2P7nwqEiO54qolZdA0aAWEBH+IchFJUhdfJCSCgoBQvWaLz3UyvrIc1wJgibWBhx
         /cDm84zny1Ut0VOyh2zsimBtAEu3pkwh5pyXDDZ1kU+AgSZpDQQXKhutpV8M4WsrLtZn
         8Vrl3vJcLoLYZaL4WmlpCVV95w1f8Y7p9fDwUTnvw3fIKEhA0Q7zWruALjtJj0YI/Yo7
         maJ2z8yPIsBU6tf/gin0G5wlp0YU5tS84fcFIJ3A2sO+2NQa9VqhFlz8Y9KOfN8qhPPN
         hcBQ==
X-Forwarded-Encrypted: i=1; AL+hErEt98TiAjpWC9384EtagzUGTPyx8EquEm+uj41Jz+OP5VfSSB42WjqVj5TP/2UJzl14XCkS2safxzgfl7mGHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYTXze6WVqZ5KloOto4Xj+t+rYRRwMmQgs1v52Kb76y3Qe1okH
	vErtdaCva8Zsm0tdL1lSPekQWcP3ynHu1IpofMMfwvjWYekanRsIa8fj
X-Gm-Gg: AZFdTZeZ9gBwgk0QtIJfNVJ07OAoCnh+/ZG4T1v4sYVNhUJEY12pGc/VdYGEGHWUsgx
	QL+VW/qn5JcBajGySWZ2Ne99Z8bIZwj5wXK1ATysNnoRC8/VcZAAaAoU4eQe+/rGvVk6HlT3fHz
	ilJqewg7WNkTUgHGVwQwbbIL5vijBx+myd2Ex+JvpYa0IEAk8t5OaGgJqRqRnNMzIgu14psvkiH
	FHMN3SxemAYeVybisA3eYCnDJsWn56Vmg99VA1SwhIJ0PBvqbPYSc1B3XoJvKukG+ZYq5a6Trm6
	i6BgHEMH344p2Axv23NSgjZivR3yw0wmKJKtmOZjTmL9hR5pg2f1HdGeeSuFbBnf0gTyHpwoyJA
	Z0na4/7KatL4tJC2l/DYieHfAydjuHnbe0pBqDi7D3Sxvhur5NawBgYYO5599r9BxlLVbd5EP0h
	5Z11k1d2mlccst/PUr8u3Kl805qnF4iTeVV432tdCBhUL2WphRLD14zoTXc6jHni09cwbBXtm+I
	X/eonrKHeD3sfuldGxpYTgf7GKe0GuaL2xEFugQrnOyG9tnuo2NSKEURD2f/tVKRV9P2z8ngtWw
	WXt5uO6ad/Oqe9boJsc6qSB21pwcg5McjoD7+tLQX8SnoAHrbG0E7F8d02ummxHjv/2bNoH3sHX
	ntLYbJagA8p8p4hsHIPbK5Oqvv7dlee2caO8coyMEOUmFEw==
X-Received: by 2002:a5d:5947:0:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4e04adeb2e4mr4121944f8f.17.1796830100605;
        Wed, 09 Dec 2026 07:28:20 -0800 (PST)
Received: from localhost.localdomain ([196.150.128.42])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm7143686f8f.17.2026.12.09.07.28.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 07:28:20 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v4 1/3] wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
Date: Wed,  9 Dec 2026 17:28:10 +0200
Message-ID: <20261209152812.61713-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
References: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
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

hostapd by default requires the Rx and Tx antenna pattern consistency
bits in the HE 6 GHz capabilities and refuses to start an AP on 6 GHz
without them. rtw89 does not set them.

The bits tell a peer that the antenna pattern does not change during the
association. Set them for station and AP, as mt7915 and mt7996 do on
6 GHz, but not when antenna diversity or Tx path diversity can switch
antennas at runtime.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index b4d72403e0b..2ea4dec5e9e 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -6345,6 +6345,9 @@ static void rtw89_init_he_cap(struct rtw89_dev *rtwdev,
 					IEEE80211_HE_6GHZ_CAP_MAX_AMPDU_LEN_EXP) |
 		       le16_encode_bits(chip->max_vht_mpdu_cap,
 					IEEE80211_HE_6GHZ_CAP_MAX_MPDU_LEN);
+		if (!hal->ant_diversity && !hal->tx_path_diversity)
+			capa |= cpu_to_le16(IEEE80211_HE_6GHZ_CAP_RX_ANTPAT_CONS |
+					    IEEE80211_HE_6GHZ_CAP_TX_ANTPAT_CONS);
 		iftype_data->he_6ghz_capa.capa = capa;
 	}
 }
-- 
2.54.0 (Apple Git-157)

