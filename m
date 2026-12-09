Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815585;
	b=kRCxFtQd/kc9ZIuTfznOpA1J8JdxHO/LplAfG4yYt4v7xnROTzr/Pe7GxnKYdlGXhXFk
	 RY+xsxzanV98r1cDUAohw41jE/oWfmP66NgSeo8VoG1o3OttYINe2DOiY8YHjgW5Y43Rh
	 gZ3xYykjOBY8qurXak0Bssgd7E0X06exc5mydutCFinUDmy432NCnGfl0ifLT2UyYw+rr
	 omxJt9UjtxSk0g7EOnVOsUYdgv3FVB8QwaB5isoxzFvI2kFl+5kPxG9e5Iw3gFOLF2eG7
	 elMAh/II+WPc21KjyUzZMd1dhXULEXUlIUnIf1fpHhr/rJrfRKpwEmDW6U+k77Xj3cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
	b=0UFlPiF4/5DLuNncAyHrfZHvGfOKmvJC6gLyM0uW0Dn6+ur78G9jM8y8dPoKW/Jvgogm
	 l2p4ZjFTvfD2W3g70ahZV94xCpBc9KghczanTvOFmUF3HebrNqgpOW5BWM0DEGVF4o3Im
	 Ub5TFFDYcr4SN/GJ3gIUntAEfIPvR9S+bXRU8lZ3t30lLZx0dmFyoxdxVkogGhIIfuwCl
	 3lmqxiC02StqR7z7Lf7Gg1b6NCFx5Gvhu0/SymMKPhs52NFfW7FC8M7zSFdFiWuArfIGO
	 5c1qVvKmMZdZEyBgAiLieRRxIxycVAOQKsEqJTLfzlULK4WxBU34wyqXfJeGaBAwp5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=YRCjq12e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8DF606A32D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 11:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D8DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=YRCjq12e
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c521de65d01so116325366b.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 03:26:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815584; cv=none;
        d=google.com; s=arc-20260327;
        b=MaS5X1jgBETPnW8zaml6dtHvbxPUDwkhCtC77tw9glFyZGsjifNfNGVC2MicLsLBLq
         91L/tQ5/TMeI0PVwGKIGwJYdQaBO/T56P3MTMed3ucitfv9mvryYFNZBuE2/PKqklqdK
         FwmCaApDbCvn8RKNmd/bHw1K0GjsBmi+5FemgbpZcqlS5Jg+JErchPVXvOC4t7SwFvwe
         u22IzX9OqF5Mn6M3uShtcAQ4JJZ3h3pbvn0ttZuTqUOVC9+D3/mBy7jQcTheVcjpiYk6
         nA4sLJB+Q0FQgQpRmDIRDprz2Gbkn8FpORJ2hbatb+0A2sxaVWVMbYBhegQEsUWj5v+U
         BuKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        fh=tJmagyEV1EWEorTaDPFGokN8u5cH362c47fK4FIAlA8=;
        b=iVnTG0e8xC2TLWFPK8W1HLUq05pYSRXcoLzdgOPYhdxdu/DBC8TPIoZ1B53u4s2n6t
         RuEkeYtOFNdd6TKRAXtovfjk0yhoQklNVJ5pGw2jU9rrvnucpfsjy5xVDXGgXM8wg2U1
         r48KCtn9kzFhxx4cMD3t6nkWLZwFCEFGUuXc6Eawa/9sJeT0IoQ4KNoZW0Gdp8EeIVWL
         vMqtNFGZ9A/MCxndaRKohgDxcKubR1OznqDQNY/fwEWN6+ktmj59PAPOFiG/4yh30WIK
         yRMWKxNaXY4gV+ms4h09WX9WlO3rBCmdxTxFzGv5N/qiny1DfKwTPGKo9f2ECBefSSPG
         VcUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815584; x=1797420384; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        b=YRCjq12eNmChzVRJDOcHIBEB2px7A7zMwsD221hyBgYUG4YD2U7s0kblWnqX9yfkbG
         0cyk/pqBriLjaC1hC/F2xuyP92MP1IFdy/t7HQnqw0w8TO5KCHhu5RZHWNWTBEedYA6c
         FSAzgasEe73o2koLdHDLNm2DPaHVl1JCDfrjRzw9yVRbAsohn+TXsIBywtZBlfNbmMwg
         Ee/zH/mhb+TLuiKIe1aL9wxu9QzcvIZM/b5ndrUPcs6KE4aAwSwlcgYKJhSZDJggAqS0
         2WlPbjhAks1RhDACm5ZHK/B8t4MC32g2BHe9CIg9eSC1Q8iyV7oIwWkpQ4fKjoi0LqVe
         xSsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815584; x=1797420384;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        b=dJyePuBJLa0hCl0ql7ERkRh2nNmOYCAFJdgbMVqZPCc3O1oIzpZQdyNk/thifzg+ga
         v3XD69pBPTep9oxVghnLn0M+KAHYDDMl1FpQfkXXfxaSvWstvZx8w4MzyFsvKL5X5Ixi
         NJ5S2gb02ceJ73p2nr8misFofG6S1CGW5mE5vwQ+fUZMwJbPQhqDJgti4zRaCmV+sGug
         ZD+jKyc3JIBJiuttzn35PEu5UD4f4ZbvmV4BpsYHaTX21P/AsmssfD8Cw2dOy63V1ECv
         ID87lojZk0868r3DNNu47/6dWi3PcWbMhfSG4IifhANmySN4ljQPAAs+CuiCfm7raAb5
         hnsg==
X-Forwarded-Encrypted: i=1; AL+hErHAR9alvMdefA3eQO29Y5FYdNJuNqmC2EjqVUSeHiRq9wGDVxRr0rJqM4e1+RtqIlQeAckts+ry/+K42Oqx1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/3fSGCI/nhcYQm4V5e0xkVZ1DzDYcWBYRRanGOPJTY8kDIMHc
	J48MvS/lPXvDPM6MHok/ZCpv2jSRHhWVqSRp2pZ7muWxG45Xd9tLfZCNcc1wReQLNLRYmzSXO8Q
	jzrObBuAFslEpxDAbvz0BDq2Wq/6ysZdF88XXzMZx
X-Gm-Gg: AZFdTZfzc0K8lzOpb7hD3zwotHAlN8ngSaSY2v+al1nHsqHxGwzPmX8POseY8HNyt0u
	9CtAVG3OxEWL5au0hl6yapZ2JcwbWp7uYmXbj/Z5VqpUmnRdO/5VjCDp1eaJSQFdwzG103aWWLJ
	SzMs1EbNMGdllYfeY+q4VIE7zST80pkMPkmQstK7ynIMl23PpudPKOSv8rBHqR+Hf5uobKmMZa9
	4yDJJNFcxbtU2isCpN5NaUYBaw8NrOgVXKPC0ZMUJOpciBdylFrkSRo30ItyCIxTc4/mqslhBtl
	gRrEdKzbGPxY31ieT8YEjXB6X9tqWNcFH1MJg5DnqGYLwqWhC6K2gu+oUOBHr/sTGwCbSJNfiK2
	XNjJDUcePrIzp46m4e6Ux4SvwVWipDP72TB2v+pQ72h8tC/AUl2yedBfYCjx8PXEk2ibemVxJOD
	/tSco7Nm5SBFNcXSF0XsrgaJAjpIijKDhUOFN45xYTU5qpg7vePXrTRQ==
X-Received: by 2002:a17:906:1710:b0:c54:cfb7:892d with SMTP id
 a640c23a62f3a-c55965c3f85mr161029866b.32.1796815583698; Wed, 09 Dec 2026
 03:26:23 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com> <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com> <20261113205533.3021-1-_@tawheed.cc>
In-Reply-To: <20261113205533.3021-1-_@tawheed.cc>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:25:57 +0900
X-Gm-Features: Aa3M54qZ2M9z2-ipzq6hc3yz8rgEuyxaAWA1GMnTfuv5CqjSDDyiSS3N7DsGK4U
Message-ID: <CACB3TCLn+S9G77Vj03KzVw48rrFh77R5fTACaaZGhav+Y-zmDg@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
To: Tawheed Makhdoomi <_@tawheed.cc>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Jeff Johnson <jjohnson@kernel.org>, David Heidelberg <david@ixit.cz>, 
	Fabricio Akio <fabricioakio@gmail.com>, linux-wireless@vger.kernel.org, 
	ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tawheed,

On Fri, Nov 13, 2026 at 3:55 PM Tawheed Makhdoomi wrote:
> So on WLAN.HL.3.2.0.c8 the shared hw1.0 file works with mfp-support
> added. I have two of these machines and can test a proposed update of
> that file, and give a Tested-by for it, if that helps it along.

Thank you for the detailed data, and sorry for the late reply. Yes,
please.

Loic's condition for changing the shared file is a test with
WLAN.HL.2.0-01387, the wlanmdsp linux-firmware ships with it [1].
Your WLAN.HL.3.2.0.c8 result supports the change, but does not meet
that condition by itself.

Could you run the remaining steps of the test procedure [2] with the
shared file plus the bit: iperf3 up and down (-R) on the WPA3-SAE AP
with PMF, and on WPA2 (or your non-PMF node); about 10 reconnects to
the WPA3 AP, with the time each one takes; and a check of dmesg for
"firmware crashed". Please use this exact file, so that your
Tested-by covers the one I would send:

  cp firmware-5.bin firmware-5.mfp.bin
  ath10k-fwencoder --modify --timestamp=1539237028 \
      --features=wowlan,mgmt-tx-by-ref,non-bmi,mfp-support \
      firmware-5.mfp.bin

It changes the same byte as your edit (40 00 0c -> 40 10 0c) and
keeps the stock timestamp. md5sum: 7218bcced78fedb354472ea6c6510539.
If your edited file already has this md5sum, it is the same file, and
your earlier numbers count for it too; then only the remaining steps
are needed.

I'll send the update to the ath10k list with your Tested-by once there
is also an 01387 result, or once Jeff and Loic say that is enough.

[1] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
[2] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima
