Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232329;
	b=iyjYUHcRRqNaIRrI/IRy2IOV+XdFkfm9o5yW+yrBEhGaozzHk7d0W3hlO8BoODjxf/i5
	 1h7j5tB7yMZldjpGt/6xXdYY+QCi/SsRRIvBPDiIUnJKc3bbiI/P9/l98MsZSP1q0Bb4r
	 Ft3/Otd0fRgSUpWhmgrO+C+/7lE0vfZo+oot3gkkJc3gPYUlpuwrDoIGOj9tp/PnlG8eo
	 hR8JmtGbIvaH9/QdSh1MsOGv/QcfOH5sTs9ih+Bmu/8ekOITlkbDffsl+8JbEMcGlSPlR
	 oO5PZl2pNgftpIeFhUcbjXlfmh00zkUqYFfn0ix86PPAq2xTyshDCsl4O6ka7zWEWCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0MdLgm9fXU152SlfHh3hdf8/ShevilOHoNx42q8iMss=;
	b=0xANDFK2dz2FCJAGYR0snorW2/8ene8naa0QKEabnwHLo9nE5zCLuriU7eS1S8oW6uxw
	 LLLuHyua7T47L6DlinIhgB5yOlOC3V4+Rq22O97iwa9e7GAjDDy74tUE+DIenKA/rDvYc
	 PJj7K0+hFV0fxW/bIl1Ebc/pxB78yFyl8xGrZylVZJfi6LpPzGIUl3xBID0q+K8PCYgPJ
	 MIi8+Mbi3qZRRrqui85oGQ/RmjEHTNyUVK7YZ6W/2iuJJPiu2YFkNUezUktDN3ZgtVh/2
	 eLgfjU+pauwCt1TdpGT8qR51ow3lB3lF9CoIdJkOURbfv2qlXvqi/A6aUuPTfoXlU3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmwx3QvT;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE55606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 17:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE55606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmwx3QvT
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f041f88577so72722085ad.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232328; x=1796837128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0MdLgm9fXU152SlfHh3hdf8/ShevilOHoNx42q8iMss=;
        b=Qmwx3QvT3gvp70b8NlnTw9wfrmThbmaqMaKI4qA9YXJUm6kHRgVxzvJw9SRIyMivWL
         hR9mU6WJYnKBhlh+aZUgboC6RyTmf71rkn9iV4lNkUP1s7vXrHlEwPGndffCJl2BjPul
         nH6ErW0Y1U8IbVEWS/TcTiH9/PiSE+sYTqSLKjJLRbvmzYIepzoV3OQz7BV/6DIbCLrH
         ag93uCs1oOc1ku7gwqeyKU5MdOgEVZf1znyal9h58S4O1D6LD4dPlfAteHad3ehF282W
         eyQOwqqkBozEFatdWiolMRuoylAvfg21IbO95CKYR10fG7vUb6APB8tt+ZKMElhB06Oj
         AOtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232328; x=1796837128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0MdLgm9fXU152SlfHh3hdf8/ShevilOHoNx42q8iMss=;
        b=SiaTTCpK6GriMZ00aJIpfXv0LZY0Ge8FRhLoEM7OI5uVonwK80oE4MNX976l+ryYpH
         lEcEj5vcmUrzs57kEso4I2HNvCoqAgfXOwVsotUYegpf0G1d9vfisjzRcqBlQ6XJTSkx
         AMQDsAVVpzhwmKrPeb/uhAAGl9yKpKcl+NklBGAj4Oa/Txaj6gyZJWV8KkP2tH8zuMwv
         Yn5iVPsA1ES6DfVDN85prqxwfEByQBwEM+2HHViFGsGG7fn85zUQ+GYNESypV6UyZyRZ
         QzwHPlHh5hiTyeL37gm34bHWhF3LmLS34ngEEPQ0sCoPPAWe1AixhX77loKE4EcVyuUH
         m+7w==
X-Gm-Message-State: APuU4Z+4+9yGk8z+1JxBgVY/6YPJKIGs0Uk7mpZuVjVGldHEoyazde9M
	t/yTwd1hWzdhqRNHSEnl0rnILx07phvTiZI7gYJQ6nPOfEVf2rmqeBpX
X-Gm-Gg: AZFdTZef6dGHdNwc9F4vblq79KTX27RiuBfJYIgJtS4UsPKgQ+1NeEwEtlfqn7npvf5
	i0anCdU7mi/QDVAXsUb8dRneezWaJ0YjJ2a0IZutlTnOdSVH62HsPD3rIbSTOJ107pmkpArqRhN
	IFhuFmRh7MDPFhrqaeFbHoHgNS3azGajUJodJLifm5lqsyay2nEJtup8fkyS4Yzef1C91RCM+l9
	S+1gq2ZOxO/jox2/nFVQhiHyez1shs1A1R+PTO2AyHQt+mwAjtFpmaVR2ofy7nHQ4CtYdy+4yMX
	gpJl8eKZJJ5i1Sojw9XaMTt7nQyP7tRfBKJM+0R7LD3IRJlotgSNmQBZJi/uGdh+gdX/QbHeNwZ
	0351eBEwA9JYUcOOtZfvN12amvCT888FJqZ0XIbrlYK08+uGwshkOFSD68uGq0LhKnWbE2pw239
	qfHsH8vC8KAAzeekfSpA8d/4xyAafjAR5P8WrtCManUipM7GJZJXcHeKrkjvl692nFh1cNNljRC
	Rzr1nckhDH17heuqA1/b3ep9PDsFpoqVRVaacxzgBiHB1nAgDMJwqlxIP+LdWbUsu9cRtPnV15A
	dh8wWYMXk0rr7SKii2j2/CvVxoNV4gorZuyg+zYGbA9ttSWFIClHSIaxT7ozBTkPC4I6RDDgxEM
	zG+mBspgMgGj5FHXKrN2iGwU=
X-Received: by 2002:a17:903:b0e:b0:2ef:ced4:35e8 with SMTP id d9443c01a7336-2f03f1e0d60mr406040625ad.52.1796232328374;
        Wed, 02 Dec 2026 09:25:28 -0800 (PST)
Received: from acemagic-m1 ([2401:7400:c804:b668:2cb0:9e6f:8e7d:c2f1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm153199695ad.45.2026.12.02.09.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:25:28 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v7 3/7] wifi: rtw88: correctly expose beamformee capabilities
Date: Thu,  3 Dec 2026 01:24:55 +0800
Message-ID: <20261202172503.1699801-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202172503.1699801-1-hjf3108@gmail.com>
References: <20261202172503.1699801-1-hjf3108@gmail.com>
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

Both SU and MU beamformee flags were set on every VHT chip,
regardless of the chip limits bfer_su_max_num and bfer_mu_max_num.
This is wrong when the chip does not support SU or MU beamformee.

rtw_bf_assoc() also checks these flags. With an AP that is a MU
beamformer, the MU flag makes it take the MU branch and return at
bfer_mu_max_num, so a chip without MU support is never set up as a
SU beamformee either.

Make MU and SU capability flags each depend on the chip declared
maximum instead of setting both flags together.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw88/main.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e4d975c2ad..d6df7ede3e 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1614,6 +1614,7 @@ static void rtw_init_ht_cap(struct rtw_dev *rtwdev,
 static void rtw_init_vht_cap(struct rtw_dev *rtwdev,
 			     struct ieee80211_sta_vht_cap *vht_cap)
 {
+	const struct rtw_chip_info *chip = rtwdev->chip;
 	struct rtw_efuse *efuse = &rtwdev->efuse;
 	u16 mcs_map = 0;
 	__le16 highest;
@@ -1632,10 +1633,13 @@ static void rtw_init_vht_cap(struct rtw_dev *rtwdev,
 		       0;
 	if (rtwdev->hal.rf_path_num > 1)
 		vht_cap->cap |= IEEE80211_VHT_CAP_TXSTBC;
-	vht_cap->cap |= IEEE80211_VHT_CAP_MU_BEAMFORMEE_CAPABLE |
-			IEEE80211_VHT_CAP_SU_BEAMFORMEE_CAPABLE;
-	vht_cap->cap |= (rtwdev->hal.bfee_sts_cap <<
-			IEEE80211_VHT_CAP_BEAMFORMEE_STS_SHIFT);
+	if (chip->bfer_su_max_num) {
+		vht_cap->cap |= IEEE80211_VHT_CAP_SU_BEAMFORMEE_CAPABLE;
+		vht_cap->cap |= rtwdev->hal.bfee_sts_cap <<
+				IEEE80211_VHT_CAP_BEAMFORMEE_STS_SHIFT;
+	}
+	if (chip->bfer_mu_max_num)
+		vht_cap->cap |= IEEE80211_VHT_CAP_MU_BEAMFORMEE_CAPABLE;
 
 	if (rtw_chip_has_rx_ldpc(rtwdev))
 		vht_cap->cap |= IEEE80211_VHT_CAP_RXLDPC;
-- 
2.53.0

