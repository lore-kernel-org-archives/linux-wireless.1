Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651698;
	b=lVygkDClCgfyUD40HKoSOUL11T674662UloSJymXb5i5+iIw1qr1un7TaCTnGZvmj11y
	 NR3JshT3sz3EZTIg1ifqb2cVCaU+retJT5TzcqnaSSq4Dh6qbkdNn65OQ0xw/N59sj8pw
	 Z13xzTwfYSSl8X5LX92mvYL1IL102wswjlJan+ptb57Wk6w3vc/7gSayNlCqDYIEuK1dX
	 1zdFUVz2WzBGSc2aQ8rbC3HuDDrNIFPnQ9G5Aa25rggJo5vVX7RrZXHALLTvfWsv+yizb
	 GIe9IUZhXG8U/vTGbKoQdgoGppwvGjxHXTEJfx/qS9aPXboaV0vY96SVdG9rr+f9GSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Y+g0v/pWIzCIg5+GrX3F1PJ0lsUwowWWUPc+0T+kfY=;
	b=HMCcAumtR8iamyS9p2s7oGeZr01MMI/ywwl+9+r9vDDEQVB/bOrk4Bc2pGitzerLoi6D
	 GmXi+1v+KD+ymnn0fE/NYd1LAee2OZgwwLiukV4pfajNb92VTj21ktmzV8zX9Em3G/RXY
	 OMXs2r4V6okOqCU2vKZOhBp7xcrifyWTGdM/yuhCkTUHXX/7UHj9Dsi2EMk0seftZm78S
	 c7fImOSATbehixtv0IS1hlt3G5ihAmxytJMmMRepG1WVPokk+g2eIlhwU8/CsyjBeBGxi
	 QSdKIXXtELowvi+03rpTargE5ZplF6UGVcso7PKr67yEhuuW/oG8+65YHZtXI8LpvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH6mXeMv;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6419606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 17:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6419606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH6mXeMv
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so53815995e9.2
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 09:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651696; x=1799256496; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Y+g0v/pWIzCIg5+GrX3F1PJ0lsUwowWWUPc+0T+kfY=;
        b=jH6mXeMvmjS35vJiFtST/iT5hIg+lok78Yk7n1D7b8Egdo+hgutdlcBPoqyi5KjzwO
         ePyd/Qb2GNXx0iObID4233exQBzQv7Nr9Ds7kMnayoDa782VkS15WP5wcjsQhBJxUr8O
         A7UIQtSRvMSwK8n+qyyeWcvOX19C16PhjUbJEI/2lNs6LM0zr3c38IGSVZcqTdzDcO7c
         SHvNsXZq1W2x8GojiFc0VZ+wuohfZ2NG7kOp/4lnFLkC6BUxJyNLi/V+UXd9U60TGWzM
         Mpk/y5kY6uUix7ahv2bfpl3XEwyJMsEnvp2kCVlbtPnbXKfILrCxpnKXck3Os+3tCs6W
         kn7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651696; x=1799256496;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Y+g0v/pWIzCIg5+GrX3F1PJ0lsUwowWWUPc+0T+kfY=;
        b=1hfIxopSrEBDAXdYzLeqKXLWBczTHWh7X91IeIQCovmAZff+xo2BjbaU3RjQujJPF4
         P4Oz747bA6bznIvXSX1AS2ry81rnZ8MMEGrhPVODV9ulsxunBfHn9tPUc8a6nvhLinqP
         u1x29YpyOD+W8N0geXz3ts0wronhbXZBizmJxJQr/Nl9zR7Lv5ElAug+NZDlW4mcUgQp
         3H1rr/CnKGFHPbTa8XtmoifQxLtkyCV0VYq4uMVW3G50qCpMFZyCYOTqBgJ2S2AhMjcx
         J3PCjo2BDYVmFyVTc6lsU5NlEolZAttI3GXAeGBLdRq58H5dmM/LBW1fYbNCZerAMGqd
         SwSQ==
X-Forwarded-Encrypted: i=1; AL+hErGpWSerT+8PkdN6LXNG4QV6fc+utIG978U+DFlDPo6T31ifjPA8F3H7O/RY9Z9O0DbU/KFZkQYKm7ULsH+oug==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpWxqbiNIuvh9lhDWSK3I0KffdQvaZWYql9ytwu+Kfll6Oy3BU
	aQpcvCd45HDDhYaGJA6jsM5J2VAIp1ihSg12r9VSGOhwFJhmhm+2666J
X-Gm-Gg: AZFdTZf3w6L6fqs0tG8ajacalzsWrQP8/AFDLyTFYwOMrsYQhG3ZE/Yn5rEGd+EMQb9
	j2Xj3kRYT244pQGXRTRyFjlHubn0VncvWfm9bY5f6gLLmkRV+x05mU/d2ohYtYz3JAJU9k/lo3O
	NhchzR7cJS4Szhpva8jdehxm+NfhR2LHcvWdXSz4rZhwa8f5KORvMsgXAdilHGm62uQ8PazMrhw
	LqkNM3YOpI+5bb9tQl/dNTATT0OMFkmd1N+luXBFhccDeVazwcKyMFJk8no/OJDSoXReHJ56pbp
	roSuJ5cec0EkKLzrMm9TBZ56JuK1ZKawUrNrMwIBjywTqfedHoTXc9WVV3hATZASnNC5PEy0GIx
	rODXqRoTgi5mfAtxXmJSAAw4R/nHbOfV3Ia3+JzK+JkoQl/5OpWkSDbFzjPF0B0/qVkajAUxvli
	c02OMFO1IWJxuh5jOZ1OogABRqv5OsuAC/K1y/wiQzdg1l6VPVhafEKXcHsUuJpX5mF9nIfvzp+
	6NBMcmWJFQldjvSLZJRq13VWpB3WGLIP6vUTQLoK1deB7i0rHBo2rOa3sAeVwZkG2rtFYdn4Awo
	WOK15jcFed2AWIqg1ThFgxRqiSY+wXeowuqsI3sdxLHEl0cJUhqnkvMyNAY=
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr398424455e9.1.1798651696178;
        Wed, 30 Dec 2026 09:28:16 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm1872295e9.4.2026.12.30.09.28.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 09:28:15 -0800 (PST)
Message-ID: <843c169b-bdb8-4a99-9946-a4f24b7a11f6@gmail.com>
Date: Wed, 30 Dec 2026 19:28:14 +0200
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
Subject: Re: [PATCH rtw-next] wifi: rtw88: pci: Disable ASPM for ASUS VivoBook
 15 X540UAR
To: Luka Gejak <luka.gejak@linux.dev>, linux-wireless@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <d832464c-e80a-4b68-9f41-fb60242c7a93@gmail.com>
 <3C47948C-8AE4-4E9A-8921-98C89303289F@linux.dev>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <3C47948C-8AE4-4E9A-8921-98C89303289F@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30/12/2026 12:17, Luka Gejak wrote:
> Hi Bitterblue,
> 
> On December 29, 2026 10:11:19 PM GMT+01:00, Bitterblue Smith
> <rtl8821cerfe2@gmail.com> wrote:
>> A user reports errors which go away when ASPM is disabled:
>>
>> [ 14.489284] rtw88_8821ce 0000:02:00.0: PCIe Bus Error:
>> severity=Correctable
>> [ 14.489286] rtw88_8821ce 0000:02:00.0: device [10ec:c821] error
>> status/mask=00000001/0000c000
>> [ 14.489290] rtw88_8821ce 0000:02:00.0: [ 0] RxErr | Receiver | Physical
>> Layer
>>
>> and
>>
>> [   59.194117] firmware failed to ack driver for leaving Deep Power mode
>> ...
>> [   59.195208] rtw88_8821ce 0000:02:00.0: failed to read ASPM, ret=-5
>> [   59.198396] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>> [   59.306182] rtw88_8821ce 0000:02:00.0: firmware failed to leave lps
>> state
>> [   59.309405] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>> [   59.912060] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>> [   59.915265] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>> [   59.918461] rtw88_8821ce 0000:02:00.0: failed to send h2c command
>>
>> Add a quirk to disable ASPM for this laptop.
>>
>> Link: https://github.com/lwfinger/rtw88/issues/471
> 
> On top of what Ping-Ke said, should this be Closes, as it is a bug report
> with a patch addressing it?

Sorry, I don't know.

> 
>> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
>> ---
> 
> Either way, quirk looks good to me,
> 
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> 
> Best regards,
> Luka Gejak

