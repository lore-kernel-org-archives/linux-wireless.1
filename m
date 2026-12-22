Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977742;
	b=SkfQdaVMQxm3/kBuLAAXj7oIzfxfw7Su0xaBnjNx2XqO4zCpI85reoj4WM9vzqWAeckw
	 zU6I4/N/DCM6fRdnlY75GS4ObNCE1aJGTfMWy4V28EjSE0DOkzVhc/k/mA91YyNnQCDgo
	 d2vqpvMhdBC5GlwvEdjT9rdxGNGLylYtwm2HL0jJkm25Hrwe2HussnIa77hPnfsNvMiky
	 Ta/dkb6d5w2zCQ67p87oY/ljomCGTJ9Pr8UDIXCjFLaeOXMF+Ly7uPqhU5ckxWiOF6Va9
	 uMvOxR7MjHmw0NhH7opMIes3JWLoikBp7Tri6OB85iJ7aaBSehWWjd4FZIAH+7j+wCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
	b=5XeJXeVHPOE+wt7t3tU44TZWXU+JyolBML8CxV5a6FjkR0A5BHlGI0+ZTetcxQunE7md
	 K8gXuitFLDgMZM/gfLmMcbMWVFwsYVCceVQ2SGBwfPmJ03nQ14ZsXbZBxwZClsG3OBbqz
	 6CVSOoI6OK5FdwkEeIIUHUcTx32srU0fHNBHXr3zDbxeAcMdV2wyeXoXu79TrdYWAgli6
	 /S0AJpQQJRljESumj+Zx6aE4arQPbZcRJ/P1X9uUNysjuMAaTh8x01wpzhSPiDvLvkouU
	 u2xwUF6SGRIMi54rlpgjlQVkn4BIUUHEYWqwxNlLuHjvvVb4ebCUTud9smo9ZkeYNPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=c1F8+8sJ;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BE8606A689
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BE8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=c1F8+8sJ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ca0025c1so212963666b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 14:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977741; x=1798582541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
        b=c1F8+8sJzcavT/8NkovU1X6lWJdLOcPmWu8oM+sGr5gCt5YMMETp32CGhPedFQRvPe
         DFNg+grxeLuLoqGmI/TdFF7mFSjlqXB5nMgi3l+jUwC2JHASAjFvM3sL0f3nf6E5qIgm
         WKZCXJ2gQU3jFrlMLaF8Fp+aSxWvDYW1M1CmO1OtAqx9MfAOb6K7y3DNbhZWBORep6Tx
         Bj8whWTRAWyXehgIdL8vDSx7zc3gpa/VQpz9mETm58/zQamKE/Y1zuikiz8QAbibbU+h
         9lvSZBEXLldJX90QXT+nBNDh6m7oiQ7JEPYualF3igXPCBb0DjC/woVvUfkm/Hz0aE46
         xyYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977741; x=1798582541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
        b=uBWc7BT1srxTnusTRrnfmnyXQWeGp5QfCHBPCY4WbVmvjy6a6y5x5pfGZ0Ii3yve+R
         twKlgNYczuQQj4pn/e8bPOGhWjZxk6N62dyPOAQwwFbpj8QNf/zXXBNuT3F6pW/lKByd
         OnrSoeC6+T/tftonDwXeOIkCsHUJAtcI1wIo46OP0wcir5th2+bb7jN3/4ndvT2N8Mbt
         HHi5kYR3BENtWOw9wHsMsELfughwmqMQ07BJa/x83hV/iWD5a90v2ZLC8uBgB0CynSh2
         nkuC9qJ7b7RlHnOrxzq7h9uITD7tRcx4ifa+KL+r+yKUenzDShqrgJTCHdnID2lotLAW
         yvwg==
X-Gm-Message-State: AB4q+uG8W+jngrAgjzl0gG2GqHbFifzf71CxmEYNVtpGzNV9AbMN2SMl
	XBQoUdcxJnlPAi2jOHptr0Za6YjGiSu5U2ndMMXF/aQM808BhuT+8R/tbbQV/YkVXw==
X-Gm-Gg: AZFdTZcTj1SFE0OraLLrx2fDK7Sd+URyNik3TlXTsCCe86C+beIKsL8Fv0bbBJtKfq+
	gfdVKDlzvb+D2UIsIgFMl1dG/qKWPTNEmXRt/6leBnBsPZfJwf8/bd/7CsEwwYb6Hvw/t0jJ/ha
	CtJYfHyHOWVkcCKv+jCTymuu7Be+89729AL8E6+YcxUjWMDZFGo5FrwwV4S/sO3+1KDSuJEyXWN
	iOKT8Rp3iLsTESATOxmsytgN9cpB0MutVWTTwtk05VHCe7IvcOQS6SFEREvb85YLZxLHE21jYva
	bborOAnpsG7Yn2KpwqE5W/ma5YTCEIm/kvX6tDSKAutB8oribf1EKSvEzI4ZsnXbvNuzjgyZ36x
	mLsU4z+X1ImZ9jyoyz6d8qOdZ1cBdYZnpC8PGHZIYce1YTCB8fYMa/1Up3opmHnKMms81HJCL/d
	CAYr5H637Zmi1/ua5BRBvPGLGZpzPtw3WCH+yt7nIRi4/VwDT9nHrHgujKLBH1o6ueaMB1/Z5UD
	sgdl+KBtuEGEnF37cdinvt9y+4d3rvS7JolzohoS7LvxuDy7/K0+pM6Mv1a2Bo8PaFQ5oR/EG+W
	6E8aQgRuxuej12zp84Ha5C1M4I+ftedL254twhegUPoqdfBYWhxGJJk27rEPzFJTqdiqwsmsfH4
	U2RppgSD+hEYHLetzbWKL7SPWzypVuUdpWaqrn4DPnDaxtJHkJ+Wstkr1tkQxOCg/c2IpUICP8x
	VmBqd+OtBcAOd3/KLZRFC1IPChRbw97ELJZWSEsfK0J03OYncKMYD0HZSKRTzEVKHS15dhEpYJ7
	ljSxnd2ZjhZgL1Hejmlt2bbMbwH/vFs3HCZ3IcZ3G3Z9d44hAX3GovuasPSk6hJcrML0OI+5saZ
	j6E+5gKq2dWfpX90d0TCe3YUpPK+U48=
X-Received: by 2002:a17:907:3e99:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c59ea7d3b51mr270071366b.9.1797977740717;
        Tue, 22 Dec 2026 14:15:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 2/6] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Tue, 22 Dec 2026 23:15:31 +0100
Message-ID: <20261222221535.3685834-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which is then charged to AQL as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- No change.

v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0

