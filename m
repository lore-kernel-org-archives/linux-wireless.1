Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631373;
	b=1rCQ8KUDrxA7KWuPLN2OoDYGoWRaKP67w6oIia974vZeu1Z/dD+WMrE/xl2u8Iz70nUG
	 7Nox28zExNzL859Zg21mp7IfdvIYG6HsOu43tj70Hl0mdz1SoFvrNhM/CBASM6duNpdjV
	 r4LVUvusF3+G+mDU3bny2Gq2vcKcJQ7f1tQ4vr/XPBvAydgje7q9l8pz1KEWzgQja6gR8
	 dxyyg6WNdq+KCPXbmzL6gOS13O6YQSijjUh5z4kmUxJNsMQ6xUUQmHZ0hkhx40HNKFxKg
	 zz7rh9bbwHPz2S/G6DArxmWrscVT2/nSYP0Rv23GwHWc+ylOZ9Qp570b6Hg/DaW6nCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pm+qEKE8aI9nHcHsrMZ2DdYiFxTcxuZUdxZlBbvxm2o=;
	b=f474MxRaXJqQ5ebqUDqKg5EJGF2wLy4M2OQaG/YdQs5B2aZvK5KieZLiGu91WVNmiY8U
	 yycYYOIexdBtaQav1uzPDhkVgUQ1LRk7hYm1cWpANdwbpUx6gJZWaLI5B1gYfthJzpHBA
	 8k5hNeeVXJFAmzNaYeadtqP+J0VIIgTc+PGZ77oDBk1r7SUHd0GSy8gY7MZb8IF+8LI2n
	 xl6akKa+Fu/lpsaAvCgt5VHx1AMTLbnJUjCzoyBq7zTyB/c58lCK55QdkIZjwvQn+L0/A
	 JQesExCmOwanODt5SnqTdoj1Rn2pcBuOU7UwVB2oLV/DXBsfYdBkGD+3vrmFNgi0Phw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z97ZhxJi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAA8606A339
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 08:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAA8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z97ZhxJi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1951511f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 00:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631372; x=1797236172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pm+qEKE8aI9nHcHsrMZ2DdYiFxTcxuZUdxZlBbvxm2o=;
        b=Z97ZhxJiSUQLQl2NhuVCjUgurm6+1O7wqlV8ErR8D/+MF0lKANXFfJpxRgHBjAszT2
         m0wj4v2JU4ilpyGclqFAa+2xyrExxap45FkrNuZrlS6NreZoTCb4j7V8sHJyOE27OswA
         ysB14Fvj9bZ9BE6MsFuTFr997JQkxHFSXm2xSdsrw5FU/n1gATI8jJfCoC9oz73jV4lx
         zQqP4WN1PRQ+Z7+ta4AWNzEBVumlOC/6dIkgyuivm9JUJ9fHuQJPKKIInXQXlczNmByG
         kAoC8omMC5GVmgPlQz6WkVPNJc/E2JqC+E1noqP6nSsUun7QgPEriun8BOh5tepBm1SK
         3B1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631372; x=1797236172;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pm+qEKE8aI9nHcHsrMZ2DdYiFxTcxuZUdxZlBbvxm2o=;
        b=a84Y3eU8S4kES6oBt8sAxrbGZMlHkDEFWR3Ij1Df9yHUGBihDGaVXvJuZLhreKmcfP
         SEdcZBwCEziNHfl4/1SzRJOA7CuDdevloI2p5q62zepJYMm3d8yyCFv9EuSyDExrurgF
         aRWqRgGP/ezsNwojF7sh86JGKvcNhRFmUn6m10MHcZjboQ7ofKs6uEJvtHk2GIIuMmnV
         Io3v2Rydebv9zb+GwLXok5RkTp1iWq1cfCDvX0Ed6WAxgnlFMeGgdsYcyVLvg4ENS8dX
         Lv2+6ef+TLYbtjRqvbLRptLCLHuYb7qrHvGzbbt8DJSNiPK/H8NQ1TlvcC3VW2t9RHyz
         BYOQ==
X-Gm-Message-State: AB4q+uH/0TEIdD1lzJZK8tFv8EGliekuia4ozZjaX/2g3wzhWsyIQ7UU
	1AHjLBbxI5M7MVDmlvbf3vF4D0//7d9dkmEcaRWtr8B3GpSrZZzFb+Xi
X-Gm-Gg: AZFdTZcPit7LXnP30sg4/WBH5JmSStcEBxGh1RA1iDVQMY63fLGrMzXnDsdWdbxvVtl
	S6TOODxY5Af2tFGyAT8k6ft4PiPm1Z5esgu7yvm+Vm0B3LV4d/66kMvxwhR35AEuQwUuCNrgENi
	U+NiESg/lXYB1/eJfgYvhq922bbOuOr9V1LCcP0hcFTTeVW85RelqpNHmGvmvYWoeesKoMVPzw6
	HWXtIRlVTNxEm9lRgrHmUC1LTx8VAl7Ygu8sxjXaG+MeSIUb2yFvIscd2xPwT2x51+jgK8MiTxc
	fxUX4K48hFF7d2vnrnwGjdmody/i2BQYmhMkRCNO4HivPG7mDe8A0VgNjdnUhMQYbJqvzrDldHR
	WsvVut+SdX28z7b7uY3UJGU4YCJP+Reb7efwROc64x27nNpBEX8GZ38Wq0uoKdzWhkOG0h28RC/
	gtlv+pd9k32KNoj0v1MTOfHIN1jQZjXcWvwoPJr0DDbRCI8GPOUjr/93JDQDBfwzUC0QtBkYKMC
	1tmfgrc7usObgcL2lPDu863MzEDhHG0s0bPocbWcoYgrfpHwhwQ6gXs2ajDebyyhN0mWVAbpO3c
	N117gDjmsJcS6u8sa//RWor7ANKjlrt8G6mn91h77lMFJ5d0E+ZN0bSw4pc4IVxxLKgoKu04UmA
	1EK6RXubInkt/4mlyAi+4lT7AOYoOzbAoAlxZBQtMlHso7DXmqorWV7jTki+nu07lrQIQjEuhwP
	T2RY9h5hoX11ZRGX+KWZw=
X-Received: by 2002:a05:6000:258a:b0:48e:3767:d885 with SMTP id ffacd0b85a97d-4d1ebab7850mr18498020f8f.53.1796631371510;
        Mon, 07 Dec 2026 00:16:11 -0800 (PST)
Received: from localhost.localdomain (89-24-33-43.nat.epc.tmcz.cz. [89.24.33.43])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm20557646f8f.17.2026.12.07.00.16.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:16:11 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad DPK result
Date: Mon,  7 Dec 2026 09:16:07 +0100
Message-ID: <20261207081607.46986-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aad2213fb97c494c881c256a07db992e@realtek.com>
References: <20261123193413.71430-1-pepe.schlehofer@gmail.com> <e743abd631724374b35f7789143c11e7@realtek.com> <20261129091753.6977-1-pepe.schlehofer@gmail.com> <31b6a0c046fc4d6ea53b967c965abca5@realtek.com> <20261130092941.27672-1-pepe.schlehofer@gmail.com> <c91c3a9e2f5b44c4a1983f245a350037@realtek.com> <20261201113337.4073-1-pepe.schlehofer@gmail.com> <aad2213fb97c494c881c256a07db992e@realtek.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Ping-Ke Shih <pkshih@realtek.com> wrote:
> The reproduce rate is about 0/40 ~ 2/40. Is the rate similar to
> what in your side?

Yes, it matches. With the script I had 1 of 30 on channel 36. The
table in my last mail has 26 of 160 AP starts on channel 36.

> another RTL8922AE client, and ping ok from client side. So my question
> is that after it flags LOW, did you can't connect to AP at all,
> or how about the rate?

Clients can connect and my phone could ping, but the TX rate of the AP
drops. With path B at 0x2a on channel 36 the phone got HE-MCS 2 at
40 MHz under load, against HE-MCS 9 at 80 MHz with 0x33. An rtw88
client did worse and lost half of its pings on that AP.
