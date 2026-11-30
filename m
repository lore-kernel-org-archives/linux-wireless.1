Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023760;
	b=ej+DqCcrYlA/sAzZCUcW6R5b0hab7MZigdk4cLE7Jlvoj8mTEAcUqSsY8aiCgXsgm2iI
	 jNOKg2xBs1gyX0CPjhSuFD1E1m3cl2CNsmIf3tSOjnKqPEqj0XfbtcNO6tEIpyGKa3GxI
	 Q9mfinqHKqI6qvZVfy4ZgY70YwphZr8I5dZ2d1XiaMOOAEzpDbEOnZeOokujk6QABMSVL
	 N2CP2pseGss/s0eVTjB5+HkrfDcVF4cll/59auDk+44IllNUqLd0PsRjTxU6OcwW1YMqG
	 8bWWmuQB2Ohy56itu7tkZyWgWTjupu5S+ZA/vBa9krRfkGvyKhpktlokZ9q44y0wBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023760;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+dMkqID/jmdo6bfCSSpJF49nc9xP6cOadfjH61jchK8=;
	b=fqcOvVzAsTSKiUod61lQU3j8dXMEz52HQfeOE3vfJa5uogfgp45uRwh0AamVfPmkyCpU
	 PbAG1ecEh7i/Eed0+qE2aQ0w1dgvFv7J9wUXay63z5960XD5j28ur4uS28FclCTgw4PnZ
	 LkrbQo6oQTVUzwYyaqGB3R2qWL6VEfW0ZW2l1pFP47ueryOCy5S/PJRyDn0YYRSSu08Mu
	 CG89sakR7zQhVTyEn+RFq3rilLfPtFYSjLeO0c7ixx+2R9T1rqzxB3hAqcmXUsPD/aBgM
	 u21DToIzBiN/DO1BRw/+9CpW2S65vL2SEdcQNOopreOrpO+gdG9yrVOrfgYt8rMt47A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yK56Sled;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=eS0s6sbQ;
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649EB606A688
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 07:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649EB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yK56Sled;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=eS0s6sbQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796023751;
	bh=ydV/jVVRWlcHWZMo0bXps+h1JffJ6/nITxHdt5beh1U=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=yK56SledY/a4zDMkJAh8chjHcrJUcRDHxb2iGwf+n0IClpDW/rFt3cwCu2nGUexjP
	 B5UlyTz+3C4NnA8ZTG4kn/Vqd4UDW6EpaBxgrjVJY7AxGJBAszAla7L0a5Vv1jNCaX
	 NDVFpJsVet4PhRzNopAYWoxy+7EDWRqY4wDjyD2ddHjCu3GGt4zrvnXCOwhkRX1v0T
	 GM8gsV9z+5aDBqK/zNY4BUdWGkqyuYqSL3X1J2ak9ccmu1sIHGGHQUE1hhtx40K/Xa
	 xYzSKJAgGmU50KlSS0NHi1ccPuXKW7njjXl7tYQc8mjhdQvA4U8lwT5dR2UIE1Uhu6
	 trx+cXGpyGJUQ==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id pB-enUXcQ5GPnFG5gSVwog
  for <linux-wireless@vger.kernel.org>;
  Mon, 30 Nov 2026 07:29:11 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796023751; bh=ydV/jVVRWlcHWZMo0bXps+h1JffJ6/nITxHdt5beh1U=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=eS0s6sbQ//0ZVKAcHuBYnBKP4vJkZbI5Fi+mKRzlhPzypKE3psfe+XYIW78/uaaL8
	 RRQF/LejpVZPmyi/WZqpdUARBBLGvELnllr1JV1X0IX2AVkNerKAMUJnyIsCRk19aK
	 rf2x8dfc5hXZ7tSpFNVlpEub5meGl/IShTUVgknswnPNvISHfOLFj2WIVU5ay6uyk8
	 3LdpLFVffaQWT1kKBCnAphouOG6RxpXzdro2d6D6BTy4XV9v94gyd0+kt5HUPjB7XA
	 Cz3eFbpBe/9UYVzRRzuvUv6t3ReBgd9vHqlDIp0eD7UAUlS4vl/BsV7mvRACv/0gFx
	 YsXkOqcrFJx3g==
X-Session-ID: kEzjs2ARQyeeSqiB24s3Xw
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: UwnlaxElFqJZ+HmwFxKw+6E=
Received: from d20be28ee783.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id kEzjs2ARQyeeSqiB24s3Xw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 30 Nov 2026 07:29:11 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: don't add interfaces while unregistering the hardware
Date: Mon, 30 Nov 2026 16:29:11 +0900
Message-ID: <179602355921.3998312.3726184549033788769@skku.edu>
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

ieee80211_unregister_hw() removes the interfaces and drops the RTNL
long before wiphy_unregister() marks the wiphy unregistered. In
between, NL80211_CMD_NEW_INTERFACE still finds the wiphy, and
ieee80211_add_iface() adds a new interface. wiphy_unregister() then
warns that the wdev list is not empty, and the netdev outlives the
wiphy, which the driver frees right after. Closing the netdev later
uses the freed wiphy:

  WARNING: net/wireless/core.c:1383 at wiphy_unregister+0xa69/0xca0
  ...
  BUG: KASAN: use-after-free in __mutex_lock
  Read of size 8
  Call Trace:
   __mutex_lock (kernel/locking/mutex.c:625 kernel/locking/mutex.c:821)
   cfg80211_netdev_notifier_call (include/net/cfg80211.h:6989 net/wireless/core.c:1832)
   notifier_call_chain (kernel/notifier.c:86)
   unregister_netdevice_many_notify (net/core/dev.c:2353 net/core/dev.c:2367 net/core/dev.c:12776)
   default_device_exit_batch (net/core/dev.c:12847 net/core/dev.c:13570)
   ops_undo_list (net/core/net_namespace.c:206 net/core/net_namespace.c:253)
   cleanup_net (net/core/net_namespace.c:713)

If the new interface is up already, wiphy_unregister() instead waits for
it with the wiphy mutex taken inside wait_event() and warns "do not call
blocking ops when !TASK_RUNNING".

With mac80211_hwsim, a user in its own user and network namespace gets
there by adding an interface while it deletes a radio.

ieee80211_unregister_hw() frees the TX flows with
ieee80211_txq_teardown_flows() right after removing the interfaces,
under the same RTNL hold, and an interface added later would use the
freed flows. Refuse new interfaces once the flows are gone.

Fixes: f0706e828e96 ("[MAC80211]: Add mac80211 wireless stack.")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype. It reproduces as any user
with mac80211_hwsim built in, in its own user and network namespace:
one thread keeps creating a station interface on the wiphy of a new
radio while another thread deletes the radio. The interface created
after the radio's interfaces were removed is still there after
HWSIM_CMD_DEL_RADIO returns, and leaving the namespace triggers the
report above. With the patch, the creation fails with ENODEV and
nothing is left over. The reproducer is available on request.

Found and tested on mainline 9437ee8b6cf6 (v7.4-rc4-571, with KASAN);
the patch is against wireless (35c42b20ac87) and also applies to
wireless-next.

 net/mac80211/cfg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9d7c03b6a6f8..8103ac041b3e 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -227,6 +227,10 @@ static struct wireless_dev *ieee80211_add_iface(struct wiphy *wiphy,
 	struct ieee80211_sub_if_data *sdata;
 	int err;
 
+	/* the hardware is being unregistered and the TX flows are freed */
+	if (!local->cvars)
+		return ERR_PTR(-ENODEV);
+
 	err = ieee80211_if_add(local, name, name_assign_type, &wdev, type, params);
 	if (err)
 		return ERR_PTR(err);
-- 
2.43.0

