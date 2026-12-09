Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830106;
	b=l7ZTJ5VOVZK05LA6DqElMcEU9WvGaQnGAJiscv4GXNKFQrsu/5HlkBc/OMhh+8surG74
	 xUchwlyRii5MBgmFDl6LbgoDjdqsUl3bd3JxgdxA/qpy6rfFHGomBM9P8rnvKKuK2JTXX
	 RESNyBgrGODKEL3esnZchx93UHKxiLVLCnPyh4XQLDxJ3YwSwRFViRr2x/B+cUG0XuIFv
	 ogX72kUST3WNkkNCZLpN+frgtOxGHObZT5C0UG+Md+6S3aan1NKJ+0LOjdBxuaiKXyA/N
	 /vuaDaEYpNR5fA9QujXEeX0UMmk9LhKbRUJFHX+7qpTsCcU7S2RMHXgAj6jS2iZ0swA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZ8hEAmQ/fiRDc75MgNih7mfaM3DoyEx+sbIopRdIBg=;
	b=Dick0VXtX7xYubFAayDuRWkWucB8QnUEpGcb5jKq13A4lNEe+3ISKVz1lXnCYUTalCpO
	 Ninvvz9b0b0gjm2/yR9ZIFybez283cPHchADtdDkAEM6cpqagVK6Rd6NMyGI/jX6NnAQa
	 C2rIss2E/NvbiKYUgIYgdMoZNnfk+J2Qgb3imZV/x1ZpuDec09auUBOMgyFYRlLp8eyl0
	 dCb1lWLBnJeWIW39SeR1LPyls9SI9Q0OTjvFp9C0pOn0u15sDLMQVdlDhUFCNEaWhG834
	 2QjSUjT406mVPJaQIXaMhVE7LXfZ0TmcOdE+A3cdrgTthmKsbZcQNuI1fXkkqm6NQ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYOWz24n;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF131606A339
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 15:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF131606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYOWz24n
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so879996f8f.3
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 07:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830102; x=1797434902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TZ8hEAmQ/fiRDc75MgNih7mfaM3DoyEx+sbIopRdIBg=;
        b=vYOWz24nAPf7sBiWrsikx6e/3QrNjmV4Wzo4QeB5gPbrv/daAS8cfEOYAbOlJxr7st
         i35YbHTPh+ypKa35MzH5X6JU41ql0MLmy+BGa2MPC6idLHHpfinFutVU8kZG9wMzpSwc
         h+1/C4/0tnOeIhFL83VYT52gazJTSbLEZg46OKQvet5zSv6bG1upt6X9Xgt+qpCfhD3T
         ni4jALOGojHED+JOCnkIylC8lC02BEC5y8WCbDhKzhCA54kCFqI7fczKNc7GHGyL7Axw
         I9DrsVH1KmqlXkRYBm4viPL5d/kFYJGfC2HCfjb/P9Fzfv8/zT9WBeX5OSlaFfXvNc1s
         GEOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830102; x=1797434902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TZ8hEAmQ/fiRDc75MgNih7mfaM3DoyEx+sbIopRdIBg=;
        b=Z64QlUzQp6El+Zk1b9Qkln+ETy+cK0NwwsGkqWfFJlF7rBKQpS8IoAbHxK8GslD/LT
         O9XZYZS28BYQmpjQB0fdG6bDvPDZ7wbmJlSgfwL9oa1f3Nbd1rBsiUCy32f8Gw508gMN
         RgSbrTRpbtY7yGu/HvAh37RNlitS8h7fgw1EeAfGImU6KKjz+i294/+RUWTIhm5c0RLu
         a6vKFM+Zkx5VKlO7kxz1o27SHlaMiw86zEqWgvlFs/RSwtzzxo17/mv+q1XqIU7g/wPN
         HzTKk24f3fPhbjRZyxDuD+TsjR478APFcQb1oz2oxXJ1aQtWmmQXaXvK6rUlvBawp6kx
         QdxA==
X-Forwarded-Encrypted: i=1; AL+hErGu/TqqoCqscNqFDjHhsA83WnGdZSaxjIJv93tQe3oDGhbX14gaz9HzeGGYFxIRpGSA6r4wtVLeQ1pGp1HtdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqHVuQv5PiZMBbY/ieMH2SDk972v0P1jSwv0z9nZRYGJWKa/RM
	IzcwXLGkZF6chEUQChlXAON6Kv4pEK4MshRxr8d0CgJkXHb/lNdXqFi/
X-Gm-Gg: AZFdTZeqOOlI8h18Eu0LcuuEavs5E/lrtAQXmvZjFZKCO6A1KLpI8QvVVhiV1zZUVsB
	5qmRi/eDhyYdnVAcY5ajKEDTzzvE+d6avc/gDu1E4UMzA2ibWx5WbQS9cJzoTLIRcn3hhc5gIyZ
	bxG8TvJQ7SaFG7dn+MENOLNH39QA+CjJoBcEizyHD76TEdO/cc8xWQtJ7WK70mOILace+zfXoFi
	vuf80u1+lw7cJ1e6znZNvmHqIn1LdtJ1txsozN/NpNKgRQ3QTFYhlb7XGuGBnd1RSikny9QcNKx
	j8KhmZHMdQgCAdX7Y5N5VGxQJI3cacwG+AsOun27aERqWTQ5dRmN4LTLbwd35XgpgaF4Rm06r+w
	elPXBrM15r140V3uric7qTPPCcbT1W9ZJmv2ztH+0007r0yu15sFGnPZxWXLo7g54sbZPeAux4z
	2nkNnP7mKt9obpNbuEx3hINSZ4dj+i4a+jPZCnNc7Bjyq3nityM6OX6IsXa4AbacM5TuupQUFKY
	DDI2GHFhkNTPamECYyIiNoUwj1xVgTsabOvrMcNX2WuSrMqhuNT46JFtLO2FEgNeYbvn46Qojz8
	iGz5N/yVwKr13khFnEj5I4OuJPzH0Lo/gMLIgcAmmh6A9sn3uACcCCDKq9edgh0+EbpBc09cUzM
	YZu7XLY54qku2MHyQpLrmwze2zrfBbGM5QUdnr89yKFBF4g==
X-Received: by 2002:a05:6000:438a:b0:4a6:5c43:6a44 with SMTP id ffacd0b85a97d-4e048a79473mr5789331f8f.34.1796830101995;
        Wed, 09 Dec 2026 07:28:21 -0800 (PST)
Received: from localhost.localdomain ([196.150.128.42])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm7143686f8f.17.2026.12.09.07.28.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 07:28:21 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v4 2/3] wifi: rtw89: share HE and EHT capabilities with P2P interfaces
Date: Wed,  9 Dec 2026 17:28:11 +0200
Message-ID: <20261209152812.61713-3-pepe.schlehofer@gmail.com>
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

rtw89 registers its HE and EHT capabilities for station and AP
interfaces only, so mac80211 finds none for a P2P client or a P2P GO.
A station that joins a P2P GO is then handled as a station without HE.
A GO on 5 GHz sent to an HE phone at HT rates.

Let a P2P client use the station capabilities and a P2P GO the AP
capabilities.

Suggested-by: Zong-Zhe Yang <kevin_yang@realtek.com>
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 2ea4dec5e9e..edd350b8a21 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -6461,9 +6461,16 @@ static int rtw89_init_he_eht_cap(struct rtw89_dev *rtwdev,
 		return -ENOMEM;
 
 	for (iftype = 0; iftype < NUM_NL80211_IFTYPES; iftype++) {
+		u16 types_mask;
+
 		switch (iftype) {
 		case NL80211_IFTYPE_STATION:
+			types_mask = BIT(NL80211_IFTYPE_STATION) |
+				     BIT(NL80211_IFTYPE_P2P_CLIENT);
+			break;
 		case NL80211_IFTYPE_AP:
+			types_mask = BIT(NL80211_IFTYPE_AP) |
+				     BIT(NL80211_IFTYPE_P2P_GO);
 			break;
 		default:
 			continue;
@@ -6474,7 +6481,7 @@ static int rtw89_init_he_eht_cap(struct rtw89_dev *rtwdev,
 			break;
 		}
 
-		iftype_data[idx].types_mask = BIT(iftype);
+		iftype_data[idx].types_mask = types_mask;
 
 		rtw89_init_he_cap(rtwdev, band, iftype, &iftype_data[idx]);
 		rtw89_init_eht_cap(rtwdev, band, iftype, &iftype_data[idx]);
-- 
2.54.0 (Apple Git-157)

