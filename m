Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641104;
	b=Klv7C+9nzHLTZGv1ckrghLSzjRjtvnUNo6DhCTQcwNnyI2+KAYFIN3XIkiE9fLovfQRU
	 f8eAregN4RPY3rVAR9xX5nR+29jVGb5Y+AzDApwu5golz1A/Iy1b8YXkCMAbgdNVgOdQF
	 8s4bTUwQTXSbZwwHhmLphFOG3GmyBF4YMZB0LlHQEubmEwSqq5ByQfnMxgWP/IjzjUKug
	 GVP/ssbcQbMDleSYIi6Ap+VP0bu6Fnh7f64+lYKcPH/3u6I9QQi+QkJvYEhZtyFn37URz
	 CYPvF0hoNw5FTPKzm3qs3AARBw+3diZlHxFL5N2PoUZ2zxsBtg5mLqwEYd+rf5vVNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WoyNRJoFFiUxprzEjDbhq7MYF8FzRHPaZeAwi4wg5AI=;
	b=Wo+QfONLXuOusDWKoNsyJsn4FVeVrjdFIJqCyHkNcTquPeXaTYp+S4U07p4NrZsCNT68
	 2hvTwx2rGaX3OylNO3RbF59jRMG+wM/x+tGmYrvjzdKn/5tS2F1vbdKNb9TzcQBhERck9
	 kdR+jBiG/iu7uKf0dMU2lICTk4RpkrCwpautTARsO/EhvB3XXFjSfeybARZ8LWoX0rM9k
	 1Zdkad5LgxQyCl4ZYux3xI/dY6lg3NvHoslnlfdWPVZgSPt4mwCX/MA/QEqrtNDpVJIuW
	 8lfKFLJDR/ezXqA0Kyn/yI/dsQ2Kcl7+k50e+11B+989wwVh3CTn2ur/BK88NE5oL+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTd2x43O;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A30606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTd2x43O
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso22417115e9.3
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 06:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641102; x=1799245902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WoyNRJoFFiUxprzEjDbhq7MYF8FzRHPaZeAwi4wg5AI=;
        b=WTd2x43OiWXk4+e9DpsbawGDeXnG3oqBGdg8a4pNZKd+5RuCrTW4N53huNs0dC2+vi
         gqx/0fSrF7zG3d2TKqdIVgwk9XS2nlKjPUEho5DuWB/YgEzfdtc5hOI4Lj1DO/OsMvrN
         2lXltlgP2Y3toKu4xmOOlOCJ1y0R5QLxkFt1t5iAIq8WaTx3DZSs9gSHbA8QlH8dTM9R
         ZtThcx7ONd/WVZpickT2RCVWi3WIN28GZsQzfjMDrj9DnNERFjfGqICZXXXCcIsERTSK
         YGcj4Y7C2Qyes3lsdc4jJismGXvafmV4ZlVLdOpzerxJcFOcGm0/OI1+c8fsJ750FhUD
         9L1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641102; x=1799245902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WoyNRJoFFiUxprzEjDbhq7MYF8FzRHPaZeAwi4wg5AI=;
        b=uV2GCMSrMr/cWEh77hvGgTncZgQD6+CB34kEnGXxhoQJ7Yeehs1P3YdQQW/N9hiJhY
         DNveWbQ75lKIOlyp9CoviurVW9t2f2PcyYTFjnEJ31I+zTeyOiQwBQZwEn+Px0Y0e7yf
         M+3c7CVpSHJgZ2xIsDqNDa3TlOoU/jLMpeqgbffOqzaI+oJSQEEHIsu4Q6cjke2bvp1q
         PAaGkx2yiK/cv4zYAY+osBdU0Xa8AgSL0rgksDHzhnDKRZ0DySIlhe0ptqCY6ne+5Mze
         M8yVA5RaKjnX9QzMbSl/9LSwzLK86xgRoYYpCm2T2OCHpti1PJUUt30tQpCszPo89LHE
         T3pg==
X-Forwarded-Encrypted: i=1; AL+hErFcXO9ZUp8LM2ljqip/fhJ3EJ+dP8ONCk0EZmBddrlqh4bRrGuQEhQc8VoQSscszMMoS8KjlIPH4D+5Cwp+bQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFAVSXus4nDeAvZ2Mz468MUvrbX2fyVWV96+wUNPajpJPl3NdP
	K0MHHnP3ojFOgrQRXi3zPxmUV97uBCzu4yEqFPk43kZy6QGLwIkTtbEwuYrIyA==
X-Gm-Gg: AZFdTZccptjwS/X4ek39BdOIXdYNX03mwrcOjw4A9kEJufTD8JlpzuiRhWCI4dD0Gy0
	jVuvZ97B7Vxh0JJWcMHI9fildTuwZAY1hzs/O7kTAMYZhmGOYaYHyIgeNDKYBHfCHts3Xf0DpLz
	QdnDfh7oqInW3k/q3MwGwRWXyY9vUYRYbP0p/HV0KD4pNidn/fJk4aQgDWR5yg0tUNoqY2dhoRZ
	yef+tAK5C/op8vB/qzcLlxdxRDWstKknHiWz50rnBOIBJ7wdqXnpwQQdWEnFz5gx9eAI89Rotu9
	kICXnSwZHttvJM6s1fY7t/hT90+SlRoE/kxYhVaK+oIHX3YcgmR0Yu4f6DvMTypPiAIRvxAGH4u
	HNDmajeMvP89H8SXt3JGtjHBZ9PL01SxaIHZhICNibbqTF5hlCaU0oQzZuEOmfro5HV2mw2mc0Y
	il8cKllk/Bs7luLXPTzDZnjFffxNAFjKN+v+SPjVzmFIsaRN8wKyJR6xQEI/h6ji+g66PIfLHWN
	X7YPeKp8uvmbPuSowSIPGIyMJ/RhJPZ0/wYFFDIA2oxd63rlZJRnoXcINYy6rlfh8q0e8GDpcF/
	+9ANvoiYDsRIEX9aIKOLJCf1YJXzKPBHm6N/Vas/UT44EAHJOZquIpu1
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr393162745e9.11.1798641101964;
        Wed, 30 Dec 2026 06:31:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm930927365e9.13.2026.12.30.06.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:31:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: raise the TBTT hold time while beaconing
Date: Wed, 30 Dec 2026 15:31:39 +0100
Message-ID: <20261230143139.3744447-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179691495059.971568.5205298597462487538.rtw-tbtt-review@linux.dev>
References: <20261207090431.3520796-1-mehmet.fide@gmail.com> <179691495059.971568.5205298597462487538.rtw-tbtt-review@linux.dev>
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

Hi Luka,

> Could we account for the actual beacon airtime here?

Yes, v3 takes it from the length of the downloaded beacon at the
reserved page rate.

> Could the TIM worker defer its download past the hold too?

Yes, v3 has a second patch for that. The loss is there on rtw-next
too: an RTL8822BU lost 53 of the 280 beacons whose TBTT a TIM download
covered.

Thanks,
Mehmet
