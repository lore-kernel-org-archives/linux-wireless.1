Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610327;
	b=u5JCUabWzyfxVmpS7Z4eqQHgKQOPkx8R5G7+A4UpPuMZ2xA+0XrqTxjAZ/B1GhCZh+x8
	 K3hN4IjQKy4SpYjbnT1efGOcly2Cu6aHO4geqSJp9+dtlTKQUcR+QcJgQbvRiyvCXUOM+
	 jR3OAyM3Ee+HmmvAsXlb7PnlvfG243d0KZX9lRCsi54UHq9eV5z4MqjIk216PwgF3RXyA
	 dENUwfzPXuFeoC+A0IP/z9jTFZsh9E6mG1oy6Gy65IYuq/rSG2Sl81tDQkKi6KOX0oPd6
	 SGTCbRuSPx2/pJF4snRVFAKNup5ow+krGyoc2li39/rF+89CJPfIawpWGla/nXs5f5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=;
	b=eaqxTVUNiryiI5cS5YuMEwcNkW5XYUrPXfH+hhUeU9fCQVpiXvJVGIce8PqfdqgKs0c/
	 y18ZktQ0ko/bEQA1tt3Rwwg+1hMV0QzhYlgrMOE/SBbBontrdkfxQAYAhuGiFbZ4qKCMJ
	 cB4kf/+adX838SCNvqLvBhVinVnINs/UMS+RamBW0OSVk8Rk6Wc9JUn77psqewlAy3ADM
	 /vG3vNaFsq15qyx79FkUCBrWep/wSptXTpGpKjZ/zWf98fvOdl2M4Rmc0NBzrEYeJ9pPC
	 /nYePlpCl653c0H3LyFzxEvD5NsZp/lOreI28rc2e7fKAzzFrUyywJ9+bpQmKydKTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="QfU0W/q7";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE639606A68C
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE639606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QfU0W/q7
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a574bffso375227166b.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610325; x=1798215125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=;
        b=QfU0W/q7M3uB0yvMtTBZ5HQQis0DdMadB30hGV1ltk7z7k7316Eg69YMeuTWhnCFbh
         RMw0oT+K2OAkaNckWty7mkVzwHsRrcn24Y1jtBsgSOY4i4IdzFM/SXHOFU57pb7XW2lN
         J6/ilRCfU0Af6reLTbiwn8B2TIkk10TnOuHVq60Jr8Y+p4dK3LvOSCcdU9I0QXooCyx/
         NHinj/lYejcRwWd/n2x9ncEuC0jEB+RvY/9MjqVTYZ8QwLGMjR8m9/z742yOgg61qi+O
         g+HVu/F64yYFWuryCnjdpSk32ma/yuaPEBDm4ZRGiQOVFa7PuqSswmqesGkvl7BLvN+m
         wM/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610325; x=1798215125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTX1fzW0172OrBxov3Ek9/sbsHdHaBpqgYnFqgGOqFQ=;
        b=sc+VU3yAGvKrH1RciPzuc11dss9eC4cJnYlu74ATwfNQxG8nGPegSH04NkXLVkvQe9
         nwJK2gwnHk3s1ZBWKmI9l6YYIFY4PBHZuXB6F38huxPNovfznf5ZcQDMMuf7cUZyGPt9
         yk/ZzQmkkUKzxW5ShqnxCrL2Mx30wBtA1qjSRqKpqlU/s6cUooSriAZjSKsCcGiYZcyP
         A4RMiZ77ZnqPAeIbrYWgj8qx/uFS6ct/S1v0NaELEmS9H9UKNSoSczlSYqKpHgZHQhRc
         b3JSrf3cj3F1XaH5s1hVcpXH4UpWxHRyYFXtjf2DdV3ONQDDhSHyERm8P8Tw+WwgMpfs
         pG9w==
X-Gm-Message-State: AB4q+uGusx9tUhRHH3Y9476t2UghprySYqR32DtLsge7LmRWAdIKlYut
	2ASRMXgtc9DGiIJisdPMCVWTfYTsjMmkY5YwCQz6608ciW4YnWb8lAs7VVqtkTwUag==
X-Gm-Gg: AZFdTZfuHlDwLreDxltvVFjw4GrTi1VSP/4bYYFYgOQEhmdCNu6X79ZjYl13Lg0ha2B
	hvWodHfygJ2RwSvaO34cd50zB/3IBRjDt1H5Uc/Wdl1WCuPoPdei7lhxZijF5fn6+XOMekbtfQe
	66vWtrlBFQwO3bJUsc/bsSculFgmDst8GlmfJY25vZ9DyPMbRj9bED2mJK49Y6pUaHP12z0LXbg
	1KnqcErBWbdrq3/U19hJZH33MsOHHumaXFpoEPyMhtYUmHLegYpCQF6uPCmmC32xjKJyXPri1B1
	VYOfPZMIHZdkHsAbrEVvEhYbT9Cr/77kylomvi3lttE4/zMzQtJANStbxxUkSGipHvAxIuOMV6C
	A8B0rsQbDE7kKpB+Dog2ZB6KzHm8IL9waWx/hukeIhVauMoEwJ0UdiO9bRxn8rBsvpyr6fmh2Yw
	pkt7AAQfDYd1pPnxRpxCW8xvPEAoRegusPKaBT701Q6WBuK8HtKcffuNSy6yRem1ROx54dDVG54
	hH2iI2lAhxLa/IsY0U4WC43xhqSprIJZ3Au6SOoNjofGtYawPrNivyuSdwiOm3J7+e82go8eggW
	X+avozmRkhve5CfKCqXP01MzMnoRWvEFI57sqLFETvw5eQqTuO/PeTjpC9aGgj4Z3YiJv7U0FAN
	e6/w9L+LG2hcN9nMMbud14i9cQgSTfkaSTvAPgueirANFD1RdrEjyFz+KfvmCYJ4JpOZ7TolKhr
	EGiGtn3qcI9HBdmEPwVF8xYQ8F/pbnMBWF6NXdVTUm4b8/3Gjq42FFpFAjV2W/Ql7OZOB5quvo2
	PYKs4/TBz3dA3uRMAxmE/ysmKX24akl2NvhRPcs4ZX+xvtx9iX24fmrj66PPLfk1N4szeQUQp5D
	eIBE/KUuNHOJJSuVMPZzuFUo8ZrNtNve00vX6wQGQGIFWcpUVzsl0oYe
X-Received: by 2002:a17:907:3e0b:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c56a35bcea6mr452796066b.22.1797610325168;
        Fri, 18 Dec 2026 08:12:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm277869766b.70.2026.12.18.08.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org,
	johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	toke@toke.dk,
	nbd@nbd.name,
	christophergriffin05@gmail.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com
Subject: Re: [PATCH ath-next 0/3] wifi: mac80211/ath11k: AQL limits per station from its PPDUs
Date: Fri, 18 Dec 2026 17:12:05 +0100
Message-ID: <20261218161205.1403351-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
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

On Sun, Nov 29, 2026, Julius Bairaktaris wrote:
> mac80211 gives every station the same AQL limits, 5 ms low and 12 ms
> high.

Johannes, patch 1 is the mac80211 part and applies to ath-next
6c17058df513 on its own. Could you say whether a per-station limit set
by the driver is acceptable there?

Jeff, patches 2 and 3 sit on the ath11k AQL series v7 and on Jose's
TX flow control v8 1-3, which are not in ath-next yet; that is why
NIPA could not apply the series.

Julius
