Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550741;
	b=hRhoz5wmDGrLgixCTkjc4HFBOFRW6xz+mqlncjJvVVNW7AfU4vv2HvwpQYtm8S6lPE/8
	 WuX/f5/hP4rQRe3plgKf+Z4rW07ytjyurVkIZomv1yfi3aVz8vwEInLkxBJvEWdTJc23h
	 DRZC9TntEplJBZI69LSlY544lngfG55C2H8cY5ofjHs8fBSylYoixtniPRexRHC05cosT
	 SjwzKwWbaG3TvZMrYPMV9Mk3qbGA+Wj5Cvd8uIhAv6JrIjcbSCLsKOgQ42qzBqckXMy0x
	 6OigdLbyVmIDNUqcLBDeN1/bpvZjgOIOaMUGHGuRmkXXd3DXb/SC4t+wOnC8kO2/8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OI9rlKFyK6f0QIbPSe1Oil9lYXDq/eAw8BOQTrkVb7A=;
	b=uvNO0Ggpzd6+1YGNj0QwxRnKx5bbXCw9ZVjyTUcwIlBlAdg75PeQvGzfrbuAayjFBdTr
	 1tScwgsL474YCLgZLClmuhHD7RI61GPTSSKO4gJLViSvFfTsm9ksXZD+LajuvoGPz8IYh
	 NBMd66RNr+y+fObc7pLU2iCL3GIo61sL202ikbPagIZhrkExIqywngFOwRojuYPj/oFJU
	 yNnde4pnKUANqQwak9a0ZHzTPg2OaMDiU7arWOFqfb3agxTVEYkotRSAQHR3G01bhybtn
	 KapU2l2zBUYhCZ8cAC5nqYFQD3eHp10g2WptvBntGP1u3p373mcgOs9Y7sBBpCRqPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrIbvFUt;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D47606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 23:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrIbvFUt
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so11041245e9.2
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 15:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550739; x=1798155539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OI9rlKFyK6f0QIbPSe1Oil9lYXDq/eAw8BOQTrkVb7A=;
        b=qrIbvFUtEVsGBVVj8H57QTj9d3oqFBuhMHRw5a3WBQkhdAo3wUkewOk5+FM34f4Wyy
         sEqMAPDslmEv3VY07vByG10PYlPH1vkXLfIfNX7jpr8JbKswbdALRFbktTDRJmitxlYH
         XFhy4s9z6shAppvRUujonZtsUZfO6CK65di1djhKR3CT+5fJYI4JLfJ6ahCQ2qwYlCya
         xTEOB3t5T576mgu2plwSgJBVCrDADLco6RwCden39LCKjQgpi/GNZwUWWjtR49xjVx8a
         E469VWr+88Tnhd1WkPVn7OsrLpIpSrssR+4NkRYCsNF7E4EgUBrBee/oby+Cze6Bovdr
         tOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550739; x=1798155539;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OI9rlKFyK6f0QIbPSe1Oil9lYXDq/eAw8BOQTrkVb7A=;
        b=kZUhC7ep++8BEZvC3ynHXV0gLaEcYSRECPATBAx0sGUxUyEi041YFKTSMlKzcKVw+1
         KnzQC510GwD4QpoGUdEQ1ithp+8KJm479C0USOrpK4aneWYmZqo1hNeywy7V7LQ0Tqbk
         thzCJ0yhDhWGbFTN5evReexHef5NUD+WYC6yPwhtuAJUCF4QFBWw0JaHDMYIbkBw+dpj
         lIlXrdT+drrjrFUnSTRsh/AS6cVYXcTWlC40Pv2fu0Fa1bnCWtZf07XMUFdmVP1YuVO0
         VxeICeKOMzavIiK/PdaNKEO+PYNSIqKNs40OnLx6db/vVnS/fdR/2wbKB7FXsE1c/lRy
         tTUQ==
X-Forwarded-Encrypted: i=1; AL+hErGF4H+3WmT/gUhRwkt3GGcfZgU83XweJd1kBQ/j6+79WCHJEusoEjGBjqa3Tv/I0eWbyZ+5IphLV6lLL0YwLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkbiALYZ1MECfxgNaJKt5OKQUTZawzo6jXOv0FpsJv7gtQi5U8
	OUUrNaUsXE03dOrMhR3GzKh7Q1b+4eDoj/7rCYis0Dl7ktfSlO/nM/Ix
X-Gm-Gg: AZFdTZfWIdV62fFTgJXByy7/Dl1ri+st10WB3PbOCGgExHkZkRSlOKThjSvqyqSys2r
	PbK5JU6Jwr5QMo0igbtD2HJcS6oFlZakB70UcgZqUdFDnS3oUIUyiXxG2ZiqueXKjGHSZYHgcEk
	gRbPhBygOdFDd90RUYdffU5xtFUc+NCdEqb/F335RI+ruqwcNNvZdOVIoujNrKOAca1n1487Yyy
	TnaO8ee2EmfS1Jq6vOsFeKipmMz28D80sn8LfcYx4oAS5HRkNgl62K+vceNx5WuOcRElDI6BiOR
	i6s8JV4weY6VqjgD29skTp8L4zR/yb3OpmjcJ4+IttzVWQSNz9euHoPOiDzaHi8hHMnPpm32ScM
	539xuk7qienInrEkFEOH2iwUnN6yVNxAan4qMqJrV8LDKY/86aUg9ANdzatCASjnNtpPfgXwXTf
	Ij7Z36WrXurOpHAiTkJN2ClSIfisV8ED77EIsqYONqcMf6RTcwts1DVzyQTNyluM3wk647nqsRa
	+0i0o+km5ULoI84moJO4x7km2ytHbt4XvbFYNTZeg6yf2ZXP6uOzk1M32+Hw0ZK7uX0KROaN2IC
	/ZThbpemFio8cDxuPDh99gd/NhvTLAb/YGZOy2HXZy8Jv5/0y4SfVQ79gA==
X-Received: by 2002:a05:600c:828f:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bda234fd19mr34569415e9.6.1797550738850;
        Thu, 17 Dec 2026 15:38:58 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm15964841f8f.17.2026.12.17.15.38.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:38:57 -0800 (PST)
Message-ID: <9c1aed32-9c2b-412e-aa0c-10bc4b1d2e8e@gmail.com>
Date: Fri, 18 Dec 2026 01:38:55 +0200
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
Subject: Re: [PATCH rtw-next v6 9/9] wifi: rtl8xxxu: Enable AP mode for
 RTL8188EU
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, Jes Sorensen <Jes.Sorensen@gmail.com>,
 Martin Kaistra <martin.kaistra@linutronix.de>, Kalle Valo
 <kvalo@kernel.org>, Taehee Yoo <ap420073@gmail.com>,
 Andrea Merello <andrea.merello@gmail.com>,
 =?UTF-8?Q?Georg_M=C3=BCller?= <georgmueller@gmx.net>,
 Shreyansh Khajanchi <hi@shreyan.sh>, linux-wireless@vger.kernel.org,
 mehmet.fide@screeningeagle.com
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
 <20261215125548.2635981-10-mehmet.fide@gmail.com>
 <dc5695fc-5222-4324-983a-355bcce85f26@gmail.com>
 <20261217220229.3634540-1-mehmet.fide@gmail.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261217220229.3634540-1-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 18/12/2026 00:02, Mehmet Fide wrote:
> Hi Bitterblue,
> 
>>> Set max_macid_num to 32 as well, so that max_ap_assoc_sta is
>>
>> What happened to 64?
> 
> It stays 32, and I should have said so in the v5 notes:
> 
> - The chip has 64 mac ids, but the vendor driver uses only 32 of them
>   (MACID_NUM_SW_LIMIT).

You can change that limit if you want.

 rtl8xxxu has 32 for RTL8192CU as well.

RTL8192CU is a different chip which allocates only 5 bits for the
mac id in the TX descriptor.

> - core.c reserves mac ids 0 and 1 and sets max_ap_assoc_sta to
>   max_macid_num - 1.

Hmm, that sounds like a bug. What if you set max_ap_assoc_sta to
the correct number?

 With 32 the stations get 2 to 32. With 64 the
>   last one would get 64, which the chip and the valid bits of the TX
>   report do not have, so it would need the range check that v5
>   dropped.
> - The code of Shreyansh's patch stays as Ping-Ke reviewed it.
> 
> Your 64 was RTL8188E_MAX_MAC_ID_NUM, the size of the ra_info array.
> That array is gone since ra_info is per station.

It's not mine, it's from the vendor driver. I think I showed you before.

> 
> Mehmet

