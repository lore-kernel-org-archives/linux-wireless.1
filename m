Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658799;
	b=mcSlGh8uJ6MS8Z1t5w2W3ipdAIYKj06AhmM8CpQTgdCwXnOkQfJHodpuNbKDpTo3+XRM
	 hwLyR0OGd+5niJddMmaprC5Ow341j/Ogizwjy4PPLAVgy3svCGXiuJQcgy4oZqFnvK0/I
	 FLFik0rdXiKOvoFnbUPrVMdT2qyNBwXY6E/m5LhZITtnPN6P5IV1vO5VtZKBBVK1IKa77
	 6L14cni96H6VSdB/Y7lFi1AXj2JYSOUSWqWBazo+TXrxxOKsAtcOGgiYVldGMG/WOo5Pk
	 AiyWU6CYoZl5w5G7sskZbiZAP+ypxExK5g6x9/aCufRvnYsb7r8UYsQDIKhMfkzl6Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aziit9DeqwUKKFTJhWKHBFgaHqAcwkaJlXrguYlHz3g=;
	b=f+KWbbPFI4AiTFtz0T/yrxb0dqYRZcQpnVxL661xQ/NHlQKV3hqSl6HoBXCB44AGBwqS
	 fdzM9MG/Q/VXbqZuG3EoEaSVctghPHeokPyjbnyi35WauCo8GuNRVEhBa4100M0eWAgpI
	 TtcgR5KnemoWI9KdyK+Jlxfm281LoF3ta93Z7WzvY+V+gJJ6O646Tj7JCmUgvM4us/jdN
	 brIvCm13Oy8ayDHIYSs7ust4CyfSy0lVVO+f3OdULAm4bTVP1wv6T8Rf6KyZ558Wc4z3O
	 ERQESIUabqI3PLTZBdPxI/TXJo/qxKvN1iYBe1NjSPPuQj0dQjuM3asKAleaPu5PhQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiSWR0V+;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C5A606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 15:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiSWR0V+
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so21752985e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 07:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658797; x=1797263597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aziit9DeqwUKKFTJhWKHBFgaHqAcwkaJlXrguYlHz3g=;
        b=HiSWR0V+DG+r5muco+RdxRrOokrMfJ9VCV/tO19lLm3PsBlnLuK12Rx9OkZ6K67VjC
         jysoJ4GPgDZ5l/5mTBWdRmzDaa4i9vmlpLMakaCrHjbl6wrDNrPLIwBEwke26gnu8oh/
         UK1rmC44vHreEcFeVg9ndYexD062KeSjmSI85LL60dZRa8YRs6W7fCpkLBYkGanDlcTH
         GC/I31T7KwGhFwQhOoN7sWB052iGtN7aP4EqUscWj4PRxolZV8ooILL+olx0uo1OKCXo
         3t6PyUF+Nc40FHgTsIvH/wi9izaQDfHfrJqRUiO+ie5OffftGPNgE5Kfx0OJGZ09+8vq
         mfiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658797; x=1797263597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aziit9DeqwUKKFTJhWKHBFgaHqAcwkaJlXrguYlHz3g=;
        b=EKsORIfYA6/TzG4JhBaAxpVxHJ1rh2h8/INwCiFBxI53PWEf76L/wAkFGVAKWHUm/Q
         J7btkl9Q0MBbHASehYK/0HMCn74yhgpXgj7Oh34pVj4BiOXYxJnULwARDxs4W+H6mYpL
         6psFTfikYJlwMPQugVQwDhL8YA17UPOZgs9MCsErXfi3hmDWBOVWxwKYA4rhcu5JHc38
         AHXqgI4JP4y1aXK9xhyd/8WeWcaeogXK3ADNaFImC6vd4t6CPx1rVqIPvvM1Ypp9e5Bh
         pEIKma/NfWiddYjgYOITc/wk7zuLwvi3A3v/+csKlTLmIuqjVtZPu39fgtNc40uAZhVQ
         837Q==
X-Forwarded-Encrypted: i=1; AL+hErGt7C6narCO700DhrfXMmAFPtlNYnckFC7J7sdIah6L3mHWjd2XsKMddqewi9F4mWQFtKYrHkLshTqCQP6BxQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/jd6WMm4QuDdsilFnHQNx8b4dIb8QCog+CfUgtUOMoY2772jx0
	qaKsUv3hpU7yBc/n/M4Gb8jB735fQZ36HyuAzWaMJ/16xp1nM3boW9LQEV6Gdw==
X-Gm-Gg: AZFdTZea2FLAM7duMOWEGfAaNHSjiJudD43eiVhim5BBqsU5H/eXAp6IlfkclHz6C2F
	N6I0HsI0BKpDTiR2+YYUlmKSvgqfoClhJgdN7I9Kxc2TwXAxfSrwH0dYPZ3PzzkAoh0yjTwjiUg
	EJL9FcapL/Bu1gxv3G7IE/bJ7MBaIhHTFYENSLmPrhGBrBinJA98Mxv/4qp/booiLs/er9zAtkr
	BJmzs87SQGMIPRaHp0zmgjaKiX7cqbuHSNDv5BEO9D/n3lzWU2jW/9KKDgH1GCRFI1FARSB9PcS
	aovMgA8CGBtUnpfCj+uBU2/2F5ITmuTDTnO6hjt2WkPXKo7dF8z4utq7nqdAyAyU9px9PF6i7ad
	M9ihEnd0b7XBjwafsLIhA59egQAlhHhSHBVjrReynpUN2DrVTeKh5myYffzynKhFdkHH0ddKVkm
	fF642HmjERIE9R7nJ0g1hvJA74YktXDkPvg2lGq6AW4P4b427/zzSAwedA/q+5dAAwDAsSO6eGN
	9nPXX9rodMApAXD2BNBilmLUsfMCRFHpEAtzSg9wFNFZggts23gFqO9iFH5Yec9cg/Cvi5+i8p6
	0oq/2IBnLEXiAyNNmafNWbbMIWrTRMaqLbmG
X-Received: by 2002:a05:600c:a105:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bbeb8a5089mr172298965e9.12.1796658797311;
        Mon, 07 Dec 2026 07:53:17 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm428692495e9.6.2026.12.07.07.53.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:53:16 -0800 (PST)
Message-ID: <3d20d7e3-4ac4-47a4-89ff-f19c67e70307@gmail.com>
Date: Mon, 7 Dec 2026 17:53:14 +0200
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
Subject: Re: [PATCH rtw-next] wifi: rtw88: Print the logical efuse map for all
 chips
To: Luka Gejak <luka.gejak@linux.dev>, linux-wireless@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <f7775613-a4cf-49cf-9395-5c548d93d9c4@gmail.com>
 <2d12a26a69b186025943085e77be098497797de4@linux.dev>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <2d12a26a69b186025943085e77be098497797de4@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 05/12/2026 17:46, Luka Gejak wrote:
> Hi Bitterblue,
> 
> Thanks for moving this into the common code. One comment below.
> 
> On December 4, 2026 11:58:49 PM GMT+02:00, Bitterblue Smith
> <rtl8821cerfe2@gmail.com> wrote:
> 
> [ ... ]
> 
>> diff --git a/drivers/net/wireless/realtek/rtw88/efuse.c b/drivers/net/wireless/realtek/rtw88/efuse.c
>> index 15c57203545b..82ed72e10fe6 100644
>> --- a/drivers/net/wireless/realtek/rtw88/efuse.c
>> +++ b/drivers/net/wireless/realtek/rtw88/efuse.c
>> @@ -81,6 +81,13 @@ static int rtw_dump_logical_efuse_map(struct rtw_dev *rtwdev, u8 *phy_map,
>> +	if (rtw_dbg_is_enabled(rtwdev, RTW_DBG_EFUSE)) {
>> +		rtw_dbg(rtwdev, RTW_DBG_EFUSE, "EFUSE raw logical map:\n");
>> +		print_hex_dump(KERN_INFO, "", DUMP_PREFIX_OFFSET, 16, 1,
>> +			       log_map, logical_size, true);
>> +	}
> 
> As far as I can see, rtw_dbg() prints the heading at KERN_DEBUG. With
> console loglevel 7, the hex rows show up without that heading. The hex
> rows used to be at KERN_DEBUG too on the chips using the 8723x parser,
> so they also disappear from logs filtered to debug messages.
> 
> Could you keep the hex rows at KERN_DEBUG?

Works for me.

> 
> [ ... ]
> 
> Best regards,
> Luka Gejak

