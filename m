Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775105;
	b=U00Fu9MQBONUsuVT5+4c/p/NE1hxgC0CD+83XQbZ/8d4I/mdZfwcvyLXYt2cjX0+wnOh
	 /m35SzJoJ+KlG3Z+DjVO+9q3zJvFtluYUq5/jgUUwGQyA0SMxS/9+VwzWkeg8AMZZCmKR
	 Qm9OFBL93MLeg1K5GKU3SHxu1a85CsRbSFucNI1zYwLFUrl3Y+5g9E/A78qPnEQebC0fE
	 SiIs9DEpFji6kvIwi/G8r+IkWX4MPYOviHgovcdfXgGe/+GFQFqYmC2rZOsPrCJYb60fy
	 TBkaGGBF15fI6mm3BcHoqn5RThi0SSeLvVKL4cIerzXiQ6d3LlH0R6A4Jow6OicXRXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775105;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
	b=nKIzN3AixSW2F/U0ai3vBlI1jCqQ/rhAt7BBtKizHN/NYHJQuLRckyuldAuwyJro2mgk
	 Eqgd/WEjsHsBJGLeXIkPwwIE/Jv76LPk8XW3IUvZ1SBt800KT55UsEtUg1OLZbJ2bSXMF
	 lMYkC7pPtnRV7k3dgQ2uxXYJpJaK/iZfjw/gkYGMkekrRgUA+Af+saEhlWJhxg8OtueaU
	 qDiv5DWgPT4YTWuLSR/RJOTU/CUpFMud3fCQ2/dnvpi6Lf/nYz1CZ+oH6l1S1ws5WQfXD
	 jfNtimyI+fgDXPByJeMrWnvzgr3QQR/20Jzrmx3fKzW92xqOo0+erEpKEt0+CfORuwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Pt8PR4Pg;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88441606A325
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 13:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88441606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Pt8PR4Pg
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cc758830601so2696394a12.2
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:58:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775104; x=1798379904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
        b=Bd9OPDM2XVxe6tj2dSGguEf2mUmRMl7O2T4tQyQ64UVakGXYjP56eoLM4B53QJHOc0
         GdTw9ZmmisjA5vT0TuuYTZoRyssxoO7TW4qltJfRtJjx8AtctUPY3G0jEBElgBlaLkBi
         +0/BR8Nw7z17849zAWkxlSnLdlJU9AJ7IOTj7uLN7MGew1dnDINwIbsi72CCi+5yXvFj
         q5DvBSmuoFgXiviElogSZIZpsjLEBo3ptxO9E7nN91lp4Hkg1rb5684XgGLbAiVL4/7W
         S5gYm2HMSxtqQZzRfHja7T4E/gho3IKRQjj0vvAOYgyAtnIdDgguOVu7JnR34EGcRKVJ
         T74Q==
X-Gm-Message-State: AB4q+uHaTwv7iRaa0QlVVN+RvUiXr70eZlAZQ4D1cJRTuChBQzMsbnox
	NFan8TY+Kt9nSj+ynITAcUSsc5pCKpalmK7699NlkwlFHbvc31grMgKuOihAXulGhRZSI7XcZ1i
	+f33qMkhtoC6f/YJPKCjFj/UPogLMmlzyDaulsujkb5KGQ9x2/LEZ/z9Lsa20ISWPb42fp8Ju4A
	WaWIEWytu3oRgAQUUJiL2t/To3n0OpGMv+3A+48Gs7lDO8NGiz4ZJr1hz4nF47CSz56zxcVqxKj
	2tbHQlTIgXb/SzzQHf1eBD3d9+O
X-Gm-Gg: AZFdTZem+q5I8wMJ8KFj5hUlldfSCS/A9/G/5pnKh25bFamJHYxX4deFP3xDFZSsuVA
	wjIxKVmvm2DHO9UVDjCEMV9IHvqWWm9Ly8aj/MNY9Qdd45KOgK29A/PSUuAEIBlhUlXb6X87JLB
	zEhQJdzHmqXc/XPUTvddnu5CKhEug6V3eTEyjAzP4J2aTISPRIy7ACvYG2dBymZvr0hqTmbh+/d
	qFxofzIU7ArqLEpFN4NjRfBZ9DzE0PRXVh6S7L1lWw8QEsppiYHkUkn37NbMcb668xCoOKSIBKO
	XTNXYUd0iqh8/AI9K62QTG56Tfw8mjV+owCXFQNP5+AjuZZ19pY+gZKRixkXt6tvvn+RVh5Fayk
	dB66psQuRyR/dVSICzrL673kL5cKndUqCbOsLx9UCYO4cLgC2K9Lxl62AFswdTV0yKnLMMeFL8C
	K5QKmDFU/MZ4pGmyE6dM2km+nj/xO2Q6MYAnPxiyFFcAJwd14EomDs
X-Received: by 2002:a05:6a21:9192:b0:42c:6c4a:81b3 with SMTP id adf61e73a8af0-42cb72a200cmr4157524637.37.1797775103853;
        Sun, 20 Dec 2026 05:58:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-ce41cf8e0d9sm39734a12.25.2026.12.20.05.58.23
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:58:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aad61c18cso2462107eec.0
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797775102; x=1798379902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
        b=Pt8PR4Pggx70afR9lwJWfCjRJUDaeMEm6oJ5qKhqNKuX/EOjr+fIqfA+YGmybcCw8N
         wvTcDoh//naK7MOUFuD50gArxKdvlZ6lMHPlJo13WLUwAztMfc4IXH10eQ4anXkdsXzg
         u10FjXBi3TR7xCNkEUL5MwyXfNDkcCbp+I9oc=
X-Received: by 2002:a05:7300:8191:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a9a4c05bcmr6382641eec.26.1797775101837;
        Sun, 20 Dec 2026 05:58:21 -0800 (PST)
X-Received: by 2002:a05:7300:8191:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a9a4c05bcmr6382610eec.26.1797775101147;
        Sun, 20 Dec 2026 05:58:21 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm15504231eec.11.2026.12.20.05.58.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:58:19 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes
Date: Sun, 20 Dec 2026 14:58:14 +0100
Message-ID: <20261220135814.1928924-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202144422.4187803-1-tristmd@gmail.com>
References: <20261202144422.4187803-1-tristmd@gmail.com>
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

On Wed, 02 Dec 2026 14:44:22 +0000, Tristan Madani wrote:
> Check skb_tailroom() and call pskb_expand_head() to extend the skb
> when necessary.  This is always called from thread context so
> GFP_KERNEL is appropriate.
>
> Fixes: f935e48bd9a60 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c    | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)

The commit identified by the Fixes tag is currently only in wireless-next for
the upcoming merge window, so this fix cannot be applied to wireless yet.
Johannes already mentioned last week that he was off for the holidays so I
don't think it will be considered for wireless-next. Please repost it for
wireless after that commit reaches mainline at the next -rc1. Please also
drop the `Cc: stable` tag, since no released stable kernel contains the
regression. You may carry my acknowledgement into that repost.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
