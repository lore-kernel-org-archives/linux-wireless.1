Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062739;
	b=4TpCUQYLjWAoDqycXCbZIYzvfTB72JpVDtXE2UUHIMbTCQGcgolMXUTgzF45jLmSW+2p
	 3RVHWKVrXvXwJbRcVCod/v3FHYmo2EGaUzh2fxPaHIlR+RELcpHulrPSy/fyLJ89RYWDK
	 VSbZtvC/rvFNbejwEVO+RJlFaM4dhE9ZpKMzKcT1zt+rUdBtGJOFbMA6B4cUvHfPXDu7I
	 EhOj7hB4ANZvpAJ4gU7WXMw9TgmFlsxQJ/hCR3m/Xq1AdaTnNH53ynwzAbruyQ8MmENNP
	 yWTiH3kXIdZKTuTsI5SfdDqmDv5TYILQHxFCBbGcNxcI5LDwerOQyRTBqiPOMUo7B0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062739;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UwbkxwH5YQTnOWFvHu8fRz2VxBZ8iLQEp44Qh48J2CA=;
	b=z47AgvSvXw2+K+Fg3H9g8zOHEWUvfvMmi9jrNIfnux5YOefZZB1R6I9cSXntopRWxwxm
	 DFk/i59ioSfi1NR8De2PTDfePFoXarO3r5+csygPru2EOc/NvXbsJvobtQkAZ8wJFn5p0
	 laypxSU8T2uS7Zq1PsaFn9pp0ambLr7NghbdKDtap9SKufoJH6axd3lnoFJGy2Q/Epqrz
	 w/0xJz5mCXUQ7TiI4r+ztCQK36AoLyi/gAc3lvWC8ivssLSygpX1MsBxcjDei4OHn8ehm
	 sXrV8Ex8uy2DNUQjOa5LxfD7t9DSIQ+7zxXRSBMiqNGzM8UJFAnUndPtlgk8kepqU6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=AkMJe62O;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00452606A338
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 08:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00452606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=AkMJe62O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Uw
	bkxwH5YQTnOWFvHu8fRz2VxBZ8iLQEp44Qh48J2CA=; b=AkMJe62OEUZ1ri4Uka
	ICVnODCnh3Auqtblun/wRy1aU1y9lGF5GIshHnjMWRdfB2olm10QKdkG939zrlJ4
	Kr/pdBC9cuLIekb9DTykfh3cFMmMJvIIuUsj4JGuBvmXP2UZYNfoInvj+i7fVhyk
	B9+5UD2kFhlTyHuOr70Nw4x1w=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnH5kcAB1r5_sqEw--.52735S2;
	Sat, 12 Dec 2026 16:04:45 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Vahagn Vardanian <vahagn@redrays.io>,
	Xiang Mei <xmei5@asu.edu>,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: unshare cloned skb before writing mesh header in fast xmit
Date: Sat, 12 Dec 2026 16:04:44 +0800
Message-Id: <20261212080444.1256687-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDnH5kcAB1r5_sqEw--.52735S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zryfuw45Gr4UJw1ruFyUZFb_yoW8Zw4kp3
	W5Kr9Yqw4kJr1xAr95Ga1jyFWfuws5AayfGrWkZFyav3Z0gF1kXryru3y5ta1UAFs5CryS
	vr4kJr1S9a4DurDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UJwIgUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlh0psGsdAB1SvgAA3V

When encapsulating a frame in ieee80211_mesh_xmit_fast(), the linear
Ethernet header and headroom should be private and writable before
pushing and writing the 802.11s mesh and RFC 1042 headers.

Currently, ieee80211_mesh_xmit_fast() only calls skb_share_check(), which
leaves skb->head shared when the skb has already been cloned (for example
during bridge flooding to sibling ports or AF_PACKET outgoing capture).
It then calls skb_push() and memcpy() in place, overwriting the original
12-byte Ethernet destination and source MAC addresses in the shared
linear buffer before __ieee80211_xmit_fast() runs ieee80211_skb_resize().
As a result, sibling clones forwarded to other bridge ports or delivered
to packet taps receive frames whose Ethernet MAC header has been replaced
by the 802.11s mesh and LLC/SNAP header bytes.

Call skb_ensure_writable(skb, ETH_HLEN) after skb_share_check() so shared
linear buffers are unshared while preserving zero-copy handling for
headerless clones whose header space is already writable.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU with mac80211_hwsim
on mainline v7.4-rc6.

Fixes: d5edb9ae8d56 ("wifi: mac80211: mesh fast xmit support")
Cc: stable@vger.kernel.org
---
NOTE: Add your Signed-off-by: Zizhen Liu <pointerliu@126.com> above the
'---' separator and delete these NOTE lines before sending.

 net/mac80211/mesh.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
index 8f8814125375..01d75b760d81 100644
--- a/net/mac80211/mesh.c
+++ b/net/mac80211/mesh.c
@@ -800,6 +800,11 @@ bool ieee80211_mesh_xmit_fast(struct ieee80211_sub_if_data *sdata,
 	if (!skb)
 		return true;
 
+	if (skb_ensure_writable(skb, ETH_HLEN)) {
+		kfree_skb(skb);
+		return true;
+	}
+
 	skb_set_queue_mapping(skb, ieee80211_select_queue(sdata, sta, skb));
 
 	meshhdr = (struct ieee80211s_hdr *)entry->hdr;
-- 
2.43.0

