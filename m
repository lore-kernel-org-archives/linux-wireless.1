Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977747;
	b=KLmhDb2C4JxE1Ie7RGMEJtkZxnhgLJilt7bNwVDAo0lbm1y+PeGjiqZMDld2rHs5uN8n
	 oAEypr3v/JmKINp2nJSk7nVRMsdkpjtpTt9HXVTen1KiHk7xkP9pnAC8dZANH3J24BgJn
	 y4QEqvfkJyeT5lHhOpXzfsgj+D2nmsvry7K2uCSJVvh8rFH8UjBy9TU/Op+rJ0zvWfxS7
	 ItqV621L8FwZsG9AE6PCmyBCZNDBIhnhY3WOy7uqcyxiKfbcxCZkQZzwT/xEhPNDBtfNz
	 e5DKmukO6CenTr6ab+tp8z7cOaXuwl0mVYxXtQ/Rgnq0HhmQmY2cbB6fw1+lQ9uu5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=;
	b=asMgJMETp2WubJ7R1mh9UEugRXBm6nAlBUyFyQMDn12bYt6zgW0wafXkMkLffbI7OVpu
	 Nv+kjPXVCtiQW9aPvUY//lNnN43epZt9Y3fZWWg9+j5ZqYF0KsnkSFPnVgpT//+BQCrMq
	 VGne9fmfmr1MnSvpLkoZQFXUDjyLsfcGTdJUybmScNxbYYEwehB2ipXsOMkYRLxHYVS+H
	 0YtXJVBgtf3UO05v76/xtqmesavanKftfYkYuCzCzV//ALK+0BniL7xg1Am6jSkDToTve
	 wBp+GIg4p0sPgBBPh/734QXyCy+TXH8qVsLCtRO6BJkPwvYNOx8oCX7ja5jSz9p+gzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ApYkRSBj;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B600B60A2624
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 22:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B600B60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ApYkRSBj
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56ac34384bso219279066b.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 14:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977745; x=1798582545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=;
        b=ApYkRSBjO2n53JrsGlJwJprV5hXOu8czPTrw7ZEYjxz+4gqNoPvXwar805e5pF7C/7
         nFqs23dDhnHcwvGIeHGxNgJUsJGQ2YkRKCWyoAHDGwgp1XDLJ3MuvEYvUvaDJj/kyfV2
         shD8FJf0mWdRbr1f1kLVSWtccNwbsKBMpdLlD/voCjwFGbjggiBVjY1SCLDVYIz5kKk8
         7kmQ3IBsgYhEUK8uzdofxHOe7TG4xYG73W+CF/PL6/m1PxuO/tlKBa2+4GzO2mENfONK
         yhG6/o6YfNUWrYkPO558B+TaR96V5EujG+mJh3p9pgV2YelZ7O3/5Mibpos8sM+I5A27
         Wxlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977745; x=1798582545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=;
        b=1sSUZvFHtQonazq/fx+pUytkO+ltLonLfX/4k9PpifDpHazql47KOXdFx8+1jOncPr
         F1sr0305gTPBYyLqzDZcqhCCXs4F/HnWk7/IPzrBBbZW9bFMCb8TiturfGyP6JTKICyu
         2/YvBCAAGJZXkOJQ8poU1n/NFGdDYCewKH8/aiE6hODyTd4+GytAgVBvZdEKFAypf+rw
         zRyWaaNq5vWAleZvK1QbsKFvAeb0IVM4th9CgU2gJwraDzzpH8pdNwv/q99pyqMkzPor
         wMbzlw5faR9z+zB/LatDjazxH4cWjQuKW/B3EHw85alfFzYZ9/KiX+s7aWRoRI9XH4sZ
         YYvg==
X-Gm-Message-State: AB4q+uFsaCiBCjUtYe4TFaWPPJBVosrFVzUx9/wiNO7w5sS/1Ghsb1ts
	iXTOplbADV286O1M4O5ufspftBsQNIGYvWdtylqpHkr03nYyAcubn02z+XhIGLcAcg==
X-Gm-Gg: AZFdTZcJxhJ0QdYc/z64bQcO0GMw2hzwLGvts2jvQj5pRWuIzIH4E/kPP8E4EPXXnA/
	6oODkJIdskPw7uRo7Pu1LW6OlM/WGJyaOrkfRiBAU95dGS68BceJ5PuF55JlN2sdXl6gUB5yPwb
	00bBkskQtSzoICT7bPkipzkkJ0lTfdwaAu0xFkiwgq09BREc+xyFXCrELJseO+3zMktszxof2Zb
	r4VeDztbNISlnkzcwKZRgmmjWXmExuG4tT7Jq0Qr4VFU9h5l64W9Ck/HPr0IKnAzDT4Vbf2rn7E
	hihIDxawv2q/fLpoef4RORkPTcBw7WVDlCphVOEV1igy1kdPPH2yzmdnuKHgn+uM8OokrsMM49V
	cL8v5PKJqc5DhSN3MsJqV6nXpD5uPEV1Yp9m/xT14SCpTNiMjwzlcnf6KKTthOeeH/OEfXWpvzr
	Gv60O4/o3Mn9f5F0niaiAMHZlI8YB52osjzRdq8tCv7elsqS2o3EkK12bvmugm6hJDxwMevHhz4
	h2N06sUIj3HnZb6/EkYn0pHAx2jb1k6QOibIYMovb/kRCOm953biz/mb026lahjVO/OLDTNXfy9
	oktchlOi2YOJECUE/o2pPxNimoHvSjG46zn370iDPlzS/cDySEoSsBek+wjPEZbKYNYiNyniPhw
	ottc6Y37/Ow1sjIGRocBUtshvLIycgg980oIAj0auaxh/lRqwXWkoIOhG7fLErDvhg5A17sXhQY
	Wg9YvDHhFWV6THekCJrWa8SVHmTVG8oMp4qzfVLd6wEl+3NsnH4ohTDvE3qtyfhxjGdNSncodvA
	0DxI+7veTWP+KNOj0Sh77H1vht/9uv17k77RfTlJiWT1JCdVITGVVjMmn9xp0BB19FEwA836caw
	O7uNkipyqqgLO6IMzqY3UyP1TrvaGnI=
X-Received: by 2002:a17:907:728b:b0:c59:a638:7749 with SMTP id a640c23a62f3a-c59ea8256camr220672666b.31.1797977745056;
        Tue, 22 Dec 2026 14:15:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:44 -0800 (PST)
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
Subject: [PATCH wireless-next v5 6/6] wifi: ath12k: pass the TID of a received 802.3 frame to mac80211
Date: Tue, 22 Dec 2026 23:15:35 +0100
Message-ID: <20261222221535.3685834-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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
RX_FLAG_8023, and mac80211 counts all of them on TID 0. Set
skb->priority to the TID from the rx descriptor data of the MSDU when
it is 0 to 7, and to 0 otherwise, as ieee80211_parse_qos() does for a
frame in 802.11 format. The stack then sees the same priority for both
formats. A frame without QoS control has no TID, so add the QoS control
valid bit of MPDU_START to struct hal_rx_desc_data and leave such a
frame at 0, whatever the TID field holds.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 8. Say in the message what the stack sees.

v4:
- Set skb->priority to a TID of 0 to 7 and to 0 otherwise, instead of a
  field in struct ieee80211_rx_status.

v3:
- No change.

v2:
- Take the TID from rx_info instead of rxcb->tid, which
  *rx_status = *status overwrote before v1 read it. Found by the
  hosted Sashiko review of v1.
- Skip the TID of a frame without QoS control. Found by an LLM review
  (Claude).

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

