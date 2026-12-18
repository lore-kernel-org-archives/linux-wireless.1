Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624739;
	b=g74T8Ul+5aXSMHG1NIi3+PAqPTnU5fBVjYGAzzyib0xr8co3JsRF2XDdSXK4tZ8HIVgY
	 p+WDGObOLgPVVj6OBcsUh7bpm5uvN79wlXT7wENHSltcaQ0rUaSNZjFBcAWkYkd0APONb
	 NHWxKxsBFk4HN+/alsyLsXGtsGrCMSnE3t+ZJkPwVEKJz2wPaZNMvs4DOU8s/QzBtUv03
	 ICKSE4y2IREu6qJwThXtZpRZDBBQSins7cYQYhR9lvtmk48T1L4tf+E7jZ+M95jRHx35x
	 p5pKxLexAUczVRVOSX3z61kyMnDBn6hx0Zv23eQCwViZr90fmTZMGVtj38t096QhNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624739;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
	b=Aezn8z8sDsKHLHIgPMWv7qb3bB+6fC/2L/wN1+wihibJu0GPz5dTqpYJAFhZ3G+NCWj8
	 IgR+Kp9f/+ASdK/bASCWOz/oDZt4pxc0ddjEo8aHzQZxH9fDZ+Hw++58k7m5V3XPBM1G+
	 wQ6YtvHUcVHfL2bwZPfxgvd98FnjSyxOAdNj4XMbc23JZhY0MySY9sGFCd8lBN1v4ZoTO
	 Cphdf9B884Blrn7+8iaYvixKUJ3hCzJD4x3sELFZjdU8HaRgcDRemWA3qFwl5QPkWLRCa
	 93eCWdAM3Cw3AxDOZR8neMS6BU90dB5715hj98GpP/rZWF5DHqtSv/FQZqJDW8eLRyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QoddiL3K;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B96606A68E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B96606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QoddiL3K
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38a43c0b706so3617226eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624738; x=1798229538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
        b=ifOCRsiIHAP/EFVYoevvy29LfIbS4AcOdoruq5aoUGRIsjq9Hv1WG/PIocqwibzMI3
         dR3riHLhFcL3D3/JkjPsVJ7dgSRqvOX+w4VvEC1aP9lsfOlo8+bukkOYf+GlHqsRVHnQ
         2ZuBd6N9piCmJnuwRm+5cC6cWOgpCnYkaJa0qKXbdapr/teygYNUQOE1YO4vu0GZnm5V
         XVJ1Qu7wOj2k1Rd9ozYTzlnMCG65W9s6Q/TpOr7oypUfjM0degrugbO/Ay/RzrCAhT02
         w3HPEWhjFNAOfEqGoECNu4mz+ltgt0jAkUfohk1s78UPiJhpLU5bLj31PEkgCauVck7p
         qRsg==
X-Gm-Message-State: AB4q+uG+1zeF2nsnzK1Emkf8YzxIru+OVsfSkREhW4BqHNh0N6Pbgehs
	d5PZXThiV5uB6vjYqYQbi4rsVbkqBmPPDobWXM7JUehGR6ybMMLiaconkGGgOj2dVgITaFnQ9zA
	fInGTtcfvoTi5jlfCimLTuqvsVolcBHlE95GxSggop0LBUyayN/zofZohZPHLFg7ABgDBdKR/Pp
	FgeM/H0xh/M4Ua4uXBe9NpzyGczprE8nfYFdjyJ3nsL4jD2C/yJ1Yuh8V6tUYxGeTJNdsnQwFGp
	tg66dUcsb1PG+DKdexMbgQv1TB4
X-Gm-Gg: AZFdTZeChBV0s+UX7FiXWmi+atwTQcYXj59joo+zH+s2lTKmrEpvrzK6ZPAhJu5JKUy
	bwhNYVdaf5/834EZ50pTIW7WxpKwR4V07Enmqnxm0Rvs7ZqWIQRdumnfSQ9uPqxuVD7PZ2Ocu4+
	FJ8ZMu73fLSbzI//6rHgK7h/4Nlu3XCd0mOVDXTb91mEBSAe8Ki7C9+f8zwil+Gu3Z+VI4wd3Un
	34dW9iUPedfXGHm6krWC/mSFIz40uk8xcIfMGeJYMlHXmOd/KpyAbc7TMZkD5i8wJXhmSCQzLdC
	tXMxAwTNgN2m5Grq72IV6GfcKahFuQJoxErf5UwtaewlmRBCGypaU2POYeG7C3l1ZnP8ymE20Iy
	HoSHMGzQ96jxt7ZL0wxMzHszD1h2C615VGtGxzo4WqKaH81RAVH8ylIn7nT0AR+8spA1ohOLvyp
	wRFYJ8YuADFU5paMgmvxnjUdmekATFz5eR/r3C6aPJwPF1dqwjTVOv
X-Received: by 2002:a05:7300:7244:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38a7264ef89mr8546618eec.29.1797624737508;
        Fri, 18 Dec 2026 12:12:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a4196adb2sm1176967eec.16.2026.12.18.12.12.16
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95041ca2e02so282407485a.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624736; x=1798229536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/5CWtZYp5qGWs20z0IcLLruDpKbSWyhW4Y78+E89Ro=;
        b=QoddiL3KmEBKKbS4daOEwD6S6KuTFU0WIdVuGi707J+S4AyjdW4BrAZBuv1KQGjRLA
         5K2xklfGrMSC88FBOWj1a0iECaihkN5agPEUlnIThSwAhSExbqjyL9D/DxD8elUlXc6z
         QnB2wayJVXogxe7g4OYHTNm3OkrICb+8j1irU=
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr1216751685a.57.1797624735937;
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr1216747085a.57.1797624735529;
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm733075585a.33.2026.12.18.12.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:15 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: avoid WARN on unexpected PNO result metadata
Date: Fri, 18 Dec 2026 21:12:12 +0100
Message-ID: <20261218201212.2234198-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205164939.4080-1-25031212351@stu.xidian.edu.cn>
References: <20261205164939.4080-1-25031212351@stu.xidian.edu.cn>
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

On Sun, 06 Dec 2026 00:49:39 +0800, YuanZhe Liu wrote:
> Handle these cases the way other invalid firmware data is handled in this
> driver (see brcmf_inform_bss()): report a partial result through the scan
> debug channel and reject an unsupported result version with bphy_err()
> instead of warning.

[...]

> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 21 ++++++++++++++-----
>  1 file changed, 16 insertions(+), 5 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
