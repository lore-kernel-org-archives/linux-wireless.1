Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398286;
	b=1KT+dWzDMz8Y6pPH8QSSmT7kPZCL8xvjNODeI6ChChtGWIK6C7yy/mpVHWoBl85c2fXZ
	 PRusBX+l62Ax+Pd3fR2u5O2bvHIxyykwE2bleTOoirmRNtklZQ/hhaD7FAkWltLrAMRId
	 8cxIWmFW+a4gVls9NqnvzynaijDYPtsnhHjOurvdexLii2l+IeFan9tZhwbzlWJhxHJ9E
	 N4b7TLFwPUmySCvtahZhQec2nDOTwc3nefRR+aukeiR6keWfVy6HrOesiqVrb3UXPlOce
	 RFiRkeMfxBzJNdNcPuLWEjugpeS9B2wj4l4eOXbqi2pS2AGNImpY3ULYifZieL8G88g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZ8hEAmQ/fiRDc75MgNih7mfaM3DoyEx+sbIopRdIBg=;
	b=lXZV+ZSTbhod/L5we2cDRTY094gXLuAifHY9gNDFpbCO5nJtrW370KyPGWT3TtaHA6H5
	 wPIXHjeuu0o7/CcNnXzKNicH+0/hd9JN6rVzmzsIsYljdoLZGmZbZ/ttHrYrNqUTxnH/h
	 HystmRxUxc0jiCBgm5WJtMVy3DPYcIASkY66ZBge030Wq/P2kHOkL5AbHFLxrpyX/ejOW
	 C5UPesNPW0ywXautZq9Dub9OTjDlAuilsXnzDrRNKa/qmwYRtyIV3H29G0c74iZfNsPIy
	 8NZjlstYRF6DgNxT5bqTesITEPq2UHCC6ogM7z8gE7n9a9TdnRTHLPL1gFu1BG+zLYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga58jsKz;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A23606A688
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 15:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A23606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga58jsKz
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso1342373a12.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 07:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398284; x=1797003084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TZ8hEAmQ/fiRDc75MgNih7mfaM3DoyEx+sbIopRdIBg=;
        b=ga58jsKzK/4n84j4nnlmUUu2ydoeWiqvklNnXQwt61W4ImK4+BCWwjlohvHeJwh4N3
         UUs1Ke7aXq1vMMeOrytGsgDxPsdXNqdc9XC+vo70av0isDNk/EqwniFZElTiiPvL6N94
         u0QE4myGgA6njtfML1QeDhbMHDpKF2Pte238N48C5HlNpbAEp+zLirv2U6ue7azBotzI
         NJ+DF36yfCfhl/h69PPQVU4liBNsLy2N5xd63wm2EaE6GmuW8XmstskG8cr3MeehEFqP
         eIkCHLF1kVo/kBTW1CWmF9wW6tXtvIRl1YC2kaVrsvQ92EYXQOoO5q3TTFSfm4CC2mB8
         p6bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398284; x=1797003084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TZ8hEAmQ/fiRDc75MgNih7mfaM3DoyEx+sbIopRdIBg=;
        b=GdxKf32Ch1FOZPintSAye01i/1HDNF5v8WPEcqYpQwSl0jGBWX11qK9RLErUxHz8ti
         OlpcwlGY6/MIsvz7KigJpAlp4eRXO9K5/VvXngXUDgX+CFxpUj7ZHNdM8ZWaBAxUQRa5
         KliynmQpYe2Ado5dS4xMGSHYCMRZVERcIg38W5YAeuCmuHlJpdrbfrHmEMcOQ6EidZzk
         kAP4NY62UBPpvpzOSKE2N+fAWsiM7zas/yk7C7j2QsWY98mE5J0y3X0PyI8Baza8d7q6
         0sy1+ziqaAlZ35vgytXfj+uEHpGI0sAoMCotT3lTJgSG6VZOAtcriWLn2ps36VxWkkRL
         p/cg==
X-Forwarded-Encrypted: i=1; AL+hErFEmiTk/i+thipKQI3a2ZTfHtADeQI/aMbdNfveOOtmPPMNLa7Ah/GzDjWMsX4gh1PAO9pFFQr/QwFOfzBS4g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9iQwSb5VYEK3VoRZodXJwqQyrcf0aZgOUNGMWLqPbZ0izL/g+b
	yvG2tL+GLjcAynLAUClWvKhIjtkZmQyE6/p6iLOCS3PUI9r/OfBTwhMLvF2AdA==
X-Gm-Gg: AZFdTZdJQJAl41BtifZ/jzYjnGxl3pYwuRbhecwfaV0SX6zzyzaBYHU5bs801AFIO5c
	oUTovpOFc/EV4Lh4Ejo4gp7UwIvsmymjHCekyVWmF2y9hmhL43CRuUly/gp4syzjIecZIOcEH6t
	yHhZ81wli0NZMBtyfxHvPM9llR0MfubEGW1xPnxuzgXDdlxytBmVbi45oJsnRqc24uc9cbKvAbi
	YemsDV6FArO5O16zqmAx6+7OJgXZz/oMClcZ1FFb6dtFSaxiMbXNlKqfr99gcc7H6KP9xj872M9
	LFPr73/7Xz1hLYmS8xa+qnT1qMXstVd9/KSdw5JL2xEssqR7kvvtS/O6VNwEzhA9O2T2UkWRKi4
	srRsAdL0klqi5d3HK/CKb/6lcf1J1gfP33z8fjmGJJgpbvvVETTMq7n7KldyvgS153hYUObDPHD
	0IJbnMpnRZuRmHS3zafeu8ksWva1uf4g8DioZV7mqGdxyfgl8mgsQMdls3NntrXOArUkOFjUKD2
	eNhICN4ULIPOK4CCjXptDSLMyNa9ni6MK4wRKVYdywOVWcspRf0yb1sk+9C9lPVXsmfA1y/heRY
	qRbrVfofTDB1GYYEp3KdEy0FWdE9ofavrNcm/SRG/U/hGR12KUFyIUsvJjzzyDx5GNg8n6AGXOi
	K1v1wq17s4xF8lQm1y6AVrjuwrqlCTtc2ySrqwJEfc7LIajvZ9bSI3LypsxuIOatP2Mnp27bY/N
	RPOBQRjAdLjfoMMrPVmHjEegts9dIqfJsXKFUJ4cP9GMSQwjHi6l0=
X-Received: by 2002:a05:6402:540e:b0:6ba:9c67:8669 with SMTP id 4fb4d7f45d1cf-6bcc1356744mr1497363a12.9.1796398283668;
        Fri, 04 Dec 2026 07:31:23 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-5dff-fe31-007f-f85b.ipv6.o2.cz. [2a00:1028:8388:a84e:5dff:fe31:7f:f85b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm5839634f8f.23.2026.12.04.07.31.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:31:23 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 2/3] wifi: rtw89: share HE and EHT capabilities with P2P interfaces
Date: Fri,  4 Dec 2026 16:31:20 +0100
Message-ID: <20261204153121.55841-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204153121.55841-1-pepe.schlehofer@gmail.com>
References: <20261204153121.55841-1-pepe.schlehofer@gmail.com>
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

