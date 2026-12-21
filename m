Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881316;
	b=4Jt5tfRKINtk0ssoyCTyjX+MSmcF9NxqSrwY59HNMQfx53dX4oovgCcRbt1Tq/f/jVH0
	 OmRWZC3xdccOKCj1lvnZd66gatWjzGI8MXqhq/29cAVcVuIo9uK+A4ZUtfcWk8MoUmsDt
	 gFY38yPkctDvy3rwV+EENZIvzLFYzKWeACdMLCamJgh3LGW04sfepbpoYBjB6Cb/RL30Q
	 pGqlOnuBeMGINNRn2JuL52KsLqKDPKB5SJ/BDsi3CGZkE1ChX7K8WIvqXiCuOw0PXppc7
	 nmfTtqdJI1PHQ/vKRtWxxE96HETPcn3gDpdf0W+rwXnebGmnJHjYJ4NbiG3EajLjhdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881316;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ddUiNIfOMAFHnLJ+RanM965/937K90l9mjGcJ+hhfgU=;
	b=THmAQGRTg7M7o27Ua6gBGZk0mIAnjJfJNHL2WuqwdUgGIC1SWsUtDWZrki08xqKVRmHc
	 Gaxa56SpjoIRK3ES1Yyo+eNAk/e5BmuPQraFBBHYa4Jr3PlqF8osUVHuJbc6M81WR6ZXw
	 DsEfYup3cMPQDnRgb20xLykxlsrr4npcHaP3HgG6XycKbayTTjEDALTKd2IGMyJKEicS1
	 FMFviyilbRGhaTS/2vOQaMNrbKDY3HJDOsHAZRS6arbY0zhRX3JvoW152+Rkqdjh7l0jW
	 F8QpUSPXhwL3XTV4It2md1tFeq9CnQG/Q6FfzP9TEt1U0FiBmmUuD4tGppYdf8MonwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OsDE8XKW;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB6E606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 19:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OsDE8XKW
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8b2382bf051so36998b3a.3
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:28:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881316; x=1798486116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddUiNIfOMAFHnLJ+RanM965/937K90l9mjGcJ+hhfgU=;
        b=wOFDUgnpjMikpciaA0kXlFe/9iYxFDuYtln2L0+wLmZtCxsPT1T3XVe+IOWevm0mAy
         fqWslOr8mleizaVgZ/rJfWvuII6W7bIhmAXrSM6ucaQhEeHbiITVHAo8fhpvSYq+BYOh
         OuySED8WjD5FkXIuguyPPABzSb/C1cAsBNIP1jcDgTpcA7VLI1VUQPhYnFoG9NEgbC8F
         YFNF9oZge8swvpyGhQbOJR+CCepOeGKWur0vBEr07wNYIsSt+QdGK8fERyMXefp/nO21
         D2Hmv20MZdXqBeKIs3FntihtMxt3PfqOkThvILGU2DiAp+I2dQBvYcyH9GzRyJtnV0Bv
         inHg==
X-Forwarded-Encrypted: i=1; AL+hErH82tZPjPQa5vVf/dJQm2Qqie8kPvCJkAfC8GTvLbvG0cDTB+DaTAMdtuaKe8WchTNk5b19zt44O2+LQ7fRIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNfVPRuPufzJIL475QiOm9GMUKfIcBwh1LZ0FwAIN+bLfUcJiP
	dmNSydONMaVCO1XExAJosWBfqzN94FMKioA0ebkTeE0+KtQu1TKNu2vaAUKk3UKOOdJshWH6aqD
	lvvV64wpSH1gtH5qiAXVdPcxFbdlLfb6Jfg71KoJekwQ3hh48PaSeYRRE9eTeQqNGpFI4P/2Pym
	pV2NntWoXC+UhUnfq36e3jYnUNRHgYVZPxI1ZXpK0gxyEnHGk1S7TYJ1cuR6Yv7yX9GNpkEsYSw
	OzsHLiAHBfFyjBV1DiOmtrw5EV1
X-Gm-Gg: AZFdTZcKADHPHdrQJyMW2PHLXapZiJs8HI2MG5aHtTYLyn572x07jmkalFHTljjK6Ly
	GMFh38xrN4lFrbUDdpgPdGr6//lZiMIpVDlzH+sUtK56MCdR5OFFrPZzm6KxpeaaOZw6kkdM+Lb
	ksxn2F0N5dEe3/baaXjewdINC6oW+9JhUCB26B9I9tve+I8VbeOV/Q1cFLe4Yq5Ry+gH2gzlW6t
	U9VXOpRv58ecVzH/QJDqBV+M6VIMqi4lxcynk3cO3G92mqT153aRcc0pqfSLaXq1nBsNUwrBaDj
	jUeutvv65oMArcJ2ntjSI284tPG4bb0u0pvnfThYRGic4qmkPZbY4GJXZudw/2DYvR2N80WY+c4
	TJffEBUYocq1DBPI3yDrLzNyGGw5bB/GZSFBDlHpMxtg2w5ysjMWRKhiIuYD4Di3kUK58rAMRKW
	Z2B95Uqsmn7OpuXRsti9u/sxhK+r+5t3UegMn2RnO9O+F/hjSuzkyB
X-Received: by 2002:a17:90b:4b92:b0:3bb:ab32:ee19 with SMTP id 98e67ed59e1d1-3bbab32f43cmr1295346a91.45.1797881315590;
        Mon, 21 Dec 2026 11:28:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6b0ddf6sm5819195a91.5.2026.12.21.11.28.35
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:28:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9538d0fc59aso316822785a.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797881314; x=1798486114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddUiNIfOMAFHnLJ+RanM965/937K90l9mjGcJ+hhfgU=;
        b=OsDE8XKWAR2W1HCm4wjGy4LC2K0PbLdnxnWA6yGp11uSWbdj7REa+ZaR12RSl8bOaa
         FONU1E9l1888ZJ1jfABO4OuLRqNzMqHVeR9ZGeI1h5OGOhh/c4SQ08qA7qiuCk8SJxaG
         /qetw8Nad8FRzLMs6XlZqJwrby8AyGaDeiGNo=
X-Forwarded-Encrypted: i=1; AL+hErGiBhr7HmzLBBb/O/wgBAAnHg9bdwDdpTqRxFQHLAfbbvJnRNnpyT13Uv1C4fxQmFxWd/koxwq9rVF0iGKOiQ==@vger.kernel.org
X-Received: by 2002:a05:620a:29cf:b0:93e:c12c:f137 with SMTP id af79cd13be357-9520c70b3famr1499681485a.82.1797881314561;
        Mon, 21 Dec 2026 11:28:34 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:93e:c12c:f137 with SMTP id af79cd13be357-9520c70b3famr1499677685a.82.1797881313952;
        Mon, 21 Dec 2026 11:28:33 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm621463285a.16.2026.12.21.11.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:28:33 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Jason Huang <Jason.Huang2@infineon.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	wlan-kernel-dev-list@infineon.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v2] wifi: brcmfmac: support external authentication v2 requests
Date: Mon, 21 Dec 2026 20:28:29 +0100
Message-ID: <20261221192829.3304935-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217085353.2400559-1-Jason.Huang2@infineon.com>
References: <20261217085353.2400559-1-Jason.Huang2@infineon.com>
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

On Thu, 17 Dec 2026 16:53:53 +0800, Jason Huang wrote:
> Firmware-initiated roaming can select an AP that is missing from the
> supplicant's scan results. Without the target AP's information, the
> supplicant may select SAE hunting-and-pecking even when the AP requires
> hash-to-element, causing authentication to fail.
>
> Handle version 2 external authentication requests, which can include
> the target BSS information. Add that information to the cfg80211 BSS
> cache before requesting external authentication so the supplicant can
> retrieve the target AP's capabilities.
>
> Signed-off-by: Carter Chen <carter.chen@infineon.com>
> Signed-off-by: Owen Huang <Owen.Huang@infineon.com>
> Signed-off-by: Jason Huang <jason.huang2@infineon.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |  7 ++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.h    |  2 +
>  .../broadcom/brcm80211/brcmfmac/cyw/core.c    | 68 +++++++++++++++----
>  .../brcm80211/brcmfmac/cyw/fwil_types.h       | 13 ++++
>  4 files changed, 78 insertions(+), 12 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
