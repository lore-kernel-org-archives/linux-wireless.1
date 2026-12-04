Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365673;
	b=chUJnXm0V23amAuHy5JM3wMnLtLITaZLwpmq+xDQSRZteGp7nbrMRIQoI4o/UJV/f7qF
	 0VfbDq1HIztwf8WtwxPGmg0SyPBpnqKIY1GnrIdBc7GHchVmvi2jBTcJsmDuQUFVxW/6R
	 J1yyWF9Rk4mh/9AsLqcMcSWXfmHYGTmR0JYnhZ6HQJFzfMkfpjavdQyPY5ffuuY71dSWn
	 tyjgBXac6gFjGXFhjPNVJuAcjoho/SJur9WA9IscZNjXd/mYITf70mayw59y/s14OMyPq
	 FkgpPSYte+DpQo/tXK4ycRD0Gj7DwBdDL7vMiZIZqPo/NMAbZ23Gn91c4sk72gYfifQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=umkQUbFV5yfUXZY/QiqGZAj9zUwJ3xvsjT3T1+gIZrY=;
	b=o/j46sci5gAMz3tPv13uYi9Zvzdvrd11+UTtaDVzdVwHJNLwlY+b78NhNIvJN6SCUm2A
	 VemSMfsl5g4HWupw4NHPL3cq57wmv/9tbjPea0qe3hWjH1IZfQjVn7Hukg9fJBJB9sd4+
	 A+IF1P50pnDFr8+HuAavv5ubvPEWxHu3hvbuicaV1igIcWmTQ/iQeUrlaWCsXReZx95AR
	 BJsNQi37aC7LFX3xw9JirGXwqRykLdN54oKETKLrukNzu/+YZSI43x3cbf4f5R2PegpdE
	 Se0J5f3CgOAj6hZewfVXDsEwSqYkYC6p9dXBANPduE0sA54+f9P9hgoYZqHYUGcnvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yLJlvdC;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61980606A332
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 06:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61980606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yLJlvdC
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so3600885e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 22:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365672; x=1796970472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=umkQUbFV5yfUXZY/QiqGZAj9zUwJ3xvsjT3T1+gIZrY=;
        b=0yLJlvdCnXkt5KqQcDopiuezTTJEpg+jgXTzzYMYkvLiayfiM/pYuAQQZf1PPguxgf
         jNkDUkE6yxaUvh9s4+CrenwBzpXoXvEqnF0/Y8UV9Wsr86RWqeeMmn9i7r3XbqCtxqYr
         6zhuoom6lPHgI4wJ1HK4it984fFeVueafjgab9rwt3+mQbKDGzWwQw9gLRTBJqdIk6NV
         mxWC4U1FsfR1SjAs4sxUQKFoRZS4AuBo2T7CDQihNfl43rvfubvAvdXh4tEwp7gTRZlp
         uvuCMI3LmzleYOXThDdqg6Oi2AcsmSbZFB/xPs4q+4RPegTPPn1o3IcdTCW5ShRAoIDf
         DahA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365672; x=1796970472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=umkQUbFV5yfUXZY/QiqGZAj9zUwJ3xvsjT3T1+gIZrY=;
        b=bPAKS6i1eBPh1B5mIPQvSPQc8drCOD3/7EG9HH82RrlqJyW5F/Tw5gocvFM0G9pABC
         qBpc00ksEr3w0Eh2OmWq51TAGZTkZXGtvVDwZ+g5+wKDPZMX2WlE6ZBwmlMGLi+jBCgS
         UvF/5u0zaqh9VB8+kba/N8vSwaiPGdM77MbY+EoTOQoJ4BSLOAMU9X+9kut7PeE0rH09
         wCyYzD1GmiYIFh8DDaHquiIMRRXf5kCPYSIptMoF//mFw7GWqpE7H7uA2FoRmMT1PQ8U
         Slhq/6acc6SfUDnr4R6UkWGh1GxZJxNe3Ipxc2DdTdxuKNRG3OVyUHyxQE4wsegxaePL
         8D3g==
X-Forwarded-Encrypted: i=1; AL+hErErLbrT2OJAFXZRRzRFoolNM4nmhn8hzL8M9Fl1kP4z0xy2kECtU/k+dwWwrE8k+E5DQmDf9+DlsMz0/izCHA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rw3HnuGiamjbJo6BKUAts6y4SHO3c2wv7sx3cvLhTjyYySXFA
	CN5XdaOsUyRTfsgTcfxPvvCv3fp4ynwfMMg2O85rc4o5bh0njuPd0uqL
X-Gm-Gg: AZFdTZc89cjk2bpp6mT+OZVlnsQ3szm2jfpYiyZvNm1VnthC0OiRK2FevjWU3qnh6EC
	mFJtFf1ubj4WGUUG2kyAfCfbw99et6fr/X+KVldKN5WlMDaupVLRiLMx+rNsvygtsIPxXe2rbzW
	Ersfw/q3o10xiM49i1JOjHTBteuvF73TqUxyE/0HIZB+pBudQd1bMmgdR1qsF2m6oAcEUIqknIr
	gQN1U/FACAah3xo0BmfUjc5ZJ0If3LvlcUMC6ityRYEfG19EcfUKZR0fdCw7W7/Vh9iqRkJEh76
	PyN4hRHhNocNqDCBBrlbLuXX0qfo8I4yOoy5BV0pcRZBx35TTC1skFEacBeoyqnIo1/W1ZBYltj
	4Uwl+kxADtv/EcNOSkrkEhZaQeTlzf6Yu+Hr4dXjEoGbHtcqLfnVMFNCZlXZ0wpXRiT4Da+x0sm
	z8JpIYQF/F1e5mnMF0trKWTKjUjJBNVonPmk6FjbLhuwSBUAQ4FNRjwRsZbu4O6XSo5EO1lgUp0
	DWbAaOO3z2yxl8WPnvqt8SRmK8OWSulB9yfMJFXAe0EE7YO/kywLMCy9y1oSWF1BTXbZNrFsMxU
	1g3O+n6EPSD4ZZYG97oRxjEhgKGJ/Mqu7D8=
X-Received: by 2002:a05:600c:8b71:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bbeb8f95a9mr15092755e9.32.1796365671603;
        Thu, 03 Dec 2026 22:27:51 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm3595366f8f.38.2026.12.03.22.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:27:51 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v2 2/2] wifi: rtl8xxxu: append the FCS to received frames
Date: Fri,  4 Dec 2026 07:27:50 +0100
Message-ID: <20261204062750.3882079-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <4788c46f2ab44f57b52275ddd06c4d83@realtek.com>
References: 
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

Hi Ping-Ke,

> It looks like you focus on RTL8188EU, but your change apply to all chips.
>
> Could you at least test another one to confirm it works as before?

Yes. The RTL8188EU is the only rtl8xxxu chip I have here, so I have
ordered a TL-WN823N (RTL8192EU or RTL8192FU, depending on the revision)
and an EW-7611ULB (RTL8723BU). Both use the 24-byte RX descriptor, the
8188e the 16-byte one. They arrive next week; I will test them as
station and as AP, with and without the patch, and send the results in
this thread.

Best regards,
Mehmet
