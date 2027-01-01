Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798847491;
	b=RIRGhbIj5uyrwmT6jNSEeQDVqWwltr24qUSAFXO46vWVXHFed8FxtU1TV3h/lRBjoFPQ
	 Hk9Z3K8vdw0MKX11hme35YnQ2k1TD2p9RaVxrOi+1fcidt8NvPjxmQfSdl9oF/L+EuvN8
	 JkuwzBou5Q/zg9vrJXsLCnpriByFO3IB/rKiigVuc3cnNgF+LPMB9AElbTtImnnjqxP3C
	 6oFlaAcJ23PlqxA/yK/8Rj/aqJKx4N6OHqvzX9AiTWexzEDV58hUUEQo6UgYTFmI3UOx/
	 KpbfTAalQ5crACf9Ov8bzc6EqspQRQBVcP7pKpYQjQaYn3z86DSceT8Ev7uty2c5AZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798847491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=mNLTYAmBUkOIhkF/q8Hu22/1vvMZietRsTnOTrwQG2I=;
	b=3omot93Du+nHievRUrhkBImk3bo0dpvUzg5OV/Obr/E76eXsTw8+5pqRvJb59tWvL3ej
	 JKXnQgCC+7H4bVL4blsW5pJeUektlooSx5dfGNsQWzxoUeKgwbYB1wEPNfPI8L+mTJfkE
	 DU0hApuGvgVNyDxON3/ORJlw5q2bkyAM1YFy/epPiA3JWXg9zJCZTE2NO+P9UpGKGEbs0
	 jhdD4kbQ+ICu4Dl1nLq0gQR5ZL09kagw19z3dNWlAjZQ5bFXUkfdxTgcpwIqo830y9BSi
	 Hik+M6PFAgMx2ZHG9VYm1D27+813rn7mWa+THoIWCc7B5CVKkFfqO6MsEqnEWZOwvyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=XK+aZ64J;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC17606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 23:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=XK+aZ64J
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 35381240101
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 00:51:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798847489;
	bh=mNLTYAmBUkOIhkF/q8Hu22/1vvMZietRsTnOTrwQG2I=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=XK+aZ64JoJ+a0WtBRMs5c1UUw4vQOlbdKe3Qt+6LEv5Xw22lPYRNlI+5wHHOet4Wp
	 CPix+O9wmMH5CVGqHF/zPzVTIRR+oeu2/8bZll+YhNT96+E+wxkV85SRG7FZ/zH9Zq
	 5SnoTYVrr0reCzmVCRT306LrNij9FvE55qjlA02sGUVnJpUlOKQte2y3jMAz+NJVL+
	 bEReHEDOLBmnBooFpgpeWC8Tsmg+kGlkQw3I58K5YJnYsn2vRUfy6ywFtKb0TZ6Ove
	 sqIECf3hLSQgVrkyyWlcvexjQT3mbKEKV2ZvwJ299U9fv5FyLgfGhXc56z849Ruu+X
	 l7APBwdh5ZpDQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1LDs5vWHz9rxD;
	Sat,  2 Jan 2027 00:51:25 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>
Subject: [PATCH wireless-next] wifi: mac80211: use the OFDM preamble for ERP and 6 GHz RX timestamps
Date: Fri, 01 Jan 2027 23:51:26 +0000
Message-ID: <20270101235115.1593902-1-nick.hainke@posteo.de>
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

For RX_FLAG_MACTIME_PLCP_START ieee80211_calculate_rx_timestamp() adds
the length of the preamble. For legacy rates it takes the 20 us of
OFDM only on 5 GHz and the 192 or 96 us of DSSS on every other band,
also for the ERP-OFDM rates on 2.4 GHz and for 6 GHz. The timestamp of
such a frame, e.g. TSFT in radiotap, is about 170 us late.

Take the OFDM values for 6 GHz and for ERP rates as well. This is the
test the radiotap header uses for its OFDM channel flag.

Only iwlwifi sets the flag. Found by reading the code and not seen on
a device.

An AI coding assistant (Claude) helped to find this and to write the
patch.

Fixes: f4a0f0c5264e ("mac80211: add RX_FLAG_MACTIME_PLCP_START")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Not tested on a device: only iwlwifi sets the flag, and I have no such
card here. Checked with a KUnit test for DSSS and OFDM rates on 2.4, 5
and 6 GHz, which I left out to keep this small and can send if wanted.

 net/mac80211/util.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index a390d8ca44f1..2f9b044af40c 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -3707,7 +3707,11 @@ u64 ieee80211_calculate_rx_timestamp(struct ieee80211_hw *hw,
 		ri.legacy = sband->bitrates[status->rate_idx].bitrate;
 
 		if (mactime_plcp_start) {
-			if (status->band == NL80211_BAND_5GHZ) {
+			/* OFDM, as for the radiotap channel flags */
+			if (status->band == NL80211_BAND_5GHZ ||
+			    status->band == NL80211_BAND_6GHZ ||
+			    sband->bitrates[status->rate_idx].flags &
+			    IEEE80211_RATE_ERP_G) {
 				ts += 20;
 				mpdu_offset += 2;
 			} else if (status->enc_flags & RX_ENC_FLAG_SHORTPRE) {

base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.98.0

