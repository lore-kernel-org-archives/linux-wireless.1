Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.150.252.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505577;
	b=2UBQgouhjPfQlK8mH46eOVSg7x76ZyBxMTL4iqvrXmmoOgU1eWDe1HMkBk/8/JJtgdlK
	 FmggIQp9jTDYU0xK/fnQk3/eaLnb3FJWMrJzVEsBYduj6fyuXJlP8qZwh09MCqlJl4JBZ
	 E0hJqQdGhgwP3p0wP/fi+FVDelp2EH3Ujcz1I5pRgT9gkjh0dJoXviMy222+L035za6ig
	 mOoiSgMdQIxYIsBS4PPAl6Dxfh7KlpG8wUFLawj7NoVMG/hg1hxiec4zpDiA/5QMAyHlB
	 RLoi7ObsaaXc5uVz8IPuBfPycxClsLofReLuY8a7LYmfJdvNmDHiSByNqF0WtcC5cKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505577;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Atmail-Id:X-atmailcloud-spam-action:
	 X-atmailcloud-route;
	bh=SopoBOPbSjSDdNSKZFqtmGofpnLYvng9dwgzd1n7w7I=;
	b=KIMsNoWSsiuwZqSpxbvBzzvAN9d4jkieXuHLMbVA+5PpnT+dV1pYi5ELrn3OctrWKXON
	 e5/dEZ9UW1+UicQqz2dpsxv88W3mmfNG2zLWPucK2rrGqejxhTYzRmn4deiRyk8It2T8b
	 LMQE9Ha84ZrAbmmjJWlMh5iLkpsUKcJoatsVIGwy96SRhol4HLoY3SH4wCKpqfRhBrPOK
	 wfq7+jjFQr0GomIq1SVdHqDc/Xum2ljiahXvwt5/ktLGtESuIcRp1rLvCQitFob4th8jN
	 MKHEbt9Bfk3Ls8QWPzir1qUCf4/qRiWhIai1ni53aJWvdvSDNiqjlazfwJlTKjLQvMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=westnet.com.au;
	spf=pass smtp.mailfrom=westnet.com.au;
	dkim=pass header.d=westnet.com.au header.i=@westnet.com.au header.a=rsa-sha256 header.s=202309 header.b=igJaf7m4;
	arc=none smtp.remote-ip=103.150.252.78
Received: from omr-01.pc5.atmailcloud.com (omr-01.pc5.atmailcloud.com [103.150.252.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470DD606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 00:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=westnet.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=westnet.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=westnet.com.au header.i=@westnet.com.au header.a=rsa-sha256 header.s=202309 header.b=igJaf7m4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=westnet.com.au; s=202309; h=MIME-Version:Message-ID:Date:Subject:To:From:
	content-type; bh=SopoBOPbSjSDdNSKZFqtmGofpnLYvng9dwgzd1n7w7I=; b=igJaf7m4Bv8U
	cyg+nsbFMmL8kOyChT7B4/KYZc6bfiU0WbfwpIDR/pto0JhKPBHaKXpFMD0bqNpvAkbfE0+i09/dq
	E47ArMZuE+fwiMadoCz6enaBYIEXonFIRrHs6LayQkMjZVbzj97w9PXlDFuA3zW4EspJxX4XaC2f/
	LcUaPhwU61moc+YVJ+fs0IUs0OXHxFh6h6jZfihTpex1ce9SG9fYOOEZhY61Huow5L3rA7Yr8CRul
	eiOXBqvJy/OEpJQI0QjGdX0FP6crX68UEavOp/HFgOQ3j2BGqO6GYmVBiW3re3ryLzIo3SbOWQryt
	jMf5Pp6X0HT9wPkQWS4IfQ==;
Received: from cmr-kakadu04.internal.pc5.atmailcloud.com (cmr-kakadu04.internal.pc5.atmailcloud.com [192.168.1.6]) 
	by omr-01.pc5.atmailcloud.com (Exim/cmr-kakadu04.i-0faf564160093d6f7) with ESMTPS
	(envelope-from <h.mclean@westnet.com.au>)
	id 1xiLSI-0000000GWkO-3NPt ;
	Tue, 29 Dec 2026 00:52:46 +0000
Received: from [144.6.138.200] (helo=agentic.blackspot.lan)
	 by cmr-kakadu04.i-0faf564160093d6f7 with esmtpa
	(envelope-from <h.mclean@westnet.com.au>)
	id 1xiLSH-0000000DMdU-2HSN;
	Tue, 29 Dec 2026 00:52:46 +0000
From: Harrison Mclean <h.mclean@westnet.com.au>
To: linux-wireless@vger.kernel.org,
	johannes@sipsolutions.net
Cc: Harrison Mclean <h.mclean@westnet.com.au>
Subject: [PATCH wireless v2] wifi: mac80211: accept BIP-protected group management frames without MFP
Date: Tue, 29 Dec 2026 08:51:34 +0800
Message-ID: <20261229005134.25910-1-h.mclean@westnet.com.au>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4c9305fbe49fdb6d60951fd2446b1e100feb4e89.camel@sipsolutions.net>
References: <4c9305fbe49fdb6d60951fd2446b1e100feb4e89.camel@sipsolutions.net>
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

An AP using MFP protects broadcast deauthentication frames even
when some associated stations haven't negotiated MFP.

These stations have no IGTK, so mac80211 drops the frames and
relies on beacon loss to detect that the AP has gone away.

If no key is found and MFP wasn't negotiated, ignore the protection
on group addressed robust management frames as required by
IEEE 802.11-2012, 11.5.16.

Fixes: 3cfcf6ac6d69 ("mac80211: 802.11w - Use BIP (AES-128-CMAC)")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Harrison Mclean <h.mclean@westnet.com.au>
---
v2: reworded the commit message for readability, per Johannes's review;
    no code change.

Notes:
    Found while testing an out-of-tree USB Wi-Fi driver; reproduced
    separately with mac80211_hwsim.
    
    Not built or run on wireless.git itself: tested as an out-of-tree
    mac80211 module on 6.12.90 (Debian 6.12.90+deb13.1), where this hunk
    applies unchanged, with hostapd and wpa_supplicant 2.10. The AP stops,
    or a broadcast Deauthentication with reason 3 spoofed from the BSSID
    is injected from a monitor interface:
    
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
    
    A rebuild without the patch behaved exactly like the distribution
    module in every case above, and the patched build gave the same
    results in three runs. The reproducer (a hostapd/wpa_supplicant script
    for 3 hwsim radios, and a small injector for the forged frames) can be
    shared on request.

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

