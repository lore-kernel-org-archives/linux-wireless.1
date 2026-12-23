Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033271;
	b=WxltMROuqAuR1iyULY9GFD06xbUlV53cZcuAwcym2FUHCsFxPvVNwWsUtbggBTLuIRP+
	 CVGbaMwc1tRuz14GJLcdPxOnWG78XNnIz4XCxc7eIISo7zOAQfMngrRPkGZY6Jkupp/Xg
	 skfV7NV1+rHCXYd697bEcrIVUYS6PQCww9X1IRwMTjIzz3sbjMJwW2nt/89M8bOnj1tsI
	 eWGyM62h3zsInldHTnNdotVEkH20ah0hV2zTTDsDiqzkR4DJNJuDzPu3TaSjaQHxYmgJx
	 HOmnAqOCVN+aCwCT+SaaEMCvHzLqq7cLczP00d4381q4yeibrSeRR24HY/A7zY/eXhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
	b=ZedT+pBAh+RwRPAd+wLYQunhTcrM9vvxWsA5uiTlvAjslOx2vidT89iDi+hKy9vzqIL4
	 BCzzP19kzTaiJV1zkmetjF8JtamLQwF/5eF/JMi7bvb3IcUmMXKHOHewWE+sYlSFyAEMN
	 YF9MqWsOv4XPBS9efZfwyilXsN/kFQtzY94Gf9pqVqntTv8vFUm06szwu76sEKMxChCHp
	 eKGwUykiAQl+sCg8ULWU509ORN3eSts8pqpimhcFIQ1qVKjFkQzZrejAF4MhVVk0anPfa
	 RTq5vrwq308+K8NkO+Rqyeov8WfQTuphBN5QbKHUK/l7Iz5QSuhHP/wwUoq22z/Wf/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qk9MM5Ws;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D723E606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D723E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qk9MM5Ws
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so1631162a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798033269; x=1798638069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
        b=qk9MM5Ws4VAFHyZPVb8/jFoI0LRyPLpsBYFbuvDw3sd4WxpCrVNHN+nVvmFV6Weox1
         rJQlkWJEjVwq0i2P16lJGPTNxpH/4XmeGJGM8Mq0MPUpHe2gm9u//y0IsiUOhinRjFKl
         0CpH1K5B3TYruvRqnJrmX3bhtjOnwuDccpCGw6kKyQi1ExQzTJB+lHVCzjIl7AdyR2YU
         fOXUvYaopr7nUv7QabRzM0+kkCauH4U7lMoqjvL1fmiZgNQ5E1nzjQPvwk1KaqOavIiP
         F3uI5mPCUe9EUeWhZB7kS4rwYgZ78lPfBNow28V1Q71Mx2a5TWlj+BWSwqoSKmKkIVY/
         UEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033269; x=1798638069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
        b=DgqtGB7c3P5CCsjzuujJT7/B12c64Iwi/1OfOPdaARGks0k3/vNigBkdvlUUe7zq/O
         Y8fM3Juh0nv06rV4rq0aFWGqTlQpeXEmeXy/K7V56eQ+oX2D8EuFxHcGw4tFrKLog4pY
         NzOniM4Z9rx0ODEX1Fg0/W6bQOyKwG2CyC8xGA3+j4eNTZhwOLT8N3oAA3PikAHJPlTg
         T7shxxw3henXp28NdNiu9hhuc8EBb6BoIk2oVZJC8x4gFBa0nJfc0yOO8hl6ut7v/vdV
         shdgxzM/kPxHuC3sJtmLX1N8Gt+aVEiXSD0eaQxLt8IO3L2fQOyD+kJuYb/Kk20xEZl7
         Rxsw==
X-Gm-Message-State: AB4q+uHV2e0JvgZiFo0ozypY/1+hEacuvPEofpDCENKBBqZG2d2HOb43
	FAeyuctTvgECtG2gjBAeJjs8ASaMpyeULFv3qonteUdboU1hMXVoSnIqRFyE1kULFw==
X-Gm-Gg: AZFdTZfB9USOOmi0xJPqnuI0h2NnE72IDuzNnF1iDe4ybLu7VeiZjzFjLoronkKRRR1
	1sL9OZkna6zikG/rEew8WM5AFE+OfkRdVtxb7podnAECjGxiyVtbckXbN4MMOExd7ma9sZvEjMu
	M534wVV0ytZAAHjMpU3Sr26/mRVCXfS3gcLzXFgqbibG48QzZsUjLP6mm4kdDluYAHGtZhf6nMs
	FkPGvkT3ZVq1k/UUnr98VNC18g5e+jNOrPR8Hi/yrDwVVoZ9jjWemvyesQcMW+FkitviWU4Xbzt
	M8P8BsGjjaJTHs0gIprucpXTZd8Xi6D8HoMgIHcNa0TKSWcUgcAavWShNuQvyUzrL6rp583RUFs
	2QPPn1Kj/g76M3V27TGrqVzY5cAzgBPs5FZcNYZXVuol4Unasb3c2l3HmCeM67ADhv8euGlVbDW
	nu7ZwHNP9yg0IzPJnyN+5SjR5q6LxLUEj24WVJQibd+om9/Fwa24+9nsoER3RfKFuwEyAFFHEbb
	PvRC9CaxgxFV1ORWIBp9fHsSxag24l3KGWdlYX8uPUkjNByXm2VJJkMM+DtzqHVRH2zPD0pQcLG
	T3/bf/TBvH9v1M1oy3BR1JIaUskkLAx9DOyJ0GVqKaaukNOJGLUwoEM8Y3yw42qcwNz2g/xfoBX
	+dTTadqU6pwd6YgaknjTVe6g6/dHXMX4+goVv3nqaVdpKGLANYqhrmd7NIv8QQ+3kMwJXLBrRPr
	NCqltlWKZt3ycrQZoy8OD1IMAlmksJyu16Tt23D4QlLNMTKo1Ipzrk6e3cyjXNoeSl+W2Rlbv+c
	+9a/W9Snn/hmrPebEVxLDmOyMOn73LCmLFpJdj5RecjQ/emb6F+c7umgEqF5EFt4Zr/aqBQb/9h
	MQIrk9OhzwdKZHTmDn75sG5HMPNhFtcyLA==
X-Received: by 2002:a05:6402:444b:b0:6b7:f00e:5e56 with SMTP id 4fb4d7f45d1cf-6d2fce4bbfamr3413303a12.1.1798033269187;
        Wed, 23 Dec 2026 05:41:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm2169518a12.21.2026.12.23.05.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:41:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 00/12] wifi: ath11k, ath12k: keep settings over a firmware restart
Date: Wed, 23 Dec 2026 14:40:54 +0100
Message-ID: <cover.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

After a firmware restart mac80211 adds the interfaces and stations again,
but does not repeat every setting it passed on before. ath11k and ath12k
lose these without a word to userspace: the TX power of the radio, the TX
power limit of a station, the rate mask of an interface, the 4-address
mode of a station, the BSS color, spatial reuse and TWT of a BSS, and the
SAR table. 1/12 to 10/12 send them again. The 4-address mode is for
ath12k here, the ath11k fix is part of my AP_VLAN series [1].

11/12 and 12/12 keep TWT on when a second interface of the radio does not
use it. They are here because 8/12 and 9/12 send TWT again for every
interface.

I found these bugs in a code review with an LLM (Claude).

Tested on an IPQ8074 hw2.0 AP with WLAN.HK.2.12-01460. With the TX power
of both radios set to 25 dBm, the firmware reports 30 dBm after a firmware
assert without 1/12 and 25 dBm with it, in three asserts each.

A 4-address station on an unencrypted BSS stays associated over a firmware
assert, and 20 Mbit/s of UDP to a host behind it go on without loss.

  TX power limit   signal at the station   after the restart
  none             -14 dBm
  5 dBm            -24 dBm                 -23 to -28 dBm

The rate stays within the mask (VHT-MCS 0 to 7) as well.

[1] https://lore.kernel.org/r/cover.1797994692.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (12):
  wifi: ath11k: keep the TX power over a restart
  wifi: ath12k: keep the TX power over a restart
  wifi: ath11k: keep the TX power limit of a station over a restart
  wifi: ath12k: keep the TX power limit of a station over a restart
  wifi: ath11k: keep the rate mask over a restart
  wifi: ath12k: keep the rate mask over a restart
  wifi: ath12k: keep the 4-address mode of a station over a restart
  wifi: ath11k: keep the HE settings of a BSS over a restart
  wifi: ath12k: keep the HE settings of a BSS over a restart
  wifi: ath11k: keep the SAR table over a restart
  wifi: ath11k: keep TWT on while an interface of the radio uses it
  wifi: ath12k: keep TWT on while an interface of the radio uses it

 drivers/net/wireless/ath/ath11k/core.h |   9 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 188 ++++++++++++++++++-------
 drivers/net/wireless/ath/ath12k/core.h |  12 +-
 drivers/net/wireless/ath/ath12k/mac.c  | 144 +++++++++++++------
 4 files changed, 258 insertions(+), 95 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

