Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798385709;
	b=5ggIQR9iQwD7ILKWGsyhFoOzP3rqmgFxBOIz380XOf6vzr84ZmxWv0jXOlhRm7ZJVqMm
	 3Iw5OkRXxvQQG6PpLS2OUJ9EeDHX6vPMaZG3yCb6kxWD/z8HiFit+I9cqRQkUuZT7eYyU
	 tdpjKQsnCRb9XLAY1CEgu8d4SoAPdG8pg0drBGMDsYWdkTgG3tQ0C3laFbA/Ho1SqyS3p
	 UTwzxPtFStZpVpaKKpxyeVY+b230M3prI7On8q2y2PhNyH2+gGL2AeBGWveZ+dOcHJeKZ
	 0CTetsjy4EiA4XDR12oC4T2t4zp5D1aU8LIc6CiEX4qENb1fV3rsdG1sRW0U4FPm2dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/bnOYIVyKbQ4xxwARoP8dWAw9lwuUUwjorwOzWrdL8E=;
	b=nAiW71Dg+7lM6pA5/mOXSZ02xes/ephJWC7Eo3EDGi111BKmKcidrThe14yfuG1RsNDQ
	 RQmwnkfxFeXLxvd/0WH4cYBzomLRcOtVvuohZzayxRJfitTvSJCfbncsmTXWVR1Q+FveG
	 P0rHLQYd77mZcLUB5HTP4XoaCaqKt27JXZaRisk+me4sG2TDfA/GfWv2gRMVIAQdFX7tw
	 hTRiG2QWiHcma7XNDoiqvVxF5HayYWZqUuPvfOQCLHYJPR/4a+yTnMNGVpQamGDjKZT9+
	 ftuNQyVoARxc8BZICNawDtW1n5P77uX8iYsgESlH9DT5T1TozQvmB2YdylRwTvxgNYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bWdAxJ/X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F47D606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 15:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F47D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWdAxJ/X
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so5604757eec.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 07:35:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798385708; cv=none;
        d=google.com; s=arc-20260327;
        b=ltvG+ieoIbQdW2wydbSs/Oh68jGZDG8Kpu1VZO5MIz1ib784powo/f08034RfPsYIy
         +N9w6JIoG8aSwZFLw/U291sgTkJymRa6hWyhU/tEbbS8dlWKX0fmvIW90L3R2BpOF+1X
         AHsIHrS4j5LOL8IeIDiZ962UoAX/ItW9CqDwUl79XtrfCxwmjAEmXjB1MIjotvyHBUKT
         j/7FbSzsS6GlO30EH03twksn95bMKrVf6NzceSI9dLLnxTzFtev1UOiXdyI+aZDX8K0x
         IIeYD/7l5uM8NkbCnNcHhOqOafuZ1uDMY6B+vPhU+fPwbQqYE5TukFi56N45M/BTJuEk
         98ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/bnOYIVyKbQ4xxwARoP8dWAw9lwuUUwjorwOzWrdL8E=;
        fh=lW2451fL9e/mOo3q3yU7F9JW0eGezZ5YGvIxAb5/N/8=;
        b=blJWqo+FU6cvu2zZqkGeEvszwkzb052R+OQw8e9obnW/yXzmwti+k4yCfd9qRJYsCP
         5BVkpoZeJVdl5lJEBGzq+f7+0SNQIWfpMvl5ooNxZERMkv+IVTXadoCqTnBLZ43TnIez
         cm6XIpJvFjzjnqr6ucbpVL7InmAReYnyAYoYwku+Kwm8ZaLvBjvGQ5wHVKzJi0BOYWZ5
         rj2xIwOsadEdYtmm9oN6b8Jl55TJqtDnkJfqeNilYI1DYvh5mlRI48gHaCIcbi8sY36e
         SSSP5dLzu0mzV8Js3CCOEw1AB78OLDgzBwHIfkKp2hn9oV7DcuWjPcis7h1vKd+qGl8S
         ZHKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385708; x=1798990508; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bnOYIVyKbQ4xxwARoP8dWAw9lwuUUwjorwOzWrdL8E=;
        b=bWdAxJ/XDCei30CKdynAew1NatVmn6zT/sRbBePEnW7zoP7CW1FyiSf5Xza6r/nhmE
         pePgddpra6phudHNLMY0RVkUnazagX3LVUfaBAYz+E44lG9f5F39FLsPkqJYDuTK4OA1
         XJsreU4SF6Gk2jj62avTmF39ShhY8mMm7CZxYS6yXs6nvPfhy1dw9H1feOb+in/fX2DQ
         IzyHYukDQ639/LljWf4KeHbpaG6wv1MyaC6WIDNvrxugRDtitfy1cnCbZP8IdLON7Zzp
         zsnacdp1STZn6BOaSbO9x0e4Qs7qq03AxBVXYBC/Tsxmk2BxJzJmoPr1LHjMvFicYB/L
         3f9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385708; x=1798990508;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/bnOYIVyKbQ4xxwARoP8dWAw9lwuUUwjorwOzWrdL8E=;
        b=ZzXHSHJzE9fFXko0a+z/C9R6+PtPGynWmUcFN1uJE8fUc2wBeo9atKdPGn6gYVj0TI
         B/qb0oIRj+UJPYU1/lNfnPog3i0jpXk/pPQaX7xyHZcvuYHSO5/zG4Is6AXuEcL4Y8UG
         cgQmpa33gW3bCsyPT2On3XSvpcmLXrcfF54pjNspHyFoyognOXZq/v02uPPBoCAPCJ8t
         89GgjaCpQHps6GNJIQ0vKhAoP/r/4RfvmAQY91f8SfgBykdrklGguHSGnvURZfxJ7/8F
         GLGFW/53FSMtaLFjqEwIt+rU0uojmgMmleHwA4TCu+4lsPzcCGuru39lxFjIzNKHZ13Y
         PJrw==
X-Forwarded-Encrypted: i=1; AL+hErGutmCJN6Mul6uFOUKqfaEazF3L403GjpgABwSbJHYSnA7iTPA4wtJFM2flTvhkHUBvh3PibqYEzl4SzAc7Vg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdbAljVKTu/d/PuG2b0jlH7xJoqLRLnRH49MX9R4YCXTSVNdkw
	mA9XvhUYkDBslbw8qDeCaSTM5dXvDdL3bP6f25W34g92CVHOebmTzu0lszB81Ei+wcVRiN/HKCB
	DSFKH1D4xX8/p/uZyHLdgUEaz/ZxAEi8RvW5S1J/O8w==
X-Gm-Gg: AZFdTZd4FN/D4wWJMdvw05Mb6caS3ak7nu1erFZgr7glNahYsPQd94PJqoon/qB5er/
	pMGn4NMqzQJVQiU4o/OlRDKN/qfbKRGLkdxPcV/277YcF7WJHakOtWpZ5kr53toO1do4A4quexZ
	JpP4v7jlYRsZV5HYTrkDte/qqaN0OBAnfccoqeTrQGEeC4Z91daboQYiqfKhe1O79QASC9VsmK8
	3ycnnFhAppKV3uu3CzdCGfz+77ZXuze99F5LwrtE3hvuCab85RvsGKAussS2AoNGmFcB8CpNJ/q
	w2WapZI4bqH/bMbBjx7GvCMJTqZ1KP0rZEx8YEBbQ0d5UlrhrE/eTRjBiGdlO3939HxI6Db4Jmy
	8iDO4ppyiBDyhqPFYGXxA2NmdMnf9KTu6ZNWwJ/dHf0OU61J+8fWYeeamwzzAA1w0pGo7Tun0KX
	3tLib/MIxtumY0ba9BwMrTpsNm8V1bl1OYtZCwBMVN21OBB9tPGiUVUlLQyCie3nBK5w/OpI4xP
	GNHEwYXm9GCaKGGgWhWeY+l
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id
 5a478bee46e88-38b27896b1dmr28227489eec.8.1798385708050; Sun, 27 Dec 2026
 07:35:08 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Alan Almeida <alan241093@gmail.com>
Date: Sun, 27 Dec 2026 21:04:55 +0530
X-Gm-Features: Aa3M54qeMspt4aeWyjVJ56MwsrA1MOs1mrpv0v1Vv30nshRkNaZS6cdXYfH-LjE
Message-ID: <CACfKefCTDJGTqHn_r0Qp32jYkcvjoch-nNrvV0T2NQ5pV-y2mg@mail.gmail.com>
Subject: Re: [PATCH rtw-next v6 0/9] wifi: rtl8xxxu: implement AP mode for 8188EU
To: mehmet.fide@gmail.com, pkshih@realtek.com
Cc: Jes.Sorensen@gmail.com, rtl8821cerfe2@gmail.com, georgmueller@gmx.net, 
	hi@shreyan.sh, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mehmet,

This is about:
https://lore.kernel.org/linux-wireless/20261215125548.2635981-1-mehmet.fide@gmail.com/

I tested v6 on a TP-Link TL-WN722N v2/v3 (RTL8188EUS, 2357:010c, rev
D, firmware 28.0) as a WPA2 AP on channel 6, 20 MHz.

- Beacons: a separate sniffer (MT7921AU) received 88 of 88 over 8.9 s,
with no gaps. No client was connected.
- One ath11k client, very close to the AP (-20 dBm): 0 of 40 pings
lost, TCP 26 Mbit/s from the AP and 31 Mbit/s to it (one 6 s run
each).
- Nothing unusual in the kernel log.

This was a short test with a single client. I did not test power save
or several stations.

The capture also shows the DTIM limit you list in patch 9: all 88
beacons have DTIM count 1 with period 2, so the count never reaches 0.
Is anyone working on that? If not, I would like to look into it and
can test on this adapter.

I used the rtl8xxxu sources from Linus' tree of 2026-12-27 plus this
series, built as an external module for a 7.0 kernel.
The only other change was removing the body of rtl8xxxu_dump_action(),
a debug print that does not build there.

Tested-by: Alan Almeida <alan241093@gmail.com>

Alan
