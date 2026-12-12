Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051346;
	b=TeEMHkjfEenH+6sZwWn2kcGOMI38WTddGQcJf9DfYc9JdnNQ0PN28GrACF1tELo1xGFh
	 B6/KtdjRGK5//czRBTLNPKe1AhAbkI3NbD2IyunLufm542HZtXsiqGdszR4LkTK6utmrL
	 zR2kyQe8BT4kLM/djvlkLM2cKegQ1KdUzNZif/5AY4kp1L/DC12sFJoMu9+NJxDxPhQ1t
	 K41Ge1SYPaso1yAwaTM5F6iln4aNUxEkEXpaQycZ4NSiKPmhMY1NYrk0tSPPVosmm4irt
	 bvJMNwyeJcdPkNkBgbrV4HjIMDwxTUUAQ6QoYi5nxjJja/6U+MBQAp/Glx0mCXzo0vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=;
	b=kn2mb7q04g7cCBUCnkSOssfpgu1CFkEBoO0ynBn1nluuX/DLwx1YLqljvejXrwpe/021
	 OSw/WkZLLCp5CibxMTXZjLPondD46CJZKkixSssNs+GVkBFNAudjz1EKD9l45rQ6xuyet
	 vS6E+75u9iUXAfGhug8JWieNunzzPb00VYTHypcXd8n/xJ0GNkw+7jyuWAtbppyhwTntV
	 13Sc4FiSkmoV77ddNnykWIYPLymRYUWrfIuZx3JTiZNTa2o5f7VtOW67ELgiO7zFv/VXG
	 BcDN98pIkx/n5m8FUVjv3cfjNbirABEX1YjlcZRMvXCv29IwDL2Jx/sQ4Wxt609g6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsnsZ+NG;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB663606A6BA
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 04:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB663606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsnsZ+NG
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05bc71e01so9692575ad.0
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051345; x=1797656145; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=;
        b=rsnsZ+NGroLlP3AQ3dBjDgxuVqm9foaXU3ulRY28Gkik2M30tr8vC8v4auZqZDTx4f
         R5RhxNgTTqe01poovW2cauk0GxwxgAJa+/Ym7zp0ppQr9yrXfR/GWE9XOozrDrWzqeug
         O6sATXwCA9vAlWCjAecKIUj2ohd/R6RoPXlejmNelD3LBCPRyL906mO0B+aBdmlU/uh3
         Ybe3LYvq4wWuAuE7z1zu6WDtMhXEBF9Fvwh1MphIr9rIz47Oq1Xgj3MNRTFXeRccn6cn
         7HUKLfi2Wz0PlKIjQX0pESAMCO6FGnD2lZjVvXB4zkCuPTpJeSV2OMXDe1OxJDB9FM6R
         YH1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051345; x=1797656145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=;
        b=jMgVtWUNWvMFqAn73kYNJi7Af2aOZ7eUBkOA011vpnvu2VDrPx3rTT6CIWIQMkZsiu
         QH2gBXNh1hI/jC/AKLdLHjOaNLcknuLpwnY2PkFuQ8xx1iCs3h/qFuaPZQIb27o0Tohg
         emiOLAQoKeTHjI8XX/MnITh6cPFUZz0G3GT2qNl7+FAavhLYlmB8+zlDgDniaTdqQb4M
         dn4yifRi5QpvvZ6JQkEpIhD9bByte+H5an6d/D5vYbvkoFAlXZBZyYDSCFZ6WbjusuYq
         mEz/WCN+8ubKYMHPVLPKbYl4G2vRCHcjtqVRpBLJ5/Ph1xloApyL/O6zs3oZ7ud9g90s
         hWPg==
X-Forwarded-Encrypted: i=1; AL+hErFinEAV7oXP3kGAR3LdNBVvg8TubJWEtcJ+F2gDwsK+XFK4Lkvo5CuBlZ2odwppbOL0jTVbEJzgEJ2bvyjicg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+pXU6K1I1UWdPJY+L2/Oev2fdZkFcbzlrXgtPzrYGVqAT9T/Ux
	ugQz3/Srq3tEMOH+fE41V+tkBQLo+89erEAhNPPjwr0zUV8wJESCwnCo
X-Gm-Gg: AZFdTZe9saYOvf9xngp+THk3Z+pDxT03aPKlY+ofGTyrlBw6wev/J+2ijeQ1Xrm8LFV
	sbyUynpxEURDnXmX5oQkrVObjnzqoHtq6U7vuKcEwlDnYVS/5RqgQhaOYdHH1s/RUzUVL+xy0wY
	exRvTxIAdnDaYCuHDa2Hv9vPvpjipqsoLhdG7+pYECQRCdquof75wqI8WJ21OR9zftq4tBjXZGR
	+PvaJlpkciZOTAzanm/N6VWOYUR5PiJjhpEMMPWgYHOZP3chhVw9Cbyi5IX5tyfh4QIiajUK09I
	PoopI7dkJT1GBB2RIyUuimwqpYUSno7OWQ5B/8AhtwKBzIQI1uFYy78MUM7LslQkpGmpe7SYtJb
	wr77qMSUzd6InAtLhbI4owkazqN1TDD+N66kF38LPpirvPqs9HvbxxN5jVAx73ulxJGnpP5z82q
	07dX5gLioiacizn2wlwljpkMmLfPvyCB0KU1qmaj3CHmsoC9J5tfaJ/6T5m+Mdj56kk9FNtyD9+
	PQXCFihMJqwaWFrnBeiOufGK+Yb/qphAiOkXq58MoPmrcecN7VYg5P2P+2QvYaLHExgGlP/2jiy
	WYIQoywxyuyaFnyYo92OOxIckA5VrPYENL7mY+ZE23KjKcG4AKb+HQn1Ia5PE1CyceJ+JVEnFwg
	a2Z7bBRjGkLpF9lWccoenNjJAUQYxsyHxqE5dHNr7n4DJb8PzYUfeEgi39lI6pdNFmUrVo23YOZ
	8kPIt6tT2X1nvY1piFjLTgLPkJAike3Wfyu3wJs9FXKxE8vwSdjLF3A+RmJ6Nx8ob4bBhNqFSdc
	MyzHttL
X-Received: by 2002:a17:902:cf42:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f4a92cf77fmr67465ad.27.1797051345166;
        Fri, 11 Dec 2026 20:55:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:44 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 07/10] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Fri, 11 Dec 2026 20:55:24 -0800
Message-ID: <20261212045527.1437149-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it. mt76x2u_set_channel() used to cancel the
work on every channel change, until commit f4fdd7716290 ("wifi: mt76:
partially move channel change code to core") moved the channel change
to the core.

Cancel the calibration work when a scan starts, waiting for a run that
has already started, and skip it while scanning, without queueing it
again: mt76x2u_phy_set_channel() queues it on every channel change.
mt76x02_sw_scan_complete() queues it to run at once when the scan is
done, which does nothing while the work is still pending, so a pending
run left over from before the scan would also have delayed the
calibration of the operating channel by up to a second.

With this, a single-channel off-channel scan takes 0.77 s, and the
calibration work runs right after mt76x02_sw_scan_complete() (traced on
an MT7612U).

Fixes: f4fdd7716290 ("wifi: mt76: partially move channel change code to core")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../wireless/mediatek/mt76/mt76x2/usb_main.c   | 18 +++++++++++++++++-
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c    | 10 ++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
index 57550ab3b7da..cb5653021972 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
@@ -89,6 +89,22 @@ mt76x2u_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 	return err;
 }
 
+static void
+mt76x2u_sw_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
+		const u8 *mac)
+{
+	struct mt76x02_dev *dev = hw->priv;
+
+	mt76_sw_scan(hw, vif, mac);
+
+	/* Calibration stops the MAC for over a second, so it must not run
+	 * on the channels being scanned. Wait for a run that has already
+	 * started, and drop a pending one: mt76x02_sw_scan_complete()
+	 * queues it again, and that is a no-op while it is still pending.
+	 */
+	cancel_delayed_work_sync(&dev->cal_work);
+}
+
 const struct ieee80211_ops mt76x2u_ops = {
 	.add_chanctx = ieee80211_emulate_add_chanctx,
 	.remove_chanctx = ieee80211_emulate_remove_chanctx,
@@ -108,7 +124,7 @@ const struct ieee80211_ops mt76x2u_ops = {
 	.bss_info_changed = mt76x02_bss_info_changed,
 	.configure_filter = mt76x02_configure_filter,
 	.conf_tx = mt76x02_conf_tx,
-	.sw_scan_start = mt76_sw_scan,
+	.sw_scan_start = mt76x2u_sw_scan,
 	.sw_scan_complete = mt76x02_sw_scan_complete,
 	.sta_rate_tbl_update = mt76x02_sta_rate_tbl_update,
 	.get_txpower = mt76_get_txpower,
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..6a70f7575172 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -45,6 +45,16 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	dev = container_of(work, struct mt76x02_dev, cal_work.work);
 
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * Don't queue the work again either, or the immediate run that
+	 * mt76x02_sw_scan_complete() queues would wait for it.
+	 * mt76x2u_sw_scan() cancels the work when a scan starts, but
+	 * mt76x2u_phy_set_channel() queues it again for every channel.
+	 */
+	if (test_bit(MT76_SCANNING, &dev->mphy.state))
+		return;
+
 	mutex_lock(&dev->mt76.mutex);
 
 	mt76x2u_phy_channel_calibrate(dev, false);
-- 
2.56.1

