Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221959;
	b=Ek5nnRefvzq/+nOdObfRUrnJVufkGb1OQX9D/ivSksyL0WMfYuPcSzs21FbrACouizy7
	 8GMd6in39zOwf4gaEnfAV8pTG/78OMx3/C+teQ/0xU4pWyg6d8Vqzja121Zlmfaq3ZHXs
	 DC2puXmukcnZsagEfLOHDYveInrT9LJ+YWH9vp+95/LvWd7dbVFq8JHfXATXw4gGQNHJ9
	 /Mnr6l7Z30pdNmpDcABUpH6XHgZz/JFxjRkLgD5ayvEB0lJP+6B/qYSvzoSzj7DAMZMAy
	 nPGqKAjHxCnnp2WqIIVjbbkwxZtqERx1jlp5HC8UxUIAXxFeuQX2/aW0T+jR5hCkuyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:Cc:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
	b=A1obNyTK159AFHNhncrcxKWDF/QjIh/GB97om65syxAtzjriEzj3YI98O7Qs8Q67ekmC
	 xVJSfTlKw/MW3Uz4Vx7S4x7Fa8I5zpT9bfEU2CJRe9E5LuJXqk2xGBAmwK/MfEnB6nlib
	 Su6VpvhCoYETNyLLKQ5NoT4Icu9j4ggLwch0tH2HeW8BaRhNCOzEcQuqAIiVbe/PCOlS9
	 RS8XMlaQ4/7ldgsv2RGVGNkK9SpSMXa/n/WoMPA5UHO835BL/glxwjEyrQgjhngMMuP6k
	 QoKLplx4n6QAH9MCsjNpFU5XNkiMgXoKth/Doo2up25kQV5rjSAq9x5xbuUmXMSz1jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0waE+Jsv;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973F8606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 18:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 973F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0waE+Jsv
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso7626972eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 10:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221958; x=1798826758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
        b=0waE+JsvnYyPXCusL2Nfovz8Rp8OfuEthaYqGLLGl75mhQneJ81CVvjlYuWLGs/fgn
         R2NOOfopMCqC6c9AseNCnYDhTErl1lhN0Xvtotsnc6tmsHmI0FcRL1yJRSy6VHyXY7X0
         iyHPx1dsmSUN98YdImqcDzVl726+2qnVVbefIQ4ImITv2DxUnckvIlQ5eEuFgQGr8262
         3P+CQOTE6PbnZUR8m3iBik/jkvhVEpbmS659o+qwDyIlT0DPiko5da7R+h4XATQK3UYp
         yZRybyn98F1Y41rU99npMm2KkaKSzpUcwRmstzFb8MjAsfIYJjlflOq8k4XdcX9JmxB4
         j1Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221958; x=1798826758;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
        b=hbFnYiNJFLEjgeVhSxImG5QfB3ap3aryIdGCnS/tUq/pCkmKp5ibMVODpLq0AyILtD
         pNcLVNAGH4UtA5579dxsy07cZZHasiGXf9cWNKgRGogUinfdEm2diOORCHp7WCC34Sq1
         DS0sTge+UrGRb73e9LkbZ2KCpN1de3nTjJIVoaJhHVkdLnRQ5b5UQYe4UBQP7soCM3lv
         I9iI1o8Y7vtcKD0Kjo+BWhWb1JTvMDA98yb64K+zSDbzAxffXxarGVKCpJeTHSoaou1A
         TqJwMsF9Kb0u5jGtszjurXW1Npjxuch0VlBHVmMIU9ngVnGw/g7M8PxgzqmqSNRYCPlM
         obiw==
X-Gm-Message-State: AB4q+uHVPWoStunY9rAuNDAcLteqjlmF+yD0vDGNjidi3VwcJ08VSCX0
	Q1h25pDENQvO8mAvSwealStZJaQXmI4SGrDHMbaeYCQe1bWY92mRaz0T9vO0lQ==
X-Gm-Gg: AZFdTZeMQWiWo+MKR/vKfF1iHVjfWA0pgcQduGsAymh3T6oKATI71KNfyhl/yknj/OX
	sopXZ96Ie4TbBOnkqGsdEsUKRJg6NYC4bjxkFjqnyeXB+xvv6h+Z3Bqef9imnew9A/iOHxFe+/I
	TxYkPYLwfm+JDRXIAlJ4TPkQhGybYGrGjzcY9LgolN41D6uYRsck8NRpGkY2LM9oJ7Gh+uiu41h
	LCegoR4deOceUthPw10lStyFHRUdiNJtiBWio+NPmIz2s4ogCG8ZoQicSiNaJqJH6AmT/RLqiQI
	gy8fJv4t8H3hKrcXMAgJTZptuC+mB/3MiZyhdQeigGb0d27i1jqhneTuSXS5f9WVUZQGfIPSuRT
	Gw95JoVWxKGVCzvmnFyfLhQZLfh02uoMQeGwdlvCjgJJFG0w9PzUNYipzgMBre3Q0ZFcI1PEbmT
	9s50vV/HFI7prsEY8VlgK6SXy0vTlGqkDfkIDtT5L5+vxcIIi0KBfWSDp3GvF9f/GPYxRRS0PSF
	4H7zakN1PkDqxVshT4s/xfNHXpyeo4M0tOWz+iDspvla24m0Oj2X2eut7MH8vo+LEX52cZxT2yT
	lmu4ZWklT/e8gsFB4Wn20fWLoHd5N0693V2gSzDCFOBQpQZ+AJ7xEeWEkfKTPhJ1/3sFhwpg3B0
	KSbvM0C9Sl/Iw9uS9E95ttlYqij3Rus6J7ZUn3jkAWnsFqt4YE9W9RTRPFkvJ9UK7fGBj4FGB/Y
	yioepoa1Ir+MNyXvz5JajWRd2C4AirTAdoPwWDH2w3in/noQh3ePibKh7G6qWKWiDizaw2dQ==
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38b1487af2bmr18621296eec.3.1798221957555;
        Fri, 25 Dec 2026 10:05:57 -0800 (PST)
Received: from ?IPV6:2409:40c1:1020:42c:322d:3b66:765f:8445? ([2409:40c1:1020:42c:322d:3b66:765f:8445])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm59981802eec.4.2026.12.25.10.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 10:05:56 -0800 (PST)
Message-ID: <a733c8d5-408e-4502-966c-1046bfaf3f49@gmail.com>
Date: Fri, 25 Dec 2026 23:35:52 +0530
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
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add BCM43756 SDIO support
To: linux-wireless@vger.kernel.org
References: <20261220171539.53547-1-surajsonawane0215@gmail.com>
 <sashiko-outbox-280565@kernel.org>
Content-Language: en-US
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
 Ulf Hansson <ulfh@kernel.org>, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-mmc@vger.kernel.org,
 Suraj Sonawane <surajsonawane0215@gmail.com>, sashiko-reviews@lists.linux.dev
From: Suraj Sonawane <surajsonawane0215@gmail.com>
In-Reply-To: <sashiko-outbox-280565@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 20/12/26 23:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] wifi: brcmfmac: missing 256B F2 blocksize for BCM43756 in
>    brcmf_sdiod_probe()
> --
> 
> commit 203334500e273acedac3ec75afaf16aa11e78c18
> Author: Suraj Sonawane <surajsonawane0215@gmail.com>
> 
> wifi: brcmfmac: add BCM43756 SDIO support
> 
> This commit adds SDIO support for the Broadcom BCM43756 wireless chip by
> registering its chip and SDIO device IDs, firmware mapping, and chip
> quirks alongside the BCM43751/BCM43752 family.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
>> index 72dd43b6fe44d..fdbdcbc838535 100644
>> --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
>> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
> 
> [ ... ]
> 
>> @@ -4292,6 +4295,7 @@ static void brcmf_sdio_firmware_callback(struct device *dev, int err,
>>   		switch (sdiod->func1->device) {
>>   		case SDIO_DEVICE_ID_BROADCOM_43751:
>>   		case SDIO_DEVICE_ID_BROADCOM_43752:
>> +		case SDIO_DEVICE_ID_BROADCOM_43756:
>>   		case SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373:
>>   			brcmf_dbg(INFO, "set F2 watermark to 0x%x*4 bytes\n",
>>   				  CY_4373_F2_WATERMARK);
> 
> [Severity: Medium]
> Should SDIO_DEVICE_ID_BROADCOM_43756 also be added to the 256-byte
> SDIO_4373_FUNC2_BLOCKSIZE case in brcmf_sdiod_probe()?
> 
> This hunk sets the 256-byte CY_4373_F2_WATERMARK for BCM43756, matching
> BCM43752 and CYW4373.  However, brcmf_sdiod_probe() leaves f2_blksz at
> SDIO_FUNC2_BLOCKSIZE (512 bytes), which brcmf_sdio_probe() propagates into
> bus->blocksize and bus->roundup.
> 
> On the sibling BCM43752, this same 512-byte blocksize versus 256-byte
> watermark mismatch caused CMD53 scatter-gather block write failures (-84)
> and halted SDIO backplane access under sustained SDR104 TX load, fixed in
> 29ab31f3f271 ("wifi: brcmfmac: set F2 blocksize to 256 for BCM43752").
> 
Hi Arend,

Sashiko pointed out that BCM43752 uses a 256 byte F2 block size in
brcmf_sdiod_probe(), and my patch doesn't set it for BCM43756.

Since 43756 is a sibling of 43752 and already uses the same F2
watermark, I'd like to add it there too for consistency. I tested it
on my board (AP6276S over SDIO) and Wi-Fi works fine with it, no SDIO
errors.

If that's okay with you, I'll add it and send v2.

Best Regards,
Suraj Sonawane

