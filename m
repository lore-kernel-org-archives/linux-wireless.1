Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852842;
	b=MXcXiV+0DUidsvGN0GtGChsQVmf3VOe4R/e/nKRFZgfTCJePjNtM2d8REqfJzTiK7PXE
	 As5cD2HxwLiZpV3w8YuPLDA0hbHqm7rU8QSBptxYae4fLKXBOUzULr13GHbnBWpBgN3c+
	 7fm8EhJol5w1I9F8pYOTc9UG776bfPFthHWWhHSqxidSKz0cbBvyqcjOi3sqf0KhPOdHr
	 wxSy9aWp5xWKIXoAnRHRnnP+edgUNNpCLY0qhBKk3RHrstyiQs6nAaJAuXGWjaokoPpj9
	 VCSYnZP9ZxR1huMx3B4/aFFGX9xDvIytn+SSMcHwlKqLcPSS5NFVsLF54V36rRIBJ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852842;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
	b=PJPdlMO/qBRZ6EqZV3jbc/7SMhM9wtS75GguzvNFkLX9xvIqbYRrp5BligKUNzPTvw3S
	 rtyzN0B0MfVheVFSFHOyI9J3LwCJAxGaEZYUuuRy8XGogzrhQ67FGe5OFAJ/ybGGOwf6N
	 +3Lj0n/bzU8OlMUCn0g2svNLKfonPAREx9GeylFGI4oLQ+oTpWtCO19K9qVP9134jTKoH
	 kq18hgxTdh3KLbOXvBKilkq0o8/WMOvLiDkfhTCSMu5SwU05ibbSH0Ckm3VAN8zxjnQqq
	 2fHvTbBhH5Pwcm1NOU9Kf6jFSxjxX/3WjLFcqZubE2sKNZoXo9u3ZV4KRHndpnipScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IFmufrq1;
	arc=none smtp.remote-ip=209.85.161.100
Received: from mail-oo1-f100.google.com (mail-oo1-f100.google.com [209.85.161.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951A8606A68E
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951A8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IFmufrq1
Received: by mail-oo1-f100.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so382687eaf.3
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:34:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852840; x=1798457640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
        b=gdhAJicgexjVQc/xnnY/e5HJi7AYiMkQNfsXlJrLivBkQmOn+yhVuDj9ZJV5xLGRJm
         eczo7Zw2pMPS8gfMzLc/w/Ew/6zia0C556QBk+lkZXAAH8IvJuvWt3FuSEG+RfWIhCuE
         kcFiNHZK8XywMsEvHOS0ErOvPkWn3kIEt9rbWmXr8rS/p/7oRUTxHkeP3dskAT1xGZcI
         BteG5CL+6e1DNjC0Evb3JFP+eiLmLKlPENu+gRP57Tday9oxVUTHHXFOe6YM/U9Gs/9z
         7k/R4kWJLnpfwHQJYJnpLmjXvam/i9C75pvv38MrXTRn8h8ANRxAFbOgrmx1IcIfgWK6
         XpkA==
X-Gm-Message-State: AB4q+uFdt1WcKpF9V4pjOCId4g3+43ucc3vB/8IMoXoAW6VRx7Nv8WSZ
	1RIzjpXMfr6dQjsmfDLqzcOGESxw5TAjCK/WDL8toBpJKk+4hgk/dry1oDozSZEk+Gr+oSrcx4G
	302ndrMO2EbYEMuOG8HWQe92Ng1ai/6sX9qxnJ7+N3xzzjZBnj421MCJECfdoM/hothhzcHs6a5
	YBTNFtmDvWMkZvgX5nUfZdFIPNLJm467ePBVlztG47wNu/Vmd149Khn//6GonF7v7nriWKl/+7j
	nAcPp3EKeFJojD+58XjzgF8K8sx
X-Gm-Gg: AZFdTZdNIRz4D6tW8OOnQGv+OsRtoOolWBTYs3wupdiFd8eRbDwq/qqC+8m3ZZsnNfs
	iYLrGsZFoJ7QyuvfW14/7pKCv3aBJukmlQyry3bc8kcEUd1UXdQxiNc9l3u2DhuFaHCZej6QpcI
	mCnbMuEsGCN5+v4lhYOGDOVR1NVRg7YqKj7Q9sH/YfujFO4Odhfi8IJ4+5vWL8wJ0A3FzgbHEuK
	/1kpxqJVVlv4oD8rKGH3Pa26fagj62UgmjwgE0pU+uN7My66mNdz0/bgcVXpknEOjagXHvTiW8w
	MXINdnvD+1LBrE6xSKylBCr3S11NgyWJwO0C0L4uOHVyzVZrGzvpzERBj7V1vKTDgt0qCC1gyiD
	DZxQUXeveQECFIdaKXUonKoQZXD3j3JZz5ftbLDIMGCyXMCHa0xWeL+OTsTstDAGBLv2AXW91vU
	zoAD+NFaK6i062j6k6T352+0KhkfLlWpl1UQoAdxJ1MWb+o/EggQ==
X-Received: by 2002:a05:6820:2911:b0:71b:8696:f9ac with SMTP id 006d021491bc7-72ed7f90a83mr4630522eaf.1.1797852840484;
        Mon, 21 Dec 2026 03:34:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-72e68c8a7d3sm239919eaf.26.2026.12.21.03.33.59
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:34:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9545d18b186so198410285a.2
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852838; x=1798457638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
        b=IFmufrq1US1iusla7t5h3nYp6RE5p7V9CiZ3Yul9M7rDwDymSKnHUiA4Xn1JZJPl4u
         K9s2aqIbiRbgFIbU0GDlbebMADMPR+WUM8NqXLMw/ENLPL+UQwFOx2AXJ1++aggPATYb
         ntdANT2enGfgi4nHe8n5ZL7FNEU3SPtKtGWjA=
X-Received: by 2002:a05:620a:298b:b0:952:e017:382c with SMTP id af79cd13be357-952e017534dmr904516385a.26.1797852838547;
        Mon, 21 Dec 2026 03:33:58 -0800 (PST)
X-Received: by 2002:a05:620a:298b:b0:952:e017:382c with SMTP id af79cd13be357-952e017534dmr904512985a.26.1797852838142;
        Mon, 21 Dec 2026 03:33:58 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 5/5] wifi: brcmfmac: pcie: support inband device wake and deep sleep
Date: Mon, 21 Dec 2026 12:33:45 +0100
Message-ID: <20261221113346.3527575-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-6-dev@deq.rocks>
References: <20261127173549.29335-6-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:49 +0100, Andre Eikmeyer wrote:
> On these chips, advertise inband device wake when the firmware supports
> it and the mailbox goes over the control ring. It comes on top of no
> out-of-band device wake, as in Broadcom's DHD driver.

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/commonring.c  |  14 +
>  .../broadcom/brcm80211/brcmfmac/commonring.h  |   5 +
>  .../broadcom/brcm80211/brcmfmac/pcie.c        | 295 +++++++++++++++++-
>  3 files changed, 311 insertions(+), 3 deletions(-)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
