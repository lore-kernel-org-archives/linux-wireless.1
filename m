Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368637;
	b=Vlh7Wgmjy8GuShQMDl9CqrIh4bNkxPsCntlpAAfHcl1KPQd0c+PZZOeLp2dxNfcWJ/cC
	 01RbKnb8eEzry859CaVQjZzmUX5LIeKaTbApwqvoEq4aAskOBN13sR+GNbM5jcrzlKfTC
	 WilwN70wotJucJqiu2PaN7Fj8wdsUpz888UtElD1G7Dk9ECYKiu+FMPBKD6hDuIIcG/LO
	 BQi8uIV0P38a8TuCCt8HosTkWhiAzrwODpq7Ts/mJWFQqrhH83e1T6VjXa4y4JLBF7IzY
	 +wRtrs8tXhR/MfUgshT81O3EekNXURSdG2BRC+6vEfqjaVVkduwiGbK0tdKr0KqJttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z1i2oCbc/SR3fx+WotywrVyHKPmemsVRDICvIfIn2Bw=;
	b=ba471t1U6FxZXLM3Ly7nMQXmi13RQUKKF+qaf33dtlO6d4M6ifGCc++OcEkrEbIduNsb
	 9w3xeW37x+TtwEcpI6tLzNok/s3kXu2TGjJ6ZLUlsha2H+DSuYiGpYm8rSr3E92qifFEA
	 DrINZBjXkQsbLQge3Px+J2Bu8t7iZOYtFtVGY90RqkoT7HK4BDhTdXkarqgvJoDMhHbw3
	 Ee0BsXbUtLyWMxAABeu53nu6ClJJW7cLBt1nRXRtUkCbKHUuVX5HRBR95UTGFCWCdxhxY
	 Lok2A+63gOr6SNrezSqV5PpwZ6FWRn8qHlcZhw7mq7IbBATsQNf1O54Vu0GQqoz1N6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhzqNHqS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D715606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D715606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhzqNHqS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso11240455e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368635; x=1797973435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z1i2oCbc/SR3fx+WotywrVyHKPmemsVRDICvIfIn2Bw=;
        b=NhzqNHqSYLtAWDkymNVSJQlBqqLvwonz6aXXmGQVtd84eWyI5nk9v8WDv1XfJFExoL
         ELzUMQibctfJdLHP+pXDCw/e6/ncE/YoxsxP0OP6aehDnZ0Mf+dTHOtrme73qI9fSy7K
         YCn/ZmejQxfSypxOZXpTRHK/73bmZn+I04dflzOq1DRJb7Ci3d9qVd4A4HQJUHDcCtLZ
         29HGylWa9tXGQ8TC3wed7Lglom4v4wQatkZxz+1DQGAqValgLi3lXQSRvv1uJzpEx8JO
         8J+ItUHhEYnZTKrDWFzjiFnrfpGAag+/bNBII0VFnUXIn9c2MSBO4bLo/B2APf7a+4dM
         S3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368635; x=1797973435;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1i2oCbc/SR3fx+WotywrVyHKPmemsVRDICvIfIn2Bw=;
        b=iJw36LSC60Ca5Ecm/Hn4brC/YdPRuEiGPj9tQAnmT8qTWT5oRe669h2I+uQgceaCuE
         9jU3G4AkGD+J1o9ypkBmZMLdPhN1lHwd/rVDGJgqaxfw/TE4PD37eN7LQEHa5IMZeFpO
         KQk3SdRiH+sg/gUpx/Fg8Szpk6lRD76k4INulNQP1JoL0c1fH/SYRnE4ItOvqY37atml
         RL3fpW5PVPpcgh4BnD2E3nvFmmd+o0rWPdLEIHd3nQLsmLsy+SgLTVV/i93zakS3hY/o
         RWBmrfh1VNJ6BZZub0eeBuRzZiFzGQA915rs8URBP6j1SAbOgn95q2GUP8acE0iAJRNx
         BG2A==
X-Gm-Message-State: AB4q+uFvE95A4gKdqYWY2tduaN8ERny6fssJhSZyFKwM9+dhTXTyvCqO
	6Nkgbo7Usd81NkzU3wE1FRXMcUJKGj9SV08Y3BwCdAJ5oEHZ6hzAdR1kv1xPPQ==
X-Gm-Gg: AZFdTZe+GN9A7XXfuFjDiY4hMnD3HO0oMIsLaB0t81GulgnZChHYQphYJqXGSQOlJhX
	VqiUaU0ucsy8qqPd0mfVXZm9fmOdl0jzODDcHYLAVDvR14ei84VPW6rCbF+QQR8ZzH4BGcwGJDC
	AbWvFsLEcUj9K1XzboRaU0kZQy0U1tttL30qQhIz2eOOY1ztFbGZRwnWFDYCi9K9oQj4VhB15+k
	Ik2TAV4DLOhzfJ0sjfoqnIjF3K8jMZYc5RNocgcpoI/7+yzPSQZp/hmpaiml+nWDWd4Nn/n4R1B
	3LO2lOEywH7hymkq1w6825hwLfVeHZ2+La6y5FTbSZ8Sf5/JuhmW1VmcH/OvZaiaPtg2jLY6/1I
	F7mYOW+zYi6+GZ9YsWy/S9CEKC40lRget8exChDcpkZWEoeV5uzKkUosdhR4n6Li2g8hQQMpkzv
	fCeIRNUJA+2jXEt1EJreoPEiiKfZtSoHvy+D0NNkKUA8+tYRznreY3BbBx0Nvu43YuTw0L4Rno4
	/9U8XMWzS/NRndxqY0dQKNB7D0wiAE64m62ewZ5uKbfIqKWRuv8PYTIiilqaMpgR27gk3Kbi3HT
	l8Hax1w4v1daudz170TJoNMVPbQOklRvRbQMLjApssYG9RCvu0H6jsoE/zQ=
X-Received: by 2002:a05:600c:3ba2:b0:4bd:8d8c:26da with SMTP id 5b1f17b1804b1-4bd92d18fa9mr8245925e9.12.1797368635394;
        Tue, 15 Dec 2026 13:03:55 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm956244f8f.56.2026.12.15.13.03.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:03:55 -0800 (PST)
Message-ID: <01566e07-0658-48c2-994a-de4e181b4f86@gmail.com>
Date: Tue, 15 Dec 2026 23:03:53 +0200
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
Subject: [PATCH rtw-next v2 4/5] wifi: rtw88: 8821a: Add Wowlan stub and
 related settings
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Language: en-US
In-Reply-To: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This exposes Wowlan support to userspace.

For now, support magic packet, disconnection/deauthentication, and
pattern matching triggers.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - No change.
---
 drivers/net/wireless/realtek/rtw88/rtw8821a.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
index 33500bc7ed5f..a5720e83fa8c 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
@@ -958,6 +958,15 @@ static const struct rtw_rfe_def rtw8821a_rfe_defs[] = {
 		.pwr_track_tbl	= &rtw8821a_rtw_pwr_track_tbl, },
 };
 
+#ifdef CONFIG_PM
+static const struct wiphy_wowlan_support rtw_wowlan_stub_8821a = {
+	.flags = WIPHY_WOWLAN_MAGIC_PKT | WIPHY_WOWLAN_DISCONNECT,
+	.n_patterns = RTW_MAX_PATTERN_NUM,
+	.pattern_max_len = RTW_MAX_PATTERN_SIZE,
+	.pattern_min_len = 1,
+};
+#endif
+
 /* TODO */
 /* rssi in percentage % (dbm = % - 100) */
 static const u8 wl_rssi_step_8821a[] = {101, 45, 101, 40};
@@ -1200,6 +1209,11 @@ const struct rtw_chip_info rtw8821a_hw_spec = {
 	.iqk_threshold = 8,
 	.bfer_su_max_num = 2,
 	.ampdu_density = IEEE80211_HT_MPDU_DENSITY_16,
+#ifdef CONFIG_PM
+	.wow_fw_name = "rtw88/rtw8821a_wow_fw.bin",
+	.wowlan_stub = &rtw_wowlan_stub_8821a,
+	.max_sched_scan_ssids = 4,
+#endif
 	.max_scan_ie_len = IEEE80211_MAX_DATA_LEN,
 
 	.coex_para_ver = 20190509, /* glcoex_ver_date_8821a_1ant */
@@ -1236,6 +1250,7 @@ const struct rtw_chip_info rtw8821a_hw_spec = {
 EXPORT_SYMBOL(rtw8821a_hw_spec);
 
 MODULE_FIRMWARE("rtw88/rtw8821a_fw.bin");
+MODULE_FIRMWARE("rtw88/rtw8821a_wow_fw.bin");
 
 MODULE_AUTHOR("Realtek Corporation");
 MODULE_DESCRIPTION("Realtek 802.11ac wireless 8821a/8811a driver");
-- 
2.56.1

