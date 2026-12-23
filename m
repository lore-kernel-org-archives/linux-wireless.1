Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014637;
	b=tMuCnX09We2FqfOpmKqYPsDKLEKYGqxyz70+60c7xWUbZqiRHu+pW37unlgI42MTKoA/
	 duLshoM+kt4U93I9/huBc3KvotWpu4FGd2k9IeWsykvAhXnWwXNcnMF3iud40x6cCsx5+
	 tmpXkLnfkPEACFDscScmKkAxB+0eBSpbi7guXx+afjYVwO1pNiF6cEFwUg+SqA85Dw6In
	 HFfqAgNw+E/Cd2a2TL+lUpQ/sTBYGGcdrKDeFnQA6/xu+tH1NeuaxjyYs+xTA4J1PClou
	 sV7aeRLVL2HLwQXKY0wTu1If81uuQQiGzrh299MtJMgTnpyUe1mrjB1QKo3+j3g8ExQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2oSugMlOBfQT6KPAJ7ww37Fyu5UNxZnKbRho8PCAwMk=;
	b=kWauWtT2bVTgMcvRBt5FIb7YENUTO/x5w3mPKK+2+mkKqpF//Zam5N2R395xfz+WokBC
	 Ox2LXnsDRCMhnuFvZo9ejOVGQTTUGa5lgyM2CmIiUGRCSrtkN+aJJWFWz7DgRLRkKu0Se
	 zn4glTVNZoV4Qvdz+7AC1j7u3CIBFRwKnpc/NQ6p84b6fc18wcWMP2HjZ2hecpRdMA/Bk
	 9kj404fQSAphESpodPUDw5oq+081LpktUFCQdSEeCy3PZpbpO3xu65o4fy8veIPFqTkwP
	 zciifFCI/i1O2l1U4RNK3G1PBnA1KscV7+474riw86F0NJOui/jgyQ4UeChsEMNY0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ldC5KIft;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BDC606A336
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BDC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ldC5KIft
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5588e01920so305247366b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 00:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798014636; x=1798619436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oSugMlOBfQT6KPAJ7ww37Fyu5UNxZnKbRho8PCAwMk=;
        b=ldC5KIftY22SdZLJHYzK08vOvo0GuSRq0haXQW2dUuad+7y6QEX0AuBNrpYqu6kYCK
         /c4EAyeK7pSn8Un4ptsVkNzwVcXHt2YTAOipQ8tbdcQGW1K+0aFP29RBLEDObvgr+c4L
         hUAoUung+BZMOVjWkihjDsrfCNtbDVR/fHXPSIIVFXfGFK5234YXDo6/HyHb9D6M25Tt
         jTZcgIU/dxRnJDcseB+/lDOrBsp67Ml8Kg4AD2nEjHLvCswc2zP0V5tuZ/e+15+Q2oUM
         ZJXt1NU8thDFsWVoIIB7qF5MCM21mK6WM+hN25iYT0XdK+6dx05rQf0coYsKHbBrTrB8
         DB/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014636; x=1798619436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oSugMlOBfQT6KPAJ7ww37Fyu5UNxZnKbRho8PCAwMk=;
        b=Hoh1vVWbhuXV5sTQy/VBy2oHWM62noXv+aovsw/oU173FG343kY/dG3qlzfHZiO5Bh
         I6H2nlj1lZsu0sUJhuNW3kGZQxozSsewyLXezVneKe0SXw83MsuSrIIDjghXyltidwng
         6TpuZIl5aRlG4jCT/Z0KYqBtADDIWt7H5MCQDmVapJZ5u2PBfVRINCf3suYzce3UswqH
         UhTdy8Dn+W8JX9qM77NtFnyqojuGjMZEB+8zHbdRx6aYR8LBtBwUnXKRcNwZgXm8MMOe
         VNMzVxqwM3XCgCeml0BnxTZeQmHB46NR7cXk+a+pQHeneBOlS/yZ8Qx750FkOdIKCguz
         7gXw==
X-Gm-Message-State: AB4q+uHAaY/9VbQy6LL7cvNWyVo/nw5dyOM1S5JIiA+9VskivhmHUfBm
	sR7Ei8HJAFf6Yn9bxeFUbnNeVu0uLnM90fIK5BfIvLxOY07Spl8y0WumBhphnbNEx9WzTHiSVDC
	64W8D0ptd
X-Gm-Gg: AZFdTZfpRBrRVT+TFqQk+lgKl01rXlwQ9KwDkdoFlSxj+C01A/7xQZf0CEFBPkBWVXq
	qQBUw7tX/Ms1TRDAVIxv8sIG/E8/P12SWvRSbbA5zQ/ONqY/hEYrOHdKmFMnLtxbyviJ6XEIHLP
	bcyw+tTsYKte5ZXUwE45a0bKEgEJzHJY+1yb2VzyK2eRkj5Jl/ZmcZUfrsaR35rjogTAXWGf/hC
	1RAr8bSpPiRllpQpWx3DjFFBkLDKgm89cyp5UqT7tDL3HwkaZclpwZ9PaIqLvcF5y28d9XpwFA2
	xOkN91HgAEn2mJgWAlEBhC8m77qkoim+Ze9LPP8i5x0GKna0af3YYVDDATsNYm6jt8zswY48pwE
	b7j2Z5ynIbVa/yQDUkQ4nD84n1ZT0NfC2salu/iyzyxtyioLltewUJxwOMuhZdPGjqQoTUjNrSE
	0+jYKkS3CO+n31rKv076xuQdg0DF2pDoslgTifOgh8+t8136mHUhVULeqVU9l2D2Au8Tny5qiq2
	c8OQTlmLFIjHJTCETRDh3jott9TKnGMXL75YChbrzyzBNN6TH6rHhVgvLRO5H8QEc+07a986n2I
	qir8UuoIK+JVVrZLXW0opE10gdXv326TgtiyWl8hioGGWwWeyvEMVbTT0XdENia2yM5I2SCAkSp
	sPkxVkB+uzMOMxP1FmQnR8In2uildZWm9trSE/SuOf1X/iHKfHclhvKzbatIdqEJdl7aiVReYkl
	SmUVKJ+uCozpBxTvfzZvldlwlhOzmCBdpu/pCS8/oKffsBJyrhzTKVmMzVb8CpJK+RniCbKbVoH
	BkxXm5dPNkBeMT8a1+P9fpEP7VOOXOnNTEb/5sw0nCy+nAG3ayiyTVQDdH4MuoticWJk7ZBBYAZ
	5CM/E0UAb1z00KtLj93pYbpaQ1aJ8le2wg==
X-Received: by 2002:a17:907:2d22:b0:c59:d735:95a6 with SMTP id a640c23a62f3a-c59ea7f8421mr338751066b.10.1798014635704;
        Wed, 23 Dec 2026 00:30:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm311144766b.64.2026.12.23.00.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:30:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Janusz Dziedzic <janusz.dziedzic@gmail.com>
Subject: [PATCH wireless-next 1/2] wifi: nl80211: fix the policy of the per-TID TX rate
Date: Wed, 23 Dec 2026 09:30:32 +0100
Message-ID: <4672935882383f490f2ada964aed7a3e324533f9.1798014513.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798014513.git.julius@bairaktaris.de>
References: <cover.1798014513.git.julius@bairaktaris.de>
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

A fixed or limited TX rate for a TID cannot be set.
NL80211_TID_CONFIG_ATTR_TX_RATE holds one nested attribute per band, as
NL80211_ATTR_TX_RATES does, but its policy describes what is inside of a
band. The rates of the 5 GHz band (1) are taken for
NL80211_TXRATE_LEGACY (1), and the kernel refuses them:

  # iw dev wlan0 set tidconf tids 0x60 bitrates fixed vht-mcs-5 1:1
  kernel reports: NLA_F_NESTED not expected
  command failed: Invalid argument (-22)

Use the policy of NL80211_ATTR_TX_RATES. nl80211_parse_tx_bitrate_mask()
checks the bands and what they hold.

Fixes: 9a5f64886237 ("nl80211: Add support to configure TID specific Tx rate configuration")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/wireless/nl80211.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index deb0ae2ca5c46..cdc0be6020794 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -709,8 +709,7 @@ nl80211_tid_config_attr_policy[NL80211_TID_CONFIG_ATTR_MAX + 1] = {
 			NLA_POLICY_MAX(NLA_U8, NL80211_TID_CONFIG_DISABLE),
 	[NL80211_TID_CONFIG_ATTR_TX_RATE_TYPE] =
 			NLA_POLICY_MAX(NLA_U8, NL80211_TX_RATE_FIXED),
-	[NL80211_TID_CONFIG_ATTR_TX_RATE] =
-			NLA_POLICY_NESTED(nl80211_txattr_policy),
+	[NL80211_TID_CONFIG_ATTR_TX_RATE] = { .type = NLA_NESTED },
 };
 
 static const struct nla_policy
-- 
2.53.0

