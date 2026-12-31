Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.146.44.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718376;
	b=VXLniEh2Neul4J0Xi5K2F+M/iHlMWNkn8wm1s74YcQJlNYhmJpBTY1PgJmJlYBZ5MFvP
	 a3DyEOG01OEpukaoUMTOHliM99b2gjXvLJ2z+vhtG4i8IS9O1Z889bU73508RID+uuGgk
	 txJtGewf+/O/imxRdnfGb+7TQG+aaPubqE5an6/nmoCaikOiGHMJJkrVLRwRKNcbhIkMM
	 NQsP7LPXgRThkiysOrBQ9wWowX+/Nxg9KcXF7IxTVppdVPmxNrxpT1ZchCzreHCAiDXv7
	 0A4Qi0ceX6sKncCwUD2AMEUAqPQAMBVj7cnVyF8T7JIXST31giX/oZZoBR7TCMMmYHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718376;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=Qlac0KJrPkNFxcK/cOn374viYmvuD09CQeYrg3tMnGg=;
	b=PYNwVlQ+1iFs6ISHYDk2FCcpr+k2EOFscrBWshw3v/4aP0WQrOjiRPrgQUlcXJYUBF1O
	 b77w8ZqgNEd4m1IRj5BFuh5n3nEO/rwp9EvamktmB/oQ+BMr0cK1NtZg6N/DFu6YdjYkz
	 c84/vsz3CvH/p4glA+reHstEsCBBklJf1WBGyPaJxnW0baJqYp7WrmMgA73h0/To7xmW8
	 2JGkf1jiH6OAi5S3gv8prcYw05e3Z6M1z3/14oZ1qa6/M3mHQCSp3iTLcYZ88u3RvHKUR
	 inVxs9j9F/7/WyAXbb/Vxe2IfBOXXxFuN5/z2ppbEKfWtSNzyNI6uUpWwZTS81seFpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blue-wave.net;
	spf=pass smtp.mailfrom=blue-wave.net;
	dkim=pass header.d=blue-wave.net header.i=@blue-wave.net header.a=rsa-sha256 header.s=default header.b=ErPpFh0M;
	arc=none smtp.remote-ip=194.146.44.254
Received: from mailgate6.quickhost.uk (mailgate6.quickhost.uk [194.146.44.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992DC606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=blue-wave.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blue-wave.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blue-wave.net header.i=@blue-wave.net header.a=rsa-sha256 header.s=default header.b=ErPpFh0M
Received: from mailgate6.quickhost.uk (localhost.localdomain [127.0.0.1])
	by mailgate6.quickhost.uk (QuickMail) with ESMTP id BF68023864
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:59:25 +0000 (GMT)
Received: from cpanel98.myserverhost.uk (cpanel98.myserverhost.uk [80.64.217.98])
	by mailgate6.quickhost.uk (QuickMail) with ESMTPS
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 11:59:25 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=blue-wave.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=Qlac0KJrPkNFxcK/cOn374viYmvuD09CQeYrg3tMnGg=; b=ErPpFh0MvX1Y
	55S44K37oG9D9GqmhFJdZc+IujkbHBsKY1R0Kw0bcHjoxDDcKEbMfL1efJoKfkf5nhO4AQFEscilp
	8K7JJs/NSCa3wp4Wff3YeBsdEkEMPVrpiahZ1LT8DoY8XbO6vkVyCp4UPU09eJofDbrcBti96U4yW
	ilvbOIhImVRVz+zqS7przdgpzsL6c1napBvsnOnk7CrwVRJan/XMklEBc1CDiRi237WNupOrSsb/o
	+I2fYUNRaVVm8neOOZ1NNdNKlFMhw21efHou/NL+CaB+Pj/TJYMCp+s/PlZh99M1MxxMFThyeGV7q
	0b2mO++g0nY6xmS28chCRg==;
Received: from [150.228.39.83] (port=37436 helo=lx-15.lan)
	by cpanel98.myserverhost.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <rob@blue-wave.net>)
	id 1xjEoY-0000000H7qr-0K92;
	Thu, 31 Dec 2026 11:59:24 +0000
From: Rob White <rob@blue-wave.net>
To: nbd@nbd.name
Cc: Rob White <rob@blue-wave.net>,
	Aaron Beckendorf <albecken@mtu.edu>,
	linux-wireless@vger.kernel.org
Subject: [PATCH mt76] wifi: mt76: connac: only honour HT/VHT fixed rates for injected frames
Date: Thu, 31 Dec 2026 11:55:17 +0000
Message-ID: <20261231115819.467575-1-rob@blue-wave.net>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261104142737.186484-1-albecken@mtu.edu>
References: <20261104142737.186484-1-albecken@mtu.edu>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cpanel98.myserverhost.uk
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - blue-wave.net
X-Get-Message-Sender-Via: cpanel98.myserverhost.uk: authenticated_id: rob@blue-wave.net
X-Authenticated-Sender: cpanel98.myserverhost.uk: rob@blue-wave.net
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Commit f80a95c17c02 added HT/VHT rate selection for injected frames to
mt76_connac2_mac_write_txwi(), but checks only the rate flags. mac80211 also
fills in control.rates[0] for normal frames. The fixed-rate path is used for
management, broadcast and multicast frames, so normal frames can now be sent
at HT/VHT rates instead of the basic rate.

On a GL-MT3000 (mt7915e) in an 802.11s mesh, this caused the multicast AQL
airtime counter to stick at its limit and transmission to stall while the mesh
was otherwise idle.

Restrict the branch to injected frames, as the following legacy-rate branch
already does.

Fixes: f80a95c17c02 ("wifi: mt76: connac: honour injected HT/VHT rate and bandwidth")
Signed-off-by: Rob White <rob@blue-wave.net>
---
Tested on a GL-MT3000 (mt7915e) running OpenWrt snapshot r39697-1052fed557
(kernel 6.18.68) in an idle 802.11s mesh, with the same mac80211 modules on
each build:

- mt76 parent of f80a95c1: no stall in 2 hours
- mt76 f80a95c1: stalled after 24 minutes (multicast AQL stuck at about
  50 ms, about 800 frames queued)
- mt76 pending (8ff5a5a1) with this patch: no stall in nearly 5 hours

Injected frames requesting HT MCS 7 (20 MHz), HT MCS 15 (40 MHz) and
VHT MCS 8 NSS 1 were still received at the requested rate with this patch.

Also opened as https://github.com/openwrt/mt76/pull/1237

 mt76_connac_mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mt76_connac_mac.c b/mt76_connac_mac.c
index 488c7b56..d5ce882d 100644
--- a/mt76_connac_mac.c
+++ b/mt76_connac_mac.c
@@ -619,7 +619,8 @@ void mt76_connac2_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 		 * mt76_connac2_mac_tx_rate_val(), so monitor injection cannot
 		 * select the modulation or channel width.
 		 */
-		if (info->control.rates[0].idx >= 0 &&
+		if ((info->flags & IEEE80211_TX_CTL_INJECTED) &&
+		    info->control.rates[0].idx >= 0 &&
 		    (info->control.rates[0].flags &
 		     (IEEE80211_TX_RC_MCS | IEEE80211_TX_RC_VHT_MCS))) {
 			struct ieee80211_tx_rate *tr = &info->control.rates[0];
-- 
2.47.3


