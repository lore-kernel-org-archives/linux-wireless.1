Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774085;
	b=hOxHXXFQEIjYXQmooCdUrIMZsWWSG2lj+DRU5231nLRgxzB5wxfI1FzLTxaNpwR4xTm1
	 A0uY5jFaT/OycW8WtFkOqfU47ZO7tVpX9HJ7QGezM975DnXIh5i5fwIo0u5phWBsSMMOa
	 jSn/+F04P30btM4f0uKj0hhG71ZO2WSafRQgowBeBlELKm/3Aa1Y09H3Ija/01Ogma5YM
	 vlp1PddcaI/ZPUut2chFKrQZn/IZYI5hVCWB9PedFVOPuOSgeaiPQsIfrJPvYKPvYktZA
	 3+AN7nMfmvOqdQlvEJPVsvUAn0OVJ6tUKhLSF0KAOcZwSKWHwpR7fUglIb71rvTQrvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774085;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
	b=rKMQAXE85I8PoNR5FM7t6xMR3tRi9zkm6B88rWmslEGordqoa+x8jgvDfNy/EYNVF7h6
	 SqkymsMwVUAtiZqgSO/RoB44/noqwz0g2A860h5FwSu4ZE27mSpFf43L/RKVjt83g5WnO
	 D2JfukbpgHg8PyIfbSIc8ORkNgQeo+AgKdF8/Ac+uKrdf0FuFwmBax9RSe966k98Faka1
	 9wBJN5p+rvUY1jyw6oIpIk1m1YjueLZTOhZ1A0xsMGNh2JYs8q30vfeHoYqvjq083vpSV
	 YQ81m+4ndW3WOCrkX4eZFJCXCvzWL7GqLx/JFTyElXtLCm+i/NZC939ighP/40sIH8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z5mOsGh9;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC348606A336
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 13:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC348606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z5mOsGh9
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f5298ef30cso30590545ad.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:41:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774084; x=1798378884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
        b=TDAGgpBQhtjM8e9bYMD4EL1cnm7dcwQZwMUdSYg1oQXRnDJVMNVCho9I5sSOFzTJnf
         IZisvG7EBDbSXhav+jfGeOtFS/XMWEAoRNsb9SkZ+hzhUMsfPBveIT84/n8gxw1VELSy
         VxIN9kX6pc5iShvNF5KCxuROnezaga+gvEh7d4aMgoJcd9aqO8GsrRYDjExF6CN75zEP
         ED16aJxoSoxXj13otgbEHelhZ136c4Mtv65JHZKTZvdB9+FADGw8iidTa1YDk88skzrm
         OseLVqJJt70iBMbsN6nrZZNYXbwvQbfH8D1E/TPwSIV2U0kkJqoPwQ+rFZrKFSsS/tUa
         Okmw==
X-Forwarded-Encrypted: i=1; AL+hErHZrpq5a+6G1b7weSp9ihPzzDyAgUG1xf9FUT8euGAgZQvpcjr1H+MPHK8O9INzO8bvzytZpuAcxW5I1lHaKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Taz800tuO+uOpw1roAO668MynThrJG5dnepCazGXUJ4V77jf
	+tqk080f/Iwd2ZDTwbQvxfk3lIIgmbf68y55WpPkAlFbv5n9niLh3G7WZKwcuMAGPZkV5pOnUiE
	97cP9NrdOJ0Zzn/KyKkNoT6iPEc4/9sT7cU5e5AJZaJ/ZF574oNMODVZOnXbizrxsHRbDoUwViy
	ZZ3bnHHuzcRi7/1ubE9dslXAonmL9/IN3t0xvImF2XHg2jdXDGR94qWPPqWXTKyLmQnn1JtnSxA
	IAOD6/y9OYkJLjJx0Z59CPoBt67
X-Gm-Gg: AZFdTZcvniIGWbeM7p9gOfo/FRXs54BiXBnOLNr12MJKxz8dDva5cfcVI8H4QroJKFP
	WnwF8IJfBrYjCla2lV9nBYnkO/Kf7/gvBdCb1ySbTfJt1BwNZAcfpc0RaSKNTUYlQ7OZhtAo+pK
	7kL/9yfRde7D5pJt0j/nHRnuGY8WhGgnFqmcAqK7nofdz0T34ghLfPMKuxm+cut8eaDwrbr+4Wz
	+dldjUkOQFYNLPtbVhiAULRX6+r12ayfUggbEll8QioYEmzW4rpeDWn9BCpIfvPoYd8z9PIF8v6
	FxNh9DdP6UmeDOzm/x8A39OA97nn4kZh7eN/Ogdz6bwqngObfqptHDmx/JXwgckXlQd6BRBY+Mw
	A7I1LxTJUb/CTbIONHW/L1cNBvILVB0CTcvOr3uopLHGPqaR0J3q2lraaD5s+Ugzwk6tembmzVC
	yCoWmwKbBYAe8mjrLWyVg83nLrKEZCIxSqjvNhWVpREYsO/5s=
X-Received: by 2002:a17:903:1845:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f58d10589fmr36688155ad.45.1797774084169;
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f5a110264dsm1297205ad.50.2026.12.20.05.41.23
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aae88a7b5so2247555eec.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 05:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774082; x=1798378882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
        b=Z5mOsGh9gNis0BvUtxg4mvQg13bRM+FkoQiC6Mc8JepJdKu2NUGdfaTO3Z+16+cxJg
         mHnQAuzDFpdb/+1pnbbDf84fMeshP7rbcfpIS4fdvKMrMQF0lL1qvmEmdu1UVnPH42wB
         zsiwhlPt4cSWZ09sGgZBSAXW+OEvBgpuY0kc4=
X-Forwarded-Encrypted: i=1; AL+hErHiJ+JFgMyYGOGYa+/aOE37gnyYo2pGr+8Fh/m9DLHcpOH4QgVJ8yY/0jSCf7nCrUfl/3+hj8NtXhH787iOuw==@vger.kernel.org
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr557187eec.20.1797774082220;
        Sun, 20 Dec 2026 05:41:22 -0800 (PST)
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr557150eec.20.1797774081647;
        Sun, 20 Dec 2026 05:41:21 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v2 4/4] wifi: brcmfmac: Add support for PNO version 3
Date: Sun, 20 Dec 2026 14:41:10 +0100
Message-ID: <20261220134112.1913270-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-4-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-4-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:20 +0000, Michael Reeves wrote:
> Recent firmware versions introduce version 3 of PNO settings and result
> events. Unlike prior versions that only provide raw channel numbers,
> version 3 provides complete chanspecs, resolving band ambiguity for
> overlapping channel numbers (e.g. 6 GHz).

The configuration path still drops every 6 GHz scheduled-scan channel because
the pfn_set channel list contains bare u16 channel numbers. Version 3 is used
for the parameter layout and result parsing, but does not enable 6 GHz PNO in
this series. Please align the commit/cover-letter rationale with that actual
behavior.

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
