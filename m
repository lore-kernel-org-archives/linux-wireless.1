Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312243;
	b=PKyB7nwjJqfdqwZzMoKMa9BqnUppTXbWicCF5969khm1d8A5p/sAdID1X+Wxa+tf+LmG
	 LrVBgG12GMF/PaZFpFC6cA6GBizMG+n3V5b+l/ExmUtO7mlrfvdZB7E0WRQWCp2S7s/KJ
	 OmRnvnlLNmlWfCEx13xVyTniWlzwj9nZkR8zKxTL03ApEWO8ssW/SL+VbOpngFBywqGSU
	 5I2NGIjnnXGm/lg4cxavS4PN42Fh1UaAmFI7S3rHBMeCGSdpDfajjc8xbggYzuy6dCPaB
	 O9UJgajIc0mDtyzlhdvRuSjuVJ7Upl3yvUFrPxiEMKtwioKj7gsXRqy145z3jf+9bTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lEnBfmmgKvTDYEu/MLsWYwPmsOnh5MzcgRfxzVtOgcw=;
	b=LrrrV8bbbxImi+8uPceSayybgJpuYPOF8AN3Mt0WvwXBB7hAO0r/ha4iewE7Jc93H3Zv
	 7nccNrpl7cNUL1KzydexVjCO0aWJZaty/3w6mFVkhjQKx4gczC4oxxzHTL8IkMMsO7IZT
	 etvKXEANWcgCE9cbJE1abofl1Mqm20cgRZVsRqqOjv1NMoORuAamtour7J/eBYRLAmo0Q
	 pTfnvePs1xEdCI8uO71yM2bEBotg7uZTVqVq334h+zdVlEQGDIinCQpvl4+RTmhTw8Wx1
	 dtmYclq7uaEbq3kdF4L0Jz5cviKPjMiipNdlVvd0IkBbwZ1PyqaIDUeh+jqM/I8XY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CW1zL/FV";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BF1606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CW1zL/FV
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso2855355e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312241; x=1797917041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEnBfmmgKvTDYEu/MLsWYwPmsOnh5MzcgRfxzVtOgcw=;
        b=CW1zL/FV4yJWApFgiBliR+zs0NGs6bu+bJkAtLjdSbx6XAxtOQwV3ITEF2MNGuCxNM
         6pbUa0/ynbXh8f7yQ4vfIOeGK5TWUTQQ3sQCqSwC4sDbN9sUkHODTyN7zA7sIDuXlnBl
         3+Iaz+Nh4BRbpSX7ZiuOQn3J0Om5GVzxUWd1jJmjxHC9olU/mdC+y8ebmJUfWJheSHVK
         FfI03C5K2LVq0fPmX1rL7h6citRnVL/drJwPXTaNNcSdC6W9BVlekREzH3nFJc7JU1iq
         l0DDjQI1gUiDcmD8R28TeKBNg0ps90tKioGl/bobDSrejBMmSUeWPAxGwizlYz36BLR2
         WRLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312241; x=1797917041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEnBfmmgKvTDYEu/MLsWYwPmsOnh5MzcgRfxzVtOgcw=;
        b=PfeN4HTZHGTS7VHzV2GLVG5o+kyQbb2CRtj1LEaM3e5majT3uE5kCMbbmzChjN50uU
         SrUkDlagVDh6VX8CyO2fvYZhryh0O53v1HikG9ctp8urE82uEyVPlp4LR/DwKcV3+PJg
         HZy7jBY993iKWyaj4t6bcIf1N9x79L6OimQ+VtXe42X7Go8IcigRqcBrlebb4hSJnPR9
         U9T7WQ5Bu6zMyD4J0FaFt5cuwAdJ9fNl8Jm9Ucq7LxSwdpeSVbtVEj87DDWiEgDHi+r1
         rP7dufBHkX5MUGsAGvceQocp8ykPgc87goy5dShtwVxpi+4swmxPKFIaTQG0BsGV+DRI
         1GOQ==
X-Forwarded-Encrypted: i=1; AL+hErH8mPC5Kg/FnzQkvbJfShl77sbRXxUZ7XLQNbahnElzXfO0tlIy3UYy9ciV1gHHBwGWm4AQefxCf+10r3KQcA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+w+gEI2qZOLNVlA/n1ivsDzzJWO4w0501BHSn9Z16xYxfoBS/D
	mflzG+pZRFG3cU4qseJsrfeTlbzELTThivvhCLaU7ksjrY0PC5+jaac/
X-Gm-Gg: AZFdTZcos+KynzG93xUYoWsjtGdWNc+BG69Q2o3eFTZk89hurjdr0w1boFIVdQuiZWy
	GLss3fhqYkDJ4vJHzaf1J1QK5RMeDe5g+Oebp9pOk1bMwtlKDyCR8itsqqqLuZEPWfeLH8Hp2Za
	IfKoRpGNNf7NX9mIXOd0HvrEsBmg8mt2uCTzIgSsc/2Jn+TPc3Hnk/qZbKpJb5Z5gzYmN5pJ8R2
	NhIL/uLgp/EwHhUFlzm0ZKtTsD/bNwobb8iaDaEJjUD1AXedrKC5NM7WtIDSC1Tfapa2EUSNNVf
	8p6xqG+X11jL6daEek5KynRGZdHlFbz46z4djDUUghcHH2Igl6svXuOu+jkfy+exAEfOXVeDKXi
	/NcqWWhmKtMB7WKc7pmC5fYHp5YFh7KKS66AtvkjuGJGrogUEiUI+EyDDDBZAP+iH5d6EqvLclj
	V7x9mIj/hb1Gam7QRd07dubyC4IiOHVMtdqv7hlO3KNFIvo8RaRKo3jY6TSq9GgNZTH9vk4DS1d
	vrHFvB9lLQyqlyNFEiKJ18tR0yGUAapGiZYmFbFNkDHCebOp5LiExjPIP39lVS6qB+bFZcnpJWh
	w3/TcvMMwAN+JzbF+XDyR1C6AZmaPRf/UxM=
X-Received: by 2002:a05:600c:83c9:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bc88d50b55mr113724145e9.35.1797312240958;
        Mon, 14 Dec 2026 21:24:00 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm23999815e9.11.2026.12.14.21.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:24:00 -0800 (PST)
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
Subject: Re: [PATCH rtw-next v5 3/9] wifi: rtl8xxxu: handle rate control per station for 8188e
Date: Tue, 15 Dec 2026 06:23:53 +0100
Message-ID: <20261215052358.2587095-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <61bf9ec9f38f4b8180cc98ca5d77b3dd@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com> <20261210161214.3325378-4-mehmet.fide@gmail.com> <61bf9ec9f38f4b8180cc98ca5d77b3dd@realtek.com>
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

> > [mehmet: ra_info in struct rtl8xxxu_sta_info instead of an array
> >  indexed by mac id (Ping-Ke); group addressed data at 1 Mbit/s]
>
> What is the purpose?

It was meant to show what I changed in Georg's patch. v6 drops these
notes and adds Co-developed-by where I changed the code; the changes
are listed below the --- line.

> Merge into above statements.
>
> if (macid >= tx_rpt->items || macid >= 64)
>      return;
>
> Or you still want to print something for the case?

No, will merge them in v6.

> if (!valid)
>    goto out; // (out is not defined). or just return?

goto out, as the report time of a station without a valid item still
counts for the minimum.

> Can we define a struct for rpt?
[...]
> And validate the length before accessing (We have received a lot of
> patches for validation).

Will do in v6. The report length comes from the RX descriptor and is
not checked against skb->len today.

> You might worry about the case of 'sta == NULL'. Does it actually happen?

Yes, in AP mode mac80211 sends group addressed frames without a
station. v6 declares sta_info as you suggest.

Mehmet
