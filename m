Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028840;
	b=aNprWztSsGcm/T1aeHCZKPMt+i4aD2Gd/g+2mLz+paIbw9cFn+gJyboUk4BnlybhI/MI
	 21G4tS617Irj1M1/HNBRMmzaYbjLXQ+zkR6DxAochhFidJhvj6Abii/XxWemXLacDAjKk
	 0R/V8uhOkp7PFBXK31eOyxzBgos2hsQkh9pTBPPrTB9t/LYXpO/n60SP6hkYdmk7lzUEc
	 lbfDSJ17eSbFghW6clD3ChZy4bfvqSOOSIILZRCPDF6tEgt0Ahs+apiZ6WQMoGj9OedC1
	 LbrNOQ9M3/A3wfvad8PaePXEb2ZHRI5taEVK4+pl5OaJEvJ6kFFbQYcgaOB3SRApAzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
	b=QPaFewZx4nzYpdC9PXa3ffb1kzDMjjaiecAJtaQILMShmekT5UwlaXgisLqLiqcsiKfD
	 Mo1qDFOkIGKpEA8PUBlergcOApk89M6A1U+JK7yqQJcC+nVDCDxQkoejFw1CezNScX054
	 mqg+u7Oo01PBYb+sro7y1hNcEPOeTB6FeWBHwM9Ys2do+oQPeXdcYZnEFXYXjLzfdiX0S
	 DjBYLJjGF4P326uioRqWU3oOGFjZO0bePvA1b1SrEkuRcWMTa6/Ukx1Yk4peqTSY5LNYP
	 6XpfQWXHaZdpTQmF/QEvLCseLxstNL2MTPazjoQc7Jj6+4fVyx9ZGgGfkZ28O2OGEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=p1NXppsa;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D707C60A3823
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D707C60A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=p1NXppsa
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50aaad19fbso216650866b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028838; x=1798633638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=p1NXppsalcBisFFsoRi/6zKCXF5/BKR3yXz3Pg1MnrTrk9vaPCjm3P51IclTKkcTw+
         3V0bXhfwh1SvBbIbkIyewS3K4Hdx76OxrtlJBaL+u747y+CQwPAJ19W5J+pn2E0aS9Rp
         GXq+EG/pnE6P4+nXkTsvoczDYwUIxi5mWrnBdLaQbBXCm1WekPRvW73U2y9bv7wZhrMy
         Q2SNhXY0KvcWmbvnJxB5Hb40F+Ckd7Ijzk00I8STBWJyN8NSb4YZSa1g60ccKd8RSRKY
         1DgcnYO8wWVGJdQuIq1/9r4EeVsltbvlaIyeRFwJQWx2qUI9JFtJdEgvWIQIgZah3QDS
         vLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028838; x=1798633638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=KinQiM9h0iS+bXEJuz8WkC/9iMHTpLUMjYXBaX6GkZbnJWhsk4Xv5q+ABJumNTp3J2
         hF2XcsUlixJ0cMg6fHCNbahk442NR2EYfikWBY9UYJ9caWNN8SbUEQEXxsxmKqlLWSZK
         UxVC5TTgrnlx4kR73ewWwae6ZAoQBZYraoMefl25QKFt3cGRAAMF5gb7bvib5c1rYQs9
         60P+CnBKlPmMUIm/VQWXcrQ+TAnPQc6bbcHxy3K+OWxXMficetQahT8Zzim1cWsRqtmI
         KuIpJewh4BhwgyXpVmNP7/EtR1pjC6ZmTGWr47wxgfwFUU8IdYCoB1Qt2+zcwlIsSsu0
         uuxw==
X-Gm-Message-State: AB4q+uFLd5ewBXxhSqxc/o6g63HOSZ+b1GzYn+gtP4iksYF+I8Gj3t8I
	JsgZqM1LKlKXtatkMsWcLQzyA8rbNHHoipvBZc+4QVT7jZcVVsh1yXRQ2MzkiZYayg==
X-Gm-Gg: AZFdTZeDRNwERw0E4FlIF14jclZqdy7NODhbNzazt7DzDUYWoHwqVKttf0Gs6LKIaGB
	0PUoSrV7JzL/ONOxyaCXTfa/5K2CCZjylUuYccR1cLzAqYEogURgikA+l4dZc1JOvZwrg7t9bPx
	bI8y+dCNeO+BBF+4QE45SpX/txN3gDUxFezj5aNzoqzsKW3vEY5ClLfdYSga4EeXt4w8NZVC9/X
	eFHJjzPIkdiRpy5vYEd8otgu3is185MUl76FUCScQ428AqXOsEq0PyF/1as7lFP2J/fPo5j9yZD
	aOkCwIes7wjqykLWkEEsRt3BRdb1696cMUyRGDo9sdbJrLPQlQ4BObi7QKNYsy7NZdrc0NjVPu5
	tMMvp1J8dmHJgqR9HGLsHCaqbb9MWiVYu3gcoGlx/aA5V4e+nG7CHBx7Vm6epWnqMm8p7RE+blv
	XjxvQRgHOCVs1ed/hHWDkurs+Ansv51FtUz87tNAWtN4dK42VX/v67MjA9cp+n0dQbr078aPjMF
	caTlijU9nyR42HHxNCsHtXPN10yfc1Oog84XfsI0thqdC9bbYD/aUGZwFr3Oef9ussLBjVJKRTW
	SC2giBbazS3zCLp7iJN2+bZy75Hzz++K2TsX2mDTHBpALFRogWYqnhgbAQdamZIUv8Lp53qRmvH
	4+TV3lYe5AjkuzL+zTCAs5qPzUYiTjf8UTGVzQs14Mbk0WjUm5mkJb/xAojDYjsu6K+uqPYd76O
	XPsvtdK68X0gvPpJLk2vHiAy6YLWg0A13sw3+g4/YowA3eodlzpLXxSYiLJ1ThvuYYdpDu2JvGA
	IyVgs/TsXm84HdMloViRhtxmgv7Q6eOLVJuYqtG1BhkIVwN4+zKohB4ZULogV3LoY/IH9vA0RiH
	nfoDl+PYLmoKShegqNzHYPTPUIVEUUGYIA==
X-Received: by 2002:a17:907:180a:b0:c59:97b3:e37 with SMTP id a640c23a62f3a-c59ea81658bmr375589566b.23.1798028838326;
        Wed, 23 Dec 2026 04:27:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:17 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 12/12] wifi: ath12k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:27:02 +0100
Message-ID: <ea8002447a928bb1f7a5ab9b796b5c0497354976.1798028779.git.julius@bairaktaris.de>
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

