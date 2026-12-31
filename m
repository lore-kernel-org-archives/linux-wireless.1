Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710338;
	b=PoloDoB9ftGHwvvZSj+GBOQiGpHhdx02sRLCmOTmIPpuLK+qIFwN5QviQLU/wuhasAtP
	 Y2AvpinoTC1TwFrQ+9dVUdJ4rz8Pq6Ew5u8bB5CS6d4YPRX3P3kkQoLxcdX44dcokxf/P
	 4TTeKP7oFiDyVd1MIITu74PVXoCYRySXMehPIcWic/RA8SKwT2cTzwQyinfta/Fx7Osay
	 vAetCrdlHdHOCJ9VYFIFBLGcLpyzYfNhIKjHnPSIpUuI1hZylS/Zmxlr3ouyKh/IQh7KM
	 +I7t0Scj2bdmyrRg9bBgtFyJN3r5UGPp6e+MBP122H6LPbMxwtjt3057+QpgF8iNCxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=ZJ0Jx3r7lcLWY7PAYRC3Xjl7XgPTE6FDvM08lHqUJ4E=;
	b=IBsoLEk5gNLGvmSU1MYkyEVRl6ZyACdIQyxYgpYCKmclW1l4w9wOQYpSLETP3r8Mj1MU
	 9vyOSWLSCyNBnWv6JV3thIajdLYK/HiQNH5DkfmFbiGHFVdcVJc3sSMzwF9Y8xwZpHJwn
	 0oGLpee1jIDW0cFnE6FD2XPBGdVgTPiE9gTIuQZ0KeIF7vSLncsqw3ItKAD+zlm4iib1i
	 JmVvh2VRt6zb9IWOhiqMkyiQIm2ZGm+2krkG3BvGNCjI16q8y16Dlx/bXIp42/DhA0fvC
	 rNraXWl+Tb6t3SBS/X/altVOzG6ZjYFhnNdDAbKbDn3Cwtr1ykcRfBfQmOCSDNb043A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b="ATA/hm6V";
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5013D606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5013D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=ATA/hm6V
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id AA4C8240101
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:45:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798710335;
	bh=ZJ0Jx3r7lcLWY7PAYRC3Xjl7XgPTE6FDvM08lHqUJ4E=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=ATA/hm6VmF9zRNJOhci0zEkJb/GKzDoQ0TgoiNEJB5zFVFA3RuTophiKTzLLhc+SR
	 rBJBxVb24hWxZ9ewG3xciFCp1KHwYXxOfDVmtCWdCoIGemK3iYQdFESFmwZ7LQO2Ob
	 Z6Aal6WF0PzjmFjXV+GgSBS8ysHtpzaGU9N6w8pCcJZebwMYBD2If3w5bYRxfj/pH1
	 iVA0/YYsT4cp5LZmnNkaNMm2MfubSj1heeqA0sQNxGNUKKlbnS+G3CBZB1ux0/t28+
	 g2jtYRvXSmhi3/bZFM2KY2zaU/7/NoodqsgyjrKsqtuzkw1qdM+T6ug0uKxDWBh2Vj
	 eaD6VlPV4Wy0w==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k0MWJ155Vz9rxQ;
	Thu, 31 Dec 2026 10:45:32 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Johannes Berg <johannes@sipsolutions.net>
Subject: [PATCH ath-next] wifi: ath9k: send RTS/CTS at a basic rate
Date: Thu, 31 Dec 2026 09:45:32 +0000
Message-ID: <20261231094520.591874-1-nick.hainke@posteo.de>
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

ath9k reads control.rts_cts_rate_idx before it looks up the rates.
mac80211 computes that index in ieee80211_get_tx_rates(), and only if
the first rate is a legacy rate; ath9k calls that function later or not
at all. So ath9k always finds 0, and RTS goes out at 1 Mbit/s DSSS on
2.4 GHz, also in a BSS whose basic rates are OFDM only.

The hardware takes one RTS/CTS rate for the whole retry series. If that
rate is not a basic rate of the BSS, use the slowest basic rate, unless
ERP protection is in use.

Tested with two AR9280, as access point and as station. With the basic
rates 6, 11, 12 and 24 Mbit/s on 2.4 GHz the RTS rate went from 1 to
6 Mbit/s, with 12 and 24 Mbit/s on 5 GHz from 6 to 12 Mbit/s. With the
default basic rates nothing changed.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 79acac070854 ("ath9k: add support for the new rate control API")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
ath9k's own rate control picked a basic rate for MCS rates as well,
from commit 2e546755b947 ("ath9k: Fix RTS/CTS rate selection") until
commit 9e495a260333 ("ath9k: Remove ath9k rate control") removed it.

 drivers/net/wireless/ath/ath9k/xmit.c | 42 ++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index c8b9ef6dd6f7..3d7ec232f9be 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -2127,6 +2127,46 @@ static void ath_tx_send_normal(struct ath_softc *sc, struct ath_txq *txq,
 	TX_STAT_INC(sc, txq->axq_qnum, queued);
 }
 
+/*
+ * mac80211 does not set rts_cts_rate_idx for rate table drivers. If the
+ * rate is not a basic rate, use the slowest basic rate of the BSS.
+ */
+static const struct ieee80211_rate *
+ath_tx_rtscts_rate(struct ieee80211_hw *hw, struct ieee80211_tx_info *tx_info)
+{
+	const struct ieee80211_rate *slowest = NULL, *rate;
+	struct ieee80211_vif *vif = tx_info->control.vif;
+	struct ieee80211_supported_band *sband;
+	struct ieee80211_channel *chan;
+	unsigned long basic;
+	int i;
+
+	rate = ieee80211_get_rts_cts_rate(hw, tx_info);
+	if (!rate || !vif)
+		return rate;
+
+	/* non-ERP stations have to decode the protection frame */
+	if (vif->bss_conf.use_cts_prot)
+		return rate;
+
+	/* basic_rates indexes the rates of the band the BSS operates on */
+	chan = vif->bss_conf.chanreq.oper.chan;
+	sband = hw->wiphy->bands[tx_info->band];
+	basic = vif->bss_conf.basic_rates;
+	if (!basic || !chan || chan->band != tx_info->band)
+		return rate;
+
+	if (basic & BIT(rate - sband->bitrates))
+		return rate;
+
+	for_each_set_bit(i, &basic, sband->n_bitrates) {
+		if (!slowest || sband->bitrates[i].bitrate < slowest->bitrate)
+			slowest = &sband->bitrates[i];
+	}
+
+	return slowest ?: rate;
+}
+
 static void setup_frame_info(struct ieee80211_hw *hw,
 			     struct ieee80211_sta *sta,
 			     struct sk_buff *skb,
@@ -2151,7 +2191,7 @@ static void setup_frame_info(struct ieee80211_hw *hw,
 	    tx_info->control.vif->bss_conf.use_short_preamble)
 		short_preamble = true;
 
-	rate = ieee80211_get_rts_cts_rate(hw, tx_info);
+	rate = ath_tx_rtscts_rate(hw, tx_info);
 	keytype = ath9k_cmn_get_hw_crypto_keytype(skb);
 
 	if (sta)

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

