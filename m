Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413740;
	b=oHHHG6fHrvhV3xt/DSURduA7GAqDR+oQEWZCfSWrdLJL/vCQ21Y9WMcs4QA+6uznDZt1
	 7+YHyJhVU4EYw60guIQJFw2LNKenpqbuVqGwGd4+QybMugdz2KMbI9FCjw9BBzSgaNceD
	 nlz5LGgPHMhypX5KJu7L9dn1ct72nwckUQDcrd4f/WhapbQTxcIR/GoEGKnEfWM4B2kL+
	 gBqiskfanMDgBk8GTlLgwqHRj8OdIpE/ZmQIpLSwqo3yef7XZTIqPU6vOkr3ERYXBJQhA
	 337ecwhgRo6FSYKNFROteL6Xp25/cYyaUgOw0EqKvIZu8ycOesGz0LnyZjBFZrsngMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413740;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
	b=UWHypESizSxNR6MB6jY4H3t90bCkiaLizPlZH9o5TYmV5TZvPpRFgj7K6rnVe/q1pANT
	 nryUkhqi1vmX92krC3ZqzONXuAi/iWTS+uyoiv7ZSsS3M8IqIn3zDyXRmY6rXT1caticI
	 t4CHRlN5Um3MpFyznYHkVWKRYHmJGR4mfd24cyehzcFQQdm5o9zGCRyBcA+dylXtOFBcn
	 LixVfaRYL8zMNBcG+V79Ct2Zp7HzJnhiBtBfUGFx9XSkpvxo60U1vvVfhK6QwBnhaWgLU
	 RF4RztCXYpieNBYsiF6WuJLsMKWT+08sqQL74OoWOt7Ukj/ASgicuwfj2pOZqhrEB9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZTwBwPTN;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53863606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 09:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53863606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZTwBwPTN
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so990304b3a.3
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 01:35:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413738; x=1798018538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
        b=yg1rdOAB6ZGGDy5817uO3PHJgUTPxJLghlnfkB3z6F64YZDBCE3aNwnjuH1QYZLp/k
         W/JWWAxvyHLtK14yTA3bqGWL/XDPTVyZGv7wDopQjqKI65WwPD/Uvm5TCzNPBAs2ll+x
         q8PLeYA6eu39CMYF3ExjyQPwx4VPDG50uEJjnyU9mlgYYBZYIDxSDMPglV6IPfpwSPeI
         T5chG5mIA9dsk6ZHNiK263EpM3qfsJUex+fw87cOOYeDtQF2bETGJ2kxo4QzfXh58uqe
         JKzAWC5b+sK0IK73in3uU6e+MaWB+GyJvecSBIKQiQIN9dBXoJoCOAFsW1aXDf6bFwCy
         w3Mw==
X-Gm-Message-State: AB4q+uG8RQg8Gyz3zMNQgMOnjdLAYuqoBRLVr32PoC250z0UEUISO3HJ
	VuWGDOR2fEh1M86tSRZOKNtTIjvEgXkvPPT5yPCK6f+81ZOcCy06e8oeuf04dVRkNpGPGoiRlVh
	L/QLKnvgZGTFMIq5kv42Sgt6NEne4gg7yJb0IRgytZ7kgsbBm/gy+aUcnjb2wVO79So2rusFOw3
	CNlJ0kPZP8MeJclaxC3NwXRTjAowsM731ePLsWaArvu//qqEq+qSsjf0tEcABtMzqkNlUJYMjzt
	Q+f1tPEh1huVgJxGFnWDxm0E8NX
X-Gm-Gg: AZFdTZcWJOpOOu89KXSPOtpcF8maIuyO3TDVLKf/tFX2QFAH5irCG06czspS77XYIUC
	XqAbySKtcpm60a9nGvSlQV7iswzb3E6SyfkY1t1+0yro02EQNZcWEs66FO/C2u33ldJ8uIgjo0F
	M2fX4cZNAX1p6Xz8iCg/kPNJSC5Ez3oE37jUNpcRwYVB2s4C+PKiRaT71MlGdlnYrFSqAyHdkdx
	bLwmYAbVEAcMFHLa/10G4erTmSKSE/nDDTiHm9GLI703WQZXaEoxY/MZ6h+mpxHl6P9xocAKh+K
	pcS/tHHslcyRMl42ZUe3ZCD0nQ7D/hlbTEDpQDlc2mJGvY0jy5OBhSZZ5k8NfDuLdEt8xF48BBR
	WUok0qdpbmSSsBKXCubZYnnJL2+LyaFQMCG9xpghWwry32LOhwONY62uay7E0b7kFhDth+RLA17
	5FyntacGMyDyQHYv2VzENHofgKhXhEtGv6jAg3vsW8Ps8gxH8=
X-Received: by 2002:a17:90b:1e50:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b94c9ff7d6mr1469499a91.65.1797413738427;
        Wed, 16 Dec 2026 01:35:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b945e3c7a3sm569575a91.1.2026.12.16.01.35.38
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:35:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d9a3a6edso29809756d6.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 01:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797413737; x=1798018537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
        b=ZTwBwPTNMUmOIhMYQQEPct5jS7fb8MLrIXho/U/AFGfNNnGXK2VgVZJJCTXqwyYW18
         f8mn0aOAFHjPsbahLLLNZnz5CU4resIHAN1NcMpCtLrl8N30MSq1CYY7T4k2PK9ewuni
         V3O9KN65QEdAWT3lV1VedwBb0bUuYGg1OS0L0=
X-Received: by 2002:a05:6214:5b09:b0:921:161a:b17e with SMTP id 6a1803df08f44-924364a29fdmr33023116d6.3.1797413737338;
        Wed, 16 Dec 2026 01:35:37 -0800 (PST)
X-Received: by 2002:a05:6214:5b09:b0:921:161a:b17e with SMTP id 6a1803df08f44-924364a29fdmr33022816d6.3.1797413736763;
        Wed, 16 Dec 2026 01:35:36 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435297a11sm15369276d6.0.2026.12.16.01.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:35:36 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v4 3/6] wifi: brcmfmac: create and remove the AWDL interface
Date: Wed, 16 Dec 2026 10:35:32 +0100
Message-ID: <20261216093532.1570341-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208122902.176043-4-dev@deq.rocks>
References: <20261208122902.176043-4-dev@deq.rocks>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 13:28:59 +0100, Andre Eikmeyer wrote:
> Firmware with AWDL support creates an interface of type AWDL with
> interface_create. The host gives the MAC address, the firmware
> interface index 2 and the AWDL BSSID 00:25:00:ff:94:73.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/Makefile      |   3 +-
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 300 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  54 ++++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   6 +
>  .../broadcom/brcm80211/brcmfmac/core.c        |  65 +++-
>  .../broadcom/brcm80211/brcmfmac/core.h        |   7 +
>  .../broadcom/brcm80211/brcmfmac/fweh.c        |  17 +
>  7 files changed, 443 insertions(+), 9 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
