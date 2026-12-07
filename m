Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677461;
	b=SMZdCvFsV2uDveExaHByvn6owEbFcM8qrFvkK5kG8t3dB6L7p+MylZSfu6uz+6E9q1X5
	 QpAqCT2Gqrl2caV9Dru0Tew1K0qkt+yPC24lMivcQEf/NOV0488SFJenH2wt6A2t45hDZ
	 /pjxCD42iQo0saQMU0B9tEbvM38yXO/RJPW8+8yJrSEdwHaM/f0jnvuD47orJuw6rQeL1
	 py4cGCfmgC0T/oGoX3digtXeav4aQB/roxMOZCVS0ffsqXoj7dzsHFR/fIW0eN4IApUte
	 T2M/RVzGamlmj2II46ttykDExGO2tCE6EzDJRKg/hahmqklT8mBKZJ7UpLlX4+r8PAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2HPa4lh9/8ebXr4Msb67nuUN/el9hh3rhpMa3bR7uas=;
	b=N77s4A3MKz9n0pAzMutr7EAoRh7IvmtLotgV+6H01JZ1tm7yDo6MnxHmZnG7/x87n4os
	 SyNkkSxBha9xPrJO1BbfNicKx5DjsUWooqXGNWtS96b56W60bS8QqJ3GHauplex2G7IoS
	 wPn8wOFxlwVHi9K2Y4SMJ3aN6mWnUoa5ez0XK4LYKvnHLuEo4pSRbohxJ8jM2DRQGnXFS
	 aclWc7lhD6Jhga5+4Qw0wu4grNLO580zQ2+8kG9iT4dWfKvWOai/MvXyM/TQ26NCGJFIj
	 3zMQ10kroQ2xWis4q8I2eCrnuwtJ5FDi+jgCGDGbex0+mhMwKSRHAdPPp2SsVcWfPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INgPjRCw;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BFE606A686
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BFE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INgPjRCw
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so27191595e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677459; x=1797282259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2HPa4lh9/8ebXr4Msb67nuUN/el9hh3rhpMa3bR7uas=;
        b=INgPjRCwFlhOgdxvZHHG4TjKHLnUmfEgTSu65NfaI3yvkVs1Vl+pMRU1OqL8OhuXDA
         5kXLOU/3Z3GrKFlFdnbAZieaExXvja/eBpEhtpmeDvwLeDQUl3U/3BROwHpJa9gkjcjK
         2H2gDj8Mi46MhvT5RRZXh3qbhAKtgJS6XYhQoEOMntbSzuY6mnS/5YsCScUa4xt5pm6/
         xfnbT2uzq49XFZhTyupiC3Re1erFmqxvLNd5jni8iaqb3vyphuWb1Y6DUDhmtxzRJpJd
         ptGwrFCULESzHBEfvUpgPhlbfhbFb8dhjKKKITqpS1ScqlkOP4FvOlLS8rxlovTQbZ5N
         CL1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677459; x=1797282259;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HPa4lh9/8ebXr4Msb67nuUN/el9hh3rhpMa3bR7uas=;
        b=qy41IyXkAJTCGqHxCffiklW26K0RwyopIw0i9NYbP3MRIFmtpqNY8o9bUNAlUaufqG
         2dIvYX0hKiP6FChv8RHeakazydhRkN192cUFsZcECLcbuhuvOAdmdW70ql3iAbVwOOfo
         jfFolII1vnd4CaqQ3udT2EwYuGhabUKpnqwAY9cH6x1YI526urhP5X/T0IsWNVmbOctJ
         KcRZuOMlVAPboR43ZVoJS0s9pCboNaou0GkTcpFzmLzRjY+e4n70JDiXd6pRuMu4XydL
         iZFFq2ImuIYCGiGXJI3mWe/oP6ZbVGy+a4fx/w8OLHETJMZInCEmx8kjPt3jkf4RTXHq
         vxBg==
X-Gm-Message-State: APuU4Z+r5+bJu1Iww3cG92mguYnsJUYjmZqdgVeqj6jbEUoi5HtLDDny
	0x/igdRGx6cezGp4vRddzCPUSHgk/yL7ZspxJWH0U7faN60zcKwBsxBdEIAeyQ==
X-Gm-Gg: AZFdTZeGr5wLe8AqPA1Rr8zCf3Xl9ukTtTHWvd2udbYV3sTlXOI4rsPct5rJRh5EOMi
	buq/I36SCJFRY/NdahcYzc0n7NY9aN8/8jxsd0L932++wLax1aFNhgrLWuT/fg7FN+zPY9tt+8+
	s6EVmhDWkdLilquWi2lYOfvinhBb/r1FKd65fkZ9qws1M4OVRS8sgG2uol5LvjjT+Xt9p14k1E3
	1WyQ7G44BRCruCeNT76gvytYTJQxYX98cNRkfLIYvqLuj82issp8bB4LQDQ1vMxYbIYxtLDMDMx
	dwAeT1xNjo1fGUtgOGmBy6HqWyb8PjTJm1fKRJxAYt20uQKeQLoQziM3WIiMp/U/tth5XmTSrMu
	0e0RC+zkDFRNMHLFBuXUf5zTPuVdOlw1mES7t9B3uKsTHmmY6H6iJ8y+qwxMj6RKTI69YpfRkCQ
	ad4Yu+GUtzwx+0ZSkbYOyxxcMXSWgM2reJy0d0ViP7KxglJIKYM2GDzu28FPVF51Yjs7FnV1hyX
	4UOSR6NITtb4Rws4GZwiZ00/U9sQjBlebdESikZvrjFTG4PbrJWQjjEJTcgJPhCYaofDvXvN7nt
	i7gj+57yDRHtboJXQ055EJzilwqTtcbXxlOmZg==
X-Received: by 2002:a05:600c:b96:b0:4bc:7c4:2361 with SMTP id 5b1f17b1804b1-4bc07c423cfmr3320905e9.2.1796677459118;
        Mon, 07 Dec 2026 13:04:19 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b07dsm25841032f8f.30.2026.12.07.13.04.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:04:18 -0800 (PST)
Message-ID: <eeb68de2-5136-4269-ae20-98c34f9e01ac@gmail.com>
Date: Mon, 7 Dec 2026 23:04:17 +0200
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
Subject: [PATCH rtw-next 2/5] wifi: rtw88: wow: Add firmware status check for
 8051 chips
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
Content-Language: en-US
In-Reply-To: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This is necessary to support Wowlan with the 8051 chips. They use a
different register to check if Wowlan got enabled successfully.

Tested with magic packet and disconnection with RTL8821AE, RTL8812AE,
and RTL8811AU.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/reg.h |  1 +
 drivers/net/wireless/realtek/rtw88/wow.c | 27 +++++++++++++++++++++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index fc717ff603e3..d73216f31e43 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -574,6 +574,7 @@
 #define BIT_RFMOD_80M		BIT(8)
 #define BIT_RFMOD_40M		BIT(7)
 #define REG_WMAC_TRXPTCL_CTL_H	0x066C
+#define REG_WOW_CTRL		0x0690
 #define REG_WKFMCAM_CMD		0x0698
 #define BIT_WKFCAM_POLLING_V1	BIT(31)
 #define BIT_WKFCAM_CLR_V1	BIT(30)
diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
index 9de9144e7e04..5df94ce047f8 100644
--- a/drivers/net/wireless/realtek/rtw88/wow.c
+++ b/drivers/net/wireless/realtek/rtw88/wow.c
@@ -309,7 +309,7 @@ static void rtw_wow_rx_dma_start(struct rtw_dev *rtwdev)
 	rtw_write32_clr(rtwdev, REG_RXPKT_NUM, BIT_RW_RELEASE);
 }
 
-static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
+static int __rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
 {
 	int ret;
 	u8 check;
@@ -342,6 +342,31 @@ static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
 	return -EBUSY;
 }
 
+static int __rtw_wow_check_fw_status_legacy(struct rtw_dev *rtwdev, bool wow_enable)
+{
+	u8 status;
+	int ret;
+
+	ret = read_poll_timeout(rtw_read8_mask, status, status == wow_enable,
+				20000, 500000, false,
+				rtwdev, REG_WOW_CTRL, BIT(1));
+	if (ret) {
+		rtw_err(rtwdev, "failed to check wow status %s\n",
+			wow_enable ? "enabled" : "disabled");
+		return -EBUSY;
+	}
+
+	return 0;
+}
+
+static int rtw_wow_check_fw_status(struct rtw_dev *rtwdev, bool wow_enable)
+{
+	if (rtw_chip_wcpu_3081(rtwdev))
+		return __rtw_wow_check_fw_status(rtwdev, wow_enable);
+
+	return __rtw_wow_check_fw_status_legacy(rtwdev, wow_enable);
+}
+
 static void rtw_wow_fw_security_type_iter(struct ieee80211_hw *hw,
 					  struct ieee80211_vif *vif,
 					  struct ieee80211_sta *sta,
-- 
2.56.1

