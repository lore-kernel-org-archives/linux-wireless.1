Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316213;
	b=t1rMFFfOmfm8rpVOual81xGxZGTSK2wuFkv5hXm5c9S85ZkDE/2TxTG24kvYvHf8KQTm
	 uNI05TQZ+ynhD9LW0Lzl6s1PvOd1V2n03910YJz1m9PUmfZzPGmp8hhS5cK3o1NdDW9IK
	 sUoxQ8iDTyx0x3baqp69Y3khoB3QnxT+q7EJ939NPgxlNwH+6oo5gYaQWDOQshVpQ/GYh
	 aokF1S4XCtTXFSYti1XnEl8k/XIKx8IQKXsfihZUsfNx+vxpbKQvB6kiB+nOdfX0ZHy4E
	 PkIKh4Hh1tvdFDM+UMOWWLT0jlPUilF8Sr2gCTZ4Zro+Qesf4IsjZKLhoPBRlc1e5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
	b=qSKOFPZTe6WqtO03sjcskYxNIDAr2ooFhNhZ3uEdWBKxdfeMb06e0rFcJfeXTQ3vCt2p
	 V2MU2+Zp36bK/ORSlj5cHmERaIf0qBjqPYWeS5VlODhrs1zfpe3wzHL5hnJd8jKbNqm+x
	 yQ9Mgju8CxUyyBog9oCZ3K+tfSw77pu2qH4mUo1VySFea6mQbll8D7tRpUeBGOi4zK5jh
	 x4r3h8nn1yMloEcCFiegB7vIXXJkipIBhezRaI3k1eNDJZtbgqTW2fPcqkCstOizhPzjI
	 AtUrM8tqv1voxRProYCNAFX4iBDX61QyJLdSAzSIUKpCx+zTzFDq4QeHOEBRPbXgmHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QNpOZPCX;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC785606A31F
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC785606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QNpOZPCX
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c599178442fso633102366b.2
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316211; x=1798921011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
        b=QNpOZPCXJHNlL/L0GVU9gI3o+phPkwY/0/rPwYjjhDHy7a23NsP0k+tf/1iOo2kNm1
         oS4wucDmk7ZnjKi65Ou1D4tMqtvpKCC/qn4zz86INrVRtsx1JhYXx3knVizOw4w6X0qx
         hRuL9gINOxRulDTLkO9ldsFrHKK+BAeFT+Gs5vrVabW9H11Yo+1cyzpjAc+dheQcyGdF
         Eax10NBRhO/LzX7ncwVDIhL2erKt5xkVdXuk+p/5LVp++tRdaRMyjDqPjMsjQatXI/UH
         gtwEufp2vVF6D56rpxe/AqBpRC64XKLuuvFYxotUFg2SEKlR1LLCP/FhpRvG5WdHkLIp
         kh2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316211; x=1798921011;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
        b=mOLrO5tU4VC5vQW5nt7BZ6Zkz1BTRpDv/HkyUgh3suXlZTsPvo6+yIHL7NI1LaH8HL
         LvSqhlnSrGe6gIAkx+5SwEwSUVk1ZV4uuwY97nX2vj2lv5hP0uwPcTJ7wVhO7Y5Xyk9H
         IbAcLsanKdob8HItSaRx37Fc/eQgcHm08fPVgY0icl4l2h2BSlWGrKtx7+qfTS48JnCq
         V4haFTVIOaaEC/Q3soGAn8ozxpDmg4YRMEzonIl6WE7D0KzcyKw6pOngmIFcD+8tff2v
         cfZId3MHuEdgpPGENwq5cvvBDgA6QiCktnhfRyGoyHzamJgL8mGPE9UK9gnzUiSPkBFI
         Qgew==
X-Forwarded-Encrypted: i=1; AL+hErGlNYCvW12rmcIcdosumAp7EObqRv6BAlO/IIKOKEdAOI1FUrg+uiCKCI2RKo69DIJMxCkcIUQaPV4OQ5IKXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYy8jg4HywLpIA9eVu8CnduR0mIlbTPfMuk4I1RRraPUyu1asO
	orneQ4Bg9odCoFgd/psfKmXGU8J0eUoJ3/crgwrLPMpdp/Mvjwx0CnjfFItPVGcKWA==
X-Gm-Gg: AZFdTZcfHXAGLDJgeW1Vs6iQBpJYppM6bVXZVGbYEVRiSVFOO317TA/6f6Ig5EZniUe
	gbZKpB0FUQGt9LVWmr/Xu+ctKw8SKEMS3NJjYO/ltW+2PPvK59VKxBxkAntgfqbMvT8d9IDwRd5
	qs2z4/XALOaZ5mTFlLr8sxev6knKv9eN+H+hT3zaR6cclQKwyFaWPh3Vo09/xIE2sBSvW1dNM+K
	ezWQqaRVyPzwKQlJmRpzKxxpFmjmPGwqslhdh5CzqAHUwtWhyGaldlFco0wHNjCcsOCJ1ZaFdiD
	NZ0DtAsr0wyzUAb6Orams+KUNB1L6t2Rl3pwtO2Jg3hEdRHnDSj/ZICKznirU3q3MRSoIKn+kzt
	jEJ6UoJttYzOUv6I8o8kZs6k0cNGBg74XC7tnZ3LZq5uracICoseLhmPWh7HyGBt61BtcuYBWFg
	ByD3OEuhC1QEfjZwZKNsI2ufeFjDaKsztWrx4emcTKZ7mtWE4rqMY11tOSiFRJOOkMv7frXa9QW
	6J+sr983Z6/AA6l4AWhoHDd2yAmOgqHgtNDc9uOV7LBbXPqapVGDXKzWccwHJiTK7vyXSzZseqE
	dY5heOAgrEEjS/3oV4eY7IMq6w8k67THt7Dw75hhaRKHLN6zrr03z+K5gkD2idFvkqtKzNjPm2b
	U0N0IrYeHlcIam5zA61Vla4JnJrIyWJS7N+u3CB/FNXM5ltdJiN+VlNcVm57dxB1JqzFVyRO4Vo
	zNhWGVlh67GcD2zIQEHISNtRvg86pLKuXRGEp/QJub0Otf8Jj3h6DdeM98uODlMwFb82sXRING/
	TPG+4Qik1ellD4YDB6qH5MVCXiXOBXFVxPyru4yRt+gDj1Pc98p822gz4XCbQp+jmw80WGeF2lk
	4h1sLLJ/t8BuvFThjyGcCf0pTdYYqYPLcNd5LrWdM+d0RS+QchOJ2CxK/DMZwVTmdcNbKKgqIG8
	=
X-Received: by 2002:a17:907:940f:b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c59ea82bfd7mr930538566b.29.1798316211255;
        Sat, 26 Dec 2026 12:16:51 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec05sm633983366b.76.2026.12.26.12.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:16:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: lachlan.hodges@morsemicro.com, linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:16:49 +0100
Message-ID: <20261224-01-1252289-julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 13:26:50 +0100, Julius Bairaktaris wrote:
> Resent without changes.

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
