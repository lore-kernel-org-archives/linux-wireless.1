Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374392;
	b=mUzB+ZukD8KOzMCCJLVsqjixlEAV0bCSSviS3FOh2TCQpcImu/HRHARcw8GEu4ZER5lE
	 A4nd/CqdNkwa+tdDnN6dxCA/mIWFigVBSJJupBfAwn2vFSYn4p1mrGE8gi4bzZvktqyni
	 ozcXWbSU8zQg9ua6K0tK8U9wSyjeYo29KOdwvfUdVRAkLDmOnse8FmKJiC3itH79PehYr
	 PRZ9rzefljDOCjEuxSDB4ztkRJp50WcNqew9n9TKPnOuBNOb6euVjg7OgdecZtDUtYkuD
	 rwUIJX/0wLJzmXA6VQ2GCxrxrZyrpIEa9zO7apFjRUGElyEdzfcU62xWKp2SJa+75Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=uZnJNcnp6PfAAphIN3IHNLjzeYNXXmhySP0bmD7+ueE=;
	b=K25JTrQuQPquD7MjM7bZRC/C8HOfhHUjnWV7rOSt/hO0mDxG7yquoJT2y9e3bW15s5Zt
	 dZxujB0gudExGWlbPKE61cxmEH26INobq6agsv91pPhF9Sxy9NktVbZmMtHCwttcCLuKH
	 X7PNPwGB4cZP9FhlrnzMX7xAwzniCH00R89+cLeVBFlcZyQgRwIRfw9PsZ/sZCSRNOJ/Y
	 oQ/KlUJp0O6O8uQgkr4D0zPAFoHJmLLr4sVtleRNf4xkEJU+pb8LaBoiBCnD4rZDoBC8E
	 mTQ2uub1m++BdR3Hzwc2DxJJ8nYk0i/BlWnDBrijNFfu/SsoHlGZAGmy1C07Z9CgznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tObQdYPl;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92A0606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tObQdYPl
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so851642f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374390; x=1797979190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uZnJNcnp6PfAAphIN3IHNLjzeYNXXmhySP0bmD7+ueE=;
        b=tObQdYPlO/zfuPHdlM72Wqu3GIMzsJxG36+v/jyU1pGqmrpxwfNjNC+0jlpPq74ORG
         qKH/V5SzQy3wR5LYP7FenbyaN83nv2CLjOBGBZJWCUOhuyx+gw7THgEY0jvrkQ6BKhz9
         sDSDicTWMuValU0ho66yIq5FvQenF+OPupS/MzSS9G28cxNTcxqDxZOZlsWNPo8d/mKY
         UVSgHDtYpiUBhwXjXWwHtuzsE85qi/Wfpk4ClrldUMONxUhNti6z9RhsmyUex53XDY1c
         3ERy5GEHoZ3uTLouM71OtpOdNJtBF0vkIyboqmRrQJPRpDyxL7A4lIFG3y50ZI190yfb
         VxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374390; x=1797979190;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZnJNcnp6PfAAphIN3IHNLjzeYNXXmhySP0bmD7+ueE=;
        b=uyaKKZReazG75xizbJQp72Iw25vMbgXyAWomQuvEdENOtC6mS1UJTx1p6rBZ0MuVsf
         MSWwHEj7F59TPNiCW5UeNBq1kN0FfQKIHSPBBQ3k1HRQ6eyIFjyHqy94NVu+loNY764m
         tB3df9Ad13TxY8dEpXCpeHzgDA2UVbunVzEf/kWLfPsvmdnpyVpIbspbxHeW5vZap3FE
         +Jv3IO2YoQ7nOU1T6tlc4d20TgdzltFqIv5mQWsd6ihARucRyJDm5hcf5aSoa9Pokeb7
         W2cKPl57MlKRf5P7io9jDC31G75CUoxrGD4MVr1G8ZXR3Z8LcBhQIvbhHeG9qCzxN6im
         l2ng==
X-Gm-Message-State: AB4q+uFvrs/9Dwiy4i4ullL+PP2QeZP4HlM/uivMF7c4f1oBHfHzd6E5
	ksOhSCSAlbypEyb55uX3/TPJYPoMgX4BauXvVToOJY9C3DKweAJWpLpYxn97/jGn
X-Gm-Gg: AZFdTZdb4BLTmjMkuS6efICYeNugce7C4bykRfufsM49D7HhAt1EKzez/xKZDhylWpJ
	p2o7BYURrcq0+aSa+CjuPCG6z/9bAjyYtjTNaqVFsDdnP2S4hH9Ltmol2H7aqsRYuPPC/Oy6fYT
	gO17T5Xkvum3SFnrM4+2F+OjDaCI+1L/pEPsBqz+I8F5+ePzTdhtJUqDG1+KjUHqYN6xtxzRwyA
	0B8OB+KANGWUydxNRfhuZf1F4lG6z8dpsdr29nSNYNS8pMmFBD21lxd+kvj3uo169rD7LYd68LQ
	bD7oUPt9CojKKnh+6ImxaJdDcr8aM0Plz+VfjUge5PxSUWs8B4oL2y1aNdoM0PsFQpSlX77VHyy
	awCR9Ku/o16zwvSFfG11GOYBtPXmJU+P1v9WxFmY2lLnIERVrkQaAkCbHDWohUgDCTDQnSt3Ms1
	X7qEey1bVhDgmMklpmviUOSl+VqCNDcFluBGLUjEEkKPYYHLZT2WLdHU8JAwEiOfChDPR+C8oIb
	U0uB+jJGZ98rMMyzMBfB8bY234emQPz2m8FcjRUIQ0UniUXBIro3+dKdwzKCo8zZeco++SCpm7y
	6D/z5r0KzMbL+OfU/ZMsnl2VAIUEXjAfOUxbC2RtiDQFWzqOjQjTXaVpQMTCjvSCfYdIqUqAlA=
	=
X-Received: by 2002:a05:6000:22c6:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4ea5d93c12emr1186162f8f.38.1797374390144;
        Tue, 15 Dec 2026 14:39:50 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b993514sm1470211f8f.15.2026.12.15.14.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:49 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 07/25] bcma: Translate core addresses through the bus ranges
Date: Tue, 15 Dec 2026 23:39:46 +0100
Message-ID: <20261215223946.181857-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266742@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-8-wafgo01@gmail.com> <sashiko-outbox-266742@kernel.org>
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

Thanks, all fixed in v2:

- A slave port outside the window is dropped (address set to 0), the
  core itself stays.
- bcma_of_irq_parse() gives the bus address to of_irq_parse_raw(), like
  ranges. Before it only worked because of the 0x00ffffff mask.
- bcma_host_soc_parse_ranges() also checks cpu_addr > U32_MAX.
- An erombase of 0 is rejected before the translation.
- The window check includes the 4 KiB core size, and a range smaller
  than 4 KiB is rejected.

Wadim
