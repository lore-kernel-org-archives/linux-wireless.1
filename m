Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265550;
	b=dGDNBsPLsmM/c9dq/GZAH/BfDMs4LRNlwveq+8SE8ZYFPERquSBPT0hwJrTKgQ+GudU+
	 1Yp2N6MVMIW5eSgvdSbUz5K/GVoHe8aGxwmw5faw0iKiVjf4Wcm30pqWTEgBinZDB2NqI
	 wybOwICG9g6tnPcc3tu+F2omQbIDByrpw02KdQG+lCvraGXH85Ux6d8h6CboImkZCoI4b
	 wlJ15q6Q2Sm6njjegKYFAhDBP73927wB5BBNMd9DpYQp8NpjxhuNKOFgQfqo9lLDziZL1
	 /8XGkKV3HGYHhVzYet+6pVvS5mf+e5LHcgt0JQwDgXLuqKowWuKUViWJciHQZA5nwqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wp0tFoGRZHbUQbrhJjSlWZdj7mJ7fjpHrp4NeQ6yDGU=;
	b=Ypmd6Suy1tbXKEcTYvaWzkd7N+qU/OlFLy+23kesx2QQmNsDYHWMwzY4Y4kmX9SA0exp
	 mA6X+aX4LLa5f1H2HqTIOved8HdqOxWYBBJr3O90+ECUO2Qb4boS7r74bpQgDhTbXkdNV
	 G1+xQuDDzr5hrSVCFN7/0xKng8/XgO9kCJ5GfEgOgiLpEH2iLNPb1R+SrYxWwuVqLRzPL
	 bLFftXF0OY2ji7fnCTNUFyuQP5WR6Yre1+xPic28fzQNU6t2fZPi2Rzb450OUzURmyLK1
	 GiHfoFYcbtSLi42O9TCtGu/fZrBYiD1jJqTuRb+3LKHHA+PpOnoJP+LoXcwdTPVENLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhFsVpS5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E203A606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 16:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E203A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhFsVpS5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so25579105e9.3
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 08:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265548; x=1797870348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wp0tFoGRZHbUQbrhJjSlWZdj7mJ7fjpHrp4NeQ6yDGU=;
        b=LhFsVpS5rTVqMu3YozBxAnhgXNSHkUOMROuMSswMVFZpZiQb2ll7/ORM3RF3Xy5JVw
         GaVk9ZI1JxDCHaVkjOJ3VxMAtCCpXEZ0qJ7DrsBtLzbfOwO792xJK3/o2FYoSoyOvael
         Mm2fmr8yEIgHlnyNDNWIa4KviUHf9vY2wvLvEO/bWUMiSh6dPUoTSAzM/yw5CWQ+w53a
         cJ3UqdAijDmMhkN0V4LdvulEd4ui2L2jCLgMjsoOk81WPh3pZYvIcwFkOo1+KWNn6oo+
         JQNpiY3C0kuxEHH1Ujq4MV5wOqER5FtAoVj18UNVMkMQKVU1+heSR5HF6ReM85F0Vfuh
         UrTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265548; x=1797870348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wp0tFoGRZHbUQbrhJjSlWZdj7mJ7fjpHrp4NeQ6yDGU=;
        b=UVuBoNpxb4sFrUx7K1q3tkmP84g0pykUbeAfiVrsR0sDeokXq5JJQONGGMYL/YObxv
         dovjIpWbWkzncU+48e/F12xuLMsHMRXvbAXz0dbpmoC34Wk8mm0czArW6lGeRfTbCVPE
         6bQQtLmhqywDcTpiv/vO7UIFSY+e1CzandYS5vIkXcRcF4VYvMTWCbO+gTMWKy4geNbR
         zZCWDV20ut2rp8Yjylgml+C4YSdN7awGnXxehCb8LIitz33zGgoIqdqGdGkkCrqAc1JT
         Ueb8LJWWhvtMLEo4WpuUTZmlZsBSSN1nQQGFwFBkZf7RQfW5RBAnm7GUgESladw4s4qC
         9skA==
X-Gm-Message-State: APuU4Z8mPMwGScEZohCVBRdC9ZkcqpTwJyZ+M6YSXxJCAcndtZedrBVY
	AJp1eNLI9gAe1ixoR8zqgH4joMfumM6RY5xIe5rU9E271afaZNl4ndosJvSMmQ==
X-Gm-Gg: AZFdTZeYBnRlvk9oEbAny1P4OfHTKNr/1UX5dD8aibzx2pEJDLZlob4aox2S8CleQZQ
	Z/Cj4Rze+kTcD2RBfaLqtMReuEIVw32jJQpky2qcrD8swPOTk90m1QdGBo9Qi9OPINXpFb0iA50
	Wv05De2HMXrxRX0RiLK/qgS3zCmVe0cx+Bqo5HLNmi4sp9vyw0d7RqkiXnze6voLEIV/nzWVG8q
	qUEWWGxFTRdKOxBQazRVjxrxairljliyeGzsSmvdxBUXPhvGB6VuG2SIODZ71gdvd/bTLgEEvir
	hSnNdjjFMKveq3OAb8QzBtojbTIzdBXMsldNEeAWDVkmbgTeSm4JCBpUAgPD5xo8AnFUxm/tyQ/
	KRx98jEdqUkMGZFHglBkHtp2iWiMIjEGbe9ke/UQzPkUfWp2yEv/MOQFkMcfEHW7uJzLQiLpibp
	z6fohyizcH0RGxRW/ONLIO71OUb3rZidaVWov1svWgJrl2jqYMHzVoE8Z+v66pAJ2WJPoYAMoSt
	g1tLHHf2x+XVuQHY2t5CnwJxYKnAniTHAimO+e/feoqEl+QA2JT/NFZtXpgFPc9QtPdytiL8q4W
	Xh8fLdRQ0Xu+vq5VSY6HvGjad88Xk+k0WirR9Q==
X-Received: by 2002:a05:600c:4ecd:b0:4bc:32f0:8102 with SMTP id 5b1f17b1804b1-4bc368b27bbmr112993155e9.17.1797265547989;
        Mon, 14 Dec 2026 08:25:47 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968b49fsm9594675e9.0.2026.12.14.08.25.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:25:47 -0800 (PST)
Message-ID: <5eb0f67f-38dc-49b7-95d0-c8d929f3e060@gmail.com>
Date: Mon, 14 Dec 2026 18:25:46 +0200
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
Subject: Re: [PATCH rtw-next 0/5] wifi: rtw88: Support Wowlan with
 RTL8821A/RTL8812A
To: Jie Feng <hjf3108@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Ping-Ke Shih <pkshih@realtek.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
 <CABOQOSW=HLPREAH0t73cLvdR=ArG12aMNn_HcdsPMBvYU077SQ@mail.gmail.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <CABOQOSW=HLPREAH0t73cLvdR=ArG12aMNn_HcdsPMBvYU077SQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/12/2026 12:00, Jie Feng wrote:
> On Fri, 11 Dec 2026 at 01:27, Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>>
>> So these are mainly to support RTL8821AE and RTL8812AE with the same
>> features as rtlwifi:
>>
>> https://lore.kernel.org/linux-wireless/4c0eae7568334475b3b9a57e50f5c912@realtek.com/
>>
>> I would like the USB devices to support Wowlan as well, but they run
>> into a problem (not caused by these patches): the laptop freezes after
>> resuming from suspend to RAM. The screen is still black when that
>> happens, so I have no idea what is wrong. After a few seconds the
>> laptop's fan turns on and stays on. Maybe the kernel gets into an
>> infinite loop? I tried no_console_suspend but no useful kernel messages
>> appeared.
> If your laptop has an ethernet port you might be able to use netconsole
> https://docs.kernel.org/networking/netconsole.html

Unfortunately it has only wireless, and I think a USB Ethernet adapter
will not work for netconsole.

>> The freeze happens ~100% of the time with RTL8822CU, and close to never
>> with RTL8811AU.
>>
>> Adding "msleep(500)" at the top of rtw_wow_resume() or enabling
>> RTW_DBG_FW avoids the freeze with RTL8822CU at least some of the time.
>>
>> Bitterblue Smith (5):
>>   wifi: rtw88: Enable Wowlan only for PCIe devices
>>   wifi: rtw88: wow: Add firmware status check for 8051 chips
>>   wifi: rtw88: wow: Support pattern matching with 8051 chips
>>   wifi: rtw88: 8821a: Add Wowlan stub and related settings
>>   wifi: rtw88: 8812a: Add Wowlan stub and related settings
>>
>>  drivers/net/wireless/realtek/rtw88/main.c     |   6 +-
>>  drivers/net/wireless/realtek/rtw88/reg.h      |   7 +
>>  drivers/net/wireless/realtek/rtw88/rtw8812a.c |  15 ++
>>  drivers/net/wireless/realtek/rtw88/rtw8821a.c |  15 ++
>>  drivers/net/wireless/realtek/rtw88/wow.c      | 175 +++++++++++++++++-
>>  5 files changed, 213 insertions(+), 5 deletions(-)
>>
>> --
>> 2.56.1
>>
>>

