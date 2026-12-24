Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137126;
	b=mgYVJIPZi/HMO0T+bANJRMTuxhvyDQfGduzjPpswGU29wSOPN+K1b6ddctH2J1WXCRSM
	 S+K4tXp4VU4oO0nHPCLWFNLRWxv1LXXrvc76gT3W9JfszmTId0SDK4YZqO6LO+PAJ82x3
	 egdTxaC2Xxp9/g/ie4buYd5AaDzMO2BhQ4YKDXWpfyyMDzuzFgPxmV4RyvmrVj+solbAT
	 DCfLWUvrd+w5nvf7607hcm/GIfSFTHgsl8pN9tcTOkic74V7iECTut0Nu6srkHGQj6ogA
	 tLJCIq8OAV0FuEMgpaz6dNacMjo4H3oDwGd26BqT5ewA75DmhRKU1/n1ZfQCUjcw0aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
	b=MbHX1GaFW+Y1VrUSHT3q80qWTWqMPZCWJwRYH3FrbrBcyqZN7IjGJ0QFkZ/wKB4o2UB6
	 qUGy8wFNVcIvLrA8SNgRI5iH6Wcy2/x201AHsYE/Qnzb9Wg2D44vRZoW75vHfA+3MXnQg
	 lWTfa+BiqcTR4aqWt25Ko0snIkyjFNIrUldq9SSTIU36LTZkHsltanW2tk/WjMnZBpT0z
	 w5QIbhI2NdPVN4iMyX7Flu61ct4+QvI4bifxET59b5MbmsZ9LmRKKHVb77KfSxI4xFkov
	 wYHjVhcLrHDF4oIMnf7tHFCwrKENxxKTUS3NLdbgPbtT9fjOFkJzObUQa2kOZt1l26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkENhnd7;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CF2606A321
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CF2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkENhnd7
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-58050214aceso272995b6e.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 10:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137125; x=1798741925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
        b=EkENhnd7SPDSBYUWqrsTdlNtR2ik8p2f+LjJfv6OQol8o1KVEImdeOVnYqTqKorqjc
         nLZsYtdinjMzG70IH7tNEmJru2jLq8ac0AARkHf/swsDceEVVyWdV6ut6++dvj5611ls
         ikIJjNyyHV/EnfbDuIEgjwXwJcq+esSdaHQIQetHUenghneK2TzNbexE+5C3T6t5uubs
         buxm2WqNk9AE6jipaxYRLUqcnZSNOAttd5p4qPVIL5iBO2YlSqKWfkd/0xJR4I8qKvwK
         MUoJRiJAqFuyZz+Y+l6tViuHYbtRhUQYQgQIHZELbqyqJ1Avy3oeun+tVcqJEVB/2JQA
         iffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137125; x=1798741925;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
        b=O7tnns3noJy/R61+fFpOmCpwo/WwE7Sadd4FYARY/OdfF8x2EMFw6u6zaEivaESvWj
         PXvRhWPKjZF6az6NCDOL1MsfwCr+pjS+lbca7dh9KoxIIt/bYdLMlDXwkoVsxLhoE/ZQ
         oOm4HXii3fLNrJtaq28hlKyd6GbK/dOoYF80MdqYOrDs7DzFdQoL+/oX+lbvglKFWLVC
         RvtenH5kcSJY2kPzgdEOfam3xzxX7AhT4HudZo2P6oCxL1XLTTk1ci0GMENpFv4tiLOM
         j8mGQQmY9SM0ASXghjOlvMXIb8dpprCbHbLcpAOUrUVrH7Qq1yWnSPCUe/Uc6v79Vj+h
         lUuA==
X-Forwarded-Encrypted: i=1; AL+hErFueoIxnNVijkshZo4s2PgAOmlDGT0zcamlfWzbl3bHjl44puIVkjr12zELbRPgOUfLIHisnXkh+iSE8tFmuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/+s1kcvt1H/AStC5xhryTUWgF3SQz0F15dBEPt7PRBFF3ScrT
	uF5wX+fs7IniM85HvalM0RG0b9MNmsP6KB+PSmzqdipCKYXQ3HfRrnlU
X-Gm-Gg: AZFdTZd083ZophNEnnmPCLULc/rThoW9JOsYfX80RJfRlgkFu+WeqUvCYJHKBUihGmW
	r+DNVEE2uYbdb6XIpxf0AVn0B14IiM94tIcGcZQFwW5rGs9TE6gZ5aZpQl+hAAkC0zjvwlrRsTQ
	Jzxayp4dsLCMrLyDMliWBY3sJU2io0ZXZpz/kEXli00PxQA9/X5PNKZaKj7a17tR2Yl3j22HKMG
	M2sq+aXbAPgmxNCNDGsD6PuPLhYY7kTJvRvPyCDsEm4S8mvS2E9XifJKvbn9ZUDDqsxm9Rq65aV
	rnKY45n6SDQGGDSN+jrkg/WZIRwe9yxD7obQw/lKkXyp5JIaV9B9VPSusGtz8J5962JZ3qtHz49
	qCvvBvhwdzxQmshi3FqW5mou9SRaXYHnRbwPti6I/MrLeZV/QpfbiGHWk8VtZ9zcyPKTQzlkL9Y
	RmqXB9VUkqarEKArbg7yzFpYgG5eoDfuljlOgvFqu47LdFAcGcIfR2JAjrdOMPUgbIsCs6eXlM6
	p0Gfgt2Cb3d2Qss4l92xP3a8fuYNnfAmFXirhaKXEPknpIEuNFAEU+O5yHdxKpxl5e0HPGsVANd
	0ufYgSp9gHmYZv1lJYhtPoh0t4Hu4+N3vLe/u701rj64ggrs7+dwSusPjg==
X-Received: by 2002:a05:6808:1903:b0:586:73a8:c8bc with SMTP id 5614622812f47-589a334e2bfmr6377601b6e.25.1798137124747;
        Thu, 24 Dec 2026 10:32:04 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664cfec9sm12696755b6e.9.2026.12.24.10.32.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:32:03 -0800 (PST)
Message-ID: <ad7b5701-4d8f-4554-9ddc-b97991da4fbc@gmail.com>
Date: Thu, 24 Dec 2026 12:32:00 -0600
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: lorenzo@kernel.org
Cc: angelogioacchino.delregno@collabora.com, deren.wu@mediatek.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org,
 matthias.bgg@gmail.com, nbd@nbd.name, ryanbrue.dev@gmail.com,
 ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com,
 wang.zhao@mediatek.com
References: <ayZxR_p67epCvZUO@lore-desk>
Subject: Re: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <ayZxR_p67epCvZUO@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lorenzo,

> >  static int mt7663s_resume(struct device *dev) > @@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev) > 
> mt76_worker_enable(&mdev->mt76.sdio.net_worker); > > err = 
> mt7615_mcu_set_drv_ctrl(mdev); > + 
> mt76_worker_enable(&mdev->mt76.tx_worker);
> why not before mt7615_mcu_set_drv_ctrl()?
>
> Regards,
> Lorenzo

No good reason. If it runs before the driver has the chip back, it only
queues the wake work, which waits on pm.mutex and does nothing more. I
will move it up to the other workers in v2.

Thanks,
Ryan Brue
