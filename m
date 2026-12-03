Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289306;
	b=kZob7wV4/r0NCKokLJJM5LPA0Yzeu/cjzKxMvvubgnG7A4iXEWLjrDr6DAnEmDfzOaNT
	 UneTw4OJoFHqn6ZJQQnoll3GS9vWhllImLAVYEMKZks6jDhDBiQStgqGveozSdD4tA+ga
	 urllJBL2c2GCI1rGngkgqSVpwZKML7TdkGoYdcuK7Li/LNIBXB7OFi4LYKSuM5YjD24Q0
	 NeclDwq8HQbo6MBOV8xssOcLwKv/LR+Q4/hY80XfHY0U/KOnwkagdk8XdV7yXbJZDBqVa
	 T0GW0MvbvR5kvlmWQLpTSDKu/hOTlPUAqSuX/SgLT5SQ3Rgaw6NPNO6kXdu4QhGnbVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289306;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=PGEh0VQVrzymzhGvaPKevF2qNB5FIBo0Nd3S6bykFxE=;
	b=TF+zgBafooTz8KvL5yipnr0EMu5Vp6rx1QX8X8eFhYd53vyuD691BzfEolcUnawZTk3Q
	 4+TxD5NDP6UVpD+yLX83xN1ewsOvm8FBdnZ7NQ//fWnaQ24MNewENA/STYX/ok4S4VunG
	 OuYfJ2+3QFI9Z+MqxdLemVBjrUqD8DB5+s1P8oglYh0IPLF76XYFwnmvYPudbw3akLzXj
	 ywQC5ymlxDdR+9GxWm0yVyXRQ41EGbPCbASjw8B1bs1ef9U+bCicSyeJ47eATnSuNJhCs
	 wQjZ9n/xTX41f2e2geeVWAdjfKzCaTMILfqJZQC7OXnso32spiOOu4h6qHDEiYxnMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LUyvKzvX;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0B360A2610
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0B360A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LUyvKzvX
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso384146a12.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289306; x=1796894106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PGEh0VQVrzymzhGvaPKevF2qNB5FIBo0Nd3S6bykFxE=;
        b=v9Zge1K2BOdhFoIg+ngMkiMr9oe908k6uV5CkH68Ok9dXmwW9tklAaAhcHqshtGAn/
         K+W/Q/G13+abVAvdGzpHo9UQpHGLxvlwYwXmwoD+p5Se5iFyp2m1xOPN7+TijKY5Pg/e
         C4lpRgPN1s62Lo5IrZqbC4EPWiFgycmaSP9IUAAlv6KRy4xr9P+TUd7wqJU3mwmOAmNK
         Qyn4YSCUlUKvpz0iS6cCy8NDsWblIAR9eNgBm8zCXkwS4FZhdfY3OT7KQCB9NdiHRQ9M
         YdZ8M0GvoriTMS/ZnSnC1962FbtVbDGQX4jb65jIH45oftnVqGC4HJHdSLCrMYDlEbro
         yukg==
X-Gm-Message-State: APuU4Z9TxOFbOnPmKWBy6DU6QQAxGPnF1Wm2EJ3a/S9BDfP/1VH/iF0m
	m1Nr53Lc848zwnwnnqI+vSvcA1Uu2Ooxru/o+8mWfGhjrmyoHdSNM70kbBsbWu/yNyGUPZNFl0j
	Pa762yfy/QQ8YZyCaUt0zbXt6kqT+/A/j9aGSWLyIkSd3MVFNggcZDvdnupchr4Yx4gTUA2015r
	iWv6KJSkatyGoY/qz0Mud4VCq07aBFahThlnGuq46tttffvAmVLQz6UZrDs+Z1eowVUs9vgJ6g/
	GTR35r9GcilKyLmXGg79HKcXPM5
X-Gm-Gg: AZFdTZdLNxV/qPDqVKhZmtgl+eR97pbZvuZCw62rMoSVWrtBWdgfThCTSAAJxH/Prqb
	cudWMKlB5mYlSIJyDTpJ93K4WX5oLMLEVTS8gpB1ilgw476quIatrCu9e674n0bZmk9uYOxIuSr
	cuStfryDE/7qBcWIdn9uNDySThMkxIvcHl7+D+55ZRT1t+JiZf3p+sTvys5ieX3f6WcongbxIWR
	3pW2MbC+Mj7siAcBJG9NqDTXRRe5OeEvW1G05+I0b7gx8Mx6/klH4h+Q82Cxz2Bnu8h87J0z/j/
	67zmiUvQoLM++HaUIzt8qBbbHkHnWw1/rMCggyXWUrb9TZ4a71QMTFrtlc4N50ENmGo/nhQxJ74
	NYj42p7GE1kvauOT30aE1Qh9K1Gn28dkMI7REO0JkQAUuStBdcELGsaoyHCsiYoU7jdn60Ju8vx
	aQDr/uo34faDfonovV23k0FR3slfBBiaQ8msrIpRylyA==
X-Received: by 2002:a17:90b:1f8e:b0:3b3:b562:899c with SMTP id 98e67ed59e1d1-3b5cb5f60d5mr838399a91.9.1796289305537;
        Thu, 03 Dec 2026 01:15:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bbd83csm1342061a91.6.2026.12.03.01.15.03
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ca6405c20so17578161cf.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289303; x=1796894103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PGEh0VQVrzymzhGvaPKevF2qNB5FIBo0Nd3S6bykFxE=;
        b=LUyvKzvXptty15oTpKVjbe52EpVELadFH40Z4sPWhDHNUDixfD1iMmJ3HXWiaZ4BkP
         GOqGeN03vDl4B5G6I5H/R62UvwMxY7yJH8NwDAYRBaRH9UkiaH2IPxVT3y6rCtUcxgqL
         mcLi4l/mUVV0ICgXt1bm0qKHkBjNG2FF/vAyU=
X-Received: by 2002:a05:622a:3d0:b0:536:6013:be8e with SMTP id d75a77b69052e-55e280318damr23200181cf.1.1796289303080;
        Thu, 03 Dec 2026 01:15:03 -0800 (PST)
X-Received: by 2002:a05:622a:3d0:b0:536:6013:be8e with SMTP id d75a77b69052e-55e280318damr23199911cf.1.1796289302610;
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 05/11] wifi: brcmsmac: round short-GI L-SIG lengths up to whole symbols
Date: Thu,  3 Dec 2026 10:14:40 +0100
Message-ID: <20261203091446.3360602-6-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-6-ragulbaby@gmail.com>
References: <20261127061147.506129-6-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:35 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> The L-SIG length of a mixed-mode frame covers its HT part in 4 us
> legacy symbols.  For a short guard interval, the HT PHY's TXTIME counts
> the data symbols at the guard-independent bits per symbol, then rounds
> their 3.6 us each up to 4 us units.
>
> brcms_c_calc_lsig_len() instead divides the bits by the short-GI rate,
> which rounds the symbols down before scaling them and uses the rounded-
> up rates of the MCS table, so it can count one symbol less than the
> frame takes.  Count the symbols at the long-GI rate and scale them.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/main.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)

[...]

> @@ -7114,9 +7114,8 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
>  		 * the payload duration calculation matches that
>  		 * of regular ofdm
>  		 */
> -		/* 1000Ndbps = kbps * 4 */
> -		kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec),
> -				   rspec_issgi(ratespec)) * 4;
> +		/* 1000Ndbps = kbps * 4, at the long-GI rate */
> +		kNdps = mcs_2_rate(mcs, rspec_is40mhz(ratespec), false) * 4;
>  
>  		if (rspec_stc(ratespec) == 0)
>  			nsyms =
> @@ -7129,6 +7128,9 @@ brcms_c_calc_lsig_len(struct brcms_c_info *wlc, u32 ratespec,
>  			    CEIL((APHY_SERVICE_NBITS + 8 * mac_len +
>  				  APHY_TAIL_NBITS) * 1000, 2 * kNdps);
>  
> +		/* short-GI symbols (3.6 us) in 4 us units, rounded up */
> +		if (rspec_issgi(ratespec))
> +			nsyms = CEIL(nsyms * 9, 10);
>  		/* (+3) account for HT-SIG(2) and HT-STF(1) */
>  		nsyms += (tot_streams + 3);
>  		/*

Please make the commit message more clear with a numeric example, such as
MCS7, 20 MHz, short GI and a 1500-byte MPDU: 47 HT symbols require 43 L-SIG
units, while the old calculation can produce 42.

As this changes the L-SIG length placed in every HT short-GI mixed-mode TX
header and A-MPDU, it should not be part of the shared-code refactor.
Please send it as a standalone fix targeting wireless, with an appropriate
Fixes tag.

This change better be tested on brcmsmac hardware. Do you have any devices
to verify this. I can have a look what I have lying around here and give it
a spin. Capturing a sniff would be ideal, but my setup lacks it.

Regards,
Arend
