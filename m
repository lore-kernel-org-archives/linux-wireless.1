Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624027;
	b=yG82Ft2GWuHQrLoPQr0Cc+mGpSfWtlNo9ykp+MzYInKK+d6HCdQ8Q6Y6fO5HTI7JX9cD
	 rskNVm0kxT585dxg5h9GARFY71ANXG0MYHj5I5TWPOh5ACyrYoViZ6V7lSsFGDeS/XhzH
	 DlO46KHbCbOTvkNNZEY6SNi0otAt38ecX45e5t4lxLuDn0Qx9xJtsqBrFNu5DrUu9HMzX
	 NUC4I43IbhlzMnDcfEa39+PUJYMAC2SXEPuIn7dcMD+H+sSEtkiwm13ee6zcAJWZdIjFn
	 FD0bhIpcqRfipL17VtL5o2BOr40trsLPGQaXFc3+TKk1/tZocWwSEg8u2V1TKT93i2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624027;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zoXdvNgLmX98q9qe8QqqoPqPoaJ77i93ts/YBtwWewU=;
	b=GSdsUwP1VrB9rcxuY0M/UJi4df8mWV4kMU/3Up6yaQs2SRtMk4slvf8tPyB1xRUxGVl9
	 4vW4jSgsEiGFw+FlWSBuGCtRTHl6EMXlpC2sJc6Te1vq/zlEHFvHKZf+X2vYEuYSDM7nW
	 uLtOoeNeEa4OIVsniqZFskWgwdm+ZcYQF6umMZrLDmZ0hUzvVOt1h8SZ0Aj5A8iiRBObX
	 gkFv8YJ3sllul8mnzEd9PxpXfWIzx0J6kgTuHNYzfDhKrqkcVchOxCYRxcYOLKzDuR9VE
	 doBh89dzOO6zVH3js5218NUxW+Y1E2GJhspyqwvY9FWspPNXQiNyC03ZQYL1wJL4V+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=J+FGslGe;
	arc=none smtp.remote-ip=79.135.106.97
Received: from mail-10697.protonmail.ch (mail-10697.protonmail.ch [79.135.106.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC03606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 06:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=J+FGslGe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796624024; x=1796883224;
	bh=zoXdvNgLmX98q9qe8QqqoPqPoaJ77i93ts/YBtwWewU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=J+FGslGezP8pZIt4KIK/fW1M1F8Mp5Se+aOnL7TgeYad/eSk6b5aTE3du7nAPUh9h
	 wpATMU9cYFkYw4XTpMEKV79Cdli7Zs11zENh3ahrCa8eVHfWkrlA/xgGE5d7GunBl3
	 1dNw+bk4XAQZ+HJ0bRDlCELo+TZaG4HklTQP77wMsXa8N1iFf93tw8B/Wn6v8WdJQh
	 Hms2ke4dtjxth51ACKluIEeASnhd2Mln4BjVqQyRTGvA69/BTtkSLFxfFjnBFwB4f5
	 zAMYvi3U7vg3uD1voUZxutUoeNVkZDduI/JMifb662ao4JYQIZUgxZQhiOA7Gw+lQn
	 Ylof7KD/Lm3HA==
Date: Mon, 07 Dec 2026 06:13:38 +0000
To: Ping-Ke Shih <pkshih@realtek.com>
From: Piyush <neonblade018@proton.me>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: Re: rtw89_8852bte (RTL8852BE-VT): ~5-10x throughput loss with power save on [bugzilla 222387]
Message-ID: <z3CEIFzhfTW3gLMWaQnB-C2vWGb5xIwHBUPJbm2dotiti9NHCr-d0ALsbka6j6uLfKFRVCpz1A5KoX4IjaQoGmktjlUdjDkwEw6-oPrFYVg=@proton.me>
In-Reply-To: <e85f3f17777549d4b08ca95ba1231e08@realtek.com>
References: <o3EcNWdSelfxNAqQa-5seWK4XJORFkO9rLjKd_T0TWSS-a4Wb4zZsVEjE6cQ7z73qb5kCm4AYyKXidiWGvuQjoX4Y38fzHt3vKYqFUh66NM=@proton.me> <e85f3f17777549d4b08ca95ba1231e08@realtek.com>
Feedback-ID: 221119365:user:proton
X-Pm-Message-ID: 9ddbcb37e8643e79a69896bf8e2d4346862b8d7d
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

I tested 6.18.66-lts (Arch linux-lts) with default rtw89 params and
"iw set power_save on". Same behavior as 7.3.6: ping to the AP averages
10.7 ms (max 101 ms), and a 40 MB download runs at 1-4 Mbit/s, versus
~1 ms and ~27 Mbit/s with power save off.

So I don't have a known good kernel; 6.18 is also affected. I also saw
the same slowness on every 7.x kernel I ran before I added any
overrides or workarounds, but I only have measurements for 7.3.6 and
6.18.66. I haven't tested 7.2 specifically. Happy to test it, a patch,
or collect debug output.
