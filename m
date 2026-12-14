Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.23.53.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260260;
	b=KS6wVHANqr8Z9ucsvMavgtbMc9VM1OZ43w1NCrmtPWlRwbGgFsjkGSp3mRHj/BvpGEM1
	 71/PBgN17wHOtDw9ONeEn6W4Yd5cVv4Q+E01eROkHz4RqguKTbBWwGzPSUepm0wXRUXYy
	 ytV2UM4QR4siIqzj1ke+kWxzii/kqVl5o2DzJzxKFyTsB9ptpA4QlVXJI43N6M94U019R
	 cWY34NKwqa1qdEZBFZ7imnSyAAxayNrET0oYpzjdyAQKqq/OuYVVHpvyucTEU0eStEM4r
	 CcsT/78j0KRRZj5PFUpMsDu5259xqb4ncWroeAbDioc6R5skkW0uvbk51Tib0vZ2UTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260260;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Cc:To:Subject:Content-Type:Content-Transfer-Encoding:
	 X-Report-Abuse-To;
	bh=d9GdJ1bEdhUHY9tduBH5BjHvx0aeFrI9+cBsKmojJvQ=;
	b=45UWAW04g7i1PEUYS9UgeHSRUpRfbrtVVch3m8F4UY9i5r9kO+JClUt3pEN0qm2DumTW
	 8QUtgjZTMFViOYPvxqfX+C1GswmSo1cfLjJPwMrzJRi3yz9Eh2P5tCSOFIzgwstZ4gTkl
	 mO55AZXeF0d/TLup/PFwCg8kCCQO4EoXjoxbHUWCtlXQXBT/6yp0/k+bjmQUmOGSaJSGy
	 2hPY0jKKBCCxXaG13CNJY3gYaVT4lANG1TTi3/sPb/+FlY2Rp6sMcQDaHo+k6UmzKNWDe
	 M2sIJn5eRcjCS5Rapgh5KNBSd/r7hrrvoxoHOxwHZ1HyAh8TS/Fm9DUfVfN7UfPmCSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pnscripts.com;
	spf=pass smtp.mailfrom=pnscripts.com;
	dkim=pass header.d=pnscripts.com header.i=@pnscripts.com header.a=rsa-sha256 header.s=default header.b="ar/HOOcO";
	arc=none smtp.remote-ip=198.23.53.155
Received: from supremecenter.com (mail-c2.supremecenter.com [198.23.53.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2A9606A329
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pnscripts.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pnscripts.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pnscripts.com header.i=@pnscripts.com header.a=rsa-sha256 header.s=default header.b=ar/HOOcO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=pnscripts.com; s=default; h=Content-Transfer-Encoding:Content-Type:Subject:
	To:Cc:From:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=d9GdJ1bEdhUHY9tduBH5BjHvx0aeFrI9+cBsKmojJvQ=; b=ar/HOOcOKkTP3ch2kypGrmyw+g
	9TlNXPiKlfNdLSuVM5jYOmo2KF5fZU0tyN2OodftrX0Q7VszX5aRsbIJBzFx+p2SwBMmpzwSPXQ88
	OXvLe+Rc9FgeV+Nawc3OhhHRjdJ5b+/msqu/JJw67BaZu6i8DXvFMng6DNX7qavdB2aU=;
Received: from [46.232.159.162] (helo=[192.168.0.29])
	by supremecenter.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <office@pnscripts.com>)
	id 1xd7Ua-00BxHS-23;
	Mon, 14 Dec 2026 14:57:32 +0000
Message-ID: <9352ce42-0584-497f-babe-5d52c9c91984@pnscripts.com>
Date: Mon, 14 Dec 2026 16:57:31 +0200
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
From: PN Scripts <office@pnscripts.com>
Cc: linux-wireless@vger.kernel.org
To: Ping-Ke Shih <pkshih@realtek.com>
Subject: rtw88: 8821au: USB -110 timeouts under sustained download, then
 rtwdev->mutex blocks NetworkManager
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Report-Abuse-To: This header is automaticly added by supremecenter.com. If you clasify this mail as a spam, please forward the message with all of its headers to abuse@supremecenter.com.

Hello,

We see a reproducible hang of the in-kernel rtw88_8821au driver under
sustained full-speed downloads, which then blocks NetworkManager and
other tasks for minutes. The only way out was to unplug the adapter.

Hardware and software
- Adapter: TP-Link Archer T2U Plus, USB ID 2357:0120 (RTL8821AU),
  USB 2.0 high-speed on Intel xHCI 0000:00:14.0 (Dell OptiPlex 5050)
- Kernel: Ubuntu 7.0.0-48-generic, firmware 42.4.0
- Options: rtw88_core disable_lps_deep=Y (confirmed in
  /sys/module/rtw88_core/parameters), Wi-Fi power save off in
  NetworkManager

How it happens
A long HTTPS download at full speed (about 7 MB/s) runs for 5 to 10
minutes, then:

  rtw88_8821au 1-7:1.0: read register 0x4e failed with -110
  rtw88_8821au 1-7:1.0: read register 0x60 failed with -110
  rtw88_8821au 1-7:1.0: failed to get tx report from firmware
  rtw88_8821au 1-7:1.0: write register 0x4e failed with -110
  rtw88_8821au 1-7:1.0: write register 0x60 failed with -110

The link is lost, and about 3 minutes later hung-task reports follow:

  INFO: task NetworkManager:1443 blocked for more than 122 seconds.
  INFO: task NetworkManager:1443 is blocked on a mutex likely owned by
        task kworker/u16:2:49.
  INFO: task kworker/u16:2:49 blocked for more than 122 seconds.
  INFO: task kworker/u16:2:49 is blocked on a mutex likely owned by
        task kworker/u16:3:76.

  kworker/u16:2:49 call trace:
   __mutex_lock.constprop.0+0x554/0xb10
   mutex_lock+0x3b/0x50
   rtw_ops_set_key+0x5a/0x220 [rtw88_core]
   drv_set_key+0xca/0x200 [mac80211]
   ieee80211_key_disable_hw_accel+0xa3/0x150 [mac80211]
   ieee80211_key_replace+0x3eb/0xba0 [mac80211]
   ieee80211_free_sta_keys+0xab/0x110 [mac80211]
   __sta_info_destroy_part2+0x4d/0x1f0 [mac80211]
   __sta_info_flush+0x1c2/0x290 [mac80211]
   ieee80211_set_disassoc+0x6f4/0x8a0 [mac80211]
   ieee80211_sta_connection_lost+0x55/0xe0 [mac80211]
   ieee80211_sta_work+0x6a9/0x720 [mac80211]

So after the USB control transfers start timing out, rtw88 seems to
hold rtwdev->mutex for a long time (every register access waits for
its own timeout), and the disconnect path in mac80211 waits for it in
rtw_ops_set_key, which then blocks NetworkManager.

It happened three times on 2026-12-13 (17:18, 17:50 and 19:19), all on
the same port; the 17:50 and 19:19 hangs were already with
disable_lps_deep=Y, so that option alone does not prevent it. After
moving the adapter to another USB port and limiting downloads to 5
MB/s, there were no errors for more than 20 hours, so we cannot tell
yet whether the port or the rate matters.

Questions
1. Is this a known issue with RTL8821AU on rtw88 USB?
2. Would it help if the USB path gave up faster (for example, marked
   the device as gone after several -110 in a row) so the mutex is not
   held for minutes?

We can test patches on this machine and send full logs.

Thank you,
PN Scripts
office@pnscripts.com
