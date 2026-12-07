Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628482;
	b=kVI+Z5HYfc5j7f+2CnXQNrvZ1rsF4rXTKZgpoSl+YlKkXRcjHxPvQmbzIQrTabG6BguS
	 6oHNDdGwNQKxmLr6Txwp4lA8bgGPFp9el7ykyfPM6N1T5nNgjuYzfWQ9puaTyhcwTRYxh
	 Zk16/8Ly1ST5s6MZ4TR2O3V52yA1b6iepFhD2QYCrMpA6/4kDWURSrRnvaK96NYs/MrWz
	 lzpB6ALfqhz16JssWfKaxKhOsm++QT55gwXHShqk04evhSRgTuIDqS7W9+hht7lDKRDs0
	 2DjunrmFWfTPEwQFuV3ejVE97qa5mh2iPfi2c9FvA5txq7WV7yAbsh9hR5fbAuGXL0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uuAiZTY2D5rnBUiXUb5GCFUKvJ51ocC9+4OUY5fQUD4=;
	b=lFvzFqQIpE9sbIF9exwCXCGOaUWpPbZrBz/oA44fURd7GItcY782c8444LWHaATJIUQJ
	 wjaTRqq4K/mmr5ywMRU/dQiKSuf/jaAnwa1UcmbQbJF0X3sOCaks+muqdLt8vx7pGwx2f
	 pjLoC00+tX6LnFa9Wt6XE7Tv+S1Ea9wqHcOwB5WusDyY0ypWGNjqeIxbaQLiYdJhmYbU4
	 0BwgExdoLeLIR1DEKyJ6TttAT++Lql91IdXs63GovxVVBKW0939Pno9Ny13+WeiA0WGBZ
	 pf9ak/LAX+8vlyrDfYXrV7CAzk2PvGyWI7vais5ATZqwGTXvs3oc8CQV9f0KpHJgjRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W0ZocyoO;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61950606A689
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 07:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61950606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W0ZocyoO
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5545be03b2so188176866b.3
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 23:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628481; x=1797233281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uuAiZTY2D5rnBUiXUb5GCFUKvJ51ocC9+4OUY5fQUD4=;
        b=W0ZocyoOXcTgXw7b6xmjuvRQb2rxWvzKuDSUuUF4BiZ86sD42k7jD8wAlLchvHgwEy
         44rmzAmEGJYg2EUQ1OK125z1KfHYLa64eXv8SUVjfSsSsbzfEuzqolndVHegUY9suEO2
         aUpwG0vQa7qyDwV/y5+VHXNaq3ryOUYFyx4+qxPutjaQ1HSrks5fbym7TZ7NDoSH8azt
         fvdAEcvbPxkqIjnDBzNR4oIaPx25J3DbrycKwxcalT4csk+uAos8QFAQmwQG4S65bz7L
         NHtZ5xoDTh+ZW4jxZTvvkX2YnB/lw7LlUmcR/X0WgTVDgnqd7/N2GxpsOmMX7wksnet9
         bt/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628481; x=1797233281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuAiZTY2D5rnBUiXUb5GCFUKvJ51ocC9+4OUY5fQUD4=;
        b=i5IxsVUM+Kkz1qxkHxTDgATURkn9IDBdGUBGHnSkKjbEmfX/WXWewT+1zub6PSbIxK
         lvoV8QG9ukibyaALvAJcgt+vUZ5kDrsvGLfR1uLP9BRcGvfrkkqT78hhXGdhkWvpKlAB
         bHnCx09jV9nH1/rQenjB9baw9gTmhOpgP33ZSLJAtpweZILcYd4GTm9cxbpsHw8rQHjA
         vvcGbm7/0xFHb2jzHZrAMcZfUAC2gP8j+mnzmsLVlXYzyGqsoDlMGuF+lxGqK4NJawh5
         P8I3rjVJys0EU5r4mqmMZ7eF7p/wniV0isCbn+qDQbSOM7baHhl8zf2Qr7PGRnKHKIrM
         eh6g==
X-Forwarded-Encrypted: i=1; AL+hErFNBcAxrbKAC/GUiUtf0sOjAiyH46gCj63fHKbfINy3+tOlS52Co0VniFaI20/Iq2kTLsMaMepDZCGmFqT8CQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uELkwRZoKH0+s06lHw6P72uhjYFrB5OpxgdAnQu3lU2LmkDSnhf
	Zn+IsVLUlhriS9mRDswjyVNNojDJgsMX9OkY3Ro8sZ7SDKM34OVUzfcdbADtLz01xQ==
X-Gm-Gg: AZFdTZc6ZZKvAVugbCip94W3SD2+Decm360N3X0PVtOISxORuyckx9ypTAYsrcvShWe
	oH/rAV9x9adOJJXjBiFRzluUBp7vuhlh3EuEkHPp8vbl4Qf+iXuf/aLzTj6+0U/a5GVylspfh4M
	RUoN9hmOehRHLusXT27VRpHyM7M+OTvARUczYuwcjajDPog/QOHxgQ2P0NspR2/d5x6ecgeyTTF
	+J+L45A65YZtOLMjtgqbb6BtNKc9ifmzpb76QUlEk7+qFjOk2y9nJD1bEILUKCAGLfjplbqmEiP
	qEjvT31v0mZzy+OyZRCZ3ZDYqcqLIUUpiCSLi6Cyqiw2V120WcHlM5jFZBGW5TLSSlI++vEUf+u
	HvCdKkoft4R64ZrOqn6t2i3d8b6yl2Nn7FdEsiSKie7VR9IWzpaJFsSboa5oVeovH+lY4rfPPxP
	2/sD10sZ6YbLnEv+gomeT3W5zEM/1iKI9vs/NoVCSC2eF7XDZEkbkKHkuP7MCBmtvpClXwZA6Y7
	hU6RsleH645ne2dDVoSTb1ZRtBpQ6Q3BCe4awhQkgEcP3rTFmlTSQYtn2BitdZoK6HNQ12XOG7Z
	q2JeybBiDWRfH2lfago23jgiznlxfUEFyrzSvM8nHopWw4EsBNyFFqmM+uzaypCJs92qpTmoHvN
	9ivmvu4NrOM9JAoIqWpx5+2jc4hmO/iGJKxDabMU31jeZkPMtaFuNyO9NrXFTQH5oLj0Z3MG2PO
	hKxLUNx+8PKGeBQEizafS4i4nRxlZzl+0QSXJiRwL1Ov3iGHCa22hn9WHb0lrwW3yJMEbyJw6KE
	R6xA+uxXTme1S3XovanckwQTK7H5Q3q4XJJ0db4lPo2QKWd2Vy4nn+RBYf6+8V3SzAPWWloo43C
	f86dhKiTRkbPzzP+jdsL0NV5rfWHu9IktQB/PxSCHGI=
X-Received: by 2002:a17:907:9483:b0:c51:5589:355f with SMTP id a640c23a62f3a-c52619f67fbmr619756566b.5.1796628480845;
        Sun, 06 Dec 2026 23:28:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 04/10] wifi: ath11k: set the skb hash of a received frame from the hardware
Date: Mon,  7 Dec 2026 08:27:45 +0100
Message-ID: <20261207072751.1536114-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

mac80211 picks the TXQ flow of a frame by skb_get_hash() in
fq_flow_idx(), and RPS and the queueing disciplines on the output device
do the same. ath11k never sets the hash, so every received frame that is
forwarded or steered is dissected again, though the receive engine has
already hashed its 5-tuple (flow_id_toeplitz in the MSDU start TLV, with
the seed ath11k_wmi_pdev_lro_cfg() sets at random).

Use that hash as an L4 hash for a frame whose descriptor says it is TCP
or UDP, not an IP fragment, and with the fixed IP header and the TCP/UDP
header parsed. A zero hash is not used. A boot random value is mixed into
it, so that it is not a function of the packet alone and a station
cannot choose the flow queue that a flow of another station shares.

A raw A-MSDU gets no hash: mac80211 splits it into subframes that keep
the hash of the skb, and the descriptor describes only the first of
them.

The field is at the same place in the MSDU start TLV of every chip
family; read it through a new hw_op, and the flags through the MSDU start
accessor the RX checksum fix added.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: a raw A-MSDU gets no hash, since its subframes would all carry the
hash of the first; the MSDU start flags come from the accessor of the RX
fixes v4 1/14, and the message says one new hw_op, not two.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 43 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/hw.c    | 22 +++++++++++++
 drivers/net/wireless/ath/ath11k/hw.h    |  1 +
 3 files changed, 66 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index cf564502f7d32..c15f1580bd8ea 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -6,7 +6,9 @@
 
 #include <linux/fips.h>
 #include <linux/ieee80211.h>
+#include <linux/jhash.h>
 #include <linux/kernel.h>
+#include <linux/net.h>
 #include <linux/skbuff.h>
 #include <net/page_pool/helpers.h>
 #include "core.h"
@@ -2117,6 +2119,46 @@ static void ath11k_dp_rx_h_csum_offload(struct ath11k *ar, struct sk_buff *msdu)
 	msdu->ip_summed = CHECKSUM_UNNECESSARY;
 }
 
+static u32 ath11k_rx_hash_seed __read_mostly;
+
+/*
+ * The receive engine hashes the 5-tuple of a TCP or UDP frame whose IP and L4
+ * headers it parsed. mac80211's queue selection and the queueing disciplines
+ * would otherwise dissect the frame again for the same hash.
+ */
+static void ath11k_dp_rx_h_hash(struct ath11k *ar, struct sk_buff *msdu)
+{
+	const struct ath11k_hw_ops *ops = ar->ab->hw_params.hw_ops;
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u32 info2, hash;
+
+	/*
+	 * mac80211 splits a raw A-MSDU into subframes that keep the hash of
+	 * the skb, and the descriptor describes only the first of them.
+	 */
+	if (ath11k_dp_rx_h_is_raw_amsdu(ar->ab, msdu))
+		return;
+
+	info2 = ops->rx_desc_get_msdu_start_info2(rxcb->rx_desc);
+	if (!(info2 & (RX_MSDU_START_INFO2_TCP | RX_MSDU_START_INFO2_UDP)) ||
+	    (info2 & RX_MSDU_START_INFO2_IP_FRAG) ||
+	    !(info2 & RX_MSDU_START_INFO2_IP_FIXED_HDR_VALID) ||
+	    !(info2 & RX_MSDU_START_INFO2_IP_TCP_UDP_HDR_VALID))
+		return;
+
+	hash = ops->rx_desc_get_flow_id_toeplitz(rxcb->rx_desc);
+	if (!hash)
+		return;
+
+	/*
+	 * Make the hash differ per boot, so that a station cannot aim
+	 * collisions at the queues of the others.
+	 */
+	net_get_random_once(&ath11k_rx_hash_seed, sizeof(ath11k_rx_hash_seed));
+	skb_set_hash(msdu, jhash_1word(hash, ath11k_rx_hash_seed),
+		     PKT_HASH_TYPE_L4);
+}
+
 int ath11k_dp_rx_crypto_mic_len(struct ath11k *ar, enum hal_encrypt_type enctype)
 {
 	switch (enctype) {
@@ -2588,6 +2630,7 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_csum_offload(ar, msdu);
+	ath11k_dp_rx_h_hash(ar, msdu);
 	ret = ath11k_dp_rx_h_undecap(ar, msdu, rx_desc,
 				     enctype, rx_status, is_decrypted);
 	if (ret)
diff --git a/drivers/net/wireless/ath/ath11k/hw.c b/drivers/net/wireless/ath/ath11k/hw.c
index 096366b85849e..40a9fae52e841 100644
--- a/drivers/net/wireless/ath/ath11k/hw.c
+++ b/drivers/net/wireless/ath/ath11k/hw.c
@@ -283,6 +283,11 @@ static u8 ath11k_hw_ipq8074_rx_desc_get_mesh_ctl(struct hal_rx_desc *desc)
 			 __le32_to_cpu(desc->u.ipq8074.msdu_start.info2));
 }
 
+static u32 ath11k_hw_ipq8074_rx_desc_get_flow_id_toeplitz(struct hal_rx_desc *desc)
+{
+	return __le32_to_cpu(desc->u.ipq8074.msdu_start.flow_id_toeplitz);
+}
+
 static bool ath11k_hw_ipq8074_rx_desc_get_ldpc_support(struct hal_rx_desc *desc)
 {
 	return FIELD_GET(RX_MSDU_START_INFO2_LDPC,
@@ -465,6 +470,11 @@ static u8 ath11k_hw_qcn9074_rx_desc_get_mesh_ctl(struct hal_rx_desc *desc)
 			 __le32_to_cpu(desc->u.qcn9074.msdu_start.info2));
 }
 
+static u32 ath11k_hw_qcn9074_rx_desc_get_flow_id_toeplitz(struct hal_rx_desc *desc)
+{
+	return __le32_to_cpu(desc->u.qcn9074.msdu_start.flow_id_toeplitz);
+}
+
 static bool ath11k_hw_qcn9074_rx_desc_get_ldpc_support(struct hal_rx_desc *desc)
 {
 	return FIELD_GET(RX_MSDU_START_INFO2_LDPC,
@@ -647,6 +657,11 @@ static u8 ath11k_hw_wcn6855_rx_desc_get_mesh_ctl(struct hal_rx_desc *desc)
 			 __le32_to_cpu(desc->u.wcn6855.msdu_start.info2));
 }
 
+static u32 ath11k_hw_wcn6855_rx_desc_get_flow_id_toeplitz(struct hal_rx_desc *desc)
+{
+	return __le32_to_cpu(desc->u.wcn6855.msdu_start.flow_id_toeplitz);
+}
+
 static bool ath11k_hw_wcn6855_rx_desc_get_mpdu_seq_ctl_vld(struct hal_rx_desc *desc)
 {
 	return !!FIELD_GET(RX_MPDU_START_INFO1_MPDU_SEQ_CTRL_VALID,
@@ -930,6 +945,7 @@ const struct ath11k_hw_ops ipq8074_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_ipq8074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_ipq8074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_ipq8074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_ipq8074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
@@ -971,6 +987,7 @@ const struct ath11k_hw_ops ipq6018_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_ipq8074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_ipq8074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_ipq8074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_ipq8074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
@@ -1012,6 +1029,7 @@ const struct ath11k_hw_ops qca6390_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_ipq8074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_ipq8074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_ipq8074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_ipq8074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_ipq8074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_ipq8074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_ipq8074_rx_desc_get_mpdu_fc_valid,
@@ -1053,6 +1071,7 @@ const struct ath11k_hw_ops qcn9074_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_qcn9074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_qcn9074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_qcn9074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_qcn9074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
@@ -1094,6 +1113,7 @@ const struct ath11k_hw_ops wcn6855_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_wcn6855_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_wcn6855_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_wcn6855_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_wcn6855_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_wcn6855_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_wcn6855_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_wcn6855_rx_desc_get_mpdu_fc_valid,
@@ -1135,6 +1155,7 @@ const struct ath11k_hw_ops wcn6750_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_qcn9074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_qcn9074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_qcn9074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_qcn9074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
@@ -1177,6 +1198,7 @@ const struct ath11k_hw_ops ipq5018_ops = {
 	.rx_desc_get_decap_type = ath11k_hw_qcn9074_rx_desc_get_decap_type,
 	.rx_desc_get_mesh_ctl = ath11k_hw_qcn9074_rx_desc_get_mesh_ctl,
 	.rx_desc_get_msdu_start_info2 = ath11k_hw_qcn9074_rx_desc_get_msdu_start_info2,
+	.rx_desc_get_flow_id_toeplitz = ath11k_hw_qcn9074_rx_desc_get_flow_id_toeplitz,
 	.rx_desc_get_ldpc_support = ath11k_hw_qcn9074_rx_desc_get_ldpc_support,
 	.rx_desc_get_mpdu_seq_ctl_vld = ath11k_hw_qcn9074_rx_desc_get_mpdu_seq_ctl_vld,
 	.rx_desc_get_mpdu_fc_valid = ath11k_hw_qcn9074_rx_desc_get_mpdu_fc_valid,
diff --git a/drivers/net/wireless/ath/ath11k/hw.h b/drivers/net/wireless/ath/ath11k/hw.h
index 8725e119707b2..925785c9f6885 100644
--- a/drivers/net/wireless/ath/ath11k/hw.h
+++ b/drivers/net/wireless/ath/ath11k/hw.h
@@ -250,6 +250,7 @@ struct ath11k_hw_ops {
 	u8 (*rx_desc_get_decap_type)(struct hal_rx_desc *desc);
 	u8 (*rx_desc_get_mesh_ctl)(struct hal_rx_desc *desc);
 	u32 (*rx_desc_get_msdu_start_info2)(struct hal_rx_desc *desc);
+	u32 (*rx_desc_get_flow_id_toeplitz)(struct hal_rx_desc *desc);
 	bool (*rx_desc_get_ldpc_support)(struct hal_rx_desc *desc);
 	bool (*rx_desc_get_mpdu_seq_ctl_vld)(struct hal_rx_desc *desc);
 	bool (*rx_desc_get_mpdu_fc_valid)(struct hal_rx_desc *desc);
-- 
2.53.0

