Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918354;
	b=Kj5wGwLH1mwgax6Ff7lnBkzHeUtR+dgaOYPxKgj+LdzpkuQ6CwUXMwbxNITody8KB/Tf
	 ZE00qGwXlvtWdFRG5tEY57N7DqKo6HyeoKfUTY81QT6B2ILFjh+dTn4iPIberSfK4Y4e0
	 w7FIvfRs0mZZyc1/wEtHG7I3LJwlHHcqeXOAk6ygvdn7seG907xew0Y0Tl4mJReNBxw4G
	 dBFbp6UYCMXvniDLICRm+sGxNXsGBgucuPdfaB36gC9LYDn930P/ZxhzTsUAMBNUy0Vnx
	 ytxSYHc87cAfv+9FKEAk09UNmIY35B8+wZ7MwcUh28O7noZWUCpt8zK3JIWiUgc4mGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QjyM8Pu819NgAJK3kPtoSqAxnDSyc9EtfNDhy+iQ0DA=;
	b=lfNM8woyg33bytDI2NrCzqpINkFXqSsSIt7X7c0+bSu39Y/z5eEFiAUd537HZv2ZTnjt
	 PvXsIJlssUTbN8aGZ4DD5UP0ZDz/7OICwEx0hGARcd7NrEzE81J2gQys59j8NehzQgULn
	 uP673MIoOKQYujJdIjOlR0XrZSggxlT2H4L8noEIJ8z0ip0Q0vFFE83ZekNBBg9pF2uYU
	 Rcubmny0zXK0dbAA8MEIP9Oxk5Rcv+oLzk6ZOx8Wn96r4OV5nEtS+cxC3cPho6l1DrPpE
	 Wsx42kYm4r6/Hvh7jgzjKXB0dCyihnYR75j4ja2LXT0A3jPY0WIP930mAiXoNE97Bog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amoshFWu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674C8606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amoshFWu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1904348f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 07:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918353; x=1797523153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QjyM8Pu819NgAJK3kPtoSqAxnDSyc9EtfNDhy+iQ0DA=;
        b=amoshFWuAIXkVLockPSFOiRUb3mvoBdRyMAyE0XRVZ+HUWTo5mI/d9exNAOQASZ1Wk
         aKh4AUUpHl3+CNtSajCLK4PRqPxnk6P8jHj8/zb7Y0ACkSU1aWo6phAT+NgVdfOY/H59
         NljtgDIGUp9ciEYWXcJ1gHr/DCoQXLTwy6+a8NQpRIz2BFGVnQeiTv/pLQex8L1jNemi
         Rd5iVuucz1m5WfocdRnLhBjYGhb92oxuFx14Hc/hw9AblWP3EIYcjMncbMuJA6EH6b4m
         uToCDLLIbgpHBUJSph163GPH1mVK4pmnRS8DEvZsisnPTi/r5O7Tjmdbb+JjbTjUKm7o
         BcLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918353; x=1797523153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjyM8Pu819NgAJK3kPtoSqAxnDSyc9EtfNDhy+iQ0DA=;
        b=2saDWb2SWB1AQUkXuvLtmn7uFiPSVcUU3biJPHIkqIAd1/RBoLF27MbSPjgL/9fj8e
         7yE2OxWUdgefcf5Vef6Rhjbwm4OnpY8jdkmn0H/sE8pqcuMmkBgTeKJZXjiIzL6bVSa9
         rpa+UOg7KD5oFXVoJdskHFugIKub1QW/ZzsB4wi4+T3Y+EI7Xol2+jF9kukOXigDNUg4
         5nbVX5d6QiDxN0sO4x70NZvhn2jPKCyyhPpC0Ye6iWdn2C01PiPmJAyS+2VCH4yo/wVW
         AZ/9mWSnj1yDkNqKhyHqqR1tnl4FlToKzUQtzug3mqFtxlzTgLobHS9HUepVVbBRyxzJ
         omMQ==
X-Gm-Message-State: AB4q+uG+PATaaKNmQ7yc58df09Kf2w5VNoqfuHXXX6TMPIgD2jV82Lbo
	hPr8SnIK0sfdtSP95IOyCZU3W2dtE2fEx/0CJWdPhwNdJuXvAy9c1PhPng7yEQ==
X-Gm-Gg: AZFdTZdcEAtV5hyhPr8OYiFUcbDTbUrnmJYWYMkGSEWTb4l/qWSyhFxiBB3B9SlTrTe
	aXDXxZnT0LJkV199oyvzviKsnUJUX48YqnNHJQdlih0/INtzk93NAESRsVfG0Rd199fg0lcfqUo
	ZfJkTAQxSG13W4SGSeOIcyGx3/GpjMPGa7gQ9UbTEp7bCC0P19i4ShzzO0DH5TJca4yYANqhqeS
	/g+bwx9zDDtYpJ0Xb7nikTwfF/fHUXj6MvT+1Jp0s9/ddryw2UgFi/aZWUuopYVXfsRmv5WD6V1
	SZjDcALCWOB5Jf0V5LRsWugnEuPhoE8cnYS0ryiW/Mh5gRzP0lviXL4dVLmpiPs1A91VgJiiTmP
	IMqvx6wMxxPHa2RouefsKyOLCku0kzNB0KTFiwkNTBksmvxrrgYVZrP+9FMZh+gXjKqtFimBGnm
	5f8IChi5YK4ffmI8d7KHJxvuKU6XThZL9tn1X/uRyKrChDOVbOfwTsebJxxUpPL9hUeCKcJuQCC
	68ojKzjmC1qdbYjnvMD+ud9+zE5Qb+KrxAFMfhVrFk04IH/R2k2BKi1OWqEppeIygIyRNbbTPO+
	YIFg1ily5W2o8MCarbi0Cgl8huZtfDsZir6no0k=
X-Received: by 2002:a05:6000:47:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4e04cb9ec29mr8931581f8f.45.1796918352633;
        Thu, 10 Dec 2026 07:59:12 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm15225408f8f.6.2026.12.10.07.59.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:59:12 -0800 (PST)
Message-ID: <fba1bd0c-d7d7-44ea-9450-e3c5bb8798a9@gmail.com>
Date: Thu, 10 Dec 2026 17:59:10 +0200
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
Subject: Re: [PATCH rtw-next 4/5] wifi: rtw88: 8821a: Add Wowlan stub and
 related settings
To: Luka Gejak <luka.gejak@linux.dev>
Cc: linux-wireless@vger.kernel.org, Ping-Ke Shih <pkshih@realtek.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
 <2c61839c-daf3-4108-91fc-9517ca737f8d@gmail.com>
 <179691743228.1004843.17404209534576369047@linux.dev>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <179691743228.1004843.17404209534576369047@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/2026 17:43, Luka Gejak wrote:
> Hi Bitterblue,
> 
> Thanks for adding this. One comment below.
> 
> On December 7, 2026 11:11:52 PM GMT+02:00, Bitterblue Smith
> <rtl8821cerfe2@gmail.com> wrote:
> 
> [ ... ]
> 
>> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
>> index 33500bc7ed5f..a5720e83fa8c 100644
>> --- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
>> +++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
> 
> [ ... ]
> 
>> +	.wow_fw_name = "rtw88/rtw8821a_wow_fw.bin",
> 
> As far as I can see, rtw_core_init() requests this firmware on USB too,
> and rtw88xxa_power_on() fails if it is missing even when the normal
> firmware is there. That affects RTL8821AU and RTL8811AU even with WoWLAN
> disabled. Patch 5 adds the same dependency for RTL8812AU.
> 
> Could the firmware be optional for normal WiFi startup, with WoWLAN
> advertised only on buses that support it and when the image is present?
> 

I don't mind if you make that happen. :)

> [ ... ]
> 
> Best regards,
> Luka Gejak

