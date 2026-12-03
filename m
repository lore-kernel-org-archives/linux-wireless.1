Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289310;
	b=SmsMmM7qAyzWA4pyIMFDuHRMEjqOu2Kp8re8D0Q3NNJbIaqpfbl9qfk9MRJ/58ivlTpG
	 qHRpGsKWRakDGdhf0DhI07aySM4YokibEsOiVPQFvY0nollg8E2Om1kx3J4RVVxA7y+4D
	 VKQhIOCMWSUCYX/AkE2aErQPIeaDW3/k9QWp3S6Odpbhs8kE6tkYMPihFiPMnWs1cy20N
	 QYOvbIkd83icC5fYnbt/fP7F3V0kic4eAkpoaW6cj/BswtfhDVi5QIQfMeJgUbrNp646q
	 +BRoS8hI50Zw7BK6wlZGqaLFmfXAP2DYNT5NVXV0g1HqdEL05B7c+FeV20DCFuozprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289310;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
	b=GjLKso5g1xP3HM98I/30zNGPEBsU+U4O37t0ezcrSBbZTR8qrb8i8czGd3hpHHKJsCZ4
	 JAtKdU/uhPtryisEiAePkyD3Y0mAplLvzHg0xep4OKdXGh83S6dC6hSoIeOc27nZIkoeH
	 r4k8CLB5jaSRWv6i4RphSW3Ur/1d863JpHfrA9Qv6SD1vl5LjUGMGXI4Ygy5IucN1pCdD
	 BVWbn8nTQOJK6kvaEwEhKsO0v4jd7intffpx81w7SglBKsP+MlD3ltAr6cJALErumK0hQ
	 8C4vdJM8sRwkjvnWFeFFWOdmvnqPha1HolLcTAwUeLN+DN7zdvuwEqulLA4c0v3pKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Aiyuw7Ym;
	arc=none smtp.remote-ip=74.125.82.98
Received: from mail-dl1-f98.google.com (mail-dl1-f98.google.com [74.125.82.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BCE606A6A0
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04BCE606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Aiyuw7Ym
Received: by mail-dl1-f98.google.com with SMTP id a92af1059eb24-1b546061d58so8224096c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289307; x=1796894107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
        b=MTZ+i+66wsS1sv36nSP2qRx4AVCeoOqatIzGB0VgaB4BregG9e5jMRgAQOKJi8Biee
         R9hnlKlMTq/xVvmhoaYLmhoCkXwEVC/QuMXy+Yx4ClV95CViIwMsEiuj1nqs7FtVHVcF
         5wh/oEn/tLDhqEGh7gyeI9pENgRA2WGPvig63OxCEE/itWvHXSWbpjNyMQ+WAMbiqQ3K
         5XD4jX6BCgIZOO2YKybVvxs1WqIq/czTxlgd7pP/Gnbrnt2YrKkh5qBDcXBAW9bd7YSv
         eZbrJ6RsTTp/FS0DFnqq3IVuEIlaYQKuxf72FOWemPAfOJcBEpqqCPjPoi7SM+lFGm+A
         fESw==
X-Gm-Message-State: APuU4Z+2SZX4kToBHn2OZ6I58ea2ujQm0amIQDMWp9MxNGZRjhv+cjbM
	5ClPewG2ymlmhqQ62426tftbmktQKWQPhxk5T4pHhOCvY7KTDapg5q7h7XSUzZeUYrKGfSJK1zK
	3O/Li0KBEAq5ywfev7kTt5e/GQo+X0rEa1gu9/mR7i8gI6hJ8Uz1sqACdY5RFgJ7aoxMQpxsInu
	ch9WCnJBnVsEVeINvJgxpKS4iKQt29HtUgi9UNpGc7kGLMFBAWuOFDONiaTbe25ZVpMnRc2LUdB
	yBOoMrI7LQ9OrKGwRXoOXqjiVkq
X-Gm-Gg: AZFdTZcYlCMN3vHDRvX0VhQmU/xkem8ECrjLXcN6l9ezxe98Oxp8108pvKWaTV1FCuj
	Y7g2r6WEQMLPtSrqgA43pYYp63y64BLXy9uE0EtCOPIkEKPFxwoijexsFFp6BG4q4n9Vhj/LI+6
	LZtbDiIeh+2usTkLRt6AUhkIVaXLMdCNTvCHK3iV2a1gCKELCt7tW+Vw9hMn/C3Xp0m0e5v+mZe
	x5CyCe/5DJzc8L/r3uCTH0Blu4s/cCBXxYnM2nm4f8JvA3GsDGjc7Ht5Ka4sES/Cjm818SvnsfV
	7eiAS7G3XaW6XzBLOezMrBPoansb69BVD9olqomgybLfd/GVM1iPLTs93qq/r0DCQUip2MUnhts
	aHxaj1DmY+WAgSUSip4qjOpCKrDHnP53mzjC7jGKbdoc8KyafwWEYEoQX6Ycd3lFD38Ki3+cE7C
	WjHunBr79N8NE5vT1Cs1R2S7+eCdCyd1quBpinK9Wydw==
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr42647162c88.21.1796289306556;
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id a92af1059eb24-1b5b71377ccsm38256c88.8.2026.12.03.01.15.06
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2bde4c78so202241581cf.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289305; x=1796894105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
        b=Aiyuw7Ymu75nLIYiyQINq/lNEu0+nq3eD36rc1tVj/tjuUWclL3SDNY5ZLfKYMXb3n
         i6p4r86+95viB1dP8z/iR5rXsyyQI4AJCyMeKs7npSzuCHQHN1HexhrVCXnK2IEgUgpH
         4P2+FRTHiWHapguOHO5U8xNq5qyQ768dXPu6s=
X-Received: by 2002:ac8:5f85:0:b0:55d:32ed:38bc with SMTP id d75a77b69052e-55d76aac74fmr809595181cf.76.1796289304964;
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
X-Received: by 2002:ac8:5f85:0:b0:55d:32ed:38bc with SMTP id d75a77b69052e-55d76aac74fmr809594891cf.76.1796289304544;
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 06/11] wifi: brcmsmac: pass the band to the PLCP and frame timing helpers
Date: Thu,  3 Dec 2026 10:14:41 +0100
Message-ID: <20261203091446.3360602-7-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-7-ragulbaby@gmail.com>
References: <20261127061147.506129-7-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:36 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> The functions computing the PLCP headers, frame and response times,
> RTS/CTS durations, L-SIG lengths and PHY control words take the driver
> state, but only use the band type, PHY type and basic rate table of the
> current band from it.  Pass those instead and give the functions the
> brcmu_ prefix, so that they can move to brcmutil for other drivers of
> the d11 core.
>
> Their error messages lose the device name, and BRCMS_ISLCNPHY() and
> BRCMS_ISSSLPNPHY() become plain PHY type tests, which they are for the
> PHY types brcmsmac supports.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |  31 ++-
>  .../broadcom/brcm80211/brcmsmac/main.c        | 249 +++++++++---------
>  .../broadcom/brcm80211/brcmsmac/main.h        |  10 +-
>  3 files changed, 150 insertions(+), 140 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
