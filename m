Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798668115;
	b=Y1iX8sR5fHFQb5pBv0zz1EsDyeNizYO8P6eHEf8Aj2HqwMh0fPsLdOJ1uMjbqEnjPMLq
	 Ht5g3Yqom854mih35reQz+ZmSOFnzjpEfH6LxbcdAUS/0aAoQVzEnBdxWaAZlv3GlZqMm
	 n0/XOvk6intUr9juRll080vKajU9CR0ajcNBE6w6qRcXzILWXvGIU3i91uQ3u4L2/aPcA
	 YSZRQi18S7U7snqY1fIpVO1Qf4GIUUXxElLa6O6iiIaaeK+lGLyBtur/sAfpFGfxNAxSz
	 i0iFUaNiOzUSRJq6YOm13wyRqv64VPKSeJlsCWY+z4sSecj9+GI416JH+gnLs2GJ9IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668115;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CAVeXV4Epjtqjg8FjViNyPni2nCZzSbAoNKwDQNztjc=;
	b=TRt807heQ1lJ6gRy9X1HiIciOIAyahaih0GTMN2Z/tssSesDNFQ3Tc+FImV1KVUKoXlP
	 7y/aA7kT9EKpM5AX5uJjG8pVjDmp4H0Z0djA17OXgoJOzbTyaBEdcPnpS4dYFm7ZH/Fdb
	 Ih0yP/kAhHS6cjOWQlhqO2qwviM5hvFQxJ3B0IFYtWTUhHEXCw8a86wifpsPD9KxSijMg
	 r8xsLP8XFGqONaC13orb8sCQWDfket8o30lJYlvLvjRaSQkNEOSkcDVLn5j7LT1FQd8o/
	 HJrdgoJMFgQERoNiTaBfJZow2+lQEYDxpmp+Kv8SCKQaXvgnwUHJCTH0tzcutPpVy6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbM71Ajb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35D6606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 22:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbM71Ajb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798668114;
	b=j3stDmpbXh7mILUzBCd57x/I4i+p8S419/RjggbyskraeDsIHhS0b04EaKEBZqbMOyyt
	 nj+V2FDQia4wKcGoPgRCQK+W71u8mShLwRmWfmacGI4rC7UmD9dcXd00idKSxRgAVm5Fd
	 X9Z6U3eef2GpuFt+Zbw4yLrhdyqRHHcNglyEJYOJMnfIFt+bOqpFLT8GMIEtM9awFi//4
	 zF8RemfOPqv0Gd3xsyBabzznMMat4k03a2Rhwr27lVkRez/Ip2PNfzvFqdiRAW7Pk1piV
	 xF/JJBu3rHkTbc2gVnl1fxBvyS2v3Xh6yzp80mHObO9IuxaS6z/UewCun24p1FRnFQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798668114;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CAVeXV4Epjtqjg8FjViNyPni2nCZzSbAoNKwDQNztjc=;
	b=0dWOrrCHVUsdVm9IVKlA0LErXKhg1hsh0oDK1ciMoZY3OzX7FOOtS/nf4ybpdOm4JKc/
	 pot9eds1MYLx8KtCAZrRoAD/feXW5C55C2P2c1LR6QJF8g4HEPH/IgP0rbDjMN7dS8ey/
	 oW5vYg+Su8lLVOpGJdJxjO/cZX1sSV3iDnjB3XuNp2mfZWrQiDs8DcuRSmZuITqi7+LoF
	 eDAHmEnBtpqCkdUK7t5X3th8+s06FoUdC/DTSBMcmsvDcIIWwF7usJR9qmgiwq3rmEdSL
	 uiBrzTbum1/o7Ec+9w7iqM6snQmRDWuhLS8KroDiSuydIrGuKcaJJ9gXAEhyN1KS+6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2513D1F000DA;
	Wed, 30 Dec 2026 22:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798668114;
	bh=CAVeXV4Epjtqjg8FjViNyPni2nCZzSbAoNKwDQNztjc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hbM71AjbArIK9+Mpbs1sp36POdX7/wYG0zn2Cn97C80BTxlgnxkZXGhECdBKfUPBy
	 Wn0Yqvi8E8keBfjASrMbqkANdJasBgCB5ufmNbVGK6GTurfdgGCiOt3EgbvlA6wReG
	 POQiMKNft+h2vWEDoh8h9jbCDi1rWIBVvSCc2cNsDu8b+Y4JSX8UZaYAPJMTEtLZ1v
	 oZKYu6qytdlEEVeRpq16UGcIHtu8NlTuDAygxnfooCuxzN+0PXS7+3lwcVF927Ao2I
	 ztBWC7KQJALtyzGLpDGuEAyjPSSa2soDe5FHBFbVzXp+npxbu0OYls1KbkRVJbdN8s
	 WKweLTzq1M1zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA22E58C8C;
	Wed, 30 Dec 2026 22:01:53 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 23:01:53 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: do not count the time a band is
 stopped in the survey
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
Message-Id: <20261230-mt7915-survey-v1-1-72c895f6fc66@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0JmbQOtUsGrGBeddpCaWM0MEA3h7
 ra4fC/v/xWEOJLApVqBaYkSXymDPlTgR5fupGLIDKYxVptjo57TudetkpkX+ioabEc9YmfDCfL
 mzTTEz/53hZxauP2tzPggP5Wr0qETUsgu+bGohKHe6237AcaeTkqSAAAA
X-Change-ID: 20261230-mt7915-survey-ef68e9bb86d4
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798668113; l=2841;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=OVHqLet0wVmn9LiDTnahABs3GIkQr0Y2Q0hYG8CPdo8=;
 b=IFff1tZmfDTlzRE6RgwPwRxAq1OgzAiuPBKunNrgImCcScZ+i711eAAxcB/TVrdZbqQjcrsnn
 3vRtwWwyp+pDSWBlPj+JeOK1IaPfD+rM9qXHhhEFi2ybCFPei8gpz/O
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Reply-To: achterin@gmail.com
Content-Transfer-Encoding: 7bit

From: Christoph Krapp <achterin@gmail.com>

mt7915_run() normally restarts survey_time only on the first start of a
band or if no other band is running. When a band starts again while the
other one is running, the next survey update adds the time it was stopped
to the active time of the channel. This also happens after both bands were
stopped, to the band that starts last.

The channel then looks less busy than it is. hostapd uses the ratio of busy
to active time to select a channel.

Restart survey_time on every start.

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chipsets")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug, write the fix and run the test
below on my router. I reviewed the patch and the results.

This is the mt7915 part of the bug I reported for mt7996. mt7915 needs
both patches: [1] stops the counting in mt76_update_survey() while the band
is stopped, and this one leaves out the stopped time when the band starts
again.

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there.

I stopped 5 GHz for at least 25 seconds and started it again. Between the
two survey dumps, it was running for at most 12 seconds, so the active
time of its channel must not grow by more than that. It grew by:

                            neither   only [1]   only this   both
  only 5 GHz stopped        33 s      33 s       4 s         4 s
  both bands stopped        36 s      36 s       6 s         5 s

I also read the survey every 3 seconds for 15 seconds while 5 GHz was
stopped. The active time must not grow at all here. It grew by:

                            neither   only [1]   only this   both
  5 GHz stopped             15 s      0 s        15 s        0 s

The busy time did not grow while the band was stopped.

[1] https://patch.msgid.link/20261228-mt7996-survey-v1-1-5e8710223f68@gmail.com
---
 drivers/net/wireless/mediatek/mt76/mt7915/main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/main.c b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
index 4bb3e86c85c7..a8160036a6fd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
@@ -81,6 +81,8 @@ int mt7915_run(struct ieee80211_hw *hw)
 	if (ret)
 		goto out;
 
+	/* leave out the time the band was stopped */
+	phy->mt76->survey_time = ktime_get_boottime();
 	set_bit(MT76_STATE_RUNNING, &phy->mt76->state);
 
 	if (!mt76_testmode_enabled(phy->mt76))

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261230-mt7915-survey-ef68e9bb86d4

Best regards,
--  
Christoph Krapp <achterin@gmail.com>


