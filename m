Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737153;
	b=QBLJ8iBBQW62AH2MNf1WgMyXId67K3eJDOjDrfeOEOkppEHADUSa1OD9ZnxWrHYofRyy
	 kkZ6QlxMBfdGQaLHaqEUfMM3q1X/6bP5ZyIu6sxvhKqRoTgwJ49YNHPs9leDva+uCUwY3
	 4erpso0OYPFtJCTCQ12j6a1Hakmlm8KDSskpWbdRdVNVQ2o5RlrovDn4Zi8AwshBtzOld
	 YQATy4S9+sKCoNnfiVs2tNTkhNPmgvaOJ6o9NbHKLbDMEZJbkQFroWnmVi1o/jH+TGHCJ
	 PvZEjNlVxf9XPBKY8JXZRGPF+CPEY+i0x6T4vb755XGMlVSAIkCbCr6Wi+dsCcYhBUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=;
	b=FJCTHk8XPbbsAsa4XLfSWnsz6kXQqBNPo4UjDSmH8+Mxb4x6SFeANhlpA4msPpZJZINa
	 QvFMYxZoYgRzp3ksSQsg0oCAV/3ehPw3HPUyV4eSp97BKZz9oOsRfmXw2Y8ZyR7WUhruO
	 ahumeI2vZPi4lMpgJ547PhmFdwBrF1CfnNm2yOx70ctEpUECrs/SYkIWhDfpXnuVdoFKs
	 gLeTD9eVNCwrqEQ3/sao4IQBzRTnm1AXWr+VY5NBEQz+BZ3Wuzf3eSKulWUNRABpgzXMX
	 HAZYpMR0RRx+/D29U8/6U40CnVsqxa0bfVStlvsazGLema4Xdj4Ho/kGUpHsn1CODRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=freebox.fr;
	spf=pass smtp.mailfrom=freebox.fr;
	dkim=pass header.d=freebox-fr.20260707.gappssmtp.com header.i=@freebox-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TL4OOvqq;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2163F606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 17:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2163F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=freebox.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=freebox.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=freebox-fr.20260707.gappssmtp.com header.i=@freebox-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TL4OOvqq
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f15e363f36so4306792f8f.2
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=freebox-fr.20260707.gappssmtp.com; s=20260707; t=1798737150; x=1799341950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=;
        b=TL4OOvqqLs/pW0lnBHRwjjflvIqZQvDLx9kCVf+hlZhzi7lPD+NIof7r1zsOk1+aFt
         mGJulzJVLdp95RnhF7Lk26FxaVCb34E61MXLCGnK76r2XJAaXkAArjj2zU7mjej6W6Wd
         jHxf2TqtwDxjOH1az1z59ZPN2WsV9Ok/WDdWYzs/CqqK99rtfRFECmH9DJ9lwMWOI6m3
         wHIRHrWOC+zqI5xVGra9EuM3U2gh/GfFxyD/Qkru2jBxk6Qm8rkynr+AxosuT90eYoGS
         5EU8fRB/V25q3Ny31Q/p+BIApQenottZ9IFo4ZXPjDtSwttroCb42ZDdNBLcg/gtn7YN
         m0Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737150; x=1799341950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=;
        b=HtMEeI/xAT/lYNzonGlNc0NdHtGo4pJI2+kHvzNPEL2xzijvX9HtOmcJxwdLy0oFIi
         2YpVUFPLDeprLFHBILlHc6YYQl0KsFUQBl2LBkem3CkQetv4s+g0q6FginPJ/ZDhSfKY
         IZm9gxMpMXZg9yEKszrpFg3SHnd+7SlgGzYGiozIUok6O/7ZpvCbgFj1aMj8cXzQ+iJI
         Jqjl+V1y+a2Y8cgjl4QdeMoDPO9CSjbJCGBxniR/ZOiv1neB5DXq3f+q1fhnz4bnMoio
         c+PLR3wiQwbjTJL6mQ/dQn4JTZLgtOyJJu7Ow4igtsshiYtHUzg2JYHwGyjJegnzl6qQ
         yETA==
X-Gm-Message-State: AB4q+uH4E9BczeM/4BIGRzedKWEmpt5liPBHXDA9zrT4mwE+thPPiFUf
	e7BKU/WCgK4foXoctKIaTICjnLYPOZD76SCwX6EjBQmdO3BzKZ8V6r6yJKJjPyWkUlg=
X-Gm-Gg: AZFdTZdyKsl/1TEA2PjnGTxRo+eMe4l8CA8/PpkBB/QbmPJwHSBLKpJ8zRMIcu3cAO0
	2/hGrLmJ4WFp7JONwOiRsqE6lsqmbYq0VQ5YnZli5JP6H3HuqGS0SKP7/AmnVhd3UN7btuU/yaA
	Npn/Fl7VqkihWbzwGhCAIP/U+bmWeG5bdIuXnLzu9KcUWsYBzWDYIQateC/r4EIqDoXSzzp9TU8
	M69QGYBW9oD9GpwTWw0EUUoz9v+BRZcTDLzjCRXuTloMNU38XtNBAOgg5QuqzYEvAzz+6dS57+m
	RUx3Fs63O6EtmcvxNDD/0zJNufoBWseL2BakZwaqGK0he50x4/w7ol5ExkT8U06QsaVaxdZ00HD
	GDrlbIKJO2NELSltTpvlKIVtBg4rp8TYntaPJrRRHP1r5TlMIFBQ6N5wFiXTUE9R4hvD+PPd6Ij
	Lgjly7zw/2moR/XHrlR0Pxba3iDoZaAKxVEeOdqL6sr9tS2afhX5OI/Xe121fXESQ48pKU0iFzq
	ToQqkF4pSwzY+8V6amaGIvcuIpPHcPmLhJydKHtcnNYmpUQ9J+P4rzYUjUjNi2e68R2EoNmj38D
	DfTkcytQgmJMKafYoRy0xo1RN0HtQZKoYRjlbNBCJD2y5jcQy/SIC5/qaQ2kFjs2sCPJNUdLnzz
	s7j3MvBY=
X-Received: by 2002:a05:6000:420c:b0:4ef:a59f:69b with SMTP id ffacd0b85a97d-4f00e0e0c51mr44741326f8f.45.1798737150453;
        Thu, 31 Dec 2026 09:12:30 -0800 (PST)
Received: from [192.168.108.113] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm76236756f8f.50.2026.12.31.09.12.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:12:30 -0800 (PST)
Message-ID: <32d4e4ab-5d66-43a3-bae8-95d7e0f09538@freebox.fr>
Date: Thu, 31 Dec 2026 18:12:29 +0100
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
Subject: Re: [PATCH wireless-next] wifi: mac80211: restart the RX BA session
 on a repeated ADDBA request
To: Johannes Berg <johannes@sipsolutions.net>,
 Florian Maurer <fmaurer@disroot.org>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 ath11k@lists.infradead.org, ath12k@lists.infradead.org,
 Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Remi Pommarel <repk@triplefau.lt>,
 Manish Dharanenthiran <manish.dharanenthiran@oss.qualcomm.com>,
 Hari Naraayana Desikan Kannan <hnaraaya@qti.qualcomm.com>,
 Andreas Ufert <ath11k@domov.de>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Ilan Peer <ilan.peer@intel.com>
References: <20261231115241.1862098-1-fmaurer@disroot.org>
 <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
Content-Language: en-US
From: Pablo MARTIN-GOMEZ <pmartin-gomez@freebox.fr>
In-Reply-To: <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 31/12/2026 13:24, Johannes Berg wrote:
> On Thu, 2026-12-31 at 11:52 +0000, Florian Maurer wrote:
>> We therefore always stop the
>> session and start a new one, as for a different token.
> 
> I don't see how this is acceptable to the spec.
> 
> pw-bot: rejected
I agree that this statement per se is not compliant regarding the spec.
But I'm not sure we agree on the why.

The issue I have with the statement is that it's only compliant in case
of success. In case of failure, an ADDBA request must be a no-op so the
previous session must be kept in place; so if you fail to start a new
session but you already stopped the old one and end up with no session
at all, you are not compliant. So the way to do it would be create
successfully the new session, have a infallible switch operation from
the old session to the new one, and then stop the old one.
Unfortunately, you will not achieve that by simply removing some lines
of code.

Pablo MG

