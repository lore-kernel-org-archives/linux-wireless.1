Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994860;
	b=xeslb5X9nTKbUOVGfW5AihNbvw1HqxEk+gCUl4CJjyX3Bx6KpgoPGaYkCbIMgDBfMpww
	 9o7D/8I9lcdMYzAuDDaiEQ6S8UMiKugP0Q0k7tzsjcrh1ybMO20xDbfYNjIuf5Rcm3EcW
	 3lBldTdm3VhTskbGQt0ElG293P3ROP+oXo027Ng9WYSumVsGypOJoTx9riLtMh2TpI5BK
	 i0gd4w5fVHcU/bub4J3lKAIhHoVdjreHq/IStk5Erf830bd2kF7WFlpPJ4mp60C2t64CA
	 jnRhIh7M5sgfOvqQuVCvvLHo36OfMJ7jtNg23juGlXRyqeYM9W9WwPR773h0m2qdv5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
	b=aaDf7Y5gqOEujQjb4ezY4rnTSi+B8CuhVVVR97CNalS+YRlTyP+xcaGO08cOkKcLOduY
	 c8IDCuNWnU+PP3hFp/8CKcMEBsSMtBK/PrUoGZ6zuCo1cZrCFa9i8m7ZXJ8tZs4rNx0tS
	 tCtPeAyx+xm3wgZEElqiHN73heM1nM1GIvmQGZMOtasqFEitUboXK1TOqWeeaCNgXFP6e
	 HGTLyv4LxgC8CDYuPwUswZrEEeRQiOlFuk+8iJf65HK/tjllxcjXfM6q6sGFNs74Gyk/M
	 ygR0mVzNVtX9Y8Op02W7jZBzjA9ROfuG2rOee6Hvfns7qwLZaEVs5/mDV6qEXPS96pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=taB7KHGl;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AC7606A6A9
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AC7606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=taB7KHGl
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50aaad19fbso170670566b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994858; x=1798599658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
        b=taB7KHGlvjuF7KUhkLKcZUgieays2likOL0IG+d0/tn4NIVmDb7slJyt1HOVNGWjy/
         t3Dkw815MWlNwbtn+KJmscsyicui2dyb+ZjGpt/d+u3RU44wyV01z8pym9LQxNxMVlXH
         v6mPGHjv+yYjuk69fz0JGT3xWSjxcM1rps5pZQ6VyRbN2HlF/WFYowKnvxxuZQYTVsZN
         TDxSd9a6wJqurlZuA6lehxuqwdUvZ2cq7hBrun81nf8GT0A2P5VUzKrDslr2PS0Zk0jG
         T8d+cBgcFipoLBm+jJyM6S56IRIpekFBsohZW7MmyDhT7yA4k+yx7MvnVXECzdOM7WT3
         ERJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994858; x=1798599658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
        b=DdhP4+In5zByPGq42HVqhNlKLB1ecefIyqpQTn+ITln6GTuZB6x1lz9h/nZSENqwFp
         DexfLSIAqPqSe1jj7YGPDDEku4EOt3DKze+54oz5KJ1DW2Qg0jgVX+hRk9mmr+0Yn2jO
         3X973SBX0ktQmRp7FvumFdKeJwroUOjufp19dREYrg/1pidxk/W6VGuNmma5VqARBxPq
         EoDu+rs5e6G6sgYnP8jvTZ4AgU9Ffitmgh4V25v8zmL0jJZkOfp/tg/fTzoPGWp3Cmom
         gxgGdM5dkkI3Xc8gWwz1LB2UAZj62eYy+dL2kQ/LNfW8Ppte9aSWtCr7stqMWn49qV2Y
         VXbQ==
X-Gm-Message-State: AB4q+uGZB1hcgkpTWZ5mxStSWdt4GqkCl24Pf5WgU2xrE+IhFcqoUHiD
	KZ3faoVXQGI5Jk/zPh4Sn1/rWuRXZImJ0PvplBUSvJtY8m9UDMsMpCwv7NbHvo8Wmw==
X-Gm-Gg: AZFdTZeRc98XN/e6qQmf53Kb/+Plvh8DFCqEZ+HzchazznEsROacIvTynKUJM16TNaB
	AOnJ60rVfP1vVEW44ZEcELAXmxPckEc1YbBEm6c8uA7dByd66ojt6gBYIaf1aEXDTHX2gmx80Fn
	lQ6hGV5rMun8JHbd7l3OlWlc+MmXXqAWgLhXs/EjueNk6ZXN+tI2M8RHCHQVAD5WKoUX/dtbTTd
	4dLSYwhqJh1eJDE5Z9sDUngP21uZx1i9ZN5Blm2NCmynEDRNYLvVs5Donrjg8EfeEESHwKvfJU7
	vT5DQ7to21cfLuKXMfucXiJfkuEIiHYOi4ifm6nt5MxHjCV+j3fSsfjR6sWSzQ91ysnnoQyS+fc
	us8blF/+i5wpZ1PTsUJkZQPG4SrHNyTNQcXxNIb2A0zWBawLLlgi9Je6jc9Lb6QYKm50dR6+RY/
	WbbfMzEsI8HVrv8u2tVlf9tzx9dsFu23VGUlrLOxl/bUaCxOEB/0E6nCpAdqIcviUBk31cdgfMh
	naLEOJyCBwbB6sOMBAfM4ycaLqzM4Lc/Iwp2s0pxdM8JAggeA29uqMWCLuoPyR4tiLHn/koD0Zh
	2uYkChh45CYgrlBpJCHTTTCRUxZHy2P8EWOGPa9HqBSYnPZRjWk+Rys44ovz7osWaxe89ajRq5Q
	gHkySqtHAyKnFn/3ZASQ4dA3KUYVp2ZDCNPaXqDT9BWSgY3w3FBlkOMcmHj355Y24NgrBXaJYg7
	YeEdcRUHHKK0U7QaWMhUvWFmnaagzuFUyroPsIiPgM2Dp+BOA54R0bstQohG7/43SRHX7dwPkZk
	M9L78nlqipSK6WbFnzn6uCPGSmMEjTI8B0QTLCrW3G/Vf7CxbwZ6yBPgR3lfCrXfiwGrbwVKlcs
	meoUUe/DNbc2xrZCXSQhIC/e6HAd5b5Me80zejaV6gONvsBk61GUABs=
X-Received: by 2002:a17:907:948e:b0:c56:8583:6322 with SMTP id a640c23a62f3a-c59ea943240mr312991166b.39.1797994857599;
        Tue, 22 Dec 2026 19:00:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:56 -0800 (PST)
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
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 02/15] wifi: ath12k: only trust the RX checksum of a frame the hardware checked
Date: Wed, 23 Dec 2026 04:00:36 +0100
Message-ID: <42478acc2b02fe29e8193fbdf2f396fdf15c4109.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

ath12k sets CHECKSUM_UNNECESSARY unless the MSDU end TLV reports a checksum
error. As in ath11k, the error bits are also clear when the hardware
computed no transport checksum: for protocols other than TCP and UDP, for
IP fragments, and for headers it did not parse. The flags of a frame
reassembled from 802.11 fragments are those of its first fragment. The
stack skips its own check in all these cases.

Set CHECKSUM_UNNECESSARY only for TCP and UDP whose headers the hardware
parsed, and never for an IP fragment or a reassembled frame.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/hal.h               |  1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c       |  4 +++-
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 11 +++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 12 ++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 12 ++++++++++++
 5 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 89742b2e8fb57..77ed4d2b98cf6 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -741,6 +741,7 @@ struct hal_rx_desc_data {
 	    is_decrypted:1,
 	    ip_csum_fail:1,
 	    l4_csum_fail:1,
+	    l4_csum_checked:1,
 	    is_first_msdu:1,
 	    is_last_msdu:1,
 	    mesh_ctrl_present:1,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4bb1c..e6590fddacc98 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -344,7 +344,9 @@ int ath12k_wifi7_dp_rx_tid_delete_handler(struct ath12k_base *ab,
 static void ath12k_wifi7_dp_rx_h_csum_offload(struct sk_buff *msdu,
 					      struct hal_rx_desc_data *rx_info)
 {
-	msdu->ip_summed = (rx_info->ip_csum_fail || rx_info->l4_csum_fail) ?
+	msdu->ip_summed = (ATH12K_SKB_RXCB(msdu)->is_frag ||
+			   rx_info->ip_csum_fail || rx_info->l4_csum_fail ||
+			   !rx_info->l4_csum_checked) ?
 			   CHECKSUM_NONE : CHECKSUM_UNNECESSARY;
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d91..10a8e3e78fdf3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -347,6 +347,16 @@ static bool ath12k_hal_rx_h_l4_cksum_fail_qcc2072(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static bool ath12k_hal_rx_h_l4_csum_checked_qcc2072(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.qcc2072.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static bool ath12k_hal_rx_h_ip_cksum_fail_qcc2072(struct hal_rx_desc *desc)
 {
 	return !!le32_get_bits(desc->u.qcc2072.msdu_end.info13,
@@ -421,6 +431,7 @@ static void ath12k_hal_extract_rx_desc_data_qcc2072(struct hal_rx_desc_data *rx_
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_qcc2072(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_qcc2072(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_qcc2072(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_qcc2072(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_qcc2072(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_qcc2072(ldesc);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0c..659d74a857648 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -872,6 +872,17 @@ bool ath12k_hal_rx_h_l4_cksum_fail_qcn9274(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static inline
+bool ath12k_hal_rx_h_l4_csum_checked_qcn9274(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.qcn9274_compact.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static inline
 bool ath12k_hal_rx_h_ip_cksum_fail_qcn9274(struct hal_rx_desc *desc)
 {
@@ -1042,6 +1053,7 @@ void ath12k_hal_extract_rx_desc_data_qcn9274(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_qcn9274(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_qcn9274(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_qcn9274(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_qcn9274(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_qcn9274(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_qcn9274(ldesc);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b3..6e103f49bb9f3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -485,6 +485,17 @@ bool ath12k_hal_rx_h_l4_cksum_fail_wcn7850(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static inline
+bool ath12k_hal_rx_h_l4_csum_checked_wcn7850(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.wcn7850.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static inline
 bool ath12k_hal_rx_h_ip_cksum_fail_wcn7850(struct hal_rx_desc *desc)
 {
@@ -638,6 +649,7 @@ void ath12k_hal_extract_rx_desc_data_wcn7850(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_wcn7850(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_wcn7850(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_wcn7850(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_wcn7850(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_wcn7850(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_wcn7850(ldesc);
 }
-- 
2.53.0

