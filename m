Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060062;
	b=gQC5DRyX09a5DgkYImqOHkGZ1VpB0lMze1wnG65oQIf6WFbOOcvavvFm5/qMMkPKw8P9
	 Z4KeTvRDGEN2x+HwBVLUMfM98lzRC+njwLyie/kkfLHRHKDzCtzvPBZh/vpLWktHkNoTW
	 M9djZmhijeiCxMUZQBWpQV+BtfXVmR2kYmlOgAgt3tJdyWd7SwSo8siaoKOEuM45wWVmM
	 TlSNObPGsbgp0x2VCQkaIZed5VBonkXdNE5gmkUgiuOGz9EKGQOyQKRUy7+A4ZIrE17TE
	 3glQ/KyeFapcMq4dOcsZwiWAz+75VMosrHm0Vn35vTaXiGE28nLS4fV9MdRq+FiP7Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=;
	b=ZfNqReqvLclt85EzdLEVypc82jCSUYFJDLdWNJEnqcPQn+P4RNqK+9p8AD4rJ+omJDPP
	 kWS1kZ9USb+cLv9SEq07vmnoOJ6X0ryRkul+1eQyOC27spHdIKTS4PAn6JsZ/kLKQjsLi
	 04ge0Fn/upEK+Gw6fnTHP6ND2kwi8SSFl4VeLX4SW6tfSkco5Q+03g2WyNXIrjM7vjlKX
	 w4Yce2Z6gNS5eJVoMqKKipSZG5X/it+shTz64Qwg0a5cSRHF7d7NHuVyCS4seV+yfze2o
	 5c3XKZQLWZwRwDM+sKheY4gP987O36Gs2gMiWusBs6232IBFrJIJ2M8GlPEJ76IcYTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TidGE8Qv;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8033606A690
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 17:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8033606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TidGE8Qv
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8115679fac.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060060; x=1796664860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=;
        b=TidGE8QvggLCzzQaBWGp1JRfOkcrQBIoyMY7u71MQ+w3vvCpA26kdC2dqK9DZEJ6LG
         56Olezmsq/5aOl9j/6ajP0Ms8vgDjf0qn0L003tEJe3Th1wf7b7voSvoWdGFWw7VASTQ
         fX7IZ54cMBUob25mRT1kx4ceGRJSq6FFJoIRxFwu2iW7nE+yv3LywzJLCi/I5RKocFtB
         yQCtOGCWIzeGDq3NDgYTS+YceizXPSydCIQM5YysAg8eSfOLgs5amEMo55toPlmQaORo
         BmkzEp9DS6hU5F0i83oiOlAV9coRJEolLXvubecA7+Ev12Vx0QOt59rVCn34VdhS/JuC
         EJWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060060; x=1796664860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=;
        b=puBbPEoQpLDe8iaeZiBNhb26sOf875bV69mXUrbVhuWN+Ho8Kn4G13ZzCuid/KT0tz
         zHdH+6YnF77HCDCakeKxSs6KktuxopIVhW71cnXMqfVh7CE4FDB9+ER2Jiwj5sYINLYK
         35c0IIRPOmqui5GU4qvRGtAK34TGGLXPtPcXPmMTkL8ICCtYCK7CXf2/b83nMydYxz3+
         GjBpo7OTDEkv9aZb1bn1/EpCyKjCBjh44ze5B9t255BhEYRGQCZTWuMNWoIUkvXCaxzz
         Jl/wyH59nuxda6clbgxHZEuQJZ1c/nHfVKjbKkuP56OlM0BpbpjxH3CZ/I56EzDyYhUs
         G+EA==
X-Gm-Message-State: APuU4Z9ki3WD4hHMDo/cxGseiJQkevJhY8Gj4qDPjSrMnqe8J3Y7X8Xf
	BjV+zPMC9hWXa6bcb+SA4cZ7KHL9yFDjqEr1LsuT33FUvcm/s9oNxiVUrR/LL51XMhW/sw==
X-Gm-Gg: AZFdTZdRAU+BlGA8ULAy+mESpe8B/fA9LBLMXGNd8NniDYGwt71JpWiykDkwDGJ94ip
	QF9kkwHjrxnXdkjo4nckihWAv1TtAU58ATxzmzGppT0/kAIjXpKZGIO3X9/+sW3Qcr7jHTog6oC
	RziHVDvQ6zxp8s4LddL4zro68QnxB0rL2rqyJPXxejWVdgplySR2EnZI05lKAeeTpkO9EIWLsUS
	ju9vegkQ825KAjXPqZ5MjOWO0E9yXLNExGxevXHg+WpH/Gnlo5V36T6oFbi49DVRvHJ0naNm0ry
	kSjPXgzaTqSsNgRCrYjbnTH8t9c0nZcW1xhIsNRfhaapETaDqYC7QMZhO0tlnI0K5gjG1J8XB+1
	qKOtj+QNtez2q3nW9kcjEG7lHCf90fCdTIpdYjxIDnTsfNzPcCX89XhHFXhPc78Pc6ZRW9/+F04
	6y/Dm7pI24fa28XX31YL3C3wPPK/JsfQYkmV8cmdJBPfYA93Sa8ly+il+gvUj43WvCByoGx1gfM
	fQmRKmEiyBXc3qz7plKEa2BnmzZ99MhnIR2/nQb7DHewpY7FvAjexfS7fk+793Hgwa54S+dsb1S
	2pFZ3/YPKD8NsqoewhFQi4SPT8hT+F43se34XpBas62JmPWH70OLeoTa5T9V8uni2hWMpuacXFh
	r2V+fNVCZ4xbGRYJLx8sluIk1g+6kSq/TBcA2auy8tA==
X-Received: by 2002:a05:6820:1518:b0:71b:78f3:1e84 with SMTP id 006d021491bc7-71b78f321a8mr16734044eaf.45.1796060060466;
        Mon, 30 Nov 2026 09:34:20 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:20 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:14 -0600
Subject: [PATCH 2/4] wifi: mt76: mt7615: keep the other-BSS beacon drop in
 rxfilter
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-2-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=3931;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=o5QKTfS/cbN/eXiYC8vT2uYjsMZcHE1ZRW77fsS7+18=;
 b=2bhPOoqHvrBkFUk1Vb+bc0HmBzPOQV4hFuB90tzx4CvFyyWXvcJeMZbs01Zp1D9lbjrxNWm5S
 AcQXPEOTRAABB8pw2k1HpFq90zQaWhWryCyewX6OC5Qh/2NoqkuGzwj
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt7615_mac_set_beacon_filter() sets MT_WF_RFCR_DROP_OTHER_BEACON in the
RX filter register when a station interface associates, but not in
phy->rxfilter. mt7615_configure_filter() writes phy->rxfilter to the same
register as a whole, so the next filter update clears the bit again.
mac80211 calls configure_filter right after association (the interface
joins its IPv6 multicast groups), so in practice the drop is never in
effect, and every beacon from every network on the channel goes to the
host.

Since commit 7124198ab1a4 ("mt76: mt7615: enable beacon filtering by
default for offload fw"), mt7615_configure_filter() keeps the bit as
phy->rxfilter has it, but nothing ever put it there.

Set and clear the bit in phy->rxfilter as well, including where a
beaconing interface comes up. With the bit now kept, set it only while
the station is associated, so a disconnected station does not keep
dropping beacons, and clear it while mac80211 asks for other BSSs'
frames (FIF_OTHER_BSS or FIF_BCN_PRBRESP_PROMISC), as it does for a
monitor interface.

On an MT7663 SDIO module (mt7663s) associated in a busy 2.4 GHz band,
MT_WF_RFCR read back 0x001ce302 (bit 11 clear) and mac80211 processed
about 300 beacons a second. With the bit kept, that falls to the
associated AP's, and the SDIO host's interrupt rate when idle from
about 6200 to 3600 a second.

Fixes: 83b9f42aea98 ("mt76: mt7615: enable beacon hw filter for runtime-pm")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c  | 17 +++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7615/main.c |  4 +++-
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
index 3d7128cdca8b..53a5cc48da6e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
@@ -2277,14 +2277,23 @@ int mt7615_mac_set_beacon_filter(struct mt7615_phy *phy,
 	if (err)
 		return err;
 
-	if (phy->n_beacon_vif) {
+	if (phy->n_beacon_vif)
 		vif->driver_flags &= ~IEEE80211_VIF_BEACON_FILTER;
-		mt76_clear(dev, MT_WF_RFCR(ext_phy),
-			   MT_WF_RFCR_DROP_OTHER_BEACON);
-	} else {
+	else
 		vif->driver_flags |= IEEE80211_VIF_BEACON_FILTER;
+
+	/* Drop other BSSs' beacons only while associated, and keep
+	 * phy->rxfilter in sync: mt7615_configure_filter() writes it to
+	 * MT_WF_RFCR as a whole.
+	 */
+	if (enable && !phy->n_beacon_vif) {
+		phy->rxfilter |= MT_WF_RFCR_DROP_OTHER_BEACON;
 		mt76_set(dev, MT_WF_RFCR(ext_phy),
 			 MT_WF_RFCR_DROP_OTHER_BEACON);
+	} else {
+		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
+		mt76_clear(dev, MT_WF_RFCR(ext_phy),
+			   MT_WF_RFCR_DROP_OTHER_BEACON);
 	}
 
 	return 0;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index a7ffb3af9b9a..cc35880bef92 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -255,6 +255,7 @@ static int mt7615_add_interface(struct ieee80211_hw *hw,
 	/* a beaconing vif wants other BSSs' beacons and no runtime PM */
 	if (mt7615_vif_sends_beacons(vif)) {
 		phy->n_beacon_vif++;
+		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
 		mt76_clear(dev, MT_WF_RFCR(ext_phy),
 			   MT_WF_RFCR_DROP_OTHER_BEACON);
 	}
@@ -539,7 +540,8 @@ static void mt7615_configure_filter(struct ieee80211_hw *hw,
 			   MT_WF_RFCR_DROP_UNWANTED_CTL |
 			   MT_WF_RFCR_DROP_STBC_MULTI);
 
-	if (phy->n_beacon_vif || !mt7615_firmware_offload(dev))
+	if (phy->n_beacon_vif || !mt7615_firmware_offload(dev) ||
+	    (*total_flags & (FIF_OTHER_BSS | FIF_BCN_PRBRESP_PROMISC)))
 		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
 
 	MT76_FILTER(OTHER_BSS, MT_WF_RFCR_DROP_OTHER_TIM |

-- 
2.56.1

