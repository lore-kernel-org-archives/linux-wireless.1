Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116425;
	b=SeKxn1ux7uc3VkDGycNNSh/yv8XZqhF/p0jtatO+EdMy+1RJSR3Zkda6GFCLoa8L6BpR
	 Ovn34Pi7cObTsfw/GTO84OyVTyUOa9ux8EW+EkuzcMAZUpuYMnh9kcaTPBCv5Bf50C4Nl
	 BPtuiP6VqJyAlSb5+0vC5Z7RvWfOWiuVXWeSnw71lYavKLkLj/jgGDDlznX5St5p2aAk4
	 VavGbxvGAwkwr62nP2194mUeuOPGBmMxg496rlxQ1jG9xbQZbCpRCoeG+zgUHgO526Rj0
	 BNLrD44BKIcTQlgxfgQCbnCSPWA0qxGZm1arT0/0bK17U3z3EE2Ewl2PG/qYB8up5wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vw1xhQ/vOIw+d0AF7NCKbNx6KItW/hQZr/ITchrZgv0=;
	b=Zr2Z7kRSihadW3fL2vNU4X4pk+u8uaimgpRhTXnIpohW7vkXwLgVwOldf6dG9EK/rzGO
	 ktlLHvVR53u9Fx3Dnpftkcw9v2QZAwR8XMrZ+eHqcqoVol/WnpkTdVmLtizIdPprhugc3
	 oeL7vh6mlTkV3cZY8OAXoiIubhP/zz53sgLOj106IdsavxC8X7hxVoteJDQEHk//L++fP
	 l9AXK9cbFQ5C/MGQZFt+B2c5UEPqlnyAvkuHDSCe+86qv8JaLCPEYWisMGbOQN8XxEjyn
	 wlgiyJ/VfRUfrpccLrjfb0DbdfJq/NRJVSQDRYnMgD1gPtzCGMimKVJ0OntVaSqZX+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4je3u1Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F6F606A332
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F6F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4je3u1Y
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so78864365e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:13:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116423; cv=none;
        d=google.com; s=arc-20260327;
        b=brFwG0yv3qds/TNurpPoNUi/T8Toicr7v+DyVrS976fz4UNO2xgEfyd155e0LMzvsD
         9usMXclV8muJp3U5OswHsPthxeKyLJdrythixufNDIO0x/4PkVB7R/4aXIrNYRaAkFq9
         cMqXUclAJAI3yVxFmO/EcXml7e62upE9waldUiyW0nXZ4CnhO6y7B9ZmNm3toRZ74kWA
         VdpE5+RsAJE9qVRxjRwJ32F8lc8dyrwSsCUQdjRZ8FAFHVL95baSukDrLLX2xXgxp25C
         JIeLC/THf/euusplRng8y3cIGPBmWnyh0TJI8gLBbISCPcFXyWzrAdG42B3Fz1HAB0ul
         uFTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=vw1xhQ/vOIw+d0AF7NCKbNx6KItW/hQZr/ITchrZgv0=;
        fh=nYlGiqvEHk2PueA+wzB2ba5fVK/Yp8FEZ38KSqYStlA=;
        b=IvUvDnWQRKG0oYvFFbIMlh+EXN2Bdgmp398pUHyBRZexNtH8HMkz9QERvGfIKO3siz
         QPUdHSgNy401ygaOB5TjVxVB9HBDQ/+ZHV8ZIa/2wYhz8Sw7cQFrUC2QQpZjJByH6ZXy
         Ufabdm46aTr2eJ0W7Tx7HuuZgvxloW2aQzbkxaPVo750RcWwqI4NnfmBhKHoT/3kUt3f
         tE5ai4/P6NK0CYMSaF4u8VW+2ASnRCzay0ItPfHQHt2bs9yxrQvqmD/K4cABkPeNMDSA
         E2Z6saVx2WaxP8cSaRFnRabV/V8ixDWrfaj1qczla18bORezT5WIiWttNjBYSQVPwxlX
         O8ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116423; x=1796721223; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vw1xhQ/vOIw+d0AF7NCKbNx6KItW/hQZr/ITchrZgv0=;
        b=D4je3u1YlkWBAdln5LYxpk1Z+9Iy3jKbj90B0XC/zB47icfq7+KO4ulBW8Rw3KX1cb
         +mjC+BLJEl8+xXygNb9fQMfL/ActaalbVGGqEnazb4TsraZIRfW7+d3yMp5gU+cKcyp6
         JTN2+N2WyTSv+iV/VSm/WdWs9601DlYLIJ2LRaFqO1GQCYs18doD+okrx2TaNftmbWYY
         oJtj3f/KM5i36cS+ea12h0T40k/qC+ukBQBpJtAx7Hp9Za8ODyRP8f026zns0Kdg6YcA
         Twr1PXPVzIOQJkzwDMcW5AdmPjRsbcokYKxmTHaW5XYVeL+BYjYb/0x34ATMEHiCfkUV
         TIPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116423; x=1796721223;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vw1xhQ/vOIw+d0AF7NCKbNx6KItW/hQZr/ITchrZgv0=;
        b=I+r0/HdI9fdRtsSuTOAjJvAD7ub+BmK2BfBOC0cpb+Ov6+UPn2w5xLU2a8K2Rxeqk2
         8OuTgyiNVjiojYAQafOPnD6kE270IiRNB02+4D+GzvePvZSo1yhM/5PmYlTYkaeSXxd2
         VCqzxtc7T2Zdnuu7PbvNugNYnUzpEHQHidNPQQuuAR7e1s88REEXrHzQAq0l+fZylTeS
         iy0hasoI4BKXLrWXTjeYZfQCWcrf9JfhNpMSJaKTWlrx7x4GSEQlFJk6uUPYoBtvEvUc
         HGH2z/J844yqTMzM7wfxiF5XMB3zrAlDUxWT3MuwwgJKMq3m/jQ22JSjyY31XUqJd4z2
         yeVQ==
X-Gm-Message-State: APuU4Z+KV1HHlBMZI6j2eDwkEIqh0NHBhJqA0lrBXtRf2wDNikLk+7JS
	KFHf6yXomuMitfincXEs56hzk/YA9KPr+sELdO6oM5TBwrWuuM7Q7RzgZ3DHcqiFIVtajQCE8nR
	/7h7lq7pgvTjibJ50oIssH8G5MgBv5lrLdaE=
X-Gm-Gg: AZFdTZcqhz1Tgg4NhEak+zZV+5IdxUouMdLjaNZ74BNbAPW6uuXkcHCA3AksS0M3+Co
	wjA4LTIXRtozPkIxlqXVJOQxG1HPrLUb+HWaP3Vc/gBFbL90XoAPxUqfTF2ZVg5UGKHuIBTfvv3
	Ifr0UvI70GXNF74IIH8Dk1pl97Q3dIeMowaVC7HlzqKELddsB+KStYh1zTKLttwxtBmE4lS5I4m
	Y3pD0H4AEynLpy5NG77OZsosAJQ4rnQhJ753d7Fg10pAPkmnjceuPESoYyONRJac7QvcXOFRTwG
	IBnnP7d/pTMj3jq5+A8h0DYu0eE26eSaCInJqlIfxQavVUEHIIXU6ob+BXCY4/4N2bNzgxaNj+Z
	WwslpdE2Fg6Tcrw6tCR0naS69t7p7OB8E3qy7/B/SI4+8WeZw2Nv3qjlTy7VAw9ucWmkb9Iouby
	LNcaqykdU+4F7Cb2IQ+qNcWJpMx5k/mw+1cobr45beV31KfimoDmt87F8dTT6HCu1LBcz9pI2dH
	A==
X-Received: by 2002:a05:600c:4f84:b0:4bb:5f3b:25a9 with SMTP id
 5b1f17b1804b1-4bb88820f39mr679925805e9.30.1796116423223; Tue, 01 Dec 2026
 01:13:43 -0800 (PST)
Received: from 632542587829 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 04:13:42 -0500
From: Lucas Zampieri <lcasmz54@gmail.com>
In-Reply-To: <01dad268cab041e9b741ff7fc7940816@realtek.com>
References: <20261130220752.596129-1-lcasmz54@gmail.com> <01dad268cab041e9b741ff7fc7940816@realtek.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 04:13:42 -0500
X-Gm-Features: Aa3M54oPz-epjuvd0ib725DUgGM99NGuOb_oL_01X2f15ORbVvg4C_9N5rmewQk
Message-ID: <CAJHSGLBjDq8L5F_=vwBObL8m5eMYMEAZiOx_6McOEp7+h0v7Ww@mail.gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw89: usb: shorten the RX aggregation
 hold on RTL8852CU over USB 3
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Devin Wittmayer <lucid_duck@justthetip.ca>, 
	=?UTF-8?B?TsOtY29sYXMgRi4gUi4gQS4gUHJhZG8=?= <nfraprado@collabora.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 1, 2026, 03:06 Ping-Ke Shih <pkshih@realtek.com> wrote:
> Lucas Zampieri <lcasmz54@gmail.com> wrote:
> > The RTL8852CU holds received frames for up to a millisecond before
> > handing them to the host. On USB 3 that adds up to a millisecond to
> > every round trip. Commit 83de3a16c7b3 ("wifi: rtw89: usb: shorten the
> > RX aggregation hold on RTL8922AU over USB 3") fixed the same value for
> > the RTL8922AU and notes that it was carried over from the RTL8852CU.
> >
> > Shorten the hold on USB 3 only, as that commit does. USB 2 keeps the
> > long hold.
> >
> > Tested with a Valve Steam Frame. Its wireless adapter (28de:2432,
> > RTL8852CU) is on USB 3 as a client of the headset's access point,
> > 6 GHz 160 MHz, power save off:
> >
> >                               before   after
> >   round trip, median            3.65    2.60   ms
>
> So the main goal is to minimize latency, right?

Partly. I'm actually chasing some packet loss on the Steam Frame dongle
(this chip is what Valve ships in it), and the long RX hold was something I
came across along the way. It doesn't fix the loss, but the latency drop
seemed worth sending on its own.

> >   USB interrupts, UDP 200M      2070    4880   /s
> >   irq+softirq, UDP 200M         15.0    15.9   % of one core
> >
> > The round trip is the median of 400 pings at 10 ms intervals, repeated
> > with the module swapped between runs. TCP download throughput is
> > unchanged within run-to-run noise, 1.1 to 1.4 Gbit/s with either
> > value, and UDP download at 200 Mbit/s shows no added loss.
> >
> > Signed-off-by: Lucas Zampieri <lcasmz54@gmail.com>
>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>
