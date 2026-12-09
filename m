Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799792;
	b=GbdTK+m28AFJYHYx3blFQ6bJNZBhKat2CDyYVqdF7jTg+sDwXpFTY5RPZyxIyzBg0sVr
	 R5nGU69r/Pjw+DCs4K30yMFnvIQmPuF4do7GhWaHxKxr8qaxHwo4CWmBi/Kkmj4aP7xAT
	 uwaimLrXk/+xQh/d4IPhk/XnYaXCZEc5y5VaJzpaBvP/3aY5uZ5pLiJ7vPF2wnixwTwKS
	 QN4qeGy9urgV3Wrbp6zt2gG5knOfzGwki+lgWKTuBHaETtGM4Z8u9mmtkimGlgDlOy006
	 NjMsXL9FQAeYvOK3H9KgdcVF1KN/9KnJriQT7xGH4Z5bmK0KXfAimoSICkkcFGMzISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799792;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=R/Eq7J/uYp3N171m0aVs8ysJChI5Imosah7ashaRnWs=;
	b=0Wg7PxrDWqJtjVlzHPpxjHcF8vl9CiXA5PS+SEoEBU+r50+gHIJafYFpk0kuKrZth7XL
	 Nzaewh76YYyd3nQbpINjzzlUicoax6M2UWBDa4IOwEvk4FbJwHvpS2ieybOzXiqbUteeh
	 vr8yUoZE21/m/dvGQsE70hfNuMFdztSN9ZfeJwAg4RLn4OFDOQnHaUHtHb3+/cvq3CC5f
	 rVq9itt0YrPKzmwRwFCtBs7vLVDL03Bi2TOCO+xD2paeByAdW/VpO8/5gIV2O1pgqwGyg
	 pTwOrYRO2cuGGiLMd7C8IUYXV/88Jp4nJauwcLztz0a93QEEh6iEu0M5caukIIwFPDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Ujw4tcdU;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AD2606A685
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 07:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AD2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Ujw4tcdU
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B972VeR42549378, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796799751; bh=R/Eq7J/uYp3N171m0aVs8ysJChI5Imosah7ashaRnWs=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=Ujw4tcdUwlXsYIh+1oiYwTgiaiN/WrkgN1DA+x5liQ3HnObwWeOOpk6xWeerBUl8o
	 jLVqNCrLmZis4Z4Fuqj1irPqIeFnDqeCT45RWrYRucjYeeSMXeI1xwJC4f0mfp0jID
	 pD3JSLnStHl8l/hmUAu5foSi4EtKO2yZZPa4fAXwjBl/IwyjhRYN6o5XyuCc4UnKLm
	 xgUaU0fXpg79RpxXaZyntMPoLqqZenQnlb9aAbsloDNXhfUpUcHt2mJ66faevjbhFk
	 CgS6apY+uALUASsXXK+29nsTcs3+frwaFJg9ug4puOcpJRiG02EENT/iRMDo82KNwC
	 WG+8kVHLcZyhQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B972VeR42549378
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 15:02:31 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:02:31 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 15:02:31 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Kalle Valo <kvalo@kernel.org>, Taehee Yoo
	<ap420073@gmail.com>, Andrea Merello <andrea.merello@gmail.com>, Bitterblue
 Smith <rtl8821cerfe2@gmail.com>, =?utf-8?q?Georg_M=C3=BCller?=
	<georgmueller@gmx.net>, Shreyansh Khajanchi <hi@shreyan.sh>,
	<linux-wireless@vger.kernel.org>, <mehmet.fide@screeningeagle.com>
Subject: Re: [PATCH rtw-next v2 1/2] wifi: rtl8xxxu: keep the A-MPDU session state per station
In-Reply-To: <20261202105800.2584278-2-mehmet.fide@gmail.com>
References: <20261202105800.2584278-1-mehmet.fide@gmail.com> <20261202105800.2584278-2-mehmet.fide@gmail.com>
Message-ID: <c4ed8c52-ac9f-4acc-9f3d-987c52bbc84c@RTKEXHMBS05.realtek.com.tw>
Date: Wed, 9 Dec 2026 15:02:31 +0800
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

Mehmet Fide <mehmet.fide@gmail.com> wrote:

> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> rtl8xxxu keeps the TX block ack state per TID for the whole device,
> which was enough while it supported station mode only. In AP mode only
> the first station that sends on a TID gets a block ack session, and
> the frames to every other station still get AGG_ENABLE, as the TID is
> marked operational for the device.
> 
> Keep the started sessions in rtl8xxxu_sta_info, and set ampdu_enable
> only for a frame that mac80211 marks with IEEE80211_TX_CTL_AMPDU.
> ampdu_enable also turns on RTS, so a QoS data frame to an HT station
> now goes out without RTS when it is not part of an A-MPDU, unless
> mac80211 asks for it. The vendor drivers of the 8188eu also turn on
> RTS for an A-MPDU only.
> 
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

2 patch(es) applied to rtw-next branch of rtw.git, thanks.

8ebf9b8157f6 wifi: rtl8xxxu: keep the A-MPDU session state per station
f15b4a4a4bd1 wifi: rtl8xxxu: append the FCS to received frames

---
https://github.com/pkshih/rtw.git

