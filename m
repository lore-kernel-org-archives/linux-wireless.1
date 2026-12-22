Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970270;
	b=GYuFuSO7r+ahzd6i4kwwb0GME5KIiJAzunr6AgkRpY/t+kFaLIqDlQ7g5IOIqLiMCUZw
	 4AZPfmQ/jFJtRN4VSu219dCwgHdL5b9dxhH+8kUP4x91JwnqetRn/VxH2R5DJdXfvRH3k
	 blDojTyP6cR4mHkH0SdmpKAQsc+wqcdeap+WS6ldfUjd5Ztwta14VLtew52Fk9tjRF3gv
	 hmg0VYI89aeHHa7SEdLlenAPiHNkysKEeDgVWW3raWdn7Vf3LR+kGfuDqeouNcSJ5/nhn
	 bWQFhcndc7zLwNfvXLNnkYHvAcjkvJUpyRIHRUNmbGqN5UavuNYhp22BDx4C/A90QOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=;
	b=5X2TLEUJSEp3y8zSwXYXFgXZLtKNXg6Lxe8Jzo2srv+Y9zprwXcGm5MUknsCbNfJqlGU
	 Wzml8taEQ1Z4sZNGWDyItRroAW/IUbwGT8Nt/B49wyYy/9Uqa1iSom9V5Ow1a1Mjyi4TB
	 O5MBmjTd28CbfaWpPy9jVdmjAqP/j3vm7fpQcuEL5/Fsay7lzoNyjyH3sAfNN/tYnJmiT
	 d4E+fcyG23IPz3l9qJj+hCrK1WHpd3qyB51I8mJAJCLIBkzdYYEw/Bz8kptubTm3kfd0i
	 cGK85cdgVr1v8P87lvHq9sinPCrl9hUWFxppeLsnIwJRNudQt/F9BfG/9tSAiyZ85lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ha9Dq3T6;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE5C606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 20:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ha9Dq3T6
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55ca0025c1so199663766b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797970269; x=1798575069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=;
        b=Ha9Dq3T6JzXHpEy1Z9YuixUK3QaG1uL/0e3sVz6xXRDWhQwLT0aYqYBPwfLYI47+4V
         0fAlmA5GT9U39JgGR8cfJy10FsW8HKkho0UK+AADzWi6ZvvHciNLDfkfGPGBql6mMtK6
         ZQzCO3z50WlSNNucGYdzuzwywB/+Wmg4Kcyk0xN82qFucjbPX5Xs+t4qezhEaz5JnNHO
         xK2UU0gSnOWgIhHPrfaSbv/nGoOeh6xNXjq4HG1oKLKajnByGhSiTSRKF14KL24G1WhJ
         T/f3agQfsZohw+E/K14ZTG0MGTBJ5SaWiLGhnUw5llj+4k9ltqZp5nhwJp7r6bgiSgex
         WYHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970269; x=1798575069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=;
        b=ccL+cIDeRNNa+/FiBWHhRQ+U2tWA7Ba4uObe3RvI0VldVQTtquiUvMkIYzdxuZ33MY
         hWRaxksG/6EgEFsea3E5ml/rc7jp4N9kA6CEwhU+/+bO6PHsRBHN0oAaMpJicr1mR/f1
         AWS7CWQI+NIS4b6gO3CG9nlhSGxl/D5BAnbH1Xx2J84NyJxWRLAoTafQRJ2zWA2xJb/i
         qfjH/nSuw9iBrx0ndk7i6ymGZfvxwXHXytUjs1hTaFC0iL2UFTQJyW/oVsOaJweP8Bxj
         EpKQx0FGAOidElpOkLPVZk9IQfrCxVtsyhIuQmpdL5quVG45gT08r5NTTwikVytdYZNm
         UIUA==
X-Gm-Message-State: AB4q+uHkpl5yzOdEwiS9hgDC9ALx+cfc5R2EW6CaFik9f89HS+bWGPY3
	HQfWcg/tG6qQkcdZt/TVjnfFh6Qu0VFbvTrOGSCDZ+oGX+6PRUm/yDyTy5Sp3zkH8g==
X-Gm-Gg: AZFdTZfXZLK1bucqd2oUGM4HatVy0j4OroOhijVTYZZ6NmXzKx/7pBMBp4oJwDBH2gc
	w6pojP6l7OVnSEPNDkOBJtlvGvBA+T7KBJNoYLRGM/NfwUJYIVz/0LXGY2P9SScc7OS/5tM2cSh
	5XgpalK6lsBOzKZGj2peqzBODAeyK0minp87719rqtRfbivdBbZMFmmRdlyiIEMeUOI1rztT7gh
	uf/+PKP1/typcUnSKN6Ts7I7oUIUt28TzDdfcGTg8TXA/6MIfAe+X9gBiCGJGwTxUHrY+EagP8y
	sXK6/kCu2GSAm9rJy0R4kr5dZzrA2ND0n7JI0HgTgWSbnp5Hl/tFaqfFPlLdV+5Pw1uWPEsMzJ3
	u+5Le0fnJNvjlRn2H4kDbH20EllapQ10bNvLYmEUhH6UNE+LQb5vfsiQ+ld2LAMHdwFPq/Tgf44
	kuCaEXkm8KB4m4L7EQElE4wHPX48ifm7yiX2tducghwM1VQaOSIansModbmFZOitmUk5KkF4q37
	8GeWO8PGJVNbegUpcgwngMPMe+V7ulB+a2WWjAkJTmW0b1Kgq7Zd41aX+J2xyQNILu2B9f9WpXi
	safPxykQXqUpg0XLMC3WmQmfQSdZvNgTzNVA89gyUbVKEQ1Yu0w3gEM0xMy7fZRdOi9p8zUMSh6
	5QAJr/w7HRelC8ZmpiUKjPgiFsR6P9my+x9S/LM6D/6VFrfZcu6WZG/nODhhu61wGZDGqXc1dBi
	W3RCXZusKsGTlZycktFa/MIO45dzLGvMGhwri66q+9MIbvNvaDvV2lTHB3QEJLeBxR9vWzxTCrE
	8VqKqjf0MaMo9m8khQeA2WJKKKaFZGgUEGqIpHD1umv12N3nsYacPR7/9CpZ+0MLIx1CH94Aonz
	QXb6jH3DLndiULQMfM9YotrAQbKtW9s=
X-Received: by 2002:a17:907:9485:b0:c50:576f:b3a8 with SMTP id a640c23a62f3a-c59ea948d30mr239643266b.48.1797970268596;
        Tue, 22 Dec 2026 12:11:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm277323966b.73.2026.12.22.12.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:11:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Tamizh Raja <tamizh.raja@oss.qualcomm.com>,
	Nicolas Escande <nico.escande@gmail.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>
Subject: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
Date: Tue, 22 Dec 2026 21:11:06 +0100
Message-ID: <20261222201106.1923711-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

ath11k does not fill NL80211_STA_INFO_TX_RETRIES, and mac80211's TX
status accounting leaves it at zero because the driver reports no
per-rate try counts. The HTT PPDU statistics carry the MPDUs tried and
acknowledged per user. Report the unacknowledged MPDUs per station as TX
retries and leave TX failures to mac80211. Over 6 runs of 30 s the
station's TX retries track the firmware's pdev mpdu_requeued counter to
within 57 MPDUs.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Tamizh Raja replied "Change LGTM" to v1.

v2:
- rebased onto ath-next 6c17058df513; since commit 3b39391ba07d ("wifi:
  ath11k: read a station's TX rate and durations under base_lock")
  sta_statistics reads the TX statistics under base_lock, so the counter
  is now read there too; dp_rx.c updates it under the same lock
- dropped the Assisted-by trailer

Built with W=1 for x86_64 and arm64.

I used Claude (Anthropic) to help write these patches.

v1: https://lore.kernel.org/all/20261018171803.1545946-1-julius@bairaktaris.de/

 drivers/net/wireless/ath/ath11k/core.h  | 1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +++++
 drivers/net/wireless/ath/ath11k/mac.c   | 2 ++
 3 files changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..f7ba888b617af 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -556,6 +556,7 @@ struct ath11k_sta {
 	struct rate_info last_txrate;
 	u64 rx_duration;
 	u64 tx_duration;
+	u32 tx_retries;
 	u8 rssi_comb;
 	struct ewma_avg_rssi avg_rssi;
 	s8 rssi_beacon;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..726a9fc807a0c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1454,6 +1454,11 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	sta = peer->sta;
 	arsta = ath11k_sta_to_arsta(sta);
 
+	if (usr_stats->cmpltn_cmn.mpdu_tried >
+	    usr_stats->cmpltn_cmn.mpdu_success)
+		arsta->tx_retries += usr_stats->cmpltn_cmn.mpdu_tried -
+				     usr_stats->cmpltn_cmn.mpdu_success;
+
 	memset(&arsta->txrate, 0, sizeof(arsta->txrate));
 
 	switch (flags) {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..f9559c9045efd 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9438,11 +9438,13 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 	spin_lock_bh(&ar->ab->base_lock);
 	sinfo->rx_duration = arsta->rx_duration;
 	sinfo->tx_duration = arsta->tx_duration;
+	sinfo->tx_retries = arsta->tx_retries;
 	txrate = arsta->txrate;
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_RX_DURATION);
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_DURATION);
+	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
 
 	if (txrate.legacy || txrate.nss) {
 		if (txrate.legacy) {

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

