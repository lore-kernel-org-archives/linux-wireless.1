Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618082;
	b=T9thJGAKCLtFuboteiPpg+n+jlhtdCBCDCkpH80cJVrsQrQEer3pkPrMtHpWTPv0gTN/
	 2U3Xg1TWeEePJAiQ3HA/AkSGNrXTMFpufARUtnC+HAi1QKaXQjaiKzY1d1Jpw5SSW4qm8
	 0QEkxvU3NuBcIwBbyCBc4y7R7ANJpLwlkqeENQ/nsbzMa5b6GNwpk1dziFgyP99CkuQxT
	 WoMEqSFXsDxHaYS+JTPlDNAteBf+lcRbgGNFagZL60Bna6kCOCXOZnjOXwwsE22ANHHpL
	 aYt8Arv1iW9lOoM1H7kEW38nzbAgK/erN6dkq3YXnTHYHFznryf3gnFy7EfcvtAX8Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I84gSYaalPYsjur2BRFZEDzUsnHAuDKIC5veq+BKDWg=;
	b=BxR0UQM/uroUeDXFG0iJGo4FEqitsckaLGoskBmuPdkhnpdwuKGZl8qzZvTUSEjxAc5Z
	 7mATx7CA4vKZ1ghrcJch/DxFhgIMk9Db5cjNyZ/yVolvFRhF/6w4GbmHd7RT/Kwj2NPg2
	 AQ994jy8w9/x6qHG51S+nzTejt/Wn3vvqGDRZupfM4CNrbN/IX2CpCQNDf/g5dyzeR1Ux
	 LYKCpLQim64zIVNyhyw6yzMn2kG/0AZ0wevpvppZ76tSGDhI84FI4n5imwg9zuzUnPe8g
	 dUAjY508Tso7Nv6pJP4gaIj7ofmgQefjfr8G+yrN7GbGAdSQoV55Vo17hrVqdFA4HHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gkylp8jV;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AB2606A684
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 04:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AB2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gkylp8jV
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso348800b3a.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 20:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796618081; x=1797222881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I84gSYaalPYsjur2BRFZEDzUsnHAuDKIC5veq+BKDWg=;
        b=Gkylp8jVjXlo7Ex+74QHseorZfNeY/nndh7DBv4ON9ULpMIsrRP4CraPl6XzFR6cPW
         w2B5D7OBCl7EryxcO3aUtwb+G/7BJrbAZ8FKkNGCHKr4/HdAMkLtTvuwxXvQXSbQl1l8
         Mj4KCruQjlbBNdBMzo2HDRzjpII0rqy1P7F8agwX8nucIJ9wSbx4PW0h5cXtxIT9XwBO
         IcFix1jV4+vF/0N9U/sf1fwUjQrKzdqy1CujKmyt0L4bOPso9RAO9YmhfPW7WqONm5vJ
         RrgXZnUIOnpaG+FN8+Rqn+vT+Mlg3PIAdAgNlm/ATqGHEQNM+tNw5hMQOzv4AyVfv7EW
         EhXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618081; x=1797222881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I84gSYaalPYsjur2BRFZEDzUsnHAuDKIC5veq+BKDWg=;
        b=Ffbv42KiiKSXvnhKIyKTssQYeAWDPkcYupQ3XeitONtXCpuolrpKxu0IR/Ro7O6t5/
         5Wu9hu56WRO2pf5yc0c61xWAguQ/J0oP8W5oM0CADk7GxYqUgAVHh3Xi2bTwbCVNVH2W
         YdL/5Bde16RwEUCkxMLhm9Hn/sPEmliue3WgMLy3kIX64EypoLxIJRvN32NEl2G3VLQB
         abyOt0BfrfkZT28Zxe4NkxZHfyvUtKwkabBBV9/ULXKqF3s0xxDZZwbXloh0lHWpUokA
         jSwaZH7DRY9LOL8qvD47ZsfcsyAZAJEfCV8FxRnu+j8KdDSjiiPFTomEYQU/+FB504V8
         DG3g==
X-Forwarded-Encrypted: i=1; AL+hErHKkLIKh06HHa1ioEYcnU95fPHnTXg9qOTceG3rNiojVYmN7WGj3V5T/tRvajBvJuzYZs6Xlo7TiikrwoNZaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYLzqvffiQb0BKxjcG3rsXkYe0xMjvr9RydWWGXAGMjQ3bcGq2
	5CCiEF5QP+zRru5lQDAPs7sYDQ1AbjhsAjXi9+HdzqWLTJ+kqYpq9ZqS
X-Gm-Gg: AZFdTZcK4U6C3OPzsrLU8//Q8Ud1Fu+uhSk/Ydzm1Cp34FmEVi2nr+hD2biw4W68B66
	uOx42Wj5JbJNwgZsAm5IUflK/uGhpEboWB11nmqD/DSp/0Sg/JbBf0661GakFkHWtFCE6KfRMND
	clgfXYSCXAx0D7LjLAvqn8Fm2uLiMqu37sZZ5kmsqW/AoFU/MWBWFXcSo3TGjs1Wp3D4JneO+lT
	Pf5QccDFChJRWGDflWvinGYuIeL/0xsxvFidVf42aI6Xa+8zSNjYwKERIs5tqmqtW8x550hJ9cw
	3e82fMrh7NyT9ULH/XF3fDzkRyRyVYCOeLEyuv2txEVq9RlBFh0Lj5GHXg2XJ5xdacC4WRRXIFi
	s8RMAXERrUU9h/PC7NgSdQByUQs7Zd3pzEznqjroPDVgowqcq4Cr8DN7WheVzGTgO6ztKbB8z/U
	k9YemCSflx9EDDJxANiV5DaXvmGgZP+vAU+uk8+SVBswGrlj5J9EHAEPGQoMpz/JFshynt2sBmk
	68s7eGn16u/Xnvk0ff/32vKCYTn+I+accqobT4kgwemXqbQkK+57Na5RLuaOkR/mCGh63DsikZy
	UVU40X38ld4vatee612vcRQ1uvW1twcJ2xpsYv+j9DFFY9BWuT/Uy6fDpOOzvvtDphMblqiw+8C
	Bvq8CGrKqq+4QUR94oD5PEQ==
X-Received: by 2002:a17:90b:554e:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3b5e0697a1bmr7992089a91.39.1796618081325;
        Sun, 06 Dec 2026 20:34:41 -0800 (PST)
Received: from acemagic-m1 ([2401:7400:c804:b668:ce01:b5a4:a3b5:5241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm20294227a91.17.2026.12.06.20.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:34:40 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: pkshih@realtek.com
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtl8xxxu: Advertise RX STBC
Date: Mon,  7 Dec 2026 12:33:11 +0800
Message-ID: <20261207043311.618844-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The vendor drivers support RX STBC for all the chips.

Add support for RX STBC for rtl8xxxu.

Tested on RTL8188FU

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index f923983bd44f..988df39ebb4d 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -8108,7 +8108,8 @@ static int rtl8xxxu_probe(struct usb_interface *interface,
 	sband->ht_cap.ht_supported = true;
 	sband->ht_cap.ampdu_factor = IEEE80211_HT_MAX_AMPDU_64K;
 	sband->ht_cap.ampdu_density = IEEE80211_HT_MPDU_DENSITY_16;
-	sband->ht_cap.cap = IEEE80211_HT_CAP_SGI_20;
+	sband->ht_cap.cap = IEEE80211_HT_CAP_SGI_20 |
+			    (1 << IEEE80211_HT_CAP_RX_STBC_SHIFT);
 
 	if (priv->hw_feature.max_bw >= 40) {
 		sband->ht_cap.cap |= IEEE80211_HT_CAP_SGI_40;

base-commit: 38484734f73b27cf991170262ca447c6feed27fd
-- 
2.53.0

