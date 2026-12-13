Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137542;
	b=KPGy5qhDwFajXv4KAvQH8xzKVCBMdi2ByREhtvl/m435YYUpFBZ2tLaPDriOoGSraZ2c
	 hPHbsZ2E1jyfIfOgE9Wj/1ASH+95Xta40zgdmvvdUg77ZbC0Gbyr3eL4Bj2LbUmTkYuNS
	 bAYp2RLDLxiz1scOj/m2gvLaaPvgmQkcGWiRiU/b4kpizB22Y7CBvxGkUFe0Aj+BVLpRB
	 I94n9Cp2W/dk1OrkTVUGphKu7ledMJVze9yGjDG7G3vkMUZ0MS1UVNi3ScT9bPyTnUcrw
	 MlnSEqAKgRG7H24aCoJ/h2Y3+2FULtifZOQJwj0S80wjkfR8OxG+3vyyFVj/n3UNhUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137542;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vjAFGQT+JRcTMTWxzToullVfF+hzT75NoM0KkqJZoGo=;
	b=5AX5Ib+R6vKm4qymShPqOE/Iw2PZ6298JeKc9WxaQ01Nn/LfvnSOmTHE0nm1FkSRnOTK
	 FWFzdU8YpBm/iTMKfQ7WzgHChAvMKVU6tdWQwGcnlz2cx434P7v+ndBg9bnsPac7HJqqq
	 EopFsH42LYvjmrKT7XJV6ekmjnYd1+4tBce8b2jZGHGgH3XzD0/wsHGzAlnoAnNLSDUOL
	 L4mwKir1Ok2HgIT9nfSvy6HbqPtdbNoqz/xa+GZXXF7I+O6+vK0heQHjxh72ttj7DjTFD
	 5SfOCzgmUPKK0sCJg5ISPx/pCyIaVDxGBjSHzZTprmozhdBqTu9Vwk0RcGobI8WsJMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=eXkHr3dv;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B109606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 04:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B109606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=eXkHr3dv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1797137538; x=1797396738;
	bh=vjAFGQT+JRcTMTWxzToullVfF+hzT75NoM0KkqJZoGo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=eXkHr3dvi/sRBz54cnMF+53sBL0GP33ozQcTS+YjjdWBY3Rv/qrhjVAVtQqR8/+W7
	 gPbmgGURE7pSrVHr7yjGm6A5qkxps3kApmMz+4uNEXcuMCn9IINAE50reeotxxwLK8
	 qsM06oS7fImilneh9NCU0Pkonk7RSCRsF1bThT9dh8Y3mLenlcFtxARr/eYlL5UYbX
	 h8cf2LOaMtovPoeRe5MFhzwLXBBBDmnAgW4YPYKBv6bqdKZeqdU/Ez4tDUGFGikE3H
	 +M5z9rIaT8QBnzT8SJ5ofKeNRuZHyuXYU8W1WaKYYikFHQByf6XCFm3cWdWpbqQpvZ
	 u0l7xFczwufPw==
Date: Sun, 13 Dec 2026 04:52:12 +0000
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: [PATCH] wifi: mt76: mt7915: synchronize station removal with polling
Message-ID: <179713752576.2937128.6699460396531023766@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 201d813cece1490ea76f6a17009c9bb98062d2a5
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

mt7915_mac_sta_poll() moves pending stations from sta_poll_list to a
private list. It removes each station from the private list before
dropping sta_poll_lock and continues to access its driver-private data.

Station teardown can run after that list deletion. In that case,
mt7915_mac_sta_remove() sees an empty poll_list and returns, allowing
mac80211 to free the station while the poller still uses it.

The synchronize_net() between the mac80211 station removal phases does
not close this race because the poller can enter its RCU read-side
critical section after that grace period.

Enter the RCU section before detaching the global poll list, and wait for
pre-existing pollers in mt7915_mac_sta_remove() before returning.

The issue was found by static analysis.

This race was reproduced as:

  BUG: KASAN: slab-use-after-free in mt7915_mac_sta_poll

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chips=
ets")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c  | 4 ++--
 drivers/net/wireless/mediatek/mt76/mt7915/main.c | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/=
wireless/mediatek/mt76/mt7915/mac.c
index b3d4abf6a9edd..95c30f1a06ea9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -102,12 +102,12 @@ static void mt7915_mac_sta_poll(struct mt7915_dev *de=
v)
 =09LIST_HEAD(sta_poll_list);
 =09int i;
=20
+=09rcu_read_lock();
+
 =09spin_lock_bh(&dev->mt76.sta_poll_lock);
 =09list_splice_init(&dev->mt76.sta_poll_list, &sta_poll_list);
 =09spin_unlock_bh(&dev->mt76.sta_poll_lock);
=20
-=09rcu_read_lock();
-
 =09while (true) {
 =09=09bool clear =3D false;
 =09=09u32 addr, val;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/main.c b/drivers/net=
/wireless/mediatek/mt76/mt7915/main.c
index a03d89aabe809..7d5b9bc9d8673 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
@@ -896,6 +896,9 @@ void mt7915_mac_sta_remove(struct mt76_dev *mdev, struc=
t ieee80211_vif *vif,
 =09if (!list_empty(&msta->rc_list))
 =09=09list_del_init(&msta->rc_list);
 =09spin_unlock_bh(&mdev->sta_poll_lock);
+
+=09/* Wait for a poller that moved the station to its private list. */
+=09synchronize_rcu();
 }
=20
 static void mt7915_tx(struct ieee80211_hw *hw,
--=20
2.43.0


