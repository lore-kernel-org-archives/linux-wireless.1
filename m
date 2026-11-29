Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943878;
	b=NM3nyzG0WQitSxgBnC6Wo8pWfOyje5a0wkudx87pN7AANVlWpE1R+xTICU6l+djbqLxy
	 AU1/s/88tXnSAnXVVwPdP3JSodj8rXebY8ewzBZ14fgE9huBenuA+ozK6gN5B9YNdtGSF
	 fTQWfRoHbW/9GWQOcQYKs1PrlIJ5gXK6znle34BR/sQ9jorJWjRG4PUI0pRjSA8D1pFsJ
	 hAYbiENgkW4KBm5x+zXeir2mSKDyKPgm1mEwqecmXz91M5qDjLDwSlfQtWvHA65eOC9Zc
	 Nx3TcQFnIBtZeo2jgNApKU7HBBNAzHCM8dNtRmvKE2tdqm1cAx4jibklGEbZ55BWnYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIuLMHhKprgS8ZNV8Vr33H5dWzQ8EBurnVq9/bBElqk=;
	b=nhluL4qOLykClH48Umu8MkmMmAHWwZRyYEGyV58ccEB9EQZMaVQngciSr8sYfBurMRG/
	 KzQX8/7GDpTbe1HD1E2xbU2PaVzcFz0MtNgAuzLOSobsVoFeqDJIBf9n5019Q+3H2vBKp
	 EhRcjoZ6TKLh4jjUhRjqnTEPbnOS2gWhLSpUb0IXfWGcdqm205YK2p9mFgzT6WsJyoYbb
	 /H1KdYV8X4CWZfjgZuxSvwmSDs8fBcN3OD8rjY2eWkra7kEoA4crYRkbB7yf/ZnOWP++l
	 NlQlQw8yWkZva/bBgci2XRTG4Kkma5umnpK7ja3k0Rml/Xr65c899uZmIhuZtNrhbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGLtmuLr;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E51F606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 09:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E51F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGLtmuLr
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so91214535e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 01:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943877; x=1796548677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZIuLMHhKprgS8ZNV8Vr33H5dWzQ8EBurnVq9/bBElqk=;
        b=wGLtmuLr4kvCcupJS2tzmhgnKoj9SJ4lCPPvMl28GUipKya0SB0zpCWrF4i8FTSA3a
         JzvfQRRoDOL7bOpTHY73pgV6EyAN4hT///INl/59/rKQbkzbzsXF4i3fqw609wJ3RY71
         /X2CsyrbzbGYVVC8lrtGApLlsqDXR1n/4pAXezlOTuyFofEXScdgOrug5YOKTPJ/+kol
         tbHv1nOZ9FMRaWNxdc+jWJLCUw4pHPF4Lftkrqq6oTJmuhTbkK+rgd9e5CCBqzRF1C22
         oicxjn050C89TxNNagkX1f+P9SKACnLk+LqzK31dvKkoJ2gXCM5mX/MqRd9NqCh8FIxD
         6X1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943877; x=1796548677;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZIuLMHhKprgS8ZNV8Vr33H5dWzQ8EBurnVq9/bBElqk=;
        b=QEqVGaTvK5s1ryNGATwlD/vFYgZEMVdYt+aDFvyjGi2qngmb99qXyWr9cv/oHi5zgB
         4+D/VQwrdVuUs92TDeSGyFvxsbMu1A3loRvayebU0932yWYkQqP2wX7gmq0BdewN5n9U
         HRrEO7MgvhUEwN1qaOTT9PalsnSvk6pVukNNjRlgTT7jQ5by8YdkFxjzmQI9DzJsD85S
         XsLL6gPkfjWH7mHLWRf7iTMNduxuFmuCiyj1VsE7yErZZTDyQwZ9ROJmJW86FR9BM+P7
         gW+mgqX6m3FYvIr8cQR7FWddR/NogcRoQ1CSGorcFM9B6NxhlqEO3ozOhUD5E1uoyN22
         A1mg==
X-Gm-Message-State: APuU4Z9SLC7PNqi59c308qdvag9sMM+1EHhQmfgpgGJcCRGGbdM0Kpax
	yub1iVYmfb6PMmeYvN5Ir81xeh9hfpkW3ICFzaa2M8Q+jHxLSNxxQ22YTN/zcLQk
X-Gm-Gg: AZFdTZeQj5jehHxlEXTKMBbJOQC/udVc8VPc2vU50t80hGe3N/Uq1wswbkEveFxUHRG
	iiQQ/MThxyNMCpe6M2ye85VAgQoLNIKgy8lNqvYvz2wg4FqXkhjHN3Tm6PbYjs/iM7cI6XujM5Y
	CJcoEOGcuLCicKra3LXl0pVcHB7e6vIo9W/kebWAULvYwaw3BlWzGuYv5OFRHE5+6mpt4jY8J7e
	EwQEqrWuU87syWuLZgXp95U5UgP0GKvfBchtnmTb4+ZSc6/aOoEjONDmxn7DIsHwpD8SNcZdTWa
	gtVNrgb+cQgXv9OSPAJ9dI0wircviUR7AX+97dgN+pEhE1wsRYi6SdXNMunhYahvb0Xy8Aoq899
	sXJ0CMi0cHkPvAb1AIrGkhL43Otb9dGLYsxCrE58PszGOLUdGIXRuA/JboXsrjQb2VnBQqqLl4C
	l4YzibiDXOA5nWXCviFpHK/L1MJiL/3HFbl5a7VTnQXQ9zvX+mUZFjpvP+sHsVhacCKQnvWZ7wn
	IKuKzJ2m+Lv57OggpBh7NUIPqJCprc5lhjzoDvxJgT8+37xMfKPNE82tbvYRPr9iG9uXEFuUcM8
	OlYWF7QUlqU/pfqG9v9gefAzr/JtV2cGandzUoh/YD5slJGVA9iA4xT2iag+CQ9CWr8mY6JsEJf
	Z4nnxF2DVmeB6WhRTR3vwuerfhXH+WIVBjVR1hfztiqMuA++2H7Z4qhfnV/+jhiEoMnd/sIg73J
	QSgUGByvU2RH8S9YdZmyGeauwkO1dxbMGIjvbnUIiS+W7bqx4WZIuD
X-Received: by 2002:a05:600c:4f15:b0:4bb:6861:657d with SMTP id 5b1f17b1804b1-4bb88923954mr703337525e9.21.1795943876523;
        Sun, 29 Nov 2026 01:17:56 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1160384075e9.11.2026.11.29.01.17.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 01:17:55 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad DPK result
Date: Sun, 29 Nov 2026 10:17:53 +0100
Message-ID: <20261129091753.6977-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <e743abd631724374b35f7789143c11e7@realtek.com>
References: <20261123193413.71430-1-pepe.schlehofer@gmail.com> <e743abd631724374b35f7789143c11e7@realtek.com>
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
> Can you try if any difference from attached newer firmware?

Yes, and path B still comes out bad. With 40 AP starts per firmware,
0.35.80.3 gave 4 bad starts and 0.35.124.1 gave 3. I am sending you the
logs of three bad starts and one good start with 0.35.124.1 off-list.
The README in the archive says how they were made.

Your file is format 5, and I loaded it under the fw-4 name with
morrownr/rtw89, because the rtw89 in 7.2 lacks the firmware feature
checks for this version. Is that a valid test? The driver also drops the
DACK reports ("unexpected RFK func 2 report log with length 117"), maybe
for the same reason. Which debug mask would help you most?

> Is it necessary to redo whole calibration? Can it just redo DPK?

I have not tried redoing only DPK. A full channel RFK fixed every bad
start I retried so far. I can test DPK alone if you think it should be
enough.

I will take your code comments into v2 once we know which fix is right.
