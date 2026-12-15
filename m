Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368561;
	b=cW8oRR0bmvgA34XFnA+JZmQgNMTPiUozDUGG0fzlxvZRvWFzjhvNeBbFaYPJdRI7MIGk
	 S26NFJ20G5XTymArpABBH21DsXkrQut0McHWbQ4jStgH+OMTtwWbJWozq9z/0KJ16T7r+
	 UYiKunzYroTk/TZBPFXQQ0fIUx8wJqf0J2UG7F5L2A9EAniMAaqAr0kAjn32OVFZnH0HE
	 eOx149YL+HeTsqkNf4DvJuC13MeXqxup6E89Ytdvx48o2HrgCDfdFe0TvT+vouel37UtP
	 UrCQpHjROOTXsQ5aCC+oxC72rajDfpTwvosYb4HHvlHvmnpgvGIg1QEuANU1jjTlC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ytboh6TzcTLda9HBhy01W9FZAmTvyLECgNkK4QRLC1w=;
	b=X1vo8yPh77nVD/HBF9FKA1wvYH7S4KXlNB914amDQlou1F3FsZn5GqI28fWsCO21j6BY
	 Y8FuRntKIKENhcbCbUzS4Dz+o53lo/m95EVkg966MJn+KMVc1fIWg5NmkzhSQUo2M0gzY
	 oQXx7hlbZl/htN4WBMfHOq3IQJ5dXCBLdQMRDRYtf6sWlHvDWGOP58BNFtReiaOY+QH1Z
	 LvU1D45ZYF43bFhxf/ifEw8S4fHJLbrOdPYrbpDcdtJ4uk8lJ+h22jhPoKPR3uvkRRHL6
	 HfAeyd5VL+Dh/8iGGDW4gJ/rHtfrQuhn1Rqz3uWcFWAhU8+GoqKDb7PkI41EdEjLhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMcu324N;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FB8606A686
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FB8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMcu324N
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1020511f8f.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368549; x=1797973349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ytboh6TzcTLda9HBhy01W9FZAmTvyLECgNkK4QRLC1w=;
        b=JMcu324NhXyghLfxIxPvMlfOLmuI0cU64/GzmcHtfZ8AE+sgK0zLkcqsLxwYNsOA2r
         HBsgDgRVJo14fEG67jNteiXM02W9M0aho55W8x/c8e2JbTRom27SW7ZvTTzfXLtkAhu5
         Wuwk8SduIyVEqidp4DBfTWwXBPwKoSEj4ZsdCHjOh41KakX7A53Zxh50pCek5j3QSaTa
         DNIpELzFB3kZGXFQdvlXXil+PB1nznoFeCKmWOX3HUBIlbf/urEDq5sXOJExWkJqNWYN
         HxrgwpgzjmQlonEVs3ZvHRHlmJvmeWfZPFwXzKmEUY8a0Uh5jXpRg+ZvdxLeoDLZQ0qW
         kgmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368549; x=1797973349;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ytboh6TzcTLda9HBhy01W9FZAmTvyLECgNkK4QRLC1w=;
        b=aMofzxJx6HLDQGm+nbGinZdlbiG9g/coKyxEG/K5MUN97rCJ9Jm8/L1SnhczOTna7D
         oSASSQdwTdGzicAZ0dDHlWhEhvvVBgnUNz9BJE0O9+rIMEj/qheZUeaGyUPwTSV13139
         taWWU7JLMj7qyvZbypkr5itq58cxiRE8xx+R0AvlKHbpMx7EM2i3ObHqaA8K9TmP1IZz
         K0u/b3p3eKhdyN+su8ouV/LEhl7p90+qx6NHKtrVFC8o7nW7ALjcJ12w67i1nPJd2uSo
         1aEsKKFP0lIyksOK40KSspNizCNIaalm7kSYS6iOwDKpzHqpoSp7rXyUtXekOaUny1JA
         9Xlw==
X-Gm-Message-State: AB4q+uGKYqVYklF3pD3Wo5AQPE2+GwppM4XNrsunsJViNOiTsGW7YNZl
	BVNdVL0iAcWwuki8gSJYO6duxCuy/2gtgkcilH4n1v1yiXz1XoeWAWSG/a6vmw==
X-Gm-Gg: AZFdTZfumZGSqZHl+nUf7p7Ei+dJRVITP1LCdEJRPlHXhenVf5y7FPOXqOfeEV4TwXa
	Dy/UW8QlKwY9EeAlaWyk3kpelhB7G4q0u63fSNLSkLC50V1K2ZmJJe3nWuisjKZsPjc6feex1jB
	MEKL4u/wfbkJXvaMksIp6XZOvgAmGsMc3Vh2aQSAPa8aHtk9/pT6NvHWnM7IdFSN3aitlflju2h
	r1Thd0wbv0/wo1axUBJUR8ObUg5xdfRWQvWv2Rv9UhN/jYhnwiSxJlK4DMUD+pxZTtx1uwhR74S
	9XX2WBXb0SuZtGShPAK4QwPS9Hqg4bATxYktj64iLMf2fqZj2RsNG78zFJTFQMvmI4PAXxJQNDT
	G65clftyBV3uosge7bvPBzzGnwmsVfeBfeP4QNz62rNS9/kdJSdyfT22ZHzhudRo7WuDJ65If4K
	acvuHC8yhoh4EK2hvcxVpRBBP6NnQZHqMAnjFQwbPlLsfcjDKs6zdvoRFHu/B7pdEhe4M4OhSDE
	FpN3p1EsruyEA4kPVi/7XZdSrWmOA7BW8G8nrqOf9TTrB3vBw/HjXviN5+a1ATG7Xkw9ZJEB34j
	dYpMRVYNE6J6+UlImdoKWCYVeToE4JYJ/Yq2Y+nKkbuwh6Wd4CfUbrEXcz0=
X-Received: by 2002:a05:6000:1a8b:b0:4e1:d343:2127 with SMTP id ffacd0b85a97d-4ea7bfaae22mr182135f8f.4.1797368549066;
        Tue, 15 Dec 2026 13:02:29 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm884998f8f.9.2026.12.15.13.02.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:02:28 -0800 (PST)
Message-ID: <6a1208b9-a899-4c96-8ec6-63082b4070c0@gmail.com>
Date: Tue, 15 Dec 2026 23:02:27 +0200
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
Subject: [PATCH rtw-next v2 1/5] wifi: rtw88: Enable Wowlan only for PCIe
 devices
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Language: en-US
In-Reply-To: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Currently only RTL8822C supports Wowlan. Most likely no one used Wowlan
with its USB and SDIO variants because until 812fed4d82e9 ("wifi: rtw88:
Iterate stas non-atomically in rtw_wow_fw_media_status()") it would have
resulted in a warning about a sleeping function called in atomic
context.

Now RTL8821A and RTL8812A are also getting support for Wowlan, but the
USB code is buggy and missing some bits to make Wowlan work. Advertise
support for Wowlan only for PCIe.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - No change.
---
 drivers/net/wireless/realtek/rtw88/main.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..b7d59dc4dc26 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2329,8 +2329,10 @@ int rtw_register_hw(struct rtw_dev *rtwdev, struct ieee80211_hw *hw)
 	wiphy_ext_feature_set(hw->wiphy, NL80211_EXT_FEATURE_SET_SCAN_DWELL);
 
 #ifdef CONFIG_PM
-	hw->wiphy->wowlan = rtwdev->chip->wowlan_stub;
-	hw->wiphy->max_sched_scan_ssids = rtwdev->chip->max_sched_scan_ssids;
+	if (rtw_hci_type(rtwdev) == RTW_HCI_TYPE_PCIE) {
+		hw->wiphy->wowlan = rtwdev->chip->wowlan_stub;
+		hw->wiphy->max_sched_scan_ssids = rtwdev->chip->max_sched_scan_ssids;
+	}
 #endif
 	rtw_set_supported_band(hw, rtwdev->chip);
 	SET_IEEE80211_PERM_ADDR(hw, rtwdev->efuse.addr);
-- 
2.56.1

