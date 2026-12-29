Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798540012;
	b=s6/cHMGXm6DaGuuwoOVZ/Iu4u/BMp+0DMy/aEcOvWF1rMUL90BYQvSeEJ+tFLLVp6QQq
	 u7GjDwUKp2pG8h8g6l64LkHKmF+X7KOVGdoZ8vHl/CV72EbM87gp8aATe66uq4govUXHi
	 TupuO/p4uyaY/h6rbXYf9Xf7qgVgF0yMWb9Qkto2DBj7mni8huCbSk3fy44eU+w2tdzni
	 bRYHgyG5WCh/oBOrNwGJz8fkhZc3McUT0uKPSTKmBJBE7nCIYzmwefI+95wF1xboQCkYC
	 anipIRWAFwGHqL+Wc4dVAnNhQTPEtBcBvKIjc9FQ3Xw8ksalK3MKp6HWhafaKax+nAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540012;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tyyPRRh+MuHbui2+9u+EEXJ2pdgOX3Pa1c8s5NOKS1M=;
	b=sGtbN2OWAuDW5wdNv7t16NDHdDFXMzqgmiEzC7G4m8r5oWLcM5yeb5xWIUaXhLColsLD
	 QqeRP0p0N/E9LRmqTyI0ybf6FNFnxTgFNgOBlN8D7f/J031bhiEQy6SboQsC4AfekQ7yM
	 jdBGrQ8YQ2ywNDlrE3XnDLpldCSd73zSB01LFltnRnGc+s/NRM60RgD5x9ZofescDqLUR
	 Zoft7hq7xOFT3M9s4QJra4th61fLzJvlsJo8dYfcyHKVSCeTwS9NiJ3ZxoP27uwhpUKHQ
	 Vajhy+68q8KWi/dQM9h6KzU4I6/oA5xTVvrCOjlAoGnxl0Dm33G29Lk1SMxS+9CgTkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKCiyjPs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7035D606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 10:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKCiyjPs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798540012;
	b=utMGMuqYvwV7ebTQ+etHy+fjMbbEf/k68hCGd1AvpcfQzKf5TIIAH+ctjoDH6BhhvT8e
	 xb7JejBwQpSEH3X4P+Txstcwk7hkhq5yBsEsy7zc/R/yQaQCD3JWkoY+icZbxKEqHGWZl
	 iQEGYpHTg/Z7SbXW0W3+mOu6bFrQ3J4/yghRfmF6iPsmm5a94d2/tq7YupfTh+StKiXyl
	 xXK3v8Y3JG+f9oVMWQ8ip1vXylvyUA7D0ZKehORjEk0RTNJ2AY7gsxJzodj6uFcFu6XUH
	 bSGn3oMkjSV2trdZX/1bItChzN6uA+JSDFtdUkXrWDgKlvB6FhbNhjzG92ekauvYKIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798540012;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tyyPRRh+MuHbui2+9u+EEXJ2pdgOX3Pa1c8s5NOKS1M=;
	b=qF+Nn10S5DOupFJkSbtU9SWMCUflo6Q5BqSHbTi6JHw5JDK9Ku1LQqzhZzQzbgeGj9l1
	 7r+Gc4h2XiW8op5Y4b7ioRG0AMLyfzg+BTm98cW7iDEM6wAfpz9h0SJPxLf52A5LujJM7
	 pJLgfQJjxRlftuWoL0AAUpPlreDVOAd3hJlWySWJrcYHczOy3giIquwnP7yoe2cmUVL+g
	 socvCWyHMwpF01HPZw+ABOxpFIxoe1omFsGenfYhZUr/NhXul/BnZdGrNsw8wKsAG34tl
	 7BJFhs1rsRFYE4nH7HNcY4FdN23ihfeNwqPATkw0FqKARC6b9XdFo0SnpMYu83mk1HA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D0401F000D9;
	Tue, 29 Dec 2026 10:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540011;
	bh=tyyPRRh+MuHbui2+9u+EEXJ2pdgOX3Pa1c8s5NOKS1M=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eKCiyjPsKOoeei2aGNw75nMegE13puYQEp+7ronzBLNKHrIzTDEhRoZ/JYCUxB0c4
	 jVAPCIsVtZ/RGPPmWxq2XVPrxp78jbvSlKczxp0YXkhu63qXkWp485fOFauDO/vLXu
	 XnGzzHWbzdfPrtjt+gEU47pRaHuGAPBmTTMGraxEnpi+XcjJoJO/D4hipmRmRnQvRI
	 JyLfwiM1poHDhQEHhC3n7z4+987bH/QmXOVoQQPMG2ayj+FCcGDC1I8y0XQwGOwjy/
	 P3JlMk474LvQqewEikPMlD8AgSShhp5N9Ba3V3SUOa1JLpFqHRufDBRSuGjHaunMb0
	 0y+FcVELgs4JQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09F91585FD;
	Tue, 29 Dec 2026 10:26:51 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 11:26:49 +0100
Subject: [PATCH mt76] wifi: mt76: mt7996: keep the throttle state when a
 band starts
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-mt7996-throttle-v1-1-10d2310fc2fc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LMWqKQBsWrGBcMjIJRambQmDS9e
 6Eu38/7bwYhziRwHmZg+mbJU2mgdwOE5MudVI6NwRyM1cY49apH56yqiadan6QQUZ+s81bHEdr
 rzXTLv614gSZbuP5X+eCDQu2x7qGXdmZfQupTwbjf7GVZAUJTjJSUAAAA
X-Change-ID: 20261229-mt7996-throttle-bbb1869a61d4
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798540010; l=2666;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=zsKHNazUrkFZV42RrNNn1fHryCzDVHNm18Uthn9V59s=;
 b=qosjN6BygW1b9fR4QHpc1Lj8s9cZPhB2Gyz5n0wytBzHH7Gk91JI47QDWXG75fpMjhx8+pwaJ
 O2mH2yMbkz3DBF7JOBI3U9rr0CbsDRRXytRLXnuq2KBAOihWvuL/7Bd
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Reply-To: achterin@gmail.com
Content-Transfer-Encoding: 8bit

From: Christoph Krapp <achterin@gmail.com>

mt7996_run() always sets the throttling duty cycle to its maximum, but
cdev_state still holds the state set through the cooling device. After a
band was stopped and started again, or after a full chip reset, the cooling
device reports a state that is no longer in effect. Writing the same state
again does not help, because mt7996_thermal_set_cur_throttle_state()
returns early if the state did not change.

A state set while the band is stopped gets lost in the same way.

Use cdev_state to set the duty cycle when a band starts.

Fixes: 21f290884bc1 ("wifi: mt76: connac: add thermal protection support for mt7996")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug and write the fix, reviewed it and
tested it as described below.

Tested on an ASUS RT-BE59 (MT7991AV, PCI ID 14c3:7992), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and mac80211,
with small changes to make it build and load there. For the test, I also
lowered the minimum for temp1_crit and temp1_max so that throttling starts
at 30 °C, and used the thermal event IDs from openwrt/mt76 commit
d60b677dde52, because throttle1 always reads 0 without them.

Duty cycle reported by the firmware and download speed on 5 GHz, with the
cooling device at state 60. Throttling in effect is 10 %, state 0 gives
25 %:

                                 without the fix    with the fix
  5 GHz stopped and started      25 %, 241 Mbit/s   10 %, 101 Mbit/s
  state set while 5 GHz stopped  25 %, 235 Mbit/s   10 %, 102 Mbit/s
  full chip reset                25 %, 234 Mbit/s   10 %, 99 Mbit/s

mt7915_run() sets the maximum in the same way, so mt7915 looks affected as
well. I left it unchanged because I have not tested it.
---
 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3cea..57591f763 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -39,7 +39,8 @@ int mt7996_run(struct mt7996_phy *phy)
 	if (ret)
 		goto disable_radio;
 
-	ret = mt7996_mcu_set_thermal_throttling(phy, MT7996_THERMAL_THROTTLE_MAX);
+	ret = mt7996_mcu_set_thermal_throttling(phy, MT7996_THERMAL_THROTTLE_MAX -
+						     phy->cdev_state);
 	if (ret)
 		goto disable_radio;
 

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261229-mt7996-throttle-bbb1869a61d4

Best regards,
--  
Christoph Krapp <achterin@gmail.com>


