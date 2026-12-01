Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141323;
	b=PYBChlGjh9GY5fQE0VFYz8hOmcciF/69man3lneZteU9bLRp2cFjmCtzxeKT6aIP0Q0G
	 SjRZH/Q4gcrGDT/oj9cHLz69c6MHIMDIv2lYlyaiy4wDitSKH/mT7Y0t5oMR3vKMgFaj4
	 3yByXOLInXxzcuMrrqXwV7lPnXSHxPIXqmLFbpWib0QjbpL10AwRNLRnHuH4Y84SDJmV5
	 5ZDaGyPabYF2FPG1JWcdM0G+sA4lhRHkzRpJqR0wN7kuoaDgf1s2aZ1Wd9SxmbxHx6h0C
	 oMLLNEV/uuoOSDjRS3hcUKfPCF54MJY7uqUuQFT5bPoTwhr1Lp878OIvrODO6z/T4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
	b=I36SNLY5CPngrc495rtSFLQ7ZOUfYW9nFwD2APX/q1UcCuVvRtqqz+6rmAqNrRFZ2yS1
	 SWzbVOhjwi9XYfCG2gSWJBr6CrTcNI2D2+vDdRwo9VSrAA6izpZP4wbaYm46WNfdrxlHs
	 UTRJjSxVBLshjspE+pCf0vYWPQK0WU23dAyzm8b0yW7HP3vJqHu2pOt/nzX2kAKSvmdwy
	 LM5LEIrZO1Qy8Ll5BAsEov0SZtFVxl1UFysipG+mReLxni0OlKFfTdMGIs1o17Yn7b1aj
	 VhVWt/5R8O1fDcZENiIDNF9XHVBOjawhXGdUtNBpnZfEW/C+7WbYl0LdOwNlVIHaXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmNnkogj;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5390606A32E
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 16:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5390606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmNnkogj
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso16561427eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 08:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141322; x=1796746122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
        b=BmNnkogjYggqXw53c4MT6ugyv/M/8X4m8RVDUoeraZw6YNFWCPW4OZtSeIX6ggD2vs
         BHU2V4kT5ISj/5XaytiH5XfTsf+CKPcvmXngZJuuSAlz8oozvj01BP/rC19XWkOR+Hnz
         2UIPrFSbOY1ZpEB8gC3vU+DT/BWObQaub5DurIdMK3QN1fCRZ0peyk2pqcll4guD3Io4
         DoG4lzQekoxdNNNRz7tKu/lLukPr2tbGylmIfYbCrkPMZZFnvNX/Bmbpscf0rLzxjzAp
         pKzleEIsgOW1VrETlzJnl2NA3FDdK3YK+86Lrj44rLV1iQKG5bMZ1As1fO5rvcgCY0el
         WzBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141322; x=1796746122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
        b=r9AJXZhNO947T7AQFNF+bt0gPNHRPLdWGu0RiejJSqEtgvrgiJjd4dHAp7U9nI4vWJ
         TOeZG7ti2fbI5HlEiI2FiOezqGBQ888EnMfHFfrJrlotubWI1ioegkgS+3XtFYHaFNfS
         V0rGqWQeWJ/+dFTSQqUyN7hS3D7LhJeIIQN8p9RG4h5vkNhxge86pfQ3joDwh+ZGNgMm
         T1CfB8/RKDWmZKClqePgh1SUKdFytznTNMIGzwDHOFojkU8MzZZqGc1AzclWEuCYkCkc
         qt7UYplCv4tZdMuaKm3vZnFOAsCe5lQKd9gzj9R+7OvgYXiKAcnKocFauDNYKTlMbEqJ
         YgFA==
X-Forwarded-Encrypted: i=1; AL+hErEV5Cgp2r1s/J6xYAxPqQ4mFl/gM/xd7krIIxFzsFcj8NzunQg0BH0grGNSjcYgiqnJEkJaxBU2oxq7uOxMyA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0P1PWOjWn2WX2cPu2qjc9SO8A4uTlk4UIkht3a7WDnuFY2n1r
	fL2MRcpSn1sdTbr3OvFmxu9jMMre/7LUUM6FVmm70l/h+AVBAu7U90bb
X-Gm-Gg: AZFdTZdl4sabWNlp4rT0wvPnrevFYdKP8HAaboH0nnYWGGcniUe+WD5Y2Wh+volLbeh
	TAzPZr/Al+tNJRTKgidpu08pxAkyWeMvQl8ccQwVQc4PZ1lqAp0Y2a4Lx3lVLi+sw37oNfOw290
	VZ16HytmsO81odi3fZaCvqbUR+4I4FCfhw9oRvUHBLFVAPLIlsR2IVDs0l0gcixEYPOx3eRQbsL
	lE/T5oh0K4CgZGdbJQ55Jd9569qMkKIl0NkQD2mU03vx6hlWV8S/Ls9WJvIfZmCgd5g4LT2G0lo
	BZhqeFQchh1XiRUnxHaA+D2+gU3hBveoCh/OYIth7vvCAP92TVuAqGj97g4JGgXtnYwIgvCrIsi
	2KgW4giP7NCUPIoAyNV+GY9g7K9TNxex48pMuDP1mc+by8C3pqwvd1RXTlaPMC60/HN1tDF8dKM
	bj/wKGnREpwWMga6UOjeKOmfsCuQwcas9ziKo+BjbA+I5NySCk9UWtZcK1H0A3tj7I3kmwZ+GHd
	wFtbwUu3mWy1aJY2F+maRdz3g62YpsUlF6giLYN8yXQ6UrsCAN4q3Tdm8UrcwatZ/qk8WwLyMA9
	jgAOlVNlRfb+P2tP+lM2F9dJeMQ=
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr54531365eec.2.1796141321670;
        Tue, 01 Dec 2026 08:08:41 -0800 (PST)
Received: from debian.corp.tfbnw.net ([2620:10d:c090:500::4:aaae])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm45280743eec.4.2026.12.01.08.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:41 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	linux-wireless@vger.kernel.org,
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
Date: Tue,  1 Dec 2026 16:07:13 +0000
Message-ID: <20261201160713.20869-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

On Tue, Dec 1, 2026 at 9:39 AM Arthur Heymans <arthur@aheymans.xyz> wrote:
> The vendor firmware is not redistributable, and it speaks a dialect of
> WSM that cw1200 does not: it reads bits 6-7 of the message ID as an
> interface number where cw1200 puts a link ID,

cw1200 only uses non-zero link IDs in AP mode. In station mode these
bits are 0, which is interface 0 for the vendor firmware.

[...]
> It is licensed MIT OR Apache-2.0 and builds the three files the driver
> requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
> xr819/sdd_xr819.bin (this one is pure calibration data).

These are the names the vendor firmware already has in Armbian and
other distributions, so on those systems the driver loads the vendor
firmware, which then asserts on the first WSM_SWITCH_CHANNEL_REQ.
Could the open firmware use different names?

My series "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819
support" from Nov 2 handles that, and runs the vendor firmware in
station mode.

Thanks,
Pablo
