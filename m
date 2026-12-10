Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908854;
	b=QYo9FMvD3PGBEStf+Qg1WLo+WL+r0x818wqPC6lBlvqCgAMjAP2B/Bq3JzzxDcPeXCur
	 GS086Wnk6wv2e60VDIkyZ3OxCkRonyNrn9Xql7qsCf6ZFwEi9DI8zsGxp2oMdPqLxp0Co
	 bJCDymiPRd0NJ98VuMO7zNTDOEdUIr2lS/X181Av/GEAB53aXblgdzXNTOVPKM0IWRZKW
	 IPZQchFG7qPLq3PBmj7NnYamfwxbx54vie5swltnFjxe7hgzRM8Fd1MWnlsq2+A5I3LVq
	 3vQoiqPD8EHZRXUTam0EYAeLcfVZq87Q8njNLjx1koDUBo5x+4vNwAIFLXFo3N47vlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
	b=Xge7bVasXs7MjOsrY4j7ridDdl0STY+2mkUYOuUVCeJRsoEGGG2xihHj6wB7Vns6ljJt
	 PiO1Z5A70t+jAaLCYXYyYvPjU+U7DsGsDh5YGHCyuIMJPTSSFUfOm6HcYqdvkYVHqRtVW
	 xiIRzNTHYsCrmZhlF8PZTBM7zaxm/BDqwZy3TB5FX9Hs5cpGUxaUamQsEnRL/fTnoTXqi
	 Aol2rcbnJeGqWGzDqysQPu3YI5dYMQxfxnTwIcuznUFHagPJ/tADCLn31eyayyLADGiAt
	 t/3Xub7+Qs1OdBzwZ6uuk5TQnuuzRDV+QBAXc/BhCeo9A79SRRavXHcTSlysD1vFLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A5A606A329
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 13:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A5A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-85ac281604dso343690a34.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 05:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796908852; x=1797513652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=KtBS2zOjaIzFj0zIAy04TZZmZzu/3/R0bTgEqu8LydQwOkV/zHtNDYoE7pgmX5MvqB
         TqBb3t5eivqAfPrLEDKLYCxJcGhnpzxp7wIKu4zo1D1QUpJWzfNhfaTBbdSJi0f3U6Zn
         7PSZcWLKIVaEuGWJ1DRs4+oo+sTLNYUglZYH1pP/WECXkVJ3r0y+kjBruQHCbJihNszS
         GSLDBDhsqgCVS6Et3xY4NpHSn3mcSh5xVJawrslYUmaRhjvSbWwuI7t9unzSvwnE/b8k
         4VUfVQIA81QkafjOaHDM2A/DS8O6psUYoDoCU6C294vi8XH0YZyOQQWhHLeluOMEa3GX
         nUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908852; x=1797513652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=qF0Ko3GnUugzkk/rO1jqCXt3rzXo9MmRp+RBkOPx+Y/2qXj5+eK+ufgNZaR6mwVAJg
         vIX/sz91mZtK9imw1N05Kx/As5hPZnMvT/915GDzqGuzeMx2snjk59+IFgAy7wgrEXiG
         85WyerqztB5pI9a7EfVSjODFSbhZQr22bROczIuFiQ8iVl6hlIcA1xdmY94wpYAkQVcg
         xohzhBcJxC2NXs3wNRFJlER5qpUU96YSdeEFOn0+v7EozVp/HX+cGqTTMXxssERiaJ6Y
         TVLfkB3MMNEv50KeZCgc7aogENxaqkJEezC7dn0rRpuk1hRN/56VwymdWKW+dtR4OnSJ
         qUxw==
X-Forwarded-Encrypted: i=1; AL+hErFS+5DbVUb0kLqcGV+z7qmq9sJ0ivfUR6eA2ifu5C8F1EoU0E4gD3TIcFYvOdDlCadBRGB9DL6zc+7LNBPO4g==@vger.kernel.org
X-Gm-Message-State: APuU4Z91E6KdGGonRNuV1qmHs9quBDA7K00PMHDEY7mX7262sULPnBTO
	rvAaEE74NTYY+7+lGQczPZtKkXN9jQTsKUY2h5xX+2vIw+gpxoRad+fN0MIt6IzQg4U=
X-Gm-Gg: AZFdTZcIY+66TilxeV7WZIgBWjspx6rOv0PaYe2+0Tyc0qIA2/SuUmnzhrnAyTnNSw/
	TAjFzbuQbvVAUFnH3rigt+IpqEqQzZssVWEeEpay3Y23rxr/2ldaGx71yUQJlHOL0fwxLNYTEYS
	10qzj1PFOijMYjTESF42LhViyvGjyNoqTHuAptlUamTDwRx/1VrMno+rzug6aUzHbRQCSIAP8hO
	MSgCbaoel4+MWSda2AmqY66/0gXobUzVNFsiEdyW2oJpvA5fvOXMGqrVJNDdTG7/COKmU/AxT3b
	a8y4pShEvO8yS3gGpu35zYMaQKS979jSHAC6vqNf4lLG2UQVO7a67jb+kkQpOyIPvxOId+bZvAy
	yjT95eUEIMmkbITPOVH12kmZZ96bHUVoXdMTpCkhCDV0vAeg1HMoqJcttq02AU1GDgIUOUO6XQj
	eKsfm93ADEK9lSLRiuxB6XAgVIANUfvaRt4LHB2Zs6sAk4T4ZjZjcQumI8ku3Sgl5gAgd5R94/0
	LIlppoXadyJrfY9WxS5lioUieKUFdsri1FAp5OR71M/b/rhaQLAjuxvJBb3x74p/W3iWgmxRQak
	3Lz8fhXD3qCSoSuwN6IK/MuX5qTR9c4M
X-Received: by 2002:a05:6808:50ac:b0:577:28d8:2882 with SMTP id 5614622812f47-57f93ebeb7amr4976363b6e.48.1796908852392;
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm4302799fac.9.2026.12.10.05.20.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Message-ID: <9025bd05-1f54-4f6d-a1a4-561c947e8201@riscstar.com>
Date: Thu, 10 Dec 2026 07:20:49 -0600
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init()
 for pre-allocated context
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Alex Elder <elder@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:24 PM, Mukesh Ojha wrote:
> Signed-off-by: Alex Elder<elder@riscstar.com>

https://lore.kernel.org/all/bbadc472-655f-442f-86fd-9d56ff84abfc@ieee.org/

I wrote the wrong thing here.  Please change this to:

Reviewed-by: Alex Elder <elder@riscstar.com>
