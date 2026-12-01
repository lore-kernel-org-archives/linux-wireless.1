Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114141;
	b=hihR1fiZhuEUreAEf75yp1uERVwYsliyvan4yZ0EUE+zMTLplv27SFaGoH/mwQJRYUZy
	 eZYSzUfKlGKV0GC7rM6G+nUmjyLPxfUHBWcIdYu4eRCEXNS4db9wRvQFoKTFYxsen1r+r
	 kWh2qlwDMfg56kPECYdTn90VmW7zSjIiN8vdPoMGbRNm4F6dhcv65T171zfxbKYnNCjJ3
	 uOFxcyvZK2Taw0Ziq4qE+wQHtGRQhic5nO51tx8SBDTxl8wIe9cQHbQ2ZHURTihP07l4a
	 19xLW6SxrR8cTbGoXZkZRx881ZynbRypuaYAYquikp3cXP+8fF8qzwUoFkSu6N6wLSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114141;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=RYUO9WihLwHj8j3u1Gg3GX/x0K/z1PmZshJgZ9DOlvw=;
	b=M9H5pZLDaam2sjIYrSzqWjk6ihRv6OWjKRnty7NlScbv+qOLTXQmqwJ8MKjTEOU0NjJ+
	 U+GYsYD9xLIepRdJL1WMHQ6gGiiyoTgl6u4/a2kuqf4REny1unYwZgXatFpIQ0spV0g0n
	 ZNy/le6imtgi1hHTCRB/ldF48oz6PRj5XG5NGQFmnctSNpmRNxoOOW7I+x5CpmGpLUaIk
	 m5k939b54nMrgBRLL99W+hhtkOVzRxylLT+tCbg2CN0jnDTMsdgdRkqMx9KLDIv0mP5zJ
	 dS8bKacLOmawcuM1h9PjQxwyBt1kWPY3Tcx78O0G6BixtKKW3MXq/hrJS6wFTnnA8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HUJ184R6;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD95606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD95606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HUJ184R6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B18ZavF64097284, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796114136; bh=RYUO9WihLwHj8j3u1Gg3GX/x0K/z1PmZshJgZ9DOlvw=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=HUJ184R6aBvfoeNWng8V358EMwtEdl4PEM9TaQqAx3ZldHeRN/XkfC6D/iRaaxgtL
	 kfwBxm/WzfWdaoCxAa64uOPyVYpWUKacd1o8J6xGPS2ToTY6jyc6JUcROTxg+5Vs4T
	 NCaHhw6jejEYh64WKPTfBMzNTa3pBKRSYubcGgf0aa+xZXsWoF/KeABdxy9SBPjslg
	 1RrfxAKK5E4TskdF6fydIjFMAyUJEb2uAau+OZAiVvf3K+pFYDT8gKahodPqYtXuvT
	 CQrUaEQp2coWTUrVxz7lrhI1A+T9HVYApY5lelq8BxcSTZ8UbBSfcAA0mylA/eDXdR
	 tGzImKBEtU6xw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B18ZavF64097284
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 16:35:36 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:35:36 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:35:36 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 16:35:36 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH rtw-next] wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band
In-Reply-To: <20261129084438.57812-1-pepe.schlehofer@gmail.com>
References: <20261129084438.57812-1-pepe.schlehofer@gmail.com>
Message-ID: <163e235c-7348-474d-93ce-182fc4ff1999@RTKEXHMBS05.realtek.com.tw>
Date: Tue, 1 Dec 2026 16:35:36 +0800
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

Josef Schlehofer <pepe.schlehofer@gmail.com> wrote:

> When ACPI disallows 6 GHz, rtw89_regd_setup_6ghz() frees the band and
> its iftype data with kfree(), even though both are devm-allocated.
> Devres then frees them again during device teardown.
> 
> Only clear the wiphy band pointer and leave the allocations to devres.
> 
> Fixes: 145df52a8671 ("wifi: rtw89: Convert rtw89_core_set_supported_band to use devm_*")
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

b54406f99ed2 wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band

---
https://github.com/pkshih/rtw.git

