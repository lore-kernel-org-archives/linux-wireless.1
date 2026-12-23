Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028529;
	b=Qtldr6QMG0QS6/HPXqYXtEnRrNe7k6PRRX/02n/NeptYjxiE52GnDHrZK2PwN1FBSAN3
	 B4rGJZmsny83evIzYZmQGWjRMtatPFr+j7C3BBWvViU3aivTXQzkHnKb2RokiVNjxHfBy
	 ybPe4R2JtUCbjsuMm1lBROLG9bAYmPFzgDqT22ko1TBkn8C716Uk9ar0eySSWj3t3Y/5K
	 tzh6KVsXmOx1GsQDRWSTB7cj6IlUkGP6z3EmXnBXHqyb+wIKKIuvX8PqMP7W0ZzqCnVZF
	 7Rt4ntw0GRqDOSAEwu+JLiLtiUyb+/r11NDEHMRiu30XBeCM7DpEE5/uyvRmRsF8VGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
	b=xl5MEcTuyR94jiKsvmK8F6FjfQcEx6G7Q0ELJeo2W4eMjwgI5PTgjTeymjDPdg6AkDxh
	 D6kmiFXq6Wr0YYyHh21wWlSWu0i2vKsfHhECRFfy4sNfqVy3DKiAH50eDETI0FJmRb9pc
	 545oPUfytxPthaV5X3/JiVQKAimLRaPQKwtJqsZ3vECDffyThXjn9TxbGxEUVatoEA1rN
	 zKn6P4DrsB9b6DRRYGxJdCn8RfzGRo+zaxPxa/KnnQ9FyCYHuWZAY+bqi8nXg7IC+OLKN
	 jylWrECcytdiU5sJVFKMQzEVBHzIUA91iahWYPR9thlCc1y9+eLU3hPfWHQQkcAoJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oj5EpV1z;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0BA606CC39
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0BA606CC39
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oj5EpV1z
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c530a7692bcso218318766b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028527; x=1798633327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=Oj5EpV1zrcAv+8Z0nCEyMPnRcwzm8E6s7aYAtFycqTOzef6cOoyiFBS65YoYHVJd3N
         sK5WNOxNyTzpOqigYxmBIsZfBO8wz/aY9fu/JdqGv2DBxtz9V/LUSNx263yv+hG/OhA4
         wfWrEbtfCNyK4YMVKbSRXYCSNqZOuIZepO0tIK79BdWbBC1mNOnjImrB+IT+IX+hnp2u
         3FB87ArMZ/liI8VMne6PUi3mlVZ9Dl6SgiKf2rIgnCKwvPhG5fNuMz+hAMVsZ6b1a8NS
         VMfv8oPDZp7EEKex/ma46aeq8TV/81kMpHoTfMmVrXolKYNxzKD7uNjG0BjzUSo1DSFx
         7ptg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028527; x=1798633327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=ty9qQ+eWoRyqmC5Sdqgb2q/1PWeG7C8emzH0/PK4QQ2HwjlOn6TAKRDIDr3fd2ABut
         GdfmtWKC9o1JsEPEKF+1DdSu35slU+TTcsGcSD+OfuNFFB+JCwpe0JhPSgvgG2/mX4Of
         e2fVxISSfNBlnJcKQGBGGr1K+tqJo8V1JOKqhTiYh0NMZJdwxAb2g8BgIb7n2f+Y4l+W
         88lrTsVU/U7xrBfohofdf2R5X3wazFa3rEGFKjR2pNyPOLaqn580uJTFLrK4CoA/RvPW
         iCa+EpkrRRZIv3ktKDqNJxy0o+UqoiQGp+HZbnrLJGYT+GPi9MlJOZpjMdCOm2BCWr6S
         1J+w==
X-Gm-Message-State: AB4q+uGJgw1bU0YW+VWzliNvEShS2hTfRqkasD2Lf7nakZYjK4he2lco
	BT1394tpCRUYWlLuJfDV937LZ14CK0Xbe0HDF7pgPNc0C3fADc00vXvjXPtGiOvooQ==
X-Gm-Gg: AZFdTZeCWWdfl1GOSbbtkZDZF0gUMRDxGLnAP7xYBTC10K4wC27AZrbMZ+n4RlPGL3R
	8fjrStG2UoY4RXUaFA7+wXLD+DM0G0zAM17w1KPo7RbyQIQDtehlaxXnA7OIvmA8oYQZxf9uYDW
	+UiHfTOAKepNp766ebltUZ/F2ZBet0hoYAIw0DS7V6NDLlONkMOCDRe+wSWdtaDRZQkurIiHlUe
	3dh6o8SXilufhvpd1VmMSMvxaW+tt3CKMtFp7ihe7UQ1HBLeiBM6VQ2VbF9ObrW38psrjJ9hQCq
	oyHVAHXumCcSHrFXfP5og2lBwq6/ejU6Aw+9NtMzZ1wALMwrjffWEmyezNmyYbFtddx67UqhZQ+
	879cii5OgkNyR4MEJm+QHj8+wZHYytNX69MvNcjrOnSN3JK7mSn3L9otyOB02oFpJu6XJfYzoDA
	zMH2j2lPFyfO5dnvpKoIYcJNsCiSHeaV/MUOBnZTGaI5jtEDC90vGaQThERoqjyvvYDP58oHooW
	++PvbNArbQJ7o6wofuexbqg5fAm5RUxhuPA3PHqaUEBe63xjfOsJlrxBvPx2WTeXYPBuQogYDPw
	9kmDBvCP7t/Y0Kk7zDoKjH6r55vgNa2WCLBKmHVqJaNxFcnWkkNN+nIYgftr5TkO49IVFC9kg7f
	eXr/0PuXeMO4B2Irg8cvLuZnVIDYUBxv0aHhxGoEa6iBiB8wXuMWWRcaKb08SZY5wvgYLJEX22K
	GcSFkvevrQlyAw29q9i6YjNbgmoE43CF5XOJd6vmDlG0iY+9/DLDui+3yiMvVrI0aWbWdC3W4bK
	1yscruMbudiOPQDXnbKZwtrYx62/z8Cc8SL+sV/PcP1KGjPcDbZaa3TJIBeQgYbwQMdQo5bth15
	c7kIMflajufp1XicsFydcucqhrcbm/BwDA==
X-Received: by 2002:a17:907:3ea0:b0:c50:e9b4:3c9f with SMTP id a640c23a62f3a-c59ea80138bmr357611166b.14.1798028527080;
        Wed, 23 Dec 2026 04:22:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 10/12] wifi: ath11k: trace the whole PPDU statistics message
Date: Wed, 23 Dec 2026 13:21:50 +0100
Message-ID: <310ca37cfd89bd5757f8c8637ed59b5267eac0bd.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

The ath11k_htt_ppdu_stats event gets the message from its start, but the
length of what follows the 16-byte header. The end of the last TLV is
missing in every trace.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index d3d812408b9cf..e842229cd3e35 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1586,7 +1586,7 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 	}
 
 	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
-		trace_ath11k_htt_ppdu_stats(ar, skb->data, len);
+		trace_ath11k_htt_ppdu_stats(ar, skb->data, skb->len);
 
 	spin_lock_bh(&ar->data_lock);
 	ppdu_info = ath11k_dp_htt_get_ppdu_desc(ar, ppdu_id);
-- 
2.53.0

