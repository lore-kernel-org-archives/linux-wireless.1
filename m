Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296289;
	b=1AjJXEojz22s/WnKH3a09sJSKLX355qGjS4xAUUweMtGx4RvtJ2CY5gwoTNPg8sZ9rXM
	 abkLAHvtBPU+PR2Rh50+0nN2TQdjoqELIYZshRSzpSR5HZCOFXsqStGGFQmprsdZyo1oe
	 cfMnVrUav38kBBxccL649Q1qH1lFfWQy4c8V0GBvN5hMJK9ux8FpnmLvfmqsPdgvMcqmf
	 wuETJlq5SoDM1/jAPXYnZgYneSyDtMscG6xh1hWZk3S86eYduxHTLQdiOYBNKNo3ohkrG
	 9eCmblSAGM3TUaZNyEGpRzkImFeeX13g4CG1zQpztcRzmtKGbUbjC8xnBGkvGE3LkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BvxhpTXyr/zA1EFL7hFURPL80/QEpy+Cfb0PJ5slvbE=;
	b=0oP/sESMWpkYlgrbHUhR9bWDmO6wddNn3CLXV5vjwxNyvuI+ESKLLkWx48aIeGgGzfkX
	 YGmu3h8dpuTrqrEIA0ken+Jm0KwNE9b2awKOWGaJUiOsCUExp/Oq1xGWZMxi+qBOhBCGO
	 mKPdednDy21sbGew+HiPfvBbj7IU14ANNHuJjg6uMaQmkhj/Ut1gGg8pWYiqkDTy9WBIb
	 AzZp7ZfnzD023ZZCVBosmteeAkitXUQQOcKIY6Ld7zO9s7kGAoB+8Esez6tP20n7SFMlJ
	 GYsEYMAwT8Xx4YrwwO80rJm+UYBCUmvr9fdJSekjkZKC3weR9/NYe+jyyrZjBhDthkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGz6bjh3;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C57606A33E
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 11:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C57606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGz6bjh3
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so72697335e9.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 03:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296288; x=1796901088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BvxhpTXyr/zA1EFL7hFURPL80/QEpy+Cfb0PJ5slvbE=;
        b=MGz6bjh3f7g17Dt76oZEJC5R7V/tZ+yiiTnYkfo33bYFGepeFuW3lHWIddpncx8Xm+
         kHPse/1qldZHfhbXl1uCj2M9AcLrC2YpMh5cO0XLLD4uaXomSkAxDGUTHv+Vn6qVJXYu
         m1PGXSniKE/TVddSVMgWLn74RGtIHftO1ctDT0+ZQAhJzV2moV/5civmijC6Ii7Aao3l
         WIJnB+yeL6fqSddb84zybL996cSgmtzFzhxrnNfePTHyEVJ4vWVAmOJ8n1Fpjs/AETVy
         xK/6IU/WReXyjNZ8cDeXmSWjxTn0CSJILIrKt8lSUiomduBa+3z4R08fZliUI2r0Aflq
         o5qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296288; x=1796901088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BvxhpTXyr/zA1EFL7hFURPL80/QEpy+Cfb0PJ5slvbE=;
        b=QxHHwL/k06YNUViRhXlglzogEM/L3Z4XSRrWLCVLNL9BjQRyFt2+GAiWDw8DJPmuwh
         hM2a13zLL47ZYFzoo4v9ABkvEpvHjKqvnyJzikW7HoaNwHUNMvCmu4zWQmrBuAPuCpdV
         RHzEmt0NXRJAKsqzymK0WVyCsbwQIdD2mpDkhEn/0gUEUpoVZS6h43+vnzEPQe+FRbjk
         Vj62xJyb5cFUykx4H3U4eE3q+AxD6vjtSDiH+xj5EB8SCXswel+dgHxPed7hC2k0N66k
         zaOfkrwxwE/BplocW2tqOU+yGD6WUOvMeGq5l7BOvaC1p4V6gW5YgLxk+4APrAMouRl6
         WsdA==
X-Forwarded-Encrypted: i=1; AL+hErH1PpI/y46Ms7FBVmmGTF2PZMVE3MXvgOe0ky/QWt19/rPQAWP2bJdtet7768u+y0bhGB6Bj/rqX0Rxo7tmbA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8mH5gO4b+VB0ZcdcNALq6xUmezG2NLb4FJ5gUmBpr9p2R7cYiZ
	BtMNSaBiv4CKZMNOI61sPHVUCfUQh3LP8dxxZxLHSU9FuWHuBVDmBkAO
X-Gm-Gg: AZFdTZe4krA/S3xedl2F6M4odQ1tims1B32wPmmPaj6/sAtPHL1gUZ3V6+MD/oaFRbc
	EPKvKq4pJzO1KOMMu5TDxs3zPj0HM4y/9jdNgHvDo4rgmar75m9Yn0Azf+r+iEGgdFN73J9leej
	yHE25kM7N3yMZBWRLJFJUHFI1eRbFGINRZYOsQyOmqK3twi/N8P6AQVNkdtTiNclSAaqd6zcCnD
	dbUoJvu+APHtsqqMQvbXsHiUE3jHxuATLdSSmD1UEbfHMafmqYOUnBemJDC2De9AhoOrzeqDWkM
	yGCxBQmeWUmdxVNJ5QH7XubgAIRXO1CwE44RoDObRNUMf6IzTpH0jmNJ1H6MDEzm7kLeMmXI6oG
	jkYE10QUbFEKe1mA5welMpup/Lgy9xFsXEvPgJ0rb4cqJxxTjr3o3KSWTMSvV3s0nCcBMhnzntt
	q/6rBFAZqmkFCgt0Az5rdTEQ10jhBNpD+GMR8xjaYEfwTG4+nNXdSysAbj5h5zBtmbjIgILWEcf
	E4fVMkA07xj5QXCrbg4yjMujtgJnI5EK26/Z6II4HCIyQbOOeqD+GEl3ttvoDgtWFHo7Gl8rcD+
	kfzIyeqecHCgyPBgiVTY/y+bms9hbv13JMhMEmOJrEI4wRLeSaxsIg/xi3WlMGg2e36wKakyY3I
	pR2bCwPi286Lf8au8jfCBadc/6cJ5tHkpQDUgjuxEcGbdgJ6AFXE3RNBHpbF0gcdWr7+A6uBDAl
	zr2ycs6/RMAggeavBr2pHhTAjMBypYmLE0eFBx2PxF+Fbw7wliPaWSsw==
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr836541865e9.3.1796296287910;
        Thu, 03 Dec 2026 03:11:27 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-44ee-992b-710c-ec8e.ipv6.o2.cz. [2a00:1028:8388:a84e:44ee:992b:710c:ec8e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm101339595e9.0.2026.12.03.03.11.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 03:11:26 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2 2/3] wifi: rtw89: share HE and EHT capabilities with P2P interfaces
Date: Thu,  3 Dec 2026 12:11:22 +0100
Message-ID: <20261203111123.62650-3-pepe.schlehofer@gmail.com>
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

rtw89 registers its HE and EHT capabilities for station and AP
interfaces only, so mac80211 finds none for a P2P client or a P2P GO.
A station that joins a P2P GO is then handled as a station without HE.
A GO on 5 GHz sent to an HE phone at HT rates.

Let a P2P client use the station capabilities and a P2P GO the AP
capabilities.

Suggested-by: Zong-Zhe Yang <kevin_yang@realtek.com>
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
v2: new patch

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

