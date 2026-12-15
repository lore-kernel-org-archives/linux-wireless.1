Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797372870;
	b=eSBvmpTahMBmDY8qs0eaj5/xDTm43wtn7VKn3Id1X6v2hgGVH+cIksdcNGqzUdR/fX9p
	 3xlZZkmDh0kViGJn08a+9riyQ9EAYf4qNxUNvMq7ZxTJ0pOuI3wfnJzoD/39AIAFzj3Kf
	 1SbeCG3WtTR/x2YgElXNblElRdykPD3YdMGuCqbrRqj7LCBz5RNRvmIG1i5dAH67AOKXp
	 WdwSLNee2qA2iBmczCH8KImvb8LktaVizB0bJnlUq99Bn1t8T1U9KDVUd/vW+t865ruw2
	 JS00z5CQIBUSdDddC/LNJm7Fz+4HSON3eySRFnIu4Be0ImaMldfRmkfjlJMlT5Fk/Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 MIME-Version:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=yL7i4Xb7xTj3SuBeif5yXvx37MNKDMJtZ4Bttq/DYF8=;
	b=GSY+bwY1x2o/fOcMI3Ds3SAldZOHx5JIzIDCg2Ji9ANzqV3U8hq3IKAAiwzwo6VkQ9BZ
	 tsFLIRmUyhiYZ6lMOCZT9os/o/bZUJsfcTYokSymPguorU0rf0D9xquiCZn5clearIbKJ
	 sXrp1OLtqAWKPC8W/ghlLRfSpFOJtX29DG7PrG14zM8FV1BZZ8I0kBOX8C+MAQS81CIp1
	 b1suS6z/6+GPh3tVq14S2tEDTain8Xcgu5iIicCqEBVFpJrEPJ4toMwNA7H7lmrWprpnZ
	 D9F7tIeShAj+V+m0k7yuzygbaFN/gZPFE5P3FSIO3NGPG7s30nmsF5ba/5AG7P8I+UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcNerIJn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF1D606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcNerIJn
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9906034086cso361713241.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:14:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797372869; cv=none;
        d=google.com; s=arc-20260327;
        b=jjCqz9EC19by5K+E10f8ytCw/NMbIE6IeXICLJSVdsHfKhs8OxNaloMQjy8TK8OyM9
         qcMi3q6hluXMRzWWYtlJrZ4ZdQUq+gGiW7vOWcPjW/4MFdMjtaV/IfCytCkeA+/j9p+8
         2SURsxotHehJmSc+x8l0DaSvW2mTe9G3fE8w0rPfCwNjmCOj4WuRFFMZ90gyEpW1Zvcz
         zE6SN7qQZR6HDeDbid2lskoUgmgwgb4BunHyftI/94hGr/8IHtYfaKCofyAVf8uWyZZY
         J/1K0cvobTNw4GbMrgsYg5flK0KPtTTyPzNeGOu575LVUHwuNGDdzPcLRIU/qAEmWl23
         bK1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=yL7i4Xb7xTj3SuBeif5yXvx37MNKDMJtZ4Bttq/DYF8=;
        fh=X8PZfbygJR5HhHJPery17gh4xFpOLDqXrTxOdF2kuCU=;
        b=du/3yrnkF03odr+Ca2nwmjwDvMseduoloDuwirUi+JI/J2lV6Poy/eiE1EAcZzG5Xn
         Ud7Epbpi1Onp8oDl0vf4sMYsV1FHkdI3urvTmGURHGMLdT48Ce7Z3rTfqpmVr6Z+S0XY
         kx8/sYAQfEH9IalbYQ5lpRXLAlZ2gzg8rMCcshljX635oNzRd/p5t+7rxlVzpZ1RzZ8Y
         PnqaowSS9FgM1IlDIFRYKT1MWD9DMebd0VQzwyU17LLi5idioyCiWM7q+Di1SK6Wj0Z7
         haDi/OiFPYBfJUqcewf6dF8BqNw1z64A7AVb9GgJnpFwjv9XwLtjWicD9GJ15VG7dUJ4
         fC7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797372869; x=1797977669; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL7i4Xb7xTj3SuBeif5yXvx37MNKDMJtZ4Bttq/DYF8=;
        b=hcNerIJnsCqlHccIiOmQfkyIwJ/RmdCEQKYnm3Phdta6hlm43KKBgj02BWnaWPSewK
         HlHLzjq5L2fMwVJqwI+BZG1AodC13EmBeB2VsIgYPiOzkz0XDDc1Co5hwgLnlhdywqpR
         CDsHWliK1sSsK8KfLx3tpKXdNt3TYb8rELSXqGHuO25FKzBMpxxFr2z9LtS+wQlhTFtK
         sx8qe7iwRi+mWwPOR87x+rh8/Up+ACUC1DhqQBk2c5VQ1PM+318eWPkRLXWzs2OfZ2jx
         7WFvTY8UEw9oZtNp521/3eyKwzL+0EthjXXmP5ohM1JV7T9jgCBs7C2bK3WJnYQ9e23s
         RtZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372869; x=1797977669;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yL7i4Xb7xTj3SuBeif5yXvx37MNKDMJtZ4Bttq/DYF8=;
        b=zHXCXOKlkc/fFLMH71SNZiTe6CQdW4rZjsmUKrOadSVYC+iSjE+jGE109yGbrjhadR
         wBcw2qgf6UHtTXdeDTr96oYpQemTHmT4J99AonPYieyu/lTY/1rNY1IbQicvrDVUyhK2
         TdQqqBXSkdOD+CxlZVa8qq/irYLOW4u8pwBw4biJsmeFDodGMytWteJZy0udoAxrKibu
         rDMy6Bcu3qpbWBgFuTpn1y7HQnTOEuV/coLkYvyuenTMXdq8tY5p73U7tpLfYF6sghpj
         7vjgLA/YxWt80HYNvdYvdXYfOUuouKn4bau+1OE9cFN459C801NzrJmnT7NJJOypfuOM
         oZkA==
X-Gm-Message-State: AB4q+uHmaSf+CJSCBkilYemUFHwgzIYtEaQZobDY5MQwIq4KtYbNdhAu
	KQpc6PmnqxvUWUsMJrJAvPqbFcxrRfAt05S4UaoDKXw6+iArjdXXOC3IV82B3nW43Hbqreabu+h
	kMm3jA09AkRfsuQ/zmgMEJLlpd4WOzb8=
X-Gm-Gg: AZFdTZeXsQSVQVC+V2YJRM3bJujiwTnAKwUtbHK9S5s19WphXXRRJoe1zs/2wYxD0Zw
	bi7JE4XvVICADyTrjEYoygenozaACij+ZdwPkttZ4O1LT2hEcv0nlrxzDY80sz2p+4BjaxydNgk
	r+ff/RmxhybV+mReT7b6VZ9wDwLhw3LgCbTynwit19g2Fryte36na9oFPs0CLBAa4g9UQ5ByZEB
	rSL20NS5Zke+WXqA+izN12L0v2SQiHNNqExA8VVPdbWXzz7NMY1m+OIm0TxKhyzChbAacI29iD1
	ZJ3LkAV6RBjIloCza3545hnLS8qZlwlknZR3IZzL5fHgudsK757WMvqQS8z0DKx30iQxIIuXeWE
	n7rgxxrZ33j8MrU0OwLhj70P0KJGJUD6sQj4qWcmQEQoRRMRq4sqorUvBERPYFSRcM0T0CCIOSH
	/4z4bvajXB+GAIh3aRo09Y2ww+bVvKu/RnEHEs1YO+5GwwGBfmYQ==
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id
 ada2fe7eead31-7dbd2593a58mr137653137.20.1797372869338; Tue, 15 Dec 2026
 14:14:29 -0800 (PST)
Received: from 95886125678 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 14:14:27 -0800
Received: from 95886125678 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 14:11:04 -0800
From: Will Hampson <hampsonw@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <63c8e138-e6c7-424d-a0c0-da390586557f@leemhuis.info>
References: <CAN=pWWT-XZaXEHeFx0dRVyKx1DOq+OGiQrxCxL=LgHXoQ2MLOw@mail.gmail.com>
 <63c8e138-e6c7-424d-a0c0-da390586557f@leemhuis.info>
Date: Tue, 15 Dec 2026 14:14:27 -0800
X-Gm-Features: Aa3M54oCXpsukAapbIDuDgY_FQKipoWId16r8Rscggms3f9esww2YgLoORw4luM
Message-ID: <CAN=pWWQFSgDhVR7=vzTW+S_z3ogV5qkMg1YwTnvbkU+aX7OPOA@mail.gmail.com>
Subject: Re: [REGRESSION] wifi: mt76: mt7925: 20 MHz rate power limits set to
 0 at probe since "add regulatory wiphy self manager support"
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-wireless@vger.kernel.org, Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On 12/15/26 09:29, Thorsten Leemhuis wrote:
> Is mainline (7.4-rc7 or later atm) still affected? At this point of the
> cycle it might be even wise to check linux-next.

I reproduced the regression on linux-next (next-20261215). I haven't
tested mainline v7.4-rc7 separately.

I built the next-20261215 snapshot without patches (it runs as
7.4.0-rc7-next-20261215-wifitest; the suffix is only my local version
string) and tested it at home, on the same AP as in my report (5 GHz
channel 48, 80 MHz, signal -57 to -68 dBm). In one boot I reloaded the
stock mt7925 driver four times, alternating disable_clc=0 and
disable_clc=1. Each time I pinged the AP 300 times over Wi-Fi:

  disable_clc  20 MHz limits  ping loss  ping avg  tx failed
  0            0              97%        80 s      1987
  1            36             0%         6.8 ms    0
  0            0              3%         8.3 s     1379
  1            36             0%         9.4 ms    0

With disable_clc=0, txpower_sku matched my report exactly: 0 for all
OFDM, HT20, VHT20 and HE242 rates except the last two VHT20 entries
(38), and 28 for all VHT80 and HE996 rates. With disable_clc=1, the
20 MHz limits were 36 for OFDM, HT20 and MCS0-7 of VHT20 and HE242,
and 35 for MCS8-9 of VHT20 and HE242, as on 7.3.6.

Earlier today I also booted this kernel at my office, on a different
AP (channel 149, signal -55 dBm). The same 20 MHz limits were 0 right
after a fresh boot, but pings to 1.1.1.1 stayed at about 12 ms. So the
zeroed table appears in both places, but the slowdown does not.

Between v7.4-rc6 and v7.4-rc7 there are no changes to mt7925/regd.c,
mt7925/mcu.c, mt7925/init.c, mt76_connac_mcu.c or net/wireless/reg.c.
linux-next changes wiphy_regulatory_register() and
regulatory_set_wiphy_regd() in net/wireless/reg.c. But mt7925/regd.c
is unchanged, and mt7925_regd_update() still sends the rate power
limits before it calls regulatory_set_wiphy_regd().

I can test patches on this hardware.

Thanks,
Will Hampson
