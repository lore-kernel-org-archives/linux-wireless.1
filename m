Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205540;
	b=szphTVyU2P/UPTMsSaXCQeHVyAhSwZYC73htHeplcMgJngb0Ue37btXWRmCBBwIcM3hA
	 b2LXYO6a6Gu27E2JXXJREW+NqUGKW040gUkag17TRpyYvDCdja17ISmOaMqUicLPGBb+6
	 Euh3jEv8lQd4QLMkxdcXLTG2oCh0Dr5/5ehSaC9XHVxovBbQukhnRqnGjsNB+7eeyH9zH
	 Z4V+KjFtKemjE+Gm9DhLfvQqsE2VqrgzhUOXqD9fghzWgXs3ern8Mqsela9wQQO4NAPWj
	 fqw3bAdoYY20P5XSFn0Py27qNup2vbToKzvmywdKijPj19HYnJqwRlSK++4oWASVtnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m9JwmIxp7EwB9zHnSCCo+h8iRVJmqjBpwmM8K8qXC9U=;
	b=fXUpcad6ZfQdL15kE+jMdnCbD5nrh5b7iVMgSrRVhIq/ebXmiZhMc5Ge6N6ZFlutj7f5
	 IzYSDTJ+X+qWqLv41/RTsJpHENJrHTZkRu5IOYFzrsoMz0PfNecxElvSBWs3GBE5PVQ3I
	 2RT9PWgnVkqA6EiAKPNgibVBOS1BXa3neCRKsFoPu0Sgpkf0FL2IzL1M+U5/O4Gq2q2iP
	 9lp6rPQ9Bugx6cz9txXQN/tEonmeuExZZQZ32VnDKidFnAZEtHjaddsYoqwA9s0hE8KYH
	 4WfaIWkbr5QoroGVbsqeyU6aJkGII1nOscWho19hz0AYrS2JzWbCkf89GhdMADlMcbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAZkOoZf;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F132E606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F132E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAZkOoZf
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so19809144c88.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205539; x=1796810339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9JwmIxp7EwB9zHnSCCo+h8iRVJmqjBpwmM8K8qXC9U=;
        b=HAZkOoZf+3CVFgzu9uX0g0MA1F3Ze1Nhc4TKn8RIVEZeRxu6wBYplVbuVYxyhlJaZ4
         2VcyAa689pEO5OPAy0yDULFVL6CRIqj+RD4eM35VKC6fRQXebYRPuo+MopkgWH8S2Snt
         VAfqPMNyTiAjoy2w0KIatCfRddNxOBP+/dws0QQRRf+tE2S0V6FKPd0DOWLThiVbEBAH
         +Qqo9kS1XCdDH4xtwx7LIznmsRIk1RA/SqBm4qe7ArXJerkA70w0VwYEVvFdEiDyJxkH
         jQdCyGadyfack82dCkUinvOveb3u9lD4hw4CFN8FL+29bX6JfJB/dSk7LGJUHGiGu8LK
         +G2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205539; x=1796810339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m9JwmIxp7EwB9zHnSCCo+h8iRVJmqjBpwmM8K8qXC9U=;
        b=HpueXAe77ILSfnlo08XoAQa1nf9TmgUTe43jXEkAJMh2cPVVNiLCVdcKW/NzyYJ8/z
         Pmd9TMPehOfFl86MYS/M6RNtsWL0plfkc7fxTx5neMfn/dtKVr2vFgLMShCUJkmkvOW2
         yQ2sI7eSHcy6lMK36js34OuNpO8HhXHPTV4bUw0OCHrUpCymmkc/EZoRjfe2s+mmw8bu
         tFFDxfwUhhRSpD30JNZognMY8N/yf9tThA2CikB+n9MWocp7ufUVW4yMDTSqgE/0/7pJ
         97WenAlIJ/Wnq/ZwaS1e5leumG7iDsSYwSFdJ3W1BdoyH2konRKFXjs0F4m86H9qdOUx
         RKRQ==
X-Gm-Message-State: APuU4Z+ttkR5mb5nZuC6I4rvSOg7axUw0x/nrZ3v/ACMNzkv8jXIbeX2
	htPgSlNhpSF3rk92QrN0rBlNB3nEs2npwcw3XIeLeyqgP4gGyuLhTf8D
X-Gm-Gg: AZFdTZewmn+9g4HLSCS2wfL79PKqwPCMAsGOquNkbwv6cel/yy2zz0t1mPFVQBOHEbJ
	biuzpqNGuEogUiSZO6EegVDDhDTbXXbuR6NTpp7aanyRsHqZeWR2FGNVRsjxGRddoo6nrHjk4Ut
	3XvdUD0p8vkR5QXTnaahzvT0i0GsjzZipOltJNa/nSz9ZB5mTrwd1G+A2zVBFsvFixgU0bt+20H
	J6XvpgHPVUpgs9dIIrG4D45IzYl5rl6YCfPGsM0wP4m3xYaM1V0NB4avKUYWWMWGekp4kwSwva9
	Ckzri7amqabAppX0hxe2G/kavuqayVNjk+fH9RF2FJLct84fo3G52zVaHJa445IsYubNXJFbHr/
	DNi3Gbj3KPR8Zx0bKC/9+XVUFwH+1Sucx5KkKD5Yc0Gi7cVBIexPx9BlTrrPzT98ZmtTlTaCDxL
	Un0VcgWfK4lB/a0b3Z96UYO5KmLb5hrK6frCxfeemTZRz9aczuT5nzh8C2KwGU3WGfkJPjAPw6K
	p/1Jd6APopcWCb9+42OI9EBPwyWHzlKGZpxYURmfipmEARujv1+3F9XVhRCrYCE9gSGhQ1qNL9O
	3ZfYlYf7gDoROWG1Ub/wdyrIqzDV5Da8Dja8DJjAvBfGhZ1GSu4C8aAtwRUFNFXuiTNafd7zM3f
	vUqgFr6VipdN0Uza+AL2CRnQJ426X5PsiqRKoczurGbyj1+WX
X-Received: by 2002:a05:7301:dd8b:b0:372:32a1:b384 with SMTP id 5a478bee46e88-38571510675mr42416870eec.33.1796205538957;
        Wed, 02 Dec 2026 01:58:58 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:5050:6cee:f7d0:2faf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm106006673eec.20.2026.12.02.01.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:58:58 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v6 3/7] wifi: rtw88: correctly expose beamformee capabilities
Date: Wed,  2 Dec 2026 17:58:26 +0800
Message-ID: <20261202095833.1645785-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202095833.1645785-1-hjf3108@gmail.com>
References: <20261202095833.1645785-1-hjf3108@gmail.com>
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

