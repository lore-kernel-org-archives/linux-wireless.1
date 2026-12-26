Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318494;
	b=EuC2QHlrEcpeh0XeQlNp6Dp0RnJHLZHuc4xtXV0TFE3rM9lq83rkoEnkc05Y7a+J3lV1
	 TXY6Ia0pN01Rp1VFGmeSLRCo3+K4P3qrG1eYVLRKMhN3DrlAlUrO46U/1rmReTg49Q2Tm
	 oP3Tq2mv7G3P389s/fRk90G9hqAVLNg6lgHidtx6kwfz1qYWpI8KfD7cvuCoXuQqW6vYN
	 n0oK/BYPnujEusUgDx/hPdbsxCZRg8K6lE531oKclYHrRgXfhgx3dm/3VUcpNA28VDxe9
	 rxe3aI7nIVCxoKELbmYOTmAyxGzRAdPool+MnM4hQmGFZETj+WuhX2zV9tjQdIOtkBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=;
	b=eabzhqjsAFpNHUrykz3xKS3DwL0sbKJJN+sLZUSwW9G6pe9mxvAKMqksCCE0A6xaQNFg
	 dKLeTKgthPkPyHl/ihmTxut0IDY2CEMs/zQoJ3W2H7Gxg/EPobgtCg+bOBs1Rj70WKN7h
	 Y6rbxQubvqhe2w2XnKdogyHBjoTxOfeAodaKlA4en0yffbj/pZpp1OqfzvHmh8DcWBDpV
	 3NsashyBQiPYhgri5c3PAWU/FzQI3VA3tD7aki4wpdzjQf3vSgtKxzf/Z3LM8yDr0dYCa
	 mIqVEXZiUvtf3Gs0BGjoLCbIuBZx0F1Y9ak7tZZb6mPqi5XdIrA8LnW7OfRAWt3BNag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wAJoZwZc;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B791606A322
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B791606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wAJoZwZc
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c59fa9b695aso546148466b.0
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318493; x=1798923293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=;
        b=wAJoZwZciBK1hOleZoCtX4cXJY+3rPjiVTO/lV4x3Gq2yTX5gQoSPagReWytEZO4z1
         msz96/qqnrJrOF22qwJxeqcMDztw6IcWzE8oTVz7zdoHyn8P0KpQZiPDpoacPG1RpU21
         a0gQIt3S6+lwGXmQh/dBqbmcVLgwoQd0sSJkCRUzb8l4/FR6Oic6SQ2aMygyut4vhJmf
         F4q4kqDxEhuj91HAsiBF5oJzoLAw79Uk3XukHoMIloSQlpAqAmxZxYjq4bfsTDs+qCSp
         c3jysp8arVPDcTFnDo11ZqokNktf6AOS0mNm2oAnHPFlNN/qNoAI84Iv+Xn/N1OwV0qo
         V00g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318493; x=1798923293;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYX64NwdIonJ4cYttKvtyKMk/GkcXLgtCYZWWLZaHAg=;
        b=eKtRTzW2IMqWXnBdpaVwlnlMBGrH/utXzp85fdYGuuty/ayKUltelGWWByr4uy2d+T
         VCcqSrCes3RBxYUsYQROgK8NOf29XKIgYLMXAPxGij2ADMY7/BYGVZ63tCGWpPq7D0nt
         WR0fbW/ud7W0wwg3/8tzOsruqh20PYW6tpMKLirTVPGTyLxQtcDoEY7dSJpJc+BVvGXx
         lfEQ2VxuldelIcPPZCEqdEmta5r5Ecbu/NMHfaJKUks44DKmcx+iVbBSaG3JnIugYGpG
         AWnIsauCphqymU8obMeySfndKHGJM3TGsWu9An7GlHfLV1T/7UWYl8K/IiwQwepaGg5d
         PQkg==
X-Forwarded-Encrypted: i=1; AL+hErHgvB9xAapFdY6YuXX/DX+YwR7CJ75oc/nnpqrY+JbwzU2Aw/9wdeN3XKYfgQNRtA37TBj/OGgy8Ic9wfSQjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBmsfw4hwStDcAm7qjfEbFGziPRjvErNGJcv+qwzOYc8+ei0ua
	ZHFhifDE4TDDIsZKc4BL3oIB/sXa18uY0u+NbRRseD2lazZPzBexx0K9MzYeFZJOoA==
X-Gm-Gg: AZFdTZd+f1REC0MvGb1p8hTMNV255X36icxizQysTbRV6oEMDCATR87gQviapUoCrwm
	jYxv/LkpwGaPnXyJm7HAfYu7B8/3kF8L0GM/eHcVTUZUbUU0u0/egVkFE8M6uwTppdoxchdutZv
	OZZtwktI8fFkldwYr+LZcL84JTx5ykiOzwZh5CNU1xv1kimnHq9xS1SFvxzmPLUXo/uMBVGb4W3
	fJYFXC7UqR9oB0GyN3pfbbxuYlP1E1QVWIsC4eqARZUAOtcSOf1c6rIyaG9TED5artvqdVZ5Gfh
	PCL3ZtDg0PqwRFKF2Q0NfgQZ+GlIO9U7tCbHJ3gQvbDRRZKK+LNbsP23xDAwiNdtmzQhlVJHmmp
	ozvs+6gZtnYxO6uXKwFISpkayiH80Ig4A7lpIMNavrhCDfZ7OFeUi6wcar2eI78f/MCvcehl22x
	aZ0kgUJqi1RsDA+EEJMEoB8tn6iOlVW4vDWPbPvhWV8g1Cy3llA/iAG/hAsY12GS91MVI8QhUm+
	8huNARo7NRMTFhLQ5ZqyIQXMuqXiyWA8h37BGk5+eRrHib4XWw9TzeKzsUIYWqoJWj3vE6aTf64
	cg6d4pDig4/MCb/LVUQ064pBxdT7Jds5RnMBmDmZmIJR71Y0Qz6QFkCu95KueRtwx6jVNBh6aiA
	nWcr48JYB2en4opTnOI+UqEtkxGyi1UB1oxAhiuLDu+ILqgaWI6roqab0xOUMqrG5vpI/qS1/OW
	owQ42ZtfD3UTH9UmEMxkUrxgqKYwH1tfh1zZd5AeRrLMWid89tq21YoYDEXPSePIq0tDNe1nvif
	jwIg4jYO+WFS2euBb+hKIXFr3IvDkg7EWDDY+v1/Gyl5kmticdJzrSDMg3fWm7/CPJgH9fw+Z2D
	afFZ4rISNr73UdesqBL9fwmZM/SRuCzDLX//O4AT6Pc4f2hJqQ3x3NzP00YoCEw4TOIVrLfAHww
	=
X-Received: by 2002:a17:907:3e9d:b0:c52:1b7a:5e57 with SMTP id a640c23a62f3a-c59ea5d8257mr996216466b.4.1798318492800;
        Sat, 26 Dec 2026 12:54:52 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm644434266b.7.2026.12.26.12.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:54:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: baochen.qiang@oss.qualcomm.com, ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] wifi: ath11k: guard copy engine access against a cleared srng
In-Reply-To: <20260805192129.61113-1-julius@bairaktaris.de>
References: <20260805192129.61113-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:54:51 +0100
Message-ID: <20261224-14-1140997-julius@bairaktaris.de>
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

On Wed, 05 Aug 2026 21:21:28 +0200, Julius Bairaktaris wrote:
> ath11k_core_reconfigure_on_crash() zeroes the ring list with [...]

I withdraw this patch. Baochen is right that the copy engine code should
not check the fields of a HAL ring.

Julius
