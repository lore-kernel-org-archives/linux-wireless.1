Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963346;
	b=hwrZfv7wYxZEG5yTQFiTTyrDDKUvXujJuR0faJL61/Ml1yJF1+lJTN2vlg/MISYMRj1X
	 vVBPwF5ut2HwlVEX9BYJi7UQN2nrWowwtt8fQ+nYMHEgQu/mmJnxg9kdKAQlujd2yXH2H
	 fVJBhASsyj1a585ZHQT8Z7PFIbqXES6u8xOs18HXSAh89ooH3Qt2vYwk0Eprj8A7xQy2f
	 j9pmOGz1q1A2O9Z2hYxZACAinvnUzHjE/tm6YgIvNtDw46N3/evy5ZmdZeuYsL/rmBf4q
	 08Rg7jovQOGdvqY+GlsnHU9W0UuTFZq8GupWLecB/myx9Jqgx50YBX6fs64xdyv50tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=;
	b=PD2DC8PaWVGXorgGO0QSis4cuCkBnqAgX7dsrl2h3KbLMw37qXkpkn/t9gjPlXMHGtRL
	 FP7Yjxb0oUjyFHGNyhCT1b+gndkWrKpbigTSw7Djs5aBXo2JBnUqB1O8cQJlb8plfYnmW
	 gtsBqLGbv+Ye0Co4cFm4eiEI1gmivMvsXxZzl/YzxLuyXTMvG8MQCjHvpDPXF5mjWUK3j
	 4pqJtVqq2R35YlCKdAvuVo0b7IHPf9UbvhbUUXBor/YD0c4jVeqDH5AfciNFcg2/aoNCw
	 +QuBgxPLeJHzwsidJhY/2hUJKXbAEwPvNwaCY0ppcms1kdDqvTsAhDFrQuCQizXuiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wTUJSa22;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B276606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B276606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wTUJSa22
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a1623d0so1147983166b.2
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 06:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963345; x=1796568145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=;
        b=wTUJSa22jZzWZPJOCRsqpnjGhRb8m3rkDxyCpmakpcy/lSoxviA0k+9okWoadDn2OJ
         eZ/cMvFUC83D0gUN7RmVZpdX7u8k9G8PSMTjppxm8FembK3ZZMqwxQ3THSNd9DL90pXs
         sBUVxjk1Sw2GKbX4VxBd7TTTM//gn7YZmTGFKA4r5aRoyJ0ND1SRy3btMnmOe6Y1cIjc
         5EQX0qWUf3Fn9sIAyVLdGKW4ykbwk2M8AKkpUvS7wc1v6oHLhPX6gcqPnimBN7iz/L5C
         YQYVuQ4/vLggtaXGhLuPp2KsK7o8QI2SkLp+40GJaNVLhCr22kZRsTo7QFMtOqgvKAZm
         8EWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963345; x=1796568145;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=;
        b=WxF+Im6BVr2A7L5bol8+mrAbynmP7KDNDG5bUp/r0TaNDCC/WjHa/51P6tRAqNHsM3
         YqGd5DD+qhubxlq19W2zoENk0/NiyDvbTt4E+z/IDjTETJU83lr6Qy/XPN277+eorMcx
         SLhqgZKavjZQ03LrMg3rnzq8oz7S9g//lT4GgrykeQpE7uGnvkc4vvoweTwAKFTWgS39
         yx3w7fuIc1Ma1pFaEOdlhz8NHrRu3b9vCo1SEc4cxhR47BJgJ5UHTyXaVYzUECgn6OK2
         AKTqetpOjlg0gUDBx0UWHRbCjxuIf1XY+5rSAhHg/2SsyGTTLDBXARhqGi9topP2dEAc
         vvxA==
X-Gm-Message-State: APuU4Z9W7Pam+0XJsL68WwSAF20DDg18OjWrQST1hv1ZJd/tRJSf92s0
	0sG1NAD2TCFo8qQe8LjgkCUk+Tfj09+jeGLBunxBVK4/ajdxvurOk4JpqJRstA4iZw==
X-Gm-Gg: AZFdTZfEohq55TSvjXUoDOVcN/rdjq6wWcXg+KZFZwCXZe+kEuZWCWrrf7l+wx421dj
	JwiX6Ec1zHGw8BhQ/sLzqNp6jc+AcTVLAswtfIhz520lsrrtibF9Z2cUpr1C50bKq8WNGleMQI6
	sBALtXvcpE9uv5qfQLlqxYF/UrgC+bLAp2eW+GHNH+X1F9PQ+rZR1C4hT22NraOZAcSrpAxUbGL
	mHMFJuabSILeGvVjr+sCECiiLWawY1bUatnyuVDmREfN+poks37D4lROeRsiHD/uYncksLbYSnM
	qBW58ZbFvMZe7/Z3EEyh8efd4wQCGzfRTJjZzHTKzapqHH/SxpVdTRkxr78bhpDGc3s643RAtg1
	FdlpSBYTS9FU90+rIHK9+RII6HpYPKP9PUxteGq5GzN6X3SetcyrJ/dThx021SqJ41CnJ1cwZPL
	A1zp1DM2uwB76glwEGVKJ0e+TLDcgSirlgzRkJcDFGNG1It2rwB5jEPvKq6KHt4jGXaLB2T7LbC
	xfPS0z6v91A9t/newCTk27Jj3//UktQbP+iSP+BShnYV2ed332zScAemy+ldXHHv3eaDLCMrrO3
	/qH8sJ0mPIE/xHM2OOL4MdBcITkkzH1ksR+lgSv/kt7HAP1pirS2IpazvoJwxS4pMIQzRWAGE2g
	N+0Jwd9cP4MoM9Bsln2Gc7RNvouWMfFNt24clHB7FKE5Ex5uF2MO/mHPBRl4Ep7qjY9uokN4ui6
	9sz+eyb2aZM0p29Vn+RGNOQO0SxHRhYCbCn8KVV79t2cmavk5sogCJHThkME/gHdNhJh9DTwjse
	0hSnuyZzsoy4BuDjVlf/fIu7SQLGGqYCja2n1ANdcP8H8wQkf1noxjggzs1jfsOteolRHtNpcMH
	7SHbxfWvZAN5
X-Received: by 2002:a17:906:7fd3:b0:c2e:4292:d268 with SMTP id a640c23a62f3a-c513a5e272emr1895956766b.16.1795963344494;
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 0/3] wifi: mac80211/ath11k: AQL limits per station from its PPDUs
Date: Sun, 29 Nov 2026 15:42:16 +0100
Message-ID: <20261129144219.1443259-1-julius@bairaktaris.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mac80211 gives every station the same AQL limits, 5 ms low and 12 ms
high. On an AP, a station the AP is the bottleneck for then keeps about
12 ms of airtime queued in the firmware, and every frame to it waits
behind that queue. What the firmware needs queued to stay busy depends
on the station: about two of its PPDUs, plus the airtime that waits for
its TX completion to be reaped.

Patch 1 lets a driver set a station's limits in mac80211. Patch 2 keeps
a single low-rate PPDU from setting the rate mac80211 estimates airtime
from, which made AQL charge the frames after it many times their
airtime. Patch 3 has ath11k set each station's limit from the length of
its PPDUs and the charge per air time it measures.

Results on an IPQ8074 AP (firmware WLAN.HK.2.12-01460) with one
station the AP is the bottleneck for, under downlink TCP load: one-way
delay of a UDP probe to the station, 3 interleaved runs each, on
OpenWrt's versions of patches 2 and 3 set to this series' limits:

                   Mbit/s   probe delay median / p99 / p99.9
  default limits    83.8      11.4 / 25.2 / 32.6 ms
  this series       83.7      10.7 / 21.1 / 24.9 ms

p99 was lower in every run (20.6-21.1 ms against 24.3-27.2 ms). The
one-way delay includes the station's own retransmissions.

The series sits on the ath11k AQL series v7 [1] and on its base, José
Ignacio Tornos Martinez's TX flow control v8 1-3 [2]. Patch 1 is for
mac80211; 2 and 3 need it.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/all/20261128234039.2255455-1-julius@bairaktaris.de/
[2] https://lore.kernel.org/all/20261021060725.242681-1-jtornosm@redhat.com/

Julius Bairaktaris (3):
  wifi: mac80211: let a driver set the AQL limits of a station
  wifi: ath11k: keep a lone low-rate PPDU from the rate given to
    mac80211
  wifi: ath11k: set the AQL limits of a station from its PPDUs

 drivers/net/wireless/ath/ath11k/core.h  |  38 +++++++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 127 +++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/dp_tx.c |   2 +-
 drivers/net/wireless/ath/ath11k/mac.c   |  47 +++++++++
 drivers/net/wireless/ath/ath11k/mac.h   |   2 +
 include/net/mac80211.h                  |  21 ++++
 net/mac80211/debugfs.c                  |  19 +++-
 net/mac80211/debugfs_sta.c              |   8 +-
 net/mac80211/sta_info.c                 |  37 +++++++
 net/mac80211/sta_info.h                 |   7 ++
 net/mac80211/tx.c                       |   4 +-
 11 files changed, 302 insertions(+), 10 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
prerequisite-message-id: <20261021060725.242681-1-jtornosm@redhat.com>
prerequisite-message-id: <20261128234039.2255455-1-julius@bairaktaris.de>
prerequisite-patch-id: ff44eb6f1d673e75bc013e3ffc870d7d30252c17
prerequisite-patch-id: 2cde5e2a788f79e4b8c858a60ec11cd120b1b97e
prerequisite-patch-id: c86d3c9047c851f45b5d46398850c9d810d82258
prerequisite-patch-id: c3c9a2d5971c3e294bbef307df3befb0ff6678fd
prerequisite-patch-id: 46edfde76690d68785bc79ce81641524dcfffb4b
prerequisite-patch-id: 013f4003b682991301e1f6e4c381b30ba7ef38c7
prerequisite-patch-id: a3d4787acbb5c0739313b5f098bfb19add947ba7
prerequisite-patch-id: 0118167889d6928ea3b7922b59cd92c629d8ee1a
prerequisite-patch-id: f04db5549c465332f7abd795b0b3ed0984ca3444
prerequisite-patch-id: e4fd4524faccfc5c605a649903acb239d6b0a1dd
prerequisite-patch-id: 46dda0c1aa2552cbd23ab02fc8478d76bc8c8e99
prerequisite-patch-id: 2119096a59fa9de3cb57d63d6175874715068121
prerequisite-patch-id: 9532ca6465e7ec842bfb9e1e515acfa1cc49e860
-- 
2.53.0

