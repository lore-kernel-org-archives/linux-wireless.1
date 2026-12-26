Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317336;
	b=HWyjVMOzDgyxDvfTbySC0/OPWW9ph2kniFyBSC3ecOMX//IxyLmw0XrAamrdiXf333YG
	 8aGb/ZgZ+R2RxVt/MCZTI1ZaBm7yaU9g5rm6RvnBy3dPVCwGB956467Xwn4VFSnOtl6Kh
	 CT8Sz83HMUM+KEADk5egsLo4GUBIAz8SeH7UmIQshODAWcA8sHVk8UBUzhDAfnQv1MjE2
	 ucGooXyOKkjEY+uIvfTAZSgN5JbLdVLazhhuZdrC1AnuJD+qhVFn3eaRgEZHdaWwrLohf
	 t+ih8q/xpxW/2KC0a30hnLXkOTVhUndLbBhaGfMftzhQcOOnvsPPWgLC2swBUwgmJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=;
	b=hp4wcO8wxR1FKO7C40kfMxU66BtxpH9DZt7eOkXJxoWUp/MDGDnCUitav3wRIWVozYhQ
	 NVksROt1JUMVeEf3Okm2Lxmq25FPw759uFgaNO6K6EXq8tXvtl755GakOr5p5t8yM7Wh8
	 ib61oHqKO9C04Qk1HvrvsiJeCo7Dz0F78A6+jZdwdjuxu0gYB0H//WAV+rmILMt1nwBgy
	 rPakov48dm7ar3vc5ZfQmtSv7mGclC+QE2KlXogLipHfuXtC8Wlu139Vy2GIrnPjzw3Hb
	 IlMBwBIrYh8hZgpdUDHyAtJeWRnFy4KiQbUUW55pEGHHkD6zi5kmIyX6l/x3y/PB/sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zSU8olEG;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A044606A31F
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A044606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zSU8olEG
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5783179a12.2
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317335; x=1798922135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=;
        b=zSU8olEG3KzExzAQXT+9XcgalmGIGunrE1yxYd7yL96P+7t5NdBSN3hmQ8E4SJifpD
         RUjL33G62gFSGV1yRg3h+hnZSsRHGPnthHphjEvVSjLrnFK/C1O9pm7CJbU6GN798XKM
         tPHoL1UHiUQyesEVlYM5uaRN012GMPk2DYkxeog1ihxChyaIBDcYqex2QieSMpQ47UnN
         YHZer7YeIAi9jY3/47EVYu41tLEl5U7iXI3xl0dU9fBVRdSSmkUfgUCWF0uBMYvstaIm
         RF+Y4CgfK7yLsCTQzvd/WqDC6c1nmHsusssjWHuK67qn+pv2iNjyO5fy+vZ0TeEHj38Y
         JmIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317335; x=1798922135;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=;
        b=aHurkomQW2BkPKWrpSIULhumN/vNEPmfC0d1uArtpJspilk6hD/rAN1+RBYEMr2huA
         Nax2b7qrg4T2rAu6+aNwTVz476KPLswwwPoQ4toECrpZ+axixAc42Yi9vlp+uXw3iqoH
         ngXy3z8mnc/GPhn+iicEMDj/jhjH83mx8TjxtlAM8s0kOhP5StramMjfkuAvAbWFvRy4
         mfFCKuHiwGJmPmonzF7RPAHs7or5hQ13U70gTU57OcZeOmlOlpvaSiYhcH+yOqvm8ZO0
         Q2y5KkzKSURt99Fhar2mGiKxRRfWISYFqP69CCyoWMYootQUL6dRwx+8z/3ijPIRkqVS
         xBhQ==
X-Forwarded-Encrypted: i=1; AL+hErEwSTbtJB2E+gOCLnw8aYETYvFbjn17p7U1ZdlO3xN71DXegttkjHkJSummn8wfdTb6APu+aKeLN/ccGBruKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGy/Gyk+YQnH80OV2fXUMu2ePYZIucRxM7dgPyGJ6yEpcfhPad8
	DCBqymri9usnQK0pc6+EsG9u+vsVN6sQ9tAA0UGTlG3iZpv/LIP2QMj0GOvqckiQVw==
X-Gm-Gg: AZFdTZcrlgSutgHTN7W9mFjPM8owoxqYo9YDhtf0gxFUXTIQzTo+UxRa38Xsr50r4nO
	siE9kNTtd21Y/Vz1iYtkKp2V72W8iTWeo3KSV44NyXNaIeNC1F/85eUNNPlQ/3HM5BVxVOsn5Ml
	QGD2VmctZK5putjk5Y5V8M//UHVBiAv1yuY+mFaYG23xa8laHeiX4XrM7Z1Uan6R5luWjxEguy4
	xKLlOWc3beKkaCTawF/FnxREw3CRRWvfIbC/qYi2EuuzOJhgxILihfIUBpWnD/rHD1L1g3xGhoN
	cW2DGxX6zod6g1E1KnYa1obPX5YUZ8Gr13QGnZYaB3a/lKX4MO0l+ODLIxJ8Jtcp/rPFCYFE/K+
	B3NaIcKde0JrdKDw6nAbIVkqIIjB4Bj8HVM2oNdkq2CdFTPpChhg/DxAvPfm1DT7mxzN7i2aY0s
	GDpAEUx+QivbsGYpg3UuN2clr+rSAI3q5K3O0PPS81HrIcKQzZ0gmw1d02dx3CO+CPx9YHSTkV1
	Zd6YP00XU8NaCT/nthGK6umXbv5VVZ9MzvohjYIEVK9NUlTcf68x+I5Z+o1WSO19+gD9KuXNGhx
	HlpigsjsZ+8izETAukTNkdWp22rqZmfFNkF41LNWLGdsEWIO9dfAnXhNm1korVshyx/UlfqcYFS
	iFpOSbTp98gW/CgyehzB7Vk14dnNVj1BWdilxVB+wH3YgA4UfOsO0nyv5xt4Hhh4qW9Fg6/YRZB
	BmLjISziaL6UjG9Cq5iCyy779TsLdJjgXI+z2vE7XZFBOWwADEVhcDA3r7PlmgTtgCOQyszFRZ4
	djRZWS66T6lSkW/WngVhOhKzb6amC+sFDauykLLJEoVQEQDOcuuftf+iZfmJJcrddOlzB2OhdR0
	VgKEkRFJLcVCUR8Pyga8fAglvv1J3v5vvQPlhFc4UGVL4FoGGeUB8n/LaoYe/LjN+bRjPEsnY9b
	+ctWH2Z0w/2WYrpxZ2f9d
X-Received: by 2002:a05:6402:42c1:b0:6d0:a9ad:5d09 with SMTP id 4fb4d7f45d1cf-6d2ffda416fmr10156796a12.39.1798317334670;
        Sat, 26 Dec 2026 12:35:34 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm4266202a12.18.2026.12.26.12.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:35:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: ignore the PPDU ID format indication
In-Reply-To: <20261128172827.1168404-1-julius@bairaktaris.de>
References: <20261128172827.1168404-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:35:33 +0100
Message-ID: <20261224-07-1225270-julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Sat, 28 Nov 2026 18:28:27 +0100, Julius Bairaktaris wrote:
> Firmware WLAN.HK.2.12-01460 on IPQ8074 sends HTT T2H message 0x30 each [...]

I withdraw this patch. Too many of my patches are pending. The fix will
come back as part of one bundle.

Julius
