Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727523;
	b=taI+FlCNMzWlz4mjBa0TkMaMf5wbOvX1HBknJO1pGlSKXR1+SNcK6i2gn4rCmiSZPevS
	 RtL2AMIx3iIAiR0jw7kxyfBQbWQAxaUtZGzGUpQkRN3NxrOu7jjLWe58OAnu2pmJEmZHB
	 L14pj+P7EeOEVDPxz7lh72N9dnSaNqaApTBpIxFNn7g6QZS1jgecewg806FBbz0bZVPCJ
	 VRKsl1AOWt12L33BN6aAJQezY0wr4fcjfIBJUeRFCPeRuw3h27XhqFkkA/wOty8+GiuPu
	 0BXHPzrRVuf6KZv8SuIrJROc/xgFXj6f976u8BwN5pBCYakD6ZPJGbhXmlrMEMusVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=E7c0CuhL+DsRMlvuGQ95tT/iu99jDSPfDbxoOWZ1PN0=;
	b=FQ0QEsX/TjysgDRWRPvl3lWtaN8Ft6gswXnc+kt23uoGDZPdHNgxupFF3VJ9CO9rNuSC
	 svE0ufj2y2lMAbOuQFwbSA8XgVblFkeBnLcuwvz3iuM+hHSwnFbpjieKsklog3VuuQU6o
	 AgkMjBLGJ6L266vmG54M80PkW/vk8eX8lknBVRss3P1Fz0RE3ROw+XuspHKFL7JpYc6mJ
	 gMOdNyG0Ox4WAPcP02XUf6fq1fJtNW1E5yod/W1AjJO3yf38TIRpEX58zbBb4TsPtjupj
	 8MiJA2PQs2UwXP1364Com4NCBLzE07vXNsiE8hgd1tsGplo4YBHzFrrLEUY+Cgixtpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blwLm9Ox;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B655F606A333
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 00:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B655F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blwLm9Ox
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so22091375e9.3
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 16:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727521; x=1798332321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7c0CuhL+DsRMlvuGQ95tT/iu99jDSPfDbxoOWZ1PN0=;
        b=blwLm9OxCIWRBupDcEkbqrayqqMUA2HcAqx7YC+BswimKpmEof+mgWLrMzuwu/tLuS
         7emShx+A2gCPqjRPERPv/TA1W8pKuhR+5N+6Cczc9knAE87Dvi6DqWnj/t31pEweIcF1
         umu03Z5/G3fPJ4XAIMXCOQ6Aw8MU77ooWkONvegCwNvm0QcVLwtIqhnhvWKKOx68m341
         suAfCBmKil3gF+/mVcV73WMszNp92W1RZgdd7RYNq4b9Y//DvIhpJpk63JzhnxHLH/Xs
         7WqM4q/Yz73wZfPTN4OZPuRpH2jKtW9nKMAD+MxIdMBF8OYwCb3uG2XwUk+CDSq0QDfM
         hsFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727521; x=1798332321;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7c0CuhL+DsRMlvuGQ95tT/iu99jDSPfDbxoOWZ1PN0=;
        b=CQhOD8tCsqaZKdKtngPPaksqMi+PPWY0MHEB0xqMvr+GH8ndZioS/uBavnBThSKbTO
         Ra+pSZksRnRowlHaWbVgtSeeayESe2dOQ8sIyOH2zbeFj+TIFmhIixlCnEi9sOyKfJMC
         11NulX90xZJVmrzwbAxckvevGCO/1frXlYFMYj86/yOOvXoffQ2+YdtMNmnwHDUFOPwn
         qoUd1qEkeZrR+AC6d5CaqIXqaE0MrkLN1hm6IBbYgETRt7CJgRcGYt7yMZqvz/mGvF02
         dmB/BlH61qbbYMt453tlxxhG96Eas97+f19qOBWaGIFeLjxmo2Uk+qdVJfp6JBszvSPJ
         QjTw==
X-Gm-Message-State: AB4q+uEoLswieRPxs9krSfvt/aiKqTgiMDfIRe76Mj8UQ9cJt6chzLoR
	/QIdYpxtfAPw5GiD/1zHzJptabppLDqDR34olFnRqzsqu1dhOXVL4LtgVbVJVg==
X-Gm-Gg: AZFdTZd3A/s3MQ+2z3FV2beHzV6lqDqTzmvdZFyPE8O/LBr6paKXHto89Kp9eduLcAh
	FNwZ8i7shnF1n9ICBmSJr24BhPOiyCXGJPtzhHuW/ntgB5bARnsAHEptE1HR77k673aX5K/tfmg
	BpWpPHnFduciUVL52Hx4wcvU33I9AeOglGB4iqQlLVcZc7pvyqpMuc5cAI3q/4DX9MHTnSQ4Uep
	gSmqD/isHLYhHHnr+ALDWmgXZPbwzysazlkQ9TGbccuYq4NPFlbaIW3MOJUF0lpfGHGGzL+Bjbo
	TTXJd2413LaH05wZl+3xwfmi2sPdJzKFqyM/ssmUjfA24Sz85s7BWbFpd6gzZfyFLdGt8eB3rMG
	XZAvAVnuKWpDDu6rCNMdZq8XSX8BVgQceWCYPHGULWDZgB8LfnrB1Lv/pHgOrFulfZoMERx531c
	G7NNjry8iRH79SnYEKvzkU1IXsv5oRwzClpUkMjCAQ/aJcr+Nkkq5vS6D9aPwHYS6+GED1Zkdxo
	GPmhD9LrT4h6AWME0E+v4GgqoxAD4qCZxu7qSNq8jjO3XCO+lYU9QsnlfloWB+0slumyEZ8yAeD
	QJuUoolCvOrqISLifSC6JRLS+kI2PVz8/R6anTb821M9trlrAmbE6Z3Wko8=
X-Received: by 2002:a05:600c:621a:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bdb25691cemr54198775e9.23.1797727521094;
        Sat, 19 Dec 2026 16:45:21 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4adeeeasm90357525e9.3.2026.12.19.16.45.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 16:45:20 -0800 (PST)
Message-ID: <c6e4810d-7e10-4780-8538-f7cd9c2dc2c3@gmail.com>
Date: Sun, 20 Dec 2026 02:45:18 +0200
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
Subject: Re: [PATCH rtw-next v2 1/5] wifi: rtw88: Enable Wowlan only for PCIe
 devices
To: Luka Gejak <luka.gejak@linux.dev>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Ping-Ke Shih <pkshih@realtek.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
 <6a1208b9-a899-4c96-8ec6-63082b4070c0@gmail.com>
 <20261217144435.56521-1-luka.gejak@linux.dev>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261217144435.56521-1-luka.gejak@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:44, Luka Gejak wrote:
> Hi Bitterblue,
> 
> I have one comment about the SDIO change.
> 
> On December 15, 2026 11:02:27 PM GMT+02:00, Bitterblue Smith
> <rtl8821cerfe2@gmail.com> wrote:
> 
> [ ... ]
> 
>> -	hw->wiphy->wowlan = rtwdev->chip->wowlan_stub;
>> -	hw->wiphy->max_sched_scan_ssids = rtwdev->chip->max_sched_scan_ssids;
>> +	if (rtw_hci_type(rtwdev) == RTW_HCI_TYPE_PCIE) {
>> +		hw->wiphy->wowlan = rtwdev->chip->wowlan_stub;
>> +		hw->wiphy->max_sched_scan_ssids = rtwdev->chip->max_sched_scan_ssids;
>> +	}
> 
> As far as I can see, RTL8822CS also uses the RTL8822C WoWLAN settings.
> With this check, userspace loses all the advertised triggers on SDIO,
> including net detect. Did you see the resume problem there as well?

No, I don't have RTL8822CS.

> If SDIO works, I think it makes sense to keep WoWLAN enabled there.
> 

I will disable it only for USB in v3.

> Best regards,
> Luka Gejak

