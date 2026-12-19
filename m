Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660034;
	b=zCUitd9YV4EzA956JmBycPW++GuyHA0xBfbYbAE1vMUfjTMsJeZuiXTVA8TgX/VTUWVw
	 dUvSNkWl5tIdFiJaZhKe10ZVTEXHLTOdTAv7m/PKlVr4psUBHBomE3pUrbuyl4VgoVuv+
	 kYf8gLzWkeJhGAo1U+OEwlCGwQP0cWWf3BGEgRT426RREj/khdBvTYAGPUgt0PnnKlKzx
	 AloRSzmWkAagR9nRgBm3yUo95rM9W+Y83F/lntkSev27iwg6Znt93U42LGuBtVxshGCrD
	 TrX0AaI70YwoMSI++eip2rUSUxqa2zFL1mNJaxPo6XFJVyoaRbsux51hsj0FQV6M0nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
	b=Igj7BAZN8xvAFXBGFARFjgFKxWJHvhGzAayh+a94UbBHkppVrpO5r0qf0DSPJZpP/LDG
	 gXwNGUgXAVdrS5kUaBeDQeWnx8FZI/3ERK5zf80bhI0Er66k/FPuCzXs/Qsqotd9HF250
	 w7/5im81vV+u/NqAXFbUp9JgoM++1onYjMVv1YeMpTNDCtC9XF3qVBpl1pNyIKQEO+jeG
	 WbyIIgDFplnwb4oVQ2DxZondbAruEf8J/pkGes45vZ7xYmUQohSbzhuNYgGc048gkB3+b
	 mR/6yPWWfVMvPPiggdHotHMg/bMMgh4KZl5py6ktrU4cyQJOwP9Xx+4tsiPX/CwJP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cktSUAhd;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74C9606A332
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74C9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cktSUAhd
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55995a9ca3so363970366b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660032; x=1798264832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
        b=cktSUAhdxIypqpLBwSOEBX0YHhJBPSni1cX3o/Ab3DbTQHHfus9XnqXbcQpnDCba4V
         epb1SiHbS/sDmmVfqQajfh05b+FFq6rjILgvnzog8tlV9ZDDnn/pgLrR01AZAMjz0k6n
         ZvPPloaqp9OeriWDUam4MZ9ziZY6AqKKnZ94BWVjliKqFklw7fmQQoE1IxxKcFLBXGUK
         eKw2rbMXjzx95eqh4U6sAnJyWY73RebKlDL5D0e3B6h1Nic35ZBXy5Z045BQPduzvZnb
         ZVQQ3yDMRSNYQ244mw7lGgIvJcIQze4J/Ail/d87vfk3/zFudf2cQXrjD+pWHVI0UOOe
         RwCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660032; x=1798264832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
        b=Q4zHGbOzMCHkug4iE7lQjohumNbwGl53J1Fz/uyKJ8253SBMU4NJ6v5LIBL5McxpD3
         Z97J8zplAJdBNvE1Cbly13yef4DctGsU5ssXzMn7AErRzOzlPykbh9rdKLKXDEjrVc4c
         IhcGatDtGAipzShwsE88EKHmgPGg0A3jd4Pf3+VNSbar/RiQXx4yt3vcJF1gsOsVO/CH
         +9fPK+hlZs+vbVeLljDiJaWIScbV2HLqZ2SYKcWfjyhjH/uLdHsQJyCOQb2i+ouDCkFN
         kIJwFhPR2/0HjDry0oQ36SFA06JyiPNFkzvoAQbOGj63/VSaLyeJcZ9FnWV48PXfDUon
         x8Ow==
X-Forwarded-Encrypted: i=1; AL+hErFhaAvTlBZseIreistgmbYVTBRvmpSVdE+J4R/e5yXhUra7NkWuMUxUyMhpTWToh8uVugfUPP8yydoJXmHDPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHV9jXw25Cerv5Q1lfjjIBVH//SDVeT1e68boFM0mCT3C8u4Poq
	wXqu2oUzbozRD9S1n0zGqHp+LnVuXE5fVQzCieKaPg4MLm6ugYzYi76Lsnqv8Jv/ag==
X-Gm-Gg: AZFdTZdX+vuUXnvmz4lmpgT8JDjR/a5rAIPUfIqh1gzmtCBMzRDnDodYGtLk3vckEnJ
	1ahFOHE/kYbCc0DIPRUreNxzOAyMh32EHHYjN/cUgYIaSxeuRpQLLZkzhog8PM5SfIokkRqiHZW
	rf19QX5JgCSFnPQw++bvxRt2cULiJoYh/8d0UxPBl/8PydSuD6912lt9OGwMNIv1IHB00Nliyaz
	bZAMxE1j4+IEzHKNUoNIpChWhWrMpoRoZGp2/rpgdEf7cd38JIxzBTIOYUYOhygL5CBg8SohCTs
	r1UFDVUX6NiXnooczvSOiIge5OBkPhckJSP4ZzpxEKv2JATx4S/XRj00n95w1IKhfdGiQx/debF
	VUaoqQOqZexM6VNHlu+lis5V2IgM+loZfLKLgc1gddRdOI5HjdUSo9m6yBDgYPK7CxVgAcz/HgB
	K+q3d1ELDnBpu/DF0wbgBEf/I1gWKGRlDoO92z8Zgxmodg04tTf34UsgGNmMK6lycGME5LMwAHM
	P4EvDBUc0i0wcxXpQ/GiSO8zbA9oOYFP42mnsOm/2vNTKnMwFaPHae+PzUkPwZZsiv+9Z83oU3V
	Zt325uyNnfs3UfJYEYm5zaI1T6eCzTAta8CyuUYlKB44HZurs4QcXCVX9mn7vNTThNyvHvHGW2D
	p7x9Zqkb7pwqgqHygZ99EerRZMX9xWM9tVG57mrAbCWt9QZuMFJUFGQ+OIl3A7rxRs0vANnzgq2
	3cFnA4UgNiVkql7fVXzvM4200smnGJjkzKsCg2uLMCuDU1uWYfVkQIUfnKAEfXqMMho+s4BUB4m
	KorMtN1Tp5mR2ZwTefLbm3iIMhqraq2gTCyE10e/fmQV2yHJIZ6yMKM95R6yoE3M0JwNxkMHDOz
	vN42ns+SFWOcN+dXl/kSgsASYFI6ZqwKzg==
X-Received: by 2002:a17:907:3d8f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c599c710bcamr27913066b.42.1797660032254;
        Fri, 18 Dec 2026 22:00:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 15/15] wifi: ath12k: remove a station even when one of its links fails
Date: Sat, 19 Dec 2026 06:59:56 +0100
Message-ID: <20261219055956.3803827-16-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

mac80211 moves a station down its states whatever the driver returns,
and frees it once drv_sta_state() for NONE to NOTEXIST has returned;
a failure only triggers a warning. ath12k_mac_op_sta_state() returns at
the first link whose ath12k_mac_handle_link_sta_state() fails, so for
NONE to NOTEXIST it skips the remaining links,
ath12k_mac_ml_station_remove() and ath12k_dp_peer_delete().

For an MLO station on a station vdev, ath12k_mac_station_remove()
returns the error of the vdev stop, for example -ESHUTDOWN while the
firmware is being recovered, before any peer is removed. The dp_peer
and its link peers then stay in dp_peers[] with ->sta pointing at the
station that mac80211 frees. The RX path and the TX completion path
pass that pointer to ieee80211_rx_napi() and ieee80211_tx_status_ext(),
and ath12k_mac_dp_peer_cleanup() writes to it through
ath12k_peer_ml_free() at the next hardware restart. For a non-MLO
station whose peer delete fails, the dp_peer stays in the peer hash
with the stale ->sta, and ath12k_dp_peer_create() refuses a later MLO
station with the same address with -EEXIST.

For a change down the list, log a link that fails and go on with the
other links and the removal of the station, and return 0, as ath11k
does. The warnings still say what the firmware failed.

Fixes: 8e6f8bc28603 ("wifi: ath12k: Add MLO station state change handling")
Fixes: ee16dcf573d5 ("wifi: ath12k: Define ath12k_dp_peer structure & APIs for create & delete")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new in v2.

 drivers/net/wireless/ath/ath12k/mac.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index ea8c939bdfe15..129b07537e7a6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8100,6 +8100,15 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			ath12k_hw_warn(ah, "unable to move link sta %d of sta %pM from state %d to %d",
 				       link_id, arsta->addr, old_state, new_state);
 
+			/*
+			 * mac80211 moves the station down whatever is
+			 * returned, and frees it after NONE -> NOTEXIST.
+			 * Go on with the other links and the removal of
+			 * the station below; the warning says what failed.
+			 */
+			if (new_state < old_state)
+				continue;
+
 			if (old_state == IEEE80211_STA_NOTEXIST &&
 			    new_state == IEEE80211_STA_NONE)
 				goto free_unassign_link;
-- 
2.53.0

