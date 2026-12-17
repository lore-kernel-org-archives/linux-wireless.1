Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537385;
	b=dwuYUbC1ajOf6WMuu+zcjwhBg9IZomJ09n1Rd57pVsRbzVWJZ4LV7DF+8jJYo60lgERJ
	 c7MfZIeQS/ZuSBb3oSWIM/W3T2SHwxraJQjNmZcSynR9rOMBcSifaegtZne4jiKyeJDaS
	 WlRGKXPOr6pLessgyLfCNWh8K94VYomlq0zeEeHILDw8UoM1wuuCTpHT2qsDHAgfwl9xe
	 Xyv47CS99Sqvgcl09UpEPuAyZYigCdKhVew1DGsAexBXDVsNp3+eTXKiK2plXF1ITWdGj
	 +T+NgLci917Zkh4BT8JRvn1fSYxlxC+WohO7dn2OkvmIrqr/YUQK8f1z5Rfi+BV0PVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WbU0ZCd0MuBqPH7Ffdsa+9MIf2toOn/y8XnLhyEuhfA=;
	b=bKYpW6Ds/8ZAObRxnlR9OlIh4/++g9Lc1MJMs2nVKGj2y8t5lgHo2JVVN5+UveXhLJwe
	 HiAsY0JA3plHoUKoNeIncIRDqaP3NUlc3eByoG9UB06vDfvWkZrWg3kIlHd5/oeOtE/ht
	 YFzdZkCu3p4xa8pL9ImtVm7q2hwJ4dLypfptgWNQAmlLzkOO+LufP7PfSbOVmZNXXsJI4
	 /BTNxcwtJ4VuWrrkKY1HiMwlce3QonnFgaiGLl6HPTrbRvs0eoFDIq1O5R/0a0W0QFLlT
	 y6vPEuYDCZcudEgXS/5LXCQeWxcH8osGtp6+8cYpoI+5RK4MGW2djQQ3E1tEDlrUHug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpaObF8F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31AF606A32C
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 19:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpaObF8F
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921df10863bso1147476d6.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 11:56:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537384; cv=none;
        d=google.com; s=arc-20260327;
        b=UasZYbY/+1JL2FT2rWHcbhDt9KsCOa3URniXBKnbVCxjKCh6PSP4YYF6sgJt76BpVx
         QcTqNExrf4HjPKdKLLa+1/djn8r69TNXBdltuIoablzopzwuoQ4dN/eiNJBMOhBEDLsp
         KWjGeMhDBtM+lbphuket7VzE2UD6a+2+JvpP6Ablk1+y44O6/ZwULrYj05ZeAQwxoy4S
         iLxONsMvUu2+dlIEr8W8m0f+VXcIDjSBzCJ1jlrewea2CNOYVpTGZUEEJ2Hp+PuOB3MD
         RXd9rwTTa3sSlGXltoBkO7nhpLPqZEbqD2+doTPxIUTlkfXWnbQvBb7QZTnKKkI5qPPD
         yo8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WbU0ZCd0MuBqPH7Ffdsa+9MIf2toOn/y8XnLhyEuhfA=;
        fh=UglfVnuOnew787mW64elxBG98pEAt4sqnEJ4jvPzrJs=;
        b=UCapyAYD2pRakd33IUrfWTgJCZE2NinWBPqLM+fymF2VXduINl2U7rVwGvhzJz/KDs
         j27YjTNl0Ljm6zWKZXrdcIx5zfV7vMvtv1PFPkvxB83wm+fncLjegQRtOoI1NFfbn2xC
         ZFean/u7YoNRfDkGjR8uS9murwNy0t2xdONoS34QISWgkChYGrgOmZXvahB3MrS/iJvH
         pp7+9Akdh8gEhhKeXchptgfGVfAKMPu+zcbtKBYOL5UGzte3Up6tZLAaS75uQIUUjVKl
         xdRh9VlZLrVc/HNS2a9DYdanWsW52gOMz032bOBkEyIr7yXKJD2+C5Cygtyl9L7V+/aO
         uhSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537384; x=1798142184; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbU0ZCd0MuBqPH7Ffdsa+9MIf2toOn/y8XnLhyEuhfA=;
        b=MpaObF8Fm7PnfQy5X7s4Nw90nvSn09FKmZiZyl7b82GdMbPzo+yjLexCnpAM5lEk31
         +vB41BSfbA+MM50YQuxy2CI1QnLYAXg2U/NwFl0iCKTrUoLDattzFHNyZwcEUNgJGjFI
         HKwlrWsS5/HEHquIwvDdBPILBiRqXzXjdsatT0OvQ+8xUEvkVyhSajgMEEzhQUcZkNre
         WSDOhxVWNGBkYtjSdlyd4AXorFrPc14oyrg3/eoaf2KRilurPgo9o5W0mntTTsrhfsm3
         UU3bESc0SW97mSuYYx6oeXMd3wmlOBzWvtXEJDYrvYZL+TynZjuF5JElGSuiLSmtzcgD
         L8aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537384; x=1798142184;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WbU0ZCd0MuBqPH7Ffdsa+9MIf2toOn/y8XnLhyEuhfA=;
        b=x+MX5EYuw0UJJtr14ihzV1s9kmn/IhoOekfaAmH5jZ6kLe6UtpGCMFadyJqYdC1wDY
         ew3Hwr4HnBG0jI2uv00oTz6ZkD5wYMVe2wZSewZHL8b/RaEUbE0qn0DOi6OZ9js9azkY
         kR92u3GQY0OWDwV46WjrhrQMxYrRyIXPCu/s8TmDwZfncmKnpzRx3SAjP0kFh9f8r9GQ
         K8bCInBoLl4ANNmnXBNr1uwmfkz35HmGhGpiFVWcU2bvSp+g7ZQgxc0QGnvWC74k9Hq+
         Bk5TY/b3haHpsryx88koggN5H6+GzRU9H32XSk4K+GcP4DlVur+h7/0RB3R9jI3Xq1WB
         9TJg==
X-Forwarded-Encrypted: i=1; AL+hErHnDu3x0lf95uovIAToauASJkrcxQcNP6wch8nGMHfMyVlmxHkwb906v7lhyOzGcCmmvfPbJEH/djTPZLbcNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEY7rtG+exbmcjXN3kTSQsjpn9wDzteXpq4Prs1AZWalztdXtAq
	p2DjjJyKFMY67JWras8m08s338Ls7h49affMs6+0jbVI+bKtEBmM964XARjucPwUFRSXZyU1CJm
	ETZrWYWSy8RiFq8xKVeL02ktSP+0JxEo=
X-Gm-Gg: AZFdTZfmchjIDjV1PwfTAvBz2RRnZGWXIBlydPQ1pl/iv3uFFzy2/BE/JNoaegrJYoH
	PfkLntlH61Om22wblB7F2J78FMusWpYr8Rs+cZFh786kA2E9RgTemNKVkU5tnyFHQyf/WXPypPf
	uDSdeTG0/5Lxj26GrPmE3dRKl24X+mtbpwuvXqfR/pyzu/hpcvVYrAOxdj+EbFdwtiS5hB2ch45
	KqVTKmHpfzFVFVV9H6NSxQUoPe0g70KvVSjQ4HiI1rddhAX08p6UachVH+DGG7rpagUt3RLrgNa
	wpHv9tNXyExtJq/co4ISTkoE9gTrJ/wQRXVqqYZQ+qJFAN+hk5V3dilNZ+1OLZh4k/rSYJwh3xK
	6LAMSzLveU4pNutaFAZAHuOablr2AsI1zYs6NviJif74J1kj/ndxxXMxzHQ==
X-Received: by 2002:a05:6214:5296:b0:923:c6e1:52be with SMTP id
 6a1803df08f44-9245330a629mr65147016d6.2.1797537383484; Thu, 17 Dec 2026
 11:56:23 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com> <20261217135648.27546-1-luka.gejak@linux.dev>
In-Reply-To: <20261217135648.27546-1-luka.gejak@linux.dev>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 18 Dec 2026 01:26:12 +0530
X-Gm-Features: Aa3M54q07SklNsOyYrC3HB07JwCmx864G01v4ahYjQzMwL1HMbbX_FHmu1_HXfY
Message-ID: <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Luka,

Luka Gejak wrote:
> As far as I can see, this also changes LPS on RTL8822BE and RTL8821CE.
> With a DTIM period above 1, it asks the radio to wake for extra beacons
> even on links where mac80211 already gets beacons often enough.
>
> Have you seen the same beacon loss on either of those devices? It would
> help to know how the patch affects the gaps between beacons during LPS
> and idle power on a link that was already stable.

No, I haven't. I only have the RTL8822ES (on a Jio JMSC200A), so I have
no data for the RTL8822BE or the RTL8821CE, and I haven't measured idle
power on any chip. You're right that the patch changes them without
evidence that they need it.

What I measured, on the RTL8822ES only (beacon interval 100 TU, DTIM
period 2, idle with power save on):

                          rlbm 1        rlbm 0
  beacons in 30 s         166 of 293    178 of 293
  beacon loss in 30 s     9             0
  disconnects in 20 min   19            0

So the problem is real on this chip and firmware, but nothing shows it
affects the others.

Since RTL8822E support isn't upstream yet, I think the better way is to
drop this patch and make it a per-chip setting that only the RTL8822E
sets, as part of the RTL8822E series. All other chips keep rlbm 1, as
today. Ping-Ke, would that be acceptable, or would you prefer a
different way to handle it?

Thanks,
Mayank
