Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064184;
	b=qWjDwbEyXRU0iF/kJRjyDyIleODzNdDXSxF6+eJZMBlBbw4OK1ZQ6D5JSEDHOJj72Ptb
	 eYMjBfTY/80/Cg9VnAxg/j4mnba9DQOcOhdELLh8ZvMc1t0gngwyyEcxjRnCbf3nzxoV8
	 7Mw/GzmT6Ur38KUU9XL8cCFdSaeUhRLT6G2bFbggeBX7hbg3Fy3wJzIPu+i/CTBBMnrLI
	 JL5qHCwemPDOOIhhXpJ5ECy6GXb/CTN/IbeV9dlT4Ndgf1EDeYlqueHA9gqDeLCgyWyMx
	 gZUFFl3b9xe3reoXM/jDnMOYIjGhNTyLEVl31X2iJXyhEc2JhLAzXmu192QeS76oKPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
	b=RFKy3FjCU0+skgVVr7yJq8IwarSlVXYl++CsdfB9V3s2I0fuH7dfytFnOKy7B9yLYiSy
	 Nw9aaz8FzOKUXxrJdh45KxGZyj7oRYPoNb9RH6WMgVPOsN9eUlc/3NG5oy4drXBTnnD7O
	 TFJc4WeXSphE97grk6I+DPfr7cag9mz1jIA/JIo+4au78g73NJ7KZrh+KyOQjtwelWu+6
	 c+Ix8hOVl7Hmq3XjkkW+7QrCmbJbQWY4uwdOtBjc9wT6WJsYiAVTxro4kDbsqixezH/HG
	 zffL9fgEbu/fWdn3LWdpOi212c44Gxwc5CKtIruCCafaCQs8N0+OAKDmm/XMOTFGG/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC637606A32D
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC637606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67be9601f31so1439960d50.3
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064183; cv=none;
        d=google.com; s=arc-20260327;
        b=C6iwStAEiNG1/3Jeul+cvt3jQGaKFXznDQVpGXrstqgi74dqpqmylfHcSW6cW3HZRs
         MecPNh+H74SjWJzp+hIsJfYdZgramFyBAC4pWhenunlpZ2eQEnFlFATRBrmmXpDMGj0E
         HHLq7VhFgb5OJPXIWLbIfwL8RuRAx1zR4vnEz6vh7tfgXY1O0ZWBXS6cYAZmc7KeCNkC
         JLdJ8P87FYNk+gbcFKaS8frQnjKghsuIumiLzcghQw2cVG1MNnewDVlaPuOI2l1eezOj
         dAOK9Ro3V57UbbJmg2e7BhkAVv42t8kqCQQFsPAqE0X6woVFY7hugKx8sTzP5u8/DAZ3
         KopA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        fh=j8nouhi8q1czMurNA8xtmL+PfVxmVTppLuokqhAtJMg=;
        b=mfqk2VqVs3B0BLW7/e2K1y9nh21k4PhgWJVIGFrukWNpZh3AKu+BLLdLTUSvp27u5w
         vaRr/nmXVohLy/eMbXQTd5TQOrtqxug6psemtfS12rUma0lCk5Z+L2pXinghCHrelnHM
         LC1TRxD5akHWFTjWNPJBrY+PlgYPVEy5maGYBVqynHCp4MdYdPBHZqmBQPcbNKmWpY3W
         MgfWn5tpr1OOFXCKSJj8J24SS0oAfHbfqqWp+abcoWdSXgDdCH9qLJtex6BZ4hHwz2Ux
         16AMidBbLzILEJ1xAZDzaTTHyJW89K03ldeEYEsFEdHZnasUlwfy6XgBdT2YXmh+MSwZ
         cN6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797064183; x=1797668983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=AIwAASbLfUYKzGdZACunTxF+t3O8jXTHp/buSdXV2B2QYNiglUC7NL1/b+ibv9v4tW
         1l687VZsP3jchzn3cGLLgXLybqTiL4AzJHOMVx107CZUWflgdH69XG+wsIaIdA3PLLsK
         aOawf99OT4mIJy2dKbhiZyfmqVRjVu4i4AiiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064183; x=1797668983;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=G16+3ToWDfTF8hWCyvEw+WWrT/7ZJy48UZNC9JxaL+rGpmnzyRLFi13OJlECzZTXDR
         5tNw37CDOIOGvBko7wdwqy/9UatTEM/aQqLMEIJoG5E6+dMJoTQT/WzcFH4FrTvudXIc
         OTVdUp9Q3zUMyhjvj9mEa3NZc9/JQehdxmPFx0JBMePBhffebranNL2yuzfXlPtvpxGR
         l1PvYhac1QljVGr6oIO3LdmqObsq5LtT6nNFDOCgkLMeUIHBPXbAt3BG9J6P5rPay+Eh
         FczGlo3QiXO2Zrt0LoE7G2QRvPp9Ln/YRu+iA84Xrs2X5cS6KtACqs2QLZFI9iTRFg++
         CLIA==
X-Forwarded-Encrypted: i=1; AL+hErG/Dr3TOhTnVDTTbFXfDUFclHW/GALuEOjV8QU7H3XbidsFwHpvPs/jNr908t7TuQE+hQo6vsGQtFyOKPgGLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXtkrczq99crNKfGFNKb96MXXzCHCNYXRh10XN8XmNEjiAXEmP
	XkKKlyvvxvLdvAftqAGNeowY2K1vRaFUHUI4QIy4nXW8uNCqTKXVQnGur/JWk5cz4CpD4P4Dd1T
	eOAV/zeWDEW0E5C9h4EDEBlnvVtxykb7RXhhZbVVsLA==
X-Gm-Gg: AZFdTZeX9xb8PbvEW0zxb7caekVnSOSUSteIPUalIMv6EyYdcKtRIXCC0CfwvyGn8ra
	2P3KeQYy/ilfqa3+amLRVmDXX5QHm5uKYcxUgKBBRzByhSXrCnpOAXUKDL+daCFMLfm1kdsTCvv
	QkqWfic3e0IW1sWssfi+tB7aEL+VTQu983Ey5OfwQhhvcb79XOTQ5WnjBSYcNtQX2rCtpBX8ZaY
	LzlxU0YI4spe/W7mChUTVXpQGYZrKwp3sEyUf4Otz8nmbgwh6Htc1rKh1Ekx+km2h5gF+s8JvNz
	KEuGjmmv767aJV/ch3d7NbhSZnjPrTl1OtG24sEpYeTIKeymRbv3gVe0VfnXF+BqlHOOJt7v3iM
	yJ6jEHIr6fTS4gEAqPKVB9PaCBq55DKeMhbljNAcX4NhuO3fEw8OP687aWjRdXCgXRMi0QBDrX+
	TxByzULIpGAU57PUC4v29h6BakUN3TO2g7AqUDu69rekwpqmc+s0hvRP6HmuXw5LRrTCuudWdTk
	OuvmdJVViu+CgoTr4MKmBtM9qpqU9ybIkC+
X-Received: by 2002:a05:690e:d03:b0:679:2a90:d3ad with SMTP id
 956f58d0204a3-68067e9e612mr42279d50.102.1797064182705; Sat, 12 Dec 2026
 00:29:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:41 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:36 -0600
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 00:29:13 -0800
In-Reply-To: <2026-12-11-1-daily-reply-0021@kernel.org>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com> <2026-12-11-1-daily-reply-0021@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sat, 12 Dec 2026 02:29:41 -0600
X-Gm-Features: Aa3M54pChsYX7V4WsAh7A8B6eUAFCfX9dGHRQ0QN9i4-M5G86oGC-X-tkNcIWWM
Message-ID: <CAFaZ9eq-tVac1AxPRr22gb=xJP3NzWVUDtizgNigMKws1Hh9pw@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: sashal@kernel.org
Cc: stable@vger.kernel.org, clm@meta.com, chuck.lever@oracle.com, 
	anna.schumaker@hammerspace.com, linux-nfs@vger.kernel.org, 
	linux-rdma@vger.kernel.org, edumazet@google.com, kuba@kernel.org, 
	jv@jvosburgh.net, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
	linux-wpan@vger.kernel.org, devnull+dickson.wu.certik.com@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 06:56:35PM +0000, Sasha Levin wrote:
>> 1. xprtrdma: Fix ep kref imbalance on ADDR_CHANGE (CVE-2026-72469)
>> 2. bonding: prevent potential infinite loop in bond_header_parse()
>> (CVE-2026-23451).
>
> Queued the series for 6.1, thanks.

Could you drop patch 1 (xprtrdma) from 6.1, please? The bonding
patch is fine.

Sashiko flagged it and I've confirmed it in the 6.1.y code. 6.1.y
still handles RDMA_CM_EVENT_DEVICE_REMOVAL in
rpcrdma_cm_event_handler(); mainline moved that out with 3f4eb9ff9234
("xprtrdma: Handle device removal outside of the CM event handler").
With the backport, ADDR_CHANGE after ESTABLISHED sets
re_connect_status to -ENODEV and leaves the put to DISCONNECTED. If
DEVICE_REMOVAL comes first it skips the put, and cma_ib_handler()
drops the later DISCONNECTED once the id is in RDMA_CM_DEVICE_REMOVAL,
so the ep leaks and device removal waits forever.

6.6.y has had the same combination since 6.6.160.

Sorry for the extra work.

Thanks,
Dickson
