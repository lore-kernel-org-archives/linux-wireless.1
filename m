Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583449;
	b=Pp/9f83JmPwkOJz8e4b0XIDOiW1rAf5zBWt+d1nd8chGFA+xmwC8uUxGV/ATZAZ40L2L
	 b1p1i4PY3wIY6oeeR+5n6dAIqFAaOW3p4Zv5G+Bsw/ehFV8f1CUNoJxyV//pVyTGAAfWt
	 HzM9/3DV9R2Hrn/F+iiqkdmIMOha3628fRXb/ZBiqAwd0UeRo3PqD7zL6VCQ6gUx49ZyD
	 Zpze/+wMthXtc+5+AUuJTqMH8d9cdHQ4c4lLAh89Sr9un67jjOCBijKYCbHwxS5XC1i6C
	 SONBOiyhAWZs22IgPSn6zq25kZdAv7C9aD/JLRCFQxV4q7oM0YI9zZhEObyQ18XNd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PhGuSQC0LXOI3BBAQqX0+XXuS/ZrYIq2C9PJvZ9tZFw=;
	b=IojomXQ4e1WccqoiwS4NVZUoJLnaQJ6E7/Sg8g+4joxHO9EUcV9d7YzoNVkcaTBlF+Ev
	 fRBWj/c4ErNdVtuOicG7YgyEch34beRKwQazUAJXeleGcu2fvEI9+ecack2mM+/A/YXBC
	 GSUBUwBEdYrAmU+PhRF2LT8cXuPNV/VHC3y0E6q7yxYpsWdGA3lXPFbBArsy3di9Fe05M
	 +lSN9oaH8XYNWV9o8/ByL7sOg8UT/hc+xAbQXarfRGfCJPQmGx6LuyJPKPGbpmVjS2+nf
	 Xyirb530Gqn7HDAcPnBlPnobyxM9qrOEI3vcerAINksVTqLOvYl4/1HWIBGXvB29fZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MftI2TpW;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32B6606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 22:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MftI2TpW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so56692265e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 14:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583447; x=1799188247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:to:from:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PhGuSQC0LXOI3BBAQqX0+XXuS/ZrYIq2C9PJvZ9tZFw=;
        b=MftI2TpWvXq/QW9e6VY7y2TQEtMXBwsB1NxwhLrkB8gOo6ZdAulpQLX3afTL1ozTeh
         W/XhfMG67WustCD9WcrI6beviL/XKGhYE8YRD6QcPxdhMVTZHMlNuUBwO4l7cKVYktKx
         xMmGgYDxA5azaAeklnKZDhjMCkPfxU5SkW+FQ9wxiBtCuNR/dHYXEZoq4qLOxDaNi5IO
         x//8WKSDoguM8OlWTQaCZjxAWZOdqKOiXZfcX2I0QIG8qFJ83vwBiwtqKqeJltbVvJom
         BEukCF6LlPqO7fLlBFaJ54HLNvLM03za5TMJgO1yRwo0unfrX82A4FDG/sJhn/60e4B/
         pnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583447; x=1799188247;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:to:from:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PhGuSQC0LXOI3BBAQqX0+XXuS/ZrYIq2C9PJvZ9tZFw=;
        b=Sx5riH7/u9kVQUIDE/53WOfP9tWr7ZTM1pDXF/ARE8NK0meL0dTMwbFylBdp6i5cqt
         Zdve4ioC/oRm6ogujzfi9HQr9+hqHpOrNbftbICiG+P70lhxRRozofpILGfK7vXgkr/Q
         b5yP//0bQj93OZfZe7m35B0VcBNJJ7LRGeoaWMctLlsYPEKrB0QWiPCyckYbAr2g4lHr
         tcQ09Nxtbc3owjNtDVqFkbwlbcmR1HK2WV7URsrpFt3UFMOCS0C5O6VpRxQrO3fuaygM
         mZEzXTTQBRL120H3hpnFFX3fFWbmHEP+HrOVeSdRiVSvgN4mYz6FmIsRPNM4butHVcNp
         jwXQ==
X-Forwarded-Encrypted: i=1; AL+hErEy7kSEmcmPW0Qap9vc+vMxQxDVU+GdRD27zXLhh88gCp4uU8/jV2/FaHQxLhyNPBshwt7pV0q9gpxUNTVUMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxY4Iym4o5XPXgYBI83BP37vcg/J5kvlK9uQ+NySEbeJN30OoT
	I4z4MHtxW3bVFQ5XjwepzY37B6UO1U0KKz0ZtL9Wd1j4TzmnQS/XV/nb
X-Gm-Gg: AZFdTZcfmZz0HYuGbyr1gIoXHyRnzT1prOZsNKLLHZOGxIW+ZuBGwiYHE7tSKNgssv/
	JvokdQTZNJyww/t5AtBzaXX6p/LrJ1ZgF4PuTGpIFLEKwvZFwwAVDZJiytc1CS7j0WCKVoXCaul
	n5vexnfpggMdaCJ14yMDgpM3DIDdO26/UtCjulbWfp/yaTAjDu7PMBbn9jFix/DWN67LG7y69hS
	sMK0E6A7Ouvs/brGq/SYvJqpXcG7SHGJEvPZ5IQqtvTPw2WLbRphF+yiU1iYbZQx8Rn+9jICeHf
	lEnv/btAH47NMRU7tLu6PAYE0EssF/V/rFYbUlDY5iaNbtnchjn+ivUKjVfGEDVa2+Ac1a21al3
	88I2JwnrQr6ckwE6TswAGEuof1t23NrK3eOYFhsAo8/7qmmvfVfR2IZ9NOqAZeDN2bpDe3Hx4Rs
	AHkAtjZW9gi3Edi6BxvNRHitu3OIP2ZZu//Rstk1RtikQgx71G+wRplzvTUwYSprzJEkyOj9+SB
	Olh0z2aHy9vGloIfRGmUMpdhkvURposjFG0O4dm82AiEbapeuktbncl47kmOevRx52dOdLVBh8c
	5OjuXlKzEQUcSLWpcsKeVDtgWyQBsxbWALlfXPBoJam3w4A+M69mf/1urGASRc0gpoRqL4VV4Jf
	P29o=
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr279401285e9.14.1798583447061;
        Tue, 29 Dec 2026 14:30:47 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm985280685e9.2.2026.12.29.14.30.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 14:30:45 -0800 (PST)
Message-ID: <f9d3660d-ffb0-4656-a2ce-7f57cb0eac9f@gmail.com>
Date: Wed, 30 Dec 2026 00:30:44 +0200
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
Subject: Re: [PATCH rtw-next 0/5] wifi: rtw88: pci: Support an older design,
 like RTL8821AE/RTL8812AE
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
References: <2033f1b1-fb12-4a04-aef4-923590e64463@gmail.com>
 <4c0eae7568334475b3b9a57e50f5c912@realtek.com>
 <152bc5bf-4e5e-443e-b191-198205ad81bc@gmail.com>
Content-Language: en-US
In-Reply-To: <152bc5bf-4e5e-443e-b191-198205ad81bc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 28/10/2026 19:41, Bitterblue Smith wrote:
> On 27/10/2026 03:52, Ping-Ke Shih wrote:
>> Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>>> This series extends rtw88_pci to support an older design, like
>>> RTL8821AE, RTL8812AE, RTL8723BE, etc.
>>
>> The older design is own-bit ring, and the new is read/write index ring
>> with buffer descriptor. Can we use 'own-bit' instead of 'old' as the file
>> name ?
>>
> 
> Sure, the file name is not a problem. What about the code? All the functions
> in pci_old.c are prefixed with "rtw_pci_old", and there is rtw_pci_gen_old
> and rtw_pci_gen_new. Should I rename all of these?
> 
>>>
>>> After this, another ~20 small patches can enable support for RTL8821AE
>>> and RTL8812AE.
>>
>> Will you plan to implement RTL8723BE (you listed it above) in rtw88?
>>
> 
> I wouldn't mind, but I don't have that card.
> 

I found a cheap RTL8723BE, so this is an option now. It works, just the
Bluetooth coexistence is very broken.
