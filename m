Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474240;
	b=0m31N0XgVKLe/7QcQRVgANmPj3cGu71j0rjI3jlAHCpXItsPMv2+1edUR7//EJJQacc4
	 R+zUpfTligHjZkYTdaaqzIrkJBOQEfRd6+BANjMryojVXiR1nhXZmogKh1YK/VPcOzycs
	 SUi5CCM80o8Q+yJ9ZJZYVmkpA4rXKdadnK2tHI4BRFBmO8PF/2C/Aj486Fanzze0VYnE9
	 cmoBJ+ZP/xJdX+wrxQcXx3HSo87puJek+lgdcoCj/sAc2MKWLWbGqkAwT8z4GWXU1bPe0
	 iBFpS4Y1lSly9zZXUXERSuX1MNHLL36Q97pfzq5kMbRMgvQv1f54PWPBiKNN0HpDI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474240;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:CC:Date:
	 Message-ID:In-Reply-To:References:User-Agent:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
	b=0jBkkkeqgVcUQvdabRAd8cNQiCdvmzyefl2dRh1vq3wwYKP6QDsO/2ABkuEWWkTKlSQl
	 NiuFrVYj+hCw1uZ5qq0It7aWuimUrrYxp0D0wN3yoU/vF3A5IZubC/+bX0roxdym9sdAW
	 r87vdCZTIu17McCsOQqTuKB8LxgDGV5y/xVx6yh8yApYEKwHSsCWXjSMSoe6abxzFE2qH
	 MAtRyMOgJjXDKr0tDss4OQxRG7kAK09AUqBY4vV0ZWgQ5oof2HQDbKfmx7PxAhHTEWG/0
	 qNdQ6wqxfkIcy5t1e1gELeEl2zIMxQbCnLrmmIHZUXfLvEAcV4q+MHojHsESdIvVx5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="dic2BG/S";
	arc=none smtp.remote-ip=209.85.217.99
Received: from mail-vs1-f99.google.com (mail-vs1-f99.google.com [209.85.217.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B1F606A685
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B1F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dic2BG/S
Received: by mail-vs1-f99.google.com with SMTP id ada2fe7eead31-7dd7535c137so1353283137.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 08:10:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474239; x=1799079039;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:references:in-reply-to:message-id:date:cc:to:from
         :dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
        b=NItG0OFaKKXhmAPcj6b++jAE94hZvrGYsJs7XwM2EtP064IvqlII93tQnq/QUZvYEw
         BvTUL/BRBtyKltNl9eBPqCHX5l6W7YDCkMermIgG8umTRjMU5+XDVl+/MH4qV7PlO1nr
         ddWLTc6wUciTqAqCEAX2XF8UqZTIesslQpmo4+Md4NqLtU05Rmu7bwyWaeOj2L/z6upo
         ambp3yb7y3OIqVH22L0Gjn6zBSevV5ihaRX4HJNuNLkdlpm6tk/IHiiKRa+yXXTjxJAV
         xDSmV2YTk52NAfedEALX2ibMRREWWM6JyELu7eZyyA0vOpMPkbK07xVkgCMtNjStB0TB
         L/VQ==
X-Gm-Message-State: AB4q+uH7K3FM286VRptzF0inpv0kC1BwqRHfqQEsq5q6SjGLkLILs5/U
	eHVhvgD8MqYE+pNq/y/yA4BuxDB1ES98Lr76cHdv01P/suTRhtKV4fDigrZ9mE8910CNe+N4dOQ
	UD6Uw+oPWjcb6PX3c2AHajv5h6bbnGbn9eO8/6YABu3KVlroICYA8Ktsm5EIlHN5ljfJzd14i4A
	QqwtfUCd3A5LHtPrW1RG9kVVt2+ROlDQjP/Uh78Dy34EHO/yvaWWlO1kiZSBzvxyVRHU0IcfkoB
	7Aku72/5X/0vnGg7acrlICvvFBh
X-Gm-Gg: AZFdTZeb6GXHmDgmyTGOMbe+62FXBVlbFfbmcNamUqjBqYgF4jqvo47gxzalkw4PywT
	W5lnSh1tqBCBtmsmAj/WOXvZYk7zCt0fE2EejHo4ep6lrv/fabGcymTOyS6fhR40SytjnqToakm
	Ukt3A2FMpDZEv/Dx4jlc72kmYNZwywRHrVCnnTeqy6c1E+LWsQtVt/YbCgFNqUJwuuw2DK1VpON
	MQusIxKEPsESRIhBz661xiNEPnaBzfs1ejkkOtPSU1tmUsMO7vOV6vuxvoVQ0xcwpcq8TGnWg24
	D8cW6JpAGgFxYeLIrv2VmHXQltT3RQwkvGfFXRRNVrT5sk9MxkJkHOLEab8yVqj1Jwr+SSA7MM4
	2UOUYbk4j01rgGQMcMb+rKB8DaTvuMifDOGHhrdUgp8KnQMHV6vVo118Exh0+F8PW/YEft5IjpL
	uOhywVzoCQ4FnZRJTU6itGGvANTQyLeQyv8DwwZd7BhOVzAFEYU32t
X-Received: by 2002:a05:6102:370f:b0:7dd:bb0e:ca5b with SMTP id ada2fe7eead31-7ddbfe5bf83mr4932289137.4.1798474239011;
        Mon, 28 Dec 2026 08:10:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dd90346d33sm524524137.26.2026.12.28.08.10.37
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 08:10:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55f07466aaso569827066b.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 08:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798474237; x=1799079037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :user-agent:references:in-reply-to:message-id:date:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnoIwuL4WEuiWQdMHQr6gEKae8POMRW1HUb+J73dtL8=;
        b=dic2BG/SQMc6l28xKYlwmQa6qoibyEp6v6pnTekmnscH1DEnqTWBn0U4d6kGxla3+b
         3Hv/+X/lnwMTb8KPFLGMdbTXK0KAyxbJyveEG0hhvD2K840pfPOcCnkS+6+XfumgkLl+
         H7OxzSIYB/3cUmQaCYQfTN/MpawZVkdJikNKQ=
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1161452166b.33.1798474236724;
        Mon, 28 Dec 2026 08:10:36 -0800 (PST)
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr1161451066b.33.1798474236302;
        Mon, 28 Dec 2026 08:10:36 -0800 (PST)
Received: from [192.168.178.59] (f215227.upc-f.chello.nl. [80.56.215.227])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm789080766b.6.2026.12.28.08.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 08:10:35 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Johannes Berg <johannes@sipsolutions.net>, Yogesh Gaur <yogeshgaur.83@gmail.com>
CC: <linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>, <linux-kernel@vger.kernel.org>, <brcm80211-dev-list.pdl@broadcom.com>
Date: Mon, 28 Dec 2026 17:10:33 +0100
Message-ID: <1a2bd6af4a8.2873.9b12b7fc0a3841636cfb5e919b41b954@broadcom.com>
In-Reply-To: <bfd682c9d50cc17cdabc1b2251a27a10dff751a3.camel@sipsolutions.net>
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
 <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
 <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com>
 (sfid-20261221_050122_600170_D3BFA0F5)
 <bfd682c9d50cc17cdabc1b2251a27a10dff751a3.camel@sipsolutions.net>
User-Agent: AquaMail/2.8.4 (build: 200804039)
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="us-ascii"
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Op 28 december 2026 14:14:48 schreef Johannes Berg <johannes@sipsolutions.net>:

> Hi Arend,
>
>>> This long-standing issue should target wireless-next rather than wireless.
>
>> Johannes, could you please take this via wireless-next. Thanks.
>
> Until we decide that it's OK to let LLMs apply patches unsupervised,
> this really doesn't work any more, it still means I have to read and
> review every patch thread related to the Broadcom drivers.

Right. So do I.

> I think there are two choices:

[...]

> I'd really like you to have a git tree, I'm not convinced option (2)
> would be very long-lived either given the amount of activity.

I guess that could be arranged. Does it matter where my git tree resides. 
We used to have a Broadcom group account on github. Would that be ok? What 
are the requirements for sending pull requests?

Regards,
Arend



