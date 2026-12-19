Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639555;
	b=sef34M8XyVW68jkA6ohRVP+sehJ9LZXpbVeICC0Wyxu/oSJmbtas5i/840JCcBiK/E/i
	 d+DRqeOpoxNO/AUER66kMK8xXHq9sRE/LMo2MpLrimB3o2mgQcpS/biJm5ExVRhPW4Tnj
	 Y/WEQlVW9H/KglS7JzZidOqr9XSrIQjoTLadec2A1grYL6iN6w7JMAMzHAEtggdmMZxgi
	 7MSy5mIZ6HalwIa2vDnBVWRqqtoHA+b//+JMPNNoxHtPrL+bkW5SFUIAgeDZogJ+A6rWp
	 BjaNmJJgDVvpuHdpHzgYC4xX2qtuz+IDK0H78J2kzuuE8N2IiSiRgZVdd90rfLgNoBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZWd3HJO+A0I10uC2N8DkFoKtPdpZbL/xOAkYrqaSbso=;
	b=1+6A2NQ21Zooj729JFn6xXxfBix4XwoNjMreGxHEP6UMC/fhh5XNByqbZRanLOhNkdBb
	 Po5zF4xmh5cUw6x4mvDxj9zlFka0iIgDwPQ4AQKgmLwymFokWj9bwrp96Kb64dvjuMW+j
	 09DPirH2Hn5Pi3bape1iKd1LwqTmTcAaRKgJrqMO3dVLSd4LCevnpW3rpnJwVzGtRbMhy
	 6DFTlNPGBKYRdWypxKB0+aqy5v4e1j9w8kPgExwkWjcMZa3kqxX03ZTcxDFibduO20yXq
	 c3C93PFclHr8eh7AsGIdcSw7Ri6AmAWykZ4H8Xh7RqgtvvZhtP4Lw7XigK3I+vbQMGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MYllOEs5;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419FE606A32D
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 00:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MYllOEs5
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso3523478a12.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639553; x=1798244353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZWd3HJO+A0I10uC2N8DkFoKtPdpZbL/xOAkYrqaSbso=;
        b=MYllOEs5sAske24jiROMNyL4u+R2zSnLq0ktXCVRpM85fsA66HzOdrlYhQ3SUwC1jg
         mlaYoq0xHiZa4LM/fV1UgRcYD0kypdI7jxTnDQjqSzakHBq1/LU/q+1GjLH93eQ2AxcH
         jhHrVxDg5YsvfOZLQ0VXNTq/29EYtFgnaUMPqBRAhNDeNtEeTWCGq0sk5EP8mdf/di4F
         3gRs48cDdzmhKg4x3PaqqlSsrygRj+zCzJOGRIrjOQ+jMlcbIABD1PlF9GqCbMQSAqUd
         RLoSCTccVtIx1pBoAV5lPKXCCDajizVJ/Cq0wGqr9DUg1cyn5JTgiWkeQmPTkom6hBYH
         /PnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639553; x=1798244353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWd3HJO+A0I10uC2N8DkFoKtPdpZbL/xOAkYrqaSbso=;
        b=FPfvpEv22OTR6ikZ6p+uX/R858V4EUyNaYnGezzbzBvzOTAR6Kcu0x/TpDZLtZ+7TE
         +Jkf7HtZwr73kUVhBbTY6fvAb0ZRX4EBP7AFOr1WfvVb9MZPbaiadI+yjz6ihjOxFgyk
         NJLi5IpVdmosgst2lWSLrR7xzxI0gFReI47EvUpYnprKuDsWcnAJUNHmQ+X9IQ9cSpBu
         HHLPjckruUayx/w51Q9LaJxM2FSvpl390cIoTV/mIa89oGe6vsdp/Fkm42MTS5+8TdEj
         lrQ6ikxWtXYyg4HYMMBXvckHyH+ycoTNV7okRjwUPTIqtGVKSNHrno8gnQjRNmW/EzWN
         C2tg==
X-Gm-Message-State: AB4q+uFofvbmcZSg0RFH+Kn2bsCPbTkS8n4tbbn3X3SxHjuQKp28ArK9
	ouBVcbhFNg6yRg0f3fggzipAbr4fFdqvxTVkiRtNzZVDJiuVft0Kn4l1CDFHKC1xiA==
X-Gm-Gg: AZFdTZcuwBu5fL7pzXnRZGvIPdpDCd00sSDdBetfr1Us6JcGCEWyyZ6wT0fQcR2GQVr
	6xdLLd5h92hFuQaSXgHsIJdhRKU2xi/9MTM8zUEEoAfyRJsjWS537+Az8GxhM8NNLZIVxoS3ORX
	hsU3UhCX8j29HTTtoJ7K1h3jXJqGTOCZ4+8RGC/RPDlr0hXmCj5uV5IKnTZ+I5qWe6J5StkTRHm
	N0CVrI0a4oDWSyGCEv6eetz4vx5QuY1coGtukYXScPQeOvkiX5kqCY5PHRXNNa9+AEfplwDazAg
	GctG33GLtWeG32psBUB1igcinkW7UtbnNltyGZ4gZrktBZ6RUNqKe9t/vSnMNVVYLo28njSkrkR
	FP0V+tGqog3CKRNXudeHTuZzdnTWSTNnMiXp1uLjaUwNJoZwCHxzusnzKvuEe+cOYKLwH5vDpQo
	OzLbC8MOJpaUA1vVEIP0hYmW4M6zh78owbgSwZDp7BjC5HFZAY7kM7LeRWhZY3BQHrptkSQh+q3
	q7VRpMrfWmLaL2EC+AqMP1P4da3yBm12VKOb9EUHrcX+b69a22yhoFmNc5jNGbj8rMkkrxdDm6D
	TZTugUoEb3TNLDWAr8olExmN+gC3R2DM/P7L8QFkIFJEG7yI+Tgqz9enEbyGfSLQIZIyY1e/E+E
	KVMtb7Hoc0fLjDUtKa5j+iGbbAwUXPKaBkpu3ih241DKRLWSZyuqMH/aCoD8Oda/F4O7mw1gHFX
	2MNbdrZrHo5OIlCbCJJ9Cd2lSVlDgJkUlCBi4OJatEqXVj+dDJ9y2/171/7FyDLtguydp8KQYKC
	Jxp7l9sSfwtgZwr0DE+iAAvrxtkNL5F5EGI9ZU1t9r1Vm73uooGOYi5F8ARfEp4rVXndO3meXGT
	OTCQYi/s9qiHg3J+kEVBRz5Emn7aUT114w==
X-Received: by 2002:a05:6402:cd8d:20b0:6b7:749:4bff with SMTP id 4fb4d7f45d1cf-6ccafd4ef36mr1778968a12.26.1797639553219;
        Fri, 18 Dec 2026 16:19:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:12 -0800 (PST)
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
Subject: [PATCH wireless-next v4 0/8] wifi: mac80211: TSO and SG for encap offload, and the TID of 802.3 RX frames
Date: Sat, 19 Dec 2026 01:19:03 +0100
Message-ID: <20261219001911.4120896-1-julius@bairaktaris.de>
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

Patch 5 lets a driver offer TSO and scatter-gather on the netdevs that
send with 802.3 encap offload, without offering them on the 802.11
path. ath11k uses it in a series for ath-next that lets the TCL segment
TCP batches, which depends on this patch. Patches 1 to 4 fix the AQL
airtime estimate, which patch 5 uses to segment a GSO frame for a slow
station.

Patches 6 to 8 count frames received in 802.3 format on their TID: the
802.3 receive path counted all of them on TID 0. Patch 6 takes the TID
from skb->priority, where ieee80211_parse_qos() puts it on the native
path; 7 and 8 set it in ath11k and ath12k.

What the fixes for released code change:

- Patch 1: a station that sends at a low rate to an mt76x0, mt76x2 or
  mt7603 radio, which compute RX airtime over a whole A-MPDU, is
  charged a fraction of its airtime and gets more than its share under
  airtime fairness. Found by the hosted Sashiko review of v1.
- Patch 2: every VO frame an AQL driver (mt76, ath10k) sends at an HT
  or later rate is charged less than its airtime, so the VO queue holds
  more than the AQL limit. Found by an LLM review (Claude).
- Patch 3: an estimate of 65536 us or more is charged modulo 65536 us.
  Without patch 5 that takes an A-MSDU of about 8 KB to a station whose
  last rate is 1 Mbit/s. Found by an LLM review (Claude).
- Patch 4: on an MLD vif, AQL estimates with band 0. On a wiphy without
  2.4 GHz a station whose rate the driver reports only as rate_info is
  charged 4 us per frame, and on one with 2.4 GHz a legacy rate index
  is looked up in the 2.4 GHz table. Found by the hosted Sashiko review
  of v2.
- Patch 6: the per-TID RX MSDU counters of a station count every 802.3
  frame on TID 0. With patch 6 alone, mt76 frames count on their TID,
  since mt76 already sets skb->priority. Found reading the 802.3
  receive path.

None of them touches memory safety.

Tests, on x86_64:
- A KUnit test of airtime.c, of the encap TX path and of the 802.3 RX
  path (not part of this series), 3 runs each of wireless-next and v4.
  wireless-next fails 10 of its 14 cases (2 more need the fields of
  patch 5), among them an 802.3 frame with skb->priority 5 or 7, which
  it counts on TID 0. v4 passes all 16: priority 5 and 7 count on their
  TID, and 0, 9 and 259 on TID 0.
- mac80211_hwsim in QEMU with a local change that sets encap offload
  and encap_netdev_features (not part of this series): a netdev created
  as station, changed to mesh point and joined to a mesh, TCP for 5 s.
  No GSO frame reaches its ndo_start_xmit and nothing warns, in 2 of 2
  runs. A P2P client netdev has TSO and SG.
- W=1 builds of each patch for x86_64 (gcc) and arm64 (clang 21), with
  no warnings.

Changes in v4:
- Patches 6 to 8: the driver passes the TID in skb->priority instead
  of a new field in struct ieee80211_rx_status, so one field carries
  the TID of a received frame on both receive paths. It is the field
  ieee80211_parse_qos() sets on the native path, mt76 already sets for
  802.3 frames, and Felix's RFC "wifi: mac80211: learn MSCS flows on
  receive" reads on the 802.3 path. A non-QoS Data frame now counts on
  TID 0, where v3 counted it in msdu[IEEE80211_NUM_TIDS].
- Rebased onto wireless-next f5a117028015.
Details below the --- of each patch.

Changes in v3:
- New patch 4. Found by the hosted Sashiko review of v2.
- Patch 5 (v2 4/7): segment in ieee80211_tx_skb_fixup() only when
  netif_needs_gso() says so. Found by the hosted Sashiko review of v2.
  With AQL, segment a GSO frame without a station (group addressed),
  and accept only TCP segmentation in encap_netdev_features. Found by
  an LLM review (Claude).

v3: https://lore.kernel.org/all/20261206213433.2093409-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122134228.956044-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (8):
  wifi: mac80211: compute the airtime estimate in 64 bits
  wifi: mac80211: use the ampdu argument of
    ieee80211_calc_expected_tx_airtime()
  wifi: mac80211: clamp the AQL airtime estimate before narrowing it
  wifi: mac80211: need the band only for a legacy rate in the AQL
    estimate
  wifi: mac80211: advertise TSO and SG for encap offloaded frames
  wifi: mac80211: take the TID of an 802.3 frame from the driver
  wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
  wifi: ath12k: pass the TID of a received 802.3 frame to mac80211

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 15 +++-
 drivers/net/wireless/ath/ath11k/hw.c          | 25 +++++++
 drivers/net/wireless/ath/ath11k/hw.h          |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  4 +
 drivers/net/wireless/ath/ath12k/hal.h         |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 ++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  9 +++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  9 +++
 include/net/mac80211.h                        | 25 ++++++-
 net/mac80211/airtime.c                        | 61 +++++++++++-----
 net/mac80211/iface.c                          | 28 +++++++
 net/mac80211/main.c                           |  8 +-
 net/mac80211/rx.c                             |  5 ++
 net/mac80211/tx.c                             | 73 ++++++++++++++++++-
 14 files changed, 247 insertions(+), 25 deletions(-)


base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
-- 
2.53.0

