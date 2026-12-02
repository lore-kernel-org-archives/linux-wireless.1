Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207661;
	b=B+SEI/3DAt/VdN+1Zze2Vnrsy76axMobYRY7GfscickJthn+Ctu4gY2F0FoIZ6QsCoYA
	 BMxU/zvXefJ4dXucJu7GT18vr5tY4tW5A7LZRMPcgkeEcylupOPzQpth3pgLtCV1hjEds
	 QpfVixOcvSOWC71CBh9aq04GonDkXTPdE0WmhkmZnrcwTFDN6atqdskadwGHgAOc9mKSb
	 2asuFJVLhgi3+ht1gPjJxC7/Nh4K42dIvUJC2b8E7Ch7pFq+imOAsw+5mLiCsZLWmW0io
	 BUFPxlJEazYr42vqzpzJxR9KuizSeI+/R0GTOlr+iSYcZh7jViqQJQCb2JlkAEy0Cfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
	b=yGWpCMOg8RhO7G0NLnqLMBn6sk07+sI5xvn+Q84Q042F3N/a2lTORS72hGRSXfcle4pd
	 ZT8SyqTQh2fhaeldhWKM6d4DDtaBQ+cpl33ukzdmDd20R51XIrqHfXDEhhEmEnopqSGxy
	 CnvZjF2Fmc8RviZyTVRIqbe8SBDhja2PfSj3JM6gtjIdDTxU1mBRXREQ5ixldkl3zYc7l
	 J2DwWt7QPz0NyRU3poLtmq8EwuoX5VtbQIG45WQIqdMt8AwltCfd2KUydaE7Yrp6zfH29
	 9R3xkM3XrkVTP9abpLXbF475nNgYYRYr8+FzDzrZ/0+eZbj5JTFBZCa3a2cVmFPgmiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pvKyLYwB;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68156606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68156606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pvKyLYwB
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11539577f8f.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207660; x=1796812460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
        b=pvKyLYwBB0UKqjFElkvqFShLCYRuT77tTpN8N+gzNwWBeXt/MnFqeknrf7gKYqO+5V
         8KE1aNwSScI9l3BJ9fAbsBjQZBk0oWkUjCSTAENCFmk5d5LZxi1/gqZGxZZoVPr6Y1Bb
         OR/G/5cGC69UzC8GQL9GxBVXcw/7h04HjnPqPqPt9gkKR7vy82u/qmSzkbnbRrIbcs6Q
         OsxmNlDJ+mtH1EfNQwbzsL1WE4VF1zp0kcQuULdQJHtZrktfwFpMY6kiSk3RY0iF3e0S
         qMh7HT9tYetZ9+P/BfSVmX3TTDOWK1n73rwyAebU9Cg+3TiGsLFN5YKwEpAgtZFLOyzD
         ERqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207660; x=1796812460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
        b=alV1d1S+Y/MqZOhU+Fn2X1SgoHx78d6rNkIINEm4eV/RonbBHC/hZ0MFC8a8wr4Pph
         D7eav//5abJxQec3NbzjlWd/vI5RfcGfpNk+JkHrc8CzDWRK6K8hB8ITBPjqAoYqr5u2
         DjmUDf3Ef1Joxi7IwBl9NA3jly7vT0cDQ9nzNJi5T5Sy0MKgFOH8fNgAZRTNEhNS+luS
         rMU3efrSX3OTxAUvd8ONv4TcVwrmnFmg1+cKLRqF2NrZ38c/cshY3+keyAmX1bs0KBye
         OgmAoQCaQt5iAIsNXPAUeM5x7q7MkdpGUsQ7TZUHVaJZqqo3KCnJG1hWpw1zn/PHLENO
         gSiA==
X-Gm-Message-State: APuU4Z8tjQDWUPDT+s3gVMF2PHav5FAjOqQqpA4UxGsBlI9bGnC4GvAW
	Sli9VHhOjIhIxRfPrWE7Lrg/YdV57f25EfEINTNFenpNuvSlPb5FTN57BgYqFUUXIAs=
X-Gm-Gg: AZFdTZcUoavabJFtn8JMfY9GKkBEU5r8XaQ/v0uLPqvqyiHlnl4VmXpFS/WZ5CKtCcO
	EgjMVL8xj0smUgBiyohrERhs9uN++SU/ol1GKARkv8U+/F0ew7vS8Dt8/HML6gRJRc/eoWKQ/H2
	VPyMVLj/UDbm5YSsXx1Kha0S+2XqqLLVnc8eByE1Ni2vbpbFFcvbYf9oSIap6p61Cyt55nUxPjb
	mMaP2TPSEwGUPMnPmXBeNbOwZ/MO4F1UlEknr7hrJ0ZAhgLlI0nIyzt6gKDxwHD4wWBQY7HiVCS
	uWPmuAyIk0+xNwDevTeJW9ng+TiBRbBr0EA4EwKdW0neEGNtUNa1vy2w4us95Wp0DFui97LrZkD
	OJnPpkyhYTGzOSGntDCLJpSgf7Tg/WWpn1ZqOXlZXgUmG27No26aEm4TDSKgMzmyhBqHNYAH+Cj
	NS6ezxXgBziJmdMpVsj2i2HFfta0A/ZDD5Rede2BeKlAln6z7il46ofZNjKwk33rIra8npIsjw2
	nehmIFYUnvw1PSxj0n42kYB8dT4iTWtycHbVe0OKiNQYL2X6diFATvgRrCW6a8MlXxWOC9D1lXu
	IULaoy7FRYtT294dI8IPcxSkfnrNCw3GAV7Te2A7IxbuGnJxlk/NXgmjjL9TSuRK3zlwcUBx2He
	jKL3iuJhSB3bghykd6tJyWZnKl0nc41Ae7Q/QJhx+8aobnhKbqu4Aa6mjS/5a5FIjlKtD2fSH9S
	rXopW4AM//DxyubfluSox/KC5Ue8OobtImQdq9/31hXkfJ8FsOyTXu7gGNVBgmc1LozkZXBp1jW
	6t+jZezgT3Usjk=
X-Received: by 2002:a5d:5d0e:0:b0:48d:f831:2681 with SMTP id ffacd0b85a97d-4abb7d465a9mr88769959f8f.38.1796207659789;
        Wed, 02 Dec 2026 02:34:19 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm75012151f8f.49.2026.12.02.02.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:19 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue, 02 Dec 2026 11:33:35 +0100
Message-ID: <20261202103335.2-reply-pablo@aheymans.xyz>
In-Reply-To: <20261201160713.20869-1-pmazzini@gmail.com>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
	<20261201160713.20869-1-pmazzini@gmail.com>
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

On Tue, Dec 01, 2026 at 04:07:13PM +0000, Pablo Mazzini wrote:
> > It is licensed MIT OR Apache-2.0 and builds the three files the driver
> > requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
> > xr819/sdd_xr819.bin (this one is pure calibration data).
>
> These are the names the vendor firmware already has in Armbian and
> other distributions, so on those systems the driver loads the vendor
> firmware, which then asserts on the first WSM_SWITCH_CHANNEL_REQ.
> Could the open firmware use different names?

Good point — avoiding a collision with existing vendor firmware files on
Armbian and other distributions makes sense. I'll rename the open
firmware files to xr819/boot_xr819_open.bin, xr819/fw_xr819_open.bin,
and xr819/sdd_xr819_open.bin in v3 and in xradio-open-firmware.

Thanks,
Arthur
