Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032410;
	b=Q0PN9bA0t9S9MyX8mO42/3D6uBwefi4AckRD3XwUCr2K0v2asCBoIRgmucjdQzzGzAEn
	 HcJkFPcOpneYUeW9qY5bEq46388qnVCBi6N+y6g8qzmHrmw+Lj1N/31sFDfedrAR+Z8vo
	 M6FayMkEn4zQLnZvB/tAw5rTtgiF2CjZgq8rzjlfdc3yYgnApW3F99nJb3/LLIVC0vr6N
	 WU5gFpyhDhv7pc6Rb7xvq6VyWXyN+7C/IOlGC7pbVeLw8erUlg3ngAkC0Mh8EI6jMtEQo
	 MISG24TnNjEPiMlHb3dIIF6m+lKI8Q4biXrinF0A8vqCinU5/0OQuskIoNiqmIZDGaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=;
	b=cAdXy4NPaAVRrcizEu+eonjYPE5geP5TKFBOvlupeVUBxD5gnfmZWARkkDplW0SpVeG/
	 jrh0HcwBH2sKlO33O7jEzlNXrheY5iduq10TC1FqZ8niKXa6lyytjHV7/A8lVDbJodyY4
	 HgNBDhJYLz78YRCRyPccGR/gkjoACPnyPpH7D2GA4h044EtR7dZspwcHYe0N7ojkWEF7p
	 +s7zZSZrL8EUfNgqBIRXzU/1RTqA1/oUVr1H/uQ/ookgp1/qiE7PnjYiI51HUuEUWs/VI
	 R3Zl9kZwrgxHd/T9GbyJpN5yW61D1E98nV97l8E3VUZaJqG8tB3hpbSLRhtX9Tn3ToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="f049r/co";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CC760A3828
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CC760A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f049r/co
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso225138966b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032409; x=1798637209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=;
        b=f049r/coSLbtwt3YiPFyCI6dxT9pJGtairiwPwjNqejLln8qNLlodvbQE6Cp2u4sGb
         Z7rkvq9C5YcwALp6j9Otz3X4EthlZqr1uqG/q5auGEgHxLBXIvDtEtToSnykVufKCvQJ
         xczVHxDnw9WCiuPmRbOLoQp5uzkfajmT3M82Fp5fWkw5gn164GEw/NbuTXEsu9ScSbS4
         8gio6f9cPyflodn2JTkw/vMUR+yBKnAzjP84ISqLfupCTLPd3//LZDMt+oyjCEMc0HGf
         FzJZT6Y1hhMLwscP6kT2of7ZZ/5SyfFhbqRbKeXcNPU4ckmRtuSIHdXPe6mELqG419d2
         fZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032409; x=1798637209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=;
        b=jw0892UiYDVD8cqbYGTphUZ1LlXvW771wNkgMZV2Cybb9E//i8qz9Wem5EVUD+BtYQ
         1gVAyC84d3tlvEaFXwA8Ckw9MFQ5miYrS96vJbpsiAnBiBklwU64Y1edvZsA35/hZ3vc
         lUEpHTNGUA75ZtphHPJQp/Q/3MiJ0Tasle9icR7iNrXPjwPEh8/vvkWv+Je+NTu9GFnQ
         fLjY0YQet7vSc5Xw32tc/5QjbZXyRgcBmwMqsCliz2HtDCPcN1p5rbKGrt/SnOsjnGLR
         W9/4LazxaojWGOMvwT78Cl8e7aNsIVZiEJVEjR7XNpobN0r8IJAz5lCbDeYEKP6LPFB+
         gAog==
X-Gm-Message-State: AB4q+uF8SCyjpzNApFZVQoSOop+ExIXHbXeXLgreqmR9MqvS0/medApk
	i24qpgULaXDJiWA5MFJzyW4CBjFORYzmDjv7nnFAXoq1wU+Zcf8Lotcfo3DMatzbjA==
X-Gm-Gg: AZFdTZdpN1CQDGTkRVFGRmqVoKxWRh6+QrkfBNuB8npzl14iL0WXwWPKYyt4iOxh1Rl
	No/7w0VqU2rH3a/DKMmx0UgbHPsaX8zsxgHHgxZk5ZRAs5ECVzLkPdVgrCoHaltuRharhZ7Hn2v
	MlC/Nc9OeP5KJZFHzCfq3txWROvYKUklj9a45BSS4A18kfzBzfMQZA/UXnLBSEc5jj9uukHgJec
	MY5oijwFTsSmsC3yanibYhPris0Vwe0l1/6WZA5B7AcLHoZHobLk9dhUGDxAZWqAs2xHpk23oBu
	Qy+jn6Qd6aonmkQemRGvO3Q21LOOKQ/K9ItLGod1FJeYVnRi8QhD1XiCVgRtkMQjnfkv2NS2l+T
	WqEgK3Mmn6Bf9kPZKTxkv9iXdYnoiIwgUVm5vJyN5+1C2H30TNFV9UwabZH8goFrdpvohVqKIHf
	hLdT/B4nGpODgFJ8oexq3Ov+mI+BexnKjJmxHLAbh0PEHBfwBZsJsPKiI6iifhVyaXHC1CVnJ/w
	W4cVH54Gt1i64lFUG5XY1yRWTPjnzJs8JkrwLf69p77xtUEfyrmctQQojTJrXmbkzzN4Cgcb08Y
	mToY3kq9Kj7jwB2W8e2HoGFIdRL45L3ikVcamBtU988OxpZS8921wC7RK867u0lpsOXlwZS2ajg
	Dq/59Q5rSxP4sOmh0kO9Oslsrs/VKsbY3Ys/j/mN8SZCFyusJWtLlm0UzKI/YgFJnkvb1xGCO2l
	KXno4sqc24BOXsDFYnqQ6eYol/wLE8iyxUeNvE8Xg4q5CaGAV0pkegGHJgjP8BsEIdY2o7wi1Pa
	AmIK3tHCGL6UF65kdEzIImxBACtZjr+m4q5mXOPvIXuQ0/jrRJ49vFvAgtPFcy7J1qv1xJTfWX/
	9VwXDRHrhf+3+4QFs3RpHTGUF2Gszd7Wdw==
X-Received: by 2002:a17:907:cd07:b0:c53:8d44:8acf with SMTP id a640c23a62f3a-c59ea81665amr390390266b.27.1798032408708;
        Wed, 23 Dec 2026 05:26:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 10/14] wifi: ath12k: skip a TX completion entry the TQM or firmware did not release
Date: Wed, 23 Dec 2026 14:26:29 +0100
Message-ID: <6bf04fecd2d3610e5a826fd378439ef3eab72042.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath12k_wifi7_dp_tx_completion_handler() takes the TX descriptor of
every entry on a TX completion ring, from the virtual address the
hardware wrote back or from the software cookie, and returns it to the
free list. Only the TQM and the firmware release TX frames, and
ath12k_wifi7_dp_tx_status_parse() fills the status for these two only;
for an entry from any other module ath12k_wifi7_dp_tx_complete_msdu()
warns and returns.

The WBM also reports its internal errors, such as a NULL buffer address
on one of its input rings, on a fixed WBM2SW ring that is also used as a
TX completion ring. It marks such an entry with its internal error bit,
while the release source still names the module that asked for the
release, which can be the TQM or the firmware.

Neither kind of entry names a descriptor of ath12k. ath12k dereferences
what the entry names and, when that matches a frame still queued to the
hardware, puts the descriptor back on the free list while the frame is
in flight. Qualcomm's open source host driver (the WLAN host common tree
on CodeLinaro, dp_tx_comp_handler()) skips such entries before it looks
up a descriptor.

Skip them before a descriptor is looked up. Count the release source of
every entry in one place before that, which also counts the entries
whose descriptor is not found.

No firmware is known to put such an entry on an ath12k TX completion
ring.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..28bb578c3ff50 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -934,7 +934,6 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 	struct hal_wbm_release_ring *desc;
 	u8 pdev_idx;
 	u64 desc_va;
-	enum hal_wbm_rel_src_module buf_rel_source;
 	enum hal_wbm_tqm_rel_reason rel_status;
 	u32 ring_size;
 
@@ -976,6 +975,18 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath12k_wifi7_dp_tx_status_parse(dp, tx_status, &ts);
 
+		if (likely(ts.buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX))
+			dp->device_stats.tx_wbm_rel_source[ts.buf_rel_source]++;
+
+		if (unlikely((ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			      ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM) ||
+			     le32_get_bits(tx_status->info0,
+					   HAL_WBM_COMPL_TX_INFO0_WBM_INTERNAL_ERROR))) {
+			ath12k_warn(ab, "unexpected tx completion ring entry, info0 0x%x\n",
+				    le32_to_cpu(tx_status->info0));
+			continue;
+		}
+
 		if (le32_get_bits(tx_status->info0, HAL_WBM_COMPL_TX_INFO0_CC_DONE)) {
 			/* HW done cookie conversion */
 			desc_va = ((u64)le32_to_cpu(tx_status->buf_va_hi) << 32 |
@@ -997,14 +1008,6 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		desc_params.skb = tx_desc->skb;
 		desc_params.skb_ext_desc = tx_desc->skb_ext_desc;
 
-		/* Find the HAL_WBM_RELEASE_INFO0_REL_SRC_MODULE value */
-		buf_rel_source = le32_get_bits(tx_status->info0,
-					       HAL_WBM_RELEASE_INFO0_REL_SRC_MODULE);
-		if (likely(buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX))
-			dp->device_stats.tx_wbm_rel_source[buf_rel_source]++;
-		else
-			WARN_ON_ONCE(1);
-
 		rel_status = le32_get_bits(tx_status->info0,
 					   HAL_WBM_COMPL_TX_INFO0_TQM_RELEASE_REASON);
 		if (likely(rel_status < MAX_TQM_RELEASE_REASON))
-- 
2.53.0

