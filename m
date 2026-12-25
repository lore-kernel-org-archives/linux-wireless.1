Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.150.252.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183977;
	b=tT/k1stAPEIqtpr6uYDH4pAHT8zeBbYAz5zy9Qi6JfIXhdJMzljL9VhPB70IuPA3AwuL
	 nJJZPEhcIZC2wBFckY7RVz89gZoZ56PSxzc12FI50+pDyJvZSPCHAyNHearFQvUKj4nhd
	 u2awHs4m0y2eaIKoshAk3EhhdMF96WiBtQkOXmOLihqZAJRJl9Z9nhc37X980PpPGzocg
	 PCLrRvwVRB5b7qrPA1GJnwbynhFvktHYDfYH7UtLJW4U331T70sEMf47Kt+Y2UBXbw3Vg
	 P55m72GCEFuidD71RNA/s7dEFatBUon+hPIVtTzfnokRrUCl8cBhEqtLk20lsbWXVnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183977;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Atmail-Id:X-atmailcloud-spam-action:X-atmailcloud-route;
	bh=vpJXxAL0uSObSY6xKZ3IZqpyvQ97aRb97P9Mg01qmFg=;
	b=zmY+A0cFWps0mbsPq2XOKoJnf4d6/cUZ3HqMMiz+6SJN9VnuYOTeNBU4ciBfkuMdfR9C
	 3+E+QF8UMsS8oOOBwkpk7YkHHzHe/Zqzt8Wb1QSDQXuj63R6kr91L3ERqZCd4yd/k8bHK
	 Cdsyw4LUQ9m4bfMVu9lDaaWN3YN9IdKm6DrQfiz6evCM7oB00hF7N+S2oTBE4+Oi2zGIg
	 1lUGZmZdUnY8e3Os8p+TEjJxrWyUxznBUBDXr6Uj7h9j5X3qNW0HoFcEVBo+tMoWNaJVc
	 mxEeQnO12Pn527+RFVbo6zYPsdaTrfnB5sL8FE1Wy6w9YuVdtun7FlseJZyxKXsms9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=westnet.com.au;
	spf=pass smtp.mailfrom=westnet.com.au;
	dkim=pass header.d=westnet.com.au header.i=@westnet.com.au header.a=rsa-sha256 header.s=202309 header.b=ES8AsyZz;
	arc=none smtp.remote-ip=103.150.252.173
Received: from omr-01.pc5.atmailcloud.com (omr-01.pc5.atmailcloud.com [103.150.252.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D7E606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 07:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=westnet.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=westnet.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=westnet.com.au header.i=@westnet.com.au header.a=rsa-sha256 header.s=202309 header.b=ES8AsyZz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=westnet.com.au; s=202309; h=MIME-Version:Message-ID:Date:Subject:To:From:
	content-type; bh=vpJXxAL0uSObSY6xKZ3IZqpyvQ97aRb97P9Mg01qmFg=; b=ES8AsyZz6hma
	TNU9fWKggPuRCXT9G20kJ/7HXaEefbKrl+ECIU/UUFxZYdlk69Pktt5GMfJGKpfZAB9857JZUULLp
	XGb879yfTgE82ao6uD3g1dQdy84jYdIPrsqzOrBWRB3eM5SrZluAZHPg3rwEAgaoNrcKxGI5/YK+B
	21wZekqBO8Qsi1eUwi0AcbPz/dEyD8a9gjUn/hpznNhiRHEMrq+RSWnp8TFc/Zb7Ek7mZownlZztu
	+3AsfdrHi75av7dmzdSWcYTjoUKMjb8zzYrJKAhJD61WOa6FPCxmpXm5cSvqb5XwbDNcPwyKpfNSQ
	vlRvQglfsOXQrXUTM/ryyQ==;
Received: from cmr-kakadu04.internal.pc5.atmailcloud.com (cmr-kakadu04.internal.pc5.atmailcloud.com [192.168.1.6]) 
	by omr-01.pc5.atmailcloud.com (Exim/cmr-kakadu04.i-04f890e19055307f2) with ESMTPS
	(envelope-from <h.mclean@westnet.com.au>)
	id 1xgznD-00000009vWo-3YJh ;
	Fri, 25 Dec 2026 07:32:47 +0000
Received: from [144.6.138.200] (helo=agentic.blackspot.lan)
	 by cmr-kakadu04.i-04f890e19055307f2 with esmtpa
	(envelope-from <h.mclean@westnet.com.au>)
	id 1xgznD-0000000604g-0tru;
	Fri, 25 Dec 2026 07:32:47 +0000
From: Harrison Mclean <h.mclean@westnet.com.au>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Harrison Mclean <h.mclean@westnet.com.au>
Subject: [PATCH wireless] wifi: mac80211: don't drop BIP-protected group mgmt frames without MFP
Date: Fri, 25 Dec 2026 15:31:37 +0800
Message-ID: <20261225073137.8970-1-h.mclean@westnet.com.au>
X-Mailer: git-send-email 2.47.3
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
X-Atmail-Id: h.mclean@westnet.com.au
Authentication-Results: cmr-kakadu04.au-east.atmailcloud.com; auth=pass smtp.auth=h.mclean@westnet.com.au
X-atmailcloud-spam-action: 
X-atmailcloud-route: unknown

A station that has not negotiated management frame protection with its
AP holds no IGTK. ieee80211_rx_h_decrypt() still looks up a BIP key for
every group addressed robust management frame that carries an MMIE, and
drops the frame when there is none.

IEEE Std 802.11-2012, 11.5.16 requires the opposite: a STA with
dot11RSNAProtectedManagementFramesActivated equal to false "shall ignore
the protection on received group addressed robust management frames".
An AP that uses PMF protects these frames with BIP for all its stations,
including those that did not negotiate PMF, as in a WPA2/WPA3
transition mode BSS. For example, hostapd sends a single BIP-protected
broadcast Deauthentication (reason 3) when it stops. A WPA2-only
mac80211 station in such a BSS drops it, and notices that the AP has
gone only through beacon loss.

When no key is found, accept the frame if the transmitter is a station
with which MFP was not negotiated. Peers with WLAN_STA_MFP set are not
affected: a station using PMF still discards group addressed robust
management frames it cannot verify.

The issue was found, and this patch and its reproducer written, with an
AI coding assistant (Claude Opus 5.5 in Claude Code) while testing an
out-of-tree USB Wi-Fi driver, then reproduced with mac80211_hwsim.

Tested with mac80211_hwsim (3 radios) on 6.12.90, where this hunk applies
unchanged, with hostapd and wpa_supplicant 2.10. The AP stops, or a
broadcast Deauthentication with reason 3 spoofed from the BSSID is
injected from a monitor interface:

  case                                        before        after
  transition AP stops, WPA2-only STA          reason 4 (*)  reason 3
  WPA2 AP stops, WPA2 STA                     reason 3      reason 3
  transition AP stops, PMF STA                reason 3      reason 3
  forged deauth without MMIE, PMF STA         ignored       ignored
  forged deauth, bad BIP MIC, PMF STA         ignored       ignored
  forged deauth, bad BIP MIC, WPA2-only STA   ignored       reason 3
  forged deauth without MMIE, WPA2-only STA   reason 3      reason 3

  (*) locally generated, after beacon loss

The second-to-last row is the intended change: a station without PMF
already accepts an unprotected broadcast Deauthentication (last row).

Fixes: 3cfcf6ac6d69 ("mac80211: 802.11w - Use BIP (AES-128-CMAC)")
Signed-off-by: Harrison Mclean <h.mclean@westnet.com.au>
---

Notes:
    Not built or run on wireless.git itself: the fix was built and tested as
    an out-of-tree mac80211 module on 6.12.90 (Debian 6.12.90+deb13.1), where
    the same hunk applies unchanged. A rebuild without the patch behaved
    exactly like the distribution module in every case above, and the
    patched build gave the same results in three runs. The reproducer (a
    hostapd/wpa_supplicant script for 3 hwsim radios, and a small injector
    for the forged frames) can be shared on request.

 net/mac80211/rx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index f8cfd04c0..5b5e7907a 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -2113,6 +2113,16 @@ ieee80211_rx_h_decrypt(struct ieee80211_rx_data *rx)
 		}
 		if (!rx->key)
 			rx->key = rcu_dereference(rx->link->gtk[mmie_keyidx]);
+		/*
+		 * A STA that has not negotiated management frame protection
+		 * shall ignore the protection on received group addressed
+		 * robust management frames (IEEE Std 802.11-2012, 11.5.16).
+		 * An AP using PMF signs them for all its STAs, including
+		 * those without PMF (WPA2/WPA3 transition mode), which hold
+		 * no IGTK.
+		 */
+		if (!rx->key && rx->sta && !test_sta_flag(rx->sta, WLAN_STA_MFP))
+			return RX_CONTINUE;
 	} else if (!ieee80211_has_protected(fc)) {
 		/*
 		 * The frame was not protected, so skip decryption. However, we
-- 
2.47.3

