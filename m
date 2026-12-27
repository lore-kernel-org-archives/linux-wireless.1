Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391341;
	b=aOrj4YUuk8KPr4/l6VJq12DeAZaiDVHbkEOKr/VHn7w1umlZUpKyVZifr+pKTyozVFUr
	 TbUYJ798NZH4CSK7FO7V7xlswWr7nUi+jM/4xdmB/9kV+27lf913gvtajC1xg3Joh0xAV
	 FIz1Ypkt55SBrKw510ReO2zMP4gJiAN4/HPyTYPK/4D6RZlGlfiQXoVxTxaHpJy4q/bka
	 x1Q2hOXnQuPqQ8WRW7CKmoMM0C+MJx8vT1kIKQ1JVCwnaA8DG95+wov9GdsXD5di5gji0
	 tMigx88BbpdF7Qw5knzpY6H5HbYWzzpqaPcKn+C4Ded7dLw7n7f9pcGLYCMrEK/PrTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FmDlGbmcfkRmDIsmn31OS7iStxm+nxU4mgQ+sczFD6s=;
	b=gfhQRuEHTF8S1KEUEEJndoQZDg2dIzhm4w3kgZASIOoEtAnJBksqXucZH0Mgm98a7tR2
	 15mX39HzbSjup66irlSeOL439Nn4075/N2XuPhLVnFiwoHCC3WA0DFyEUFYhtXTAcC6gL
	 rCVfX4J+3SedVUkKt2ej/Akg49WmKPPQZT+jrHrbzg0kzgZ0/LG231YSzF/HoUND/svNE
	 7N9HrAzU4K/hEfBeUe9NZzqy448wdzTdYFsc32kfTGcZ947n0nQmNc4N1oisjq6IoHe1A
	 o07u7kdkdCBXXxMzaUW6D8ZQM77j2vicx5kW0oOSMMrfRjckWECJRvF+sD9jfNO4vWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiZnkR7N;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69731606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69731606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiZnkR7N
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso649157066b.3
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 09:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391340; x=1798996140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FmDlGbmcfkRmDIsmn31OS7iStxm+nxU4mgQ+sczFD6s=;
        b=NiZnkR7NdXNIrHUqieXoN89FoP/5jQO7BBIRuJxpEGiw8KjZtyrHI+7VbNu6MlyRoC
         Pp5XNCppH3IaSNvzm0c5DnbyjMLtW11zRmqe+zWtQqSBZ8tdknLi3cmsb0PqV7spQwGv
         VdQAGJa/blaeiacWWNwbnfft2o0oWTHbH1b+FcaSJgdmo/mXdsDUMAzb9RdWzLXJ50b6
         Nga4A7p2YCTQvll8hGwtwrfEYGRfBEjTQtmjrBBCuKUlQMWnupiBky7Zzu8jcIc09Ous
         JpvwFCv7rirTRXOegSHoSgkBZXK1qQeppWTmzrpTxB1we3KrvME+1ZGslb6l7R2H7p6i
         CYMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391340; x=1798996140;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmDlGbmcfkRmDIsmn31OS7iStxm+nxU4mgQ+sczFD6s=;
        b=tt5Doi0/W0RIbhslCAg6hxwFUTmOu2rxolUngxNOic8A1rv1XLAHKuEDQjiFUfJpup
         FpkEf+oXCDLow2DUxteSq3bEhpZEpUCPsIHhy8F/TTB57b9ub8n2Cd3vtN9FtQVx9vei
         FxAIfhmAQwlWGkCmSymK4mErZaJSB7a3OvqOO/emkNA1F1n8LV1JHfKhpdA7lQXz9y57
         7SwxfQ2PFsdhMdpfQ/1Hd2GN406shgyff6FKgARaHW43lts7Sjgo/6hBz8cP1DKJ9GHW
         uEvE+2BBvDtwTTnIEBT0VNCSuZowO0F8X3lJzDbKOono+x8kXVtXEvxTgXgBIGUq378n
         12sg==
X-Forwarded-Encrypted: i=1; AL+hErFy4D5KcEHbVJszcg+APsVsASqAqLmABf3jfh5tbbFmD+Yh/t+95yGLHcQmC1azw30N68jKmOBmi019HB2cTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfyPBXSbxu4EjIfVOlbdm++W+cingi/9Xs6gv+dCCSS8npaTdR
	PL3PFQWn8kW/T7L3nTzxbMjqctZpw+ROKpGGsXdxmBVKL6bnd1CL27GrLG6cGPWt
X-Gm-Gg: AZFdTZdgNmjULsZqwdVVwkQTOQOozRD4quqPCY6RYBc8SJP8tyN0/UnDgz1W4bov189
	hb4WfurSGKfob0QgC4nonkuaDqrjCAAAOq3mMKhGhcQtGUcHDKvAkKdMZ3mArOsVZ7delNtP99I
	mvZGEx717nj8+a68sg6kjMNhTHQxr3MYD1xeIUWWGggY/a35f3PA0TkKSUJHhxCdnp2x6fRgXua
	AvgZbKyGErjD7tl8KjgGls1imbCGDotF7OyIBVeST7Ah8SlClzxnZBnM4BHFj7z7QvgBWAvIzea
	LbfGjEUKOtimCDqf7/f6c0bdw8Crknj0uzMb8hpHixizM0jmC+BN65ndG0fnUBg0XgV74IlL/P/
	frF7dayceYHKKY/vb6dQ6EDpbsNCT6oWg34RP+rTziuYjcMP+GexAzV9WL+sneGrer/2xOhFlwp
	XkIc3AnkaVcZnvdNGkDgx9iqTpjwiW7VbsONexlhgrGiyvEWcjsxllLMQVjsAqbBHsYSbT6ucsf
	AQK8awl/jzqTbzjPtLyplrypIMmaUB9hQUAeQJzDHFnMGpuJ0ehFbIIq5CHZS58lCtJjrL/ivXl
	g8XgTCteDIgTLGXB5b1QyU6yXm2kZCnf+BH/7F8msC6PdMwBT2IvwgCi5YKUX/qzcgxOdp+LYen
	EQpZwyKM=
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr991869366b.0.1798391339563;
        Sun, 27 Dec 2026 09:08:59 -0800 (PST)
Received: from aragorn.endor ([195.136.82.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm708663866b.1.2026.12.27.09.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:08:59 -0800 (PST)
From: =?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>,
	Alan Almeida <alan241093@gmail.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH v2] wifi: rtl8xxxu: keep group keys in the default key slots
Date: Sun, 27 Dec 2026 18:08:52 +0100
Message-ID: <20261227170856.1354852-1-krzysiek.sokolowski@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com>
References: <20261220-rtw-next-v2-1-cd1e04506a1b@gmail.com>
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

Alan tested this v2 on an RTL8188EUS, but the mail was not threaded to
the patch:
https://lore.kernel.org/linux-wireless/CACfKefA0_-O=nynrw+BCuC7BqMSXRrdMOCStBRjdmn7A9mBCPQ@mail.gmail.com/

Tested-by: Alan Almeida <alan241093@gmail.com>

Alan, thank you for testing.

Krzysztof
