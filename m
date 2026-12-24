Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076325;
	b=KtN0DLp6ArkGLkJeoIAcGJoJirlyMLANI/6AXTwrv6xmluinjy1Hfr+AIGQU1By04j3V
	 dSaYmf5rkhgaTLO+xq5iR5udCQbB2CcPINHS1a1ePtSpAsIgul9HO7rIef7eodanmQ1C5
	 QR8ev+Sb0rloC9mR4LpNVp4SaDREs0d6Md/2Kdar5KZGSFj4vvPta6zcSYAH0VoreG1Hk
	 Ua6ZTWCDg6N3XFiQX2oAJZgr6BTYa4uUY9x6qbcnAtldlsqxRf6Un/Eab3AxUjxeT1aQp
	 fH8Fhxd5pXWq21z05MHay5SSI1mw4VpyGLHt5EGaCiIiuX08ytyLwLFcWFjRFU6tJqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/k22/fZGMaZbI2t6zdJra1Ejy9UaVXCZU1K32fuojEA=;
	b=x1/zRzXW2XPTUl+7CM2WerXCbf1TKyXuJJlyfOShrxYAgfK/l38yMTQzDhsHWqbuqYWp
	 dAu69nMyKjFoOv0TggVx74jLo/0ef6XzHpysK8eBcNBQQTQCpzMGlsxYpbEXm+kgYuaTP
	 7ENANwGcHizgiPPE1l1edTqNgcVx1FCYf3EhejwpE1zRIIPQI8555sDBn9XWPWbXUUfzp
	 jzJN4oWwLRrIEpAv1pH9rvukYqAo2etgT8DinDxCafhDFkWhTi3eanAeekLl0yS7quOry
	 H2H93ry2QD5NVTm3rqyg0eei0Dfc4wdwVVQGPnFBJ6I5mJOKArXWwbedC/rOuFn8VHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmSFXCIF;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0EF606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 01:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmSFXCIF
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so22361295e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 17:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076323; x=1798681123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/k22/fZGMaZbI2t6zdJra1Ejy9UaVXCZU1K32fuojEA=;
        b=cmSFXCIFJVHNbui53n+NCBf6yApMZdPtYhziZE+WxuRIoghc7N3BKgG2J7vvUatEEh
         jj941ryjYPp+HnZmcH9JLLKrJOgclpvsEZresFVQPxK4A+r33EzVSDNpsBGewEYAj4FZ
         QkrzjmQCxiFo5snCupUOPnGZvXc+YDNwGc7oDrHuPz2jT0nqayasGjlG+gPOblt53kBQ
         vQwayM8lwHFWHtn9CH6sFuumGe1v5/YpLy89+q9CBSs/vnoP2O/7q8FCzoJp4OMvnO58
         Gdx+lOb/ZR9c9JrYba9fhlShjIx2lHMw+UviSYnsiTjvtQAMYNQFF0aq4qTOhGKJEPdx
         lGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076323; x=1798681123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/k22/fZGMaZbI2t6zdJra1Ejy9UaVXCZU1K32fuojEA=;
        b=COwjfVRZ1dBqQu7kxSpqzluPanqBwM7UthiYRK/lUji7RUU11kxUqcoOJNfwh4b7Dd
         8d3JxHW58JH3f6Pg2CtFBZLbvDIuAkLOs0Lct35Tekmd8uZtmsa1kEFlq1a37nWq8yU4
         7qnqi6Ev5ftlGNgM8HBeVX3prBubG5bPkXooySbE9e7PTlfW7A4LsT223uTbtzjOHOPS
         ekFaYNREydI0YjEkbvXB++zuVXas1Q41YxIlIEMBnORPHuu9VTJm6Ofp6w7lCXBgFcQG
         0eZOj38E8Xxh48DAQP9UvNz4iBHRzvx8Dro0Xmp9ScEpdxShO0U+nm4Dk7/f0jxL2les
         wJIA==
X-Forwarded-Encrypted: i=1; AL+hErFX/Bf7sgNTF5WqGWrlYJJ4KvHCRfnFnJPMF/3g0WhPFFSAK9Udlp4dm5e9GJuZX0bbKKQtDDmaP7h0FUMuiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEh0Jg8IaK1ntziPZP5wQSsOAHADNFYNAvDmxWxP9Q3iNxox/ja
	ZPYWtgZ+KDr+tl+8Ia8cz8labmyJoH934cdeNR2O97txNEjagqlFry4=
X-Gm-Gg: AZFdTZdtOM2dtNLXYWB7SwwghBDTOr1HfILqletSFB7LOhvc1RQIB8sbW/lxGtxDR8Z
	vDhRzHGMFXx7bVNNz8jgQJ224wm5aMqkRV2EeWX1oSp4cwZAwWX6jiMFWcGoRkZdnQSVgKvQNNJ
	HmsIPNIBVOWTkgEpA9XaCAuWnfSQKCA7u3ditPi4FVyWIpyzMLsYtfP1C2tfVWOqkWPtlweK/PR
	3MPdkOGOeBb9QgfdttVI4MSd0/aupxCOjd65HTmGqCio76Bbb8IPeU1onlmGq8yCN5ct0k0bg0L
	pCeqikAanuxeyqT1TkzCcubvYcozlp8Z1bXJE1pYbWcXtkcvPR+7JOpaL0Kq3wmpz0VNNy39AT3
	wcv89FTuJ3wpgdXOFUmPX8YddtSuCI/qrxWZvTgM6g4FrnQUU6Ov+6zuLR5J78AM+7wjCiDX1rX
	Q29Ygv+wQfrMnRuKmaQyqmCenNS3B6gGxo6tnM8v/27SVWjbBTXI/gAgiBHbHl/xoVbtDTfU/5C
	7v5UKoMvnK4z0oLfnZs8/MZOe4iHoimfZGpxqwrAyZ6/w0rNtvdxpgKyX/vjJaUYCVScCQPtooL
	IJuUePEp9+CzfPGn6y+k3BGa+y3HrSp2+Ri7
X-Received: by 2002:a05:600c:3b1b:b0:4bd:d4b0:d9bd with SMTP id 5b1f17b1804b1-4bdd4b0d9fcmr104576995e9.22.1798076323029;
        Wed, 23 Dec 2026 17:38:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm150025245e9.3.2026.12.23.17.38.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:38:42 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Chaoming_Li <chaoming_li@realsil.com.cn>,
	"John W . Linville" <linville@tuxdriver.com>,
	Larry Finger <Larry.Finger@lwfinger.net>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 wireless] wifi: rtlwifi: tighten IE parsing loop bounds in rtl_find_ie and rtl_find_221_ie
Date: Thu, 24 Dec 2026 01:38:34 +0000
Message-ID: <20261224013834.2535682-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260904084940.3885379-1-tristmd@gmail.com>
References: <20260904084940.3885379-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

rtl_find_ie() and rtl_find_221_ie() iterate over information elements
in beacon frames using a loop condition of while (pos < end).  When
only one byte remains (pos == end - 1), the loop body accesses pos[1]
which reads one byte beyond the validated buffer boundary.

In rtl_find_221_ie(), when the last byte happens to be 0xDD (221), the
code passes out-of-bounds data to rtl_chk_vendor_ouisub() before the
bounds check can prevent the access.

Tighten the loop condition to while (pos + 2 <= end) to ensure that at
least the IE id and length bytes are within bounds before any access.
Additionally, in rtl_find_221_ie(), move the full IE bounds check before
the vendor-specific processing and require length >= 3 for the OUI used
by rtl_chk_vendor_ouisub().

Fixes: acd48572c396 ("rtlwifi: Change base routines for addition of rtl8192se and rtl8192de")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
  - Add comment explaining >= 3 check (OUI length) per Ping-Ke Shih
 drivers/net/wireless/realtek/rtlwifi/base.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/base.c b/drivers/net/wireless/realtek/rtlwifi/base.c
index b6dcdd03535ac..7374523c35127 100644
--- a/drivers/net/wireless/realtek/rtlwifi/base.c
+++ b/drivers/net/wireless/realtek/rtlwifi/base.c
@@ -2373,7 +2373,7 @@ u8 *rtl_find_ie(u8 *data, unsigned int len, u8 ie)
 
 	pos = (u8 *)mgmt->u.beacon.variable;
 	end = data + len;
-	while (pos < end) {
+	while (pos + 2 <= end) {
 		if (pos + 2 + pos[1] > end)
 			return NULL;
 
@@ -2597,17 +2597,18 @@ static bool rtl_find_221_ie(struct ieee80211_hw *hw, u8 *data,
 
 	pos = (u8 *)mgmt->u.beacon.variable;
 	end = data + len;
-	while (pos < end) {
-		if (pos[0] == 221) {
+	while (pos + 2 <= end) {
+		if (pos + 2 + pos[1] > end)
+			return false;
+
+		/* length >= 3 for the OUI used by rtl_chk_vendor_ouisub() */
+		if (pos[0] == 221 && pos[1] >= 3) {
 			vendor_ie.length = pos[1];
 			vendor_ie.octet = &pos[2];
 			if (rtl_chk_vendor_ouisub(hw, vendor_ie))
 				return true;
 		}
 
-		if (pos + 2 + pos[1] > end)
-			return false;
-
 		pos += 2 + pos[1];
 	}
 	return false;
-- 
2.47.3

