Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028530;
	b=TzBrC1NOamTILvOHgRcaJtmxH8uSpJARIBZlXYcRt2eLcfTKsGOVDogbj8Ei2GUIDPPA
	 BqiCLztezdz294wPTNvRBqBKoODPBzC+FU1rQjROsY+d2Y0EyfVY+m7vQeEkU6xjHU6dc
	 LI8sdvWnj184IcxxtJfwSpUpxI/9Y75VFlW3afnQqiHAYKz6YGQdAv/iSjxTXSyVSGVGN
	 ea74ta4Xop7IX7g51MXRQzlJl1z8T2ODhPzPM6sTcFr9HtWBvbGIY/cGZg2RMsSmgxc+3
	 soy+WVRHDYyQfm3rnQKcQcG8x082oLm36pXQqgmz79fOHKBHJpsYj90sDNa2FDepLRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
	b=KOIGA5kGSraKm/TKCTl6FrYOZk1GpqM3Gt3iCDfSIz0vQDw0WtH/NQfOXkUOJgV6IUJk
	 VdWJ7vG4c8pOx50Wt0iiTrKVge859VgQk18b0ieaXAzv2lSlwhqkKbD1WHCRZ9+HBhYfA
	 YVwauGopiO/6NWBrpWTk9sQ9pxY4LLbzN91df5qCVMr/XuXI5daJB2xyARVcjkaVA1tkD
	 clKLei8pgDUQgdsA/hrusyYwkBJXM5CNH4K49gIxDuUakrxxgAO8w6TwHaKt8uRvuxOCG
	 N3s3ZBgVXx5hhZ9UdUcVlZa0Ml5aiAnLQ2akeZ5q2kR3tni6Pi5rbw+MvTYr4Ycysfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=byINOh8I;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DC860A6F6E
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DC860A6F6E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=byINOh8I
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566eb60272so296224766b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028528; x=1798633328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=byINOh8Io7Q5TWq3tQRrI2eAWbMUOmdiOPuSx1bjbR4I8nBLXk2PoTKMm8ohc66DTo
         KnZSDOw1GoS0AzARnc4uXHM9MXuwx8q1SR43hRK/eON1CTsFcNlIY81hYYWLLMA/m0uo
         fG6dwX8K+sfcULSpoM5IpcKuIWlQqATiuQNE9GLFcGCoVkfzUvtSLaS4hLVGmHc995vz
         SSv9PNsHRH1KWT8TJrn0Yo7TZ1GHww2fywjBcgdolkUhUHOOTJhteK/KdsLbGtUh5WRT
         jelNqYUqZsujzwBCGaA4DVEORC1m/JolFwojR64H+6049EsUn3G4pELGqZ228FClsDXX
         9Obg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028528; x=1798633328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=JfxjBQwFVmlStKx9e+RD8MFSAm4/sjPII9O6YbkGuZ/ryBbSv5JRikPdQqsBNjAyeU
         dsIRukiS9B+xqJyBW4KKRh5YGj+cQFrlkZnPDlxFCcYuhOs8zIMjc20PQC6bGG9vcJwd
         QrPst+zkt0frTq8F+YX8CL3hOgXTPy0t92zxC1x4AyKfE2rj4KSSNSbU2aY0ox4u02Dp
         VJdTATysZ1bWTGqMiACUZyhEhmLqfKJvYbCPcTCeslAKuuaBoOnZBTgSfVRW/o2uRml6
         TBemhxHetRYL8p9/WnZ7zd6X2GvLDvtQvQ4ksqlDBDSFFTSg0jOlqT3mJLbpg7m6Cwen
         OYDg==
X-Gm-Message-State: AB4q+uG/VnPpDEPfEUt1JxIYuoUE6BGvoB0hlfLlL3wWnIwPOkHpNfp0
	SJRKexeWyr67gQEA/Ef5wnyJDPSyj3vkmAupf9M8sFcTb7lexE5pBm9Q5dzjIYK4Mw==
X-Gm-Gg: AZFdTZeZn4avlGe614Wo3vvjF/XldEvWt1zWsSDgUySxNWh5cAhSegXlCy4vK9gifVw
	Wz1YxA5yJuGv14VdbpVLYCj9AGdzFmG4a5NTIwIQq96d4twTOHR8ffI4xtKsyA5qoZ6H3qjSvam
	WyniRlzFIqsMXW6mMP2z8sAHAFcmt80z6JF9j9g71jCh03Z48w1REttA9mVktvLwB7hHORZsWQi
	jlXEsDgC7Ju+hvTZlREPNMiM8KpX+NIBM5LOHVpr1YAlMOFHR4kitRRVN0lqjPBRIs9WUf996gk
	uR+de7incSpCNdGsLt0atontKRLU1IWXrCGQYIY3lVwKpDJql1ckdkhvwVmw5ZXZuXjJhdY73gk
	d5AE3UqU1lGYdTTSTthJXVCf1nahOnNUTWjEP0+KSz6MQv/sqsdd7kUukgsuejNIce3RDC+G8oR
	4zg6Rdj08hQn5gRxiGRSJbPdE9t1wHtz+31qmR57F3qa3JDWU95Hl8o0+ezu2S0s6TCvYR6QvIB
	L1nmIRJ85UR3ZLHAPFeEmqPDxQo4TE3KYv88tRXzfzFwuLzfUOprNn0riCbSQ8aT5RZtUt6uAwN
	KIbDQTXV+BHVM4FdtTEc9JSY3IM108YP9ooLztq5qKyKBDFgnIdoghGSEFvXqUSw5STCoo4G7Eg
	CJzvTJWvl+vr6xjH4IJ/7XWZLr/IqEq4OqcsXz6WqRv5hcspecClBFWL0TtOLu/lSRVk2WKjblB
	kQ3aTjXXw1nupQHYLR4dcFV+XuKGwVU+j0H1WWPgY/sEng0ZrWSDIGmwdZItFOmRqvi8ecI3BEh
	WlPp2Q1dH8G/oqjdhqDrp+BmAAeWczi8Xpa8yvGvmeyI3U7rZWPKtstrAAv8AGNHPP4lrYRLfX9
	c4YutECpWG71imV97QjKhZWzVfRkCJwWgw==
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr441559266b.45.1798028528161;
        Wed, 23 Dec 2026 04:22:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:07 -0800 (PST)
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
Subject: [PATCH ath-next 11/12] wifi: ath11k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:21:51 +0100
Message-ID: <a57a2abcde38f7c39aedaf03ea598813a98e12a5.1798009677.git.julius@bairaktaris.de>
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

The debug message of ath11k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e89b915a06d7f 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8584,7 +8584,7 @@ ath11k_set_vdev_param_to_all_vifs(struct ath11k *ar, int param, u32 value)
 	mutex_lock(&ar->conf_mutex);
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0

