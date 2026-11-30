Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037294;
	b=HCegXgjZ9rza0CUeEF1rWBMIEGWGJFxMnblLZlxS2hZJ/fBaxHvPkr23YdF96XQCHVTk
	 Lm6pAQc88rcP1uX34GgR3dZOwBF/BPlF9UX2W6A+nLwcLCThqQ1Ebxmdvz2wuOjKXScGP
	 qxG6Vt1zR7RuF9iyFCSacHCEOTOiCR140wE2ilIBCetQhI5CpnG2+/zwoN4/cU2qpqqNP
	 wx0GOMg9w9/PQuN0FZCjC1IR3vWRb1u1u26U6bjHjmekAb9IXW2rNcKNe/BJQ9hTzYLSC
	 4Z1BLNIupo4l3+6uOPzNffHJbbMUiJuEhptviTELcQQmqdvabOVI209bQhYIW6GxXrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pw/KEusDQHRcjISVMh/TZkNz6Id6S74I4fVZhO/jTPU=;
	b=ToafPbtZKp+7TgL3x83sqsJ6pQ/0zd+Hh2V5oPjY2nD45rkyfDkCVrd8yPnG4018kEij
	 d+jDl5vVMD+g7AiP3o7oye4GaYCffESszhEv73Nc7iMIP36mYzT4OOUYGSFueuvItsS+G
	 jPIYEOuozuUhnWwqlffeMIsPBtysHL1JWucOi4k9UxALNo+BnL6MVS0HYcJC4aZlxHLut
	 SO0hZRfIdJxohaTa6xgj5BCzPYIVJ6x4aLfBvxleWgvI4OFAPwJu51C/QK2Xlw9I54T3a
	 VnSOMFIXeRcWKPZCw287aw88PaomfuSpnAiCVOC0QzIgkqCC6fZUwltBaF70+TUx24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zyuYbWd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFAB606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 11:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFAB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zyuYbWd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so68975305e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 03:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037293; x=1796642093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pw/KEusDQHRcjISVMh/TZkNz6Id6S74I4fVZhO/jTPU=;
        b=0zyuYbWdD88d55HlZI1ROHE2FrbxSzTq0E0mjTAbpR7RDtrS/xxkA/IUW4imek6fG4
         HMfUuKGm+QwIryoddnaTIEnrEOMNvvoPZgyFUWL8hZFaY2SMXcRx0q+2g1zGK9wI2ilo
         6vCRSS/aIe0o/MjuLlF54SrMMUchf9vDV9yWVnX6Ei71ZYkPjH98ikJzX2rubRU0q6sB
         1OiZVdQcXg2uGr+Ce0wBZPR08ZAjn7ESXmhajMZVkPmF39e7UMDmbxx95uVV3zsbxc9Q
         7fZZvLqgI5roBlZQSaqiLETOvjyHev9sZZdOthPUSfbhxF/915Ed912ySI5mRApw1fWU
         tWoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037293; x=1796642093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pw/KEusDQHRcjISVMh/TZkNz6Id6S74I4fVZhO/jTPU=;
        b=CD4curpqgi/mpDMyDE4zYTzbr7ytGzYiI+P9aob3lm2cHqtNW4OONsVXPBsvb/zr5m
         YnSExWGn72scHAgRk40nmRjeQt5ZIJUaBqZx6kJvS2dLx2d0B1TLLtcmv3csSv5/0v0n
         vShh2GzYXY+Ejt2Kz9TwqnRWqwLei0fOltT55tDBL0KMKSMpQqUtCwcDXbQHDXzUfuQg
         6gSkG5AgRy5EiKErnxpeAuXsizJrD3tja0ZHwbyRxqr93h5R/64QFk7g071WfZwH1rjG
         f8v3I0hcncAD+4Iqz0qDCVCnAcu6OXdrOakyBt4hlAG2xim5ClKUEkr5w9yZdwFhbFP1
         pWHQ==
X-Forwarded-Encrypted: i=1; AL+hErHyW3kw7mmcdYCnTbTjUf9V08OW9TTVxixlC+LYCNHKaHUD13FRR1jtbLwUy85w2+44ZgF01S8mGH1bguJP5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/8/rZi1uk+a1F9ap81aCuFZc/dXz3EBkawqJWRbZhT5/QL9Y0E
	zWk5YouizaRH2+aMYTdwv/DbhaVzkv9zf5KpJy8GShzSP5RE1spYh/Ge
X-Gm-Gg: AZFdTZeBr/i/ghnIwKdBbfD3qJwUdI/z9iGCcRLs289lmhDluGxNug3WXP9sf6HIGLy
	IKw34X0a3b6rM9iOdZ4bsFLaMRZB9QDzvweSxIs/4fjDZXugjJThM0Vt0yQ69vLVmC1+/jbWQDP
	NcYpDN8CmzOc9/S07x1aSjafcGzvcCtFWjWbeUEX2IgEOtd0zXSo7WTKAMONwimkSTF6heMOKcJ
	mbYjPX+oVPeQFB0yFik54nFHgblJwJQN7OosxuTncjoDySMo7tIpi7GVuDwlVT7h1bDNP66fYSo
	+T6yiKHugabYrT3Bue6erYvN36tksQFopk1p8roy8bY821FEoUl2WrnvI7ysUOo5l/p6ZwOWaGU
	EYKrpHZJ3hQFceOSJfOnY/9nCft4uq3sQbhcz6ORFypQqcmQJZGp01PnsKNiRUiMx1UFC+vrLkK
	HyoSSJ9V3eutODZJlc3HnflcQ1zFs6qET4gvPzmolKL9LJ7PTLcKiU7wctSw834VDyI+TDYIFkL
	Rlj8RpzSXbCcfSxXs/2SL/sXLhLl7a8zIhomPo7Mwgk89L/58ay7JYs6itLV1RhzdzXrHXqRx14
	9rGidvUlL3Sj+0rNm56Q//Q5tgS6Gv/9ymjjApCF03dWfxRff9eQfuHK
X-Received: by 2002:a05:600c:3491:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bb8880014dmr692050145e9.10.1796037292703;
        Mon, 30 Nov 2026 03:14:52 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm846924015e9.1.2026.11.30.03.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:14:52 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v15 2/3] wifi: rtw88: support channel switch in AP mode
Date: Mon, 30 Nov 2026 12:14:51 +0100
Message-ID: <20261130111451.1520435-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261128120816.36110-1-luka.gejak@linux.dev>
References: 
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

Hi Luka,

> Where should we run the AP calibration after the retune?

In rtw_ops_config(), after rtw_set_channel(), while the switch is
active. v16 adds a chip op for it that runs the IQK only, on the chips
whose firmware runs the IQK: RTL8822B, RTL8821C and RTL8822C. On an
RTL8822BU and an RTL8821CU the IQK results after a switch were still
those of the old channel.

The full calibration is too slow for a switch on the RTL8822C: with
GAPK and DPK it took about 190 ms on an RTL8822CE and up to 1.7 s on
an RTL8822CU, and the AP sent no beacon meanwhile. The IQK alone took
a median of 20 to 28 ms on all four and did not lengthen the switch.
The DPK of the RTL8822C stays that of the old channel, as on rtw89,
and its tracking goes on.

> Could pre_channel_switch() reject the request while the station still
> needs the old channel?

Yes, v16 will reject the switch with -EBUSY while a second interface
is up, before anything is announced.

Mehmet
