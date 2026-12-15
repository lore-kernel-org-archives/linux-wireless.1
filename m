Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341924;
	b=gRI698OmJTTP4bLPtxoodaVd+b1b5MfOBZBTw4VhxZEEGJQEbK5ad3juZ4LO8AfATrG1
	 rGoabO+iVHH7Ri7yRGK+KOuqQov1wog4yUuDve4gzP5/v62/RDOeV7EKfLAkGnSG1fp9m
	 gWI/x+Szje3EgZNw5z/bZUa47aGr/11VSRKi+5YQTIUCU3UZl4R4txAvu+8doujPLtN1L
	 HmNKLjK92PNsMBUuz7seXzEYqDddWjGgRWJHQ5xkHphtaqJtiwvqbDQUX4q+bWror0n4H
	 sa3sWHi+HVcOB8uszm1iPc2L0zq9RspUYDcykQav+oVChmo9F4C8a+DiUwy6jsqsJEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=m2/Mx97PQjaO+HYK1YQntc7iOdyxfngoegOziTTVWpg=;
	b=Hc3GhoZiDMLzCOv0WyoJLEpE2kAmAhusebhj8ZaF0nPfpm/WAA+BhigbMBhiBo6f7Aq5
	 1PKNGY3zAtSG9MkemQK28NX72oL+GoRuIALFtZeZBNOixgRaYGmqkRdAeAe5wE8vvMNjI
	 k7a00hYtWSozyiXi7H2d/WOkzqNWA5hEJofh1qIG+36/vqHGTecPXydtR8hMDVi71MSaz
	 /NU8omW8GfHNwU5wTWBh+PrFG6UM0fwfP2+YBORo37Npn42tgPMFEt9eBwa6Z1BgQlfP0
	 2pDo9zYox/0JLQ/7KmtD4nVMpPSeorGcamKYc0PS1kHIwOBfNRpPuMwI4RRcV5LtnDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9Il1sbX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D59606A321
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D59606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9Il1sbX
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso479391e0c.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 05:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341923; cv=none;
        d=google.com; s=arc-20260327;
        b=dwYLBYUjKZTU2nNkJfFGs/wy0KRHc0F9DVjZZ/ePIEFhBhlEZHbnr/wP0PpMIqTMpw
         r+dCuYQT96+8tp7wSectDCTw4603TooLBZzJFMOKS3IcMEPUH7C1mn+h17Tg+pkQim56
         T/VTt/LaIDUTgGkBy0UorCEk3tsiayKcAd4gUx9DA22XK638X/cdXa1Inh4eIyP+fkEq
         BXMJO9JEXbRY479Mrh33wAJ67CUt8WgwiiAdNRuSEUJJ2CcdraaUdsnrEBvkiYoHiCLP
         RSdohrvvVbYgdE6/fPFLCIstHwTpXf50eOgDWTWqoToq0umPcyk/+TmAHGG0JtJ5pxjz
         aLig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=m2/Mx97PQjaO+HYK1YQntc7iOdyxfngoegOziTTVWpg=;
        fh=MnL4ZmTUlhn9MXnOKJ8rysJ5jNkjPtrm/o2wkKBRCTE=;
        b=Usga5SKjUZ6bsebNvupFJRV3otLFzCOaDfp2OBwcwQgqN5tTRIIiQd0ioIsoHQ6C40
         3SE/SpmKRWyoNx5XWecKTSit2mYe08xpJR6IauT5ufap08PcX2wG4nPXevH6mF4jaaPv
         6EFezVtVczStPHXVGtJjR13mQDFhSr2bztEMzt9CtxVyXHLuurE/WTwlLcIk3n8q1Ww3
         2mIT/1dehDfEqenidDpB7SbSG54+LuZd6Sdv6KjfoVFsud3nK560bOxfcssR/4fF3Pkk
         IhLJOen0SseZwkWBh0wRUEZwgL8iugfAtAKtfl8Yo2mq7rqQwJOy4UnDAwzAL5SvCA0O
         FUqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341923; x=1797946723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2/Mx97PQjaO+HYK1YQntc7iOdyxfngoegOziTTVWpg=;
        b=P9Il1sbXc5vKf+yf4UwzI72kPdxdkKxd5E58lRFwdm4FfFeAubrznjbyqq1JB+w1Ri
         kFXORS+zh4NLXX8wGimkXiO4Z/RB5QYd4j47gRHREPxlLglW9tqAkVzA6W10Yvo0VDtB
         h8pqF3iDcyUmsjEx7o8+10gw96E0NQFyroutfoHV0/LTgwLFVlmlVKQIealpGyDfOoOo
         JtMNpRpWsbByQAU++lliDKE+CzOZ6xDtghdyeLfbQoSvxCTDsUKHTUyWmZLlAtcHkw5U
         qstW0bmWIYEhVo+bpP8qV6doJkM24yJTKcbZRQsyuOOBqh+jAm/BXTokXepbA/7QqlBh
         53hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341923; x=1797946723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2/Mx97PQjaO+HYK1YQntc7iOdyxfngoegOziTTVWpg=;
        b=a10zY12NPq47eDIuhDwMgqLKRbfkhAO2ZYVLrKDEgs7uGMGABeDvZVN35LQoYF4TyQ
         aWgtp2tW4aqLyZtY/66LhoJwlFLbePaump63n5+zVjDGZ37pLVKKQT7kxCMlfT+VnyFx
         sDvsNM75W2R7g1hF4Xezq5FF4yxtsOetEyAD+3vJRECi4anOD2cmFVDdDJO/rg6WnGcD
         O/yCUCn0Bsq758AcJy3FzGJQnEFLKwHehHfVn9VyjMGDrnPTJogJ2gsnc6sCYSL2T6hQ
         x120A3wVZThVKEA8NOHDCSoIyMJ8oaZggtJujSde7FGRcnNKEQmPCATdvLesoEjPfCQw
         ydiA==
X-Gm-Message-State: AB4q+uHZky/Ol+orGv6QXY7QyFTEOwUkM4dP6uLxIh7/+poi2ldyoANs
	zquWgQ8wv2oh0SR0V4kFdakXd2pDHdUTDKr4MIJRYF6TtB0YCavC/H+JVBKML9ip1ITZ6QOc2sR
	J1lxbwUcDgt09AbXRJiY1Mp/yRBwV6p7yTWTSNyM=
X-Gm-Gg: AZFdTZeS2kwjlPfzUffO98DLzbyThUfpLNVH1tygZXN052aDa9D+syWtjhvrVuySuOh
	EHkp8y4Y6r7LgF+v5EA1ODM9/Y5rxMXAbCTNTui91Sq20YMdWMa/Z6QgmwcXkFxqiBevEDliKQ7
	IsvkAg7NSjNb4XueB3+HWkWDCJ1gxhqA96VKu4yHcNQVKXn+VBxBrvUWYXFCHfSZ9K8Sszm3Hmu
	EkT9hzWJhKmoExVp1G9n0PYz2bdHcJ1egmKMNP53FkcfBeplPBgqmwBwPnyyQvacgx70W9EHqZr
	N98ILEmdXm+SPcXURMDsTsdbj2Ez+Pla4t3d7rD3cg1tpg+L16REFLuDGLHsl8AU9/7NckNgdMZ
	G5Z8ixz+wJjc+VpkUWoeY0Ltqw1OXVJzFiHYIMOTcWPHvfnpTaUgKDF5DCA==
X-Received: by 2002:a05:6122:e445:b0:5f0:433b:6ee4 with SMTP id
 71dfb90a1353d-5f18021e03fmr4651864e0c.12.1797341923147; Tue, 15 Dec 2026
 05:38:43 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0KHQtdGA0LPQtdC5INCU0LDQvdCw0LXQsg==?= <solderivxii@gmail.com>
Date: Tue, 15 Dec 2026 16:38:31 +0300
X-Gm-Features: Aa3M54ocbMz-v3kkKVXAH7cUcNuInbux5CRjplzkCqy-udPFhJHKR3oupt5eg6U
Message-ID: <CAGFM2118dw8_388LT+aa=3P0UybcALeUkP2T0XEQ_FF_=yeA+Q@mail.gmail.com>
Subject: Regression in mediatek/WIFI_MT7961 firmware (Build Time
 20260224110949): severe RX speed drop on mt7921e
To: linux-firmware@kernel.org
Cc: linux-wireless@vger.kernel.org, lorenzo@kernel.org, sean.wang@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

There is a severe RX throughput regression on MediaTek MT7921e (ASIC
revision: 79610010) introduced with the newer MT7961 firmware blobs
(Build Time: 20260224110949) shipped in recent linux-firmware releases
(e.g., Arch/CachyOS packages 1:20261019-1 and 1:20261124-1).

Symptoms:
- PHY link connects normally at 720.6 Mbps (Wi-Fi 6 / 802.11ax, 5 GHz,
channel 36, 80 MHz width, WPA3-SAE on an OpenWrt AP).
- Upload (TX) throughput is normal (~140 Mbps).
- Download (RX) throughput drops severely to ~17 Mbps with wave-like
instability.

Affected firmware (broken):
- Files: mediatek/WIFI_MT7961_patch_mcu_1_2_hdr.bin,
mediatek/WIFI_RAM_CODE_MT7961_1.bin
- HW/SW Version: 0x8a108a10, Build Time: 20260224110909a
- WM Firmware Version: ____010000, Build Time: 20260224110949

Last known working firmware (from linux-firmware-mediatek 20251125-2):
- HW/SW Version: 0x8a108a10, Build Time: 20250625153620a
- WM Firmware Version: ____010000, Build Time: 20250625153703

Troubleshooting steps already tested:
- Tested across both stable (7.3) and RC (7.4-rc6) kernels =E2=80=94 the
regression persists on both.
- Properly configured regulatory domain (RU), disabled Wi-Fi
power_save, and set mt7921e.disable_aspm=3D1 =E2=80=94 none of these resolv=
ed
the RX drop.
- Downgrading ONLY the MT7961 firmware blobs back to Build Time
20250625153703 (followed by a cold power cycle) immediately restores
full, stable RX throughput.

Could you please investigate this regression or revert the
mediatek/WIFI_MT7961_* firmware binaries to the working 20250625153703
revision until MediaTek provides a fixed firmware?

Best regards.
