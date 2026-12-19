Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682924;
	b=rI+3+rxaxh8Q5ykk1ptU4GAmb1BlzawAPAM3yjYGnTCE/+cmvF+7Mzv8czcxFKs3jfnf
	 fHUy1VhJSVufEsMjq53T5CiK7p2rC35gucWsegyV+sMnUPPM5mdkyPmoBCtDH5p20k35A
	 IvFYNWxUgEv/vcsDBzKDcKYsH4N8Qn8bPIiMJWfxtrb3P3UaVoQC6OJ/MZRe3BV1O9LOT
	 c1SAhW3nC4fc6mmYi2ti7C6CWwi9/jWXAVjx+MDjvn7ofu2NhHJ2QkQS3WzT2r32BJ5jT
	 +qHyLY0FhjX/pcVQAarLOiypj5SeXpqvmhpz/uwBH/uxSoSJgfFCpRDnY7wA7yEh8HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
	b=stzDxq+6pk9HNUROIPdsYlBzTz89Ue5kOxWS4hpQungJBelYytWQqgTJj6VcPqBfCdtN
	 9nf4OWRYzOCUwOuApp0VLaU2uzu9z6B1Qam4Logt8sK3Bqw3jLAxG6AaM4UKF/yN3EgZ6
	 Sqhj8yGr6h+JBBVJj7ZF4ioU79mTAp0NNrvmqa+WjZPBQluiXzTsypJLGcvGfl5iG3CwB
	 CYVAm6ZcY8YOydzSO4QSRJDQCEatTX/mcgRUIAoZK3zb7aOuwXPy+Kk1V1R2WteGXP3+7
	 zybyQsQW1GApYuDBB2kcr6Fp98swlJe91JI17XxwuMGOA4MD2e8tLD+7o5zeHFQYgwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/3Zn2yl";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD86D606A33C
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD86D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/3Zn2yl
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1512703f8f.1
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 04:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682922; x=1798287722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
        b=Y/3Zn2ylGkrxLX9mXjsY8bH64kAlHIN5F/uytvThbuSvl2MzoTgSq8YWG8Sn9DjJEo
         SydmwQTlk6uNxyYRQ7y25uNK4J/2Guw07RfJo3mlNdKJ2JaV/hbqcwDcUUk+JwSleAKe
         zA4rA6RIL5NIRlJKeTU0tBaOqnekfIJErX3e5Mbn+jz8zqq8tXrbJfEhgiwSP5pV198o
         0otoGf7vqwilIiUGtoq9wv1O2IgoOBlwEKpd/ChuDeAwzTcAk1rVtVS9rmZAClPz/PTx
         01BOxo+ySjTl5Lo6rXWHvwfj97UDBoMDkgHTqQMM91o0it2/5lkRz86JZ0/BbsDsmXVQ
         u90A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682922; x=1798287722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
        b=qt3Ay2bJoy0/Ed5ZRPIdKhB7woNjrRX9xrN6G/1R4TPhN/xukG7YhH2PPN3JoOg5mn
         6L0/kkmb/p9tw/y2jLN9iFVIA7CRiu7QKWhZvRi6wKfeS9gX2WhqkXqwV7/LBo4oHS4q
         sBVqyo3Gc6zHmOZNczg+n6WlSqrRCs4LrwAQIJmtwzuWv63JVETUiDE+nTvaQC9F6qzn
         aMiGn3fmlst/kg73hNDYLZKKYFUg+oVlyYdZmdXcRGzbuNkX9TsjkJGFlXNiLUAYhbNX
         mzu9PA8VasmO0ybChyFrw0vh+0bZ3CLI44BbfZDa9G5RH0aspUQ6cK0HVtzr1in5nzwy
         PWwQ==
X-Gm-Message-State: AB4q+uGn8+gJPP4GBM7ghsLCn5yn4kLUghetOzY5UKe2fFCExv1mOLpO
	AGmQ0CAX99g1NRR7VOE0jRw8P8/YK0Y4W2W+/1FpChUyAUyOwTZ6O5A=
X-Gm-Gg: AZFdTZf4eOvdrUl3vYEQ6XlvBdigUEIMQjTQcrp9M6CB/4jF9JCn/cw2fkkPyJTAYIn
	yWm03kXh3eUZydEn9Iy5D+AK4q1ctJwJd1K7OLuYahPuUvkZIGSKfyWCY4saAl8Ryu/L28Awf/k
	OKCWGoVNaLkdh92D61mzP3201yKC3OwBnrlr/oPC0xEZS9CsZe6ergzRg4AaB1nWx4qmxwpOMyf
	MSPhuEBhBM2pFQC4MVcqOnsCi9qPstoNL1gyHXdig6sWIPTdka73fB9FBSY71UKmG7ML95lSqmF
	zSih8cebzrYaoiDejln8CkyL6qpfBxtmow6hW8uZdKi/lBQg1BjgZLYDS3WAHGj4+jMTjT+r8nm
	LlcheC6+pMABoI/4i8K1+dyjpJcmx4p7TNpH9Sgj6GQJaVjY/wqcOxI8UDfp9H91x+n0/LYwSS2
	5n8laj3bTXTj+nYV9QlUb/e8jHymyt0z549u02NG2VrLk86WPZDtsldoaZyWGFHnMRlMLym8X6i
	Rpu8+7696nU+ikaWY3Jh2Q3Rljq8p6UXcKKawTYhvz5/RYdogh+Ii06eTYRytsfkbbyfWRbDa00
	GMZZnPe9ZgR/zjgX2A0pFgk5aSxgdOkWy3rgyRPEmROZlfV901kA8nc6SEuq+OHgp70/JMNQ2Lx
	jMAgOneXUT4UK/x7iii6fmVF9E1kUeraAdD9HwUePhEV690nLS1b8yYUop7hT2CqWAp6TsRVSIb
	b71CDlyRfjmnA=
X-Received: by 2002:a05:600c:3b0e:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdb2890ba5mr22111785e9.10.1797682922116;
        Sat, 19 Dec 2026 04:22:02 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:22:01 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 6/7] wifi: ath9k: batch the read-modify-writes of a channel change
Date: Sat, 19 Dec 2026 14:21:44 +0200
Message-ID: <20261219122145.2089392-7-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ar5008_hw_set_delta_slope() and ath9k_hw_start_nfcal() each issue a run
of read-modify-writes on every channel change, and on the USB devices
each REG_RMW is a separate WMI command.

Wrap both runs in the RMW buffer so each goes out as one command. PCI
does not install the buffer callbacks and is unchanged.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/ar5008_phy.c | 2 ++
 drivers/net/wireless/ath/ath9k/calib.c      | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/ar5008_phy.c b/drivers/net/wireless/ath/ath9k/ar5008_phy.c
index 7a45f5f62826..af05dcf95a61 100644
--- a/drivers/net/wireless/ath/ath9k/ar5008_phy.c
+++ b/drivers/net/wireless/ath/ath9k/ar5008_phy.c
@@ -868,6 +868,7 @@ static void ar5008_hw_set_delta_slope(struct ath_hw *ah,
 	ath9k_hw_get_delta_slope_vals(ah, coef_scaled, &ds_coef_man,
 				      &ds_coef_exp);
 
+	ENABLE_REG_RMW_BUFFER(ah);
 	REG_RMW_FIELD(ah, AR_PHY_TIMING3,
 		      AR_PHY_TIMING3_DSC_MAN, ds_coef_man);
 	REG_RMW_FIELD(ah, AR_PHY_TIMING3,
@@ -882,6 +883,7 @@ static void ar5008_hw_set_delta_slope(struct ath_hw *ah,
 		      AR_PHY_HALFGI_DSC_MAN, ds_coef_man);
 	REG_RMW_FIELD(ah, AR_PHY_HALFGI,
 		      AR_PHY_HALFGI_DSC_EXP, ds_coef_exp);
+	REG_RMW_BUFFER_FLUSH(ah);
 }
 
 static bool ar5008_hw_rfbus_req(struct ath_hw *ah)
diff --git a/drivers/net/wireless/ath/ath9k/calib.c b/drivers/net/wireless/ath/ath9k/calib.c
index b4ab85bd7895..73c63ab32d53 100644
--- a/drivers/net/wireless/ath/ath9k/calib.c
+++ b/drivers/net/wireless/ath/ath9k/calib.c
@@ -224,6 +224,7 @@ void ath9k_hw_start_nfcal(struct ath_hw *ah, bool update)
 	if (ah->caldata)
 		set_bit(NFCAL_PENDING, &ah->caldata->cal_flags);
 
+	ENABLE_REG_RMW_BUFFER(ah);
 	REG_SET_BIT(ah, AR_PHY_AGC_CONTROL(ah),
 		    AR_PHY_AGC_CONTROL_ENABLE_NF);
 
@@ -235,6 +236,7 @@ void ath9k_hw_start_nfcal(struct ath_hw *ah, bool update)
 		    AR_PHY_AGC_CONTROL_NO_UPDATE_NF);
 
 	REG_SET_BIT(ah, AR_PHY_AGC_CONTROL(ah), AR_PHY_AGC_CONTROL_NF);
+	REG_RMW_BUFFER_FLUSH(ah);
 }
 
 int ath9k_hw_loadnf(struct ath_hw *ah, struct ath9k_channel *chan)
-- 
2.56.1

