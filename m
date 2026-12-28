Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495109;
	b=cWRqJAOBH3IKJg5wvleg9WWzfygAoqjzSclU5FB2qM4mNoqv7zdcRIZT/QdPTmkfFV/d
	 bvC8E0vp3snF4ba6VfHtELDAyJP7XM28TJb6rC37FJcR6FpZSW381g3oKpjOg0RgLum6L
	 a/PLhkGifEBInBepA6lYz7GSEYA8BDnzFe2WCDjfjG+Ax4+B8/aRYYLVE/lrvKS4P+vpM
	 tCeO8bdR4uql+El11SW0LtO+7irh5xZ1eauL13gpV8GmyILqDFSxb3dgyS/Q/xU9X6F0M
	 wEF/BFOLH7nyC2+gQw1+jBqlg42oMI5WLU+DfMR+TNZ2lzWTKYhKmTBA+5S+3ofSqpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=;
	b=Ap/XXvKcDnceSULhTz17mipIPKKFXRpaDIZuFk0dOHrYYA4U9UQT6zcxCeyMMPLNF6As
	 DrJacRSxus0ltKYWd3ShKppDbVUldXzsiWrJqj5aAVyuu/23fbHfqpU7cGs7o+9zvJ3oX
	 axIpLas45sAM/LoWnIR0LktQP0F5mQps6V7WArwLJjQQxrbEEd+MXfojkgySckCf+0W8n
	 dz/r33jj/iGCSCo2MMl+UhttXV4y1JYrg3+B0IZ5EJICC+m+oBxfPypafQzMxsVUwEpk2
	 +Vt9ICcvAJwmi9JFSioGiwUDsPncs7QtuTdgaM72y8/MYrM2w8gqj812vwuwoTHAjHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w8cG4nz6;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09DF606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w8cG4nz6
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so6327322a12.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495107; x=1799099907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=;
        b=w8cG4nz6nqyhMT6bvyunvUVrKKk1eCHb+kmAKMvyv7YYTwvI6GSx7lvFL6tG8+odBb
         qmWzfgB3nZ1Q1lFLGTk5QPC8V3syptCH3nYnd3euXSfZxLkhAqHkvCbNwq48pCEZT6bO
         4cSdjr50SelbfS8vZ3TBUd1JcDsvl1OWFhaHuqYRa9BX7kCmOn1tNsuKACplbbOxjUEW
         chlFzcLrwdQX9zuq0MtgKKRNoX3IhzelgKXaACC68gVz2bBY047lidKSZwuLaiMdww9B
         VKfc7isNX77j6IDiDv90auh1tTwqjUkt1vey99M5cbrfG8lsbgtCNMOPv3Gibh0my7UV
         1nnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495107; x=1799099907;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=;
        b=mc+Ksgdsim0ZbFykAtrl2NFbslewpsocMnyZgJYCqHQNLpguNOU7Uzz3c08QBeoN87
         /TphvlROhFiuAbwNRyRRgkQcZlLARTnWkpcgt+iBFFeWmTPyy/MY1cJqKkllRudacR/Y
         7ysMhuzhtZ8QRAovokrLev19o2TsYLlmuONb47B9DfouNmBAibcL2Y1fk4ZaSToCfD9f
         4eG4uhAB7qReSa2vGPox5NiQV6p4HzllCGRjgKnUYpC4UC0jHHhyxbkSRkRVYky+QgjF
         rQ0dV599Far4kH1NW05nRxFmLf0gGDcVAIsa4873SLbDoaFwt70AEeJ0+DS5cwj31hwx
         qaqQ==
X-Forwarded-Encrypted: i=1; AL+hErHMBOFFUYGCUDVHFSwoEZ6/ZFKJH8/h3eXWSf2sieaIfb0+zScJOsYVaaSMnOvbeL1z63yRKpK+hdCV+ZKiNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsT8OpOHi5ltF9BzuNr1LgiRkugj37Zcjjf4yjQ2Czs2CvgqL6
	+QeuwF2BoHsypduHa2Cpi2blmv0FVyjkJTsC30AypUTrUlNR0sU/VqGJ2xXsT50tWg==
X-Gm-Gg: AZFdTZftEetYO/Ql8hukhlrhqnelARCATI6i/B+rbssk/Ya0pOWfoPNXeRs1Mg5l2wA
	xWrqlZFeP3RvA9GWEJ0X5oXjdVC4cKEcy2PAOnXfbyoVWAbE7PwaPJHl4cz/nyn2oR4c0Rs8ATv
	Kr/KHWeGH4u5sbRQsjHBwHypL6oZEInyR3gxIUAv3b+IixNtKPT0NzfhviZyF4V6LVsJ2eVlKVK
	X1a4XXf9t4z5HoCTOJcJu+0K1ksCVIpMDBS7LdCztoQJvqR0LiFZwK4HfqqNv2hZEMk7H4SYoQI
	w8UwE1P80ODn1FdNX3cPJtxFTR3M51C5yWjR5AAwzLCdMsSjsn9d42YZSr/Tkbrji2qXJ+SkD/c
	x6X+Gz+zzPky7QD3ahmxjR0xvmDrK3KzLNGys7XsmR2vVu6tOoguTor69Frp/YAqUXvXLtZqvH0
	4kryAEtCydr/sEybmG8B80Z49OV6weaqdDOrdPiP/dE2MGtWepnroYL4uD/iqht/hRHhqENbVuA
	G0jHzaRGXux501zDbsoMbgfdlpD5umKlgs9zPYMzYQ4YGbfFe07fA6mjCcRTsnT3I1UsXRVR3LT
	NC5+69AMe0KAsJ2PoRBrbRdMAQj7tLsf8voDmk9MlkM65H8UPRpZRPtCizE8ZafZshlTNZCioFu
	sLBHZAWRo4mEXTka2Ms9mxuBZfUwTBbyXfMOZDXx41+JHM8Zf6NMmYVVuDlF4siHsKie7/EYTCQ
	HzqKhLvAdkoKsYjYjuYGkMeywfmjnkyJalefaqgKsWG1nGWvuNTuOXQzEHos+M0thJh9wgx8LSG
	X4/Lb44oRXqW2j2PMPQvqGRJomdfIe+AsGZFd5gUPbe9D2a8bHybexgDQPvJB8LJ/jAwXdtozCt
	zTMmjl7iSlh519Q9TDXs8ZAnZAmqyJsAWoJAqCFvDda6VXfMSHixAyNFXAlA8rA=
X-Received: by 2002:a05:6402:2410:b0:6d1:c8a5:cad1 with SMTP id 4fb4d7f45d1cf-6d2ffda14e8mr10810376a12.26.1798495106790;
        Mon, 28 Dec 2026 13:58:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1b2e7dc0asm6767856a12.27.2026.12.28.13.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:58:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	jeff.johnson@oss.qualcomm.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: set the country again after a firmware recovery
Date: Mon, 28 Dec 2026 22:58:24 +0100
Message-ID: <20261228-ath11k-country-dfs@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com>
References: <20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Christopher Griffin wrote:
> Keep the country for both commands, and send it again in
> ath11k_mac_op_reconfig_complete() with the command that set it.

That is too late for an AP on a DFS channel. On an IPQ8074 (backports
7.2, WLAN.HK.2.12-01460) with country DE and the 5 GHz AP on channel 36
at 160 MHz, the AP did not come back in 2 of 2 crashes:

  ath11k c000000.wifi: vdev start resp error status 4 (invalid regdomain)

The vdev start carries ab->dfs_region, still ETSI, while the firmware is
in US until mac80211 has started the vdevs. Sent in
ath11k_mac_op_start() of the restart, before the channel list, the
country gets the AP back on the air.

> With the change the firmware reports US and
> then, when mac80211 has restarted the radio, DE and the ETSI DFS
> region for each pdev, and "iw event" shows each phy set to DE by a
> driver request.

That request takes the AP down again after a minute. It registers the
rules the radio already has, handle_channel_custom() sets every channel
to NL80211_DFS_USABLE, and cfg80211 stops the AP when its grace period
ends. ath11k_reg_handle_chan_list() should keep the registered rules
when the new ones are equal.

With both changes the two APs and their stations were back 90 s after
the crash in 6 of 6 runs. They are 9699992 and 9699993 in the OpenWrt PR
that carries your patch, please take them into your next version:
https://github.com/openwrt/openwrt/pull/26161

Julius
