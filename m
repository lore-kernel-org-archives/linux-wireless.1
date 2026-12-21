Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858186;
	b=IKNgvK9PBEXkia08LfzZE9ftdo58nC8zQgTLGqEUQaR8hC8aEpwpgszN2dYVzMAxrGxq
	 NnVnnTWNSJiABTP65AGIs5E8sA1N26yNelJGlAuxjCQtuU3nf7B9V6RLwakZtRcyweOWF
	 yd/uSKjaV5UsTS45Y0QEYTb42aKyFHEVViSiPx8ZUHR6MthkvCRFJslVM17kSaBZTRCes
	 Zx8Q4HX6PlaoPODKVZAwdg7vIJhD4hZxPKbSDNaocMe+FbJkkMX0KdZw1UJvXZ/NXfYrP
	 I0hrKYEZXbpW5qZ4qKZQDs+qcQeEp16oE+8+Jbv0U+i/7f9OP/CTSZVj2iRH2TmRr4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858186;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=mn9CKWdzAe2FxBBW8/6VgmUN0918WMp57hdN7ibhRZE=;
	b=BhqMDdZn2XxwBdwGyglLV5muqOB3SdrO3JCWl6lxt5dT65qv1ny0/Xco0olzqTJgpVIy
	 iucH8jPC8+2k0VdrXl7FRIyNahU4e/C5+ewdCs6bDuXUotYwtTagQ8vbunxpoJ9qbXRsR
	 taWXTuSzGTzueP5yNyBGgqsgONvhs3MQSK0FrrEKlf71Pbuya4w2exNMOZaqpxbg64OYZ
	 OHlLxqL72i7mUi5nz8rWahHC7oYTdQSifEcYF5qCUQ00sPQcAxW95ecNl/z4zE/VQaKA8
	 nVVOwTZwhyPtfv3JAZVlCnIAaZ6B2c27RVSMFJmZ80wFnWKP/dSYOgwlfSdsRBoruHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P5g2YUq7;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E5C606A333
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E5C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P5g2YUq7
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2723794a91.0
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 05:03:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858185; x=1798462985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mn9CKWdzAe2FxBBW8/6VgmUN0918WMp57hdN7ibhRZE=;
        b=esA2hGDQgl/IyCMan08VDozCnyoiyh9ftAAOH3/VZmjQ17I9iHSiQ+xQUAAky2PZQO
         BLu5Wuol5+Rt1pJkHsHzn9IljVamr90fTeRDiohWe5D6y3oFhfe9gEpl5pcJYz1MIKQA
         lAcmRn75EW4onQrHLT8eMnqRH5wQbU6+Yf89AiOEokdg25HL0xiNPEC/V8JZLcSMxe7f
         fx/Jz+a8ziXdl++OCiyJZAOTxhjTTkJMVy7dPnjoTbEm3kUl5j2RGuxDX/viW+j7+Wa7
         eLyV3NRu+ATriVI9085Mq57xOjjGzjHWZ8r2/hMZzXSh5L4zbLcWTYojcYW6EPZYgsUa
         tMUg==
X-Gm-Message-State: AB4q+uFvk559eqgFAhHU5jnu5ggpgYQWOC1wvouDm5l/YNNlEaUnezk4
	22wQAeAEzo+ly5drNnDbRWl0Va2XsRDtEx0+GDRETJ53NULi/S9aZ4N0QNsoZmzPBpuboOQ8uBo
	FcY6+hrJ2n1MZ9YTCEJ+SPJLi/nrkWwRU7kJ3fAO8VLut3CT0/HfuFE5Oiy4e8255VZqvHTZifU
	E+O+2Kzp86Qn8yw7vLDsMSX5GCOqcGJLFpn+OLS8p3+LB4lpnQ5Kgdyldm+vDWhrNYZZPCHOoFF
	aCszui3+29LuHmduiViKJi95g==
X-Gm-Gg: AZFdTZcHI4IsxYtnpGlpfHmEe0/yUK42/eKOdsjxfaDeHntnNM6RiYMD8D+m35ijDPv
	jr6DFlNHlbM85RSpmbhPPpZZ0EI375lSUwTahNxh/3582M5ie/K/ktiBZFoBKb7liTjWxLkLL94
	vWevusXXvqXQA+1JJuati0AIJq8nNcM9dgHIGvA0shqUSsY3xNJOSI2x4WC41NCR+G26cj++RsW
	uUnwBsfAG6g8l8B35j7+VmqlAYD3GqSSWO4hA02PtosIUBKUugKVgZfQmfmI0mytozebu/ioP0L
	a6A9SLiIBenL1s2lPb48vRUzYp/ozHEFHh4iGcyhTDtPyEbcn0UNvpe4hLchgeyW7TljgJN33Jq
	5Zr3yqHB/z1E+6gz3Um+JAwF+9MJDJd9RNYF/RlET8uP4knHsAGPUXCTK5wpu/YLOkESW6PlYZ1
	JtGxN6VT1SeqvePs6mL0RVY+3ivzwnrLaOyvaDka61Njf4iohYWWX/
X-Received: by 2002:a17:90a:ec83:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b9b421d338mr5275409a91.30.1797858185125;
        Mon, 21 Dec 2026 05:03:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbab8b4abcsm197251a91.6.2026.12.21.05.03.03
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:03:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9541f7a9888so112036085a.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 05:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797858182; x=1798462982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mn9CKWdzAe2FxBBW8/6VgmUN0918WMp57hdN7ibhRZE=;
        b=P5g2YUq7keWP+P3PISUwnSJb9XRBT9bwJNGDqoHTYYd0nqXwRmDLePexjjTbzvnbuz
         //x8tKIje0udgolEauxtvS2pWe9s4LN6LnD5GpyUqaALcPzXman7Anou8rXOf6q3C3m5
         2V9dp8IJCPBnDmLvz8lG+GNh2tn0QIPc+s+gQ=
X-Received: by 2002:a05:620a:298d:b0:94b:e58b:f89a with SMTP id af79cd13be357-951d9cb416dmr1252263785a.1.1797858182506;
        Mon, 21 Dec 2026 05:03:02 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94b:e58b:f89a with SMTP id af79cd13be357-951d9cb416dmr1252256585a.1.1797858181852;
        Mon, 21 Dec 2026 05:03:01 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm541867885a.3.2026.12.21.05.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:03:01 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Collin Rose <collinr@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless v2] wifi: brcmfmac: use legacy MBSS when interface_create is unsupported
Date: Mon, 21 Dec 2026 14:02:57 +0100
Message-ID: <20261221130257.1496714-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218212621.42563-1-collinr@gmail.com>
References: <20261218212621.42563-1-collinr@gmail.com>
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

On Fri, 18 Dec 2026 16:26:21 -0500, Collin Rose wrote:
> Firmware that predates the interface_create iovar, for example BCM43602
> firmware 7.35.177.56 found on bcm53xx routers, cannot answer the version
> query that brcmf_cfg80211_request_ap_if() sends after interface_create
> v1 and v2 have failed:
>
>   brcmfmac: failed to create interface(v1), err=-52
>   brcmfmac: failed to create interface(v2), err=-52
>   brcmfmac: fail to get supported version, err=-52
>
> The function then returns -EOPNOTSUPP and never reaches the bsscfg:ssid
> code a few lines below, which is how this firmware creates an additional
> AP BSS. Before commit 1562bdef9251 ("brcmfmac: Fix AP interface delete
> issue"), that was the only method used, so adding a second AP worked.

[...]

> Fixes: 1562bdef9251 ("brcmfmac: Fix AP interface delete issue")
> Cc: stable@vger.kernel.org
> Signed-off-by: Collin Rose <collinr@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
