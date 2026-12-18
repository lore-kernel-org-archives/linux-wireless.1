Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594781;
	b=Gx7q1lsivPKFw0c4Hn3xOCqNF9LF5Sbg/SI3hFrYhtIsjXfG+5KRNUZu2K+gXASkua2s
	 VEKjyqWLktWPk7I6Jw1mfpqFbGwcjBh4rZxFd9gxkQqZSfGEFhsOqU87R3QM3NdEKrzXv
	 ZzbsmvwMBhmRaOTLNp/or5kInYdlMd9k897c9Qn4em8EEdKgNHJDB2KaUkeCYfsQeSHwO
	 6Fj1NA/lBjcxrGi7u16qRCTBHHGONN7anC2CVCQ1Dp0WKOzVGWTWKroMZsc8dkHAEr17o
	 4ic6TqIidfjY5P7uQ/+aXhUOCUXf10fm6ktuUyVYjYrJETdB1O6On31Vdd/0Y2Ha8/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
	b=2Ow3roKbG2I5kMFPjQ08xdM6A3ZwUQ++1DMyySexpRjRa/0vGNVhuTnMfKXYkSLz2vPu
	 29kmG4YP7JUYkoRZj220OXyS0Y5B3ElVadxOaPLyAyE8EYtTW8GeBqWBiCQA8D1KACwTj
	 thqIWaoT2oX3XihD/w6sQfHEeNsL4lw/TLrjdyf1IgcQzHrtcraicUpXAgtFgmDV+i2PH
	 1vksXuNKA8kVls4JPrYupnA2dNojnFzvUAsX5mI4VCfBobZ0wAHiD+BBOzy6cegcb6TS+
	 gqz+ZFIeK8raaENBzYbM4HGD3iYSo5TLiPfy0OXU87RYXcjwt8gXlp5pSSbPIIfxfrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lq108jyO;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D209360A2614
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D209360A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lq108jyO
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c530a7692bcso269017066b.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594779; x=1798199579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
        b=lq108jyOMzCkFClUCyWOl86+/3olTyViHOUOoRJ5WlgSypcgvCyzoQZpkqwD/i3v0e
         e794MoZH4hrXcGFOo5v5ZUqaobObtFPvdnPKmJWn/qOagbjTYNGhn0ziwD+81HiYk3OH
         PSrVbtnKmH58gP9TAE7x1X39TWbajQktqW0WCYXSqy3ayvsdm7BS/fMhbfhAu2Lbw3de
         STrTF05S6lnbe/zqFlYD15+2INB9O/T8xgsuWNsaTEn93gVYshCaB9H35obz/Jxta33C
         GWDTl6hh8Ko/+vJubn2EBjfbnfhg4qMMxip9Yph84FMEYxzE0pDU2UIFWxj7PaEe+z15
         fP/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594779; x=1798199579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
        b=xkEczFp7uChoxyK2mxh2p6+DrrdZjoQxcKw8qfakbZOLMRRHbHpdYxx5UOODzfhSga
         VY5ZbdUvDlXY/N9N8t4HZdGfgTGdBmusHkjBUF/qRb9KdzT0ypk/XUp4PTXoJGb8vDdq
         uWiiwYIxZOKSWexG5+GgTkqtGlRjD4t1QXC9bx7cFSJXrqklUoe9fOlQD5P8av2cMP2W
         wxqtQF28H2varD7ZFjN/CVLAwL++DRlelx+dcWwIxILoLMTdH9wR/3HiEMNpT/cFEK6F
         6Gy0zw79Ecg8rJ/AoozRwFC3zQ3s3nqDk3a5D1HcGj/a9aYtQQxPJzi4NudTYgXNPaxM
         cS0A==
X-Gm-Message-State: AB4q+uHXKmpwmknTq3PR4MJXxrAG6+BORHkMSrjbauVebiLs93PGudqB
	72+nu+uXdOsUl53LIo/xiwSIdCGCu3PaAvvXzOzGyi5Fu6DtCvNAUvpQfPKBrkEe+w==
X-Gm-Gg: AZFdTZcM4YqVKGnMRDRb9tJVyAQidthzo3vvkU/mLUYWsIA20nyAKAhTYVRF6Zei3Wr
	lzEgwqUGXJ2B5Qj5T9lVSy5/nCY+cibn1nYdy/dXvP3uEeii0znRMfI2erICOZmyiWxa42cz5WZ
	Qv12wBIz4a/N00EWkORGOfg0mmyX5ipB2EDguZwA0fXQoVTnTrNO2ad6FFPTuZSPVcJ/G/hMClN
	Kni+aw320apuSNIhmMAeG+JKvU0ps0MOOIzHD4uBf8bXLVLveKK5XWwXGKsUppdOFVZgQe65Hqg
	+J6n+nFGhfhNDgbbpxiuRC3pY+TSiOV732D7j/4JTUtqedel4QMqGg1cKX/e0rbQ6II3SMBrbtw
	uzyy51OIgkWPnN4//jSkgVbEt+eg8dmCPhPfssB6QzZvJhgnN0i7DLHY6J393Uk/Nc91K2bilT/
	45g4bsQmvxt6drzi0n1ONFBs4BGooYN6cSTp2PucHMUfuaId+toKl6cuMBNGANL+eg4ZxyNlkXF
	3Sq5q5tqSSF3f154+RfH5VrA4aqbbp5Jjc8tru5OeRrqsxj7jA0CqJ9vwHbI07x28IlfB/hvjTX
	p1lKa+iotpOggurwyU5yt7Gcpd8bSMlGiZMsJzDIPur7Zbsq7LMkaL2JngnyWJwAZCx8vLbBJEK
	YI13RuhUjR9zwOo6noCozemWq+ei2LgR8wLsPtB0OAvpp3rkBXxvj8asLpmYLMcTFGoNSKjEaEP
	cneo2qCNCIvukZoa8mNssc8TG9LibOZXVm39w/DY9aCy5vOT3IOTMI9EJUdtm3lF64ib4H6r/7G
	4PsGPlVbe+3eaTMOT7vfquzRVXZ07G76tQIrHgGmiVSkMU8MiAu9jcRlCRZv0746GbCzdmk3wy+
	UP47difjN0eXJiK8PmcNR0einsxlaHVoBiY=
X-Received: by 2002:a17:907:72c4:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c56a307a18dmr366188666b.0.1797594779219;
        Fri, 18 Dec 2026 03:52:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:58 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 7/8] wifi: ath12k: skip a TX completion entry the TQM or firmware did not release
Date: Fri, 18 Dec 2026 12:52:50 +0100
Message-ID: <20261218115251.1475297-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

Such an entry is not the completion of a TX frame, and its address or
cookie does not name a descriptor of ath12k. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro,
dp_tx_comp_handler()) skips it before it looks up a descriptor: the WBM
reports internal errors, such as a NULL buffer address on one of its
input rings, on a fixed WBM2SW ring that is also used as a TX
completion ring. ath12k instead dereferences what the entry names as a
descriptor and, when that matches a frame still queued to the hardware,
puts the descriptor back on the free list while the frame is in flight.

Skip such an entry before a descriptor is looked up, and keep counting
it in the release source statistics.

No firmware is known to put such an entry on an ath12k TX completion
ring.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..d1c9ddcc0d1c1 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -976,6 +976,15 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath12k_wifi7_dp_tx_status_parse(dp, tx_status, &ts);
 
+		if (unlikely(ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			     ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
+			if (ts.buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX)
+				dp->device_stats.tx_wbm_rel_source[ts.buf_rel_source]++;
+			ath12k_warn(ab, "tx completion from unexpected release source %u\n",
+				    ts.buf_rel_source);
+			continue;
+		}
+
 		if (le32_get_bits(tx_status->info0, HAL_WBM_COMPL_TX_INFO0_CC_DONE)) {
 			/* HW done cookie conversion */
 			desc_va = ((u64)le32_to_cpu(tx_status->buf_va_hi) << 32 |
-- 
2.53.0

