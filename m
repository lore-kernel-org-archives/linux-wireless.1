Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671991;
	b=soGYrMOvG1nSAjbqB6wwZt2jF1L4OCPUKt7oDapQ/tDS0reqUBk+rA6N2HqRgVtiOJ+d
	 YlTuwuF8bLRV+dkIRhMDI82OwepXJi++e9Wo/8T7feZiNaHjg1Exk8spfL4Z8JkZATtG9
	 sW3uX9kp4biVB6LXoayXgrERODxjYDfQAwyDNXfvmxr0xmb8GqzGgAk7Vy5KAdrwIsc6O
	 hd3A0K5ZUHw+bKuyi7rTuy3KHHFknX+UbJ8fS91whERxUXQ9IgW7AMgMs1LlpQ1M1U78b
	 sDzfAIRagwAS01pugNnZbvJH3ytfhW98jszv0qy0vk54uSayaWrx3GZKvhIFHnpqsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wkA66e7okC27ovLb32TdW1aK0q4e/0ANUeXtJo3I8fk=;
	b=MEfOhBkmliLVkTMHtXcdVNMkJFYfE8uAjk/u7CM8pA2A0RJZdjQo7E0o+Ec14SLhd5fz
	 Yd3snIYTO0NblR+5tHteWRmD1n9lQiI+cwI3bLY5dBGiLNVGtjwela4v45kWWOQ34NUfp
	 4ZWuMuLOLIDxz4ZOzWJ00cHLCdGR2P9cirjd0YViaSdFdm8ZTfDHOU0/t2ByOptzqOEMR
	 ZB/sYa4G4BIKvrB5byo4RPN6e/9AtBr+8hkChLtYQFSQQlBPfdF0aNlFhX/EX2DYFrBlL
	 KIURnBx2nLgQGDf7lOEXfwZqgbh6TsT2d9DwaECgxmRbJSD57XFRUsW6WsmWn05+DgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1yx4zIK;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D451606A31C
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 19:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D451606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1yx4zIK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so3085505f8f.2
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 11:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671990; x=1797276790; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wkA66e7okC27ovLb32TdW1aK0q4e/0ANUeXtJo3I8fk=;
        b=X1yx4zIKYvsJxdxNLZPeTLc9PSkIVSzwcQLURJfH0o9vG1iFMYl5xEloiXIptoFkd9
         6fOonw39ZsnzzYoBmYjun+EnG5z13kfeI8GNK5YkHscDS0ZqP/8lKO3jPGLxJ14imoSG
         gK0v/IQTAkgWjyX8CS5ZrC2JTDd6At3lgf8hUhweVdgFxRxXAk/YXqKhUlsXLJBZgHdA
         LJbJNejTw2eQ/OlD5SyByAYCP7fkYcGMtA1hXDvanz52Z32PaMCk0m/PHS5W699uCp0H
         bIK/CVpcybJFXXVAG5xQdjwPug1pIMOaWHUYKV4vttPFVFc+DLgct298nDgrwFpf0r68
         MJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671990; x=1797276790;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wkA66e7okC27ovLb32TdW1aK0q4e/0ANUeXtJo3I8fk=;
        b=WahiGaWfyJE/tR5ufZBrx5q09rS3KEcGSDt84HdNX+JumwRopXfnzzLr4QYcZY++9u
         0HF+4L5LEXbcLtjUZsrHCKvriDtu9GMaU85ISOYBgfslirrJSWsZMhdJge3+zjjxYBka
         4Q3CO0LUk3qzPZkjCZAE9IpbcoP1XjcjrgyZlwFjKVPJzYbrvJQXVBwQ4W1mH6gyETwP
         hpQHUL3S2aok/M1UXo1yTCsFC4NjOd9YzCkBIg5ZaCCqjsbm7zCqlbZFs+x1rgLyWj82
         btTMte6U/rVOq1yulQdvYzJeb3GQT1pOL5hL/w2fEvixzt163/XpnuRfI1Wwf8pcp/eo
         Ciyw==
X-Gm-Message-State: AB4q+uHMsnvID7tSZef7Zypim8q8Yh36AolBVVzXTGs49YqmQAUs+KI6
	bYjwoJoLFNb18Q5lbHaWew/QTSUZG9kKph2gdBJfLjtB9dL5608uu3go
X-Gm-Gg: AZFdTZey2tNpLzTqulbf+Y/88tZjV+dvA78sWateEYaD87+1Z3rBPB7ZkXRDQGImobg
	dHG5kpu0plKD3Y1RQCa5xPTtwAnL15gbAYVIL4/jIe/DV2MLOr5uhZc5mQQaC6oUdTIqXDzIL5z
	D4K9WI0TwLED6SdmzIdIUkVO/LLnExw0DGHWYwmHQDDUua9I8V2cnoySwNk312+Qf31pejJL/PF
	IeUq8/wXSLgC3fP4h6vH4rE8wZkB5NGmQAJikb2pEhaHwHbh5IBwDgnT4ZLoINAY4bsaGMLwFuK
	SPWFBcdNzj87yWz4ALGHZ0awBAhNiktLMatcKwggMC6dPbhqBWSxyK8qs92pyIb7a3xBCA7iS6r
	mmFyfQB7ShI2l/7z9cSoF377S7QvHPflscKjwaBBRTyGacQ98s6t+eX4DYSfKjai5lGI57PHBer
	wV/IoNw1+f6bZVJQGOD6zTZ4U4PyIZ0hXPqf6NkFUOnxtHEPupDSAcfPAWVMfyGD6zlAlUMCUn3
	MEKXKGF2S5FLft2cVTZ/tYXhrBWv/4YmURX7kilfztSavBZN/99Xm3EV+/c3Nv5zWKf3GQCoReQ
	EYxUpVinRoXXWT57Jqodymkp+xjeQw==
X-Received: by 2002:a05:6000:290a:b0:4d3:7dc9:c2f with SMTP id ffacd0b85a97d-4d37dc90c3bmr21509333f8f.42.1796671989619;
        Mon, 07 Dec 2026 11:33:09 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm2754428f8f.42.2026.12.07.11.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:33:09 -0800 (PST)
Date: Mon, 7 Dec 2026 21:38:20 +0200
From: Catalin Iacob <iacobcatalin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw] wifi: rtw89: correct reported RX freq to prevent
 dropping by mac80211
Message-ID: <axcKy3obgNkNbopk@toolbx>
References: <20261207071006.45778-1-pkshih@realtek.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207071006.45778-1-pkshih@realtek.com>

On Mon, Dec 07, 2026 at 03:10:06PM +0800, Ping-Ke Shih wrote:
> The commit 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
> validates rx_status->freq as frequency of primary channel, or RX packets
> are dropped. However, the firmware of RTL8922A and RTL8922D report center
> channel instead of primary channel once firmware enter power save mode.
> 
> The firmware will change to report primary channel as other chips do, but
> we need a workaround to correct the frequency before that. Save the
> code (encoded channel index) of primary and center channels, and recover
> to the code of primary channel if center channel is reported. More, for
> the MCC case, we can't simply recover it, so leave frequency to 0 and
> let mac80211 to check the information.
> 
> Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
> Reported-by: Catalin Iacob <iacobcatalin@gmail.com>
> Closes: https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/
> Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>

Tested-by: Catalin Iacob <iacobcatalin@gmail.com>

