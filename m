Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969467;
	b=eHWTpYaHmDsKkPpmQmnxrLo3NHzUT59a9rwXiau5SBJa0nRQam8EL6w8+n1hYQZ1gTEv
	 EcpQ1q7yvOWR4TU9J/kOhS6SExtW7YDJfsHj11PHYI2AjzWOXoM6l8uJF6gW0yNl2Oz6r
	 4Uac9QHsp6anRu0sl7xojdjcYdXz9Sb1eSTLIFJaH/WPjPwzmrplbESCrSV/h/eTJP+zS
	 FtdBKSymuCJ0/W9Lg6/nR247+jns4dYGpU9J2RjLcqZqhAOGtInsRR+F19YlGFGdOMguD
	 Zn5ks7mjb51ljFBMRWKnZDbgU+/H/u9QH5gwqy2qE5GpL7hpxhpdssbAm1ZUpdVtQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A9F1Naouliak0kqvZzR6OTDo10WK1z6uXOVxzjQdLZI=;
	b=OCLkXRicobPhpMAKtQpFgg4KMg6FQGfHRO4CCjvhIPHW5LJAaSxNWzeFXJ7GO6m7NeYx
	 hiDOYWff1y5YGrQr62FNDdjFU39t5lJhX1Kq+5GerLxlsv/Ea0eeanBsms7ZmLekCIGiY
	 VbpjXY92GwYdhNGEiUpNZveqkRi0juu8Ai7LSxuq/0vebOQfd8Agmv6yLAX8vIhGoFevx
	 L6Q7MldJEOeIIFEUhdeZj8xot5/0GSVnaFvSL4os7GZgkOBuGbQoW81pgI8Dh8o3AMtZE
	 mvWGCplVq8zOnVop1O+HkIqrJp4odNZPRWYkeS/FGbqs3uqAAtUEU0kR45KPH65Bk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szM0swYG;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBBE606A33F
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBBE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szM0swYG
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso940333f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969466; x=1798574266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A9F1Naouliak0kqvZzR6OTDo10WK1z6uXOVxzjQdLZI=;
        b=szM0swYGwZ2cf3ta7I7fSFvzGmXguHDO+UD5+zb/SGtpH8LET7N6PB8fhgOXV9JIFe
         T9J3OWVEfOs+4ZPmOA32N2RcTlCTJhdG8PciLlVMXz5oWnGY4huk/orlU9/GsEw0ZDm1
         0FXvHyfXDqmGeq7DNZa9pW0fbJkiecmn8Pq7frZrFTJLlFd34eOTnBx/pfUaLWA24GcK
         Zy5EA0LmHejbt1RcuqxczIygVR/NbjG4tDtzVD/MI5AXvO93cx4MDZEi/nV355IMo1+v
         afFP9gWGWLiUEln907KONxlKWLyutuj8MGABu/1BhHqFDVq9chDPMBIN077bAd4ZPaiM
         DaYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969466; x=1798574266;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A9F1Naouliak0kqvZzR6OTDo10WK1z6uXOVxzjQdLZI=;
        b=VQEz0lcch8K5c2ZkmJfA6EaiGQVuY8CNrxL/WEUJ80G5+BPEGvLSgRaJGTNOQk4c7e
         oGZMCu3/eGw4r2g7A6V7P/YpzaNrIeCohPBp9g5KBXPWshRv3DA3qeHKrnZZeHeghPs2
         sSneHWyjnKOefdNsV+Ell7/msVPqEI2N3kDpjfdgMjM3H/je5ZJOAm3A4yWPBj6Ly8gi
         Wqnhol6nEs8u6OsY/b3dJT0ZBSo9TTeDytZfnhIiM32P9CLU3RRVZ7xUA0ddmTwMhYQY
         42SV1bojmbcqI2VTFsB80z5JdUohp2cW8tSiu9omMRFdcuAsSQL+INzTv/TkI8cp9BmN
         77mA==
X-Forwarded-Encrypted: i=1; AL+hErFMII+NbobVgWvG7DCdPnnTPZQSzsWC6JFSHjmPgndRjlhjQlqenJZsvXQbgh+Iky2OVURvhSPu60rbWVezFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHosomgyOnEfwJsLxvjjHA8k1n8vXJjgliZUZEZQqFuEC2mkWCH
	tLjqCLRm+k7nkOPzni7QQviMsXxcC0ogP0GS+N+UW1zhMmq80oDu+Mf0
X-Gm-Gg: AZFdTZeAasO6I2vvgPCWTVccbL9DPVY2BSGZA6FjaN1aQP25wNWboLooVsOhDHAjhhT
	icR5l7Ey22ZSt6kNWFyZrfjDqG40zsvmQ1m0IW5djsUNF3eye5e1ZzbcsBmyWbtjiqYIkG4VQ/T
	gnhzUmc++dnc1LW+94jhO/YdqK380E/uIVdwnnsCB9hNnz6nUR1HNAMsJGHnGt/tjGJ/m+5miJv
	7gVUpn98kHbhvItdhmlYS0ZAXB0xPpWbjyJ8s8Lr2aG0BYTKnQE8Ch748JwzMvkdmdKpSPU+j0x
	YTEpZSIChEAdCXDlBp0XGvVPMTX5p8KO7DswdjZgSfXMy1ddnhIW6D4bcw8/rLvo1V3yxtKddLN
	r+cuOhOEgqUrOO9dIC1fJR2ZnJVcXT0kB9Z4/+3wdwl2tU8awwAg1fZVsu2j9nrB4w4vtHBH+Yc
	7F3bbF/P6BOHp2uPcO8ATHpXZzK//Kao9PRccRENC9Ddj0bIrGyoyPIK2no4lzsst1tCCB/gXkz
	OrzmX5gtZqtKij1OwNmsLf677fMd9yKj/xZAJba1e6uMNYk8aX3/h2Pj//8AFbQR3mKI2l/1nTV
	2I8IX9ktWioVxdRq2oLUKmGj99EuMb+9ydM0m4rOxjfc//N/8+hHpabnuEiK/koJW5MdarFr8Ih
	ybrP63MDBxCCXaIxqpIGVE1gEe40U1YE1hMZcLcdtwtIUlvMI6Z8qSxVT0Z85QeX7zcNCDOPLoC
	lma2URgr0T1GbS2rRAirupDp4b67FFMeVbkTQbrKkEZQyh5in2p/L+pEL56vw/YsplbUaClfJXi
	ChmqN+3r/XpQygpyNLn3ujw
X-Received: by 2002:a05:6000:1869:b0:4ef:d1f6:3e95 with SMTP id ffacd0b85a97d-4f00def0dd8mr6301224f8f.37.1797969465664;
        Tue, 22 Dec 2026 11:57:45 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm20862363f8f.2.2026.12.22.11.57.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 11:57:45 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: Re: rtw89: 8851bu as AP on 2.4 GHz stalls, station RSSI stays 0
Date: Tue, 22 Dec 2026 20:57:41 +0100
Message-ID: <20261222195742.20343-1-pepe.schlehofer@gmail.com>
In-Reply-To: <4b275bd5-8a44-42c6-9388-ff1e7feb0cb9@gmail.com>
References: <20261221171525.98755-1-pepe.schlehofer@gmail.com> <4b275bd5-8a44-42c6-9388-ff1e7feb0cb9@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22/12/2026 14:21, Bitterblue Smith wrote:
> USB 3 is a well known source of 2.4 GHz interference.

Yes, you are right, but that alone does not explain it here. With a
real station RSSI (-30 dBm), dynamic EDCCA sets the threshold to about
-33 dBm, well above the interference. It only stalls because the wrong
mac_id leaves the RSSI at 0 and the threshold falls to -62 dBm.

In the same setup, swapping roles so the RTL8922AU on USB 3 is the AP
on channel 1 and the RTL8851BU is the client works fine (20 of 20
pings, ~100 Mbit/s both ways). With the RTL8851BU as the AP it stalls
until the driver reads the mac_id from rxinfo_user, after which it
works fine in the same place too.

Josef
