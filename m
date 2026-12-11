Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992409;
	b=qLsSC3LdkLqumHjNIMUKZwJ+bfaXFBPRV6skzCnjBgTD1rQaYMbled6GI5JViiA9Dz5B
	 ckJuUrvAPAh1Y27BXpgW6sbJkQNG23i/qLGf+/bPOG42MIZub983TXmR2e57CtzCr4hEm
	 RRX006nLSVOagcXhc1Tunbv+OOZ/QdNoo9xkvU9HJeu80FEvZGzFHHt7OXW2huw84p7VX
	 yGBg14RoiI+DX5eczYreks0q07MT1OJCJer2S04TVK9h0csq/UIzcbfuTP/5/h5IBpx8A
	 UFECKT6FHEc4gVDR9+3zAJmucLe7fUTKa+ZVbzmuQ02/aJiKBU8cdfTCrTSeJCREgwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992409;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
	b=pKXJMab6yCVaL250NTi6Z1cyyWyghGIKVl+50w9BC7t/ohwiC24aLaoEzh6SOYiw1UhV
	 vGhbnsH3XtEN1i5ekl8CerXGL6FcOCKmvdureB0LWFTjUkPk8Uq6k6baoHKqCtjlTPxXX
	 wlGFXS4iIxRGeZvbJj/tNW8s8fFht4QnsrkGV0tJa1AcnVBDl3ov4Ke6fxlYMT+qaeBDV
	 nf1BL0L9R575UCGlqFvtZsm/kgX21XvE6rPkYXg5ryo5/4zkpLPzbXFWHD8+XKcfALV/Y
	 zhmMqQydTWuBGu1lfT7n0iBmKndp3/mz2A7Be+5O1F0Qbv6vxqUdTgj/jG8QOf/EzTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IdSJFyjz;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59796606A338
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 12:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59796606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IdSJFyjz
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f0464dd6b6so5012645ad.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 04:33:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992407; x=1797597207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
        b=Tg+G96Wkqc03CmgFD0Bm0xZP6wVyw5VtjGglDC64O+Qks6L4Mrkeq8ORsDPyPXo1DG
         DloyTVwIWZsFIGOzXM2a7j9pedwq1rmY0ouyoi2yaJKiQrWBZWwZAbEVo2xbK9q5O4yO
         ZD27nIpquER76+cGXNClamN1SF/Un1S2QCXgERe1VlyndiCoMdt8pd0bkPnUcUN+xRi0
         fdJPHlphcdjXmgVpCpQVM41caCXFcayV8s0asQ53JUxAUQZMeEx9mGwD3mVGHyVVRRQj
         7LZ11RCoK7sQpFP8OOM3eNCytmnxYC9rSYgRUR3tisVLTIL/7vatEIu3rFmpxO0kLEWz
         i0IQ==
X-Gm-Message-State: AB4q+uHdieQQIjTQZLQ1N1Vs8LGJY89V4SzuNQAsWgrDbBI4c3KuvkqK
	uyFnZaVsQM8yZr9LksdezGCndfB+iTOph6EWpp0gJiVjimQnVAka6Ibd0ZQ+hm5gB1n0qnhuHCF
	msmhOlXdcKDDdZ+OX/DuT/c6v1WrnjlesrtkL4oIbdtJMJNrHxjVPPT2SeT+W8D49BVWKwrksku
	Qqr/e+IWu/zX6PNqLm5DTepvsNUpj3AFqHTIFV7ddzSLH7q0OgtV0Sc2C0jz0qK00ORO9MXGUs3
	/T4SvrMfEZbfRbTauLuwRLAKA==
X-Gm-Gg: AZFdTZdtZKh1Bxt7C5Lv77DeCyIhdRpLwPxS5Ibzq3efskJY6qCRf0V49u41LHnISXw
	HGq6R0thofeyjUaqNGkiDiWLN9iXTskpKbryelyag+fmv4Dp7SCNiSOXuqfl9os16wFTbG+J3v0
	75NsEJlonFkbyfkNpDNuZlu+/4+5lLD8yOjuGwoxk+H0OWuyuBtZmtQj9XkllGBRA3rbEshZsHv
	49vGn2ckhvxWZZmiMD/Dsa5jgPPRCHu1+u1qq77Vg7o59i2aTLJ0tv9zADBlmkfbkukhWS5MJe/
	y1nfsEe1xEYsbL3htj2oxuDDRbUd3m9OWXvK4OUiFV1y1c3eC6Dotjq7hv4AeOO6Frz0v7HjRRP
	wXOzCsthYar75QPZJ8ZvjzNZWXgD1HTgc/tplrCDoYciliL1LkMhScBulrIg3sSGp0k4/Jx19hS
	cWQqizGzPiysP6dCdR9TZbpAmAQVzN3DBsy7LuA01ru+g+as/FPw==
X-Received: by 2002:a17:90b:4d05:b0:3ac:8897:7ba5 with SMTP id 98e67ed59e1d1-3b8ba8023ecmr2217057a91.59.1796992407247;
        Fri, 11 Dec 2026 04:33:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf2c7183sm1056400a91.1.2026.12.11.04.33.26
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:33:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so906850eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 04:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796992406; x=1797597206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
        b=IdSJFyjz8SxuBLI8N3Y4RlFPKfl0m+wYEN/xS6RgQd79LLC8C0u2XjenXxTJGqJdXs
         nb22udAmkw8o82xRW8hciYEENhTeD10OxIJI3s8L4EtjS3q1dmqp1VCa1JDh06RMBnWj
         xYw4wtjc4uh1+r3xeALAxC0K6L7/ZHm3HRURk=
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389e34ca79bmr2670563eec.2.1796992405663;
        Fri, 11 Dec 2026 04:33:25 -0800 (PST)
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389e34ca79bmr2670529eec.2.1796992405010;
        Fri, 11 Dec 2026 04:33:25 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773db38sm5522551eec.6.2026.12.11.04.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:33:24 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Fri, 11 Dec 2026 13:33:19 +0100
Message-ID: <20261211123319.1705196-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116124935.685189-1-kudzo51@gmail.com>
References: <20261116124935.685189-1-kudzo51@gmail.com>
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

On Mon, 16 Nov 2026 13:49:35 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Do the same, and delete them in brcmf_cfg80211_stop_ap() after
> BRCMF_C_DOWN: brcmf_flowring_delete_peer() without a peer now deletes
> every ring of the interface.
>
> Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

[...]

>  .../broadcom/brcm80211/brcmfmac/cfg80211.c        | 15 ++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/flowring.c        |  5 +++--
>  2 files changed, 17 insertions(+), 3 deletions(-)

[...]

> @@ -5507,6 +5509,10 @@ static int brcmf_cfg80211_stop_ap(struct wiphy *wiphy, struct net_device *ndev,
>  		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_DOWN, 1);
>  		if (err < 0)
>  			bphy_err(drvr, "BRCMF_C_DOWN error %d\n", err);
> +		/* the BSS goes away, and so do all of its rings: no station
> +		 * deletes the one for broadcast and multicast frames
> +		 */
> +		brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
>  		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_AP, 0);
>  		if (err < 0)
>  			bphy_err(drvr, "setting AP mode failed %d\n", err);

Keeping the cleanup in stop_ap() makes sense for firmware that may omit
the E_LINK down event. When firmware does report it, this cleanup can
overlap with the one in brcmf_notify_connect_status(). Both paths can
see the same ring in RING_OPEN before either marks it RING_CLOSING and
submit a delete request for it. If both requests complete successfully,
the second completion can free the DMA buffer again.

Please make flowring deletion safe when the two paths overlap. Only one
caller should submit a delete for a given ring, and the ring must remain
valid while either path inspects it.

Regards,
Arend
