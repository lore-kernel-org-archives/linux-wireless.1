Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861801;
	b=4/IWuomO/N/TSPZRs7PwgIRd+uHFIl+mJdlXcCyw/7t4e10FWpoPVL4aytQeRiHLWBdS
	 9DkEp1z4Mk2Hizb9OqNXgujR/j0eYHrMwdfQEYpc5bFJrdaS6DVx90h+G6H0gESDdgAfk
	 VUjqZ+a/F/3hRk3T9JznvDFV/JeBZ3AKiGyiFYgBc/ZUd5siCkKZ4VmVTqDBZ3tNMda53
	 Gj6kA6Q20NHoIoE6sTZyyXCV2WYj7ly1fZ63apPj3ESZZ4lHp7MQA3dgmI/bRCiaJPIV9
	 NFzdeol1GAEcbNqbHPEaCEHE9Do1E9fg1556ShVn82iFAalaaqMqmdIzxmBQLyyU6TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
	b=mU/GiHA27vPt91nO0TPVIWDme7LdRz8QUjavnz4hskJIOvRULKdxTbqKadwBnddYLFEW
	 XE9owtnF6BGHsrICVAIBYZu0X8crLUc7yW19N3AOvigvxBJc4EcVx0vzO1g0mxEVB/qyg
	 GECdB7GLbBqL3QBqU/WpJPGyDa5s9Do++5e1jB9epnrm251ItDqM3A5IvbcNiOpB3M4BL
	 ckzEfZMrerG8c7HmERTiUj3wv+r74ebIWcmiusIUTa2uDuM++a4FRNi9O3zV92+LdUxCF
	 TMi23bx9x1TBJ14q/yMeTGYBWF88tpn/ReYLHkO8Y+UdOf3KLf8/xgTkIwg3RFcU29A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybfBYxfr;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A572F606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A572F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybfBYxfr
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so2644470eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861800; x=1797466600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
        b=ybfBYxfr/nhl2db4mWqWLC4ixuRFs2E+Dn0ILGfDuNQmtFD3MSE9FuCR1H3YuiDv1h
         r+j/Rr9un0FDezt7xQLVY+5CTSM3u5DaEIcpADMQKZnBYppKtTs6QOHXYCvwmPRNjBGF
         mTQVy7HeGQhI4tehrV7kcrO2d9sdvVkQsSDFRIghzcPQEKvEsGQEanjsMX3x4kTJutFg
         NEcZ1obfz62yM6a2/6DWE0RUIJSOSs9QBc5RFAO7glUwnRAy3GRKusTF5lbIgKgm7HcX
         f3nAo2sNE0cQPL3aYKvVl9CL+6sdwKz+ch6Xes6x+913pocdvPt5otAVTNtuMkG9ovR0
         nOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861800; x=1797466600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
        b=2jrn/nujpH/4XazANX8DE5/6NuVgDSzb1xlLq5JhHIgF3oO9gQ5ggtd9+Y3xOGuDUq
         ZqDCwYQQJ+e+4dHm4ZCw6QX5l+fmL6UorlMW4UYkidrXg+FhHI1HzS6v2DiHT9vteuqp
         a4ZHrD9nk9Zxs2Gz/wbXGCRLwa5/3VUnetflEDy6tFUXr+iWXfVdCMvYj7dWaL3Yp/lV
         c6oSfkclsW5TGdAo6okh9xDrJwqv1Rm3E6VxFnN3X1LEMm01yoowkdpEiMhuptFQosb9
         oqBkZikQPO245f4/w84nAOzYTEBYFYhFRjzogk5jAYE4ch3RKMKBiUzEZRxXJP4ftdMW
         a6Fw==
X-Forwarded-Encrypted: i=1; AL+hErGwXQWzwGT2vzS3oopLLwXbBNpy4ld5Z8bFBS4aqIYGSRbsbJ6eJCCPdx4wXju8Q2zkrrXM/GjAkn107QGQJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvW4yVNV39tToZ3lWqGKiIVEnyJieihWf+4DTMBo5vaKdTB///
	bvjvg6tT8+cI/LfYvJzU3rvokP20Z9mv2Ydm4DuBFew+IQmslFOzbMWS
X-Gm-Gg: AZFdTZf2ot1bdOzIiIsP3mhrhO4NyaqsNc+bwlphxUpzSYnp4SljRGc083tj0g1WWz+
	EzuljWt+fAZOnNQ2PBAH3SV2DBI/s6PXV6KT6vzJQt3cDBYR9LsUUTpwjfmwtnaTM2vpndK2bH3
	pQHO7PEgcoNs5KNpzIBhtwOcGbCjpWhM9oS7ZUhaqOXxELmnXZC25PC+5Vt2p/Je3IGJap96e/g
	n9zgkbfaCtw2QNVcEChhyvEk1D6GcSmdmTy9tKspD0cRJJbkXVeUy4iwmk222lmG3ClBi6Rtdm3
	2pcB2IpkSBkVP1dvK1cC2eHil8Bqt1HjJzzK0Lm3dYogKVQOhVy5rGzTBwmzDPBBVDqfMdmzpEj
	L/xbww4QglO1loIaxslR3Iml+bDTlNbwvQ5XoMFOyrcXfj1lRay/wAA7DL+X3Kqr5LM7bQGFEnM
	TZ2i0TY6hBom1n1bOf+F1+7AuPCo9dhXjaJm8IDQ42+XPfgqs1771d+iIw8SW/b9e91sMQsHxtu
	Ss9B9UzCUV47QVdil1qoXElid7htMml1lG2THbMVhoau83Suo1tOqLm5Vy1Lpw3Ms/CfzgjQoew
	k31eRI4X+YI6Qk6T7LtQyBLBzfI8FPFBldvSwbiEpoLeiMbu55PZA4Er75jnahVAbk2Pr2x5Pf3
	VTbwriPdp1PvBLMx4Qo/B7+/xM+q2dnnKzF7l6kJzdwxbve5NzHsF0fbnA677VeVj3mswUai4Z6
	r4Dw==
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr3489735eec.18.1796861799649;
        Wed, 09 Dec 2026 16:16:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 0/9] wifi: mt76: mt76x02 fixes
Date: Wed,  9 Dec 2026 16:16:10 -0800
Message-ID: <20261210001619.110708-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fixes for mt76x02 (mostly the MT7612U), plus one for the mt76 core tx
scheduling, for mt76-fixes. They are independent of each other.

1-2: bad-FCS frames no longer go through the station's block ack
     reordering, and TKIP MIC failures are reported, with stale hardware
     keys cleared so that they can't cause false MIC failures.
3:   rate control probes stay on the EDCA queue, so they no longer jump
     past the receiver's block ack window (large TCP throughput and
     latency gains with an MT7612U AP).
4:   reset an MT76x2U/MT76x0U whose control requests time out, instead
     of hanging the wiphy.
5-7: off-channel scans no longer stall TX for seconds: skipped txqs
     stay scheduled, mac_stop no longer waits on TX pages, and the
     calibration work leaves the scan channel alone.
8:   a failed resume no longer leaves freed USB queues behind (oops).
9:   the MT7632U ROM patch semaphore is released on every exit, so warm
     reboots no longer break the probe.

Each patch says how it was tested. 4 was only tested with an injected
timeout, 9 is build-tested only, and the mt76x0u and PCIe parts are
untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

Rosen Penev (9):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02: don't send rate probes ahead of the queued frames
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: reset the device when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit

 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 11 ++++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 24 +++++++--
 .../net/wireless/mediatek/mt76/mt76x02_txrx.c |  4 --
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 17 ++++++-
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 49 +++++++++++++++++--
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 11 ++++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 ++--
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +--
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   | 12 +++--
 drivers/net/wireless/mediatek/mt76/tx.c       |  9 +++-
 12 files changed, 133 insertions(+), 28 deletions(-)

-- 
2.56.1

