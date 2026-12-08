Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757146;
	b=MLH2ZQ/hlecuzqWWSSPjUXBtGbqEc1QWwu3geqp/RhPhFzfvY+AsKQGkyPxUqrM8e6al
	 Z1t7D7KeJL9V/ErShpDBcE/CRnOZe9wvGcvfu2JlRG2Oc6s71QztitHMj0im7L8dm6t2g
	 oFHFNELCBusu31CHPALTnwidaIQ4p040uJ8Pe+lf8hqmCVnrFy3CtmLlzEkYfm9jAKlwr
	 0TZEntvJj/EEiqM9agO+Yh7MUrz2HikjOSysd27IqkS91aCWtgYuYAt4fz2B57MRIVaoi
	 he7w1Owh6GKLBHj96OeJZntRKvcVxPOhWl1DuZeor8Rlrahs4LbQO2cF1WaeRV5Ntiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757146;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=ON4X8qKaU8YkOKDBpFQGtM22D3y+n5ooP5PipELKRok=;
	b=bgHafAwYBaDf7epD9C4aIAJFdwB3uYljXqewYv9Z9OxDRLoSFUppfoIN2iLPJ4Iv4+K9
	 Pqp4BFbbti8Mk8LVkkE0zf5fUXO1LI7jVZSdwAUaWmMWaTobPIEPP6Ztqb/vOKJCR9bNw
	 VwSQbEN5cJanG2k0VWPL7Krd6h/vvoToGUs5qQUoFNFLmfowZaJjuqgjU4zC9lBLHklHp
	 m+fnMzOOBoAd4hGI0EF1IxB4MlkjVJvRnFuuQR5MFtW1KDI6bRpwPkdfUQXp0VHXqhGGf
	 G25uZ3it8bdT9rAajvT2dUhwI2tYFpU9I48rH+sdr80WqW7x3PrJL+F+jOWosT10NDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cXOduVzS;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BB2606A33E
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 19:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5BB2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cXOduVzS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796757144;
	bh=9B40ls3O4KVd4We1CHszkJ2Bf16VJclS7iX8RaEMsS0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cXOduVzSczFd7Pu45Pm/z5q8JWQm1PMPCAkCKO+EbJBboYOw9kDeDBevAmQrWCYWG
	 avacITv53MTXDCq01Y8loSbVyBQnIWS8i4m5NB9fhnkTvC1bPkfUrXGq18ccxRV6Sd
	 BdKIWbbxX8089f226E+V7r1FJsclz07vRArxzlrsxZCMNQ3wag+mBaZ7eLwvIpfOLd
	 wLfjHQ/7sCT9Hb7RzjN43hkH0jHUmEShYLr9PXYsmuaK8RJpHHCcXhz1Ld1mlKYUE0
	 1a1Fny6A/OKkQUFezF8/Q1HYSuBCsqcKHFngua94OPGPiC85E5EqIN3O914HcCNnyY
	 c8tihgr6e1gRg==
Received: from [192.168.50.159] (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CD5E417E0EC0;
	Tue, 08 Dec 2026 20:12:23 +0100 (CET)
From: Robert Beckett <bob.beckett@collabora.com>
Date: Tue, 08 Dec 2026 19:12:10 +0000
Subject: [PATCH rtw-next v2 3/3] wifi: rtw88: add a module parameter to
 leave crypto to mac80211
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-bob-rtw-next-pn-guard-v2-3-8bf529dfa26f@collabora.com>
References: <20261208-bob-rtw-next-pn-guard-v2-0-8bf529dfa26f@collabora.com>
In-Reply-To: <20261208-bob-rtw-next-pn-guard-v2-0-8bf529dfa26f@collabora.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, Po-Hao Huang <phhuang@realtek.com>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, matthew.leach@collabora.com, 
 kernel@collabora.com, linux-wireless@vger.kernel.org, 
 Robert Beckett <bob.beckett@collabora.com>
X-Mailer: b4 0.14.3

rtw88 offloads all CCMP decryption and trusts the device's verdict.
The RTL8822CE has been seen to report frames whose MIC failed as decrypted
without error (non-first MPDUs of long A-MPDUs, a few percent of them when
the MIC fails), and to deliver frames with a corrupted CCMP header as
hardware-decrypted. The previous patches keep such frames from poisoning
the replay counter, but a frame with a plausible PN and a corrupted
payload would still be passed up as valid.

Add rtw88_core.sw_crypto. With it set, rtw88 refuses new keys, so mac80211
does all encryption and decryption in software and checks every frame's
MIC itself, independent of the device's verdict. Like rtlwifi's swenc,
iwlwifi's swcrypto and ath9k's nohwcrypt it is off by default and can only
be set at load time; changing it at runtime would leave a mix of keys in
hardware and in software.

On a Steam Deck LCD (RTL8822CE, VHT80 2SS) throughput was unchanged
(about 600-750 Mbit/s either way); CPU use rose by about 4 points of the
8 threads' total (~0.3 of one core, in softirq) at ~600 Mbit/s.

Signed-off-by: Robert Beckett <bob.beckett@collabora.com>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 4 ++++
 drivers/net/wireless/realtek/rtw88/main.c     | 3 +++
 drivers/net/wireless/realtek/rtw88/main.h     | 1 +
 3 files changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index a90d73f87def..987c759d500f 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -626,6 +626,10 @@ static int rtw_ops_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	u8 hw_key_idx;
 	int ret = 0;
 
+	/* mac80211 then does all encryption and decryption in software */
+	if (rtw_sw_crypto)
+		return -EOPNOTSUPP;
+
 	switch (key->cipher) {
 	case WLAN_CIPHER_SUITE_WEP40:
 		hw_key_type = RTW_CAM_WEP40;
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index 56d0b6044f26..4e5fc1cc9ed2 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -34,14 +34,17 @@ EXPORT_SYMBOL(rtw_debug_mask);
  * there is a tough reason to maintain rtw_edcca_enabled by device.
  */
 bool rtw_edcca_enabled = true;
+bool rtw_sw_crypto;
 
 module_param_named(disable_lps_deep, rtw_disable_lps_deep_mode, bool, 0644);
 module_param_named(support_bf, rtw_bf_support, bool, 0644);
 module_param_named(debug_mask, rtw_debug_mask, uint, 0644);
+module_param_named(sw_crypto, rtw_sw_crypto, bool, 0444);
 
 MODULE_PARM_DESC(disable_lps_deep, "Set Y to disable Deep PS");
 MODULE_PARM_DESC(support_bf, "Set Y to enable beamformee support");
 MODULE_PARM_DESC(debug_mask, "Debugging mask");
+MODULE_PARM_DESC(sw_crypto, "Set Y to leave encryption and decryption to mac80211");
 
 static struct ieee80211_channel rtw_channeltable_2g[] = {
 	{.center_freq = 2412, .hw_value = 1,},
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 2d403a81285d..decf5296c43c 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -44,6 +44,7 @@ extern bool rtw_bf_support;
 extern bool rtw_disable_lps_deep_mode;
 extern unsigned int rtw_debug_mask;
 extern bool rtw_edcca_enabled;
+extern bool rtw_sw_crypto;
 extern const struct ieee80211_ops rtw_ops;
 
 #define RTW_MAX_CHANNEL_NUM_2G 14

-- 
2.55.0

