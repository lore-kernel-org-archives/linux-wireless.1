Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028531;
	b=Runn8FjVrL6BbpqrW96o/MvVAsBNb4Y8EYJ+jv2qoZ3xTwVc5WGRLIHJ+cgUYav8ZN5K
	 7DLru5fhQ1DKn249clERz5XiH1qsSZZ0eXItEddfe2VSHXDuG3S9aI0gBTJmVNHASnytZ
	 JWOy0KuynMa2fflSiYRFlhcW06VjTFNQ2bHARFRP1/1XjbAE6kK0vwhnYeYeE9aCg1P90
	 tCLmT18OaUgDgcfbU/dDf8DccUff0o3rg4woAjGITd8dHLGjvji+TsO+0hLjXpv5LmbUX
	 SV4dczfhz6Bf94HhSIDvS1rc/rYNsxCiXzNHEdSrNRnqCWMg1Yr299GxoKQrkFiiRWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
	b=uG7f8JqTZ3pRARrAcWNw/YMnw9qIaG63ck+08UbqkhsoHhOVLxOSaQe91Ug24nqIuvbL
	 ZbROPeTxaA4ZcaUT2fW53YqURyhBIeApITOXKHJnnWmlen9jb0JuOWTM4hBwj/aOihzEb
	 Y/ZDkARBQXZ30xpcQSDDaTQH20Ye2RLINUjOrgttvUhhnM8Ke9Q4JzMn3ChJePkzY7nfG
	 qoQIVWzLCWJfwtLXPDdbW8DvKSkRhGrUHEKIi3l+m5/XKLP6WVJDTGEg8OvsW/ytvlxI2
	 J+TlDDzUoS6zq3YLyc3EUR8Wb/7UbTn4gtS6p8Hmwf+Tf5sL68amdlF7RikTX0MQziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M7lGDWVe;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A98606D853
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A98606D853
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M7lGDWVe
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ca0025c1so294353966b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028529; x=1798633329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=M7lGDWVefsFRO8d9y27cDpySM5106jf7b8enggbvQ3jRO0vcpsd3IqpR67UkbWRMsQ
         8N+GumO4mnCCRpEymQ2SNiuKdUsygG7G646QbaucIZWK3wNkvLI3yskwl8imJvpyUetV
         4QLnhiDw/1SMNC8VVZdztCS5jXX7yEWMKuQkWqYd8fJnUOukTeYGIdNvVZ2ovyAJUd6W
         qJ/kJbPaBoIQNxbNXWpzhQ0iZOvbuwletD1V5zUgJ2wzmLDCIUS8ZqNPNOL/Pn65VDoU
         3RpwQ/K2dwCMqEklv0wVHezDx3xpM32GDKlHNhyYtoaTu/6z060txFO1Hama4S1mxoii
         UGlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028529; x=1798633329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=08uPxgxe7bWTj342Y8YAoelwvutRefog5hs9qQfPvMz8F1ivwCquro5rYzN2WYoFRh
         xM204wGMCkzdGImFmuTez7kyryoaAtGp3gZgEn3ZRuOpiXnaTtsMZlw70BoDcZpZ1VVS
         g7x2HBveVrNPpEGwL85Kkpr1yX5NKxluJwE9stDFkRoFsXMvb4l90bqsN/kyBSqiNNas
         p2riNhynwjRZmwDI2kQDiGuu7PX5rVpJGnRQ2dwCfX+ZtT+GKkoHWT3pEbO/vZ8BoPUV
         EAwpNkymKN6+goHPYXtZ4HDfC9UvDUfdUhZ4BP7mUHnXnYPaCmTb05Fz9IO7ipRHltfi
         VKXQ==
X-Gm-Message-State: AB4q+uEvtdVlmo/I+zXRv3xU0CJegVTajQTLSPmW5r22U9pb4IwKyTRT
	JO8D6CPbfVI2Ivw+dyjOsAGP10h/pCNW8eG6YRYUCF/JvNnO/5WGBLaXQuyrnnbIGA==
X-Gm-Gg: AZFdTZfn1hptMYoH0o/Mo9KLXBT624y/j4kz56uLdRx7a0CYey1mvKKbsCmUJu9dT5d
	cPaKGn97rrI7jx92ouuX+n1hof1lpzNnztPbH+CVBncj1Ay02RJxu2JRm/+lyaqhdO4Gb4bI+8a
	Q+SirHXr1jPKY1hqUvGatwgqIT/WOnk239nH8dXaULwD0zTsNv5rXphXp1j4KcKCdizytvOANp8
	Ko0pJxFbI7mc1JJgqN9lWTqBXET3aRkYHHx+e7kGxs5Q2mGGPfpmsa/rCffrxxy4Y+vTJdYRIvG
	4gN3cxnlY8EZOTcYX/oVqsNLJgktWfHWbDm5lmU0BKKEjDF6MPGeXVfNU0J3CVzI4ZFonp36Vld
	yk1RhdPEMxDRjEyGGzMK0apCk1uW9ZY2dFEHJbuVQaMHW6sZp0xwBheCe18e/gxCLaYnZUKOpXH
	uk7bABaKbP+LhGXWryFXE2P71S/V/2ORsI4RQy/n4L/NJ+koZ7VBsuJEZG1kdwvdyhpF7VMEkP1
	t/w7Q5unrpNeZ+MTHZj8Bp8UfFmqFhO79BJEjxmN0nbOtDfacg+NLT7Jg1lcUrblIM57UFYKeeE
	jQxqICwbEQUNaiQg70Xadx/GCS5FWBYHSvVt9gvAd54z1TJNB6NkAYR1k1udSauvj3b7QKwYk+V
	039niac43Lsq8DgIfoNBV4efnC7eE03+/hSZwbXyxdjh2qw0LrFm6UUxb7aET0Rqsowq0/sA2mK
	KkgnmNv1f6c76wgE8G/YnR4RxLvit/GH/ERuEjczN8bFaq5t8HMqAWtrvDmAOm5mbOHLCXtkQ9V
	grA9KgDkKJPQ0XrI+9DMCQHyXJaRBOM+N8NRTH4A3D0pCjizaOAWhWHl/ABdSFIdwzCd2Yasx8I
	m6moy/QvMylzcAv9lRenvyDBXwxzw0ebt7gDhP7eu3TTMnYrhFIYwtU=
X-Received: by 2002:a17:907:2d23:b0:c52:5452:10c9 with SMTP id a640c23a62f3a-c59ea81ac68mr383701466b.31.1798028529330;
        Wed, 23 Dec 2026 04:22:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:08 -0800 (PST)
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
Subject: [PATCH ath-next 12/12] wifi: ath12k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:21:52 +0100
Message-ID: <ea8002447a928bb1f7a5ab9b796b5c0497354976.1798009677.git.julius@bairaktaris.de>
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

The debug message of ath12k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..8dd4d05bb6ee8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -12790,7 +12790,7 @@ ath12k_set_vdev_param_to_all_vifs(struct ath12k *ar, int param, u32 value)
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath12k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0

