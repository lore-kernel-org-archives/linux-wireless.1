Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007869;
	b=5c12AW+Sb0zZS/xTe5bNkhDPrGsUeUFl0YUBLbK/yA52ZsxFbnGIfYBJeXqa0q0ZDJk8
	 SVtDONLvBwOEzpGUjE13uPaHMatLJ/w+f0YN3JhGPQ/kuWhzueMfgNkg9meKuq3O0zt0M
	 ++2a0umXvoTuXvF3ZE9l7xDgmY8h3laNL/0u2SVdffMH6zWWpbKAJy3DrRKB2N/lsA18p
	 2A0y4YaokgJRacGDk1oJ74/khfXHpNPMnPwLJOjklMoMVPpr2aac4hl0yEKNc1BRW041q
	 11h4ygiUOrpQDuiUvhM0k30mjrzZUQD+mogZxsipJXbr+63OgdqapP69+RejNlRQy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+3PlDghoUWirfX7uyZu5Jxfg/NHagM/EypJA2L9K594=;
	b=zL5HGMDVlgFonMMUvO+zETHePqpUHxysaX3y61tfjr9Co4O522HWLIePX/gV2968i93H
	 86gKvC/8eOxm8TBNpGL1MYv0APMSKGbP/8AIsGvfwbjn/FQfPGZxXnS2EHtnJUPsCFgVh
	 hW1yGiPiCf9z2ZGxqVark7dvCpxCR1hJ0ZdAiX8HA3H48Aa+XWi1UzyP03/Sfscavp/cp
	 aTvFZKczM/qn5RA7T7i7+ObqhL2t2nTUaGOGyTMlNoWEMSQ4m3XAxH5qmRDbP7w1LBnuB
	 NGAGFPK84SWxe8YsDzyjzVewlsep/VdIuz9VOklWfBKgQzOpoMFe2wuLQiYE8ADtKxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="wA/9vYul";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42575606A33B
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42575606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wA/9vYul
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so2397569a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007867; x=1798612667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3PlDghoUWirfX7uyZu5Jxfg/NHagM/EypJA2L9K594=;
        b=wA/9vYul4JzeBA/u8AkWh0O5e9FP2yOPS5hc1XYDxciKoQAzZNm8D0XWzxGAzhts1n
         XXMxFIg+AwDwbWogNkn47QU1uiN1Di6IP66uKwdWaDeI6QngajQhNObpx3EVyfkhY5St
         tzcVVqHnfMXPyXYoDelenMBZxFPsLuHCepk2bFZgl18UrNVjv1dRPOd5M89TIbvadI1x
         UKOSj4CKwMTMBXAiNIYge2ieF7kbmJYRq3F6gKMAyl9Wy0osVK0ylQRuTrI+6eCibvwF
         kl23RBLZd9lDAMz5SbpuCSuWldyzonnNHXUk9lmnMseEtgOHZ+95rpV/9L2Qe/8eztEe
         nbpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007867; x=1798612667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3PlDghoUWirfX7uyZu5Jxfg/NHagM/EypJA2L9K594=;
        b=YsZkFS520VRiGFQxUDmGg76c+zWExfg5aF9PvZs/yQTyroHGwUnUtfPNGS1QKydM3B
         cTpTfSg/P/xov314eJiG6Zh6MTmY2LJ9d5ue9XAO8xFm9odrzzsjYvtAL86FwiJPbGMS
         ARxCfvGyZgc+w7A2YICs16bXaJPFj+xMjZ1EPFTQVbVTWoXNpWSAuGppyBm5pxMI8ShX
         KB5MNATH0UF97Is0pSnLwGT7H7Af+P4IGU1V1tCphyoAuDuPqZvMqR8DWZbYNLfm+POB
         3eXqi69p7R68D/cx3J1ocsc0qcAfoV4/82sSfpcqERqp4Aw7squ3OgIQxWFj778LAcjf
         wHyA==
X-Gm-Message-State: AB4q+uEi1cXipBAFe2jFbvRZR5nj49e3iU0q97MpdbyOGAllOTcT/Sdi
	6/sSuHCy6av2vJhmFRGZGJiDKfaofhAg714EYWIo1lKB2SUgHcmgM7vUhspxqHPPIA==
X-Gm-Gg: AZFdTZff9lyr5qXafMh1ryfRiucDWp/NYXK8JFwFPfx4Ac+UxUxnjO3h/O2jSfhZOMU
	gCN6RjV/DtAT2YrpQFGWf1I47OgMzQHRewvkRMlt9/JErZvs4vFDvGdGzRrq68OzfzwhOtpVcur
	DkmgJ+19UBVuq2had+uBXTN0KdQkLkCl2iL7DS3eXAQDMFA5t9rTcqtux+dYdyrbKgF640QTkBs
	6DqJmrkB2yeQfmBJqIwX09g9YP2wcyEVXUyFnTbanpa/7y6/BmP9sSpgehYwaOUTRxixGZVlJEi
	hcOlUUQlEN1rfc4Px8q10taVzX0GDYhaeKe34PeDfEXEB1rr3fSd+9CWZswIEkjf9NOcEjeMoPv
	SVRA+em3fqXzs2cZpZPG+ttU6OmOOT1lTiUH2ZKGTNXJJvYz6YdedxE++kLCuuTZTbU1LPZt+Vf
	zQHdz7N9y6auQ0b8GobepEPkor+75osTDKy9QFM+8P0tSjaZeAN7t5KV7CosDJNXPB/jM2COwXT
	M4oLX4VW79ctLPuJ01Jgp/qBBYvQe+qEX3sBc/DZkPFbt3/cDTID4W5mSVykfTbeZtn97OwY7Wa
	AoSeKVzUawI11A3Jjsnf9vjVL3Jxdj8pAIGDMq9ln/dUb96E7v2kIfcQzOuWv5tYn76c2oPLQZZ
	RCRl6PhSwWUt6SQSLhTkmb7FEh17nTmDY1YJdSXbAbKeJ6Ddmsz8LPKX52NMGID2DsYJZOssmNT
	oDAlV3vdpNuNMOe/8nHeGGNpWNNkq7FdQhPe0Fi4W5DspD5L/y4ghLV2YrEmNshGKOMtminA15/
	MoKHKQwwgZqpUGfOY9h3r0pNWMWrBFUQ1pI+iL9zXsWzw0eEJ/WSRzVsr0/b6SF9ndELa8DCmuk
	Ix2zNVfkFDSseSyY1FngkOhFP+psfqttJbfDC9Dw800m4liCZJD77FuJ
X-Received: by 2002:a05:6402:5024:b0:6ca:a7cf:d44e with SMTP id 4fb4d7f45d1cf-6d2ffda417amr2753137a12.40.1798007867617;
        Tue, 22 Dec 2026 22:37:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 2/5] wifi: ath12k: return the link descriptor of a dropped RX fragment
Date: Wed, 23 Dec 2026 07:37:36 +0100
Message-ID: <a1c058be7fbd8e0ac3339a3ccdd501df4f9511a3.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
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

ath12k_wifi7_dp_rx_process_err() returns the link descriptor of an entry
it drops, and leaves that of a single fragment to
ath12k_wifi7_dp_process_rx_err_buf(). That returns it only when
ath12k_wifi7_dp_rx_frag_h_mpdu() fails. When the cookie names no buffer,
the radio is down or in CAC, or the MSDU length does not fit the buffer,
the fragment is dropped and the descriptor kept; the caller does the
same for an entry of a radio without a pdev. The descriptor is then
missing from the WBM idle list until the rings are set up again.

Return the descriptor wherever a fragment is dropped. A fragment entry
whose link descriptor names no buffer does not get that far; drop it
like one that names several.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 35 ++++++++++---------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index c9b4ca62190e6..d321037f929c9 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1345,6 +1345,9 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_pdev_dp *dp_pdev,
 			ath12k_warn(dp->ab,
 				    "Invalid cookie in DP rx error descriptor retrieval: 0x%x\n",
 				    cookie);
+			if (!drop)
+				ath12k_wifi7_dp_rx_link_desc_return(dp, &desc->buf_addr_info,
+								    HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 			return -EINVAL;
 		}
 	}
@@ -1368,15 +1371,11 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_pdev_dp *dp_pdev,
 	}
 
 	rcu_read_lock();
-	if (!rcu_dereference(ar->ab->pdevs_active[ar->pdev_idx])) {
-		dev_kfree_skb_any(msdu);
-		goto exit;
-	}
+	if (!rcu_dereference(ar->ab->pdevs_active[ar->pdev_idx]))
+		goto drop_frag;
 
-	if (test_bit(ATH12K_FLAG_CAC_RUNNING, &ar->dev_flags)) {
-		dev_kfree_skb_any(msdu);
-		goto exit;
-	}
+	if (test_bit(ATH12K_FLAG_CAC_RUNNING, &ar->dev_flags))
+		goto drop_frag;
 
 	rx_desc = (struct hal_rx_desc *)msdu->data;
 	ath12k_dp_extract_rx_desc_data(hal, &rx_info, rx_desc, rx_desc);
@@ -1386,17 +1385,18 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_pdev_dp *dp_pdev,
 		ath12k_warn(dp->ab, "invalid msdu leng %u", msdu_len);
 		ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "", rx_desc,
 				sizeof(*rx_desc));
-		dev_kfree_skb_any(msdu);
-		goto exit;
+		goto drop_frag;
 	}
 
 	skb_put(msdu, hal_rx_desc_sz + msdu_len);
 
-	if (ath12k_wifi7_dp_rx_frag_h_mpdu(dp_pdev, msdu, desc, &rx_info)) {
-		dev_kfree_skb_any(msdu);
-		ath12k_wifi7_dp_rx_link_desc_return(dp, &desc->buf_addr_info,
-						    HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
-	}
+	if (!ath12k_wifi7_dp_rx_frag_h_mpdu(dp_pdev, msdu, desc, &rx_info))
+		goto exit;
+
+drop_frag:
+	dev_kfree_skb_any(msdu);
+	ath12k_wifi7_dp_rx_link_desc_return(dp, &desc->buf_addr_info,
+					    HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 exit:
 	rcu_read_unlock();
 	return 0;
@@ -1555,7 +1555,7 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp *dp, struct napi_struct *nap
 		 * Dynamic fragmentation not supported in Multi-link client, so drop the
 		 * partner device buffers.
 		 */
-		if (!is_frag || num_msdus > 1 ||
+		if (!is_frag || num_msdus != 1 ||
 		    partner_dp->device_id != dp->device_id) {
 			drop = true;
 			act = HAL_WBM_REL_BM_ACT_PUT_IN_IDLE;
@@ -1571,6 +1571,9 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp *dp, struct napi_struct *nap
 		dp_pdev = ath12k_dp_to_pdev_dp(dp, pdev_idx);
 		if (!dp_pdev) {
 			rcu_read_unlock();
+			if (!drop)
+				ath12k_wifi7_dp_rx_link_desc_return(dp, &reo_desc->buf_addr_info,
+								    HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 			continue;
 		}
 
-- 
2.53.0

