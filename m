Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160515;
	b=UOETwK7XV0FybG9tWYabj/qgQbvkCrjnJ6ZTOwNedsGF+9uK/OTUWvgI2P6JBurLO2YY
	 D7z5U0bVNk7xkcDIIljTqcMJHIOpBLmmEQNb3Dguyj3IukubZtwV9B28quYKWj05OGWx5
	 cUKCKQC0mxH4cvh45X9deEYFmLLJhv2aNv51Nn8iU12fjfFYCeYisxDM0oihsrC9GRoGV
	 VlXXgiUhri7TGzUEVPZzZ68ho9RxD0krSNYocfJOFkK9KPQCTc6kXnvSXdScfO7sJu70G
	 3ZStEXyvqv6sitbx/JX9WmKgYXnDZIAWN6GLyqaerfPRGQaiUcYqcs1gYqqRmncW0DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eJwJBUuauSxAhDRw1WW/qTXqHx4yfuOoYExBkdCRaU8=;
	b=WDcpouP07LVqLDGzUFZqAhGimqprqHumWHY0Z4MQjqMREIyPHu0zv1NNeIfe73GfFe77
	 E5LuUGAQoRDSu7Lemwl8LbayiNUh0RBALTpXlMFv9Axjl5EHehxZXjfvsAaNUvkMepVwa
	 AUJIl15G/jWU6y0N/WTPt2xgOTCcxm8PLM+PGI5Jj0vIoXjZdrtjzIqhV1tuV77cIRHGp
	 0s9+djo1iA7jqs+1MZWJ2akSdjTE1lhcfMPsXdK25P9JfD18Bkpg9w4CigDQvQrqDELL1
	 JCZ/H2pdybNsR3zJSn9QaaRgHjScDmFdvz1aPR8uU/eD+l8nBjS3KuaTDJkW30PdgeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qai4guHD;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510DC606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 01:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qai4guHD
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5cc57c6cfso1193384e87.2
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 17:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160513; x=1798765313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJwJBUuauSxAhDRw1WW/qTXqHx4yfuOoYExBkdCRaU8=;
        b=Qai4guHD8B1WbRMqPZqXkaxMnnl7zS8uyFDPVHpLpF/HpNfmbReFrOuCndPF1+cmNg
         eARk/Ar6B1gBJzDbkXXkY8FxGKJlN419DaEXgVdQerVrfI/1NG7VWoClC9ralzjRBsjt
         wWr32HfvA+rUizMxoECLAYm0oES5b684CAzSNIG9qmyquyasctu4BnRkLIEoV6MiMcpj
         bg0D4erf0h053vZnVfea6puQ4TuY/Fu8xaUTpLx7T2vPyk82aEp1hdCwdsclip8yvX9D
         wmP+E0t8gXqI48UJl5lFePk0zrtRyGdy3/ha0Uz1/GfxsJFY5NjYIw2TKUO9K8gwfVFC
         SLNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160513; x=1798765313;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJwJBUuauSxAhDRw1WW/qTXqHx4yfuOoYExBkdCRaU8=;
        b=c6yCatlfWyXamxXKWATjtjNqCU4e+q0+xkwu0xB+X1sVSxh+4cr2KdwTQ9yuWDVI0B
         Gc2hjei7UfwnOdQ5G0B7+L8101lCYor6X/Jz4VZRmix1isGlgHW0nx5NHAvsYqMfc1wS
         boTVa44K9kDp7/cipvDWCUrprN+TKdk7hc6P8iAB1JGfa8I7AIytfY8DC6UZXUAwvMX7
         HqOrHznl1k2JpJjWTxbKYFcncRzDy37cEr5tqGtkRbEliVDjDTIC1osIt0uxkivIpE1p
         ZyP4K2SWV+MV5cFdWOBZe1nrZMvs6TOJMqqqnUHxlSsR2FEduxxyJ0hzhhra7aMhn/6j
         htfg==
X-Forwarded-Encrypted: i=1; AL+hErFrXinV9VxAc/ZrKq5AP5/35I9Ua19k83gZgKt8C7/1f0TNmE31sAnUqt9pS4XCvjsTVm0enxNmiI2mMLDkEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1BsoPo2h3NQNswfoE6Tpe6ceONw0zb83E0lEY0/la5m8SSSkf
	kDstn+aFuhEHtsLLUvdIFWdqnYSypIlrx+KXDYLi3C2tqAXSTScgnA/2Mxhymw==
X-Gm-Gg: AZFdTZdf+mCfgpYw+VAjvCnH4s6pEHj9VBFFKcwPGzJ7QhmhhhKC01xm253c4gPFVD/
	JlT1jKfYlcx8/eLnkF3QCsJcvpu0ur+WTh8IirkRIeSHg+MvGACW3I0+UK9NiwqR/JiJ1tAT54J
	l1n324qHOhXdEFw5hi/GLt+RH+teGdCgdpm5XfGNgYe/zML3KBB+YazCEytBfmSpTeRfzWpC/cw
	EdAq71z4MsSBvrNYvoghBmPH0pD17cgHoSMnE+xFW6KC9pavva1g0DsbLdSP4TrfNXeFMVJYTyq
	S4fnfk1U+V+xICReiGCsYTWXH4kH3nNQWFwGCMwM4FeVWKT2mCYmBWM/qazWqjTVTBjEMpP6h9N
	iBkbwTrniA7IkRuzZ8Pj8TxGs7Cg8voHhrbuykHdwjrItYC9Kueyy4GPcyq9EBtPb/6u8xFoawM
	Kp9V6JVe9ugBH/rrBik0eAZ/CdqZ+TV40AmS4tYJUr7wv9tikLe4BmAN9c1JFWPs2CGUHUxzw0x
	9/1j19N7wvLeOhhdE6yIChOc+yNO5MW/JLxuvjT8v8FqcBxZhA2LWPBHiHgULzBWgJe1kGnP50z
	uWxQIC4ehR17WmtiuwSSVmWOHSRnPZx4HNyF318IKc5AzyAnXvzdi/+s+5efIAQ1+ptudB7xmH0
	tuZkXWDtSYGP2SnE9xBGK9RYrvZw4vcuA5uWFof3FcgaSUHd8oguAA2HKVyupl3gj0aWMCuZJ9D
	SC9sKx5S20WgVGAPmd7yXM1i1KRiCgdC8=
X-Received: by 2002:a05:6512:124d:b0:5c5:8157:e08a with SMTP id 2adb3069b0e04-5c5a3cff514mr2658353e87.27.1798160513099;
        Thu, 24 Dec 2026 17:01:53 -0800 (PST)
Received: from [10.64.173.192] (host-217-213-88-100.mobileonline.telia.com. [217.213.88.100])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4c12729fsm39838841fa.39.2026.12.24.17.01.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 17:01:52 -0800 (PST)
Message-ID: <a7d980ce-84cd-43ce-aba7-9b98b2f62bff@gmail.com>
Date: Fri, 25 Dec 2026 02:01:49 +0100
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
Subject: Re: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bernie Huang <phhuang@realtek.com>, Zong-Zhe Yang
 <kevin_yang@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
 <b259e31df5644450840b49be5ca03fbc@realtek.com>
 <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
 <8c5ba139f3fb46c1a8fa4915186bef88@realtek.com>
 <0dc764cf-92f7-4093-9bf6-b063ab4193e4@gmail.com>
 <7fc4ca28d3244d2aa399262565f4b674@realtek.com>
 <8c6038c7-f6b4-47fd-b932-51b5ea26ec7c@gmail.com>
 <bedb1ba175a242b2a7484cc9f6dc0876@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <bedb1ba175a242b2a7484cc9f6dc0876@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 24 Dec 2026 07:14:23 +0000, Ping-Ke Shih wrote:
> Please apply attached patch to see if it can work to you.
>
> Note: it still can't operate in MCC mode that we are digging.

Thanks, the attached 0001-start-CAM-for-p2p-dev-from-4.patch (cam.c,
cam.h, core.c) works cleanly here on RTL8852AE (fw 0.13.36.2) with
default NetworkManager (random scan MAC on) and stock mac80211.

Tested verbatim on v7.4-rc7 (taint=0, battery, Wi-Fi power save on,
5 GHz 80 MHz):

- With this patch alone, wlp2s0 kept addr_cam_idx=0 and bssid_cam_idx=0
  while P2P-device moved to slot 3 in both (RTW89_MAX_INTERFACE_NUM is
  3 on v7.4-rc7). Hardware decryption and RX rates worked normally
  across driver reload, wpa_supplicant restart, airplane mode, and
  taking wlp2s0 down and up.

- Combined with your RX band/freq patch [1], gateway pings during
  80 MHz scans also recovered (94-100/100 vs 0-1/100 without [1]), and
  suspend/resume worked normally. I am keeping both patches active on
  this laptop for daily use.

I only tested single-STA Wi-Fi with the idle P2P-device created by
wpa_supplicant (no MCC or Wi-Fi Direct traffic). Happy to re-test if
you revise it for MCC.

[1] "wifi: rtw89: rx: fill band and freq by link chanctx"
https://lore.kernel.org/linux-wireless/20261221070818.21824-1-pkshih@realtek.com/

Tested-by: Fredrik Söderström <tirithen@gmail.com>

AI disclosure: An AI assistant (Antigravity/Gemini) helped me build the
test modules, put the test script together, and draft this reply. I ran
the test myself.

/ Fredrik
