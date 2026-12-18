Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594775;
	b=iUv3IrVHv+xdKhSPJJ5hp/bZYS2mj2U6+3ad9kGIdM0Vpd79Iq8aOpccLY0t+yC/vQ50
	 XYYdCeRdvzyD4qV7j0OilEYuyD3XawmCLWhovqvlXAhXAXNf177SevGFV+aR4POF4PZjg
	 j+UIYdMjwxZBoVGEDStMFVbqk94I5/08NWTmPQVlG9L13+e8QZ8plxMFAe7SbMcmB/1nR
	 nZexJL7LSSUEmCv2cfdgbocMw06jK3xAGNqyVeg4az0ClZm3W+ZejO7RqySnPuaBmLSAR
	 hnygMlCuEdGCotQNbvxY+O/SlplnSGoPLh+f9PHH6Ak4YICGbh0ZFjtM139dw+i20Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=;
	b=fabuiGvi4taX6VW+K20TdrNCAKJd1HbVLlCb0bZsbfgI6cdNk+XjGLZBKlbN4yy6wHbN
	 f87vuCI7q1bzm5wZhPv5tLoB0QB3cQZWO7eV5MFaPmrdqGTckAZckGpenv5TIWgsX237k
	 v+PBGnc0VEOvqI6XvTNQDh/yAmFfUORLdw2vrpqAyoIlYBSIQmbF1KGNFKPpuoyIVuNS4
	 YQt2LzBZJAGauYhJvgOtcfaVTsEp062sanjDh+BJ5hp63R7SNynYDRkSr/9qtgqudSgF0
	 2fBAayyW7VsZhszXWECfwcHVsN2EgIrTgtpCB4CHhDLxMNZV6cVNnkFiPXyMAqvwtiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=i+pRm4JG;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4E7606A685
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4E7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=i+pRm4JG
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566eb60272so319254166b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594774; x=1798199574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=;
        b=i+pRm4JGTRVocg5IAVhJpXNArTP/e8N80O75DS7FOLvNNUGqZioXheqn+cl17abPBq
         6yh/Xh/mfrGOzxkjfc2p6Mpe93U5yMOZS4avhD2dzDpm3vY+53UWDC2u5sjyjHcm7VSY
         KEaz2VLRNB206+tPHDuX44gZQ5RFfbvpmTgAZ996KAZM+vD1zahbzvMKzJvr6TE+9zt5
         7ts259726NNVAa8pRnxHXxsuAWRawbRm9WOZKY/eb8OX54b99QYKNqHNdqT4mJtFTOj4
         ltqhUfFLoXa+NaA95nER8T++woC0NQY0mUDZXOwlsFHkj5hzcNY/GNS1OeCmB6HZttr8
         +SpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594774; x=1798199574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=;
        b=TfuG9sbMGBfJSxA/JB14M5qQlAZ6OEySJrdMYIEf33zRRkGm020c63g9mvpRsQUO16
         hNnGXts8v9FVHObtmxVOzGEXz9osS7/CJXvDoZjcXNhYk1KZse3+fsi/zybvk395wXp1
         TMfAqa3HxdCHy+8Gw7mxkgxpD89bskMAdxzDPjg7l8uOry3Tj5yIIyxPVSHBVXA7rdmQ
         6/QYAbHTL7//ZlNg8UvGDBuKedVdxUdYT2N0XcqHAdncfPFrDm4CB9gYKf3YUVHJ1HiK
         ZZwKC5IzNSFtPz6rTdC7BJfhpYUY2ZuYDDKogzeVZaE3xd8rhwnkUnnaF1Qtvff++92A
         Xu4g==
X-Gm-Message-State: AB4q+uG6qFO5hGBa4Srz7pBckSLbwj8tevu0k0C2bsjUvCV5m5L7LMr7
	7MaqFZx0RzSS/poVT1dtggp8xBU/6L3N5wQ7KeMpI0foCkT9sjMN+c2f9+mUPRIs3w==
X-Gm-Gg: AZFdTZfK2EcTeOfHbU8Bvk+ZCilHdRCatOpjzYSwyCS1Xa1Y4cOrsSWM9nFZRRC95S7
	K8jxSSHY9Ex4ZzO1P1HK39+e7LfbHMeESRiCbebL9hndfo5ajD+k4fer///FIXbuJdqFevTaL7u
	c1oH8MNxvAjvGnUIXs1kHX9HMB3qARx1y8okGf8tQ40cLnthOglKyJm001VaLKVWmOjmDGBUV9X
	/t0jFHH7uPCkr+SfjZzHgKp9VKrAgelsS2SDBeRfTWG2eyZrAeL61oNS+mAq5LHjTteODtuV0p2
	BtmSHVeQgenAEX/5TLNEgsMB/+ZVEiNKsITLsHhksHy7OxBmUVijDqJtfwFMG0NkyBJx38JJtU/
	QmOTpN5xqxWLXbcoopEO4rVmsWx1UoWTqoKs9FtsQuAjeQ1G6XMhc6qRSRtGZGhhYD18/GVyjTt
	vACzqyp6F085lXMz1OlKvt9a3eR/12Hk1cGLqzbPdjKfpglp/m+6amios98okRYBp/82nZDyX+6
	6ITrNGnZrduMWxfdBZismKfyE52AWQtg9VENA+nLX7YqWxypmv3xyTF2Sd/FAaTDnfhiJtOF8EL
	fUqhw+DbgEC9aRvEojta0/8pypgSexlTADj/jUnXa5Pq0xwachfjojoQ+fx9JX0XvkER+65Mf6N
	m6aiVFnK9eJ2pIsSJbcMd5hbFBsPhcOO2RMXl5IW9+LVzR5mz5RafwQmdYfmEpp5PUot1zF1cDa
	AGqPK2DQSJKlZ55gXRXrwACxSTylXl+skBWL+AWNiWuamSzZg/qOmLE3NiHd/2pr8Sv7D03n6Ee
	Gc0Umz8AqRb2Uxxo23bp5O+aIxBgMZtZz/N79c2JfrzI7XAJ2n8UqyVnQfP33rHhtAe07K5Vt/t
	vp5AVHUFWDHgeY7yBSU0seYy/wnMZR508SQ=
X-Received: by 2002:a17:907:7291:b0:c51:5589:355f with SMTP id a640c23a62f3a-c56a32730c1mr336480166b.5.1797594773714;
        Fri, 18 Dec 2026 03:52:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:53 -0800 (PST)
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
Subject: [PATCH ath-next 2/8] wifi: ath11k: skip a TX completion entry the TQM or firmware did not release
Date: Fri, 18 Dec 2026 12:52:45 +0100
Message-ID: <20261218115251.1475297-3-julius@bairaktaris.de>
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

ath11k_dp_tx_completion_handler() takes the software cookie of every
entry on a TX completion ring and removes the frame it names from the
TX IDR. Only the TQM and the firmware release TX frames, and
ath11k_dp_tx_status_parse() fills the status for these two only; for an
entry from any other module ath11k_dp_tx_complete_msdu() warns and
returns.

Such an entry is not the completion of a TX frame, and its cookie was
not written by ath11k_dp_tx(). Qualcomm's open source host driver for
this hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_comp_handler()) skips it before it looks up a descriptor: the WBM
reports internal errors, such as a NULL buffer address on one of its
input rings, on a fixed WBM2SW ring that is also used as a TX
completion ring. When the cookie of such an entry matches a frame that
is still queued to the hardware, ath11k takes that frame out of the
IDR, leaves it mapped and never frees it, and the real completion of
the frame then finds no frame.

Skip such an entry before its cookie is used.

No firmware is known to put such an entry on an ath11k TX completion
ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5b357a7f1d1f5..75330b6c5725f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -728,6 +728,13 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
+		if (unlikely(ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			     ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
+			ath11k_warn(ab, "tx completion from unexpected release source %u\n",
+				    ts.buf_rel_source);
+			continue;
+		}
+
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
-- 
2.53.0

