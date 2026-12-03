Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310906;
	b=JrLCKTwUiihB/cebMB975sZEX0NcJRJx8AHVB+Z6HABYZi3499y6CRuEi3s+MgltLUGU
	 RDZ4CTwGgn7BiVL+J6tRJxWImz62jThsPclMAu7Q+ZbFuVnOPNUReRmxYYhSmM9ckbOS5
	 spDEVPJhfvcztZN461jxhlMM8hC+tqAcgsV44BgbF+B4YEblTMI34SrqwD8ogLs4nrpj1
	 x1me5EiaXWm0Kxn1nxTYhQ5jv0H2T1RVulRuaE8pT1gXWQiLXdfqQLBfyufOy+2ysk+GW
	 2DGWFTqNrPnWUjVRbgpvHtYHSaJaxlMpB/PrRmk3Sv0XgRDLYI4fU2Yjx00BWw7KB9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ivFwAbNjHtBgHKp08vcnFpshWHuEHTfGMhQimtnYuiY=;
	b=0yXWZT0O/FYbb2kiZPprTteF/BrgeNlpVvjoHwRuVARAT58inDFMj3sqoa9zkmRDH5Y5
	 o0Ws4sT/R+ojfci06bwmgHeeyIIk+Ml+cU/SvbNy1ioskfA9tXQzz5kyhgirQ0Vu4p+tE
	 PI4rSuQYmdi5M5+c7kS+oNzQ3VxNyG3u7RJ1/0Q+rt9xqXrWFgyrryle5kMBwgSpLaQVB
	 rBQYyITdRKqf1R+BDVtGqchOrDHI7tJd1aZVkgGIi89r0tAxcip/JSYsMVYPzUhhtf5Xp
	 uAMY56pJY6ZmPIMilhLmbEmlPYNEr001TyvLpyUfZs2YpqLt1Ib6GjTJzJCDjWvj2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getfabric.com;
	spf=pass smtp.mailfrom=getfabric.com;
	dkim=pass header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=CPbIJ1ZQ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4EA606A332
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 15:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4EA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getfabric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getfabric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=CPbIJ1ZQ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b467581b98so132956625e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 07:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=getfabric.com; s=google; t=1796310904; x=1796915704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ivFwAbNjHtBgHKp08vcnFpshWHuEHTfGMhQimtnYuiY=;
        b=CPbIJ1ZQ+rgHFUHCo4y45BqfJ24t7BZEbXF1ljIaYz/n/uVMoAWyFLp6gqlQISZkg0
         rXPN5fRrCwq0P+CR4mj6c0JjsdR4q3lhGt4Qb5j9sK85p+Db2rb7r9ZfDWd1F1fUmfYK
         FzJ1qdbgPEfrX37tstYox2hO8rxV6bNn3glptBOAxqmdbgzh9X3DXtwKY75GlQ5bAjud
         j92WDDqyasSU6cbuoTRJCX3QNIXKnuqku+ybTR1nQNIxoR+FumZmfDOqBDV+K2MujLFQ
         8PUI8WxtqhsT+eeRl5g3UUYGXNGiB/qdQqllhDR+Hjqgpn8hSggjew4cq7pyyP42MWX3
         f2Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310904; x=1796915704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ivFwAbNjHtBgHKp08vcnFpshWHuEHTfGMhQimtnYuiY=;
        b=ZXo2+QAV9OVNAb5PGu7gLhj2bZL/bPB582Tb3X7clmRYrWFS6ypgTZ3LpqC+2xo8dw
         zPOht6JNbrnfrmEX6vfAKuNhtuCu4jCIRRhSCNwF50nxBrVJwHTDC2y3PX/VfULc9wHa
         Xwj37QEiBN1pVlhVsmWI4Q7ocBbM/mVCyXtI6k58vlAgEli6P1eA9WMPgl2tiiix1aqh
         j2RmP/1iw3n7wG7nwIyndRVShU7ffLIzrNXiyPXNUb/IegPmMMVhqroA7sXeUs8Qa675
         N20b2FqEddD2zTOP/eMmOrVXx60ItOr3qfMaEkFY4srWTicnBZwWTd0dwNKBUR5VJCny
         edzQ==
X-Gm-Message-State: APuU4Z8HHfFMqJU9ix3ckqw97i3OgEWyBraZ+DwQa1rSxLxHQFDt4Urj
	00yzcO/46e6CqwK3aHTb8tkkXrP2htjsHvseGcOwfk/I0by2MdrwOdDcJqS9LBWUYl1b3V5wUUd
	N2SfwWok=
X-Gm-Gg: AZFdTZeXQh8UHRYbTYnKPYXSbmJwtYP98zwi8KtptVxS4PMWOHg1MLBFv1DWO1neKUW
	QMBmiciJqplmVNXOXC4ZJTNL5tyXV82TrPn52/Y/rELlzUHz9WlV73cFEQgYJ0FF4Yq76KL6Nz9
	yQBHsYxJqZz7K/oqZsvQpxONi+oVHzgvJKMae9lpoGxvOF/jonAavjDszmkdWh1Nwj378jkS6ln
	+HMnXGxhs9Nv0MjOmuaUxcP6/iYdEMazu/bylJDhBGnFwoih+KC/cG2rWkHtTr9naU1RaWsOM3D
	NCABohewhFKIZUWIimZodhRwiZjTEQ1hM1hPugRuX5D54HYQ1GGlykGbV4LjIWSKuLZmUf+4uVb
	IcKHHg3vWCz3yK5gqMAnxr94iY5P0O251KSSWM9xrM7OTauaJj37sV8pvFjMiPfSW0S71wW2gUo
	PB0cEuDJQ7RriBtKNGZP7bDVYm5M0LvlvFUYdEUogxSur2L9rgwTUsCpdz2nHeb6g5S5EPN+F5C
	3FPKGmewi+un7rgnPoViDQ7Owkv7V6GMqMYgRN1tucupgVaCQfu9VP+ZUp0zBhzQnyKpGwpWLnq
	nFue6zZIMl3QcZNdrRb/gEb2HTMqPaHVRb2THAlOnHlpDfzcHyPtg3U7lra7Os7aa4xG6EHzmsQ
	uLFxC6gTyVtRRuzw2Kki6bgjJp6kVLFIK3qemr1suE4POm/Av/kf7iPMHixS2BXMn+iXq8A==
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bb88929c63mr784640085e9.18.1796310903843;
        Thu, 03 Dec 2026 07:15:03 -0800 (PST)
Received: from LeavOa-P3591.cs-robotics.com (bzq-219-36-178.isdn.bezeqint.net. [62.219.36.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm87993681f8f.20.2026.12.03.07.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:15:03 -0800 (PST)
From: Leav Oz-Ari <leav.oz-ari@getfabric.com>
To: linux-wireless@vger.kernel.org
Cc: Leav Oz-Ari <leav.oz-ari@getfabric.com>,
	Johannes Berg <johannes@sipsolutions.net>
Subject: Re: [PATCH wireless-next 0/2] wifi: wlcore: fix junk station signal on wl18xx after association
Date: Thu,  3 Dec 2026 17:14:31 +0200
Message-ID: <20261203151432.51671-1-leav.oz-ari@getfabric.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129120231.255314-1-leav.oz-ari@getfabric.com>
References: <20261129120231.255314-1-leav.oz-ari@getfabric.com>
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

A correction to the motivation in the cover letter and in the commit
message of patch 2. The patches themselves are not affected.

Initial claim example setup:
 - long/short scan threshold set at -60dBm
 - Real signal -70dBm
 - First reported signal 0dBm
 - True claim: wpa_supplicant selects "long" scan mode due to initial
   strong reported signal
 - False Claim: scan mode stays "stuck on long" because the FW doesn't
   send a RSSI trigger on transition to weak

After additional testing, the second claim has been actually proven to
be false: the FW sent the trigger on 121/121 tests - apologies for my
mistake there.
The remaining buggy behaviors are less severe, but nonetheless worth
fixing in my opinion.
Test setup: stock driver, WL1807MOD, FW 8.9.1.0.2, kernel 5.15,
wpa_supplicant 2.10, bgscan simple, 100 TU

First, same scenario as above:
 - long/short scan threshold set at -60dBm
 - Real signal -70dBm
 - First reported signal 0dBm
 - wpa_supplicant selects "long" scan mode due to initial strong
   reported signal
 - After ~8-35 beacons average signal transitions through threshold
   (e.g. -60dBm) and the FW DOES send RSSI trigger on transition to
   weak
 - wpa_supplicant selects "short" scan mode, but this comes ~2 seconds
   later than expected

Second:
 - long/short scan threshold set at -60dBm
 - Real signal -55dBm
 - First reported signal -128dBm (a placeholder the FW reports before
   the first beacon? happened in 4 of 80 reconnects that scan before
   connecting, and in 0 of 237 plain reassociations)
 - wpa_supplicant selects "short" scan mode due to initial weak
   reported signal
 - FW never sends RSSI trigger on transition to strong signal (because
   the placeholder was never actually used in the FW average? in an
   earlier test the reported signal jumped from about -127dBm to a
   peak above the threshold (+53dBm or more) in 17 of 28 connections,
   with no trigger in any of them)
 - wpa_supplicant stays stuck on "short" scan mode despite strong
   signal, wasting station radio time (Note: wpa_supplicant does back
   off short scans after (long_interval/short_interval)+1 attempts;
   one case was held for 240 seconds, 21 scans, and was still scanning)

Please don't apply v1; v2 with the corrected commit message follows.

As before: Tests were assisted by an AI agent (Claude).

Leav
