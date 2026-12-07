Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677379;
	b=n07oPSe5GQ2nsOQjOk8gR7e62Zf5QadAeHxOBwNNaIsZRb/gxxh9+u1hk4S+/IBlZGAM
	 yG0vz3yvug/SIVwxoMCNJt8iyqpQMK5aIcIju4gc6ztve426ZvUE9W0G/SbFv8YFf6+s5
	 xUw9smwXyH3vdfPwFs8txP7EulxEVt4SktBIDyABwTU1kYyumprERJvaOy3gXplaNlwi/
	 zhjvvR0Nc+B0DzLocdrPIquD1sT5U9crTGPB0Jki/SY4BqGKG0CQAzZQ6FVko0mDpKKLu
	 BbJJmUqE0suj5fMqQ1ZzhDp9H6QFhfmNZtTsTJD/emcQSjrs7xtlfy0MNkxfHcj6KdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qZ8vfIv8OznZI3ppS44WrruTTCKgOxiokzlr1SEY2y4=;
	b=Z4Nqs1TA7/e72MSj1VxeBO2Xpo+Ja0znDoIl9yf14cgIoGodyzRfQmiBLTxCsANQZgCe
	 N3vKYstNXgn/Z+S4o/rhu2vmYXuuJ3jUOcl9AhOiluxr4KOg0qJDuKAIwmXl0EH6oKSfN
	 eMHp9N2/ejnd8WI6j0B/ixLzDqpqkpM9Dk4nSL8qAlM+T0o1BM83PNsGoxsgcpUUmeviI
	 GieS6pVPtEc5JCb9cQjMrwfETBabQVZyTkkDweXZOo1mXg7pNm8U6EM5m+u2WtBRxkRiN
	 1aX7j9AsbPwRiX31V2sqHrDEmly4ne7d1E73hILSR7wugsB6QSgt/w5Q8B7dQ2X5a+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AYCBcQlY;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9548A606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9548A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AYCBcQlY
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so2842635e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677377; x=1797282177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZ8vfIv8OznZI3ppS44WrruTTCKgOxiokzlr1SEY2y4=;
        b=AYCBcQlYGz168m8b9ViCca7wLPdGYlqinf7nrRA12BKDUjyjlFu97kC39sYDvUmCQl
         qI2F7IQUOD1W6eJFHxBzwUsjoq/vBhpFino5VOoXQWeaQRbyLeVjK/eI9dU9VIWz8N6g
         /ALFNg18yRMcm1RIKdXIQSk2TYOc3/Acc7vFYWFvi1zVdsXXHJE8jHKmGFYB5wq2PXIC
         cyC6gphxFZ2hzG7ALTwm5i6dAs7/B9cr9MD69z4ffqyxoKF1dcY5FOhvMXzwMhIv4n+m
         fO+PCpyB+4waWwiqbdi92+5dLAXKQoWW3u3BuZyug8oLs9BrG6nIo8mdE49SZDNubrqk
         DKJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677377; x=1797282177;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZ8vfIv8OznZI3ppS44WrruTTCKgOxiokzlr1SEY2y4=;
        b=oCRkBfE29KJDfdQZl4Q0yHDb7UwcGvZJAd3d/uZb9gmvAHXfAsmvpaNz5X58TS4TwJ
         JMrhHJ9iYCt/SfmayNtUhbwe0LMa1k8H8+j7bNA7zXHH6gt1N4j/ZFlHS3ccBemrGpOq
         QT7XKIMeMMVW0jH3V4cqiLAtZL6mKDspU6yvMnvVjfH+HBqBvUSZrQ0i6R/gBjN+CqJH
         E7VXf/pWs/O2o+w8s3n5ujs/JmNgsZyhID/8pMvtN/ZHfP4gioam9z19NcCQLv8vcMnl
         uQEGwVwL6eqtBzYgbeZJE4vAi8lWbkgQP094ObSWpztEXp94KhyrtITVIMsdpjBBMvmG
         Wy7g==
X-Gm-Message-State: APuU4Z9iKAD5DjG50wapPxk7UpMjJ72YYedvVHYLn4cY81Pug1bwmIcL
	ZKpOU2MmA5NHMDHRqXJQWvldOYgbL+BOMEeABv2ASuIfxjbJN8N7EuVlaBaiUA==
X-Gm-Gg: AZFdTZewliZxOgNm/DEyUY1DsdbiQSC5W2PT2MrPjpSdONFdkT+isUT/6DCsvgEh0PU
	QvAJUwnTFft8C8cJl9KsdCClZCNdje60UX6KN6daKFMXt7WOtuZouFp58QhoRWRUoX0Ums13H2U
	yYy1oYZo8FdZjZMk4rmX4f5adk0TB82a951pvu2DUx2SAtDQ7YMbxvq0t6oMeNbcSuWHsrc61++
	OKtHOr1TxccmLhCrKESywoIOiZ4NTGFd40oIFtCpiiBiUrIF7G9XyAwUD5H3Xq6eQvIsgVCmX05
	jfE5zPjHjQ5xbru4YUzkSr3q50yszX2JUilhfVH6Her6Dv+n1kdsQmGGjgYEUzN5V83XabMqqQC
	9r63VfNrw68DrhSMOgdtOkcxD+rhJV9RtJ9VhO9EMStS+20rkEz31qJLhqsONvIQXd9Tq1jff4R
	URsxEcnf/srfu71MqeQ5UL3AsbXo35JAHYb5X/lodabRu8voZJXH1pnMf3NH1j+nstFgTdg7n9L
	E/ZcRxyBbfU7wdIQscsziR3lA1SgqADt9TPOGgASgU7yXk26yQnzt39vwddcHSfCMiqLU98dPiM
	aNjDWnHfiz6/HpNocWJkWVvkcBWazZN2XiXN
X-Received: by 2002:a05:600c:8114:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bc06bc0066mr15388915e9.9.1796677376940;
        Mon, 07 Dec 2026 13:02:56 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3af6dsm14912855e9.8.2026.12.07.13.02.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:02:56 -0800 (PST)
Message-ID: <21f4ecf2-8ec4-437e-bce6-a3e84d29716f@gmail.com>
Date: Mon, 7 Dec 2026 23:02:55 +0200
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
Subject: [PATCH rtw-next 1/5] wifi: rtw88: Enable Wowlan only for PCIe devices
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
Content-Language: en-US
In-Reply-To: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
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

