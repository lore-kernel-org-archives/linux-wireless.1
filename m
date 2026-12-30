Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798647646;
	b=bejZ/PQQ/vpJa6lVO3bJq/1MXkejj8XfnTpw1vUtFFXXbwuVzZtQmudIXGpHsjomI8Pk
	 NmIlAVq5GaFt8JDOL+a99ECjaIQT7dZF8cASnd9KN1EbWqA2OFQ1kOSEgVBRjnghWESyw
	 m2VsW0YTfzNayV1Cis0i60wK+4ZtWH4xyn7kujP871SZ9ItG0/GlV2+U2TIOcIccBMtvk
	 FugHrqhOVpQ3CY1CD2+k6/v+CDMDKtT9VMOrep+t/cEqWllyqDwaj0fnEZFggqbcGN4vU
	 nFLLG1vZF1b3hHZrBFrQA+CGxxqlQgVS9u9m4rNbUkzA6f8sXZEbCesNprsnWXEX3cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647646;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dKqoIVsaoCPylR8bFK0qr0BIcCVFt5d94CkuCeakn2w=;
	b=Q6J+BDAfM4YXuRv2mj7Cm1W3xl7uyoCvzyXTVdz8I/x1BWjnRD79y/kzRLQfcEa8Q4Yb
	 fXolV82KnH21fsgvrAwJby0/LRdt0iM7Dv50RvutLrV38fp3WsZvd964d3/sa9KOwj1Xb
	 NIsquBU1Wz1jgnJPjAvaj5Os70sXJj8Plfo1mgf5Hm4zQFugh7hj4pYrOjwp7vJbjvIxz
	 8g3pA0Pthfoc7Wir8xajyWMAMJvZTcXO1kVsvUq38nFdCu7G9URbGhDTa+usyWf4J+xoB
	 azZ2+NbTKQpxa8RBcUMDMz+QmfCot0BU3gmYZHN7XlZthFZznM1I6QIbO0QU5Z1rztQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvjJCqe4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48C0606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 16:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvjJCqe4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798647645;
	b=bRV2fJ34guJ61XF/tykHmC9YQ2NgmUiZU2jvYBftLUT7Ur0BwXSdANrKP1RcjpghoqD5
	 mqUkrjjFz7wjJkjzE/obQm4y1IWxu+movEmDfDdfgpEz9dyYOxJweMcjUfQ4hPAykeqf4
	 Y8CvfGyzs53shg5XeVgmRJxfpydj+IiXEmRDkTxS/cIpgsUE8IpFBeR6FToQUzx7EhpEM
	 AgGWX/wCisxaPM4oTm9HNOFV5RMavah/VA6wTSG0/J71SMiFrJDXuljki4BPVfOp5o6r/
	 xXTx9Mr+KD2oXzo+Qwh2Lfq7xvTVk2WS+T3B7JQMcOZ3IFPGgnAor+wxnLFJQViiV1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798647645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dKqoIVsaoCPylR8bFK0qr0BIcCVFt5d94CkuCeakn2w=;
	b=C+ax0rUrZiDE9q+2fFoiwYqGFwEI/rMRgYC+yoYMNRGYH/xKxXx5DUVhvq0i7EK9lBdj
	 LmE0k/eeYq0SNI3p8aLxyMqZ6D+EA1IzooWubweTvOK0/NOCSgv+Z7DXDRqT/k+tt+LEU
	 gaHNuR2EwrtHiaFjWBig95Xi+U2zE3KwfzAvRy9oCflYHrJ863HuON4OjjPQ6zxGdyeGH
	 Zsd86oMvC2HZ1NfP1BAcLMQ93v6aMu3o1DrfRPwfYrcxEjQG3fkkBzk+DootiFJKtOZKQ
	 SYgTXvuqnpmpOA3xdSRkjBkpx1xifBJIXN26fyVXMh84mQhfCcFO4oD9m5KdeiV2XIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 406191F000DB;
	Wed, 30 Dec 2026 16:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647645;
	bh=dKqoIVsaoCPylR8bFK0qr0BIcCVFt5d94CkuCeakn2w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kvjJCqe42jlPldD20MvGT/+PXmsUb3pivpDN+AdodRC3dGq/1JtRkF1CpCVDCOzG6
	 1WqVQI3ULhKRx6fwfqC+yRLyQ+7MZfNiILBSFu905YKDlzQTU2rHCwO9x09BM/8zKX
	 SzL8XVmiqlgJ9fqbWDN6/djnDq2XxihTB+oxJGEpTqOvwPAG/LeDS/P5gLE2VqpC4F
	 hPIzS8E9eQidJhnDnSC+SG7MlNXiehccTYwCzhcgy+1xhzmlJKUbopKYvArR/exZc9
	 9sg3Gebm0fv0U7CQAgs8Na2rYNyeOeqxeiefNLkcfpLcgZKqmbNFA1tn22ZL5w9V1O
	 xtBd8wqAbx86A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C921158BC4;
	Wed, 30 Dec 2026 16:20:44 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 17:20:43 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: keep the throttle state when a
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
Message-Id: <20261230-mt7915-throttle-v1-1-a82a202520f6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw6CMBBFf4XM2kY6BAR/xbjoY7Q1WsxMNSaEf
 6fF5Tk59y4gxJEEzs0CTN8ocU4F9KEBF0y6k4q+MGCLg8auVa98mnSvcuA55ycpg76bxlGj1wb
 K6s10i7/98QIlHuD6t/KxD3K5ntXOGiFl2SQXqkrWH/d6XTcg4P0YlAAAAA==
X-Change-ID: 20261230-mt7915-throttle-a2d398812d1a
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798647644; l=2703;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=KrnrrOPAr/XCxq6tfzVHB/yQDTf6A7Pi0Q1KZtZ14P4=;
 b=g2yZKeOl+lRkr9NQ1OPA0+1V6QZbp4bUD3wgsetQEx0OsZo5VxrwaQFJRmDjvY7GYghszW9e0
 UeLyWb/HjGyBoMqk2UUFLgI6HM5V7wVRYS5avFeabFnxmPluukD2/pP
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Reply-To: achterin@gmail.com
Content-Transfer-Encoding: 8bit

From: Christoph Krapp <achterin@gmail.com>

mt7915_run() always sets the throttling duty cycle to its maximum, but
cdev_state still holds the state set through the cooling device. After a
band was stopped and started again, or after a full chip reset, the
cooling device reports a state that is no longer in effect. Writing the
same state again does not help, because
mt7915_thermal_set_cur_throttle_state() returns early if the state did
not change.

A state set while the band is stopped gets lost in the same way.

Use cdev_state to set the duty cycle when a band starts.

Fixes: 7d12b38ab6f6 ("wifi: mt76: mt7915: call mt7915_mcu_set_thermal_throttling() only after init_work")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug, write the fix and run the test
below on my router. I reviewed the patch and the results.

This is the same bug as in mt7996:
https://patch.msgid.link/20261229-mt7996-throttle-v1-1-10d2310fc2fc@gmail.com

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there. For the test, I also
lowered the minimum for temp1_crit and temp1_max to 20 °C so that
throttling starts right away, and logged the thermal events.

Duty cycle reported by the firmware when throttling starts, with the
cooling device at state 60. State 60 in effect gives 20 %, state 0 gives
50 %. The values were the same on 2.4 GHz and 5 GHz:

                                   without the fix    with the fix
  both bands stopped and started   50 %               20 %
  state set while they are stopped 50 %               20 %
  full chip reset                  50 %               20 %

The driver with the fix also contained the patch "wifi: mt76: mt7915: keep
the bitrate mask over a full chip reset", which I am sending separately.
---
 drivers/net/wireless/mediatek/mt76/mt7915/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/main.c b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
index 4bb3e86c85c7..81a821fb679c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
@@ -58,7 +58,8 @@ int mt7915_run(struct ieee80211_hw *hw)
 	}
 
 	ret = mt7915_mcu_set_thermal_throttling(phy,
-						MT7915_THERMAL_THROTTLE_MAX);
+						MT7915_THERMAL_THROTTLE_MAX -
+						phy->cdev_state);
 
 	if (ret)
 		goto out;

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261230-mt7915-throttle-a2d398812d1a

Best regards,
--  
Christoph Krapp <achterin@gmail.com>


