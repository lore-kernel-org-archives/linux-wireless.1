Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289304;
	b=pruRr8LKLSvteSHM8rrKHrhuk/sG8xvV2nwfeWgMVuzhROlQUX/R1Cy+NdEQIpITluwl
	 afzvV8ZHWu1lvdZfcngkdz8hU2FPyJ5BeUAo5T6Mx6O1pT+u4kI5d78es3Vd0rlkJWd0f
	 EIAhFLVb4ZxfUgSageL6sVK8RGlD37DdT9w5ltM6TIjoumDpJZsqu4+l/a27SCoUooO/V
	 KPqryyFneCwinJ8FqDJlef5WV4scoThdyTio1lg0yLiJf/n2GLxtiCrZplbOMn1OO0NUV
	 m4lwUolyp1mMsHa8sAeOY3eO64lBBlEbB3BjxxnnLCfrd6IzLZma8FJwf5BmdnKdNtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289304;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
	b=A4bEgTA7JVFEYck7js9eu0sChdJA4Mg1gotnFKFWcIhiW1rBSn0gQbNt6EzevIrhBQEy
	 MCLfKmDt9x7OD4h6s/+o0lWO2nTDRsk5/RgT9kJ+BAlPfXKGKDCaFCMVls7m6OuodLVFS
	 5xe0LiLIfOqfS9liVovuBMgVfuNE6GAgY0dEqchBVaXumgDb07t7TcmRV6DDF7BHBAles
	 suFWbfyi0VVQ2UgQVRMQi1AekLUhn7Ht0uuQQ6VS6vFa/8MtrdD9A+WbwtNtWYnumm/2Q
	 7aTFVJmndjGX/2F8Dyo3/PezFyaj6iN5NuZzo1U2mA5Js6AulN+e1BwPdHs8/TTkOUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SVhNtYSj;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5C8606A6A0
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5C8606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SVhNtYSj
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce104b9bc90so1334711a12.2
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289302; x=1796894102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
        b=il+q/N++f/N7aNBbwKagpGjQyY8Lpt6Cv0zdzewdiWMy4xVOAjTG1OEi7Z54NWwtab
         sLIkoey6d9Z+ezg3OgMd8zlN3d83V86wMtS+qju6so+PrSQfx1x1NzMK61Gdo0hTDwTR
         m5DWChiLN68Us8yiCjQmIrto5Zzt6Y+2iqvGnPKFbDeq74z42shQaaDLSodyQUJOorwH
         EZo8uJoynn3Gy1M5/6sigu9STEkA+2f96AbdfY1wxUP+is6KIZCR20JyULviHrfAdrv4
         8qKNLXDs7BvzXVa5j4X4FUd3Sj1UqFpIWGgmPt795+NlGVcBRg9B8jisWOI5x3v6kMv8
         N5IQ==
X-Gm-Message-State: APuU4Z979YbRh4G68TWn8PWncADt7U9pOjJsg3+mdrwN+lY0JYa0/O3+
	mr4RXcKmEmavpGouHqH8eMSyU5v5DE2XgD+N67ffP2QmIzOynHH2wxQm9lausAyxstm4Wsmcndy
	JQuLuspQuA4j0XwBHg0ayZriBnJl1K4PFAaERqTMLybAw1PIoQvaPUjLP7ai7rcoPj6KPajOBB6
	oqp1XQXbSzGY9u9xOSp7RNmyteZ3YK/veYh8SFcz49YafF8PRBIUbhDUlpazmI2C2P5/UWEjWdP
	2ilTnxwYJsYRdYztzG5QHa5NxfJ
X-Gm-Gg: AZFdTZf2M9yj3UcTedNR1Vw9beFFDzjIHev6IV2CstLS4TpFJ+e/WVADuUJR1+zKTP5
	44u5fhIZCgny4ChZafQ3WqUDsjdyRwkN1KF9yMZIU3oAIZ4ACHj6194qy9OGHKJfD41C6qCJsTg
	a0xeohK5k/sBh9piFltW7TjvmhXy9cE3nD//1lzjx+qmG0c4pYPffsGRd/y2khUiHsaf4ohp/8L
	Mww3j1AkZ8bkYK9ZXD9Lhlvs4VFsGrBnPxAu0skpV/cYUZZTqQetJnJDTssmKBjwWxU+JO7hYYC
	b5gs7AnBrksCxFRfzV7a1vAUZd4+/tKwjoxfLbxCgqs3cphF4b6hGY/iCa+XTnCFwRgfu9d5Q8v
	qWGLYPppiTtRZkhhTnR+Y5a79SD3Tfmd2f0wUUgCLPx4rcXv6QW1UhQzeZ1kZ2BMULeu43i5zLk
	bWz2202MpZiVXhAlkFpi1gs8qDQtBS+9mU4Ge9O900VA==
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d27 with SMTP id 98e67ed59e1d1-3b5728d2f73mr15607238a91.38.1796289302161;
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b420093e30sm13761923a91.5.2026.12.03.01.15.01
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a9009so592186d6.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289301; x=1796894101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
        b=SVhNtYSj3XHjDBIM5fzyZtnHovwUeB3K1L2iZHYWFAmsHA/NEV5j3IFtU0plImzyq8
         rK7To1JkVG13Bx5Sm/R+bp0G3dV/tnkhjc438tlQ9KMk2iI2TxTObF1hC+E7VAy5V2iC
         2AuPqqX3J6RFAw+QSIbo/qpuikFfQr/6EeRd8=
X-Received: by 2002:a05:622a:2b4b:b0:55e:296a:d6e5 with SMTP id d75a77b69052e-55e296adad5mr20820931cf.51.1796289301073;
        Thu, 03 Dec 2026 01:15:01 -0800 (PST)
X-Received: by 2002:a05:622a:2b4b:b0:55e:296a:d6e5 with SMTP id d75a77b69052e-55e296adad5mr20820671cf.51.1796289300674;
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 04/11] wifi: brcmsmac: give the rate tables and helpers a brcmu_ prefix
Date: Thu,  3 Dec 2026 10:14:39 +0100
Message-ID: <20261203091446.3360602-5-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-5-ragulbaby@gmail.com>
References: <20261127061147.506129-5-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:34 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Prepare rate.c for move to brcmutil, which exports them.
> Rename brcms_c_ to brcmu_.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 87 +++++++++---------
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 88 +++++++++----------
>  .../broadcom/brcm80211/brcmsmac/rate.h        | 68 +++++++-------
>  3 files changed, 121 insertions(+), 122 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
