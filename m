Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720835;
	b=lwd4FOz+tq7asXw18cRWBJDp/PU37QZWApugWDaEKusqDUV5iB/kpyFSbIhf/spLMHaG
	 iaZdsIuVdt3d0NVF73UFm/IboKiVyfFIeA9yO+hwFsADlNp9+veWKJ9enk+VsoNUgRMnq
	 0uimfiViixWeB+uZ6kSLzb0KTmNkPNonhASeBjRHq6w4BI1FD9zi9uN1cZbluuYf1SMal
	 OeNfirOnZt2v6i/rmG9l3uiI1sn8G+EklA6JVDvwqGo6TlxfB1q7D4civnUTx/dkt6/2B
	 ceQPYcoIjY6rRA5RVskIMH5DAfubePTwJM00cPPkE8QX0HUphfRb7EaT0m3Kgdaml7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dl63xCB9nYqf5cpa/xxRaSzsSROi0aeitAffBUWIbxo=;
	b=LS/rYwH6+3bLSwWWWKbP8pn8S6xDturjlCw60zuVhU2lCvN8o6XvhlGiHm1Nf489Av4f
	 ToENCxwP82FudUvSXkx0Dh17453TB1O9JkWnkMvDSnD8pNfUW7Qvrjn4kv7G6z+44r091
	 fRzRe/CI7Z7R65N5tWeRd+ux9zzD2S2U9m/aaNS2zoGDkZ+43wMbAKOhVw3oxqggOy1JM
	 JtFtX3tPCD/TDbJe5wwIV9l3TbFV1tFqEIlsikACBNFTprEBfC6q26zzs+/3vINyDLWG3
	 tfFDwskeW4F/0WsMRgMCv8ttDM3ecLWh7lJpAjDa/iZEed+g/TjkwLCDHPhBGmorbcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=neUNm8tq;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86DC606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=neUNm8tq
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so73782665e9.1
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 04:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798720833; x=1799325633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dl63xCB9nYqf5cpa/xxRaSzsSROi0aeitAffBUWIbxo=;
        b=neUNm8tqgIlF7TPIkI7O8C6TKAGbV3uqU72BD2ER+cvArRL/zsC3soRtbRUvpkPWlq
         3u4ctT+7eyAHaM9vyN0MeY1hLz0GPgUyXaGb+pvDizS1Yv7i/KKE/LB8Os5iyQKx8vFA
         IOUxYP2gd8zNe0/b6VB8oqSqcSFhbu2AkDI3TgzeasdIWa8m4yNoLh+oWhGEppQn5/2e
         4aqMFA176HzTEARG0mgkIBGkh9Oi3zMv/tIdCyzYdYwaE6nBNrjhdksJBES85YTFVBli
         C6bHq+Rp1Ba9U06v3Dj+73c8a2nNKTHyF1XScFvpl08c5Tqy1WZtaRvOWZf0ZJPwiFZa
         qOWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720833; x=1799325633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dl63xCB9nYqf5cpa/xxRaSzsSROi0aeitAffBUWIbxo=;
        b=0HYKFieApXYHMmQXojM1lCZsDnbIuuWkx6RVc9UM8zuOYl96beeUhf8++Ng8nXA6KG
         6k1cOZD4I2pYi10BGU3RnT0A3L62OKLa/n18+FPRGD3hEH0doVU+khhPyu1bT9Kz6+VW
         WSWs2tEhLHPNFxSpfqDuVvPSqphNHdlpYxNlweLCGZWTBkuIvAm9UIXdN461+q++OkbU
         GteVUWlAn4v4ZtLPlwLgeHsjL3s7kGs//w7k7KyTNE1ezP5Q5riO0DgoJSZx37pqWYU5
         G9Vxz2hF1trXc+nLJqRC3vbAewQO6LBx0F7gczFsDd336WNw5Eu0B50uWSzV7bTigHl6
         M6Sw==
X-Forwarded-Encrypted: i=1; AL+hErHZ+voAe2Q//5H72i/Of8NyuMO3SRl0k8u7ifMmWH8ytypH742UJebBvaz7XbA4PdK5JuWC9f0rCb4sMU/FcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXWQzLv5OVTGRKdDKib9ONkC0tFXyVg3MPIuSY7qYPILIVrvQk
	FZlvANZg0zAo+bnmtdNeZHYX6m3f5US8EMKlyL+f5lslq3NvkvZrtObc
X-Gm-Gg: AZFdTZeXf3YaXnpfGmZ10UdlCzj4w1NE7kg874Sa9Tp1YpMCVTa18C4/sfeKXSV/SIw
	uGAmaMla7fCtkraf5lDHbh5bTYP26K7HD8kE/WAbmV869Uc0CIpRIqO2GVgKk5Pul1bvNAQjyhs
	VBewiGm+VBQWctpgsDtK4Y9LMLRpKESiz5QoYr3PdHjAd3+4jNL5EfogPiEnVDzOwRyseH7Cncp
	gMQzUdYh36z1hwIacaNaCeXMiK3Iqvt4bNcERDU5tVCUHwiGuXLT8TkM5vCKcQHMIx4B3KEV8yu
	0ZAyfGgfVLgZWjezbgqk2ZHqpn+jbSvNn25MnFfCVvxlNmJjN1vRW1yshwKSj2cEWczIDaS1ZGY
	36zh00XQnIdTdi5mn5dKn+OG3tWmk4gHW34hfhZbfOO+t3ujZDNR1FBNyc37SByD4MapMeMcf4D
	Sk1fXsEoTfXd+eFvsYyhuBzFg/TnnS0iSSuzDmeqFR5rtg9P5o56iHsyxe7bCXDlB4GCK/9t8SW
	DQxr1b9TBZKjYPxa6Uq1ZBNKRu9d9yiqdVUe/hVy5MEScUK/W+tiOkpwWlLYjz8I3KbgrlcLDqr
	8M94f026Eu4fSjBtFaUtuhB5mUVWH/Soq7mHfuxdnHWcQk99tOztYXau30PbLx0WBzQNZcGSPCU
	=
X-Received: by 2002:a05:600c:a47:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdcf8a1f4cmr471076795e9.17.1798720832987;
        Thu, 31 Dec 2026 04:40:32 -0800 (PST)
Received: from malek-lenovo.lan ([2001:861:8c82:e400:38c5:4056:1754:1e1a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm1014125625e9.13.2026.12.31.04.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:40:32 -0800 (PST)
From: Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	abdelmalek.amirhassen@gmail.com
Subject: [PATCH rtw-next v2] wifi: rtw88: 8822ce: disable PCIe completion timeout
Date: Thu, 31 Dec 2026 13:40:23 +0100
Message-ID: <20261231124023.7090-1-abdelmalek.amirhassen@gmail.com>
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

On a Lenovo V15 G4 IRU (10ec:c822), RX DMA can get stuck with a PCIe
Completion Timeout while the CPU uses its deepest idle state.
REG_RXPKT_NUM stays at 0x00080000, and WiFi stops working until the
interface is restarted.

Disable the completion timeout, as the vendor driver does. With the
screen locked and off, RX got stuck in 0 of 5 test rounds, compared to
12 of 12 with the timeout enabled.

Debugged and written with help from an AI assistant (Claude Opus 5.6).

Signed-off-by: Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>
---

Notes:
    v2:
     - explain the reason in the code comment (Luka Gejak)
     - shorten the commit message, add the PCI ID and mention the vendor driver
    v1: https://lore.kernel.org/linux-wireless/20261229143606.30022-1-abdelmalek.amirhassen@gmail.com/

 drivers/net/wireless/realtek/rtw88/pci.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 6e715f67c..39c040a71 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1526,8 +1526,9 @@ static void rtw_pci_phy_cfg(struct rtw_dev *rtwdev)
 
 	rtw_pci_link_cfg(rtwdev);
 
-	/* Disable 8821ce completion timeout by default */
-	if (chip->id == RTW_CHIP_TYPE_8821C) {
+	/* Avoid RX stalls seen with PCIe completion timeouts. */
+	if (chip->id == RTW_CHIP_TYPE_8821C ||
+	    chip->id == RTW_CHIP_TYPE_8822C) {
 		ret = pcie_capability_set_word(pdev, PCI_EXP_DEVCTL2,
 					       PCI_EXP_DEVCTL2_COMP_TMOUT_DIS);
 		if (ret)
-- 
2.53.0

