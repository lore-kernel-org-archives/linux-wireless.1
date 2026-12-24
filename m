Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149158;
	b=qhc4EnVrj60tyUoA3Zi5QE1oyHE/+G7xNtY7tFHRHDR8CtP8cVRhh0b/9G6nbfQnQkmI
	 ZE3hQra5yNpvJFvVbQNVHia/Y6GjDP4ppgp6XfeToMlJ8WxJ5VZgh1MSB0FvD/ChMCNku
	 /Mi8Nq9NvaYKyhPn494/SEIueRSOW+HalDj/9Ok+QjryFLIVyeL3uiXxGG+LxKzVA1YwV
	 Yqc2cfQK2oaOVC/FakVb7VUxVrwUAiFrt3cwynTbXU8aTyusyIK78ZME5eem2GnV43vnp
	 vv1scPA6z3djWb5gRr3iwO9NOaoj8U3AqkI0e2S7iT8+7aDupTvl6676VvzJ29Xh4rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D21ugxUH3WwhTdkFfGpIDir5MK9nwyOaBzIp0ip09Iw=;
	b=zF1oQp4sLYMmbhnXMDyWBeG0Pw+7udJgFu1lHzNCRU6EQoF2B/570GZdSjrPl0tRdwBr
	 30T5IUusrjeDtzgZuiyd2GekzKv/CoUK0rOK28tIq3EoMYpBBYh68yWZkdZrQJlru1qVE
	 YH4yc3W96jdB3bqc5xyp8zCZKf7A0tt55XWvV1P0L/rKh3ysT5Fj59CZ+MYWL9Ok2WSFY
	 dZBAshIbrnIhN+LnWYpKQPM9ZmZm9qmoOKFMXeLb4VwcPueEh82cLhH9bTB4r1boeEWMw
	 bzqvi+ESjKzfODLC9vu7GIF2DL9P/+lyzxEXE/wo9GhaA+8xmq1LO7tL7YULg95zHkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roHzp4l2;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6D4606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 21:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roHzp4l2
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2287095f8f.3
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 13:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149156; x=1798753956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D21ugxUH3WwhTdkFfGpIDir5MK9nwyOaBzIp0ip09Iw=;
        b=roHzp4l2yi3RXDjC4+yp0SoYxoOFGtt8CmQf+K6dHwUas4RjxYbqt0NLH1bBxlJOKH
         wFOU+VVw+ybDnXP5jLNc3+t5dq3txWhq3+EgafIgA4hsHWtyGJE30o11Shc7Gbu+9XN3
         PNXEkWr0VPksM4ynxx56FFXvWNNI8oF8+VAVre6va350UHLoKdka16UHVAx9YmlnEkRF
         fK4A5btv1ckJsFh5bMLR7Y7BHGJURDprSeKPNTD4GootMeiuPfXOv7irBMMmXFN0KDXy
         h5DoSx7Xn7AO4fqLyxhkKowoEC/uGerTKUbwl+gI6kotOTosgfB08j/4xHK99BMX9TLr
         Dlvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149156; x=1798753956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D21ugxUH3WwhTdkFfGpIDir5MK9nwyOaBzIp0ip09Iw=;
        b=waNNZjLttumTcoUOstGpXttqHvr6H0SW4lAG7djn/Yddf1e5yxMSO9LGYfFKYNa3MF
         NuIqg8L8OLygwtSBNfh0/JFiy2O0tk747fFoiIXNz+kukOG0gYCLfDYVpP1ctjhMeiIs
         l+v0oY2y2/q6u609A33ZjVTCO2Hg2hWU1G57RzhGdg150y53p9syhIyMtLr4Bf9jw0UV
         3i31xA9ggLESlF+jf56BUHD1/AbOTQvh0bIyKc4rnCkQOHXMWKO2GacZe05E7C3qPSm6
         oQ+gNCiyA2SBRbETEk561Z+pkHYa6gr/C6pSUSLxBlc0sxw8e4qKGwjk14mlgkcJFJcI
         TdkA==
X-Gm-Message-State: AB4q+uES+RNHDw3KWIWtYtwAojet5A9va2ekrUyoL0hV5IlMZK9dxfWB
	Hin06Uy4C/r/9UrClmW4mC8FM1Eg9aSR4vwWgMs/Z0cSWarDKbjN71GqWZ4ZkdMD
X-Gm-Gg: AZFdTZct8rtBS2ONp+E0NTOLv+fo7d+7GPUh5b60OWeXHfv4sZYiPabBFPJhHqE/p3v
	bM2fPzT3dsgMmU2HswmTSbNwL2KEt1A1LuMI1/SjDxBYTHmif1K1WErIegtZpmYWxkMsNvjJVHa
	2zxHgaIBBtbSZ3cgKq4BrqZBInQo/prsvNshyvo6nnts7Sb5Uw9+Gvl/y7seFscceXVawXOvTBM
	bu+I6V2p7qf/d0pKg2ldLzpKViDI1yhXCEbewRTaYXcExYs3LpM0HGeT5qPkB1WO7xAfWEsZPxJ
	C6Cr8eDA2nfpCzbF8kaUFvfhVRIrWurxD0mcgDQhKePeszZWhbkR7mdrb113JZbzHFO0+CCYwZV
	sJeweoZzcKAIwW/ZEkHKAfsqHRmELIhrBVgCh3VAI0O2l/jpFEdvn80cDkzMAqD04ZPcf7q/nKO
	SfV+nto1UeDk8RAUwTdITE8lbysD/Sqz5z3TpB9reMCgMdIQPolT5Vai7/FiLUaJb01cle57RDA
	lt5KL57GG9B3Cl76lZj2DyUQJRNMKGQbknlBDMxPl6spsbR/orOORbQBySU8T4KuFaDO54VjqIx
	Uin/oOrOjo/w+o8X2xlGiLlg9+ZavdxqQhv61jFw7LFcwpq0xRyMbcf8PGOb/AHLVKRY9vyr6Kz
	I3H9oeHlfimNnq3KLTs5zlUP7oGQ8iw2lfNsVLIIx4Sem
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr111798665e9.7.1798149156321;
        Thu, 24 Dec 2026 13:52:36 -0800 (PST)
Received: from blackmesa.station ([93.71.200.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm456882825e9.11.2026.12.24.13.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:52:34 -0800 (PST)
From: Alessandro Ferrara <aleferrara1998@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Alessandro Ferrara <aleferrara1998@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: allow IGTK key indexes on mesh points
Date: Thu, 24 Dec 2026 22:51:52 +0100
Message-ID: <20261224215152.3646039-1-aleferrara1998@gmail.com>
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

Since commit 8ff047b9c7b2 ("wifi: cfg80211: clarify and tighten key
checks"), cfg80211_valid_key_idx() accepts only key indexes 0-3 on a
mesh point. Before it, group key indexes 4 and 5 were valid on any
interface type of a wiphy that supports a BIP cipher, and RX group keys
needed WIPHY_FLAG_IBSS_RSN.

This breaks management frame protection in a secured mesh. With PMF
enabled, wpa_supplicant's mesh RSN installs the station's own IGTK for
TX (key index 4, no MAC address) and, for each peer, the IGTK that the
peer sent in the mesh peering, for RX (key index 4, the peer's
address). NL80211_CMD_NEW_KEY now rejects both with "key setting
validation failed", and the peering completes without them.

mac80211 still implements BIP on mesh points: it marks mesh keys for
RX of management frames, takes a group addressed robust management
frame's key from the transmitter's per-STA keys by the MMIE's key ID,
and protects such frames it sends with the default management key.
Without the keys, it sends them unprotected, and peers, which use MFP,
drop them. One of them is the broadcast Channel Switch Announcement
action frame that a mesh STA sends when it switches channel, after a
radar detection for instance: its peers then learn of the switch only
from its beacons. Seen with mac80211_hwsim and wpa_supplicant 2.12.2
with ieee80211w=2.

Accept key indexes 4 and 5 on a mesh point when the wiphy supports a
BIP cipher, as on AP interfaces, both for the own TX key (no MAC
address) and for the RX keys of the peers (MAC address given). Since
that commit, per-STA group keys on a mesh point do not depend on
WIPHY_FLAG_IBSS_RSN, so the peers' IGTKs do not either. Keep rejecting
BIGTK key indexes: wpa_supplicant distributes no BIGTK in a mesh
peering, and mac80211 does not protect mesh beacons. Leave IBSS as it
is, mac80211 has no MFP there.

Fixes: 8ff047b9c7b2 ("wifi: cfg80211: clarify and tighten key checks")
Cc: stable@vger.kernel.org
Signed-off-by: Alessandro Ferrara <aleferrara1998@gmail.com>
---
Tested on 7.3.9 with mac80211_hwsim and wpa_supplicant 2.12.2, two mesh
points with ieee80211w=2: without this patch, NEW_KEY for the own IGTK
and the peer's (key index 4) fails with "key setting validation failed"
on both; with it, each mesh point holds its own IGTK and its peer's
(BIP-CMAC-128), and after a channel switch the peer has verified the
announcement with its copy of the sender's IGTK (rx IPN advanced).
Built with W=1 on wireless/main.

Merry Christmas!

 net/wireless/util.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/wireless/util.c b/net/wireless/util.c
index 0a0823d1d..1e9891770 100644
--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -320,10 +320,13 @@ bool cfg80211_valid_key_idx(struct wireless_dev *wdev,
 	case NL80211_IFTYPE_ADHOC:
 		if (!(wdev->wiphy->flags & WIPHY_FLAG_IBSS_RSN))
 			return false;
-		fallthrough;
-	case NL80211_IFTYPE_MESH_POINT:
 		/* no support for IGTK/BIGTK (yet?) */
 		return key_idx < 4;
+	case NL80211_IFTYPE_MESH_POINT:
+		/* IGTK: own one for TX, per peer for RX; no BIGTK (yet?) */
+		if (cfg80211_igtk_cipher_supported(wdev->wiphy))
+			return key_idx <= 5;
+		return key_idx <= 3;
 	case NL80211_IFTYPE_NAN_DATA:
 		/* these always need to support per-STA GTK */
 		return key_idx < 4;

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
-- 
2.56.1

