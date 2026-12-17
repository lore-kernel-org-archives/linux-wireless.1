Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513126;
	b=f6JES+NNFpGllqeCkchoqe/udJuhuXYlarF6IHurpRP4lziXaCBJZ+bZwGKfF1cb3XDa
	 UUVWO4sJDMq2F7VXYgSc9n8kg/6FMRsMo2WZ9/Msse5nOPD4cAhjjlrKboLC8Bu1AlJjZ
	 zAVYODidfLpktAktHR0HnJZZdoU64ERXqsdG3SJ+qj6ZrVzZMmEXxm8W55OMgCDhsfWP4
	 Nk/Aorc5Qq6fyPh9OaB2SfLmvN1YeJGzC4aHhEb1xKcL/K3Rm2NWItmgsoWSsvvbILbAL
	 uX0ftq3fcAca7Odz5/C3lJ12FBHrvbvUMn9CDwb/rUZHv7HJPdh/rVG3mis3UdjYICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XlYZIKFgjCKC+zplrmn91QY3GsPRkuyXCH6nLCv8i7U=;
	b=IZDg01LYUQMSdnWELb5X2XCUwWOBlcjeokX5hYSuXuf2mbTr1WtKffNKotFV9l08Sb2r
	 eRllE2xfu/YDhs3/0fXO6MkKK5+r9x0/KPtEAqWHaUjQkam6qFYEnDnE56GQNw/0rSMP8
	 ozK+3fKf2KBf1IR3S1kA7yKrV3+3tCENgUgkBwxNH2X6JjVNryMATKUdPPOmmBHNUr288
	 hD1nYXJAGz8ACTWKGcX5M+8u5ReKHFTmRlj+RMF9s+J2aZCGx2rXgy/1o0YgdBjAubsFY
	 MniKc+lMlgdEHM1kvL1t1nFrKR7Xh8UN39CeYiUglOQmQ/YyGs8+JR/vBWgI115otKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lr0ShCP8;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FB6606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 13:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lr0ShCP8
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so809595a12.2
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 05:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513125; x=1798117925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XlYZIKFgjCKC+zplrmn91QY3GsPRkuyXCH6nLCv8i7U=;
        b=lr0ShCP8Tl7xKNtpB+4q3xkfwAAbwL0Rk7uesx5DSH9zeeXsee/ubPtxtE5WPh0I6X
         fK3h7YA0Q1IXjuJtDdEcA5QEtH0YlBn6hQVDvyUMY54DcgDcIx32Ixtq5zagRjkOpsZR
         VXhI4WzKBpgbdFrIRnGtv/XMq+tWwTdvC1DytEn79zJD9F/UR1ir1Mpg1TSghcP0DO6M
         +eCb/A5zGkS8DHr5Cgf4FsJ3KP3z2iijpH//YQK8dxWIl8nIdKdpdIU03TXzHq782/GO
         EFVFOWi5rLTssOzKlSKlvKICL9gtFUmpdMLLuVi3qTEGf8d2ll06ZA8XLknCrf+9qYC6
         +aVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513125; x=1798117925;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlYZIKFgjCKC+zplrmn91QY3GsPRkuyXCH6nLCv8i7U=;
        b=jOga8DY08sh7dIZ3x71wn9VZrgutktAhYjPODdUOsy+yTuGJadUFfoXxb2P9zFVbn6
         BvBY832quEyDGJUYtBxONhF/PDcwkXUs2g1L5lDp0O0RvzKWbnKl12prWm+ev/hz4bkV
         MBPRokkwhPnF8ZelNjAjJzJCLz016xLJwMWUC0PtmVRxfEgr3CBkh80v7sVYSPeSChvQ
         l/3wz9Z9zT5cXRtT4i21mw2ncsndEFpcKXDngiooWZqCn+WMwqp95QlnX2SCu+6OX1yh
         //2dtW9dp0e4qrN0UhQ8DUd727S031MgJhuMoyruS1ljZBN1AV9fzg52vhlnE0B8ubbh
         J8LQ==
X-Forwarded-Encrypted: i=1; AL+hErFyx03DqBJFBLuJiivp/8tznZjDZJsGSUJfUGNIinBnb8qzOTqapFtaOpFSR60PKsUAqBbwJv/Yp81vxQlPwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFo4yf4er9FXpK45ZETYx1mpZLJfTy3O0NHS3c6JDaTczhFFUf9
	l4EFQ7SlABLAvMFGc6rI0+hqtG7eC2nNp1MF8FGnkzssKzIyvSatm6y7
X-Gm-Gg: AZFdTZdHVCW+NZz0+wD+P2Qy2Na/MulwWnzhVnMnzufMxDXkjfTEXnjpdOl+j8C1MJx
	c6KkUVlLaQFX0NqOgDzxka/Mxoj/zndn1tzcIoZyB1Z5/ucripzbe7HoJWPTQVpCbDcKrhBNFT+
	i3JvWGSZKgH0T9vWTk8azLANRSq0GKiINfg+E+BuprfxygdqohUP9n6an5+q6fjt01APNwvcTNu
	/5d8YxW+am/tNUY3xO2UeVnnfRar+UkmISb//ozAdFuFtHZVJ7upH9Ii1dth6vyuB8ScOCQvz3B
	miiDWnZmJ03IE/IP7Ir7xMNbnRkFD+2ZSL8VPS1Nho87TerH1M+qdB9emq8L7tr9ozcOSwmXrP+
	gvinf47eJaFKLOFjF1LcTt+5sAfBgNtKKhva2fFnUGfxKQCzRMRfkBQ8iHkDT3oaZLfPy/BI2QT
	PxcKBl/Px93ptmuTAyQGvvxUeT/vdQ1rex9jLUav3hlfCvb25Q7N5K6+wQy2MdxyByVXeDQukCa
	hVqsyYrO8fetJ3igMfIMm5FQ52IBogCLoC+9u7Ipvehd/FCg7cyMwZ9L3jfAKI+jH/obdBqpAwk
	Mx0FRH2iiAhqxFgekYoKzlqyi5LpeABRVj7NoGBCa91CViQR+Ou+VfMKG4qUFZESAG91hvE6PpC
	/fn2cwW5FQCM4z9qmVkAbzHcxdSO9/Ih9U/BmNQ8ifzaxVM1MRP7i91IW/iFg29kMTOLGaFoPBJ
	DX+9wH8b4j9A1TvgNdtvzq9GI=
X-Received: by 2002:a05:6402:13c7:b0:6c7:6604:5673 with SMTP id 4fb4d7f45d1cf-6cb34d8fd1amr1136414a12.7.1797513124718;
        Thu, 17 Dec 2026 05:12:04 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm2914861a12.15.2026.12.17.05.12.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:12:04 -0800 (PST)
Message-ID: <06dc9634-b170-4355-a1ac-dd1ddf711fec@gmail.com>
Date: Thu, 17 Dec 2026 14:12:03 +0100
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
Subject: Re: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Ping-Ke Shih <pkshih@realtek.com>, Benjamin Berg
 <benjamin.berg@intel.com>, Johannes Berg <johannes@sipsolutions.net>,
 linux-wireless@vger.kernel.org, regressions@lists.linux.dev
References: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
 <5e72f496-1dbe-42af-b9d7-b8b47f52fc58@leemhuis.info>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <5e72f496-1dbe-42af-b9d7-b8b47f52fc58@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 07:54, Thorsten Leemhuis wrote:
> There is a discussion about problems caused by that commit including a
> proposed fix here:
>
> [PATCH REGRESSION] wifi: mac80211: also accept RX frames reported on
> channel center frequency
> https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/
>
> Does that resolve all your problems as well or is yours something
> completely or partially different?

Hi Thorsten,

Yes, I just tested Catalin's mac80211 patch on vanilla v7.4-rc7
(taint=0, unpatched rtw89) on my RTL8852AE and it fixes the scan-time
drops as well: gateway ping loss during Wi-Fi scans (iw scan trigger,
45 pings per scan) went from 45% (74/135 over 3 scans) to 0% (225/225
over 5 scans), matching the 0% (225/225) result with my rtw8852a patch.

The main difference from Catalin's report is the hardware and trigger:
his was on Wi-Fi 7 (RTL8922AE) after power-save, while mine is on
Wi-Fi 6 (RTL8852AE) during scans. Since 2e57a53c00d8 covers rtw8922a
and rtw8922d (and is not in v7.4-rc7), RTL8852AE still needs either
the mac80211 change or the rtw8852a update to work cleanly on 7.4.

Either approach could work well for me, and I am happy to test any
patch on this laptop.

It does not resolve everything, though: even with the scan drops fixed,
I still saw intermittent Wi-Fi stalls on 7.4-rc7 compared to 7.3.8. I
suspect the new P2P-device change (69628cef92cf) may be involved, but I
have not nailed it down yet; I am testing with it reverted now and will
open a separate report if confirmed.

/ Fredrik
