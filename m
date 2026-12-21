Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852835;
	b=CO/+cJwg2VpRBLDRXtB8U/EOSCaGvkKjeAbrVdT3/oddh1SLG/lBtwezdTYRZPUaShcT
	 aRF2cE2CWLztWyI22ctS9DnFzvQxKEGP+Gju9xQq7D8FkfVpRVB2gGzolIDpNTvvCm1uN
	 msnz7cAxxr7zSrEVsS09Ru11VhyXaaRykHEsmeMJaMhM/IRGYVpdA1TFRXXQ72FIIX0ow
	 fuijtSze1g0GoVKYHukfUi8pcKRm0fsH/3i/swWEJ2fsU4/kEPe4fPxeqWqaNPArZyBI7
	 68nogqQqZzoibTpN33y4/qi7GQ+Bo4VBfunIZ0CmU4F9nIoybR/6irILvJ8mg3Gcl1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852835;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
	b=Ld9QIVp686LONgC+WiZG6bPuP71MsEv0KfWvrgcaBgurrhjdyD4oNwyGxEAQSxfqGpCh
	 gUuQVg+Of0W/Q5JCIHFGjCTqqN4I3329PNXgW+U5xhVt57MWGNVJNCYcSaIpMwcXHB8Za
	 EfqItGVR9+M5uiAmzY3qx9mBwilzDcxihXM6J/XPv7xsIRmQo0cBflYrO/89B9bmuXZpw
	 DWbbQjsoq/bbXjmegZcvL+8pys17IUCrczA/VWW6nwKMlvlds+gmhx1r/FVZSc6+ikAUx
	 +hmXMTzjy3BLH03C+mMEnhrZsmtuDBWEKH7ObKsQ35NpqPovs8d9d9h9vr+4nPKayog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AC+7tqVQ;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B03606A335
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B03606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AC+7tqVQ
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso701096a91.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:33:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852834; x=1798457634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
        b=XiG/J3Erli4dDooR+VN0zsM8sClRb28gmerG9FsEc4+EC33DXD37fskNSsWLNZjRH+
         BZvPGJfG3CqpGoW0o+skO2iNfZJuJMPVYm/Qde/ZAJ8retFve+6sWelutjxgu74wTZoc
         X7uvV4LKzMAcuzQeDZ2bVkMQ15pTWX5vlOmMQcs2OgcKIv1pvCgDvtS3tha+Zcz1HYAs
         K6SBwNu7YRCLoquOE8bol65ugi62FIGa+UB1Ed/49eF2UqQRa1wplc6IMFLu02Fc6wRq
         vihfns48sni0p/IOrn0EntffXAYaoHJVue3cOHTz6Ew2TrNMqX70MrxgcvpmsZYls2YG
         27UA==
X-Gm-Message-State: AB4q+uEi4Y3MWnSV48mutcohD6nMU1rqc1oqTQlG0G7T5f5HadsciZuS
	/a6baHaMVRuV4J1kKiVWpmI3ovbxzx/ODzCCWa3CW4szNW9TZt8fx5iUPdlvt0f+yqThtdWm0xw
	oUuhrqwvhMOkn8g79l2AkA13oLUzi2eSl4pBKAMFXdZJcpVJ3LDQxbykksjWXLbWZ2X03seqxvT
	uD9aqo6J6DWoob3ySZ2Z+dJ8mjvSF2e4IULElqUlsr6aTvN4kwKPVtDR02vtYXDd2DLVO7wIXwA
	oWfn34rV3U3RPIwRjHEFd3pQw==
X-Gm-Gg: AZFdTZdtVYeCYe1kBUNGRWBV3HE4WXjIe+0vlJHnbUY2SZlcgngDT06f7CoJ5x8kfzP
	HwU2kSeAwCz8Hg4b0fQciSLGZwC5jAcOAHWc/5A6YAfmThodyXPRehZDkOGefzkijnyH4Ieiwrh
	Wc+KV3uVD1vqZQMKAaxNm95pjd+F6zF89M9ttnfVJ679z/7MIcr9j0j/xkbBTrIvMQlIICQ/ZVM
	2GIkHXeBQN7l6ThBSlj3c7P6ztdnWKR1NCdryKRk6jEfLFoNC0ZAlFXk23uxhMvebo/3ZdhGUca
	enzMt6YseE+N+oo1KHdH26E/U31nE6j2cbfKPI//Z96iNi+gZaMzwvIcHjhvZjLXt0c75iE1A3p
	i3c2rcZVRrceLgC6CSRTNadtnG/fMo89CCfnBYgBFTeDtTQoaBeM+IoW013kGik7G3yVFIxDLvb
	lP3eZxh49AbwkFmoGb0lszExfT8WfaiWXUyIbLOhX2QufnEeHo5Wwj
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b9b3af31b7mr5454698a91.27.1797852834229;
        Mon, 21 Dec 2026 03:33:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6b2f89bsm5348976a91.7.2026.12.21.03.33.53
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so893945385a.0
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852833; x=1798457633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
        b=AC+7tqVQCPCKkchIVCI0ErCKKssUGC64Z3cJePfmYTe+dnIMDcyvbinKTs3HfcTs3T
         +pDyaNnUhU0B5rLQVdpq2x2bboncJR6fCO9EGYBnCFvzGaM/xLaVJx577ITtBBiH+PTo
         UO6AoaiCFQsLNnG4TAi2Mqxo1/16uFK5e/UYE=
X-Received: by 2002:a05:620a:230d:10b0:94a:e36a:1dd1 with SMTP id af79cd13be357-951ddbadf85mr871591385a.61.1797852833215;
        Mon, 21 Dec 2026 03:33:53 -0800 (PST)
X-Received: by 2002:a05:620a:230d:10b0:94a:e36a:1dd1 with SMTP id af79cd13be357-951ddbadf85mr871588285a.61.1797852832805;
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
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
Subject: Re: [PATCH wireless-next v3 3/5] wifi: brcmfmac: pcie: probe again after a resume through firmware
Date: Mon, 21 Dec 2026 12:33:43 +0100
Message-ID: <20261221113346.3527575-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-4-dev@deq.rocks>
References: <20261127173549.29335-4-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:47 +0100, Andre Eikmeyer wrote:
> On these chips, when the platform firmware handled the resume and WoWL
> is off, go straight to the existing remove and re-probe path. Other
> chips keep the hot resume path.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/pcie.c  | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
