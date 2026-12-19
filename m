Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639569;
	b=VWYejEqNwZKkiEwLK23a5bawldJnVaV6HL20Vm19cu+SjTIl4ddX8fSv2Zc5jhjHDOcq
	 jLBfxDxZczuAx45HYqrsONYjcDIuw6xyqcVEVqa9Ha27sNx3Bgl/YHJtzeZhSNTVHHTPy
	 chzgFdwC0IaenOLrbDwE4CW0eCik4E2EKWOL74eYlCX+UJ1q7dspdRavj27r60MxB03CD
	 BEk5dA47rKB3KK2WMyUh53trfmU1YuLVnVopIRy2EiLv92MgVsEiYb9t9ZK3VV14KGAae
	 uzp8vt6rkfDABTVk4W4BNnO9EsGLflgDua5E8UbyyMQbtbIjXOGIa9Wsd7XnfNZgs/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=;
	b=NF7WeB/dR8Weg/0umtmE6hci56okZDaEayRUVjZECVTjiCxB4OANgLYuUUxqJVM921zT
	 irXXbRjwXracoYGgr+zbS3X69lfiVXWH5uB6F4qZj+Lpug6hwmaspZJK+rKuUGxgSdsQC
	 bs8wjtB6dA0jgo6P3Z9HoCPwxw6M71GhBQSxIc3hq6rLKkzyF3vQEbPgdqBAwYP68REtG
	 Azsu0IQ7s3+P2GZkkWCRIFypy6QNI7b7QNAjcjY/IZeAjctVnfMYZ0uIVzeUw/PnXoPlS
	 GqJK8Cmrooj+oqjy9jtaLpfz7dbwcFtlpDwQVJSmAXgyljfctNXAl9HUZ66MDCNVdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="V/U18zn4";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BDB606A688
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 00:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0BDB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V/U18zn4
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2882142a12.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639567; x=1798244367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=;
        b=V/U18zn4c8EEuqYjbKiVzyn06/yTu6HlcGwqBNWxlIEllPQtYqX8IIby7x4K0Zdok1
         UH2YqDDS3AZxtbELj7B56IpgUVZRl3qLlxH8bNiqL8cWuaI6hTXjTxaHgZKWEYRMZ1d7
         Ka4hE+t5/CcIqHCn3bzyGguBS0tX/WUbGLvPQWYb+ft+0t24tL8wevVbQm1K1ONLnID5
         R7JL5dkdMEX75/1T5/bhzjR+FCnkPPuThNE8oSPo0gs5w0/gqLafLk1H+M95s463X8wv
         gwmAUBvUPoZq3xEru4uhJpDrhDBMcXCLmINl/NAAORwjOjz2m4ybwp+HmJh9erF/ZkY5
         F6/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639567; x=1798244367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=;
        b=F9C1z3/V7SEl1T6P3GIAfyIR+zWhYIy/tUnuv3gEAnpJHaiEwNgegcVJbafGtYZXl+
         12Rham8PzYN+xNC8DdvPBgTrjZtVwXCK8rj+L2heeu5ooc2EKiD9aKFtR/xq7hw4sPWt
         fq/muBWkHjD3UtZR9/LQyIoPt1jwZOPVY8L6iz0o7HTX4sWZp16fl7EYYcRGfLBAI/3B
         +JGlLP80EU+3I/Lu5mdpVNNHrsrVywbqVxUURxPcihL7J1LTKvwng47EpV853MRxuNH+
         TIr+kcN2OausTEladDmVk9L12nwAKsSSe/iNira3g9B+o3r6UWYcimRswmkOZMOT4Wmn
         r0OQ==
X-Gm-Message-State: AB4q+uF0BuIwhvHrk2c2zbh5+do/Ymkk9q3oG4WtxSBRlm2Ik/gi+6Oq
	Z/aKXIuBQ8SQ/e1VbqDT5iF6v0AQ23+OG7hRrt3Yuw/C7mfDNeHoH16z/Dwt3ArM/pIQY6XPh+Q
	yaIBhSg==
X-Gm-Gg: AZFdTZe+98SxXkX4aIAvUYuJhoWvjzu7J9cNGDL4piqCAB/AmiYtWn3kg91aRaUtPq3
	VRsy5eUj1d071XXATRMRlQVAMCrbr7ft5V4c/uSQNqd5kQy0mkcqdrp77tqkxiwETZnKgdnf6Tp
	ygMoO/3tDOEMckJljxMrpdAvljwSW2qeqzdmFjwAHbhQpbNCzlK4lPEBd9DtKEdKbG7Cv2F4hSC
	Dy98S1eH4RS+pmVoiDKP9top6woN+nb+lGwNznMPAJXRmVryBVB1JciCtEV7AgN7lssh/g93r8Y
	4Sy4/6HT/ChxVcas46J5XYbb7geipyl9cWWr1W09qCbMwjgM5gm7ZjAHpKz1uYHGemn6Zx+OQZ7
	INBwnvmLyoMd1Y66zl3Mu7jvER25QQi28m931dWroPXQ48+1dvCowqOgvj2J0p2RGe7dwlzW4Nj
	EnJCulgo6kMIUio/k+FebH0bz5akBhTm9Uir1XJDxX6vLypz1VHRChZnrK+rkbdDK7Euo8NxOec
	6tljM9ZWW9kuaDORQVbD5PRZdaOVIjj/9N4Knf+Zx5ziiL+tz8kyvjNWr8lFyKhV3aUcoLah84o
	LqEW+0caIqx9LoJhZn6vXRiONTM4PheJGHCxnVFpPoUPmbJICsrZPO9vZkGvzHrq6prEHPGtjkf
	EmdjEm6DROVmOZuOfaM7mEs0PYCwUvywj1y8wQk9XIzb/H2XsnQGnh3netrGfrYBH918/AdiUKR
	aBx0Y1lCN8KB8JG/l7Qs7rs1tZrZ6rO+UTKT4432B3Ne1EHtLNjgRJ56EB2w/2vEqcA5LO+mlwj
	wMoDXqo3emBHRmEch5tVqBDXfdv8W7gTu6nF4VDxatTUtnCu3F0SSgBn7YNbrYt2Im2K06FM6MQ
	mklVfa/xcV/+UOaMsGj4EbW2AFsbDZIksoQ9Wya69asT4RsRXNddQ04=
X-Received: by 2002:a05:6402:354f:b0:6bc:6c5c:c785 with SMTP id 4fb4d7f45d1cf-6ce545c2ac3mr14354a12.7.1797639567422;
        Fri, 18 Dec 2026 16:19:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 8/8] wifi: ath12k: pass the TID of a received 802.3 frame to mac80211
Date: Sat, 19 Dec 2026 01:19:11 +0100
Message-ID: <20261219001911.4120896-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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

ath12k_dp_rx_deliver_msdu() delivers frames with Ethernet decap as
RX_FLAG_8023, and mac80211 counted all of them on TID 0. Set
skb->priority to the TID from the rx descriptor data of the MSDU when
it is 0 to 7, and to 0 otherwise, as ieee80211_parse_qos() does for a
frame in 802.11 format. A frame without QoS control has no TID, so add
the QoS control valid bit of MPDU_START to struct hal_rx_desc_data and
leave such a frame at 0, whatever the TID field holds.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- Set skb->priority to a TID of 0 to 7 and to 0 otherwise, instead of
  the ieee80211_rx_status field that patch 6 no longer adds.

v3:
- No change.

v2:
- Take the TID from rx_info instead of rxcb->tid, which
  *rx_status = *status overwrote before v1 read it. Found by the
  hosted Sashiko review of v1.
- Pass IEEE80211_NUM_TIDS for a frame without QoS control. Found by an
  LLM review (Claude).

 drivers/net/wireless/ath/ath12k/dp_rx.c             | 4 ++++
 drivers/net/wireless/ath/ath12k/hal.h               | 1 +
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 8 ++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 9 +++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 9 +++++++++
 5 files changed, 31 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d5..3fe708be94e9a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1407,6 +1407,10 @@ void ath12k_dp_rx_deliver_msdu(struct ath12k_pdev_dp *dp_pdev, struct napi_struc
 	ath12k_dbg_dump(dp->ab, ATH12K_DBG_DP_RX, NULL, "dp rx msdu: ",
 			msdu->data, msdu->len);
 
+	/* the TID of a QoS Data frame, as ieee80211_parse_qos() sets it */
+	msdu->priority = rx_info->qos_ctrl_valid &&
+			 rx_info->tid < IEEE80211_NUM_UPS ? rx_info->tid : 0;
+
 	rx_status = IEEE80211_SKB_RXCB(msdu);
 	*rx_status = *status;
 
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 89742b2e8fb57..2926b960e3674 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -748,6 +748,7 @@ struct hal_rx_desc_data {
 	    is_mcbc:1,
 	    seq_ctl_valid:1,
 	    fc_valid:1,
+	    qos_ctrl_valid:1,
 	    is_to_ds:1,
 	    is_from_ds:1;
 	u16 msdu_len;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d91..3f0dfeedcb31d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -260,6 +260,12 @@ static bool ath12k_hal_rx_desc_get_mpdu_fc_valid_qcc2072(struct hal_rx_desc *des
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcc2072(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.qcc2072.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcc2072(struct hal_rx_desc *desc)
 {
 	return le32_get_bits(desc->u.qcc2072.mpdu_start.info4,
@@ -403,6 +409,8 @@ static void ath12k_hal_extract_rx_desc_data_qcc2072(struct hal_rx_desc_data *rx_
 	rx_desc_data->seq_ctl_valid =
 				ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_qcc2072(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_qcc2072(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcc2072(rx_desc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcc2072(rx_desc);
 	rx_desc_data->msdu_len = ath12k_hal_rx_desc_get_msdu_len_qcc2072(ldesc);
 	rx_desc_data->sgi = ath12k_hal_rx_desc_get_msdu_sgi_qcc2072(ldesc);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0c..060e5ea1f7fdf 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -722,6 +722,13 @@ bool ath12k_hal_rx_desc_get_mpdu_fc_valid_qcn9274(struct hal_rx_desc *desc)
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static inline
+bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcn9274(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.qcn9274_compact.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static inline
 u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcn9274(struct hal_rx_desc *desc)
 {
@@ -1024,6 +1031,8 @@ void ath12k_hal_extract_rx_desc_data_qcn9274(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->seq_ctl_valid =
 		ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_qcn9274(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_qcn9274(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcn9274(rx_desc);
 	rx_desc_data->is_from_ds = ath12k_wifi7_hal_rx_h_from_ds_qcn9274(ldesc);
 	rx_desc_data->is_to_ds = ath12k_wifi7_hal_rx_h_to_ds_qcn9274(ldesc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcn9274(rx_desc);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b3..3751bf8589bac 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -340,6 +340,13 @@ bool ath12k_hal_rx_desc_get_mpdu_fc_valid_wcn7850(struct hal_rx_desc *desc)
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static inline
+bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_wcn7850(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.wcn7850.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static inline
 u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_wcn7850(struct hal_rx_desc *desc)
 {
@@ -620,6 +627,8 @@ void ath12k_hal_extract_rx_desc_data_wcn7850(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->seq_ctl_valid =
 		ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_wcn7850(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_wcn7850(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_wcn7850(rx_desc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_wcn7850(rx_desc);
 	rx_desc_data->msdu_len = ath12k_hal_rx_desc_get_msdu_len_wcn7850(ldesc);
 	rx_desc_data->sgi = ath12k_hal_rx_desc_get_msdu_sgi_wcn7850(ldesc);
-- 
2.53.0

