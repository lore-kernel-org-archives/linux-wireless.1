Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527478;
	b=xAdFyjHM7d2To92iawOtupXrUKKIr8rHBpcu/oQu/55PbeSOqSdeOGGLP5yrpxMup49j
	 AKVSqR7xXKeN4VJMb3Es5FQvqAskxn2Tz0FM1jw3Q95i+MFJKmhVoYwcbfZauuqlRL+kF
	 1b3ab1zhrntS38eU58uJ4A6nAqZmHL1NM2QEB7wnhazCPKqT7PaX+vN7CqTqM1aCAPshI
	 HzH0QdvLgxdYJyFFJ4aA740YjNgNvGsMpfm7XmmCHILYzIa1TTNjtT2+c/ItT4GevWxl5
	 zVwudW/JKnk9TSrq4420xcWA/nI+DzPQVSIzs2fqRJHFM9EfBcbTMpMJWR2+nW/dWZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527478;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=7WyZ1LxK9bvWk9InAuHfZK2I4K8gKONbv+aAYBdXOZs=;
	b=UFWfRPm5nMZJYuu+F5iXX53Pws30Ly2/mzkHbK77wbqqattOZDAFWctsO5a/lM/jxUUR
	 p2huirbMo7iwjJZLPmqyIHuYMjFsBbI0raxuNNIPCRcRd+riLE6r5n/BXxvMNi9erYLe6
	 UEVqhoYounYDRNpTSfzpK8RNWyhoPHYJKJF+F2uLUFxqhWLXgr8S77dr+uFLE6lJpNKgt
	 cT9ZIqGwTLCtKrX13HSeALbLF00R59MDfms4WJXioELcoGHSnssmOq8bg8Pqzwp/4Xh2I
	 VH+1wI78m3ER61cx8y/FSk7eKcdFyWGjTeSF6yOUO1C5NZPo/Yaj6YlTOYcm4FjWnDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=wkQwNM2e;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3236B606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 03:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3236B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=wkQwNM2e
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B63OXUc84057846, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796527473; bh=7WyZ1LxK9bvWk9InAuHfZK2I4K8gKONbv+aAYBdXOZs=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=wkQwNM2e+T1OSZMV9sZChuDVPxHPuq47qm9K+2INtrgQ/7U4IQpq0lzL9qBhbRS+2
	 lsQb+5xL+4mALIn5ixrYr9PsnYBjBNITdZQ//QTom645XedWQKwhEX7zvE1cKRk9/I
	 oB+dsMCIQvOCWCOPgHkLKbVY1P6ns9BLHwtC1nHA3FW+T6Lqo5igayyxJt7FL80cBu
	 Q9XuE1iw/vUkdPDSA+/g3LZ1G6XOa47aRLRKxvWkFQP/7K6k+8+NPIfM/8bDCO/I+v
	 Pr2UAoesdaseMRcmx+v3kNEeZdHPqHIlA7gyVkwSa0A/TvNR+q8PFZ9Zn1NXYeNGfp
	 x666I8M76lZBQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B63OXUc84057846
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 11:24:33 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:24:33 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Sun, 6 Dec 2026 11:24:33 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: Ping-Ke Shih <pkshih@realtek.com>
Subject: Re: [PATCH rtw-next] wifi: rtw88: Iterate stas non-atomically in rtw_wow_fw_media_status()
In-Reply-To: <7c0b56be-d941-4fc8-b1c5-999d0c254d6e@gmail.com>
References: <7c0b56be-d941-4fc8-b1c5-999d0c254d6e@gmail.com>
Message-ID: <3569fefa-e06a-479d-a942-eaa27b123903@RTKEXHMBS06.realtek.com.tw>
Date: Sun, 6 Dec 2026 11:24:33 +0800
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

> rtw_wow_fw_media_status() calls ieee80211_iterate_stations_atomic() with
> an iterator which accesses hardware registers. This doesn't work
> ("Voluntary context switch within RCU read-side critical section!") for
> USB and SDIO because register accesses can sleep.
> 
> Use the non-atomic rtw_iterate_stas() wrapper instead. It needs
> rtwdev->mutex to be held, which rtw_ops_suspend() and rtw_ops_resume()
> both do.
> 
> It must have been forgotten from 78d5bf925f30 ("wifi: rtw88: iterate
> over vif/sta list non-atomically") because no one tested Wowlan with
> USB devices.
> 
> Fixes: 78d5bf925f30 ("wifi: rtw88: iterate over vif/sta list non-atomically")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

812fed4d82e9 wifi: rtw88: Iterate stas non-atomically in rtw_wow_fw_media_status()

---
https://github.com/pkshih/rtw.git

