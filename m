Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374452;
	b=p5UKW4n9PmWhJAbJOO2TWc98oKob8t068xLnvVRThHifgWeZqtcS0ulk04AmAsxF7juc
	 ENDbOYcQaE/BtZEz73N6uIflxi3uDjw2DFPZX17XPwW8O9HK+sQiNr7340Q5+F1uRz153
	 cV3fajcE7o9nHw2Fz+pDhcpj3HN7sAhG95CZBP5clxXbx7rzMf9nOCv6GnRVwgXszW3Qs
	 6IfZgfOt6+OQm/zlNPfltTlKdz1TUujZMkKIZpKmm36SUB3sju+pHbqyw4ogwf5ecs9wW
	 FEVmGNubH3dFL21o0lLVG4dCz69rm9I1gYkxT6x9PDFa0BzqzA06Y9piznHd2gEy/IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
	b=Re1/uTVg56X/4kAhh/+10E3Jv5gCnTjggB82DPtzLA+fij88l56sC0bR5l5mYknmhV8l
	 0eouWNRrwwdx1/bgWgOsUnlpQLHm73VslI17KPJvy5EXZrz9LHnesxcoJrH9d2vbTqsIM
	 ilKoMYNSV1N592R6QSaTj+Gz6wdPEU6W4rTen9UtBYK/Ofe2B6U9RG+bK20Qv/bIeB4UG
	 yVuEW7QM7IGyuxYdBBPdQQ+WHUarkJT7MMEaDWu7/NpsPIDJS+4kEDDVgP4oaa1MsroOi
	 SIR8jUOY41xoWmJLfxHcYiQGyqwmW3PWp3AJn9zfvf8bNDLbPSGconNdsGoggvx1OVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apa0XByU;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AC6606A68C
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AC6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apa0XByU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so7572515e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374451; x=1797979251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
        b=apa0XByU3ch7TlV77R+cBAi2MhbNOg61j/mdIei0AFEg5iCenUkiapD9vcsQc+JcSB
         QK+05rOKZsGi/+O9AN+6YwLoQms1TXp6UMxH/yyqOITWuqMxkHmPy86ofcPxGHBlHGN6
         voOLwLZhpGHwcCAm3JEukkkznZmSUvyWAjU19VBrwpHzQ/5antLYrtc+tTZrPHPf4mOT
         3q1aW/B4kcIIpHQLN7+o7GdzaDF13k1FDTiOvjcJUe888ut1qJL+ypB3ID1oxoZX+Bfj
         9663xdct2u8lf8+Xv5OubADzyAd0xWP+GCgVbdwqt64q8D7jQtXt64IjgGLh4EW7jNTX
         FAbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374451; x=1797979251;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
        b=cl7nc1RyYZ+K9dTF9l+q9GYE6L/LDzEL2Hb2I6ZCChWc/vKkUQ0aM0wj6+YB/8afHU
         eCXjEo9hNFiJD6zrSDDedZDfoVSjlzCYHb/vjdxUrgfVPWE7eZJ1Uq0B3tbiBgIxa9Td
         GGY18gp4x+q4Q78q2Ylm2outPNZUDyw5HGUEd2ZZR8edSzBluKMea/Qq0nZQ9BexBiml
         Cre9dc6P3ZCMkfTv0z5TogfnFoyQoAyPvE7dM/gtszDpuWFio8nia+hQevVwgLsHGzut
         62DH+vlCzLcnDhoIRZK80bATqCL+BCJAXJ46T3wSLAWLKElJ7PcdO1hmdWcu+9HFtd5m
         M9+g==
X-Gm-Message-State: AB4q+uGshLaj3FDdKkdZLgXv6pOvFtbxowOALiHMDO3Hvfk473yuwrYl
	MdGFWW6HwOofVCykiQwXm0SwBBLvuwbxVtIcs/I1qQVqMPGrWUlcvXy6
X-Gm-Gg: AZFdTZd/4valmkChnHawPKFZNdTjyHdP7mG6+k7XCE/Xe4vZiX3vdy/hoL4s3gnTCCv
	mWNpd5YPtOwgPGP5qix8xlmIojsjJhc7Qx6JFomlWb5rDOvKcbG8HAoeQzZlH8fIzH9bvZeJzx3
	dWvB4N7rmr9NuzrnEJbRqxCpCnOuVVgT+lDdvdqeHq5KTMl0PYUWtnFl/4D1IGbbgDv54q45hfF
	D20modU3LkVb3klarg8afhY/as7QjigkbyfoV3uLCUViYwsf9mhssLM8q+8orA9I8BTAT7ERDI1
	GWClL08I1jwfkFaQPJgd5WGfaw3MLanfLq8TUCl9339HFT3v2KkasAr6ROQ/NS93sSKdmfQsrqB
	8Z72j3PmhiIL/smN95x/YgxDVbqVdt1cZ/Becvolq3dMj9GC9UZRP/tSSYj7H739Q6RGIhFPIbF
	oTDpJ3WRJnH/IEuucVDs+RQFCFdCA/e9tAZg1koRQvjJJsfm043pRrXZjswF8dUO1OtXMpxpF0h
	iV+j704zqUrG6WeAjQNLxtDRQgJU+2yoF6wCE2oBpHTJB+jTdej/2jEOP3RnZQGo47jD7oAP7s5
	hDVAqhR0atJKqYehFoojhbHrhkg=
X-Received: by 2002:a05:600c:64c7:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd92e5213fmr13779415e9.34.1797374450732;
        Tue, 15 Dec 2026 14:40:50 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aae6sm1426451f8f.5.2026.12.15.14.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:50 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
Date: Tue, 15 Dec 2026 23:40:46 +0100
Message-ID: <20261215224046.182871-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266744@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-26-wafgo01@gmail.com> <sashiko-outbox-266744@kernel.org>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, both fixed in v2:

- BRCMAX depends on BCMA and BCMA_HOST_SOC, like BGMAC_BCMA.
- brcmax_tone_load() keeps the phase in an s32 (max 92160), no 64 bit
  modulo.

The driver v2 comes as its own RFC series; PMB and bcma go separate.

Wadim
