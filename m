Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028514;
	b=Ky3eiaFh7U54i9CtxWP1Z5nN5QpTNGqrgEcHfIiDBgxgyv82vE69CL3SBoOK04QPwH21
	 x3f8eMld98WQel7A78iDTVVp/zntONFhNi6dOcMCrJCzD6YwXe1lFxe9KF/EGV8vPNF3x
	 ZIzjCTB0AXS0BPlc5L4l1mcgylcqEVXHPJEGg3fbYUBt+j2i/5Jbl855pruKiaNDh2oDU
	 IA2HJNlKJWGP+mK70w5gYKhqgoteyLYN5v87yPeWXt3dXgXmndLYPzsAHJrCgT6sp5a3e
	 kNAzVHJ8beRAaADzRw+jKRMMviet+AuCZxbooK3nVQTH9DHNYz1KP49VLQOrw1gUVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
	b=JwW70MwMsOa5FqSphqxWomda7TWRlhqvIshcov4lrd36a3XvI1xpJoLPhB1OVf8ePtPd
	 AXruj6Kjv0NRXIGFQiVnxkzdwQlJlSPGLA7tJzJ19UYDBCkFKmOOq8zDjKy/D6WsfkWok
	 dMeeKoV9S7TzzARrrADXt0Z5ezjLuqbteQHzNAtCbexmhI6tld5SByS4/c0VRoPvvbMLZ
	 JbB6adTvNEuDMT5xc25A/bmqiQOeXanQ25rKIzYXfdC70LzUWPISBayNi6jpzhIlmemZ5
	 j6JWl6wR7MCTBv4AOYpNWBbApfo/qJsqezXxKJqXGJuOiEtAsQjAvmOlPBqw5h5AscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KHEbyMEx;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B997560A382A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B997560A382A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KHEbyMEx
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2106847a12.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028512; x=1798633312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
        b=KHEbyMExciNIsE8ctKFiCQtGTfgkJxl8JMN4zVgmMosb90Gx5Nmipywe85E6s8a0aT
         cU5EzIk4MslaoWL0TIt9y6PC+xtYidJ3nL+Nbp788HmPu0gg4W4qPwJIeTx96MoJpstN
         O91PbuFBhwmcTTVzDrxfAktCghZ3l8zwrw1Gq7r/RJGBfhKnHgLzVyNUsHKToI0vlVQ+
         f1WRp+0HfnFGOE+bLTUfS5tMNfLBRgNYnIZm6hRGXYwC1PorB90kSdbbebTKL7igCDY3
         0dsDOPRoff/318lCBoyOeOiSb+h61WmfSG6jMSHM/WB4dkYxDQ7bLOtc5yCHqnbXSHth
         QllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028512; x=1798633312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzu6ffbw2Z8ivhAZZOAqJAIXf+jUq2yT6YkIkxS9ugI=;
        b=qtdTK7tQsHlXbUnsJp0QQP3z+84cKjjf8ePhqqGzKOiOKrTp1aBT7VHFOmqbsDAcQe
         XC0yJFqNCTrc3hXS2DhVewvtONTUpoguSuR8tSRiEmJPgCzm2NzLrbg7YMKNp+DHCtIi
         VWFaFUMy3SwcuW6y4DvDRjoivXSccGR5IWsYTV7fnLJB9K1dWN4Iy0nmk2qqLolSYBA6
         7smXmIp2BeT2vpE4PXsBAivtBUV96Q+wFBhReRKnCOS1J1css4rZg/2gFefuagKeKJWk
         TapLE0glZ2q2cRG7QPaFS11NrCH2CerpchnFkoUElQXYrd8u1JeC+msmLh0yFWo5xwcg
         476w==
X-Gm-Message-State: AB4q+uG+PMU6BZc0M67eNwrvl0xPW6T1Ajp0ZsUKeaO9uhiPkYp2M6Cf
	zs9fXy9QW+G4WRDt5kjXTYeQks7n2jWWnmO+go4VPvx0uAr5I9qs8rOuJjlXddaEPw==
X-Gm-Gg: AZFdTZcUS82OLCBU3M09HzptNcnZABYq7Kq3DQ8a6wlWfSv4eyq364W43Z4m733XCFR
	SKJsSOZ0B67XuuqHGD2MdkiDRcZaPdx+59+ZkaRYyv+52rmL3VS5WScKMtBvPPM8rqtWyX6BUxs
	8vEKM/PeyCOa4YIfToaQCM/qxW/Tin7SJPlfA45oLTXvJaL1Q6Gd2dv6es4TjRNDzkPubjzUjyS
	EawMZvijnJvCFo94UOnPFB5CVSLbD6fBDEALQHvDuQPLjbh+u779NMIB+qQYTX/tPu2drQtUjma
	27/1WAtk9mKt9sBH2xoFMbcOzfF9v0+xSvCFwkG5PMlIyqqo1JwSppvyzNFezdz4gSuDPyTgccI
	3fwEWtoYip1fbnF6oSIDnNYSGnGUAwU0MDp6Et+oPJq82ZH2AwBBDIYgXs5enw1YqiF/rEVnexa
	K4MzjZy+w+jgkFNwGtI2SbiLnydYilFVc32Cw3VfidQ7r11nsY6bsYB5WGjm/WjB+HkpFOWFEF8
	QU8LH2XsAktX9Txgfy/e1A2fCK5NQ8xPkHMvXAeJ9N+bF+4xhaGllfeE03ewYrEso8ODNHw3p0/
	3SnFehaMmJRTwDQDzCtT71wzcR+iM6uCeWg7qbtk2hWR+SQvXeP3zrc4b/ATcxNn+c+McI0OwWD
	THSxnnU2VRlnRVIZOexaFITZx6mZWvwN0Ernyi33eY8kjXr5H9hcjPdgrZlTio16GYODPwIPw93
	2kVHfCg4GXOM5lekhIhf9GDhBcvrPMNFqfNN+V8w3gvcdTD3v8pd68OpM8N/8NTU9oOSwJhmjNC
	L+4xOX8x6Xlp+pwzADrKqPaLh7yWjtbh4L3Ut4D3d9tLmawNQvlorWSkQ7lLhfF8bXP/ZAj9uBK
	noiIBUJOKpCRJkmp+CtFjV2XvtSy6rKcoE9bQ08MHY2g830LZNdtEcWF
X-Received: by 2002:a05:6402:1d48:b0:6bb:6a9:b1b7 with SMTP id 4fb4d7f45d1cf-6d2fce4b3camr3433043a12.6.1798028512147;
        Wed, 23 Dec 2026 04:21:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 6/6] wifi: ath11k: do not advertise broadcast TWT in AP mode
Date: Wed, 23 Dec 2026 13:21:38 +0100
Message-ID: <8ecbd69728f65feb928fc2434392d2edaddc740d.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

The firmware sets Broadcast TWT Support in the HE MAC capabilities, and
ath11k copies it into the capabilities of the AP interface. hostapd puts
them into beacons and association responses, so stations are told that
they can join broadcast TWT schedules.

ath11k never enables broadcast TWT in the TWT enable command, and it has
no code to announce a schedule. On IPQ8074, the firmware also refuses a
broadcast dialog when the command enables it. Clear the bit for AP
interfaces, as ath12k does since commit cfe8af4b5626 ("wifi: ath12k:
Disable broadcast TWT feature in HE MAC capabilities"). Individual TWT
is not affected.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 9f056ed8ee01 ("ath11k: add HE support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index f254b9b3086cf..30ba5f7130425 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6009,6 +6009,8 @@ static int ath11k_mac_copy_he_cap(struct ath11k *ar,
 
 		switch (i) {
 		case NL80211_IFTYPE_AP:
+			he_cap_elem->mac_cap_info[2] &=
+				~IEEE80211_HE_MAC_CAP2_BCAST_TWT;
 			he_cap_elem->phy_cap_info[3] &=
 				~IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_MASK;
 			he_cap_elem->phy_cap_info[9] |=
-- 
2.53.0

