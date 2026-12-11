Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953783;
	b=ST/ON2IZ0dDvrCVW0Ju/KK2tWYs4Ml2UxjdEQiuPrqJC5Pzjvvmg9m0o8e/kMA/W05kv
	 62j2s06K9FebYcAMpvUVPm9f40k9CGo/3qDvAfV8J0sPwg9mTHR5RlMxN0CQ7vXiBnu3a
	 pvTzLMvSOgcs4ueZ9cdeo8/Q5zKziGn03uRiOUIAfLGiu4ZUmYSWG1LNqNKbsFxJiPPW4
	 nKatSLyizKUFN0DFTCo+mJVqf1dsBJJxDdzuHrtT8SkPcHhBtwf5tUpoEO6yO/TzqiQy5
	 cknTZTWRNWIo64nM+OXlyPG/ZKbKRCO81h0TsFeJ8VzdtdUA3YfstnV4ADl3Q8vPt7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gcRhN2glJ4bw1x6K9g3++Hq1Kpp8yQodevbof4ycycU=;
	b=v8TRdr2ICr6lsD4DR+96aObROBOz69AvCMe2ncdkwUUbIFqn+g6mvNh5TE0KRjsa804d
	 nKyCqpdIDvwwkzBlSW/OJ5Bm7Bj6ApidSbjFq5MwCBL4OZteyJOXtDAasBYn/AAseyFwb
	 l147BvQVr1O7TltCehiZ28NNciBxbiiVLZ+f//9UGr2eu+ZsXnZyzAFNZv+SA2tF6l7PW
	 XTH7qtZHt3/k697nBF8wwMxO8cafaT7KIImxL+1X8HyeubZlcHOWTrbHi6IjxGXydF/Pb
	 n4qOiB3pKLs0MMIApEdpUjbFDwCeKs875ogjvPeeT7cxxuoP40vsO5eXkw97F/tpjHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tx4sEz0A;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748D0606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tx4sEz0A
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1011327c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953782; x=1797558582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gcRhN2glJ4bw1x6K9g3++Hq1Kpp8yQodevbof4ycycU=;
        b=tx4sEz0AVPBtrT6Bg1FzaJpgNtQ4Yx4uDzgJBMpv0rYLNv9YR8rGCc0DdynzXUEgu1
         LvBglMVEEVIOpswAg4EFhBTy9o2I5NZBQcnOj0RU9YpFV8SfXjC52uwPPLQHOsUuxnyL
         NIbxO7bOqGYnLkF0H4ojo6jH2JJ5b1sPhrVPGEZZ8cW5YCQ6zzOixcd+QHN0Dl5TDr3E
         WZ9t0/f7mMQL2+2UdMfwAssBwTnnVLGKLOXY8HwwFWbmpzY9PzajeC9f9vHrr3YClk3o
         O6u4yzQj8caYptv3SKgLbX/oj0fyjaa+Btzk3QWI3f2AqSP2WZLsivLB1P3/mngLl55O
         PtMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953782; x=1797558582;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcRhN2glJ4bw1x6K9g3++Hq1Kpp8yQodevbof4ycycU=;
        b=q1SLbZ+uuPKwJTl07lZAzhDbEQMK2dZtgBx+F9Ok3JOIzewzIt8PcQ5wLyHIsasXsX
         UTTGgIcHoggfBwSoHxCHNQ/KnRW2IOJYl5urbKXkN9ZnsWtKMgIT+deGGlpH+P2UVI0D
         tE3mnUgv9dv7YPo99VCGeDqR+VSPig6UNb+3o7SYoi6IC+jXTwflCHpTMdWi4LrzglbN
         tHpAthgZrj6LJcqAjeJB692wR32/QzOJtxw+V5SxyDj3+TTsiY9cE8oSpr+sY0KGCGPa
         22ImnRPw5G69IAyPx1cS4jFOlI1d2dzR9iCxZtepdIN+eeyHkM1Svzd3hAcRU1mzwNWa
         DPFw==
X-Forwarded-Encrypted: i=1; AL+hErFbQUlCSnNxsO2n3nC5z2Vh9uLXxMdZPinP6IrnlrFlufHBTZqTgP3MrxoEEo9rEI8lUqeYBM5UGC7pV+N3Cw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NeLaroOcXfi3EuWxOSIy6qQwJ4eyYyEmQoRPI1bZiabPd2fd8
	XYg2KQYTHjEhUE1E4gq9tpxkOwviAfGDlBLp5C4vaorUUW6lLRhR6TDd
X-Gm-Gg: AZFdTZdD4hV2pttwHV1vCLU9XxQinHkZYcy5WMhcy5EaJW5ekyE49Cs/7mKyp3toQL+
	Xy5unmSx80IgsFWHxbXGRCpAT/3zGpXPxcYuR0n97dyGG1oAoAQRo948Gt36YU9cuYHK+CpOeKM
	ENOw9RBNOCC/s2s8/cDKBxSTlxDdHI7C9DjQP0wJ7KgAPUlInd5Crbq0+2D4KCTf8ZuNPc4GzGk
	gj3Q1XvJfyTpPU5HTLDljRrGqPaSJjwymtTvlffO1BPhGyVbcZi3t3tO8iPatqwAFwBHxasShKT
	qhjfme6mHhx0GtYXzW26A+tQm4hqxctpm7h0gUxDgqEgg9McdICiYdRMaKgrv7/V19kaiTBbBZG
	VJIUQzB3Wc/ty1euHPJ6+hv9UkxL1uC7POPx5eKNVgT7CVnMHvthT+onhVzmOaKPTqyfCuNuTKh
	/lfvbXT+6q5Ow0DF0cCrIsRjDLoaGcn9VCZhHkDP1tHexpgxtOSdB/Wh/oVcpITvXe/iuiwdWpu
	3Q4t+83I6hYuwamPgJ1sxBp7opN+0ErDh/Uqz2YjsSJQYCYjUiO5NyUiv1k4xppE8qafcRleA8n
	okhqTnhDofvrib8emns6O3gg9Tlv7FGC0f7o
X-Received: by 2002:a05:7022:b048:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b614dd0b97mr1133118c88.21.1796953782466;
        Thu, 10 Dec 2026 17:49:42 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm428363c88.5.2026.12.10.17.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:42 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless 0/2] wifi: mt76: mt7996: harden TXFREE epilogue and MSDU bounds
Date: Thu, 10 Dec 2026 17:49:35 -0800
Message-ID: <20261211014937.2958293-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This 2-patch series fixes two TXFREE completion bugs in mt7996:

1. Finish partial TX free batches at the end of mt7996_mac_tx_free(),
   validate fixed-header and 4-byte word bounds (including v7 lookahead),
   and fall back to allocation-free skb_header_pointer() reads on
   fragmented TXFREE skbs if pskb_may_pull() fails so trailing
   completions are never leaked or read out of bounds.
2. Bound inner TXFREE token processing by the MSDU count advertised
   in the TXFREE header.

Yanghan Ye (2):
  wifi: mt76: mt7996: finish partial TX free batches
  wifi: mt76: mt7996: bound TXFREE MSDU processing by header count

 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 77 +++++++++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 58 insertions(+), 19 deletions(-)

-- 
2.43.0

