Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328872;
	b=wrwT7YgQWP1sdytSd7kt2/8zn6ANtiDual7Flg4Br5dDoj91zR/QYiNNOjjmEQaWqQfX
	 +EXrm3TzxhqfPt0fhRtyOtmPh+hHnsijzxDwqfywYOWxYVnuGHIuwQ9A1V7ChU/kyrv92
	 knPvtgI5L7lk6+9nSKIuMqf20jQ90hSe+aXRUKbfH7XS2ll0FRQ3/o8HgdagtCGn70jIo
	 slpvHWFyQNqBHv44D5JMtQYc68+6ylRjBHcltl/vvbnm9DCQVe7MkT7F7iHU5VLQDWFTA
	 6XlmalQ5E4tTwpa4Njk/I644IUL9UwujVAebcvWe1wY4M/Hs5tIMJbf5vcbYT5UeKGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328872;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=JOUnbBZK3u1fZP0ct1pDE4rtzt0LjtR3MfMnyuyhnMw=;
	b=sDp4KXE5FdwhY90gCN9L5yTWxq8AkadZZnm9hH+YZ+I47E7vLPqFyBEWgM1Dckwx7Ex4
	 Sj4umRnCoeQQHMpPxZq03j4YGC997joUR/DwDx1UQoAkXkQ+x246Q62P/Y71O0itDL5oC
	 Uy3NVUnZbt7TXPFw87YupFWG5OrwQnyWwA3gfHbquUDpOIX32TsvIAFamnAnvu6LepRjO
	 vk5Rh81q6TqqhIlANGYAGf4Z/CrvnAuMnkZaM65hZf2a5E4ibkyXJbKronKN0mACe6Bl9
	 6OCUSHTLA7/my0u8XSvF+ugMUcN+s69qNARZsn2bcF4O0d1hmS+7LtSv0VXYurWEfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qHQydAjQ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90591606A33D
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90591606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qHQydAjQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796328870;
	bh=/yVE2hzBASQ01hBKp+sWgctjpoM08LpnPUILlvepA9o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qHQydAjQnDpl4fdDIIl5AdjZCpbw7MOnQOW/ZsyCkyNbhX5GC68r17Ct+L9pwBpYe
	 IMTCpC7o/nxX7a7ziEYvF58WJicICwAuxq5ndtlVZxH3dIRlCVd8+uPlWIwWHnqWtM
	 fm71az2mi+qQKYnj2wiVYagDz0Wefy3oIt9d6if4G7LI/ScYrD+0O5U1vZl4LitikN
	 zmevVGNsm1gRdyWj3cAwmaTtjrxcL/YlFp6LpA3qpZXyBeutmagGk2PwENYrz6Z3cT
	 kol1FJydx7jkzanmii9VNofnQHVG9ou+01eZu4OM9EGbJAfSQw4PoR9e7lADwSJnsw
	 LeIBvsp+amd7g==
Received: from [192.168.50.159] (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9F53417E1311;
	Thu, 03 Dec 2026 21:14:29 +0100 (CET)
From: Robert Beckett <bob.beckett@collabora.com>
Date: Thu, 03 Dec 2026 20:14:10 +0000
Subject: [PATCH rtw-next 3/3] wifi: rtw88: add a module parameter to leave
 crypto to mac80211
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
Message-Id: <20261203-bob-rtw-next-pn-guard-v1-3-49f5fb2b7473@collabora.com>
References: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com>
In-Reply-To: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com>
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
MIC itself, independent of the device's verdict. Like iwlwifi's swcrypto
and ath9k's nohwcrypt it is off by default; it applies to keys installed
after it is changed, i.e. from the next connection.

On a Steam Deck LCD (RTL8822CE, VHT80 2SS) throughput was unchanged
(about 600-750 Mbit/s either way); CPU use rose by about 4 points of the
8 threads' total (~0.3 of one core, in softirq) at ~600 Mbit/s.

Signed-off-by: Robert Beckett <bob.beckett@collabora.com>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 4 ++++
 drivers/net/wireless/realtek/rtw88/main.c     | 4 ++++
 drivers/net/wireless/realtek/rtw88/main.h     | 1 +
 3 files changed, 9 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 496184ed216c..cd3377400f39 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -583,6 +583,10 @@ static int rtw_ops_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 
 	rtw_rx_pn_guard_set_key(rtwdev, cmd, vif, sta, key);
 
+	/* keys installed while sw_crypto was set are never in the CAM */
+	if (cmd == SET_KEY && READ_ONCE(rtw_sw_crypto))
+		return -EOPNOTSUPP;
+
 	switch (key->cipher) {
 	case WLAN_CIPHER_SUITE_WEP40:
 		hw_key_type = RTW_CAM_WEP40;
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index 9f080fac55ad..05c7e2df5a84 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -34,14 +34,18 @@ EXPORT_SYMBOL(rtw_debug_mask);
  * there is a tough reason to maintain rtw_edcca_enabled by device.
  */
 bool rtw_edcca_enabled = true;
+bool rtw_sw_crypto;
 
 module_param_named(disable_lps_deep, rtw_disable_lps_deep_mode, bool, 0644);
 module_param_named(support_bf, rtw_bf_support, bool, 0644);
 module_param_named(debug_mask, rtw_debug_mask, uint, 0644);
+module_param_named(sw_crypto, rtw_sw_crypto, bool, 0644);
 
 MODULE_PARM_DESC(disable_lps_deep, "Set Y to disable Deep PS");
 MODULE_PARM_DESC(support_bf, "Set Y to enable beamformee support");
 MODULE_PARM_DESC(debug_mask, "Debugging mask");
+MODULE_PARM_DESC(sw_crypto,
+		 "Set Y to leave encryption and decryption to mac80211 (applies to keys installed afterwards)");
 
 static struct ieee80211_channel rtw_channeltable_2g[] = {
 	{.center_freq = 2412, .hw_value = 1,},
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f05bed08f913..5f86a8dc88c8 100644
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

