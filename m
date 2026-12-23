Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032401;
	b=Sn29EdVBrFO4iWN/06UeuY3yoWniV5ZZMMduiYmyf+uZnUgvyxNIVSGy0ISMcREdnZzy
	 tfBM0+gnu6XZULXM/rfL9NfblAZYNT9Aj6UwpHvD+PMXcD3jmjtV3XgdQD0ncymjfJc4u
	 WiXGFKWz1WoHcpQjUviOChZptDF8TngVbiO2KMU4vLM1pvk+VtkKQPoiTLMqTVIXZsmv/
	 bidwR8VpumrdczluKtkdYJVPE2Yn5jaQlipGRmUCAl/NlfayN3wamQanvVSs1RSaZs/fB
	 oVY2OL6fdP97cO7qTV484dyd9ldhCIJaxvbEnmUI/CF1ul405KhE5hpZXWMtBcDPWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
	b=HSYXHYnq2kseg5TkhNBP6rMBI34MsPzN5k0YQU36I/CmbNf+96Qf53+m6G9W1WTyoe5/
	 AofvJOVfYMhz33jQddEPgchcCpqdj/5z4gb6SXAHLBJx/VNJ8Hf+kliFMu9PfwnSGVk5P
	 AfB8Ckqx+bwcn3HJ5zrk6jxmcaMLw6+p5m63WhXk8yu7WfGQEpTnqNhvWeYrPBc+rf9zK
	 qq0HqD0xjr+8zh1Ytc1MHgACYvEYiojeTlpjszi7vnxhxlC98oOdB278+veslGd2fsTJ4
	 6H0sC4Q5CDrfycQWVJpWmsfbSaVy5lMhlU6yo0t2TsjmuaMjkuCzB3VlNLJLUrZ0wyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pxjs9jWj;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A3E606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pxjs9jWj
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso275610466b.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032399; x=1798637199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
        b=pxjs9jWj4fc5J5Ix8Ftng7ayvdufHPT+wznJdGYaoCTqJss3O1RekRXTwTB8teD0J4
         C+z1eYXtIVbSRxTZCRv1FX1t9ifHNMrz1PfCQjcfWn53S2suyYLKWFwXs/UM116RJR/q
         8596BRlk09MxkIAVXW/5Q7RvBLOx01zPS0kvTWoDasEXmejrjXS6O/30GlJgH1eKdoZh
         1vSbSnYlGcEH3oPc2rL4R43eogk80iDBLTwKMTPQcJK93fcO5zHN14dFuIWNAE5fWfHp
         n0wD+69Z5+XIn6iHZEwhngzxdsbjnJHVX9sP0SEQIvz4ahmak5tH3Cz5FtA6FefT89by
         2LqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032399; x=1798637199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
        b=UofFrwhgbcB4MTUeWg9hmF2sUv6fFUzf4aer/+bLyEyZUyjVX5L7gQ6m8trU8YcaSF
         f4LTJYsIqU30FsIRUZA7JiUPxHPVM5T9nJIN+3tm3FQ/18Rg/VCRIHPWajUTxAFqC4vs
         6394Nncuhqw95ArvHuz6b6/oRRznTAtcUCR1OczmmaSyYEy7icMQlJ39xTAYnf7GTdpI
         rnwPGl0xHkcacz7T+kaIi97dBslg0RyaSlQMNu0Hdl8WTZqJDl6Dq+wdiJqq9blEN9vj
         qOobGgBjsulSHPuVa/yL2k2/h7/VVCCEDt8iV62Bv9ebYGQV4+mOTapvlV7LlT1xTuC7
         GI9w==
X-Gm-Message-State: AB4q+uHHnPWc7qLSKAOzk2i7X+YRppZiYmc3+BJZwXeih/DcA2Yvrkol
	9Rd4gldu0HP5n7Ke9lc0JehKiUnOsrFIgzt+YxslvvtkxRozMzeZNTkyrn5ZvFZAXA==
X-Gm-Gg: AZFdTZcSk0Vwjh9pXc1a04wIuNqYezTdIcm7OTsy2RIey/E8BF/S4OgqxLr/7gnUUMt
	d+hIpqjS3XuPmdxOgdOLNumcnbNvjWAcjeRYmTFdxI+Ke4Je42Rd5TFR6R5jLBLzjEeEQcafT1A
	XqhUk4OmahKDJgjL2Tnv9fXQLjkKRYyOfo8i2+BQGxYSLwr9FPQBLuHJJ2rfly8V0qIiwENTQKc
	kL3RVU6gB7yLF0LouoM8yvScSlRq11YgwCEWwQqsFneDs4yuXLsIq45mJRgUwZVAfJtc7sLsMif
	BRgYKKK6IGlKvB5TpOYXivHhdWtS3e5AXRiWIchsyBQzAXpbWea2Of+ze1aL2bpGWa+OKt/Ntnp
	tVA6L5iKOzBlyp3p/uSnMrfTHwLPLuPr4H++Fa+31xhIyCZqj+ag7Twkkaj7rFHJKPkPiaBfBid
	TuBLmFO1rKJ8Ahicv2ND+DL+kEnUfsOFQSeLVkvy74FmTjvACtWsmZfS86GbyvXAFmp5TWmQDU1
	6O+taZ+PVa6Bge5fw1CNmFXyt5I1J188h1VN2hb1qfb7JfIT4FTjaEdAXVFS3w6u9lD0dENgD3f
	8YiBTjJfR8gxUCfrMBbOyS/JumHGV9XBbjQd3SP+Qn1JnGD4h2dRSReClLNbxwV/Ir+Kif1bc5J
	KHM0VnBR0A6UKL9refhIhp3zbP2VGiHudJrX0ocOu76+yL7K7SCbyorQ3uXNpwtNq85z4VpzA3m
	wflBNY6RQcDH+j4cgToR6fDSECVSwgKkL4mbDdIQSTJjfyfRwjrqNUUo31ZcfYU7KPdbtM4nIHJ
	sp8CqMLO+5WbxZE8yTF3fBd+tF0I3OrtfIhBp9WZExIyw6djE5GzDxlDYX8DP1Qi3gI4wfj+/CZ
	kvgS/4tdzId7oJ2FoA4s9b5kaRFAwSHu+Q==
X-Received: by 2002:a17:907:3d15:b0:c59:890d:92bb with SMTP id a640c23a62f3a-c59ea811a9cmr376416766b.27.1798032398944;
        Wed, 23 Dec 2026 05:26:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:38 -0800 (PST)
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
Subject: [PATCH ath-next v2 03/14] wifi: ath11k: skip a TX completion entry the TQM or firmware did not release
Date: Wed, 23 Dec 2026 14:26:22 +0100
Message-ID: <63567bba4ffec7c83378dbac82abf8572093e271.1798032364.git.julius@bairaktaris.de>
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

ath11k_dp_tx_completion_handler() takes the software cookie of every
entry on a TX completion ring and removes the frame it names from the
TX IDR. Only the TQM and the firmware release TX frames, and
ath11k_dp_tx_status_parse() fills the status for these two only; for an
entry from any other module ath11k_dp_tx_complete_msdu() warns and
returns.

The WBM also reports its internal errors, such as a NULL buffer address
on one of its input rings, on a fixed WBM2SW ring that is also used as a
TX completion ring. It marks such an entry with its internal error bit,
while the release source still names the module that asked for the
release, which can be the TQM or the firmware.

The cookie of either kind of entry was not written by ath11k_dp_tx().
When it matches a frame that is still queued to the hardware, ath11k
takes that frame out of the IDR, unmaps and frees it or leaves it
mapped, and the real completion of the frame then finds no frame.
Qualcomm's open source host driver for this hardware generation (the
WLAN host common tree on CodeLinaro, dp_tx_comp_handler()) skips such
entries before it looks up a descriptor.

Skip them before the cookie is used.

No firmware is known to put such an entry on an ath11k TX completion
ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5d21d57015916..52154939cb056 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -726,6 +726,15 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
+		if (unlikely((ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			      ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM) ||
+			     (tx_status->info0 &
+			      HAL_WBM_RELEASE_INFO0_WBM_INTERNAL_ERROR))) {
+			ath11k_warn(ab, "unexpected tx completion ring entry, info0 0x%x\n",
+				    tx_status->info0);
+			continue;
+		}
+
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
-- 
2.53.0

