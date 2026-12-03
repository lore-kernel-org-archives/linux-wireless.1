Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289300;
	b=3oLjiiKzMdqVKn9QuRrdOkINJ+jTzDJS6rsmmDA7wL7QMb5vH5FG9DPmXr/8q5QC524b
	 a6FECCcn88qqCPmWjWtkWNW5nzArjeirz5yWyu4E391Ex0xMcS63BmGrbd0AmYIkarpGf
	 cyD4Xtch2UXl6Jwnj3W8meAQAkSUjy/cCqaNPYzCzQ0SwH3uCmMr3rbihzGpISRzAziq4
	 skRDCAGpNw3SIlx0ZNkeC3E858tcF4TpMPU2top+plYyPrSKPwxEtSLwlo4qqoJjdfyvE
	 ZZBUyjE94TdUB7pcsTC1kDSc8k8Pdzwgi5ZCYiA73ihiwCsN9KMbe0fjBBXvK71NAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289300;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
	b=Gh1Mpuj8rG/Sj5mjIW24G/lGKp46gUN4EY36BEkp5pafhSYoijWIVq5lrvKGqUWEIC4n
	 ukV7TjVXQi76LnrF5jybY7geXUme4O8Ve1hyU/yu0skIPbkGg9nv5R8BfvCMAtAOfjAlF
	 CByrwVqrgOLPRWu0jrmC4PzzG8XvBs9IBPph3hB5uEQ0rqR61oA/uqEmNCaVAIbm8u2TQ
	 EQAgdZO4UjwyNERUG6NQR3d4AgAC7FdsTv0bU15Dh1yiMFJK1LORKsorCOpzEkwbphTbC
	 XXe7ppqtnMEGpdm5coJHN9FCHtPKRKRmKm3Q7+jp/9TtxShOZts/9Z//r9Zqu6YgXiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="FtOH4/T4";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A901B606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A901B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FtOH4/T4
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so4155643a91.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:14:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289299; x=1796894099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
        b=iHF1G1rkW8SrjhYsQEntAKSnsCb0zWvT/KF2Y5ZziRAytKE7McZCltl+McoPNwDxvN
         GwaY0qJFTE+H5V6z6SROOhpf01HLkxqxOpjvJCRMQPafkdfBmK8PrYBPlU15FSj7wdhr
         WfVW9wMhxLHDecG2swRgw6riXGyypzEIEyp2VLcJ0RJWT5CUsMFzF8VKE7EEc+HqHi/L
         iNt0f5HnxG4R9bVSVNXpDPuuWYPbwJ2t5R4XhRWXqItDvDRGOSXg1q11+hIAPmk/oNUx
         CFXWsYh4VBq3MZiZN6MfEZoL0G2D1T2QzxUmQmSHc5rheLlUo40oWxDKWps/GkqRSZ5X
         +Bmw==
X-Gm-Message-State: APuU4Z9rwu10AXN9JtEpeoyGhB4I5o4dz6YXN8+wRGYhnkWZhIPGS9l/
	VtD14EXZ2+bAbx8dO3lCpsOYjDGBc1xxYVrWdXQ+Wcm5e/V/ezaVpE3yIeqwj5dMveG9En7NM2D
	AUiD2SdyjtL8AxJUIIXdkA0RiqWMU5RtakmdQD4Gn7bQsx3nkjpMpQX+Nguy9GEn4EfQLSlj7Kb
	zY1VEbFVBBWDHzYFgSjvmbUXYDEXYGoVd/k8+2mRYWNi4uJsBS+MOKYxyCxHXsROG0QSXF403gh
	kofDfa8h9/jh9MK9HhU8DOvJw==
X-Gm-Gg: AZFdTZeMv68QzoU8hgHLpsGiuOVQy2NQS+SbduJ/8YI6t2O8OMtb+nzrGfC5TmauLls
	ce514CRdbkzqYou1R9YWyFvUwP21F3dwCpWBvsffY5Z0baHqPuqCKpiC8rdjk+m2nI1WxgueTqd
	mqO0rwzS4M9QBXMZ4417nK0NnmRL3N+UPpPAl44+OP6hi6Y7jtzoOPPNTiXkRQiBMhuvr+I+a87
	tp1a5PJ0Wyxf5ZkN4TzhBETmIA0y5a+58gdFtFhT5BL95xO0Vk0BiDq24GMN/KYyXT9QkZGW/Qd
	EhxJBdwXYfiR9o/c4tR4X0+PH2zgMr6/+AY5Gv+QclTrBUellpGgVcfCRpR0wMA5u+/NsL4KEen
	vLydUuo37oLQ5l7v7o5eQibJHDLcaouBLOllFMy4zAKp9nqjSLtrUTPGAcPQzLSl97CjcOTPH+l
	Zt+l9dSAi7ed9byZpKFLOVsokN2kxyAHoyzX10Fcc=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b41cb3e4b9mr35081133a91.58.1796289298771;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41d245549sm13932230a91.2.2026.12.03.01.14.58
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso196464211cf.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289297; x=1796894097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
        b=FtOH4/T4GCq6Z3ZtcutzhWnvOBQZeN9Kl2Mboy1UJYOOzR7HRF1Ve5rWNh5FXVj2cu
         Z8BM05RTrofokQEgk6SObnKhZL8QPRnl98T8Boot+K2TuDEkQtOOHErUYJFnurLBt4jE
         j7nuWl4mU2H82v8rNsZm1D+WFb8DeCNIdg3L0=
X-Received: by 2002:a05:622a:453:b0:535:a5fb:644e with SMTP id d75a77b69052e-55d76a98e6emr820494081cf.72.1796289297020;
        Thu, 03 Dec 2026 01:14:57 -0800 (PST)
X-Received: by 2002:a05:622a:453:b0:535:a5fb:644e with SMTP id d75a77b69052e-55d76a98e6emr820493911cf.72.1796289296537;
        Thu, 03 Dec 2026 01:14:56 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 02/11] wifi: brcm80211: move d11.h to the shared include directory
Date: Thu,  3 Dec 2026 10:14:37 +0100
Message-ID: <20261203091446.3360602-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-3-ragulbaby@gmail.com>
References: <20261127061147.506129-3-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:32 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the header to brcm80211/include, where the other hardware
> definitions shared between the brcm80211 drivers live, and include it
> as <d11.h> in brcmsmac.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/mac80211_if.c  | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/main.h         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/rate.c         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/rate.h         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/stf.c          | 2 +-
>  .../net/wireless/broadcom/brcm80211/{brcmsmac => include}/d11.h | 0
>  6 files changed, 5 insertions(+), 5 deletions(-)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac => include}/d11.h (100%)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
