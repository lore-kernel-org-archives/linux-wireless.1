Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797702575;
	b=2qto5PkQyfBQtqXXBkaRyzw98ua0pSNUB+WlqhrsBkDWSXJs6UaKW4WZAmepIgt795tv
	 nhbM8b6rSFUwUNbt+EDJ5ZRo1LwmlC6yZ6x3Zd5HJV5Rf8FHIt4QzMTxc94tHarwfiuP7
	 mFeTiw6/8rtrEOFp49l/OGR/lAq+GHnNyIhgVS395XP1vqP9hso8bd8PQltcKNwFETrMM
	 jCjq+Yy1hXFSxl1AdPpS6dlOY//7rODn+ZGensyHsQzQOKRtJYwpceBhzIlijSczCMAXr
	 S662093/uu9if44x5eDkiKXhqUhUChqtMnLQ6pROabtPIy/Nex3UlTgDK3CwEzreTvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702575;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VCdjwMoaWL4UjZq2KByF+iPGlLYVYEz1zg8zzGgpyKo=;
	b=ZWVPVe8th4lOthggJPY4bcrWW3pW16TfQyBlie+AOcM2lfOPf2lbzrGwuNKlOl+qNxFK
	 zw+ejDqtjhKHUTAHCZpY5OR6ZXaNUAfSpkenUrlb2mUWVvrWHOxF4aSbTC869LUrTMVTW
	 Fvw8Mk33YBunccs7hW4TSf7993C5PiWUhn+YRkIyG64c1sUVF8VZCcj8Q7NxcoO/Sx8U0
	 Yelgnhxa1rZrGOk5C83tjYSiSPloxByV7Pw50bZriuMhI9YjfdygoktRr82HLlu9UNk1e
	 uAyxQrdo6ra9OMUnu5zE7dCeonYJwrYlKrrFNxTWAErIdaufenZG1Nxo8pcSQMDohKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWttcRFx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAD0606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 17:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWttcRFx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797702574;
	b=bvvwjz8ievCqrgugraOVQxAusCnyMvGT5GsRqD5oDxuOqjifk49o79Otl4wHX5yL2hBT
	 MA84FGGS3T9h2wCkifgjxCZhRYmazzV35VLD4FY8277BoM1ryfARAkdifJIQLjkEzSvJ4
	 uoU0W5pewBA73ByluCTzvpHrQLHVdVGw9H+zhV9rlS1fEm914eluF9R1STL0VYVwTnaF3
	 G5Qcwx8MklN2dwTaWE6zGY582gqLCO1YMpI9Zs5kgZVr/jdpKUmIF8RugE+gEy4LkPuYv
	 QTrisrfxrlIyhpErQV6kcexRhjH9XMq5I+PdQZV6ePifTpQuLYUTjddmItLbaYLc7QA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797702574;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VCdjwMoaWL4UjZq2KByF+iPGlLYVYEz1zg8zzGgpyKo=;
	b=TGTOpQOPaa8Au1GHXhIh0UxIB3zgCOJX3eEapMfBL7DYDkYjIX9O0RaCRpJyAWHmYylq
	 txjeyrdOufkHrQaeD14TtVhMEGQSMJcrUa1Og1VD2rt7bM+lL0ntlKOiSLtgTM2BRT8Mg
	 Bc9nYqca61y/EFtp58Oxp9bv3J879uRMnz3AIpOWo8X8MTox90jj0zPPLDuWkn1k4Y1wn
	 K5lod6TP1NIp/CgTXaKs+474t0kRlGLWu0hQVSAhP3anBrB1nIvlJjePR+p75Hv0m7DwX
	 2Y8kSjKcHoumbV87dIeNCvO7H4t5b4PPMxUjJS+XU6ujJJO76187vsonPh2WrgEd+sA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 416C31F000D9;
	Sat, 19 Dec 2026 17:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702574;
	bh=VCdjwMoaWL4UjZq2KByF+iPGlLYVYEz1zg8zzGgpyKo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OWttcRFxftTW0PYbaUf3jYSofSj8RXvOOO/H52MxTiYxaZ04rXxIstbH+RFn1Tr5f
	 wZmNY7aONCtX8zGslVlnsi7XvnmCtXFK8rZa8cXn3HCJ1wnmfa6ml7fo+E3T5Fas1b
	 lyX9D2eYJLoNYVWsbsF+uos5nP1Z19S97FVGk8Y3fNQIWqjpw0RAe/ABemmRFL617g
	 snn2QHxaPLor+lNa4wxQql1BmkX4fLeEKVgx27wzCu5McOryBhOAX6gH1XYyYbHS8O
	 3Ew3+L2SI2qNueE7CEnRj1Haje8o+GFOiXDuEqqkHgNEKDLUDaf+ntLlDcw3ogGxF2
	 MPHLidj/wscyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91B1C5596E;
	Sat, 19 Dec 2026 17:49:33 +0000 (UTC)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski_via_B4_Relay?= <devnull+krzysiek.sokolowski.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 18:49:32 +0100
Subject: [PATCH] wifi: rtl8xxxu: keep group keys in the default key slots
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
Message-Id: <20261219-rtw-next-v1-1-c75dccbba78f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBCF4VeJWSc0GkG9SrRQm2paWKhdIHr3r
 JYf/OdcEMgzBWiyCzztHHhxCZhnYCftRhLcJ4MsZIUSa+HjIRydURjUVmFZGF0rSPnqaeDzu2q
 732EzM9n47uG+H6UR/ZhsAAAA
X-Change-ID: 20261219-rtw-next-b1ac3140ba93
To: Ping-Ke Shih <pkshih@realtek.com>, 
 Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797702573; l=3385;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=c6JbZOf94chEaCMSR/bkJQmvwfCYAy1MHu1AYap3pKw=;
 b=EUr/dGxOKp3TxQ1KIdu2HF5452vIm3+cwF/731+XMfyg2i1rRtLRXuRTX35UMJJ0uzbIBCEgh
 Sy0sFtYWVO0A7RKhRqBMF3rN71DVONWnWWEOtEnGqdc43eFwBD5k5oj
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=
X-Endpoint-Received: by B4 Relay for krzysiek.sokolowski@gmail.com/20261028
 with auth_id=1343
X-Original-From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Reply-To: krzysiek.sokolowski@gmail.com
Content-Transfer-Encoding: 8bit

From: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>

rtl8xxxu_set_key() puts every key into the first free security CAM
entry. REG_SECURITY_CFG still sets SEC_CFG_RXBC_USE_DEFKEY,
so the chip decrypts broadcast and multicast frames with the default
key in the entry that matches the key index.

In station mode the group key (index 1) usually arrives first and lands
in entry 0, and the pairwise key then takes entry 1. Group-addressed
frames are decrypted with the pairwise key and dropped. Unicast still
works, but the station never sees broadcast ARP requests, so other
hosts can reach it only through a static ARP entry.

In station mode, store group keys in the entry of their key index, as
the driver did before commit b837f78fbffa, and allocate the other keys
from entry 4 upwards so they cannot take a default key entry. If the
entry is already in use, return -EOPNOTSUPP so mac80211 handles that key
in software.

Tested with an RTL8192EU (0bda:818b) in station mode on WPA2-PSK/CCMP:
the key debug output showed the group key in entry 0 and the pairwise
key in entry 1, and the station answered no broadcast ARP request.
With this change it answers them; reloading the unpatched module brings
the failure back.

Fixes: b837f78fbffa ("wifi: rtl8xxxu: add hw crypto support for AP mode")
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c     | 12 +++++++++---
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h |  1 +
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b332d281..819f81f0 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -7181,7 +7181,8 @@ static int rtl8xxxu_get_free_sec_cam(struct ieee80211_hw *hw)
 {
 	struct rtl8xxxu_priv *priv = hw->priv;
 
-	return find_first_zero_bit(priv->cam_map, priv->fops->max_sec_cam_num);
+	return find_next_zero_bit(priv->cam_map, priv->fops->max_sec_cam_num,
+				  RTL8XXXU_NUM_DEFAULT_KEYS);
 }
 
 static int rtl8xxxu_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
@@ -7239,8 +7240,13 @@ static int rtl8xxxu_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	switch (cmd) {
 	case SET_KEY:
 
-		retval = rtl8xxxu_get_free_sec_cam(hw);
-		if (retval < 0)
+		if (vif->type == NL80211_IFTYPE_STATION &&
+		    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
+			retval = key->keyidx;
+		else
+			retval = rtl8xxxu_get_free_sec_cam(hw);
+		if (retval >= priv->fops->max_sec_cam_num ||
+		    test_bit(retval, priv->cam_map))
 			return -EOPNOTSUPP;
 
 		key->hw_key_idx = retval;
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 293cd5df..0ef3cfc5 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -1789,6 +1789,7 @@ struct rtl8xxxu_cfo_tracking {
 #define RTL8XXXU_BC_MC_MACID	0
 #define RTL8XXXU_BC_MC_MACID1	1
 #define RTL8XXXU_MAX_SEC_CAM_NUM	64
+#define RTL8XXXU_NUM_DEFAULT_KEYS	4
 
 struct rtl8xxxu_hw_feature {
 	u8 max_bw;

---
base-commit: efc24ec80017ce5a8566aedcf2bb67d2b5d8c4ea
change-id: 20261219-rtw-next-b1ac3140ba93

Best regards,
--  
Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>


