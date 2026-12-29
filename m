Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516592;
	b=j0s1EhJ60fPHyzOLl3asIpdZl/TU6XbN61ZR9c2utihK7+lsBMiau3AXcSNuxmYvjx0n
	 RB8ArCYhX0oCRnUgP8ixVn8dPw2a5amCcYu0nSb5tWh28yfDw9AmlzYgeoQ4bz6yISOj+
	 twn/zE2hdr1AihfeOH8sq49zi+mTacrxSAyPrf4VJNhNVYX+QBoqslKmPG3CG8QQ97m1Q
	 M+/yEMg7XNKW7Q+yvczMeA63PqHa/1KZjQQmokCmaX6FBR5UYBa3giqKYAoa5mCqCWLWq
	 Uoglogr0Tsdh57HtAKWBxfbkEcr2LL5ZUXSO+T7oMvjUastnXSUkgMtXM930Dk+j+bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TQyrciNT6ut/BXq1gWBVVxisAhaBsz0kyhZREaWW+GU=;
	b=JXvra4u1OYal4AdSul9szjXKezSunuMQ5dBbPkSpfUPyJDMicnvszoi2t+O61tR7Qqir
	 MDeL9xl6aauwamXBYWtsQ7DFMkaCe7r9Dd9GO6ew2+wKjqscePSgFv8Ua0yBzBTnaZV+8
	 h91SYy7AskWJrK4fVDA8ITmJthaGoewHyLERoCAEUBLa10ubk56p5Tpfnz8sxFAVSL+Jt
	 Cb8m7ZsV6BaTJeYq7RFHAjiJUMwsavhmr1pru11dGI1Hi01YVZfrRp5n3zZ06gggVZzLM
	 dg5ePqQ6D0XsrLnOWd62TgsUR56tDfNujPdz1XQg2WCfom+69fpmIh3j6aoUQGG4JZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxLRaslp;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32588606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 03:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32588606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxLRaslp
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so500865a91.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 19:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516592; x=1799121392; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TQyrciNT6ut/BXq1gWBVVxisAhaBsz0kyhZREaWW+GU=;
        b=lxLRaslpkcXgj7XtA/RqCUHqtPpiTms2c7Aexz3/UbXTsWa/UTsFGONJy75h8jF30Q
         Lp2CHfG1lA4/eFbA4dhmBXrMAoOZTTXCKKt2cryajFS+5KYg1+hd0EoMBmEdIhLi0SmV
         dW5sw9uZKqYYBIpxDneKlQ25O9Vt8K6b1guAg6KLyRnBEyn1OwRTHD++Pb+XqT1ZLVQ/
         tIahIT/rkqiKG8ZFJHgzCsibK2kGWECv12KFq0oKiBYU4NAgq+9dgj5Vc0fpI0AMpsEi
         4XcPpRSIY76ijlPN69BCo2r34FzLoo6YfTqiWp4iP9p4yJNNZI2wqz7+1fkUwd8f/BnR
         YCpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516592; x=1799121392;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TQyrciNT6ut/BXq1gWBVVxisAhaBsz0kyhZREaWW+GU=;
        b=a1ysc3YvZkIBaQXNkqzE19KCqD/ualwRM31z1e5NaWwXWCD/XF2+lcaQmjTgkkdemu
         /Sn4xXyWNrSsVQmHbeQW0plYy8MPlW2HLs+fABYE+66sblvIuyUCePc0C32IgSfCs7Fs
         AnzLyGTsY1TsMruU2tbqPcra0oG+P1/MTxqZKgzv+kztSBiTCFgqBvligqbmn1soO1qd
         R1HunH9Qnu76CMwaTusxe8MV/7J38f6oXeKWBB0eSxZjn68vNFv3Pl5Zh/226855j5I6
         jUA73PiUlJs2FDgxpJ3KO7ADMafTyNYGA+89pQiaOQY3EjKDGLkJi7ssWdHUlDQtUPG6
         TPlw==
X-Gm-Message-State: AB4q+uEFfQeQtFZpscvzzYhCYRPvnTE4Bc/llWODbIGunPkfY0abBzpu
	2PYPppEsxqjBHAXjOPBorEkgtFMkDaCcnYZbWMgIsEBGVQ+tVVjfxLqk
X-Gm-Gg: AZFdTZdFIwO2ldB0o9Ijg5Vm02BHOcrJNYQe0yFNDehQ2J2OBx3Q6XNFgEn+0ldqOPt
	ZlbuaVe23U3uyweJ4xzHSlv5OZFdTlzn6ZGk0oMGK++/qzge2T6G4mb0AIYC06lnM9YIh+0onm0
	sUNhoCC7nuaQUkmajQ1bjInSmybqnsZCi9+YCqitmtYPy+Bi/b+NM7UYrXWZw9PkqY70Dc/1q6B
	5544Red81TWsvTlwPwnHYyHS20wfL6YKcrSQTCDhiOon7TAhBor1S8f8ryGtx508BzpmZ8VV1S/
	MznsnHudTKmtK3p6tKeDex4mrdnXJ0xRpLb1EInqdxFFQ2v+ostGLoZay1P2FbF+Eq1rI05DQbt
	mvc3aLChf28vhe7Qrj6UdXZR17TvH46MouE9j7MxiTfz8fOb11DU5I8YTL9HmpdaE3HnbfPkfzy
	DuVOiR4P28FL1aTXxZawvdf8xCWIMUiaAOkdzCfbsA3SJyQz96escfLHyYS+532f95O5q0ftAqU
	m9i8uMxrznbT1HX5zTGvsQXw7/bAsIIYEb8f8mUQmzrinmSqOcjjv3JJDO+OxZzlQ4w68cYXpc+
	1FhsI1ut/Jw4wYeuMiseQgfwJhJVZSqe+sIGBvKC+8Rj2S7gk0KazzIIA85P5r3dhnbo4GDesKG
	2pgzNKEeEvr3hfjaoH0RD0dnuKmYN0SbrS+53qkwbs5Rk6o9oKMQOdIZ57IVrdWwPANCR6J90PE
	TDzRixKL16s9d4yniKzLXC
X-Received: by 2002:a17:90a:e7ce:b0:3b9:5197:dcbe with SMTP id 98e67ed59e1d1-3bbada25d7amr13220841a91.9.1798516591619;
        Mon, 28 Dec 2026 19:56:31 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:30 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Subject: [PATCH wireless-next 0/4] wifi: brcmfmac: fix P2P and management
 frame protection on BCM43752
Date: Tue, 29 Dec 2026 11:56:26 +0800
Message-Id: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGovM2sC/x3MwQqDMAyA4VeRnBewserwVYYHrekWmLUksgniu
 6/s+B3+/wRjFTYYqhOUP2KypQJ3qyC8pvRklKUYqKbOEd1x1rDGdQqYKaNv+pawWVrfeVf7fo5
 Qwqwc5fhPH/AV5TebYeJjh/G6fvZ89SZzAAAA
X-Change-ID: 20261228-brcmfmac-p2p-43752-3d54641047bf
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=1719;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=4lNnZ2wZZbve5towgPkkCOM+2acMUXBt7SBaYnIQpHQ=;
 b=sVtiyAkqtiIWJ2ZvH6S99X1SLVcxzTOrqZRlIQjSAA0L/iDKXBGnbgZ2MTm6bM5sjii7YAxGg
 MQWSnIaIcPyDQ3+vv+t/Ysmjms+riNAlaXudD32om1c84LmKAhe4ZVb
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

P2P does not work on the BCM43752, and connections that require management
frame protection fail, both as station and as AP.

Patches 1 to 3 fix P2P: creating the P2P device, scanning for peers, and a
firmware trap when joining a group. Patch 4 fixes management frame
protection, which wpa_supplicant on the test board also enables when it
starts a P2P group owner.

The BCM43752 is the only chip I could test, so patches 1, 3 and 4 are
limited to it. Patch 2 applies when the firmware reports version 2 scan
parameters; versions 3 and 4 are not handled.

Tested on i.MX8MP with an AMPAK AP6275S (SDIO, firmware 18.35.387.23.108)
at 2.4 GHz, as P2P client, P2P group owner, station and AP. The board
cannot run a current mainline kernel, so brcmfmac from this series was
built for NXP's 6.18 vendor kernel, with small compatibility changes.

Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
LiangCheng Wang (4):
      wifi: brcmfmac: create the P2P device without IF_ADD event on BCM43752
      wifi: brcmfmac: use v2 scan parameters for the P2P scan
      wifi: brcmfmac: skip ARP/ND offload on secondary BCM43752 interfaces
      wifi: brcmfmac: use the BIP algorithm id for the IGTK on BCM43752

 .../broadcom/brcm80211/brcmfmac/cfg80211.c         |  5 +-
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |  4 ++
 .../net/wireless/broadcom/brcm80211/brcmfmac/p2p.c | 66 +++++++++++++++++++++-
 .../broadcom/brcm80211/include/brcmu_wifi.h        |  1 +
 4 files changed, 72 insertions(+), 4 deletions(-)
---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261228-brcmfmac-p2p-43752-3d54641047bf

Best regards,
-- 
LiangCheng Wang <zaq14760@gmail.com>

