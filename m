Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753850;
	b=OpLd6GvzID5/XDBXUjDj6MQt3aKh8USX79zYUdarnQODDZUt6MFp5PXcskzIBF6bqELY
	 UgJxVpDLVjJnC7aqwmchiezRwThnBZQLTAaRc1JU5wngG/w5mT4/TF/H+9Pnkkuc2zozP
	 puMmdJGpGbdd/hGRiLUL+IUMZgc37+jbQwb7Oi6Ta26MUYmk0xYf9ytBJi+OJWTd3vDeq
	 5wXeDO0ycImgxUZac+ZPJwyqZSRn/wXWfBm8kNvyUcY0BX+ScLqnKiLiX9nrNuo+M4hDa
	 rf42o1lGFxJiJTPqjUkr8jZtL2PPUTUIpDY/rciUPA0H78wybhMjmoA+5MZMGvJvGxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aflKumyiNQcwNRlcGjKQin7JpjUOkUT/08B4zejMK04=;
	b=UcV/xIzvqr9t7bo85AKLN/kg73RBGbIrYw3N/uKPkPkIawibOl+96Q30wfIh9KPX24Kw
	 C0De6B4ArTZeSxegY3vG/j4UVXbYfkY/4bitTQrWWikcujfvYahFN417ozie6XkzLpTYJ
	 VfYi5dB6bVSWpycVQLgSf6z/cGTZZsL1mE03g3ytg4vGBsb09OQR3jSjk0EovKlI6zevr
	 bEfzlwawe4KkC/VmUX1uveRi2P5uMv5zabDJ2K9G3TPD3e/5HMAE2Upol5c/usS4+3zAH
	 Nz2vONGtJbSx2tSIJyj703GvkwQ0ZV67Fi8gNRAagU2xaGsvdcBBQDOi7nOF/5AKc5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7BctvQ2;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8691606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 18:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8691606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7BctvQ2
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso19394131fa.3
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 10:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753848; x=1797358648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aflKumyiNQcwNRlcGjKQin7JpjUOkUT/08B4zejMK04=;
        b=B7BctvQ2Co71SfhPSUNbDce6UogPmnXjdfA+wmTkhTD9VCMFB7PU8OrJwB3o7AMW9C
         r6UfD6hnk5ibU/1MYZakiondGktOVDiQZi0nLn3KqUyQFwEb1E7zb4v0W88d6stHP2CT
         S94YsGgRNJxDXgV6pZv6d2DHUrHfupkFJ0ak7S/u0bDY/Dz8FheAuq6vGKvgcCPThL0k
         Roxy57zGgInBbMyWmpWMD/amkJ+kzI8VeCnFtiig9nhpqaWTBmksiwkW5O8HFmaVtpZh
         2mcOc9FN0Lcc00RpB1CVtCwMQT/kibFisJU5lNm08Ovif8MCqillPGarj8h97yx+OG5S
         Wvqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753848; x=1797358648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aflKumyiNQcwNRlcGjKQin7JpjUOkUT/08B4zejMK04=;
        b=vFW0niWJhwr7/DRonaPQEkB+fyni4l1woTsS/2ksx0KzgnM0Cy67KuYh3O866kYCX1
         X3epFP2g+oRWKNcse4yDCGZwPtDWFMs1BqhNW7nyxhVtGK7SHHCymUYPkndO1WRNXuLM
         Kxy66qi4CuIBcyv7caMsaCJg76/sNrBSFEE4yeuFbdheZSdsB3b+iaxdubB0c6JgsJa0
         kxoO7zi4iDWLVZHulDX1P1G2TDp5BO0AnlZaCyVaNYX9A2A/1TxvHob/MYNt4N16S6kO
         VWfoQt7eB8b6I1BttqZgJoLTf+IAYPsbLc6cTlHCjSlItV2v4mcDknIMGoRUewxtWFMG
         R+qQ==
X-Gm-Message-State: AB4q+uGTOi8XcpCDS0dqIxQ/1Tz/QrqJ4Nh1qHUhq1g9AEjS/g9ICgDK
	077IypcEcETkcB2W/1dSHcGADtkttgXXGCclS9I29D+7saTAgErSZF8A
X-Gm-Gg: AZFdTZepswnpmtd0JiDBI3dkdIc/RSCX3PJXZi6hAdJn7uBjfg9Gtm9RvML6ojaNMdE
	rkEy8lm6QB2q6JU/jBt2e0bzLX9dJcPWcd9Mz7vyWXBU56qlrsLp9UrD5BQJMvqX0/EEsFQee2e
	7C39E2NSDLjRk4ZikYasiQEmnqnP7G234FO8ZLszHb4x9pzTlo+caDepnQXpBjr9dl/+ffoyqUY
	ABwMrI5n/GcuRkVEMh4cGorKuSgfhTCmzC+Zi87/Qgp3e3IBHNwQkDYteVMRbKnT/xlJqVO0ZNH
	nneq32y9SV3QxMv9mr0DOokJ4KaXKbxgV+FoUlnaeQ8QUN6MYrxncpDZeZ0uNvVerTMdimfo9XP
	hsMP0OYZJgpUWYwTZ0bJtr9VSYW3aptCnmyJBbi5sZwI2jJ9l/bO51FEY6aBf3ldlIVdJ0ePnUY
	vq+mNElR0wjHsHQA6sXBhpRXdqQdqHSxyOg61MAoTHDOpmnC+gKEklc3SZvSyQrWuAAxB7O6J6J
	6Favvu1xbuo5ftM2igxnWiC0vIeQINF2ViZuj40sSsGda2zJCWA1xKZVJtjm9c3OHCBhBpv8EH9
	rd2sBVbNjP2wwhTX8Y2cZpKg8oszGfyulEo9x5nePbCbM6fzzpQ=
X-Received: by 2002:ac2:4bc9:0:b0:5c3:7ead:ed44 with SMTP id 2adb3069b0e04-5c3b4bc58bcmr42083e87.42.1796753847563;
        Tue, 08 Dec 2026 10:17:27 -0800 (PST)
Received: from tach01.nordicsemi.no ([2401:4900:1cb1:854b:e39e:e734:26a6:954b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b461954dsm72793e87.66.2026.12.08.10.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:17:27 -0800 (PST)
From: Chaitanya Tata <chaitanya.mgit@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next] wifi: ath10k: disconnect stations on every firmware restart
Date: Tue,  8 Dec 2026 23:47:17 +0530
Message-ID: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Chaitanya Tata <chaitanya@dotstarsystems.com>

The firmware assigns the 802.11 sequence numbers of the data frames a
station sends and, outside raw mode, their CCMP/GCMP packet numbers.
Both start over when the firmware restarts, but the AP still has the
old values. Its block-ack reorder window drops the frames as out of
date and its replay check drops them as replays, so the station looks
connected while no data gets through until it reconnects or the
pairwise key is rekeyed.

Commit 2c3fc50591ff ("ath10k: Trigger sta disconnect on hardware
restart") works around this by disconnecting station vdevs after a
restart, but only on hardware with hw_restart_disconnect set: WCN3990,
and since commit 13781efe819f ("ath10: set 'hw_restart_disconnect' for
qca6174 hw3.2") QCA6174 hw3.2. Nothing about the problem is specific
to those chips, and the PN reset has been confirmed as the cause in the
discussion of the latter.

Disconnect station vdevs after every successful restart and remove the
hw_params flag. Other vdev types, AP included, are not affected.

Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Link: https://lore.kernel.org/all/gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org/
Signed-off-by: Chaitanya Tata <chaitanya@dotstarsystems.com>
---
Compile-tested only (x86_64, W=1); I don't have ath10k hardware. The
behaviour on WCN3990 and QCA6174 hw3.2 is unchanged. The problem and
the AP side (mac80211 reorder window, replay check, block-ack
renegotiation) are reproduced on mac80211_hwsim here:
https://github.com/dotstar-systems/wifi-fw-restart-repro

Based on ath-next, which doesn't have 13781efe819f yet. With it, the
QCA6174 hw3.2 hunk in core.c removes "= true" instead of "= false".

 drivers/net/wireless/ath/ath10k/core.c | 17 -----------------
 drivers/net/wireless/ath/ath10k/hw.h   |  2 --
 drivers/net/wireless/ath/ath10k/mac.c  | 13 ++++++++-----
 3 files changed, 8 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 2010790459a3..2a7ca7109c8b 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -100,7 +100,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = true,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -141,7 +140,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = true,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -183,7 +181,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -220,7 +217,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.bmi_large_size_download = true,
 		.supports_peer_stats_info = true,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -261,7 +257,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -302,7 +297,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -343,7 +337,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -388,7 +381,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.tx_stats_over_pktlog = false,
 		.supports_peer_stats_info = true,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = true,
@@ -435,7 +427,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -488,7 +479,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -539,7 +529,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -580,7 +569,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -623,7 +611,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -665,7 +652,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -699,7 +685,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.uart_pin_workaround = true,
 		.credit_size_workaround = true,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -747,7 +732,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -784,7 +768,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = true,
 		.use_fw_tx_credits = false,
 		.delay_unmap_buffer = true,
 		.mcast_frame_registration = false,
diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/ath/ath10k/hw.h
index cd468b24bd33..91adb8bcdfa5 100644
--- a/drivers/net/wireless/ath/ath10k/hw.h
+++ b/drivers/net/wireless/ath/ath10k/hw.h
@@ -630,8 +630,6 @@ struct ath10k_hw_params {
 
 	bool dynamic_sar_support;
 
-	bool hw_restart_disconnect;
-
 	bool use_fw_tx_credits;
 
 	bool delay_unmap_buffer;
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 249d12216983..9501aa15fcea 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -8173,11 +8173,14 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 		atomic_set(&ar->fail_cont_count, 0);
 		atomic_set(&ar->pending_recovery, 0);
 
-		if (ar->hw_params.hw_restart_disconnect) {
-			list_for_each_entry(arvif, &ar->arvifs, list) {
-				if (arvif->is_up && arvif->vdev_type == WMI_VDEV_TYPE_STA)
-					ieee80211_hw_restart_disconnect(arvif->vif);
-				}
+		/* The firmware sets the sequence numbers and, outside raw
+		 * mode, the PN of the data frames it sends, and both start
+		 * over when it restarts. The AP then drops those frames as
+		 * old or replayed, so make every connected station reconnect.
+		 */
+		list_for_each_entry(arvif, &ar->arvifs, list) {
+			if (arvif->is_up && arvif->vdev_type == WMI_VDEV_TYPE_STA)
+				ieee80211_hw_restart_disconnect(arvif->vif);
 		}
 	}
 
-- 
2.43.0

