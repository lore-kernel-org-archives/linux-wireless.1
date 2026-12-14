Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288223;
	b=WSytfyZ1gfwf8K1yQZaFUTByLJeMrFsy23MkxtJtwDn3JeRht9kGYRu30vKeZ9svCmJb
	 o9ZQiNZtk81EoPjL51Sb71GN3z4Oe8FnqbsmeNYjtcUSdtIvCCtqkiyfvJX8xa9mZWfQi
	 0LS5V/shMWEXlEvZbiI8C76zlF912r5BSffBtBMUf41sV8uVb+zEX/2CEXbZFhkpw26dj
	 KNZBxobyAtn6UBoXx87nVlLhQ7a56vBZbVe/Lwd6Gr+23gFCmMQxBD0E7AqoFyQg1pLPo
	 /iWkqDbuR94l439BCCmStFD7ejk3JXPOo3N9l9MjI+GjzwmM8w9aTYc3j2yj010m8wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O9Ak/XMNf9yuQrAApGikw2BXhdiPbeiZ70SJ0MaWT5o=;
	b=S8lA6po4A47JM+iK+Tn+grsRjR1jk7EaDZUEax/4kRc437aLUHZd78F9XXDtiFds7Hi5
	 FqE5dKLf3YC3AoS8nIej5UShXFSok0dnfV2/qgHVyMkPKEwn6JTI+LGuBFq2GL9mpkaoT
	 +DXDF2gxKS5ZS3hQSSMRKBlK06jN+T6KzueC6C5NBG5W1w6jW4ePKw5ov0UPyPsddHMTq
	 ptzku/4C8tN6Y0fEx1qv40INJv+Tz7qZWfVjKtVY4K4xlr+0vbFrus6+B7S5pcxnUxCqo
	 llWtPTZtIgWH22vKa30G6haaQ+EvxLKfKqiQT8cG9M9/bCiUXjrZmaL45gDrJwA6W3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RosKQ7MA;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C65606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RosKQ7MA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so1290865e9.2
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288222; x=1797893022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9Ak/XMNf9yuQrAApGikw2BXhdiPbeiZ70SJ0MaWT5o=;
        b=RosKQ7MA7dPS1JzVGMZBKQWQeXqqQxBBNJLTxj/khYNOGJOslelg61OeK/PA3vQnel
         O4IG+w1WMmMDcxB0B/9ctvFE3ijKJxbcUqf+NKbzbNKVA8N1EJoABWzfuOhnGbeHddsv
         5FjIQwgvmVRZ0Vd9W6PYDiukdPBb3COf2HILDNgBstGOAh8SHsX0Q+0ziCtflx/Rj39U
         mVYi+m2LVd46mqlsNNgHGgfPGwGdy80sTvVok9ujXyUygbOSUkT4mQ0DFkSygtO1JoKM
         oNx6MTBskSggzOxMCYGBoV04qlBUR2K2a2qRax5TyVOOEr8i2QQR63ZzSxzkXIb/UzxO
         eh/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288222; x=1797893022;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9Ak/XMNf9yuQrAApGikw2BXhdiPbeiZ70SJ0MaWT5o=;
        b=ZgoLCbq4z4H0HB0RinYkcF8zy0HbZ7nuWBJY41RSAa1ElcvoiqXjU+CS///1pbRQjG
         2VhIVBRFHYK4r5PwMTf/tZWR4mgZq6zD6sc2aMFIWhbbZgP/nqdeVESfFog5SUPkJE/+
         tVuz2LcuSD+8XHGdxRfaWBrGaTYlSklJfjGtVjJ8TKjUKe+AgGOJ6aSMlC9T3KePI+uX
         yriQ8okZlE6VhfaB/blnYyDbU08iYPWgTz0aLle462qZVvO6nnhW5DPNQ93ASpiudSNk
         nPxM5lwvyBX8LYlVLn7Chec3/gMfpXEVJCpeQ8paVWejSpPkfH4V+PKnQljHcb+eyChA
         FMqw==
X-Forwarded-Encrypted: i=1; AL+hErFklItoWVeno3YvEb6o2nXikbHf0MsyOFKgCnM3oNIUqVIimwrUXLhAzrBPgne9w1aHNa647t8cfnoT52WcZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwnuxaw1Cxl1GjzFz6HPx01Rtv0GEek43hROSBUWrBBuoO6CjO
	gF18Oep402RSRxqZyEBPTMOkI+6UH1GfwtyEG7TkI71UvID7SbP/85sTyzI3DA==
X-Gm-Gg: AZFdTZe3i0I2SNSuSD6WQQGhQLS5lDrqre8t1wu3fbdQoKbR66NbJSmGvbU1j9DAdiQ
	VX4JrKMrSyPHJftuj++X3wJL/jSPu+HcwyDany1kmJM10NOfM1vuqXNGJyAuMoONULT1pIPKAz7
	3fryu58xH7+W4d1Y2PVzTCKZ59BDQwyb6U8xOMLhAkhSzKt8sO32ei/uLsbJzcedxeutd13v9Ez
	Vy7YIkoQq7ccHAePwQlRKVLJFrIhJ6f0wXI8u7CHPpQkFAUssO9k17HaLisn4PtUb6BJJ+S9YzT
	f7newk96eaYBPLp7xjisITQtGhwp4sQbjmIHfv3QHgpRKsQF1D3uA5G9+C2z6sdsZ/wL9t1mcWc
	7Y5LJ/W6K3uY8L6/Lfri2ChLzE9K9gUzmEVV2QwurHXVtxnG8mWdvoHCI/CMy2OxRrPwl/vaHwo
	1MI2DM+6kKYB7mcb8FubI8rHHidcrNaO9W3d/sAf1VhvOcLPhfsYxlZm/Zd3fa317MGxuYflrNs
	ESHEuIuSwPUjKF3zkT8NHC+oXA5do8ZF1FDAXp/kPFDj+MbMWPh9bPqCS1F+yQZjswEXA25m0VI
	yA/Gn5kOjA6S5iFiteclLgvkNTqOHhfAzHs7XQ==
X-Received: by 2002:a05:6000:40c8:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4e55a7d9845mr14836502f8f.51.1797288221692;
        Mon, 14 Dec 2026 14:43:41 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90487ca90sm806336f8f.50.2026.12.14.14.43.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:43:41 -0800 (PST)
Message-ID: <8248c901-0e3e-42be-a0b1-937673f849d2@gmail.com>
Date: Tue, 15 Dec 2026 00:43:39 +0200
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
Subject: Re: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org, hns@goldelico.com, pkshih@realtek.com
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
 <86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
 <20261214223048.73385bef@kemnade.info>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261214223048.73385bef@kemnade.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 23:30, Andreas Kemnade wrote:
> On Mon, 14 Dec 2026 20:06:51 +0200
> Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
> 
>> On 14/12/2026 18:04, Andreas Kemnade wrote:
>>> Most of the code can be reused to support SDIO cards with the same
>>> chip but having s in the end to indicate SDIO instead of u for USB.
>>> There are several SDIO chips which are only supported by out-of-tree
>>> drivers. This driver seems to be the most promising place to add them.
>>>  
>>> As an information source was
>>> https://github.com/jwrdegoede/rtl8189ES_linux.git
>>> used. Testing was done with the Kobo Clara HD. containing
>>> a 8189F. In the the above-mentioned driver it is treated as equal
>>> to the 8188F. Tested was association with a WPA3 accesspoint and an
>>> unencrypted access point, iperf in both directions, system upgrade,
>>> pings with differnt payloads.
>>>
>>> A RTL8188EU stick was used for regression testing, Performance
>>> was comparable.
>>>
>>> Regarding firmware: On the Kobo Clara HD the linux-firmware file
>>> rtlwifi/rtl8188fufw.bin was used. No hint about using different firmware
>>> on USB vs SDIO variants was found in the above-mentioned source.
>>>
>>> Development process:
>>> Initial implementation was done using ChatGPT under the author's
>>> supervision, pointing it to the above-mentioned driver, the commits
>>> reviewed, After that some manual bugfixing and rework was done. Final
>>> commit messages were written without such assistance.
>>>
>>> This is RFC, before any further cleanup I would like to know whether I
>>> am on the right track and SDIO is generally accepted in this driver.  
>>
>> rtw88 is a better driver and RTL8188F is pretty similar to other chips
>> it already supports (RTL8703B, RTL8723B).
>>
> I had my head into 8188f.c, so I am practically producing derived work
> of it. rtw88 files have BSD/GPL dual licensing. Is there any policy
> requiring that for new files there?

I don't remember, but all the files contributed by community members
have the same dual license as the other files.

> Or will I just run into a massive backend and the only
> solution would be to duplicate that driver and strip off BSD licensing
> in that copy?

I'm not sure what this means. Why would you duplicate rtw88?

> 
> Regards,
> Andreas

