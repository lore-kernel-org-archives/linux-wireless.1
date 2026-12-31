Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681181;
	b=kM9Z0f+hJhN0jBCwuzKlUeUHxDMw6NemWECqim/082oKIJC+oNvSY8zlD9kQuTSzLtsX
	 fnP4vYncIgX7EPN9/FWxl73gpVnBHEs78lxSFFQCiQMq1Z8jfh+yNFkoUYm3b1ihJbz8n
	 APF0riXHTDTLY69pDMlZpOqFCERnYYF12Zy9k6tXnUzZCj3IL411fvsMwgrWNcfGUgaVY
	 c8l4EPL3egwzqm6WbN0Nu3ps7ywFVxYVHP4t72rM+jreRDPTXPM8PO7nm3Lt0VFW5E7wB
	 U4xoffHGGkQlDrQKsj+oNM9eTMFUrwKFt4Euyx4FqeWjFOD/6HlxJ8MYx8fXIB98IXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681181;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GNIMeKsQlnxURgDScPREhqYx5+J3zlNEGRHo0N8r6mY=;
	b=un77SWUBu4fLGNiYW6aSB1JD+simftlloFdO5d8TE6eGywXlSmpRXwtEamkqi5ToFrSr
	 Bvh6EQ4/uGtfVOw81deq0fGncGoVvHjQ/6Ibjq/wJnfpXxZVIJ6NEDBqeR5tWReKj9kr6
	 55u5tISQVPqzzxARJPjbP0UVZqnK21sJBnGtx3ydD1m1L9MM5CtuMoemRF5HsAwtVHkra
	 QibgC9rhphcktMNmpzYPsc/vMNHmJbY+d8lyeC2P1MuZUPFH5nSrzw1bUXnd6egE9aj94
	 B1sCCP9tJrup7gnnv8W6yMtMdJxuKIlZJfldGGXE8PDHriKtjUCTKDx83ec/5RdFlHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=vbfox.net;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355BE606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=vbfox.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4587395f8f.3
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 17:39:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798681180; x=1799285980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GNIMeKsQlnxURgDScPREhqYx5+J3zlNEGRHo0N8r6mY=;
        b=oxW8nKinur9ZjNMdkDrOVCJkhbzS39HdWVIjtl42SPQkEIbx5ZV8Ndt8kMhaNEcdGT
         YgAY7DbkK19Gd7sPb0t0hsel/Y7kyqGciQceYr/skq+97SFeycBswoNIT/3GFtZju0xA
         5sp3VtQtVFqiCyZgV7TARnVhd1PMS4uFoconTKVC09dkv3gyPEU4lHTuNQVN8aNrzg0y
         bojpnKYJBQz+oPLsH7evluo/UJxtx3QmTg4Jno3UdoUrn0ZnyYSc93jKUHq5aHs9lEn/
         3lTMJFQBN5r5pdO6OZ3p6askSMG4cHP/6014ggxOamRZH2Dp2idxIAhQPqzd0/45BGsA
         qnyg==
X-Forwarded-Encrypted: i=1; AL+hErH9xGM7IGBoe1tAg5fzXKlruakT2vxaCld+7k9sTZoWV9GVW36zRo+atSjdXb0lvwVinz9MnH/Sx9A5/HaDfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIqMjKrrjR7+ukNV5pPBEwvMm8Nr3NFuX5C9Nejzj2lT9JXCDW
	hjrp6vx36KQGlNR5zeYPds3Ko//4LbxNlCsnNNdz5L3LYOLNoBp1RVQX
X-Gm-Gg: AZFdTZcvCMae13aq+2bMFmWOdr4vA3XiDKs6r1WWjPhmrnhBDAlWB+5hPzzYQdjJjBu
	z0Gnz3hPu3AQiYvk5cBRdswueKzy8bIXSS/8oMDiqYg3XYjWTQ3HvMX+HuSnq6utVCsg0RsdePp
	EvjmjOacIUirxk6V+NrLA3PTdTREz8iio8hfLfLcbwT1xluE4GxObQexu8dNFTiXSEmD8KrHRxT
	pbLNtyHU+bFkUr7BUjV1SlebaYPa7AGpLbZvbRqwnMWZXOM1JYS+xrZpi0sbaCDLkBzxY/e/nwm
	nYoatdo+bAboLNBlSRRR4hctQwsto4Nl8y4gsRkM7p/TqsnbUXb5UBtFNF3C0HFcL4UPFQsLzif
	k7UyIochbMLw5hwRGe6jrjDqT7c/t17K8bz51JIMUsjYP1CBX5aU38eaHS9ckpMNgeOVMjdRtkh
	sx4NXU85SdTmq0iAfJf0DyIEh1lhsq5Kk2++LZKYdTN0aXpohMO/LzTgoj0gkwbra1/hoidxdqN
	aSIBYFzUECGm46RQ/CaYa+EeyH9J+sjMq7K+LOPRC4ipyrGcYYCTK7dhAjY/X2+zODqxgo78etv
	bNeZA88dlY27fpWLIIF9QMM5hiVO19hdAZJoSxETLv+cMcgFJI7yjcVj/KPVj+S6kSsMUrjeP3g
	f/CGSijI=
X-Received: by 2002:a05:6000:2002:b0:4f1:51f8:c476 with SMTP id ffacd0b85a97d-4f151f8c69dmr32573806f8f.29.1798681179515;
        Wed, 30 Dec 2026 17:39:39 -0800 (PST)
Received: from localhost (2a01cb040579f9f1000000000000060f.ipv6.abo.wanadoo.fr. [2a01:cb04:579:f9f1::60f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm51500944f8f.45.2026.12.30.17.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:39:38 -0800 (PST)
From: Julien Roncaglia <fox@vbfox.net>
To: richardlanedev@gmail.com
Cc: arend.vanspriel@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	carella.chen@infineon.com,
	dberlin@dberlin.org,
	girishbukkasagara.rudrappa@infineon.com,
	hsin-hung.li@cypress.com,
	hzamani.cs91@gmail.com,
	jason.huang2@infineon.com,
	johannes@sipsolutions.net,
	kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	marcan@marcan.st,
	michael.reeves077@gmail.com
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: probe VHT80-capable regrev on, BCM43602 ISO3166 fallback
Date: Thu, 31 Dec 2026 02:39:20 +0100
Message-ID: <20261231013920.126585-1-fox@vbfox.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e303b3b7-8f2a-4059-9ca4-e7e3095ed241@gmail.com>
References: <e303b3b7-8f2a-4059-9ca4-e7e3095ed241@gmail.com>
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

Hi Richard,

I have the same chip in a MacBookPro11,5 (106b:0152) and also wanted to
be able to use 80 MHz channels, but needed to find which country
revision to use.
So I had Claude (Opus 5.6) write scripts that list the channels and
maximum power used by macOS, and the same for each country revision
in Linux :

https://github.com/vbfox/brcmfmac-country-tables

I ran them on my Mac and the results are in the repository.

For me (in France) it finds that macOS is using FR/204 and that FR/261
on Linux has the same channels and maximum power, so it's a match.
Revision 2 also has 80 MHz, but it isn't the same as macOS.

Could you run them on your iMac? It is a different board, so the result
may be different.

In macOS recovery, from a USB stick (nothing is installed):

  perl ask-macos.pl GB DE > macos.tsv

In Linux:

  sudo ./ask-linux.py --versions all GB DE > linux.tsv
  ./compare.py macos.tsv linux.tsv

The README has the details. The two .tsv files are all that is needed,
and you can send them by mail or send a PR on the repo.

I have a patch I'm testing with the values extracted for my MacBook
and I hope that this method will make it easier to upstream, as the
channels and maximum power are the ones macOS uses.

Thanks,
Julien
