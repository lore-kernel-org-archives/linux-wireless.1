Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682213;
	b=4DRkNIc0tz0C4OnznVF7l7CEW5omunPo+Dktx3+gg3W5TgcHFNJnjzleIZOCR3muje6S
	 9ppoLwI/FSpZaqWi07Us/qpKpQzlY04enRIYGUvHTMT51ECjwvkHdM1qm78w2zGeVJ+3R
	 DCtY2W3XHW+PSYiWHEYz7Bb7coPyyfWdi+Kw7AYA0oNK82wczQQOqe+rueooHXgRUI9qs
	 1OB1PHuKwy6877JwD2+ligH+0HMqBfydR3k5IzaEHTL89UHzse0baIXd5JR+mGgznlLdJ
	 VIlUl+if8RXOKkO2V0ewLAGz0EJS29rae7AhXSR+1XeWI9G/wFoufbEokCz6rQSI51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:Cc:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2JIEmjJmWh8CVWkxSHS7ueohocTcG0KBnSAWpYgRM90=;
	b=4PC9hMrvVMU+ywYwO5VQfTFV+RHccOUlvcvzGolFHKzpnvFI/ZF9b0ykemI00xXc1Z8i
	 xx9kbTLsVxiSRgQ37y57zPvFFiDbMAaguuddeWYG7sgXbz3+sbAXsVXQYVZwpmy3HoGs9
	 9qcORWQ3XjH3wCGyfTb238aElDdQw9D8Kg+tT0F/jfiP0CaAzApxdovWx843yo3kthwIx
	 MjkV+BriERmzx94wWvoO/EQQH2NUMXCWhTTlR5zrxbTU4xF5WeMTsyRVUNBlUxXWqtZee
	 LTdBCe92XYsl1gSEobTxNtKWH9F1kYMx7C4d73VO+u9hFJesw72euECi0vg8HJ3YpPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkc5Lncd;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D847606A699
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 22:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D847606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkc5Lncd
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so3065908f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 14:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682211; x=1797287011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JIEmjJmWh8CVWkxSHS7ueohocTcG0KBnSAWpYgRM90=;
        b=rkc5Lncd3WkHDsa6X4virSY0SR3mH+mqDXtDLVFHJ80qEO3A2nHwTLGmtYTGcF1lPd
         IMLK2A5zWS/TAKbkIJpyXBic4BBkOQQtIfG5e2FjGEtnJhjj8cTIlcl5PAB/uYF2nvx0
         pgkcmZncTSUz7BADDHqEjEyYb4Q6lRgbkByDE7OtltG2MHU7Pt2pTV2JYJiJq9z9Tlv4
         a1A9HuM9SsaBkBy43i7Y950iEWJtjZn+Pqg1kp7QDMvGiE3uUc26ic4NXOhfpAswtO8E
         wiT6whefByKJb4zM8zpZFQJzv2291cqr6xZkkmr10AeO/lPFpqG/PjK7ZtLY1xTBAQYW
         agkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682211; x=1797287011;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JIEmjJmWh8CVWkxSHS7ueohocTcG0KBnSAWpYgRM90=;
        b=hw7HuoqM8t4VuFyBo/CJGgQraMW4IPFi2PNebeC8tI8r8vKRvH2C7w2emgL2DE/hfS
         KU8WFKOClSvmoVWuinEMEumz737hDBdpdBZ8pGmncFU9QnE16zAmwJWIPCpq+Qg+tjWR
         /ZnuN3vRuDhckBaSIowhk80LnmLtBUcEQBgynFAxoN84+wBcBVLX7+/GELTV5id3tmtD
         KxgUWXtUtAwEIRGK4J2Ct+6Jy6Wj6XERtifZNmk35pbqxua0mj59chYdkm6dU3PB26zy
         sfyeiC8SBWFdeu+Ns9SnjqC3l30hHOz6oAg+I8oR8zbt7pcB/PESe257Me9pgqKQFpgf
         dA6g==
X-Gm-Message-State: AB4q+uGdIaPmwThrORZpWrlEYKVsJT9Z8oh1t+DX+mjkXFPW/7ZWbDOq
	n+y9wqIYTu/4Vy8YfM49jM7sD454nEm8rR0SZC293MTQlFs/ObwBIaLTBVYZ9g==
X-Gm-Gg: AZFdTZfKdHtMzsh/O/M4Apvve5JGsZqNRtYkKEiVpOHm2nNAvubhlCvl2hcaZffYWvZ
	1wol/TfwgR0HVZr0d6L5e5vt9bocmpvgP/B2nuOyimrIQ7oS49Q/BQrYNcXB2MtvpAgv3repoyh
	Wk+x4dJ0wOS82j8rRD4d9wg+PqZrckFW3vSycmzJ3QCDbCv1RI9PLn2uSAEDnoAJTYGAmyEQJ9k
	1Ui2xBwKG1UoljzyscBN6LzK2yLpm/6v8Mlq1+LxWhrGa1AWhHIo4LAQQqbx6hOTPr50bvxVwKW
	n07hFJsJooLL2pO0ZGjffmJ3vlEDBVUSKq4nfE+IbMKk0IAjTEdvOUhg3bM4HwkIl/9LOmPV4us
	B12JKxQuit8b75qSl1m9VtJWELi6iVzuXDXYH1fkuh6HgOCgQbMWUwhLpEHUIfCXZEeS26OadKU
	Y/vtUhiyepR5E7/X1V+z6S0h+oqfqq9D7gJ/MRr51AO7ci8o7U8+ncJUeto+XFLqC/GSwJl56ZD
	4hZUE46wXCsMSUcrW7+4brPalMfZAJfwpa8tRYCb76QA6T4JHx0OIHCEc6AHLoAv6m0p+96LBXt
	WLY05pvbsgZRX3SeDdTzJEfXVE3eNdVfBhqMsY0iDAqafOPnh7Q6ieiQ2Sx4vvxC
X-Received: by 2002:a05:6000:4383:b0:4a6:ed6f:7a6d with SMTP id ffacd0b85a97d-4d1ea1d5cf7mr26567077f8f.28.1796682210808;
        Mon, 07 Dec 2026 14:23:30 -0800 (PST)
Received: from [192.168.68.76] (93-38-29-24.ip68.fastwebnet.it. [93.38.29.24])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm27702511f8f.59.2026.12.07.14.23.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:23:30 -0800 (PST)
Message-ID: <9b138bdd-5212-4e81-bdfa-34bdb2f6549f@gmail.com>
Date: Mon, 7 Dec 2026 23:23:28 +0100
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
Subject: Re: [BUG] wifi: rtw89: 8851be: "c2h reg timeout" adds ~14 s to S3
 suspend and resume when WoWLAN is enabled
To: Ping-Ke Shih <pkshih@realtek.com>
References: <3c426714-0aaf-4a63-a6c4-e4615823661b@gmail.com>
 <9187b4e4b4114ad0ae39c7a69e90e785@realtek.com>
Content-Language: en-US, it-IT
Cc: linux-wireless@vger.kernel.org
From: Andrea Lodi <andrealodi85@gmail.com>
In-Reply-To: <9187b4e4b4114ad0ae39c7a69e90e785@realtek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Il 07/12/26 06:38, Ping-Ke Shih ha scritto:
> Please try the patch [1] we sent.
>
> [1] https://lore.kernel.org/all/20260916074000.65960-1-pkshih@realtek.com/
Hi Ping-Ke,

Thanks, the patch works. Applied on top of the 7.3.6 rtw89 driver
(firmware 0.29.41.5), with WoWLAN magic-packet + disconnect enabled:

  PM: suspend devices took 0.474 seconds
  PM: resume devices took 2.021 seconds

No more "c2h reg timeout" in suspend or resume (it was ~14 s per phase
before), and the machine still wakes on a magic packet.

Tested-by: Andrea Lodi <andrealodi85@gmail.com>

Thanks,
Andrea


