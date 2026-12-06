Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527235;
	b=NDydeRRA4NsEKROHvd99NJ/ihT9yGFwqUydKAg9RzKiWE2rDFSBO0ErxPzh4yl3+3P7p
	 UWHLxjIUoXMoZE2aW6I2yoValgdt8reGiwVkQzCu50AQNyYyMWVDYXaXAwBER3OpBlyvE
	 9QRP3+1Lx0ID4jnzJkEJu0B3oFaL5Tj9BlaO77nf9CN/bGSFJdF6D0oWzHztOZF/bvTA5
	 F6VWXVO8Gea1GprY9Q8NLQdSWsHZvdYYfzhphfax2LxEhzDU7LmJIBf6yJMd+a6/9bA1D
	 A2FV3483XT2AmHJijSN5pVhvNo4anh5/b/QZaYv+db+B/28bIpZUYFsne4LXSHcvlCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527235;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=nQUg0jnYgde3T/siiS/3cJSv9ZQ7PVLBn/8wy10KQK8=;
	b=Jh32YbgVf7t6OjVg7nzfsryyPyXM9UljlosDZum6b6wZIP0Qc2CLsAwSL08YdsxDMNUY
	 wsu55HH7ZGH0rRIQKCfKnYOV8BzRxbMKj9I13vaT0+a/ktTi5vTQSQKfKFjZL3xTcwSGg
	 PtIIMNVVxyNFHjlTZM1+plbF/5502MhC919fL1c+yjAInO53Br+Iz2cGiZBxLbBnXLQkI
	 EMiqi9vBVe1+XSQ8Mhrw/F/5vXBVKcYtzbJe28AojlG2LUFU1jYl5mJX2oYWGyLXjre8j
	 AtxtxWQKZ5XWi/25VnS7mSBY406w830E8QlLZnWWm9f3xY+sn3KHiq0g0Uce5wCpK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=j9+du0d7;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDAC606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 03:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=j9+du0d7
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B63KUz244056932, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796527230; bh=nQUg0jnYgde3T/siiS/3cJSv9ZQ7PVLBn/8wy10KQK8=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=j9+du0d7U7FFqQ0hDkvfV/9mnLKhvurC9q410Mcxejshwq95SFuQkC1RKXREbGDRU
	 4g/2j36wkjdyTLlm/LWSrdzRlkp9l4HgoBUdPN6vwPSnAWLnUsxd7rOv6PA3/2Xsjp
	 TdtUuiVMM9wzFI7PzGElllUNz9ry6oZ/WqJt0bgzD7ejjMkuZaPklWGFKlZAxXX8Y3
	 yBwh1v/XZA7+RaPJZHwdxkrq7Zt5FJupcLd1ko86qxLnbxOsOlM+izGNX6i90gBRZB
	 UJvaNQ2oqGfpDklwHQR4g3KRE7cJBFnoJLXW3QGbx5EAZ+//I7VCjojVbSGRtWmw43
	 yTNEEV62QoP/w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B63KUz244056932
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 11:20:30 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:20:30 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Sun, 6 Dec 2026 11:20:30 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: Ping-Ke Shih <pkshih@realtek.com>
Subject: Re: [PATCH rtw-next] wifi: rtw88: usb: Avoid crash with dynamically added device ID
In-Reply-To: <a68a9a20-6d9b-4f0a-affe-f00cb04de00f@gmail.com>
References: <a68a9a20-6d9b-4f0a-affe-f00cb04de00f@gmail.com>
Message-ID: <8b06f23a-1b47-499a-9888-735b12001c24@RTKEXHMBS05.realtek.com.tw>
Date: Sun, 6 Dec 2026 11:20:30 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:

> Adding a device ID via sysfs causes a crash when the device is plugged
> in, because the driver_info pointer is null.
> 
> Pass the appropriate rtw_chip_info pointer to rtw_usb_probe() using
> a wrapper in each driver instead of storing it in driver_info.
> 
> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

7cb862a81146 wifi: rtw88: usb: Avoid crash with dynamically added device ID

---
https://github.com/pkshih/rtw.git

