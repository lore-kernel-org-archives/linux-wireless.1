Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821847;
	b=iKGgreiH6VDmwApcOCXe8ElqQVxVtaAairNnPEArwy4J5KytVI6BfgflVHRL2ppoFQLS
	 /3N8FpkXHdePPbJ7LL7tNBTs/bbT7QC7gQXXTz35Eg1wsV49ypnhJxrILZm6aKejTzAOX
	 2dGu8rAFecU9rk89kRgU7r8L1jMruaPsQvMAs4c0u0wEAamDui1iNhb5a80dLT5Q2j56f
	 ubuW+UNACcUkNm99pA/c4cb9egVamdchI7nipZgnWsutowwmAPAe8i7gIhrQ1zh0oeXbG
	 e9cRhXYBwjKnyqyzjK2XWgiDwC5F9yP2CEa8U2Z0fYbZ/WJDw1XavUNTKw1Bs1oR6UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jv11/V6/f0nWJ0rfdVoGiZ31VLy9Aty0iZcYz8rxWng=;
	b=YkX3CeLOI5EyeoWHUncfm9CETpShltR4UDEI6SH3O2sQECcmS+shpS2Ya3NFu+OFcvNr
	 CH2phWbc0GJJSVlqCQ+uq5F9YnXtoAWSsY4DOkCQy/jXuoxNLNgIHzsnhQOK2lef+EANr
	 vOl+KA8xZaDeWORBm3BIPIViGwdI5wR6jSej9CSJuiSgob8x6zApx+PJ5QPsiBKwAkRo6
	 GhaiqYCIJt/3OgY25oyeqedHax++DhDf840FHL02BpJ2zxqiZH4PYtHjjqbyusbSZjzLq
	 Ms2auhuQpZSoJORaEFN2JdJQn9DwuyooiXQCCeePqDFRZ9mMnDU7dcjE1ixkKa8eINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLNoFIoN;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A82606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 02:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLNoFIoN
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so2570821e87.0
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 18:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821845; x=1798426645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jv11/V6/f0nWJ0rfdVoGiZ31VLy9Aty0iZcYz8rxWng=;
        b=sLNoFIoNwql/x/pRkAT4cwNENpebZegeQhVeBNGiqHimlrSm/4GNubJ76rMqPrWLDm
         4jKj5q4o3w5yVVG7qNdu402a50OivhHog7C0Dh97o6ypA5BW19Bzd9nspFV79ZEgEcwD
         AeI2WGfwxy+N00cOCK/w6wV+8seFUFJZw/zeg1EBzAbsH7FXJBSjHPMX4CUr/u+6UqjL
         iZ3gz72FxVnalq19OoQpzP5NoPAySizu+l1svXtgwghuQAdJ56WCwbA8EcMzyff6VFgw
         7lCOGbgax7m9w6Qr7PprOKm03fJeT5LyFu5hGCkzGtcUpCYhkiIuGU0p/y2HOqhhCyG1
         QyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821845; x=1798426645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jv11/V6/f0nWJ0rfdVoGiZ31VLy9Aty0iZcYz8rxWng=;
        b=py6+5/EM+ZLOvv1fCABWGlpv/rPPrQTLt9pUwHL8qUPjJ/gqXukfzqSSI1EnSKSvtq
         0xR3FLPEVyAEmNet5/FTK4mxZZ3x9xDz/ti07EwBqPOw5GIRpTBijmE57q1iy+6c+PYx
         5CqD45Do7wTmz4r31Lbnk7jFzAJ/wsh8PLTWX01WD+PlXE5VyAioAhUvtztwFA9bwAks
         +T9GE3meXzrxaCJbWwM0q1NQjCn8ULDEItJwLEOJiW+OEjgnejuHOIg/XoK/piU+jDrs
         h25GOxlYwF9GbKkejymlurtBcgCpVxPILhSZ7pdCj/BJ9dk7bI7E2+vZoWliWGri47mV
         W0eA==
X-Forwarded-Encrypted: i=1; AL+hErGFoV0AjqGboBk4Wx8Y9BBC4kym589BNx0nvPwuky/1CnHCeeg+c4ZCXck7U0NgildeCYEcud3QdY1uFZIPUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtUL+C+VlK1OjhiR54KAv0mK3fzHDgNHgoFiLHSfY9UpTXkDwO
	2nzBY/j/Rj8/tc6OYlG2kZtWrquJrfuDfLwYZBsH5pzWG5Avd2OlERGH
X-Gm-Gg: AZFdTZcV3ZekzDs/oHwOJvs4w28j7KoI2E/5NoLHgA+HON/4kl83gdSQ6s/E8a++nwt
	m1Y2W7ewIxb/UkoIiTqPkSsGoY6m2Lj86r8aDrK8Zn2jLOctH3ZbR3OQAySfefsGjM46BpfONyx
	GWhrRekiouqF4lYl0xWcPvkZVmABCUC1p3aB+7QL+36a+sods9AI8dGj+CDfZgXT+32KpnoxTTW
	M8jNWdlDm3WsahYD1BgBjr96yM69asLSdqzXTcdyk/jjKAV1dtk4Uieri5O4Lt3/Fp2twVzYFjr
	otaI6bjqXVo0knfpcUpD2yYlAwBLeLGS2y/LbLKSOt/jzafSziqvDdhKpkQLJ3OUd5aQZcqeKml
	3bljH5WkZTLaw1Tn6rjqmYWDF6FHdoJG3+okgX7R46kpB4blEZrB6mxzqdpxlpx4p8gLkAgRmgJ
	J6LTCkVaMyXy+lewHDcp5uEck0KMPOyTDsuJahcprlu3vyHzpOiT74fcOBCxqEVm4iQOLR5Z8mI
	lWMCoLQjs/INvFFspi31s9XTl3ntrC2qzbXK7Dung/rFgp4cI5uTCGVtsqm4DKQhBLWnJ1uZevi
	Yt+0+PP5G4pKlBRorqpY7pOzW2U55hqYiAyfIYXFX7aVvEjouJ+faMdkP+haotUDTuDFrQ5EB+7
	Mb5Jxn1Izj5+iAbJzYaoOU+19exwsVsu6yasSCKE9fDS/UpwjwiyRQvXQaeRi3a0TDeoQdLJ74b
	734gmQ9DKB9jt4T25wqJXCPZ4=
X-Received: by 2002:a05:6512:a353:b0:5c5:5249:1807 with SMTP id 2adb3069b0e04-5c580a3291emr645619e87.38.1797821844292;
        Sun, 20 Dec 2026 18:57:24 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6695sm1172949e87.9.2026.12.20.18.56.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 18:57:23 -0800 (PST)
Message-ID: <0dc764cf-92f7-4093-9bf6-b063ab4193e4@gmail.com>
Date: Mon, 21 Dec 2026 03:56:23 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bernie Huang <phhuang@realtek.com>, Zong-Zhe Yang
 <kevin_yang@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
 <b259e31df5644450840b49be5ca03fbc@realtek.com>
 <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
 <8c5ba139f3fb46c1a8fa4915186bef88@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <8c5ba139f3fb46c1a8fa4915186bef88@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 02:01:58 +0000, Ping-Ke Shih wrote:
> Please delete SET_IEEE80211_PERM_ADDR and try again, like below.
>
> -       SET_IEEE80211_PERM_ADDR(hw, efuse->addr);
>         rtw89_core_setup_mac_adddresses(rtwdev, efuse->addr);

Thanks, I tested that exact change on vanilla v7.4-rc7 (RTL8852AE,
taint=0, on battery with Wi-Fi power save on). Three findings:

1. It loads cleanly without the wiphy_register() WARN_ON and registers
   3 addresses (e2:xx:xx:xx:xx:ff, e0:xx:xx:xx:xx:ff, and
   e6:xx:xx:xx:xx:ff).
2. Because addresses[0] has the 0x2 bit set, the permanent MAC reported
   for wlp2s0 (ethtool -P / phy macaddress) changes from the factory
   eFuse MAC (e0:xx:xx:xx:xx:ff) to e2:xx:xx:xx:xx:ff. Keeping
   addresses[0] as efuse->addr and shifting i << 2 preserves the
   factory MAC (and avoids an all-zero perm_addr if allocation fails).
3. Under default NetworkManager, wlp2s0 and P2P-device still collide
   (now both on e2:xx:xx:xx:xx:ff) on fresh load, wpa_supplicant
   restart, and rfkill airplane mode, with hw_rate=0x0 and software
   decrypt fallback.

Answering your two earlier questions in the same thread as well:

On Sun, 20 Dec 2026 02:31:02 +0000, Ping-Ke Shih wrote:
> If P2P-device isn't created during this window, but after wlp2s0 gets
> connected, would it work?

Yes. Deleting P2P-device and creating/starting a new one via iw after
wlp2s0 is connected gives P2P-device the second MAC, and hardware
decryption and RX rates work normally (verified both with your
no-SET_IEEE80211_PERM_ADDR patch and with the core.c part below on
stock mac80211).

> It means that wlp2s0 + P2P will be fine if they use different MAC addresses,
> right?

Yes. Whenever wlp2s0 and P2P-device have different MAC addresses,
hardware decryption and RX rates stay normal, even after bouncing
wlp2s0 down/up puts P2P-device in slot 0 ahead of wlp2s0.

I am currently running the diff below on top of v7.4-rc7 (together with
your core.h patch from the other thread, taint=0, battery with Wi-Fi
power save on). With both applied, fresh load, wpa_supplicant restart,
airplane mode, link bounce, scans, and suspend/resume all work cleanly
(0/100 gateway pings during scans unpatched vs 98-100/100 with both
applied). I do not know mac80211 well enough to judge the iface.c
change, so I am only sharing what worked locally (I did not test Wi-Fi
Direct traffic or MLO).

Happy to test your next patch on this laptop.

AI disclosure: An AI assistant (Antigravity/Gemini) helped analyze logs,
write the local test diff below, and draft this reply. I ran all builds
and hardware tests myself.

/ Fredrik
---
diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 5220f74d15..6e0167edc2 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -7460,6 +7460,30 @@ void rtw89_chip_cfg_txpwr_ul_tb_offset(struct rtw89_dev *rtwdev,
 		chip->ops->set_txpwr_ul_tb_offset(rtwdev, 0, rtwvif_link->mac_idx);
 }
 
+static void rtw89_core_setup_mac_adddresses(struct rtw89_dev *rtwdev, u8 *addr)
+{
+	u16 n_addresses = RTW89_MAX_INTERFACE_NUM;
+	struct ieee80211_hw *hw = rtwdev->hw;
+	struct mac_address *addresses;
+	int i;
+
+	addresses = devm_kmalloc_objs(rtwdev->dev, *addresses, n_addresses);
+	if (!addresses)
+		return;
+
+	for (i = 0; i < n_addresses; i++) {
+		ether_addr_copy(addresses[i].addr, addr);
+		if (!i)
+			continue;
+
+		addresses[i].addr[0] |= 0x2; /* Local Administered Address bit */
+		addresses[i].addr[0] ^= i << 2;
+	}
+
+	hw->wiphy->n_addresses = n_addresses;
+	hw->wiphy->addresses = addresses;
+}
+
 static int rtw89_core_register_hw(struct rtw89_dev *rtwdev)
 {
 	const struct rtw89_chip_info *chip = rtwdev->chip;
@@ -7479,6 +7503,7 @@ static int rtw89_core_register_hw(struct rtw89_dev *rtwdev)
 	hw->chanctx_data_size = sizeof(struct rtw89_chanctx_cfg);
 
 	SET_IEEE80211_PERM_ADDR(hw, efuse->addr);
+	rtw89_core_setup_mac_adddresses(rtwdev, efuse->addr);
 
 	hw->extra_tx_headroom = tx_headroom;
 	hw->queues = IEEE80211_NUM_ACS;
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 588f26611a..87ba928720 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -2221,7 +2221,10 @@ static void ieee80211_assign_perm_addr(struct ieee80211_local *local,
 
 			list_for_each_entry(sdata, &local->interfaces, list) {
 				if (ether_addr_equal(local->hw.wiphy->addresses[i].addr,
-						     sdata->vif.addr)) {
+						     sdata->vif.addr) ||
+				    (sdata->dev &&
+				     ether_addr_equal(local->hw.wiphy->addresses[i].addr,
+						      sdata->dev->perm_addr))) {
 					used = true;
 					break;
 				}
@@ -2281,7 +2284,10 @@ static void ieee80211_assign_perm_addr(struct ieee80211_local *local,
 			val += inc;
 
 			list_for_each_entry(sdata, &local->interfaces, list) {
-				if (ether_addr_equal(tmp_addr, sdata->vif.addr)) {
+				if (ether_addr_equal(tmp_addr, sdata->vif.addr) ||
+				    (sdata->dev &&
+				     ether_addr_equal(tmp_addr,
+						      sdata->dev->perm_addr))) {
 					used = true;
 					break;
 				}
