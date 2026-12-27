Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397896;
	b=sxPDxgfbwkMckTDM03sYYtRtln3dzgLjRKAuXOSfugiWdwTiDcXr1RCN1aQBH6O+qdoW
	 ACJsarJ7NZUbtWGByZU+PCSbL81SE7+3Rzqlzon4Dxx6w5/WiiGnGGjPZ29TO0Y4hH45c
	 myo2OgVyn6q1fztz/w2dTLcPMy/PE0eeVLIza9NJ1YkwvfITjEwHfjhaGtLlyvRj7evos
	 g6QtU+WRHHs2Q9QDKtTVS/u/H/iiQMYjPGG3Wl5ylp2wuwSHqBELNbcBvpP+D9tUXlmsa
	 SN91xOO97ix+ZVBPnqNjBm1MHPEFZiv2cgt+Zl3bLk+ZzhWXzpfOgecsAJAcLVj+PgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E5ijstKZxIv/azDiZirdPHzYPX2Lh7XcTP63WACxZro=;
	b=xfrYkZ8eVHYOq/kg3S3W4zhSXgMuyVDazAjojFPEWooSH0zEA84sixEUYT3swzr5Y01U
	 wUOLdWccB5T+atEX+kbgryvjpLIht9lqU326ugECcdRJOjqngagU1ZQQMlLymgT+xsvea
	 zzrNOdizd/94/QBRkwO0hjZ4f4uCQ3O9lWTg3Z2z2p3KCKNleswO9Yoq1v8eJBWVhrJrB
	 nHf7lHeCkTy/AAG3a3Ip3nTV3MiTOAx6ZdqLPwrD38yXD4fFBQOsY7uhvk7qbrJYv3XmK
	 ihXiFtdftl248oMH0z5aFT7fyapp9S88oa0K+aNEJ50MbPWTvXUcINPvDDBcXAxiRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNdF5y1l;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA91606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNdF5y1l
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2642951f8f.0
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 10:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798397894; x=1799002694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5ijstKZxIv/azDiZirdPHzYPX2Lh7XcTP63WACxZro=;
        b=rNdF5y1lkyn2wGHVt10XXTd2w50YreRjXeAkxFTZ5wkFj+5J97hlNuDQ/249n+X56q
         L/GEb2vcra6Nu3pfM8xd0UvlHypY1nRMnIAU3j4OnYdudrDYxL2K9R4P7svp+PEVN0hK
         oq3L8HfVdRJgKFqNDZhzV5Zgmm0SzAzHEIz0lyfegh8Gai3tSCaIoOQylYSvyvTt2O5j
         xnjExteHDwSuUqA2dbltW756RER2CtJhpz3cEf2Wpw3SewPEpWHnvqPLAu6933mfs8iI
         ASzSEqQHm0bS8nKUaS3UnItuG0moejDvBNe7bfoeWt3Eh3MnhazC7rxu39rZcwJdI7st
         /dBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397894; x=1799002694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5ijstKZxIv/azDiZirdPHzYPX2Lh7XcTP63WACxZro=;
        b=zjlOTFay5/CRR/UuIaGCcoSxYp4ZoZ35di+001pEJqEoPJwDvfiAbZ8zp7xPULMiJE
         x2jvHcOTrzAsbUnRL1ROgu9rrvqnxr05TTwA7Rb3uTI0FgEOYFMFUl2GAcj+aajfZS0X
         I8qWCg5m12YUnITybwsLiPSuaQZxbkLRlnwnPxqQM1rBB+R/XlZj+gtPxRH8pPJBsBLS
         Rf4XdZggi/Lg2RzAdpBDpNrcd9ZoddiOm1fVlmSFxMMQfmNoEP/uBuBvVUpWJlHapNC2
         QPXespAV+nr8HpON0K/kVdd3bofyqqRNtiPkD9KXPs8i/916H/I+tXCifKdfh0s76INr
         vSbA==
X-Forwarded-Encrypted: i=1; AL+hErGzg5xM/VKPeksdCR6lsmJ+j008s2JPxRF6Q0ELFk/w09SToBsArq7q0nGpZ4Ey36gzQnRc6aVJSt0qt01K2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5lON87zTemHi9KbYvdoIjbgiYjSU4FJFFr7pFebDi3+2B5aWZ
	cA2/RAtT7CF9jRiiPwFUqak75yKbJJWGj6UpBy6+yBZrXWjeuyqR3aoP
X-Gm-Gg: AZFdTZcZVHmOSS+ydmGS8pOUijdKeLEhc9DU5GYcJCMXTTqLi38MAqag+MLFA7tkZjn
	ronAO3iIFQ3l5a4BbBdd591H2kmRMEghzRja4olC062EXarL8416qk61+uDJ+Cs6n43VKVaU6nS
	EQryZ5VLQFAMFdHhVASTvsGCukLNz/E0rNszMCBMq84TfPn2I5PWK8Yb4vlcvAgyrOjRFtpSL1U
	+3/arfDBB57e8Ct/RYhj1POjsns2DddESV3l1BrNG/VFOV4y+SiT8l6EUj673vxwnijIqFc3FGL
	DpY/ikST3bWFzzh3HEMErgpDx1okGOKeWVSYiglrJNjjlRkb0P8HN9QZ0WGgELXEgkZVw0kuE3C
	UsuAOWKCD+2JFrq6lIV+brz8WGGYYyqYj0Z5//mDFXdtItQ+YnKD0ZKEE8Ls9WbaVLRk27nTlBY
	h3LSZ2N6Po9HgjqjhPwvPxDir3TShzuuIiRe7VoWOtc9OGDX+n1Y1HVuH8xEOcUonEZqlDo2co7
	FltsRlHQSdmBHwhgCjy2DUkd8EYtPlI72dDYMTjtQmXHr/R/Ar+Fz/aEmEXt7z22xDEZBRbz/rx
	hBfArS+f24FRLKGyXY6gnoK7RaxNOBxyc6lozmEpOQG8yYWByKr8MQd5
X-Received: by 2002:a05:6000:1a8a:b0:4f1:44e6:54b with SMTP id ffacd0b85a97d-4f144e60665mr19956439f8f.0.1798397893939;
        Sun, 27 Dec 2026 10:58:13 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm23671159f8f.14.2026.12.27.10.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:58:13 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Josef Schlehofer <pepe.schlehofer@gmail.com>,
	stable@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH 6.12.y 0/4] wifi: rtw88: usb: fix a permanent RX stall
Date: Sun, 27 Dec 2026 19:58:12 +0100
Message-ID: <20261227185812.1792911-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026-12-26-1-daily-reply-0007@kernel.org>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com> <2026-12-26-1-daily-reply-0007@kernel.org>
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

> What is still missing is a run of the series as posted on a 6.12.y
> kernel, or an ack from Ping-Ke Shih or Bitterblue Smith.

I ran the series as posted now: rtw88 from v6.12.123 plus the four
patches, built as modules for our 6.12.123 kernel on i.MX8MP (arm64,
PREEMPT_RT).

Same test as before, AP mode with an RTL8822BU and two RTL8821CU, 2.4 and
5 GHz each: 10 rounds of connect, ping, iperf3 both ways and disconnect,
a hostapd restart and a USB rebind. All passed, no kernel warning.

Tested-by: Mehmet Fide <mehmet.fide@screeningeagle.com> # RTL8822BU, RTL8821CU

Mehmet
