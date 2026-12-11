Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953861;
	b=MkuFf6oqJ6RxBIAKyOsmgGNew+r3v7yN3bVb+vqbVJmZNxh0zWvYbKmwMbfYAL+Vg5Cl
	 JVYE/18CcMTOiT9xBlRxEivsod6R38dHOl2LbwMkfxEMZJl2242RNgRLOvtiQxjmV1Nen
	 cShM2FV5XVABOndPRF0LYva26G73spiywcQdhbTbDqM9XqUWS4YTyZEG1wszvDrbB8QOu
	 AN4iRSiyckxDMimPdjbb3/ADykvvAO3Lb5xW0h9PdF8Ku2E0M03h6S2vFhtZOPNcJSJLj
	 eM3Ps29vNZjANRKfE/uwxazM3qs8Wk5NOtObn2SUw3ri76KuPAqXxTUedocHiOBFfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I3jVpatBxZo2APhdKibPJRmlQMDsgaxP4oVIVMVMNas=;
	b=AqYWsvs2ttOVWen2fBihbiMJ15pc/vxogewH+F8XQs4/ul1Uj7j/TWYYsfnQ6atueMZ8
	 9tHw8TChqu1cjCOZyo4F2/gNyz/pHSDpk7xWacn/A/j5ZCirb2rTbiObCQFkyMvLRz542
	 XkpDcJNRrQN4yD020aOcm5dynJz+2a8f2QWL50ES82PsRhgRuaOb8p2ykPtlsF3AHmzTP
	 qFgxVw95BFuy474+BtC/N8MhgvNBfbr7yRHY2SsaIb6EcfvWtwOMTwk3TBI6zAOWfNLjO
	 S1V3yXvzVpV/xU2AQZYBvwQ+YrmrgEScSqE6aoQ8Dhi+n7wE7clDNTCKmpn6m+qJfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awnxaqjp;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BB2606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awnxaqjp
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1012910c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953861; x=1797558661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3jVpatBxZo2APhdKibPJRmlQMDsgaxP4oVIVMVMNas=;
        b=awnxaqjpqaOvBzr6j7ic+i4KyILCZThxDYzh0mo22wH+iGYo8mCdMO4FIk0yT3xOlg
         LKB4UIrCi8F7k1Zn2kCd1VjXP5nDWsuPE8BBhPWihXSe6vQ2g8AJulHuX1tzm8EPdWZ7
         ijCTRs0fqvRBkufkTt3iO/kGgH+lDT7QNb3eVpw/+1DlK+L1BQ0r61K2kqK9PRIyXr4W
         bEdsletvxAD0IKX2sKi9BGOB/vQ06xLFtB27GlLLY9/In3TodJfeQocrtbFGyd8irwWE
         OGZXyxP9PqiiB1/WHb225TNpx6P6tL23oS80+3cAtY3GtcugBXz4Y1aZkEcgqqSEw1wU
         ZwQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953861; x=1797558661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3jVpatBxZo2APhdKibPJRmlQMDsgaxP4oVIVMVMNas=;
        b=n6UCEnHUM+ySjWXsXzhbvYhQKesag0Lgp2FVp1P8RqCfYkPQA0HshCaNVAs4dgL8pV
         a/gDS5W0w/+TioAzHyX7c0ArJvXr+9dO2c5QUCWEJ4Iw9Fs+VDNmyyA004/Ao9wXyV4V
         bX2welPiXwMn9E7dOmia8ccjXHf+sx0Z3zGI3j0fvvXkvOtlhwzACGqAeKdTdLPgmwsi
         CmPZscdb4aKNQlPo73lPCX0TXCyK+cf9VfPZENkvVRallROrgvhY8G0KnwILM9jlgFrA
         snpayI5/FR1jiHH0spUEcevug4Yy2lWSYaaG8W643bBnyGmeK+Eqm4plEJHP+Wampihb
         1C/Q==
X-Forwarded-Encrypted: i=1; AL+hErHge29TI9iXXux4KR14gBKOc3rnRtb3UbzZua0TPrvwRLLl+pECq3yb+Nz971g0sAM6ClqrJahovf6DzgacJA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8mlg13woF/xrcI2mtlCe/4eaH37DoQEn7yLNEo+StJg7Rby0W0
	9lyFdisv+4/Kq/Ue+wlwXyS2SZHe7A1v9P4LWIEqDM8fGODEdTPBOy3U20ZU+w==
X-Gm-Gg: AZFdTZfwjY6zM14vC0OGWVkNYqXYW2JyjvCzV8CTMz9asSetcqBgRkwfVfrvqmAf0qU
	fRoHfOA9KJEokmjaJ7p0Hk1YiRH6sS53WEncxdYzvQcbo3X8XdMGg3xF1/RIGxFtYslhXEII71x
	rdNqJkNLlPfhrKVR1Nl/JpLwQN5qntSNHtitEZve5Bis++WYB9ysMOON9P6rL3dmn6J+5pWY+Jc
	JsqtonKNJ9E32C9rr+n5gwugKg6yjMepeZpfgMm0yl8hqmCSzJ7nHAvvXT4aWaJUXgWdx5nXzJM
	iesjSJXI0NhgGl/8D7YBi6Pjqd1O6dcEMpJlfwAKYqeXcPV5ujTG+PM+AKsilKMOJqxZ9roxbmc
	FrM7vdkflj3KaiBTwq6csETWKqcuKwh5FIufkUtF+20H5G0BLnLv8uqfPQA+8XantP/kn40j0HM
	h0wMRZrBg645WxkCEOED+JCWJRzY0I92+hOd5/Yd4LeQqYzQbnW8Uf0Ynhn2KsPPfo4Xx9f9iJu
	2Q3izMnlXqDgu/1BQ5Zs+zXHX41N5hQD/4kfFzGFGYPj+0P3oO0bO0Rk2Z5iTM6KmFlDtBn+AW7
	nc3BQqURs43ZS+2UgoZFiKZ0gy27/IJXUvJG
X-Received: by 2002:a05:701b:2903:b0:144:eaa7:2763 with SMTP id a92af1059eb24-1b614db9501mr1133726c88.16.1796953860687;
        Thu, 10 Dec 2026 17:51:00 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61887ed8dsm529582c88.0.2026.12.10.17.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:00 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: mt7996: populate HE160 MCS fallback for EHT320 stations
Date: Thu, 10 Dec 2026 17:50:55 -0800
Message-ID: <20261211015055.2960846-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mt7996_mcu_sta_he_tlv() only populated he->max_nss_mcs[CMD_HE_MCS_BW160]
when link_sta->bandwidth was IEEE80211_STA_RX_BW_160, skipping the
160 MHz fallback MCS map for 320 MHz EHT stations. At the same time,
rx_mcs_160 was converted unconditionally without checking whether the
peer advertised the 160 MHz channel width bit.

Fall through from IEEE80211_STA_RX_BW_320 into the 160 MHz case and
gate the rx_mcs_160 conversion on
IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_160MHZ_IN_5G, matching the
adjacent 80+80 MHz check.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107d..2dda1b6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -1772,6 +1772,7 @@ mt7996_mcu_sta_he_tlv(struct sk_buff *skb,
 
 	mcs_map = link_sta->he_cap.he_mcs_nss_supp;
 	switch (link_sta->bandwidth) {
+	case IEEE80211_STA_RX_BW_320:
 	case IEEE80211_STA_RX_BW_160:
 		if (elem->phy_cap_info[0] &
 		    IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_80PLUS80_MHZ_IN_5G)
@@ -1779,9 +1780,11 @@ mt7996_mcu_sta_he_tlv(struct sk_buff *skb,
 						  &he->max_nss_mcs[CMD_HE_MCS_BW8080],
 						  le16_to_cpu(mcs_map.rx_mcs_80p80));
 
-		mt7996_mcu_set_sta_he_mcs(link_sta, link,
-					  &he->max_nss_mcs[CMD_HE_MCS_BW160],
-					  le16_to_cpu(mcs_map.rx_mcs_160));
+		if (elem->phy_cap_info[0] &
+		    IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_160MHZ_IN_5G)
+			mt7996_mcu_set_sta_he_mcs(link_sta, link,
+						  &he->max_nss_mcs[CMD_HE_MCS_BW160],
+						  le16_to_cpu(mcs_map.rx_mcs_160));
 		fallthrough;
 	default:
 		mt7996_mcu_set_sta_he_mcs(link_sta, link,
-- 
2.43.0

