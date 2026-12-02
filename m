Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796198659;
	b=zR5VJGVViKi6oqzNuPWT4AR1mC3YVu/tNqz7kHCGk2XEL7tV43rBFi/F2Na7uDo76NMB
	 AxuJMhAvoep/HWW+j37m28eoeDMvQmcLzmHq+TnOGmJqEQSbl0VfZdwQhdJ8qRFDbdGsZ
	 5KkTikMAtPlBh1C7eXnvYsG3H5RT6x5pooH2Fika5R3DYbBaNAM8sZhga+gtj5dbvx1sF
	 80fgU2tUS7ZW3n0Zol0bTwrMKGJgU7ZJJgbfnaBA3dxyWfdqCBQYA5dHuXvxM9x9iuZpu
	 gjPv5R/zOAr6MiftHjJ78+eFz70ZiZgvPceyESwsRryR9HNEIZbv080FcW4bnUXeo/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eKZprdIVphFlQPT9oNvbiPc1V3TaaPwEWXTs0aNqWwo=;
	b=EuycRFvLfNH1++PFjSSo7D7pJ11oRpX/4lbjpobVwptBKQaPOyzGYVC2EYjv9uLe55Gz
	 2UcsAozYfRparWoFj0Y2Mwd+yLTl0NeFYAOphMwsHbQEEePp9X+bE3PF1OQlOofAjHPuO
	 9ZowSeXr0BTuzs5PKX+2aGNhVTiaCxkrE1r9rubwHG7eldHsk2rJUxTHtjha5z9QReNRV
	 hqHqKZtF79lpOwArbjcqe9PjO6uRq6sDmaWdVnaLikqXoNrPszE8BXcAsMfVB1NKlMYNb
	 FDMfEs46luos4Js/oSKohGdon68aQnH2+3l5953UA5rFg/SOLIshEG6AwD1WKjuervA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DtFy1kJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4D3606A323
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4D3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DtFy1kJ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d21051042so95236366b.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 00:04:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796198657; cv=none;
        d=google.com; s=arc-20260327;
        b=UrXN0DQvDXr50iCHx8JedlmRB8pQl532Bdp6UP//nSCziP8mz+kolu/vPTisSuPYaY
         yLguBxURsZSpcEEPpkLb8RiJr8zNFjqIm5E2T8+5ewnnk5vki+0MOTnApq1qZGf5IB6K
         lyvP6jzx7Sf7HtUB5YZZyBkFYXvbLbH6//GOeFAMqhsI+mv5uL0ytFAfn93b/0yLy9Av
         089wI7xSY2RggA6gVhcc66n2DpGy8+9YSJOh1AkTwUb4FtwXg8Z7u/hG71kQ316GRKpG
         NiM5kJdV5BSrqeSFaIIJ7jMRpR8zlPpSOBnxojVbUfORRXSDZoekYk39iy8VSToYBWaA
         FozA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eKZprdIVphFlQPT9oNvbiPc1V3TaaPwEWXTs0aNqWwo=;
        fh=m3JeOUjBCwsQcrB336gbe2itt8bHsLAIzkiu6YIjGI0=;
        b=DWMYT1wLWgtT7Oc8mSYwDupsH2NPEiOwgUOhNIxraFSiVMG8LjJ9+/PF9K4mMAaFaq
         Zm5C/nbqlhdK8bNnDlvqUCjZNoaUSHpttK+/wOAWHLPqvliSR7vxdrq2whCmuiZNgV/L
         gdIeI1jh3ejCh5BbqRJG96ASCbgs1Akvl4dKkaJ45QK5EXEKFUrCo0LxKjJKN3Skvzdr
         Y8AgjO6HNjzXaSsmfNia+teDjGuBgpDUAdWhEmGKrGNu+zYiAv4hgv/VF9nfu1AIfqTS
         IeLnvsXP4s+lmPsNCg/F4TIif8ny8t5eeqMN3sYX2JIbNtxGh2rIZct4YkAa69eN8Uu7
         4p1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796198657; x=1796803457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eKZprdIVphFlQPT9oNvbiPc1V3TaaPwEWXTs0aNqWwo=;
        b=0DtFy1kJk7txnsTLxoveaavqJtQmItZITCOBJfEYdPp9T7IUDAv/rur3lxnQcvYHkS
         3LNKl6e/wog9KaJj4Zj7YmFo+T+4RB9L2DsS/E3oMcI1yR81mGImVBIusqNWg+R6wmry
         d3Wp5xoYSUan7vSInZEvgSX8gHjv/wmIQoeZUuFjAM8HH/HacR0nMo/rnw8OEu5Rdztj
         osI+66ELRfjRynnTPeG6RabOZ7ztfjr9MYmeuYgPCVaJMAfjm+75iCh3QIppR4LngFwn
         fcfKTLlA7v2hFejHcFEbTrkSgyReMalDQ5Rzq/qTGR0hix+h8nkK720zeLfXCg7UVraV
         k0+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198657; x=1796803457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eKZprdIVphFlQPT9oNvbiPc1V3TaaPwEWXTs0aNqWwo=;
        b=HGv5vNRlACuvxlIDVvHi49paJbANWbAh1XjwUEL6nfrKXlN8h4KYFaPNyz87nx3gvc
         5rY6hi9oPcYYl0Z/Q70jk0vLF71mx+f5vkqnfVjmXMxNs/Ta8t+ueePWytnoNns43rUE
         /YhJ/csB9pDRZ9H8w4wkn7h3bfH70Hu6dWhMHc4Xp5C9qcWx/+14d0EpAvEIPRWf0izq
         6FPu3f9tkRSgC77sK9vkQeo9vPshFIln9UFZ8rUTYLeEa/A2Kl7v11e2GDo34GQHXaFU
         A2qq/VOyLPnhU5Juws1PJbIAJpnynx/AXqkBjYoGS7wQlMvs8wlnDSnhM+wCEUui78HJ
         ajcw==
X-Forwarded-Encrypted: i=1; AL+hErHjaXlvA/TZmG5jn8BaQOq0b6AIngrFyPxNUi8V3H8YoItZ2JQTcr8iAIaNBViJSWtkaOKJvWcUmDWbfrgI5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NpLlu/8SQSWUU4aEN4zbVNdh56SZwyJL1FwUsxF2Chb16PwCl
	0YC8gQAgq+PCLkZRCZU3isUMRWVLNZv/2M0kzVcYBV1Diege3tMklXydba5laqCSnI5LqEfOFWW
	0rUWUIzOCfHiOMyGaTLIS9tbEYejzi0RcdB3u37ypVu2U
X-Gm-Gg: AZFdTZfyUSVlXyuO81LNRPDP+T9bjx37Ocm3+QMFh4QT0FV2KGSLvNPhy3H9z8fzopY
	TstmFaqgBYdfiXN7O16CO4ndE8/nTIVxhrI9QSyTiwaQK4LSsFLH+6eUiAswqQuhfXqaXmrsnvz
	e+SM8/x9xfhv08+O1D4vAEh7WUKoIrphIM3VCQQ2prh4PiqpulKdyOSLEej5HHAdhaoxx2yFsLG
	TjT3rQ7dsDUGEQ+U7HL6hbQHB0GVq95PZerUAW+t35bFTpZqTnRcwCn7NJt5ed7XY0VugveP3Qn
	klDx/N+ZqWHKwdRX0sgeez2xZiemgCwhyA/f565sN87glfG34kVDHcasCraAp4mn1LkpB0ZP5wu
	4Dgzs/o+hAlnEcWcHh09DruC0rmv4MmitSzvR0uqSmFYr5LYFYUwGKfeL
X-Received: by 2002:a17:907:7b85:b0:c51:86f0:ae2a with SMTP id
 a640c23a62f3a-c5186f0b021mr2215786766b.3.1796198657409; Wed, 02 Dec 2026
 00:04:17 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127004822.8536-1-shindeswapnil028@gmail.com>
 <20261127083729.7030-1-shindeswapnil028@gmail.com> <785613e4-0412-4292-83d9-87f8ecd12579@RTKEXHMBS06.realtek.com.tw>
 <CAJEWX79QX5VPS5pwg7dc52F03fr+u_R-AuE5M8p3S=eW1G2fBQ@mail.gmail.com> <bc00453adf884bd8b07e95d20d3c8aa1@realtek.com>
In-Reply-To: <bc00453adf884bd8b07e95d20d3c8aa1@realtek.com>
From: =?UTF-8?B?6qeBU3dhcG5pbCBTaGluZGXqp4I=?= <shindeswapnil028@gmail.com>
Date: Wed, 2 Dec 2026 13:34:04 +0530
X-Gm-Features: Aa3M54rUOPXij-RFHHkfxwALGqC5BrzB8yKHLYx9Uzegp4KBp1zf3D_2FeYTMYY
Message-ID: <CAJEWX792bHEmYHK3Me7inDSfrPyNOWXTmaPzL+O4rV06jzjbcw@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: rtw88: pci: Enter IPS before PCI_D3hot on shutdown
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "kvalo@kernel.org" <kvalo@kernel.org>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

Thank you for dropping the patch from rtw-next and for all your help
and guidance throughout this investigation. I really appreciate the
time you took to review it and share your suggestions.

Just a quick update: I've now submitted the standalone btusb.c v2
patch to linux-bluetooth, so the Bluetooth fix can be handled in its
own subsystem without changes to rtw88.

No need to reply. I just wanted to thank you again for your help.

Best regards,
Swapnil


On Wed, 2 Dec 2026 at 06:02, Ping-Ke Shih <pkshih@realtek.com> wrote:
>
> =EA=A7=81Swapnil Shinde=EA=A7=82 <shindeswapnil028@gmail.com> wrote:
>
> > I leave it completely up to your judgment whether 28f426f4ef94 is still
> > worth keeping in rtw-next for general rtw88 PCI shutdown cleanliness or
> > better dropped so rtw88 stays untouched on RTL8723DE.
>
> Thanks for the note.
>
> Dropped.
>
> Force update rtw-next, and add tag rtw-next-2026-12-02-drop-shutdown-ips
> as a backup.
>
> Ping-Ke
>
