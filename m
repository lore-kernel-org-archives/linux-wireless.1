Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477457;
	b=Rv10SVXfzTYNgrvD/k5HL+rzGshjNPHHy7M5/CrJmdxpyio4GuReklD9GaWg5qvjSk5/
	 Mf/H6gPl7tMAop8YMVuA2F60t9hwZoqL669WRCquL85pf0vsIaWWgOKNHecjXAXiF8cwc
	 dpDOCyQ0VwNO+UMQ3sX++dpI8/nmoSLB4xzHxiTtZXIJi4LVvtPbDp2o22hTlhK+0VHNR
	 yyXDyS1rvLOP4iIDUuQiBx82YzyAn1DkoFr29n8gkpmzHs5gETq9Tm0tC1E0AitgFuW13
	 pzgqYGWp+sra8arxzX/NX+J+H8wc5hFptd37N4wYfbIwINYYWXWtEFqk2uUoTorXbmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LnqNjXurg1WQkqYnUgBbDgxOxA99fy2xwWXMHdJ9qyE=;
	b=EDfOP2TBzxohjhYs3HDn90sAlDsMK1++OULBjOAKlb4aGgkLqXi5B+SrT6KBpi7mGOjY
	 IJCR8Z7Y6mDZolhtVTwmluobfzqnv9WerrjgQYLkgmFh30CiIIa2GAKez+KysSYOo5Gkk
	 RnK1P8YjRRlZGfOAttxYVAFDh6SyRNo1NMZo0+JKtVG0uofMPxLrNZ5qhtsUXLD2plctp
	 l1hTRUmxWfxDSfahdiPFfjxxdQEDATa5zKdyrrsB2+llSCvhiTNmkdALzg8lGJVePQHPn
	 3egJ2KPTVWH8X2UhSlaXF3+bd1o2Jn5478PClnMeTuet/O+VItp00X3MOhD1wnNm5fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbV2xHCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97029606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbV2xHCa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798477457;
	b=Rf3mM8NJKwTPZwQvQU1QG81P9y3CtzTBXOLMXgBjMmzISurvhZNF0ub3DYG6SbyXHGi9
	 AYqT3hv+gfeStT3AzI+XV1BBNQDnHo7YAAHZa88fJN4PrB5GVPD6vRL3yGwbEdC0F6BnF
	 9gzrtWYya0eAenQSRXy1l5g7HDoA4sRWCX9r22SYI1/sPAdCLILfSDlp/e83W84YKzO3x
	 8bIjhhzEss1JSLxPhcXdf2Hl7g8f+lfqFrlw289Q1+K32/eB8b0Ktw/xCHPdUSGBjHukb
	 w6B96kT4LCvQAJkDY2nKjGk6OhPvom6Sh3u/ej+mw3s51i2CzauxXSfG9SCX7wdxyFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LnqNjXurg1WQkqYnUgBbDgxOxA99fy2xwWXMHdJ9qyE=;
	b=RO4bU0MMSGpwYOgI1TXjwv6AsemO4rQNOYw1F0cu69V44EeipO3MKuDwpwXQcMkYaQ45
	 S/FJfuUC+YoXqNC4uEN1W9iFiUgDivYkRCNL6LOAtKCyNxWc0f7jf/yqa/euRadXRK9W2
	 XcSSWiU7dDkPQtTDm+nePvfu9HmM9illtGbqY3kRElfuvtRZalX81QZlxPBPEI5in387L
	 QdGHzniTOpZoJG+x09WPyaDHTeDAzxqxnedzG558vVV0JH9cb1/CU1ov6ll6Rchm7Cmeu
	 UyphpTSzimJZCLNILUyLMUsMzPEHKnuNNHawJzxoXIlHRNKBPXUHDtnObyjudutoBKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC41E1F008B4;
	Mon, 28 Dec 2026 17:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477457;
	bh=LnqNjXurg1WQkqYnUgBbDgxOxA99fy2xwWXMHdJ9qyE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CbV2xHCaC8TlZxysp5WjJy0EuT3cbjZdOV7IRDSyo8EOVhTbaaP5FAz2U2h+v3c63
	 i5NRWWWuNk6qgjM6ZFn7e44yGzZ72YwtX9JesiD+LcmZYOiPIziQrZzT/bVX5zypxY
	 PiV9Cg64z7XkiwTZ+18cIyAELYgbvC6s5aRii/PQ5nkOYzYhuIuWSobixbTzGmwQYF
	 ZAWqystSXzsel+hAq4QJq6UUOvMEsSXlSd1ywzvQt6OXXnr3lmNtWqCNl2WFgTqUHJ
	 mboMrhLLDTtmEOdS+9aarcELxam9HpKsNfk153F40XQeKP+UvilUb3Xy3zHWbLdCFl
	 j+33GuBYKqX+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26E17583ED;
	Mon, 28 Dec 2026 17:04:16 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 18:03:59 +0100
Subject: [PATCH mt76] wifi: mt76: mt7996: do not count the time a band is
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
Message-Id: <20261228-mt7996-survey-v1-1-5e8710223f68@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw6CMBBFf4XM2kY6CbX4K8ZFH4PUxGpmgEgI/
 26Ly3Ny7t1AiBMJXJsNmJYk6Z0L6FMDYXT5QSrFwoAtGo1o1Wu69L1RMvNCq7IuauosDq4lKJs
 P05C+x98NSmrg/rcy+yeFqV7Vzjsh5dnlMFaVfTwf9b7/AKix/BWSAAAA
X-Change-ID: 20261228-mt7996-survey-8ad1e582fa0e
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798477455; l=3273;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=SaBKmgScTxaVCUEuZyOzr9Ddg+lrk+jR+6B742hq2bI=;
 b=6E37CB+yF6fRn8meLiOEeMESFDm20ElyK2TKXADT+cqRNNRkHnu2Ltn22QO9L8oP7mRxsNb+u
 0Av7sXpX7EcBJ1Pe9DWTnawO6oodMuNcVaXyE1Gr0E3TcQonLfkmytK
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Reply-To: achterin@gmail.com
Content-Transfer-Encoding: 7bit

From: Christoph Krapp <achterin@gmail.com>

mt76_update_survey() adds the time since its last call to the active time
of the current channel, also while the band is stopped. Every survey dump
then adds more time. When the band starts again, the next update adds the
rest of the time it was stopped, because mt7996_run() normally sets
survey_time only on the first start.

The busy time does not grow while the band is stopped, so the channel looks
less busy than it is. hostapd uses the ratio of busy to active time to
select a channel.

Do not update the survey of a stopped band, and set survey_time on every
start.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug and write the fix, reviewed it and
tested it as described below.

Tested on an ASUS RT-BE59 (MT7991AV, PCI ID 14c3:7992), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and mac80211,
with small changes to make it build and load there. 2.4 GHz stayed on, and
5 GHz was stopped for at least 120 seconds and running for at most 18
seconds between two survey dumps:

                              without the fix    with the fix
  active time grew by         138 s              11 s

With 5 GHz stopped, five survey dumps two seconds apart:

                              without the fix    with the fix
  active time per dump        about +2 s         no change

mt76_update_survey() is shared by all mt76 drivers. They all set
MT76_STATE_RUNNING on start, but I only tested mt7996.

mt7915_run() normally sets survey_time only on the first start or if no
other band is running, so mt7915 looks affected as well. I left it
unchanged because I have not tested it.
---
 drivers/net/wireless/mediatek/mt76/mac80211.c    | 4 ++++
 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 3fe055cae..eb1cb2056 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1116,6 +1116,10 @@ void mt76_update_survey(struct mt76_phy *phy)
 	struct mt76_dev *dev = phy->dev;
 	ktime_t cur_time;
 
+	/* a stopped band does not listen to its channel */
+	if (!test_bit(MT76_STATE_RUNNING, &phy->state))
+		return;
+
 	if (dev->drv->update_survey)
 		dev->drv->update_survey(phy);
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3cea..c1add3913 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -52,6 +52,8 @@ int mt7996_run(struct mt7996_phy *phy)
 	if (ret)
 		goto disable_radio;
 
+	/* leave out the time the band was stopped */
+	phy->mt76->survey_time = ktime_get_boottime();
 	set_bit(MT76_STATE_RUNNING, &phy->mt76->state);
 
 	ieee80211_queue_delayed_work(dev->mphy.hw, &phy->mt76->mac_work,

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261228-mt7996-survey-8ad1e582fa0e

Best regards,
--  
Christoph Krapp <achterin@gmail.com>


