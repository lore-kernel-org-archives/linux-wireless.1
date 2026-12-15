Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312243;
	b=GL64+jReBG1RcpRcc3HOQ31pNeHHvW3M1c252/6DX+GuBjJh956LnEbu2Zr6KCfoI74u
	 ZeXEAO9jFNpokqCDSiZ76jzzE5TpcFkjjlz07PZyJKsdkEO8/ssWJVjcxm+J6WFnYKjzh
	 IOry2P5i9B1MvgLV8bg+i/M6GtZQgIodEwaXcLZjknjipbqT7zErJKHng5qrY4sFLWE+b
	 iXrgnecSfRMHUnGex36BZPBNMM5wdzmnun0frlBzOyuTZjx53hdEyi4b8kOVRCoK6xNn+
	 nIao51MIDKvGu0alM0ux6ehNNbadvr1NBZ1Xj5UtAuOpZ+5sCi3gA5ct9REn6NSqIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ber/Z2QGG0Lp31HYwaSnYhCZUc/cA0Xt60jHNFF0fxU=;
	b=sNktweuwLpoQduxlblG9p0NtXCb2KZbhKDXyHcXCFNk+vhRwxsZUjJ12qIdzRiFKM/87
	 OewywauQk+rc1hTHhZt9N/2KI63ZLNR34+QurNbGL9uDjtkE7PWhHVSgX68I00cI/3n+C
	 YR6ZanzwrPE0I2begIEFMTq0p4ZHwMNEP6kgPnGdMMix+2Omz2eB/4aEd81I+wkikXXrk
	 y1VW6zPYBWBlKee2PNs7Rp1KBmm9b6Md6VmfLanVPIzTlKimqULKeChJLL7fNuBCoXdJ1
	 OsPLKLZ6h7gcaPBop9M9UAgEuUUJPR91vj56NuxcWcEaW5wp/w0dqx8sfiBUK6UpoFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmTVIpWB;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76921606A331
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76921606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmTVIpWB
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so3179905e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 21:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312242; x=1797917042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ber/Z2QGG0Lp31HYwaSnYhCZUc/cA0Xt60jHNFF0fxU=;
        b=ZmTVIpWB6SWD1g+K/iubYAj2fNIBvHcpUzAYsBID3tXyPhYzzRUMLNQxbDcqg2Pf7b
         M2mUMBPIc7ciIuSPDdgVJcovASnWnYovwY0ilTNnEFzLKAmmqelLE7k4t4k5ecNfHRuD
         ZvBqCDdNRWXItu0j8z0yn4HyGH28TyZ6AD4dkJT6wMfbAzi/1EiyOUMPQ9tAl3utdgEM
         m1lmqzYPs7hh2JK7wsiT7wWD6xynLA5a4+ugZARpkBn9ZL1ZH8ocLEF7r7GQHD5FVPnY
         HbHXBvzvJ2o7UlA/kxU+U/z9uhq/zXkVerJK/lmKw4+HuIdjqJ0t44CmaSVYxZNERtWV
         nO5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312242; x=1797917042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ber/Z2QGG0Lp31HYwaSnYhCZUc/cA0Xt60jHNFF0fxU=;
        b=WOWVDwfO5DdE6IgLkgVE+WLLtMBHowcmaVzKrKuszmVYPi6zZl1+NikKpBbIBwNjVu
         A8dfWY5VrFgReEx1vtv8Tci2Vb7KCTEYZEUiXBadRkIziGRC72k9eAsTPBZRQu/GWVGk
         RvhAxXEL8agI9D6SBykDQ/gCjKQu2GX+f8qdEbyeqzIHZ1T8ovaOG9efBX6Xs9h3I6XV
         bW7VKwRvidMwxxiGt1zOq1vXwVl1FuoWbzXYgZROBYxg/WosO9ciY10G7NzmrlQPBzNp
         WSSRpYyb5b8bM8dLv2fJYVg5mGeQ/dgZpn77+33xy9Dfo4wMIBAMc/xg1Xsi8i1+94do
         o3kw==
X-Forwarded-Encrypted: i=1; AL+hErHdEWyWesw24eTChOczP8+FCwaLF69abA0T0svI9i9YGTjU7BPhBsvZhe6hLAz9LWl7SC92LsQMQ+jsVlqZ7g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8Uws6VVqebtn8yys+GFvbZbdMlf1tEGbKpElblnrEK6ymRqHv
	cPSFtFAyq5ubqJM+iHxUp/099zNALxdnI5Vk9zPrpL0EiuIVqnuuiFl2
X-Gm-Gg: AZFdTZfnRKL5CCWkPFAUEjXJgOvRjN+DwWBJ+NQYSxa/09op9x8EZo0cbn2mdnocT2t
	is5UVB7oDawHIccLshC/7D+OOWlC/wGC4QnRZFfc9ZEJda+T/JwT/EIhFiS2mBLCK1KB7GKwObw
	tLe/PJGt3mP/GiuogQYWWSk4BMzJYZg3R4q50X5o907Aea8WP9LVXrx1RXsGr2PwiDJcIHCRgQt
	XY6bX6Iyldncm1gwv4Kt6l+ST4xXkNXNT/O2iiaZEhQVvrics1+siMvN1GbhER3wfftC34Y3xUL
	KGfH7LfvwG8qUDi3oiZraPE3CBKxxRBnjNd3v+FTS2N7iiMeZq/4DPQrDMLt5A8OUq7wwFw5qtJ
	1CvpyP6Blq9TkYxdopjOPf2CeadBhu5cgh3yyhbgLnXpKsGZKobbb1ovoXRFIdob+N50Ubr2Ktx
	TpBRkPZsD15fMgKfqnw0X8fDXNijk+VsIng8pT+JjMNJ6+fU/FhhbDBleeSl1tMDUHteNyDvXXV
	3JdAFP0yYmXwnsKWbee4dfdwlEuKn12fsgHl2FSJXlwf2kUKW9pJ9NqM4Eb2V8SDQuYER0GimcW
	pNSbnT4VnzDsq5cglm+nj5g9SNLI+yACU+Or
X-Received: by 2002:a05:600c:314f:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bd8c1962eamr13684735e9.7.1797312241804;
        Mon, 14 Dec 2026 21:24:01 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm23999815e9.11.2026.12.14.21.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:24:01 -0800 (PST)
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
Subject: Re: [PATCH rtw-next v5 4/9] wifi: rtl8xxxu: update max report mac id on station add / remove for 8188e chips
Date: Tue, 15 Dec 2026 06:23:54 +0100
Message-ID: <20261215052358.2587095-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <a84ee783611846dba22d536a96414ed6@realtek.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com> <20261210161214.3325378-5-mehmet.fide@gmail.com> <a84ee783611846dba22d536a96414ed6@realtek.com>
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

> > [mehmet: rtl8xxxu_update_max_ra_report() and no mac id range check, as
> >  ra_info is per station now (Ping-Ke)]
>
> Same question about this.

Same as in 3/9.

Mehmet
