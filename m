Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869855;
	b=o3WpcCKsg0RbHczFgLcyj4lyl5mI/zob1kwk5t6wMF6SOC0fzOW7COTKOnXnM52TwCQT
	 6NrR7E/oQ2G5ysBhVvduuYsaaMo0gkUnKmKBZSI6pnXwE0cazvBGi+JKIHKKCrCadHZgd
	 ix1Jnr+KT4O5sdqZySw0wlCx9C2hugpnz551wjIWcTkYziaLd40NjoS4dLbNy0RV3jD/P
	 VQRB1Z/dKFeMVAmv1nN5PNMv4ENy64wYcx3Mc8zcbIFu9KdrtRUNIJBC4ZVEkdFE0zrpf
	 4zpVxSEC7t51T5mq2dGNIUQiPfiqatTj6gBsYSi+kQlWrS0QsnClfoHP1O8mEiSoVuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T9fe5IdnCmehBvX/CCEMN5qiQFF7NGVQgtuFRTLquHQ=;
	b=GeDnMi8QmlLfpUO0x1J9lOf/7a7vUaPmAT5onAGRo8c48EExFqO5TZoV9Ia3T6Xo8IX8
	 H9n3Ort1rLJZDbF6hrJXq9FlaaUqO7y3yCgJrmRdRAU229M5KBvn4J5CPysduxOMocxGJ
	 xIF6yP+6ZqfVS+T9GE4cTSux2N31jajldBviAqr+rZJV7EcIqD6UrCT9Zwmch8c4YrQ8g
	 6PINc82rH+ndSvHt5UvwHY6y5glYoSEE42nkndnOmFcxI7Wynoe4d6K53b7ZtTIaaJp+n
	 31FsC14teQQX24T+4ES5ExPv/GyNy6xhvTj3Pou3V1qOpn5UpuNxdwcndtCr432s03w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=optictheory.com;
	spf=pass smtp.mailfrom=optictheory.com;
	dkim=pass header.d=optictheory.com header.i=@optictheory.com header.a=rsa-sha256 header.s=google header.b=XzLVCUBW;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BACA606A333
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 16:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BACA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=optictheory.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=optictheory.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=optictheory.com header.i=@optictheory.com header.a=rsa-sha256 header.s=google header.b=XzLVCUBW
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-930c0f9c1b1so629010485a.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=optictheory.com; s=google; t=1797869854; x=1798474654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9fe5IdnCmehBvX/CCEMN5qiQFF7NGVQgtuFRTLquHQ=;
        b=XzLVCUBWzcKUE8FXbeKWH12KyJLeh6+D57akqkV8HJHf8uZ1Kp/5xBFWB7SuOkGhQg
         xO4RMQsyUix+UVbOhcWm68OvueHtGkOZYBYckmm+UM+srTay+6qdL3wxXGDOx2QjTVSO
         /AHLy0e6cXLgh076osaFVWvmsYR+FZ3j5JzZ5CTiGYzz1fTHEtAJenBtDbUKB0m0MJ/w
         V2RRLRvO2wKTjdpf+c4usTuQI0U10zd7jH8S9ohHor2MVTj/VtvAQYQVfk++CnO+BPAt
         Hy2DK4j/lPIFPMdCA5e70K0l03kwiRqNFsBrdS8ccitdyU5MAW3Ra7ny0vxGfcS5E7da
         D83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869854; x=1798474654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9fe5IdnCmehBvX/CCEMN5qiQFF7NGVQgtuFRTLquHQ=;
        b=kTtyeFzOw9XZvL8k69rq1jrJ1Am9hUoc5esooikK/QH9RHiEfH1SYlx6Zr7udWc2kv
         Z5dFf7fsuK5dtPQA/qKTAiWLlesBzsKBYv2O7cx3Iols75nA5uJBXZMfcSSAQrlY1OYr
         wTTGGiunSG6sFpBM6ZtggRV+aMEIJheW8HJ5n2ftr2OeKesO1dCl2ezQnxi1i9eB5q2g
         suv1E+FaUoyUNLVwDBUKdl8UyDqZS+vO8zUdR+7c+Jvh9l5mWwXt9Jvl3GYi98FDov4Y
         Op7Kta16h+GmtA1CYqo1NmlbwmvAtQ0TsQuuL9u5x8y3Yl6H/FC0Hx6/8t8AMjIFNGNv
         OkFQ==
X-Gm-Message-State: AB4q+uG1vdVeS+9jtr6ds8InuI7w4ZTL87eBq4/X8x6I/JrKl6r61ltT
	0fLkErJ0owiwuKbtB5MtyK92wMdsj0J5rYPTRCKtb8PcSPJameUGFgX8rldjhDouPmzxzAFmFJf
	J5ZzcsQ==
X-Gm-Gg: AZFdTZfzYagT74WvZ/mjkdscx2UlpyMSgCl6OC01qr1EzbnXmWBcjKzj7cerBPv1OX2
	vJZ2gzoc5PSJ1J3lVBP3xbWEuumGaVpgcY6fYCWx9xu5siwCfQfiRNdX1g64EtlBDLe7OpElTgy
	Qi+hdvUKMGkq871SQ7fupwneItFdLCEFW+OyKp3xfuzU6NkHLtNYmtl/T0mNGk9d/9A2I9494S8
	nl7IA/vKWY986k1g4gXO/XyzqEvfr5e0mUW6pM0f9nBErRCodOV6nbCaMLgGafzUT0plG2+phhd
	Q7HIsDR6hOGUVuosIfPRAqQNmTBu7BpsJlDoFV7GOAPciXpjhXZO5me6E8bjM8dYbLHhnioBAtc
	YQEpCIB/f7x9TyXnjP9ioB22wBFLNE39wBOUNr89eu4eX1NPeP34DN839RC7991GoImB/QABsUI
	TIvIAhJaX4VnhcRqnOk7d4tMxgQaKmj0gm09v01ErvP8UY1SVgyMTZ2HIIGfZ3ctaP+t7zobUQC
	JJwp+YGSWPJwGJlJKM1tw50m6ePRd3BQZVHHw77qTvoCIro9A7SW5/BPDvqW9E4oqdfVjG46Gdz
	IYyIXyqFIMzabkViHbzHWujhFkxJ/uvSGJS3bhCWyTrAOi9OnlCLq3KlXxcjRrblztBND44ZE4y
	IsusCheBh1oYDdJhdRVsjmvVUNUPRW5A85fJHHXDhNjX3W9Tg/xFqegkMcsGpHHFISFo=
X-Received: by 2002:a05:620a:29d4:b0:94d:6c7c:f9a0 with SMTP id af79cd13be357-951da7dfa9fmr1535225385a.12.1797869853713;
        Mon, 21 Dec 2026 08:17:33 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5e4e:5600:30a1:49f1:d05b:711])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d568sm587684685a.23.2026.12.21.08.17.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:17:33 -0800 (PST)
From: John Beeler <cybom@optictheory.com>
To: toke@toke.dk
Cc: linux-wireless@vger.kernel.org,
	John Beeler <cybom@optictheory.com>
Subject: [PATCH ath-current 0/2] wifi: ath9k: fix NULL caldata oops in calibration work
Date: Mon, 21 Dec 2026 11:17:15 -0500
Message-ID: <20261221161717.86975-1-cybom@optictheory.com>
X-Mailer: git-send-email 2.54.0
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

An AR9271 (ath9k_htc) running as an access point oopses in the ANI work
when a per-chain calibration completes while ah->caldata is NULL. The
kworker dies holding the driver's power-state mutex, so every later
driver call blocks under RTNL, and recovery takes removing the adapter's
power. The trace and analysis are in patch 1.

I found it on a hardware test bench for an embedded WiFi library I
maintain. The test bench is a Raspberry Pi 4 with an AR9271 (0cf3:9271,
firmware 1.3) connected. The Pi runs hostapd and a script stops and
restarts the AP with a station associated up to 300 times a run. With
these patches, Raspberry Pi kernels based on 6.18.34 and 6.18.50 are
stable:

  unpatched, 6.18.34       oops at restart 7, 19 and 41 (three runs);
                           the same oops in normal use on 6.18.50
  both patches, 6.18.34    300 of 300 restarts, then 25 days of
                           normal use, no oops
  both patches, 6.18.50    300 of 300 restarts, no oops
  patch 1 alone, 6.18.50   300 of 300 restarts, no oops

Patch 1 guards the two per-chain calibration routines: the safety net
for every way into a NULL caldata, as ath9k_hw_getnf() already has.
Patch 2 closes the ath9k_htc-specific way in, ath9k_htc_start()
resetting with a stale ah->caldata where ath9k_htc_reset() already uses
&priv->caldata. Patch 2 alone was not tested.

The same oops was reported in 2013 on x86 with an AR7010/AR9280 USB
adapter during P2P group negotiation (linked in patch 1), so it is not
specific to ARM or the Pi.

Notes:
- Run-tested on the Raspberry Pi 6.18 kernels above only. On
  ath-current the series is compile-tested (W=1, no warnings). The
  code it touches is the same in both.
- The ar9003 half of patch 1 was not exercised; the AR9271 uses ar9002.
- What leaves ah->caldata NULL on this bench is not pinned down. An
  off-channel reset is the currently known way.

An AI assistant (Claude) helped analyse the oops, write the fix and
draft these changelogs. I have reviewed the patches and the results,
and I am responsible for them.

John Beeler (2):
  wifi: ath9k: guard NULL caldata in per-chain calibration
  wifi: ath9k_htc: reset with the driver's own caldata on start

 drivers/net/wireless/ath/ath9k/ar9002_calib.c | 6 ++++--
 drivers/net/wireless/ath/ath9k/ar9003_calib.c | 5 +++--
 drivers/net/wireless/ath/ath9k/htc_drv_main.c | 2 +-
 3 files changed, 8 insertions(+), 5 deletions(-)


base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.54.0 (Apple Git-157)

