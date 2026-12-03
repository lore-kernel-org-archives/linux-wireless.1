Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331422;
	b=2IOhhrQW9966d8hounnR4ThMR8xsI+yS821dt0WQdUYX5qc5PRlBoazl0lAgIai29TjR
	 mSuidIr6dYA4GwZpvyNjcJQqjXon6gU861eUnEMenkJKwLVDM1hZmGpjL2zTIHiHHVeE5
	 fJ6v9I1ZvIFS5VSzYzFAP6apBNhA3J28vhK60LSBNCRkOEZSesP9qeJX283wd5qJhYsVb
	 se33VGZTZPkN1/dFJDQPFP5Mq5pShi8DMs9AAop08gj9JsDTTxq1eqn/E9xthJ4speNZH
	 kniGymNYihzpM0pbI0C8UcQIsE1bdjk8gpm53mMRdOxebWx31MVqgW1safPV1oPDtCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6HA72sDYdQ3MPIJcestVzm09aozjYx1mHwhp/3CIn1M=;
	b=OphoFt/Qmt38ZfzeXStPRYmFMWwoQ5JV/68grLzQHvxC6WPekCF5aoh2nZsSXFlL4iua
	 naClQIiBEsPTBXhyxGKYXhqcCPETf7I3neSdNvdbLrchl4gMyPlfaMl5+e8/ZU+YCoo/r
	 VKo/Gs1JM/94zBYbEmXwtzop8isZVVLgIcYB1n1UDdSUpBZ0w8z0Mi6px6zo078aKlNE8
	 IhLJXe2b/ERec+qxgovT5qY31W2mkSv91cSq5UJhXXhfvp46mRK6rVWCeiZhFhtuWVVXK
	 vxnM2S3Ak4X0O+7gFmewF6mpgRk/z93mUc7edvsMAZYyFVjjWbi67CoKu2E3uxPPRZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vniBMknB;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F938606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F938606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vniBMknB
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso2396395e9.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 12:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796331420; x=1796936220; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6HA72sDYdQ3MPIJcestVzm09aozjYx1mHwhp/3CIn1M=;
        b=vniBMknBukw1mf0O+1KV5nkmO9uIDXKRP4LJZCfL+S3QqHQ//PLCtmff9z3YAAfZab
         YjMsHpKwvdN3K8RJF6T5xAXYA45hgJauySphP3o6/TnIP2azHGB4Ge3Wk5njwy58Dnf1
         2tea+znuraSGrEBsvk/AdFOJXRvFjMJ/5SzrfQ5/xAbrLChUr/G7s5Sf3NDyfn7OkloO
         4bL7QfCCngLPbf7G0acvsIwtQe+vgaj/JJU6TVwqwBypUWV3HE06cr7QEXZJcwI3i0i6
         hg+LOKz2VON/RCljm3cIW75sAq8mgTAJtlTgadKZPzfXp49wU4Z0k9RYfa0fa8FV+eFB
         lNrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331420; x=1796936220;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6HA72sDYdQ3MPIJcestVzm09aozjYx1mHwhp/3CIn1M=;
        b=sOwLMmwLJHQszYKDS8jca+bs4aqI/hGkfWWN3E5HJ8yVAwXiJvBIWoY41rg0lCkbv+
         hFElxR89uo8zWJkAUjJQXdS9jhNIp+GWWfqynY14eaDD+Pe+4XHnRBb/7vTHVY0iXHul
         VNW33WyM2TxPchhh0g8Uyn9zS0h33XCW7cg6p/9i19BrZVzRIcl3avxHNXdo5WfIPtla
         8+DBZ30SJ/dZnQa6xZTyCpTB/yO7W2wNkTbfgnFvxKJnQtToB+TMrZ7Jhb+cXrdhemy/
         04ogoSNM2/yQ6mDY/9fK/zo/34BwqGlytmHzsL+/6gaAhoEK9RFc4WMmkCz48i2HMQ4H
         LrrA==
X-Forwarded-Encrypted: i=1; AL+hErFBjcvWn+Os5kUJaO8PDdw4NEfKYQRPbCtHZussRkEDtksmPMUza+NAN4QWlxXff6oT1Gt+PA5QG+OcBu8mJQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9v2rGo3d2Oc1TyfbLpiNnAWXSxJ4Qhk546ZzRBS/gpIJeb7b81
	/einzVBuRQ6gBjdLildPyunri0Y/Dw7lyge/0WvAVQE1YjnJ0hGbjkEg
X-Gm-Gg: AZFdTZd+oChggUbq32yTUc0aboX58TvUa831cdO+3KTz07tubAOheiQVlEsVbpiECb0
	nbg+Ss2kQ+gl8S8YaPUx2fyn6Ou7vp8pUNWnLGyIZR18A+kcHeLlJgDfrV3KNdRwH+qFKbLHhRg
	buPVxgLE6SrtewoWbcT1JNORnvTGq2MU6D9Rsfy4Xh6qhNPHRKVu4IOwj2eRZ3uHGqKypgPojie
	tQDXMGSo1bHqoyFuxukbAyU1mhpT8FaK0PIFJfWvv/Kn9yCtCBQdJGMMn8PHncGi2ldKheRC8mO
	NniUBwZPVVNXWxmJ7SWl8jA6sMjdtZ3u+WSQU9MZkXb2zo5xSntdpB+PP8f6CJv8/+Cz/VdIoqY
	qAHf867Ye5I2WKrlGEvFVmdtl49XB+Y+vUWUNwEkC27Sm6KCHiR9fgI05U4GxEPeuj5Oo4v7rd+
	gziTHjYpgXBgzqxlBVmnSDo/eG5l4esd22tUsHUbxA0teF0JBxnBA2ha3iNJqiMnmTCKb7Z/qzu
	HcSM3BXM332FeH7ubyVWs8iSxeJn6qMPotOVm0uDWEc91Qz87njHc0nS7w84P1vcUgGEh0ouPA/
	wTtk+XGRMPqhV0r9v/kM/SiABrspPg==
X-Received: by 2002:a05:600c:a087:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bb887fe7bdmr900211585e9.6.1796331420461;
        Thu, 03 Dec 2026 12:57:00 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm2948445e9.15.2026.12.03.12.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:56:59 -0800 (PST)
Date: Thu, 3 Dec 2026 23:02:05 +0200
From: Catalin Iacob <iacobcatalin@gmail.com>
To: "Berg, Benjamin" <benjamin.berg@intel.com>
Cc: "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "pkshih@realtek.com" <pkshih@realtek.com>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <axHSkgKqLqbhSANJ@toolbx>
Mail-Followup-To: "Berg, Benjamin" <benjamin.berg@intel.com>, 
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "pkshih@realtek.com" <pkshih@realtek.com>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>

On Thu, Dec 03, 2026 at 05:04:58PM +0000, Berg, Benjamin wrote:
> So, the field is documented as
> 
>  * @freq: frequency the radio was tuned to when receiving this frame, in MHz
>  *	This field must be set for management frames, but isn't strictly needed
>  *	for data (other) frames - for those it only affects radiotap reporting.
> 
> and I always thought that this was supposed to be the control frequency
> rather than the channel center frequency.
> 
> Would it be possible to change the reporting on the driver side to so
> that everyone agrees on the same definition?

I looked through the rtw code, it doesn't seem trivial to me because
part of it comes from hardware, e.g. phy_ppdu->chan_index in
rtw8922a_fill_freq_with_ppdu and similar code for other Realtek models
and I don't know how "normalized" what the hardware reports is. I expect
Ping-Ke Shih will answer around feasibility of doing this for Realtek.

I did not check other drivers, there could be more having similar
issues.

These reasons are why I judged my patch to be better than auditing and
changing the drivers but given my lack of expertise it's more a guess
than something I stand by. Happy with any solution you pick, just please
fix this before 7.4 final, it's a big regression for the drivers
affected.
