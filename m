Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220328;
	b=YdOAyJWAu+RcvnWPXoOvw4I1krwRVxzZ5ux1rD3FE2UV7I+HsA+v6H3Zm8Hn/bglXMtd
	 pfPQUaRpVlicsyu0j2lLO2JQS5yy8ZK1eTkcaKSQb+kH08dt3AEcr0/lUMsFkv9tOZn5Y
	 R7q95E0h9LuGb9meTxbMXSnBNs7m5r/UrdJu+zIGH7FuM4HyOgUf+RpChyv/SStHUkEey
	 zngpa+XQ3Bri1RG9L/aB3RDazmfVyAtKr4nUmaBQLSFZCa07Xu7KNVxB/R0+Ck155uEAg
	 zGaM/LDdGBGTlm1NEWdlHhG9K6i8LHEzlwBWPhzAyAOqU0O1nqtvwS+tUIuA1hDAjig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
	b=HtkB6bGVNAgfo688QqHAx5931Vc+lsDTAUM1ng0FqNweve5ymvpQ5PNK8WWI0PJ4irsT
	 psGE/TnTVGKKRBc6/RwRpnpoxRK5PTYYRR4uVEx/K1gGHUePUI87HTiOA8KnrW417vGre
	 ELQyOmn7NH8akhlT49pu/CPEO7mHlGrxVzFnUlVKWZvzvTKoG93Zk+F8ZC94zn36bP7ji
	 NqHQqcIB96KRa7fJwPUcjvTD64pQJR3gPGlfIEQMCunjNrl8rQEMgYybB51hTv+Xg6ZqJ
	 kwAcA3h3vaGMYyB0vE5twmXEojIUNuxdjq2nFHy+5b7J3zXP+4SB2IgmB/aPO6ucMXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkW1UPKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6814D606A336
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6814D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkW1UPKK
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so6521927b3a.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:05:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796220327; cv=none;
        d=google.com; s=arc-20260327;
        b=pQwbV8sbKWG4DRHyDIne/SWIIjiXX1PHfvOWYYSIvvMjQDZTKcZo3G4Z95EyEORsN1
         0OLv5RY9ZmP/Gyd8iMgD6oXsdETWslPf+iZ3s47i2e/pkk5MPJa/N6Zwst1lyqySEKSt
         3uWS9Bp0jqTmwRpK+KdnwVrMSVVwgmCw7Y7C1znNa5B1OYGRVKLZ40ExemHWWePsjpiy
         8sJPkH7fWo+l9ZeHtT5iqoIOvVE7yKBjihermygRBiptzNg/q7QStWssE6fD/xV2kDbb
         dtLHResHunTGw8S/TdMI9ujBYJbvR66LvuAeoENX6tW1UUlosi9hu+pJK2kpO4gvUzrO
         G/cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        fh=ZKkrvmiYVSLFVAghT7NUZwvy2QT6uPh56abVMXtPc60=;
        b=DkZqVPDkLRTfS1BV8B0/ATYJhMwFqNyMhiVpj5YQDmJQVeRTijc7pp2ywT8Nyfap7k
         sr/Y2eF7KHaKnACJCaE7VOw0nOz3ZYsDFdY6nqr/ELJxmgJNjBzMMroZi9J/TQNaqX5C
         JiEJL8Y+YeZkFGcdC1DZQTbBhI1/VaBSTOe5WWlDZAKcz1bzvKJZW2lwWrOsfj/hAqdF
         duixyNVmcBzQvTU+qw6A3EFcYx6CbF/bhZTgWGLzRanQ+sgfD1K5wKnBGMvw+NB0jwfP
         EFDAPXx6etgB6KdyDvvL8/KSLrgx1ZooN/9xJinDL2CvqsNwKnCcVXNsQxHPOII+31yM
         h5/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220327; x=1796825127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        b=ZkW1UPKKgjvs6VgQjv9ZPbtJneCjohq2/0WV0VVkAd9aAfYEco77VlkGC4EYe6na5b
         T9CDrkpCKGV9hUTBIg1f5/k4uuEgEDqgfWDflc1IDCRiVWZt6Hf1BkMUhcaxSX8vMz5m
         Ymg5jaoE0Ct2Ztk7X3Fmb1g04wjfQCdtZeGb0lG2lGdv63RSmIdrsRPIw4P3+tO7XBXk
         B6R3sHFVP4pUGfS7IiXJMuPYoDVSLhxdRPyxojmusqmCZz86pI4jcmPrp8fJBNQfKg32
         sAgPipD3HNgnXigjhuTMRDjedf8A4KdRalARZgf9hg3I1iLDpMLD/pfmyPSumRyhk96k
         DtMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220327; x=1796825127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        b=hYewIY2a+q/Cz3arcnoSCE981w30G70btu8PFU8qJp88M1U5nIgIvrPbEqnmqb7SNF
         Wb2C8jX5RCoK+kGRz22ZomcpyPv7YQ5wde5PaPrGO/vqUvn3YPDKfUZgp8WTkiylNZeG
         Nv+fpM0fI07e7zoskEwu+sWlb82qEfiPGg5X9+8+ofluqdm6le4aId2IBMvaVfypZlit
         CAzAw2dh/k6MyXfc6biI7YCrVuOJhUaE6gnXWSb1ngepYDLYwqZmXb1K5vyyPkrY0vMd
         PsHRX5kDx+RYGWRcJMeCrM7eMnemwnH9ZNeZEuboMkPgQYBmgC+o1XaYeVsGwhF6VimP
         amow==
X-Gm-Message-State: APuU4Z9vRd2e1gfaJOqm5z1poT8p2bGvh1EPru3RrOdxfaGrDbdCGCw+
	US7+FpEkXE+L6whrCVFDwqlIuYo9SoUaGVmSKzu1C1jzopmSIxB/n89QhkIO+L862VLXPH3TwNu
	XEBvlrpVC5rMnR7yOAwRHka8MO8k0JSo=
X-Gm-Gg: AZFdTZcESiMm5gA2HJ31lMkOmwaTleTwHV22dz/KV1s3oKWN8VKlTr5aEZrhxuTU3cv
	FWQKumAcvdVJmqAarek0tjUsfJ4pmgUhClZK7A015F3qE8rOCaH0O3kg4H65KuNbQmsTBKNsUr2
	ihPPj5+Ho8sON6vQNiB2p5r477RGTbmwiLkErw1hbo9ZmOk3yehzs89gZPxZ7DiOgffH90/7rJW
	SjZy19FNnOeUOOsPYdzcPccQBwK/gGw473yp/AuXGmxH/nHNDXboRtESL4JbB4JGQ91x1YSBSXg
	tVETtLBY/EBZLvTUUx3nHRPhAj9TJ0TalSEGcV5gYJ3eUZB8pIgrUPJMOuO5qzPKDt1N6G5eOLr
	0DbG9OZrqzHHKLua414CaHTNoOw4BSo4ahdhiPyz4NMV/cAuRKhcDHUFBPiBznWLW7ugHO2i0gT
	QdSyREAZ+ivR/XiHeO3TZlM3WR3ZBbCke/Nw==
X-Received: by 2002:a05:6300:8941:b0:3e1:1e99:9463 with SMTP id
 adf61e73a8af0-4014d4663c7mr42479994637.38.1796220327461; Wed, 02 Dec 2026
 06:05:27 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103431.3727508-1-arthur@aheymans.xyz> <20261202123225.45487-1-pmazzini@gmail.com>
 <20261202132255.1-reply-pablo@aheymans.xyz>
In-Reply-To: <20261202132255.1-reply-pablo@aheymans.xyz>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Wed, 2 Dec 2026 14:04:23 +0000
X-Gm-Features: Aa3M54qFqxBqsk6Qs20UXDdjqZEqEP-YoU6c47ZiPat-teRB57OD8D87mYCpl_Q
Message-ID: <CAAxh=jtF26vsZhS5j6N0usP8G-M=34_1qs7-00KKT-0jNjxMRg@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:22 PM Arthur Heymans <arthur@aheymans.xyz> wrote:
> As far as I know the vendor firmware isn't redistributable (at least
> it's not in linux-firmware), and I'm not sure what the linux-wireless
> policy is on adding driver workarounds for it

Several upstream drivers support firmware that is not in linux-firmware.

These are not workarounds either. The vendor firmware supports a few
things differently from the cw1200 firmware, and my series describes
that per chip, with flags for the join and the channel switch, like
other drivers describe firmware capabilities.

Thanks,
Pablo

On Wed, Dec 2, 2026 at 1:23=E2=80=AFPM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> On Wed, Dec 02, 2026 at 12:32:25PM +0000, Pablo Mazzini wrote:
> > The vendor firmware is what existing XR819 boards ship. My series
> > "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
> > from Nov 2 runs it in station mode. Now that the open firmware has its
> > own file names, could cw1200 also support the vendor firmware?
>
> Hi Pablo,
>
> As far as I know the vendor firmware isn't redistributable (at least
> it's not in linux-firmware), and I'm not sure what the linux-wireless
> policy is on adding driver workarounds for it =E2=80=94 maybe the maintai=
ners
> can weigh in on that.
>
> For what it's worth, the open firmware detects the host WSM dialect
> from CONFIGURATION_REQ and works with both the upstream cw1200 and
> the XR819 vendor firmware WSM dialects, so once it's in
> linux-firmware it shouldn't need vendor-specific quirks in cw1200.
>
> With the separate *_open.bin filenames in v3, nothing here gets in
> the way of adding a fallback to the vendor firmware as a follow-up
> patch on top if the maintainers are fine with carrying those quirks.
>
> Thanks,
> Arthur
