Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313512;
	b=tN1mFgSQDMYcutenlMlO8VduVpLGzhF3pyNmV6pF79XSOmUj6QI9pgkL3aH7vyN1foIg
	 FrIQnkpIlLqeTdXphLTq+3Gye0DVSz5pQuP1gUyuCiM5rww17FAdqujezIw/Nx2EZcAoS
	 8W70qb6Y3vMjlibkl6RQH6g7GyHbO+ZfcKpG7w3iny+Rx1Ftrptivl0KxLufWM1WpERP9
	 rVvsnY+e99uZPWEVWxv1AtOx3wTAcuADwO8GubP0+qQq2uB5+uh11aZTihbUldcnmy068
	 vCgvj1MVV8t7TFkgBfsz5vF23WUHtXd2E0+PskFHf26kN2pZzsxzYK5xNHR8Ti/u77g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mALTFo4gUR+P62xOCcWWjIpixMmnxe/IFQYfUgQtigc=;
	b=Jdfjfp0BOGAWHnbHtQcGNiSj0rn4g4tOf8hT0h+PvvRKo5Tc6ahON9sK0IWNs+5mZl/D
	 E5GfoMHs527Ii3kHgpKL55ZMt0Ob7ORhDN1gAvT7Q7ygPWmJVuzVYSlF3VE0jolgtqrYZ
	 TeNWfWpKI7KUou//xiIOwLYwag4ra6Sg9ihyhhNJ0YyxkhjvB5uzvLCCtUmiI6pPqwiLr
	 ZmOG15xvXQDpA1dLTwCz3sNRCzmlCPWLt5vFGaCH3c9w/AL0jrRwbsoB5bQReviJFA+1a
	 LDkGYNa4C5+Uj8XICKDvK3pFjIleF7VlWB598Bg5iqQiXFc3wTlO/A/a/8CFS2EZVKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUeSgYS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC88606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 15:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUeSgYS3
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862bb0a189aso6345a34.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 07:58:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313511; cv=none;
        d=google.com; s=arc-20260327;
        b=NSFAemKMZh2DfC9i83QMi8HlWMbyDMJYq0qCe/XOCKjQODBt7bpYM9hPw8JEEY6//e
         hWHyJ5a22D7Q49XPrZh6u6uArqXS624VPzzm7C4PHg95nYbDWxnFPK9KnZEWZomUeif8
         l1r/47dvdu/zkF/FlIDPGF2ReL4ZNQdZUTG3CS6Gsyuhs7MmG9dRRo8/KiauXDb8xqgj
         kCuBPibiZhb1stWSlVQBWw4wbgV+9WreF1+awDYawcQ6YsQ8gKPLmRmNYCM3VAICttSU
         PhS34AJXryFssLSG3qAhETzq44w9w0kqcx8rnMovpXkY7e0rHVISKiLa4+/gkIA0IQsd
         q7lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mALTFo4gUR+P62xOCcWWjIpixMmnxe/IFQYfUgQtigc=;
        fh=g4qIvl6/31HtnerxyVK37f4FNVcorEF6JuBH5wiMpis=;
        b=OcLS6boVbeatc7XlsEsTQU8/RlpmTbnuN4iGdc7yJdAOXBCKR/ya2/8ZNjINBcKu0P
         XYY7sqjZ0NoPE4eflx2iUYRqGE//i4ThioOVP+QUwJKihOjJ963e1e7frqnF+mpT0sXY
         bw7nMk752YolhU5zBEYlD1bCTCS784UprCQd7gV/dJhWtW2fHrSs3wt+157jM1bKa4X1
         ryi3kv0F2SbDNOLHfKw6rMsySGHedetFpStqM/Vw5vHQDqbQrMxOA8bTm7o5y1XTzNCo
         /WdlQMtu8OZGS+AifIf1lM68UVpg1Ul1kLjZ4me2r3Ch2Lg2ap2n5/dLvxiiUXIDMKuH
         1TnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313511; x=1796918311; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mALTFo4gUR+P62xOCcWWjIpixMmnxe/IFQYfUgQtigc=;
        b=kUeSgYS30fcuZpwuYt4/452pxc/Y/W4f66Vv+j+i6Waa4c+Z3pYKoy2GtWNWldq+0L
         H8+VOpkTYSgvAMANhRFHF+StzWEJmS2ph6VClazA326+Tg8cuVW8z9o9fHFu7zF/w3Vn
         JeGW3EQEfvD35ZsaA0SdMHj+W8oAdOrXQey2Ib9Xm+8xzRS1MPDZkfkz7vmZNfbhoaul
         eLcL08bjUCZKOSoDwssZoQprjvoKs1GQ6E6fY4+5QN65YY/xCFOF/ZKqXGCXY7qn0QGM
         rmQ2uhN8b4uEgtO+LMEyRiO85ecC+L10h7Bv4946cFjPUgZxcNCMGgPG1v3sRxaxt3sa
         M5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313511; x=1796918311;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mALTFo4gUR+P62xOCcWWjIpixMmnxe/IFQYfUgQtigc=;
        b=GVlvnZT/j1k1ZkcChO6mzCD3OKeegarqMKyyKEOMCjyTET/ePvSEEQSecCMtGyJK+8
         TS6iVhruvFAgF/FViwyowZGbslkcVeoBL+dMO52YigNxmFOvPuLDJTsMraxhBp6AaftI
         +NDqhIgiVPJINRYEr2njMkIIrDcO+MFzB8ha7PYlB8zAJuVxN2svzms/LuPPYSs4J8bt
         melAp4VaYb6Y0L4JN+cjoaYMMma3rVTj6NA/bfXCis59hqlS8BIWOGJAEw75/LT0Afc2
         P9kCGqchM9nAPEAPADvjsyAvtKZvvx2D1IQm9/S1H3xS8aRolhVzXTgvmexFKz8sraBh
         qHeQ==
X-Gm-Message-State: APuU4Z9bi4tgO83DcWe/ZxN68QYZyBxmdOoEfgJ4mLgjt37o7f7b1lCF
	fmGhD3ysSGoyt6Qa/WMiKmCaDuKVGnwZpim+Q1E7UnGBC34Z0G/UukbHGzDplAzfkjpwlCLGPB0
	OG/ulQ3VUvAwPOVZcgvzXy2yRRklCe+U=
X-Gm-Gg: AZFdTZdu+vJzzY0V3bjZFbP/fGETURxalNGg5B5mEcIARlzCv5CXUOV2//N9OMOy3NK
	wxShAPBoVykM9fJDCXecwbPY3SdK0vJgm6fGVEExH+Q+8XYyoG4K+wdUNymYlPgOWT/J2WwtfIh
	E/arKN8tce5R9uAksfsoxnd0zkvqo8mfALIICYRynS46vEZ29/QUWKhBggMy6mAQDXfu9KO6Szt
	To0FmS31GHXj6mR6oWqM6eHzhipWceouQ/JsCWII7G5V6BJqlNbReHxVHX3DmzZdHeEr8szcAMi
	gfxTPBV2lD55F36U9JE5MBDq22H26UX2uqb6lhp0Ir1PK3JYhZwh1o6BxJLGYRPR054X6u6zsF9
	AgRMB8aK+vbbFR7NT6lR3iussR/3C9bYiQpMTPWQ94Ar3kjkFyVGNYleNGmDUljyfNDWfwJ6gAG
	vCGr8OxkvzPT4Iwc+MnN2KLeFT7cwuV9c=
X-Received: by 2002:a05:6820:a288:10b0:71a:e6e4:5554 with SMTP id
 006d021491bc7-71b3921234dmr27053776eaf.12.1796313511448; Thu, 03 Dec 2026
 07:58:31 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203050057.1768294-1-hjf3108@gmail.com>
In-Reply-To: <20261203050057.1768294-1-hjf3108@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 3 Dec 2026 23:57:55 +0800
X-Gm-Features: Aa3M54oRmVdyh_7PuN6CFEpQVMKu-1BG_ReWCae_YMVIozSIVUFZEEt2h3Qz0Qk
Message-ID: <CABOQOSVPiWs=zzrcKhb05xjFBz48Vdx6chgAY8n7vw3O+FqA0A@mail.gmail.com>
Subject: Re: [PATCH RFT] wifi: rtw88: usb: use a threaded NAPI and GRO for RX
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 13:01, Ho Jie Feng <hjf3108@gmail.com> wrote:
>
> Process the RX URBs in a threaded NAPI poll, so that the receive
> path can take advantage of GRO.
>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
> RFT because the RTL8812AU I have does not enumerate over USB3, so the
> full impact of this patch could not be tested.
Noticed this is a bit sparse on what to test.

For testers: test the receive speed of these network adapters when
connected to USB3, because the top speed is higher than what USB2 can
provide.
Also check if CPU usage decreased due to GRO when receiving.
