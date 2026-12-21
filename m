Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852839;
	b=y34zAM65KJhzf18lZXeDxZNrcXFgSqyYgcAJIMqjKa8ElZ/FY7KmNh8RczQ96KrdRZ0o
	 OTmoZsj6Noki7bwcZeZ6BEvj3SocgkZcD1Tgnd/RxZkMq2dFmB+Vv2jnCN1/1boxY2D5k
	 uvjR/qSjYmoo06Nl+L/9iFPx22trcHrKMCQz3uag8fCRiFnyioYyuRASz6xnXWHEECYyW
	 f+O+fd7U50NdSafvpyRHB7WROU32wI+kf93ngnQOyr7nY4YPZSHs1WyzZJdS/FFd+SFPc
	 3VLUeln3GbSFFA7rIdu/Z+jtrYanAN7ty65CnETWUYVFQXSAuxmJ1lwZMuUdpbZbFxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852839;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
	b=NOIBtX488uBCQzJ4oeq4aGkMK0TeODYrbqKEyDXJhkNXpjNhS7lXHLrIx9XUJ9iuQkGk
	 xFs7bGcqMOKFIYXrlUsvoYA9IesigX8hqfk74XfgMyrd9hq9oAsVXiL6JFOo3PBYV4Npo
	 6/tbd0KaoOTDUagIsZUMfb5vRjtKtIXX+DuIvlHLDkSfOftg+h+v6FpwL6ULtroU2ZiU3
	 42sMKmUM4jLYIsPlg29SvVFIf92vVUAySmIjRPq6XJHkuezhzAOVwQdEXklXW42H7zZKI
	 g25soWvVb2NA3TBje7Qb27t9clohC8D9FvfWOAiEhMbAmaJp0EUOJpKOyoIu+bjuv9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ED85+ZSI;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07EB606A6A1
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07EB606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ED85+ZSI
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38ab585c86aso1233674eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:33:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852838; x=1798457638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
        b=WXi3X/xB5a1N4UqZLeNXGh1N80ot5xFYiVBTkQggXEhPwwS5RaWc7CJM/S+wCjWv8S
         +2MaAnyzBA6IA5ofs6Kp2NoAioZo+P3evasEhBPUGoxSqvFbJ42ez5IZmq6qnF65WUiJ
         1a7HsexkSqMM5BFb8StU37hqIvdqs+eW+/aU8+10WMuJmLPzVNOgdhTjZl3rz1h/6X/0
         mAcV6QFMq9YCzvkTEARBRzO5AAMcNAvvRRF2PaPk1hJHe7SQyA7lnA+5Jbv17HOrdmfD
         KzNB9D7XAkm5geizsffWA6aFhrylelxDeZK+6o9ucLvwSowSPscwa434eogkFXZKPsvX
         d4Lg==
X-Gm-Message-State: AB4q+uEhYA3UhOkBU/L219ASKBr7Uw8C/EkMM4yvPHSXhU9M5gdpwPA+
	cEmvfDKzN0YUSyuWG4LaGpLW0aPsSXeYrCPOXMTPgpx6ZOkJlNF6nBTlUypD30SGNtC4hKU91er
	Cd0VB0DLSIqbh13Luwj1bKYFgDZN4mpr7ea2CY4akw7puhoMdrFSkePewVdYmwMC0R8uRP7Fsa1
	c7aPRlA0vIHXEBezwcGKV04s651yQyTZrCG8x2awXz69nTA1g+C5pX3OFyCCwJ6b/29q/DVPNIZ
	/CteLxnHeuk5xumt/UU/Pu0Wdw4
X-Gm-Gg: AZFdTZf8JOYi6qAfFCkxEnXoMiONiEoLp/eSrhfmrg4SpSG2avvBAx/So0GEJg6gMg0
	NomBNA5h1j8MAL/R26hUoSw3Le5ruRPs92lcDwu1Y/C4FyYpe5NojBCA4Lrpi7u0w4CVGqQA20R
	LCJLaJ+a9v5SgEBt7cRAZ6XF3UTZ2pxlWkf9KVHf7g2xqY3YOoTRsGpbLREx/yvrWLgTsyLxukg
	gd3Je9Ncp4AWnptrBn3Gv/3z1bGftaaG5yFOM1e46KrEaCpUW2K6OGBOdL09O/lexoOXMw2LK33
	S85rAgkAmU8hieXIuOfwU6uIigsDalAHqN7qxSo04pofKN/h/s7jHfpidNCAA0pojpDKmz6g8Ee
	960+QmMBELBBx90ds+akRLyg/mgD0bENbGmLpFpKlfVFe2QksCQESRsfamFUZ1laXgJMVjgPbLj
	A2ol9h8O9f60q5tbdHcHpPD3VFPE/2JsUtqkcef1zJI3VxBJDgswZw
X-Received: by 2002:a05:7300:8bac:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38a9a3b5677mr9354034eec.26.1797852837406;
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38acba366fdsm43345eec.3.2026.12.21.03.33.56
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37d7so995646585a.2
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852836; x=1798457636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
        b=ED85+ZSIXJsanzO41e5jgJIK3mzHJkwiRLKsrlUNGRRz2yJNhTvX5krfhOi57SFm2s
         ZrgJqTkSVXUEUnAM7rQy0cSOXMFXqIAOF61g2hDCvCYeJ8mc5VzGquUJJ4Zd6rpS5fwq
         82qGW3k+rolFh2LIGaUwJKP0sUwZgLSuwVW10=
X-Received: by 2002:a05:620a:a8cb:10b0:94e:49e3:9fdb with SMTP id af79cd13be357-951ddbaef77mr888659185a.64.1797852836148;
        Mon, 21 Dec 2026 03:33:56 -0800 (PST)
X-Received: by 2002:a05:620a:a8cb:10b0:94e:49e3:9fdb with SMTP id af79cd13be357-951ddbaef77mr888657085a.64.1797852835732;
        Mon, 21 Dec 2026 03:33:55 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:54 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 4/5] wifi: brcmfmac: msgbuf: do not wait for tx status on the BCM4377
Date: Mon, 21 Dec 2026 12:33:44 +0100
Message-ID: <20261221113346.3527575-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-5-dev@deq.rocks>
References: <20261127173549.29335-5-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:48 +0100, Andre Eikmeyer wrote:
> Send the delete right away on the BCM4377. Its tx status still comes
> before the delete response, so pend_8021x_cnt drains as before. Other
> chips keep the wait.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c  | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
