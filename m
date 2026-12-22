Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976528;
	b=gD0Ir6mRFLZGnu8gLFjeeEI50za4zE9S7WXzlJtjmhT04UvosItrqMZ4vAB/tsrYee41
	 E1AdIr5FMOkDIHWKFYmzBUDdQ4vw8YTyQlnvs2Ej2s6w1N/1KlWgJ4L8n0032ARbgLYdH
	 bqCx7jVD0UlvZdI4k1TJbAytN0zxPBFMg+nphOfKaLGacbqXRK5lnyjRC0Nu//oGmtSo5
	 vQCHJagTRjZ+olpH2GvOIpgUNS6WLMkmwnvBQ8xlXdqhmi6Xr1uO+f6ugHoCRwbC0Sz4d
	 FLgUyClbLwoYIfYiGk8KrMjxtUtidBLsbnqzJdUuZco2abdr+00D0JICQeJ9hFk3N/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=;
	b=LgsDL9/Vw8i8h4q2niWaoKuh/73B7Hdc0n/Qpd3fng1Rp4+JefEwlirLTWXlad01jMBo
	 8khd+sH4CnQsn/CBWY46nVqBZ9XsbETTQPk1bUKCmgwVYFMjRhfGe0+gCylmHbZ3M9sbE
	 k8+dwR1gDRbnWvmdPgbVF1KALBQo8Kn4IM26FjX1VqPfPX2w7Krzbn82qFT4oBSoeK3qJ
	 eUP9Sl+A3Do5gzbr8zmjk/EX+IKM7riAxMNYd6v1arbEjV31bC4Vz8yrQ9DxDV1gACiuj
	 DGsgo1Bkbu0Y0ej9ZLIromkizUYAuCrJLuThQ9KZEf4rmO9n4LFfXOKWoSaPg4IeScQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZIf2DaRF;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CC8606A6B2
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CC8606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZIf2DaRF
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d3aed79e43so1147003a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976527; x=1798581327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=;
        b=ZIf2DaRFVRFxTl/fQG7XZ6CPBVF1BnZdttXtdTqTW+yTh3uIHsfnC+oZRPHtyCP++7
         SeL+pbuXgkZVpe/qB2Axq06WtBEa2mkqCEDEEko8No7vIJz2EhFp7QLsODkesNL+f8MO
         iKNIu4KX/h4sTtoN6Zb/RaJcI8OBzfJRkE1oGcjsk4U/kcbbZUTNuphP6ARc5xSlzMGB
         Y3mGZYgu41lpg3oBvhZpCZ7CderNQH4NbKE8mI9X++mAEjbjHouhapY+k8sCwkRTXXFA
         GNaSei4yLmCrn7mDGMcW175b/SBl+d6gnHKBr8wmiMRNzidjLcBnHnMrlmHdZe1qsTyU
         SlwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976527; x=1798581327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=;
        b=NUQ6s0GRcwLe+1UsXmLZpmUcwqVeFYHD03C49oSG0Jv1K/fUKBaPNcxTr2QwOE6N8Z
         i+hBtIp0OSMs60IFBvGwUswMriYedwjAdz2rj4PHfonqc+Cfhv0mzjAu97eXASeYPXAg
         5J4OOCoxXDPCeLaVKKLwjshHG15NmY/Cqxt2NsocX2aW0Q/ucvxfFsTpGstTE8NTTOzT
         RaGL/bP1VpHLWtnNtwc4mKMIKUJcZeoLg1/6lFeNpRtu9DH1sQ4OYsXb7W/+77M9h4LX
         lm+eMKcEM7UCY82vdglwcq34/NNstVxBahp102iI8eyXDk2wAaHXObwKgQiluSO32/V2
         49mQ==
X-Forwarded-Encrypted: i=1; AL+hErFmEJ32/z4RMICHheqYjJOPbBSOO0bgsamdY3O0AVkzoj0tYwELO9E+kBGGEvC6hSbN/ZX0CXiBpxFe+LpjJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFizoxgj0pTD6L2eEG1ij/O+nbZ114rsllrg0TjFXlhscbBQj/J
	okVcQmgIjFS6UkM2AviYjWtWe2DhmGW28bAmPLCTXZZZRAMAymP3pIXPVZFDfqcF6w==
X-Gm-Gg: AZFdTZcF2APfUOtt6IB/UNCkkoo2TCqDiBbJxUzW4yzYdgWiBUf8jM2mVM9b1bUBGCE
	uCgUz+LHeDfzNHhzr7NcoOb5UpqO8EoPwsAoNyjsIa6x9GCqMNx3NKWmEUeli4V2PX3UuFWjHY4
	1ER55cjlHrxGFLXA9Gv3CtIF3PoRpXgngRuec1ZhHTvCgi9To84ygsktWF2663oX3CHBrBvGV77
	C6xP2E02cxnaq9noI/Kjgl0Xni4VzyWmVkar1AE7/hvl2wagkhYZy3ehLQ59bu83ohnxkNvvF8d
	BUorJLtZ0s4GgUga6UZCR+/3kiRuPZwlcmaY5URyH3JqjG9DHHCdQbb2fZ+Nfek6KTp1LzvhyyA
	Tftjp4FmTuKcSg6dj0XOPATVOke1RcgqyYWXMzd1/gpPmQfDaBBkLBD5LKUQP1sL9A7S3vEdXMi
	N1Di/I1R73cD/PfDQjXrOBJIAcCxCiBQuC2iz0ha/OslRoShZaBojw9xrhw8O6YTRGId4hrvoMK
	sGr3349ZxBzJj9o6u3M6OSN4HPmo7h3NdfRQ4CxKpqmNwuUK2euknGm5Ab4UA6u+62oo07YVOBh
	Ncef0s4+IzFQvoVaBCiXY/Ofj68edmfbtvUcNw253AZhjwWmy0t9t5H9a/Wz03iPDuaXa+FXsHU
	2ravy6Z0SopaGJoTLR6t5iM6mPzbkzXj1I4xcyKCXuo0wN+Zp3EAm+UmX196/AZkQ9dsS6CrOwI
	ave+aZpPCKz5emZLPCdOv/HTWgSL7tNDwE/N+JsysBkGHreaSsOUKHgF52sYGvW24vbt7h8bGNV
	dy0WSyp0vF7toNcbZMpyADHSFInf2DfKFSNoMKiJrFqHwjcTojso/rwKki8N1NTv5faUoOKG7gO
	YJ3Sfz0lfLiwh9Q1wXdbC0vVh2M4NH0=
X-Received: by 2002:a05:6402:548b:b0:6d1:920:8144 with SMTP id 4fb4d7f45d1cf-6d2ffda2e79mr1905029a12.30.1797976526968;
        Tue, 22 Dec 2026 13:55:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 14/15] wifi: ath11k: send the throttle state when a radio starts
Date: Tue, 22 Dec 2026 22:54:56 +0100
Message-ID: <20261222215457.2646267-15-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

ath11k_thermal_set_cur_throttle_state() stores the throttle state the
cooling device asks for, but ath11k_thermal_set_throttling() sends it
to the firmware only while the radio is in ATH11K_STATE_ON and returns
0 otherwise, so a state set while the radio is off is stored and never
sent. After a firmware crash the restarted firmware starts without the
thermal mitigation parameters, and nothing sends the stored state again
either. In both cases get_cur_state() reports a throttle the firmware
does not apply, and the thermal framework sees no reason to set it
again.

Send the stored state from ath11k_mac_op_start(), which runs when the
radio comes up and again when mac80211 restarts the hardware after a
firmware crash, as ath10k_start() does. A state of 0 is sent too, so
that a throttle cleared while the radio was off is cleared in the
firmware. Let ath11k_thermal_set_throttling() send in
ATH11K_STATE_RESTARTED too, the state ath11k_mac_op_start() sets on
that restart.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 2a63bbca06b2 ("ath11k: add thermal cooling device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c     | 5 +++++
 drivers/net/wireless/ath/ath11k/thermal.c | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..8b448f1a50ebb 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6744,6 +6744,11 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		}
 	}
 
+	/* A firmware that was restarted, or a throttle state set while the
+	 * radio was off, does not have the current throttle state yet.
+	 */
+	ath11k_thermal_set_throttling(ar, ar->thermal.throttle_state);
+
 	mutex_unlock(&ar->conf_mutex);
 
 	rcu_assign_pointer(ab->pdevs_active[ar->pdev_idx],
diff --git a/drivers/net/wireless/ath/ath11k/thermal.c b/drivers/net/wireless/ath/ath11k/thermal.c
index 67246b5ca5bf1..15ecc037a0657 100644
--- a/drivers/net/wireless/ath/ath11k/thermal.c
+++ b/drivers/net/wireless/ath/ath11k/thermal.c
@@ -132,7 +132,9 @@ int ath11k_thermal_set_throttling(struct ath11k *ar, u32 throttle_state)
 
 	lockdep_assert_held(&ar->conf_mutex);
 
-	if (ar->state != ATH11K_STATE_ON)
+	/* ath11k_mac_op_start() sends the state when the radio starts */
+	if (ar->state != ATH11K_STATE_ON &&
+	    ar->state != ATH11K_STATE_RESTARTED)
 		return 0;
 
 	memset(&param, 0, sizeof(param));
-- 
2.53.0

