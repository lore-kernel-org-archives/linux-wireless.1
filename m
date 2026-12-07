Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638273;
	b=YymacvpRJcED0eI3Y6mc3yx910zihLj77PMmMMUtCxG85ZcCNQ7q9yWZ46W7fhQHeaDM
	 oe21UKkrrFcf/MJbTy+wDUQtGTZ0nKCSjVBzBO4EhbxG87CbPliNkUbIN65iCorWoC6An
	 7GbKAQsdUm9itZ/0vm3u4uA+mW/JXEyjrSuID2/aTBl9fCOQOHuGg2vaQuZyBhNTUqBeq
	 3PwHbTVMuP4kL7HwpFUA/wnGFjoLxQy9oajoSQdTrYruWJoULLW3Ch9JmTdP7o5ntUhwf
	 j3JmK3YrLgogAswco3PqBs2Fw8hOlbvLNj3kYkxsmxMPmlKvbh5Tn9mSlr973cv/SZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gnwpz4rJO4kY/cqGZHCR4PGUXepXlJb8ULTGcBiDmSU=;
	b=p9IsmAIhS2qgN0CPUZnDFXaUVR7uUeATu8NInBz+IyiJ8E1V9ckoAzCiRtnHhjvDwjjH
	 NHX+cugnNWgWOHKsg8qZ5KmX9ww2YZ5zm4GBW0MCnDr6qic9m4WWwB8T6ElcJ5iSB1aMf
	 yDex3966lwkRG8/mZ8SMlZ8WU8RmQEBD2iDzOZXvriSqDvD1ewTWb6GMUT260EKTOzBJs
	 DV+Y1N4U/YzhC6OnSQu6OqeI/6ueOsAI0ADEztAAyyTfB9GZPbBLEtmqJ6+lPvNhwvo7D
	 Li7vFnWORv/sAtBRHcceKF6P9kK/od8pH1t6uIBmAkjNxkna4O6Ba8DBo9jUhYnerow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A05bVoKo;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC5F606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 10:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A05bVoKo
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2043498f8f.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 02:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638272; x=1797243072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gnwpz4rJO4kY/cqGZHCR4PGUXepXlJb8ULTGcBiDmSU=;
        b=A05bVoKoKIVX9rMOjV4+E523LFFolZHUaps268fKDg/G2TgBb1T+dljKetPqg8d0GY
         OC1IHXrQZUpL++aUn+6FK5b2gkKMINK1G7Fyxpr58L5cTmePHYTSM3cDIoC9z0jSx2HJ
         AboRhpq/yF+7quOwSkwxccfRwAkAcx7HGPYRQxPcxTTZyDj49sZzhwX+vxcaxkmp7Ez3
         PAxDkT1qhJ2CPf+tgXcdu8wVXDH/VnpZL/pGVvDpMl0D5sO1a7247iDCVnr+KXJt9j/m
         5wgdwNazIrwS0QYvFdjllXVwfZi/ML+g2+8phQ1nn/YSQ/XAN9oFMICv+QCFuRvgvh4e
         tgbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638272; x=1797243072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gnwpz4rJO4kY/cqGZHCR4PGUXepXlJb8ULTGcBiDmSU=;
        b=VLaHWs0WIxdxgDyJQKdO3nOsBvQpjdWGRY9m8yyT7fOB51yohFe6DJ7l5rE3sK2vs/
         54UFcuG6rXp2Uspm8Prg8bKU5UeJWRD3w8arirST3Vw91Dip+xeWTLmhBj3vUg0XqPOt
         KSc04XjEbHYLb713yXIRCFqflwIgCDKd1Izf3BL2OjaSYpaeKF7zfwDbv++WpUO2QoHR
         0AeqVwBk6nOiuUzDg1Gqn21d2gv7cZOTuCBZSV7WlOtSz0tMVnea7+Nu/DFYV5KlfX3w
         LgWbeDlbY2QilqF5f4PIZNW2NXcDDk8E0LOpm+1GbeBM/sQeCuCpZniCryhke5m2wyh2
         0oMg==
X-Forwarded-Encrypted: i=1; AL+hErE8TF/MNdztJ0NT7B2sQHW6V6maRUafeuDiEXN/0rGtyHlPgm4R0R/PZtxiZDceuG0WHX0Gfp92mD15ZkNWQQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+c6b+Ll72qWvdQvuR6oGMA+RickXkmYlF0aUnHRPZ6rPYS7qzk
	SpN727buZBcUyLQ0xAjW5qhNmJxw6zK4QKQJlgwSKKjVt8vPLkbzIDl9
X-Gm-Gg: AZFdTZeei19nWCOvVjwpc2GExzes8vDeBuMCtxkSlFrr8bRZV26bmEYk4/7H5OUFQg9
	ANBB5lYqt6Rnq2ZdkjKDPYKCCbDWUrmnrMf/OYGZzbd7cjv5BIfdnJCZAlRUyZxoevu5Wqz0lia
	qrC7scgxjotDAxCi/CQZliKM4Wd6f0O3hYhWadMxOueIaqjoJwHaQL7ARJHwLYR2bmTvrcEF3qo
	8yk3i717mFeJmyeGC3pJmdDiPxhOw+Mdw52XNyKz4iPcFmtYdR9JUjCOKuKyIf58DYGxxzsAy6K
	9VJUbGr8HWeukRHDHULkL42cPqZGla6aUihVz5/T0Im/LKfz8ajbvNscK81QIa4iv/6dj7CopE2
	UAeznUkfc3ULw59w5x+P3Ooug7A1cmllA0vTqrACA/dfDjBWqJJTch/IxlmrVjG1SUmNjE9iPkS
	fs3HsVWIfHolgaMszYSQ6S39jmwzuQ3Cb9qM8Dlrj0VWJBiJwq9ffhjG+9k1VtQQ9zXBF4nIOQH
	BsU8iENaDLAcz/gyTKBrJMlcr4nGLIb+inA2dCb+GlZarw2bylKWbzCZHfR2VEWcrDMj5PTuu2z
	JDRsbnbEvKoeCGiMQShz4S5Ya7j0jcL97JxMuKfWJa5qZJY0fio2BvOZiQ==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bbeb8bd828mr184578185e9.22.1796638271585;
        Mon, 07 Dec 2026 02:11:11 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm115694245e9.2.2026.12.07.02.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:11:11 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Kalle Valo <kvalo@kernel.org>,
	Navid Emamdoost <navid.emamdoost@gmail.com>,
	Qiujun Huang <hqjagain@gmail.com>,
	linux-wireless@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
Date: Mon,  7 Dec 2026 11:11:09 +0100
Message-ID: <20261207101110.3541448-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207085338.217146-1-dmantipov@yandex.ru>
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

On a WMI timeout the command was sent, only the response is missing.
The skb then belongs to the USB side: hif_usb_regout_cb() frees it
through ath9k_wmi_ctrl_tx(), or in its error path. ced21a4c726b fixed
a syzbot use-after-free found with an emulated device and dropped this
kfree_skb() for the same reason.

With an AR9271 and dropped WMI responses, the TX completion had freed
the skb before the timeout in all 14 timeouts, 6 of them on the first
REG_READ at probe as in your trace, the others in station and AP mode.
With this patch, 0.9 s after the first one kmemleak reported an skb
allocation overlapping a live object and disabled itself, and one more
WMI command timed out without a dropped response. Without the patch,
no leak and no report.

So this turns the leak into a double free that any device can trigger
by not answering a command.

Do you have the reproducer? Does the object stay unreferenced after
the device is gone, when ath9k_hif_usb_dealloc_urbs() kills the
pending command URB?

Mehmet
