Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364092;
	b=pXElGjqR0cVygOs0ugVWK6ZWHi+h8SsQsHGD7X0qeOh5q7A4rJJI/QcIWltQmW4fasGF
	 UGKvbEqXJseN6sP4uxHHkAnfp2Ty/v0UHlQwng1gr5udoMVeFfkyp3ktOLnD7KxfBbLd/
	 Zxn/KmPfPXv4ydfyI7te77MqX4HqYDWrmjhtFnzHADp3Kh/TEtZxpol5QjGdGlR7yBZx/
	 3EDUUOAON1o437UI+DrN8fGEYu7iAp/gXMooR71Xwj990j++QqC59hepc700nUobhH6gs
	 eHfxIUsCUwHpqwIvHCinOPzUGCGMNGZLK12GiGUinlnzEf0rS0jAgUM+GQpVLH2WYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364092;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=X2l+UQXenIJjibjGH7NLsHgDPH0cRPnrElif9r85+Io=;
	b=dMPk5MgTJY3uJBx4SyJ68vvub0H+1cr6FZeYefXnq9lPTtkPLgqSmS1YD0yLEG8mQ4/V
	 +WWvm/JFsPKj3Xsy3jeaAwY58RgfXbUdbzhdRcMmhHEaTNb6BJVwbIwfEuxkYQ51PA34Q
	 3BU0eO4Q5gsa7ndymZItfQalxCzEunq8uLF5G8tn60IckPPTrTF1sPJHLaUxOV9jQUZmp
	 nBV9OhoW/HlzbQpXLFXQuMZj3ZgXeBRhuzyuSFTR9CTuu2hcVwso1P0CCvmNOEjOU2gpj
	 YS2HH1JxcGTfDwkJXkDGTKLV4Rdkzvhoskq2R0bd7zezBHw1eV1hX29KR6z+25/HEyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TyJ9nOGU;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7468606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 06:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7468606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TyJ9nOGU
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B461RlqC2574077, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796364087; bh=X2l+UQXenIJjibjGH7NLsHgDPH0cRPnrElif9r85+Io=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=TyJ9nOGUVag5dYTs8X2OXD5UOZF2gkBpQZZnzfDdxAZ1Es2FCSF/tAaCdtUz5F/V7
	 AQcK+NvrRWoHiJDwsVWGBVs52mSL5usPEDL4EzelN9E86n42QIXiGoO1UTKmKforgB
	 JGTCNVVXEnpWR5nCOIvMnZX2cIorpBuIuUKBv0E5lSFOgSTCHAKBcZ5TsgfQhfAkCt
	 WM+NZJtmvSbUmS+MNnTXYmpxY+kl1cE2HLenNftEa68yo132qAcPeWCJQKcDxkScE7
	 EYb7kJiYmD8pt0HjB38si8htETb6bzo0oUiXdcHzhT2FrbROKWhixZNcrPRwlX3FTY
	 ezgTozkHxb7iA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B461RlqC2574077
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 14:01:27 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 14:01:27 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 14:01:27 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Artem Dinaburg <artem@trailofbits.com>, <pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH] wifi: rtw89: usb: cancel TX URBs on probe failure
In-Reply-To: <20261201202421.32470.11331.01-rtw89-usb-probe-tx-anchor-patch@trailofbits.com>
References: <20261201202421.32470.11331.01-rtw89-usb-probe-tx-anchor-patch@trailofbits.com>
Message-ID: <9e995efa-799d-4c8e-b142-71b06be7147f@RTKEXHMBS06.realtek.com.tw>
Date: Fri, 4 Dec 2026 14:01:27 +0800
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

Artem Dinaburg <artem@trailofbits.com> wrote:

> Chip information setup can leave firmware TX URBs pending when USB probe
> fails. The error path then frees the USB private state while those URBs
> still reference its TX anchor.
> 
> Cancel pending TX URBs before core teardown, as the disconnect path does.
> 
> Found and fixed with AI assistance; validated with a KASAN-enabled
> kernel build.
> 
> Fixes: 26a42d804aa8 ("wifi: rtw89: usb: anchor TX URBs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

502a82be9995 wifi: rtw89: usb: cancel TX URBs on probe failure

---
https://github.com/pkshih/rtw.git

