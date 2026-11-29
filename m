Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966711;
	b=QYHYyD4yKEn/BRUY/ZUVOR3qGbIUUoYwuTea2kFoSkb7kKMqNzHvTdFvNBAqTxmhAMaR
	 tqXt/iha6ZSB7aJKxDyzQSqjcKL9Fv0ezHFknGcaxV9aoqxBKUbLF4cfZa5U6y0FmJcQB
	 Ekung82ZbyQ00zi6Gc+6ZHnL8H/nJjbc+T6y594FtPDg5CH9YPNZGITclyT6zd5vDuOF3
	 JoGdiP5j3vQKyXlwaOnHdR3I9kYWhUp0ffPl7OKQoY0cBg4TEmnQIKHD22Ej/LdwsjPGU
	 reF2saNxDFYVJ0PFsEZqQrjJ6UATZLzKlyUweHmVV9MjIKD0QoCVZgHSAdnZmIWVSNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966711;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
	b=RR7yrg8oczQGEY+ZF0XPNW0/YVimCreX8KVHgxS1BiKgbYCTDoWICAlZfuLLW51RbGud
	 zhxBvv0MtExwr8ukCvmlBXBRx9+s4FnWlJtIehTx2WLsCUp7worXueFshvtp17Vq2Eh1Q
	 Rp/LhzzFuZayEhp8rM+fxD/ARZS528ifKhDptOk28tgjZFgPeucRWtA28QBm67Em3N4D7
	 0NqQ2UWai2tFFo+mJP36g6w9HYHZ4FXeDIbnH0QVW2OEFhl6h+Lewth0ckAcsLOc39c0m
	 6WDgSU99VMy/eK+Eo7eEP/U+8gAyxGSr16XudMJkC2YyidMQDwwurVnNvA4DEYKzueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fdqd87Nk;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1ACC606A33F
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1ACC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fdqd87Nk
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1785657eec.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 07:38:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966707; x=1796571507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
        b=yVr/LBKr1zUvyi5XX+flL6P/lk9f+XlKErzedG4g5MiYfkKJ+6gNgMu9oCHm0Xy2em
         czSkOYqW35evpWfHQP14K6IhN1t1dJaw2CJXpWVXK0l5wQ0YJIYKcTDHeodBo2pESZm7
         pYUv0s/kXLaH1q+J9txwGzK9Kr9gIPWY6TWhwpKI5FjUZasJs0DJ4ckgeuSJVJIocRpL
         midu9u7MeINTBP5/5QZ+Kb4ME2hzrm4/kIzHcS6XZHiKnviA1jISQFfgsklQpFCiDQai
         jC/55SYWVHtra+rql4cjLylcGvAHl+gXYWpq/7Tcoc3NJdKR7AIpXek3ED6/2geaqttX
         Txlw==
X-Forwarded-Encrypted: i=1; AL+hErHW5eQPjStVah8VKobwkH13LXekv4WMq+du/7fYRIxo+8ZH2jTR+dybkmHrRCd/7frKw1DQuHoo5D1+oXOQRg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9o+KiBgc1IKTexVt9mSveVcEGrlcEMxUNzYn4x4StT9XNJHmxy
	mbxyxp4oYrDY0qXa//wwJp47G4p/OwHA4FVPdYUYxWQk7SkFRuKzHZVOmXG4ekClr2IBaOHdLi/
	or7HRfnSaAYZrujoopiKaRi+duOIPLrhLmWesj2wxPg/scNdYCoueDyXIqzuzi1T8MZJ9zy4ExB
	Y5y8vOPedzzttn3bF0u8SVBmeEkWTuW+xQUFbR6uL0LHY7udXvY5/Ly4yPbUlYtK1oLGeuWjcn+
	kqLPbjqzcdp5jmNwyw4tIGAYKgT
X-Gm-Gg: AZFdTZdUcGZZkS/9JJOifftDqvRR+RMMBKnfn259QmTyh0bucfjRcddbhZNbUnMfUMX
	A7xISM3ePAKhRXrdpsrXaT/LDMXVv+oonddoyONZP7AGcqxpf6VOLDBS2Lx1NHuoAfiw3KZ+NfC
	wm01drB6Wl5/96kLqi7kDen+ZQCumyxvWRSk4DYv+mHIq74MQh4oVspRNAW8D15Ex9BELKQtyMh
	TEZbCK226bsBy1q8Hox/qQ+4utLlWYg4ubtuebaKPwg7QVG6ar0jhBpfQwCRwrlgGo6hlYNT8Be
	isGv3mfhqsD6RJ3kM8lYJJlYpc5qz214+pu0emADz5JjjrEK7ycf0/rMtn07uYukCaeiGp/WgF0
	ImGxCg/WyXzTb9EHwjIa4bMbAZzo03hZMH/VZt2O3GAFEQhB8psHv711q/NyHh8i3U/Sddfx1+B
	599e0kP8Yd+Ir+HqsuivYOVcbhmR+XmUJIwM97SAQ=
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-385714160f6mr29529798eec.33.1795966706491;
        Sun, 29 Nov 2026 07:38:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386c7c627b0sm2905530eec.23.2026.11.29.07.38.25
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 07:38:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921052e3e92so162713306d6.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 07:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795966704; x=1796571504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
        b=fdqd87NkodDZfq5EE0+oG8CLDjoKc/QxRWLrffCVxhYw7AGeOwmqql7LQnu0VsalN6
         8Dc2amEaBuplOJC2lpcEPYzJMMZ5eZt7PrYC77w71dB2GVPtvhRCCln0mKcwjwPmElRd
         JqzJ7W0khMw+ASEl2Bz4NS/W2abnPRUrgjoqU=
X-Forwarded-Encrypted: i=1; AL+hErG9kVKhtbBb+oAy0e7PG8FG9gC5kuFoZAplLjYqdVt43How2dTExLcaSyHXcqd5WLLDuCDLlEwpQRGrK9iv1g==@vger.kernel.org
X-Received: by 2002:a05:6214:861f:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-92134a95f76mr569730456d6.25.1795966704518;
        Sun, 29 Nov 2026 07:38:24 -0800 (PST)
X-Received: by 2002:a05:6214:861f:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-92134a95f76mr569730006d6.25.1795966704010;
        Sun, 29 Nov 2026 07:38:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm268054636d6.0.2026.11.29.07.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:38:23 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 3/6] wifi: brcmfmac: create and remove the AWDL interface
Date: Sun, 29 Nov 2026 16:38:18 +0100
Message-ID: <20261129153819.1017394-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127124104.233236-4-dev@deq.rocks>
References: <20261127124104.233236-4-dev@deq.rocks>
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

On Fri, 27 Nov 2026 13:41:01 +0100, Andre Eikmeyer <dev@deq.rocks> wrote:
> Firmware with AWDL support creates an interface of type AWDL with
> interface_create. The host gives the MAC address, the firmware
> interface index 2 and the AWDL BSSID 00:25:00:ff:94:73.

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/Makefile      |   3 +-
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 292 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  53 ++++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   6 +
>  .../broadcom/brcm80211/brcmfmac/core.c        |  65 +++-
>  .../broadcom/brcm80211/brcmfmac/core.h        |   7 +
>  .../broadcom/brcm80211/brcmfmac/fweh.c        |  17 +
>  7 files changed, 434 insertions(+), 9 deletions(-)
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/awdl.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/awdl.h

[...]

> +	spin_lock(&awdl->lock);
> +	own = awdl->adding && ifp->ndev &&
> +	      ether_addr_equal(ifp->mac_addr, awdl->mac);
> +	late = !own && awdl->abandoned && ifp->ndev &&
> +	       ether_addr_equal(ifp->mac_addr, awdl->abandoned_mac);
> +	if (own) {
> +		ifp->awdl = true;
> +		strscpy(ifp->ndev->name, "awdl%d", IFNAMSIZ);
> +		/* Keeps udev from giving it a name from the bus path */
> +		ifp->ndev->name_assign_type = NET_NAME_PREDICTABLE;
> +		awdl->ifp = ifp;
> +		awdl->adding = false;
> +		complete(&awdl->if_event);
> +	} else if (late) {
> +		awdl->abandoned = false;
> +	}
> +	spin_unlock(&awdl->lock);

[...]

> +	if (awdl->ifp)
> +		return -EBUSY;
> +	if (brcmf_awdl_ifidx_used(drvr)) {
> +		bphy_err(drvr, "interface index %d is in use, no AWDL\n",
> +			 BRCMF_AWDL_IFIDX);
> +		return -EBUSY;
> +	}
> +
> +	spin_lock(&awdl->lock);
> +	ether_addr_copy(awdl->mac, mac);
> +	awdl->adding = true;
> +	reinit_completion(&awdl->if_event);
> +	spin_unlock(&awdl->lock);

A retry is still allowed while an abandoned interface event can arrive.
When the retry uses the same MAC, as it normally will, a late event from
the first create matches "own" before "late" and is accepted as the
retry's event.

If the retrying interface_create returns an error, awdl->ifp is then left
pointing at an unregistered interface. If it succeeds and sends another
event, brcmf_add_if() may replace and free the first ifp while awdl->ifp
still points to it. Please do not issue another create while abandoned is
set, unless the two create generations can be distinguished independently
of the MAC address.

Regards,
Arend
