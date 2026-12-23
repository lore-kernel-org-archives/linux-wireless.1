Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028839;
	b=q+EsA+kJxIjt/ObxE7lcpuOxewD69++ftg27GQv1Y4iMnO9PpbPeCCyGY1qPJimq5fcp
	 2KYYk9QkGfsiHtE8oHTquwuCVP+Lis9dw4US/5xPV3XYFXIyMc2xAwXCjynmtVL/iQBOX
	 WQ8IuyXBbrJfBanR7Oj7AeHa1OPAgUfSA3/IpvS6gVvYw+SCo+Mh4g/cO+u9RGOhpaOoJ
	 XbHfWR4fvVW1qJwkhlIRchfn+tRNWaiE6/VhoB+bdhsypTjpAH/6HAqfkXpnHZJQzmU0Y
	 4ULRFmR4tQINx/kke6awPCj70fToTmqfcdpqgoNwQRd9L2u2KXKrTDHe1oY1Edy/jSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
	b=yHLfLQTEWT6SPXlit/z086+CuozTSbCTi5kH387BGjmWyAO81nXeIsqNi7vv3w3POMUh
	 +AqIl8wJYc1iRRmhT4GHwFmFFB84xNBII5EpL7eLnBuW/DtNx30Us5qOPINogWF9iJflP
	 F0D+wipibgyMY3VM2tJgIv03YI1NYeV/PshSmKtAS9Rtd918SwMXu36qdhGwse7QB/+cF
	 gRjElrevtGUQbYhc715KZrWzAE4voR5N7Ijo8NE8/2HZ0U7h7UxC+1Etkh/daYiMqIZ60
	 jIPT5Jh+Xkls5bGrs7+KgXuAYZ9bM6RyfuxiSLcf0m+ueQv2wHYZpRzAZqk31M2mE+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EddGvOD8;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8969606A6BC
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8969606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EddGvOD8
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so277256366b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028837; x=1798633637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=EddGvOD8svMAMRYW0nLoicXkBhgT7rdSGlDacxwvCfkaDqtre/i6Mq7RtsV5v7oIeT
         GIpK4FQMczxeOAaB90E7TqkYLKtUH82MGVrMlpz+5IzGLj9UhovMDFbfoqTX7cBc0XUy
         Psv+IqOj7/pITzkO5Uu9masb8DUfTfZXz6XNxt4bYYgOv01hdINyuc/OCJMFBL16FltQ
         sH8Z9wu38L4UfbTCyZ0rKZnQZxkuHD1Imys3w3Bd4pHa8nycij/PVfO3wIidQwN0+pEl
         UKWrMJ+PjeIbexftqHTD32aqRjzbv2btNQtmZ65EQz/Tlt8jVQEgmmsxPIGsdXBBYhmB
         zLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028837; x=1798633637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=mb9Nu8FxEXHlUqvttyHuQdWLuuJXdL2gUm3Bbj2s2hHfQsZWFHm9HIDJTHu/mPW9ez
         SjJRyKyH4JpoEfkNw8lLXyLyYvAeHkzBLOviz6gIapsMh1ojheZ9rEOvPqdLwbgkR4Gz
         AsmUsYFEUwEAkoIjVAK6C9MvsgSGSph+MXWqKhoMab1rXg/finVqb1Ip+ZBqUsOUFZo+
         +xv60UdEr+QbcGUHcH+o/Z0zyHyW00h+dTLlD3k0Z20BgkGTWVuaDefeSgnshHzdINB+
         ecPI7AUg6cJWAfHIo+Cem97wc05HimEAxpVCBZFZsxTbOg1l+NNk2CcMz33fZlb3nDWR
         MD3g==
X-Gm-Message-State: AB4q+uH+0wqg34LTRji8jGOooCyaSM7gdnMcW/495djOHrnUs+mhGlmt
	od1DeS9YQ9Ug9uibvJUkU7Y+0DEcyPTZKcWbxG74qUrCsGEeHkgxhha/sxDqAQwSSw==
X-Gm-Gg: AZFdTZecDL7CNi7CIzUKpwy7bE/WzUhw8DXW+Rp/UtCmgPFRn4pUCB7CsZ32XrgPthN
	2o5rO4yt6Uz6FNxQ6YGUa8iomu3RGcZw0GF++oc4M+9jPdH3h2P7ODWkk9nydM1fgunAIFabgps
	IIkDu7TW+uuj62bsY9WHkuUZLUPf2cgbSg4QNTraQti4ZWuu6pWg9s/NTkh+zuorF+KqgvTrkbK
	ppNdun9PsG8Tx1+SR0aEOESI4yFl2GxrKzB7KnU/jHGUtK/LE6eg3CXfOa8v7u2bpOpHUTx5wL/
	HvaxHQNGZ4txUeh9EsdTVw+bSFoWfhH58Hh9pCH/vjKMMYucvEVVnHNx1YPBJ6AykgvNl7KZ71x
	GvyODdMRdB6q6ZcmYNb10w4mPJCfnl7ku1RRP35xwt5S+EvCMyGUdZ1gAYyo/D1ETFSWAoIO3Z7
	5nU/holoRXz5tNSDTTn42DIDnaqMxwOSMQDnzABRSbDlknulpGbayp5CYYmxtEqRlfgMtF3QFK/
	lndawh0MoMymfaaaOaIpmb1xPj1oOhs11cgg8+mz31MTdK6TnslFYXuoAQBIfE0FTvaALAZ4Fhi
	Mhxn8LO11ah/g/yhim8rBwB3GlRgG76J6eKXJ9GuVsY55G4dFzOmsPlEzVnMkgXnbm2PSZhNupi
	50/5nRqcUPLsZ3bgq2gZg9goCUU7d5UsHz7qzc04hq0cgqg4Aty/ccG7ZlofuBcKdSzuX1AnYPV
	/Md4atM0LzdrVK2/f/tPQEhGqOFRvO8REE4Xs0JEA5JF2kYOvs5wj/VY2SWoUwzJ+TqRBe9TUPW
	bcibFyz1kj5RqfFHAG+JqQFPZ7fRn+mJsgL9SbQ48F2etKFArSrq/g0c9HaPYilJjpELT3EE3NC
	6/leldjwaoMZNi0yzy2lwVPRLizKyWm3aHk=
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr342852866b.42.1798028837245;
        Wed, 23 Dec 2026 04:27:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:16 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 11/12] wifi: ath11k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:27:01 +0100
Message-ID: <a57a2abcde38f7c39aedaf03ea598813a98e12a5.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

