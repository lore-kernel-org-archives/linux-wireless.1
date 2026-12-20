Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797776365;
	b=SZPNMV1YmLgo1Xhqi2KLKcrOIDXpHECkGyk7PA5UpEfHKbLJCQkRKlzi9btuFTd3q+vw
	 +zoo4CozsEh3ohSzTh8r0RWOAjdAfE/Wd5sKFF+SlzaX54s4ANr7ujWnI5NjiAX6TkZXa
	 tJj9TSWfJNx4AJvBqH0dNmO7R6CibaWbHW2yD786krOpnefebApbsfMsytjZxrkHN9kva
	 3/PCliNqa39Z8SujS7el9MRwivdfq4xUDxGRCX3TMAFlDbIwzAUrdCYCx9gHoOCmYWQOx
	 889uyRyUfEEEapRIK+ilQSs3468ZYRNBbvVkYiw1sR7saLAnF9e2vP5wuHuarTrVElw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776365;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qoRspUNPXmoe9xtDUUBzAevAhEgRhK/w47uycVrbyhw=;
	b=vfUoDq4QLh6I/eN65nehqUEKBBAJJLW5yu9iPbKqxz+D8jCrnThinBC22+vSlkebn1dL
	 L9X58cyR05xwwMkaLgq2wiYu4DZMeXxQJxMVNYVHTUg/Md3NiItdHnYYEzKiRJPfYLUdp
	 BrjGvnXND4CzREAsGk3G3sNTsYwrtq3gl0/94dHgiO+NKddNj+CJ8KfddY46ofuAkFq6/
	 gsOvi+SZG1QV0+ZcpElDZecwe/YKj75wdiIZ5nwYTWvhibagJ05vc9MO16vZ/LOL7Qbl4
	 IB6kGxHstVtMa+E12bwhW4J1zz6W7QbbwxnwyTUEXskWjjy7C3Y/41rkOOwW916fGOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UACwAcvd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5F7606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 14:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UACwAcvd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797776364;
	b=gMY+FP6l/z0bx4BtSWVt3vbEX0WRWLMINx2bsoSxFtRVAFc+LxBejYPBfjrroi3LN2Kr
	 T0lDZ6FHfSbBbeaGXAhUqA3wIe/XJsYonQXbzlhy5+OeuhcatlB4WsymT3fMAQ/dy3ZXm
	 L61c0gs2cWm4PGZHi+CrnIeUqctz7L+X7o1sJwgUxiyio5ejMygqF2Z0WJfI+Mb93hrML
	 wSI70pO7wn4CtZ4Uq+5Yo7nPy3ur00SaiQFuDqQeVUbKva+wCegcXK4WvNlkb36VBP3IZ
	 AUKUmaTvT07SYVbwALtu2QZXV8uWEgEBv5KTFXBbc+H5lrx/KRuiO/Uvq4dvz/zt1FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797776364;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qoRspUNPXmoe9xtDUUBzAevAhEgRhK/w47uycVrbyhw=;
	b=cYj6nIjAODmukC90oo7hSZAIEz7lTYwDEypp23n6DT9rb9iTgiIgN4MtC7U7qnhtrNo3
	 b4j7pxwkpTjY0Jouz9/gxlkOZ9rz8FgV5GH3IFdbswLlnY3uwJ7KGW5x4yFy+rO4zdh9+
	 8odL8EURz0Fkxz1Puk3lXEkVBs2NywvJr95MWSQiCDSDaDpN+yC74F0qD5hriZ3im7DWJ
	 o4Hzttw7+RnP8EM4twW3JbP01P6UHXUELtTzVZCBq89qGTn3i/7X/zq9bhuxRxjWG0geC
	 gg2Q8tscGl1/JtudASJxAydiEvJYr1ES0ABqDIxPtw49huBUpL2Xk4k5SybvXf/tAog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4017B1F000D9;
	Sun, 20 Dec 2026 14:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797776364;
	bh=qoRspUNPXmoe9xtDUUBzAevAhEgRhK/w47uycVrbyhw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UACwAcvdb2oRf4Z3sNDgED58jh2DHoYnS41guYg3F0QQumSP3na7BxwXk7BsL1SPP
	 sNJg2j5h5mpytvh4NBPrzudtxKcz1giYWXCP4rGqHHGXV3XaWwnIV3iFlTIH8IuyNC
	 E3BlYiwL1gJcl4G99ul4BLd97Yr5WhTjLMFlydzzh1/Kqr4qsQCI1B0LRUjLp1XjiU
	 es1xs1mEofE7n6j3l5zYnet7aWDUFdYtuGJzJgI4NryRfttih3fumahzHlvOZMjY8M
	 238qqhUevdLNq52Z/LRYMejwvPmijj+mHur1q6M74gBNQvONn0wg0nyBFLO1jIv363
	 oDd2DxhwxRIgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9884555CE3;
	Sun, 20 Dec 2026 14:19:23 +0000 (UTC)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski_via_B4_Relay?= <devnull+krzysiek.sokolowski.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 15:19:15 +0100
Subject: [PATCH v2] wifi: rtl8xxxu: keep group keys in the default key
 slots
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
Message-Id: <20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0JmbQ1TVMSV9zAs2mGAMVJMWxFDu
 LuAW5cvef/9CQJ74QCXZALPgwTp3QJ6lwC1xjWspFoYdKpPqLFQPr6V4zEqi4YyPKTWFBks+tN
 zLeOWupU/Di97Z4rrfjVaCbH3n+1rwNX7kx1QoaL8WBFZa/JzfW06I4899R2U8zx/AfGhKiiyA
 AAA
X-Change-ID: 20261219-rtw-next-b1ac3140ba93
To: Ping-Ke Shih <pkshih@realtek.com>, 
 Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797776363; l=3646;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=cuHxJN1pZfdYiGrCeOu6cMseOGW5Nakrx5xyNDxfirE=;
 b=dt5YxXnBoclXdGX6R6tRaH8w23Ol1XEieJVssJZOw0AfXHxY4NSXbi7kY6osu5XhxivDv39N3
 LlJnnWkStquAgXtJmxl58Zy+qOfmYByfpVbpHS9GnIZUXVwDqCMGNZ0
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
Changes in v2:
- Check invalid cases separately in the group and pairwise key branches (Ping-Ke)
- Link to v1: https://patch.msgid.link/20261219-rtw-next-v1-1-c75dccbba78f@gmail.com
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c     | 16 ++++++++++++----
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h |  1 +
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index b332d281..7ad96ee5 100644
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
@@ -7239,9 +7240,16 @@ static int rtl8xxxu_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	switch (cmd) {
 	case SET_KEY:
 
-		retval = rtl8xxxu_get_free_sec_cam(hw);
-		if (retval < 0)
-			return -EOPNOTSUPP;
+		if (vif->type == NL80211_IFTYPE_STATION &&
+		    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE)) {
+			retval = key->keyidx;
+			if (test_bit(retval, priv->cam_map))
+				return -EOPNOTSUPP;
+		} else {
+			retval = rtl8xxxu_get_free_sec_cam(hw);
+			if (retval >= priv->fops->max_sec_cam_num)
+				return -EOPNOTSUPP;
+		}
 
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


