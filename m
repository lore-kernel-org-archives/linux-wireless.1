Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391111;
	b=BJhXPqVNXDmTWUy01WgW/x5hhfEQaf5TXN46qqIbcSloQIdfC6DT9h+2gsVneopr+1fT
	 1olszF2lE5tCw8Invf6Aj9JBsL+IpmmtWK7s2jmd7KD3NZ2dJPnvMju5VGLDQ7eGSgr0V
	 EvgsikdYjkQQFObPWurKRHTjGBsT0752aJqPiGfq8FFUMY/+m3mVcfxdu82cGsbF3RVqc
	 SqFQ6uA3bSlXrLfmy8NiVRe1wbMEj3CPAB6XtE5FMGzvZdZjyhvjxd+kvo3L2tBNQEpw2
	 qYiYBLf5aMaPPywO9qv6Ce3RZM1eMB0BoGc1fzsD2rOrtRvmklf3nbUNHJHs/6oK3cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=aS49pnJ2kAisc+flHiGz5ZcaYAVV4ibybbBN/55fBDQ=;
	b=SCNoxhQFfBKDPA5eiC2IBkaAj52/9cUhM/EFj3T4eUdRFwb9jKwFco1DzVaXDhqyR38M
	 0mocEAoEylfb8zzNOCGoYGa4R/Dj6u9G9sSIUGzhOciwYZ5J+bIoFRv/5SgF+FRZtIUdg
	 8y7XU7KlIQGBgXR29GhgvIrOaSsyp/C6UqM2czfeFpwCRSEEqSEpVKuStCBBC9ELGkqS/
	 zRneEUTS6VJMKxOWZXLRuNLfMPxKVHgsrcD5aDBSDT3FqxDIyQFHe2XrQe/xOQ+Z6b5jl
	 kIMb3Ya9DscW6DjuBNFJoxicM/1lI/V2eTD1noTEAWo4jaHVsKVZA/Y4pum66aRSRMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=JLF7HRfM;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175E1606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=JLF7HRfM
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 2C761240101
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:05:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798391108;
	bh=aS49pnJ2kAisc+flHiGz5ZcaYAVV4ibybbBN/55fBDQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=JLF7HRfMu8dpde97Nuniktb2E1t5tgpEs72bN8zZ8+nDI0/rdLPvPP9BgPaDijoyW
	 u79sAKI+6BHMaEYbLRF6ejczb7lO+NkcLXR5wg0NNWmFJ17niO2R9ebXV2AnbbHNiO
	 A24eVnUdUf1Pb2FFwJVq9xx95/ng5ueixnOV+auHG7OYHJKGGkxUqstigybweA86Y2
	 GktNnT4UeTHghnuPw/5LADGPteN1W4LG1AiYh54Dis22gE474FhBzZa8jWQRrJYG7c
	 N5NyTeRxVCBO+x4a46sNhG0ern5AoOVRydSODY2ISsRiOjwHjKwqLGx70P1YQNVso6
	 nd4T32RUPaaYQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jy5SJ2FXXz9rxK;
	Sun, 27 Dec 2026 18:05:04 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Thomas Huehn <thomas.huehn@hs-nordhausen.de>
Subject: [PATCH wireless-next] wifi: mac80211: apply the rate mask to probes of rate table drivers
Date: Sun, 27 Dec 2026 17:05:04 +0000
Message-ID: <20261227170454.21168-1-nick.hainke@posteo.de>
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

A rate mask set with "iw dev <if> set bitrates" does not reach the
frames minstrel_ht sends as probes on hardware that uses the rate table
(IEEE80211_HW_SUPPORTS_RC_TABLE). The table has the mask applied when it
is set, in rate_control_set_rates(). The rate of a probe is put into the
frame instead, and rate_control_get_rate() returns for such hardware
before ieee80211_get_tx_rates(), which applies the mask to the rates of
the frame for the other hardware that uses mac80211's rate control. Two
things follow:

- ieee80211_tx_h_rate_ctrl() takes the unmasked rate as the rate of the
  frame and as the station's last TX rate, so "iw dev <if> station dump"
  can name a rate the mask excludes.

- ath9k sends the probe at that rate. Since commit 7f3a6f5dd207 ("ath9k:
  switch to rate table based lookup") it copies the first rate of the
  frame into its rate series and takes the rest from the table, without
  calling ieee80211_get_tx_rates(). By their code, ath5k takes the first
  rate of the frame in the same way, and mt7601u and the mt76 drivers
  skip the call once their rate table is set, so they send such a probe
  unmasked as well; mt76x02 still makes the call for a protected frame
  that carries no hardware key while its station entry (WCID) has one.
  carl9170 and mac80211_hwsim always call it and transmit at a masked
  rate.

minstrel_ht mostly probes rates above its best one, so the leak shows
where the top rates do not work. An AR9280 station pinned to 6 Mbit/s
("set bitrates legacy-5 6 ht-mcs-5") on a 5 GHz link that does not carry
MCS 15, sending 150 unicast frames of 1400 bytes per second:

                                     before      after
  first attempts at MCS 13 to 15     465 / 3000  0 / 3000
  retries                            443         1 and 3 (two runs)
  station dump names an MCS          2 / 20      0 / 40 reads

Apply the mask to the rates in the frame for rate table hardware as
well. Drivers that call ieee80211_get_tx_rates() apply it a second time
to an already masked rate, which changes nothing.

Tested with the numbers above on an AR9280 station (x86_64), running
v7.3.6 with a larger local ath9k and mac80211 tree and this patch on
top; "before" is the same tree without it.

On the ath-next tree, with nothing else changed, the patch ran on an
AR9280 station with the same mask and 60 s of UDP at 1680 kbit/s in
datagrams of 1400 bytes (150 per second), on a 5 GHz link without
working two-stream rates. Without the patch 14 and 15 of 60 reads of the
station dump named an MCS, and the station's retry counter, which starts
with the association at the beginning of a run, stood at 2256 and 2265
at the end of two runs; with it no read named an MCS and the counter
stood at 4 and 0. The rate of the first attempts on the air was not
captured in these runs. On a link that carries MCS 15 neither symptom
showed without the patch. No other rate table driver and no VHT mask
were tested, and on wireless-next the patch is compile-tested only.

The cause was found, and the change and this message were written, with
the help of an AI coding assistant (Claude by Anthropic).

Fixes: 0d528d85c519 ("mac80211: improve the rate control API")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Notes:

ath9k is the only rate table driver I could test. The VHT part of the
mask goes through the same rate_control_apply_mask() call as for other
hardware, but it was not tested. minstrel_ht still chooses probe rates
outside the mask; with this patch they are mapped to an allowed rate,
as for hardware without the rate table. Making minstrel_ht respect the
mask when it picks a probe rate would be a separate change.

AI assistance: the cause was found, and the patch and this text written,
with an AI coding assistant (Claude by Anthropic, used through Claude
Code). The changelog says so. I have read and checked the patch before
sending it.

 net/mac80211/rate.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/rate.c b/net/mac80211/rate.c
index d74413fdaf06..7f95434b1dcd 100644
--- a/net/mac80211/rate.c
+++ b/net/mac80211/rate.c
@@ -958,8 +958,18 @@ void rate_control_get_rate(struct ieee80211_sub_if_data *sdata,
 		rate_control_send_low(NULL, txrc);
 	}
 
-	if (ieee80211_hw_check(&sdata->local->hw, SUPPORTS_RC_TABLE))
+	if (ieee80211_hw_check(&sdata->local->hw, SUPPORTS_RC_TABLE)) {
+		/*
+		 * The rate table already has the rate mask applied. A rate
+		 * the algorithm put into the frame itself (a probe) has not.
+		 */
+		if (info->control.rates[0].idx >= 0 &&
+		    ieee80211_is_tx_data(txrc->skb))
+			rate_control_apply_mask(sdata, ista, txrc->sband,
+						info->control.rates,
+						ARRAY_SIZE(info->control.rates));
 		return;
+	}
 
 	ieee80211_get_tx_rates(&sdata->vif, ista, txrc->skb,
 			       info->control.rates,

base-commit: efc24ec80017ce5a8566aedcf2bb67d2b5d8c4ea
-- 
2.98.0

