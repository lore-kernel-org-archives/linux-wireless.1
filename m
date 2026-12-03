Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296288;
	b=izh6AwmqKjMPcJpvDc3S1REfnyF7T4QunI5AjdM+upxrasGpER1gEkGxlzRrk5cPyarr
	 GXJ4rpFRV1q0FxkGZ+VKKqrLDdHAxeYLWABzm0lT/9vnWyNMA2qveGw/aiOIdQiol0xfk
	 zDG7wjV/Zu2DMGIWSFM9Wxv3cMvzXKXsQahY9H+kJuTFG29oUXOUaW6xsSsFVys/9QrGO
	 25e3oVmuPAQyEEy6gswstPKqdK5YULwQUFh7VCgmuHDhXfKSbkdrRMOVB3SqLS9v91JJW
	 P6qAJuJhPO4EP4icP4DTZtnTEhzTCigkskquFhR5ljZl49r7ap0xvjjEj7RPY0va8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jrSjpWWkBCQw7iF2c4G7k0DC34YehyuShXYTltuihIg=;
	b=u5M2PX+Hg/rRs3IIV0HM7Ei3OCeQwh7Dk3rRq+Xao9ZMicPOrBm9UoArOLU/bxGxMOwl
	 zotwLbCPQKkZYSPhHFhJ+OR0BwhNAFrSUj+FCt9Asi2XPVEe6wDtK3HJ1ohMfskdlNKxU
	 9cl9n7uQ1bUMXRkk90bfPo+SbzSaOdlS/7aj01vmsYzv2nBmPK0sBr8MpwyY4O/iqVMPc
	 7u+H8/trV9lnbWboTyI/Cnvjw1tF5l8PDyxo6VQTGOwhZnBInFZAfc9Z70A3aVTmnWaaM
	 VuS+mAUmAHPAXKBKx6xDVjpCjKzcXEu7N54ClaU/R7SZLzD9p/Glj8y/JP1HSd2Qv9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VA2myK/G";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD13606A332
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 11:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD13606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA2myK/G
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so122927095e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 03:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296286; x=1796901086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jrSjpWWkBCQw7iF2c4G7k0DC34YehyuShXYTltuihIg=;
        b=VA2myK/GZPuyZqtljxWifCqHZ9VDrCw6rOiJbG7kXcO6J3efea3aoNBWV+dxeo4/nO
         lFOY6GJCUsw/xPYW0xUeFegV443iHHJpHiDCmnekMBIQ6dLoE5yoQPTaljp+i7KUCooJ
         bdBLW9UFOxkzfpnz96+mu0euDDA6R74Jrg9bGuSw1swIYVOL0EvqvarxZN5M4uRlLDY+
         NnVduPKyX8xFUzu26b2o9kL2+H3LuAAnXWu3ARXrGYzvyELw3TmhjOO+RVoPLiaijWfW
         byFr75+nZpYHA6hBqUp94K6i/92nH/tAeN8GTKS//OkMBCKpe7orXGfcfUEI+DMb8EeM
         xhNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296286; x=1796901086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jrSjpWWkBCQw7iF2c4G7k0DC34YehyuShXYTltuihIg=;
        b=FCMFha05zrvYqO0LypzmJQWoaDYwIEZSOoYsWtOUZSSjxB6nvyzXvGuSXt4FqeD0aT
         9NbWGwABPYa29VgtninWP9GgDCsiYSM8EvDEnwmWums3uY/A4YLmQ3nzTZ9vtt7oZxDN
         w+JUVe1eO4Uuwm+AF/8UHK3M9S7JqAviAjz2UhfvIzxjLpM8fbpemqMRMSYV2sNoh0jH
         dX9c508ZX4D0puMziV1fUpmHBAOM17SLVqi7b934XyEiFsyU3FnRn3OM5uPaEqow+G2O
         6msCNqooL3o13TseTAwO64AodfJI1A3JzpwWxZVbTGRnOxX0E7TbsE3p6heIg/dIOXNN
         L+9Q==
X-Forwarded-Encrypted: i=1; AL+hErHoFAwo3E03I8zYR3AZpg1S3WQNZtqNooLgb9AVe5KKw2eD86CJph3r4vm3n1pntc2IJlB9qXPPzecux/34vw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZkI9JmHM+qYetTtYPa/ViuT+UrRa/lkMwDUc5/e2AZ/SX9W6g
	LhZZuJ5Ra7G+Zl1VW9UrOVMrY7++MaLxSHBdCHV4vtHGltTYNoHGUKSw
X-Gm-Gg: AZFdTZdbby8zDGMkUTXmPA/ERZxaOaC3CP/pI1lfbYr4jXZOCoqbPVFkP4NUMbE9P1l
	ainhcgHg51kkY0zhNmYtRLfyOQDdptPd/kEHZY1SsKfd00B898HeVJSH26/Ncf2hcPMWuOjvqxz
	tDT0kWqvUUl/03kFqGEfn30F5yIzaoSKwdAoGSvNg3i3/KjCwpNNEhFC7WNDiKRmKmIogOXFy6O
	fII/UHBXQUI413Xp+IcwWzoZYr863kpzIT8vkGuJUX/cAuwD4q3hbrT+0Cf8PjKTGgVsM60iohc
	TrSC8hA3F7QxErMtY0sNsd6u4P3KOHGdYCBkStRqvdDPXDAk/cqsbjVG+uLFWay4Ef+99bqM0SP
	WRL5veO3H4HLcmj5c+jcjb4q8OVQQKwloLONxsclDzmaYrIMA7K7+dOEyhgvN2KogluaYtUIECo
	qr0ZP43oeatE9IThpI2XI6D0l+dChjkIM/M8LLAQs4lustrk6CzwseBCTWRSfg5RYPcWCS4pYFB
	r+51rpSsTMTgNhM7h1k9xv0WntoTFp7owO+eUqEtFUmvFatMBiuRQX0V6w/uDdUcFMDk9cLshAn
	PH8hhOe1qwjEF/oAHGYdz+FkD98OS/EyZaY9T9GI7j0LQKoxLXlxjru+KSToyPNVKZfilYOqJpJ
	zmVQCVPyMHlFZoTN693fQu1U88ZPL2oHoj10jyVN3fHHaQZUB3a9f0ygKuR3yKetQbYTWYriCm1
	idPjsrOb1U2DygtDq14AnvjOXK7ebvyLxfgCIGpsMdxKUue5XgnQUndA==
X-Received: by 2002:a05:600c:3b83:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bb88822242mr982717065e9.28.1796296286122;
        Thu, 03 Dec 2026 03:11:26 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-44ee-992b-710c-ec8e.ipv6.o2.cz. [2a00:1028:8388:a84e:44ee:992b:710c:ec8e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm101339595e9.0.2026.12.03.03.11.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 03:11:25 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2 1/3] wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
Date: Thu,  3 Dec 2026 12:11:21 +0100
Message-ID: <20261203111123.62650-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203111123.62650-1-pepe.schlehofer@gmail.com>
References: <20261203111123.62650-1-pepe.schlehofer@gmail.com>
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
v2: no change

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

