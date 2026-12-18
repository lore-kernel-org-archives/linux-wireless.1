Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622724;
	b=lL3CnxSWYjtTqN4QE7gjIH3Stb2ySrcb7X7sp4nrFFACKeVWcAdUE6fw9ntHCupdDE1V
	 xwt9GSguol4psydmqI0KueWbSg0J2jUMd/2LlqAUFtbQ5wqTjGLDn9N2Z2857TXHxSSZo
	 z2joAMNeloAqUwaOqlJLBHtndJQfKInFXsmKe90+ScdRlYR6ZjQCRLYfdiNfqmbwDCnFF
	 l3dGkhWqpXLOP2zfcQVk5b94oGjxAKWhJjq8zn2ggexHxDdjSwMIKvvvcANJbwoat3mq2
	 ax8Rg28yq6/d8EWiXAtDNHELbvX0oMCTlkOzvdhWs2k/m8s8ENZDfHuu4ZpGxiRqdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fVyJR/g62lOWtZVnk35kqqPz6egI5RO4N//Ob5+98a4=;
	b=keV8shzA7qTkgojd+mOtwgulWEW8oO8KoGR5CNa1XaHtBk26Xei/H+VgESUubtS/XY1a
	 jpM6e/lL+/TkManC5QFQktWv8UY/jcKKrTLbMSghJNkK0biagW0/YDUQt2TEnB1b9nciP
	 nuNfcxOJ5OETfkRWANoHL/hGam5lYEXRwE+JdajYBJEZntrPchfzSLmKVZY2xpv2/VM6t
	 CLV0BZ5VRyz8yZGtv+wJIE9qgBLsrtfg8ikywe18Xi8G4U5EDrnTJdnAJz/tlSYHIgHDU
	 2S5CK6YJaBLz8UwYixCZ+Xdpc6n7qZeMdzUnyXINZdMFTQF65CmMF5y4eMIpxxPqJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyDUggA+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFE8606A33E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 19:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFE8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyDUggA+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so9826335e9.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622723; x=1798227523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fVyJR/g62lOWtZVnk35kqqPz6egI5RO4N//Ob5+98a4=;
        b=hyDUggA+iqaZt02cdvIjyEwM+5sYWAARHKNvJQmjz2/QVFRaQRQV0pCjrCwAbx+w1f
         h3ppPOtMvcmuuRf/Vic5qex6GTIP633K53BUyNh0Ejo3YnA4QTEyRxZ/XjPKOwjruQaX
         EgMARnqU9ZsSZDHQ7ufi8utNSx6zrwCI8XGfzllcS43xPMnnboWP8/cS5umef5UJPi67
         tveaq5U0ku+YCYV0XjOORzU0yo0i5k8iYiZWN3bHbJpaknVdC/PUBCJzr6EsmpSoJiCX
         L0hlLrTsxM4IwF7+8nuAMDUrTK5f18Zo95BfvF/8FkIwQ1Mz+I24BlFM4luK5fUPV6Y5
         pvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622723; x=1798227523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVyJR/g62lOWtZVnk35kqqPz6egI5RO4N//Ob5+98a4=;
        b=eVGWQeS1hwiiaw0Fzn2An8sqpH3lPeMDWf3kdfPltg6wxjcQ1nIFLm8PenFY5UL/y1
         EQmJSzDR+VefwmGMErZ1bWCa4CCIA3tT/7Hm4vi7Ky5Oug4WUSdICXosfEietL0l8+3X
         9HHkYuZafbRFOyv5SkYCL/xREag1ErVTCxptQ7ihoLekuarEKitCfBK3FDO3N2JpNZMf
         jbB2L3TQNpunR1SwSbtSXi3w8oK5G4won+m68NpapcN4H3X4/nuofDu7UcfGHG7sYMan
         U2pFEUI9d805adT3f6MkJ0c7F1uhy+LQ8TIT/X8bnGQpSNeNb1Iu+Ahtsg4qja19yr+G
         aFVg==
X-Gm-Message-State: AB4q+uF9kPfds1Ho/M6pVQuo3BNZ4aQrbPdcE5J2lFe/7ftBFnNawpnd
	WkfLy00uIFqITXlHH64J213BZXDpdpwDMGVPuS5vyTgfsIJa1AAZnibq
X-Gm-Gg: AZFdTZckDIanHI1JtJ3cnVlUayyGnwM9bsHl7SeFgDI6XAJd9McRe2l6zliQiS9s2H7
	49z2Ay31n7FwwHiRxr3Pt3HAGBAy6sBTgO/x0aSJnyUPDacPcRMsQS1jJd11oYiMV214USydfpk
	fN7ZIlNOjEoLhGYu4abgdqPxCDV9zsG/wHZ6E3wpC9O1xSVgdEOXaqf69VarLUFnA2S2MFmsElI
	uWEitKXN8p8xoxrwc+dLLVqxK0jqb6V51d691e3noLUYDGRal9Y3ernCdNzF1Rt0ShTHgZWFOCZ
	odGFh3Hjv5bEq4e/KkjIzJosh69ywllfXS1dsNTFrUFPmWzNEkhNeoUxyRX8R9LQ24Y24CjPFAU
	2DykILizxxvMm2IUs2pRlwWl4BbHq5qa+LOh1EeSzEnzJ6poybVxvz/2Ottn91JjBVLyanHw5E3
	bOLwCGQQOq88WUml1dp2nCq9z7gR5wteUdxqXxwbx+HZ/mXUgQJ+goWJmtL11GAV2B/6RXdt6Lo
	tVTlAlmpJgx52Xhi3gVz6NzLKC9u1r+hkMs/mNKE61l1q88SwZloyzgObsgUJK4HpbL9xH/wJE2
	8v7uFnBROtFdlCI7rtGCY++G5qLdgBBfA1xtPvQAPKVlcNFY86tWvuOtNqw=
X-Received: by 2002:a05:600c:45c3:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdaddcd571mr21296955e9.2.1797622722670;
        Fri, 18 Dec 2026 11:38:42 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm15619395e9.12.2026.12.18.11.38.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:38:42 -0800 (PST)
Message-ID: <8858da9a-5b37-416f-9ca4-21748cb334d5@gmail.com>
Date: Fri, 18 Dec 2026 21:38:41 +0200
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
Subject: Re: [PATCH rtw-next v2 4/5] wifi: rtw88: 8821a: Add Wowlan stub and
 related settings
To: Luka Gejak <luka.gejak@linux.dev>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Ping-Ke Shih <pkshih@realtek.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
 <01566e07-0658-48c2-994a-de4e181b4f86@gmail.com>
 <20261217144435.56521-2-luka.gejak@linux.dev>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261217144435.56521-2-luka.gejak@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:44, Luka Gejak wrote:
> Hi Bitterblue,
> 
> Thanks for the new version.
> 
> On December 15, 2026 11:03:53 PM GMT+02:00, Bitterblue Smith
> <rtl8821cerfe2@gmail.com> wrote:
> 
> [ ... ]
> 
>> +	.wow_fw_name = "rtw88/rtw8821a_wow_fw.bin",
> 
> I said I would send the firmware fix after the series went in.
> rtw_core_init() requests the WoWLAN image on USB too, and
> rtw88xxa_power_on() fails if it is missing even when the normal image is
> present. That stops RTL8821AU and RTL8811AU from starting on a kernel
> with power management even with WoWLAN disabled.

Can the Wowlan firmware be missing when the normal firmware is present?
No one complained about that with RTL8822C.

> 
> I'll send the fix in a reply to this email. It makes the image optional
> and only advertises WoWLAN if it loads. Could you put it before patches
> 4 and 5?
> 
>> +	.wowlan_stub = &rtw_wowlan_stub_8821a,
> 
> As far as I can see, rtw88 only binds the USB variants of these two chips
> in this tree. Patch 1 keeps the stub hidden on USB. Which PCIe patches
> were in your test tree? It would help to list them in the cover letter.
> 
> Best regards,
> Luka Gejak

