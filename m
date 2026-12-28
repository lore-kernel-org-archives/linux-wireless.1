Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463737;
	b=oyYJEHd1RwtWMGA9lImWli1ZHi5CDX9WHtTMhegU/5/9dkcddtUTA4PTTnlvJ39riq3H
	 414JTDAZwrqS+6or9s7X6P1mt75pkt4zZSwGhlqt0v6Ac+3IOarosRrL5SVUKe597Ydeo
	 frqRqOdvyvsiqwOaq2VuharjMy5qDn7UzA41ateU3YjIAsTBsWZgCq00NcFItUQmlc2sG
	 0MPRbzmxCbi5Tw2vui8Lb8l39kR/e5ae/ZCkLCefc+fuHciB9pLtZMBqcBEwG0DAflBfb
	 0kyKqpTrRvWOkigXPJajAWHxIQ7M3Q37lgcP/7ZIimhkdzWML6J/snMk9zeIM2rUbMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
	b=FHgRZgiNSKKpgxJCIFRCkHJrc6pLrAzK0wuDfY7CucdwvHbNorxIqydxet6A/1z08ynS
	 a33n5YYQ4qERGhNuftqKvhLfKLUwUv9/DgabfSB/3VmmrUZI0wp+5TvAnTvsiS9w+kdFj
	 /eiUztiFRY4w9wyOHp+7EkcJKiJ4rBAZWZFMXFdGk5pwjHxFZ9xRsmL7/Ny7pRNngHxTs
	 Z2+1LsvZNWMElyTHem2e3tDSQ7mlDgRqVWr2/agwW1PegwYg67J48+7I9dkPtjQcuGe4R
	 fYkIfsDODO5BK0jbxc8uGpKqSJrBR184OZpTNO09d2f58kyQKm2DognSi5N1QrmtyFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GgQ7TkxC;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C6B606A685
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C6B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GgQ7TkxC
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so161842666b.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463736; x=1799068536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
        b=GgQ7TkxCP1PuyFSRre4V/np+5fVQPzbhdzLOA3vWM6GyzV2wt0Yc14gxE9byZ4xU8P
         9vjr01AMVR8vepA2nddeaHPiQuNmtgF/6U06iL4qq+0hiJe2c7WWjUSIAUlEwrHmSlym
         n7TX2t5iVFYTK3zrCvRA+AUYzCuCPve7iT5sDCVokEtuePYgn+Mva9JCYA9bsuqfqgE0
         VS/YmOIvYLDgVSqxSV6fFvfJzOsRt2tmJcoHu3nmGPB2dfvhZ2khz20L0QhhOojHCD2p
         FV9zOwVHeu3yoa+vTMbnmvCIA8NEHAtf2JHFvROZiMjnQWHkcXkhXR33cv4A2uP0T2nH
         Oaaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463736; x=1799068536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
        b=YBx3LXtcFbe6J3MY4jxvKbV9y1U6tF7/CyuN+zWbKbhrZ1lFHM+cq07szED2PWvRK3
         mVE/uQlf2etewEj3AUVnCZsHHylAct1ii6UMEGZ22DGjGOHTronLPngrBHiJBq8T/xWl
         7Noew5SbYgVrViyT2m0Q0kn5sRyZ8d27azbZYHoxHmH/px4YWH/L/p+ZdyIBEW8reI2O
         R0YXepvLtDx1x1mTeL+QeSBMoYrURjw2CMamfFR8+y4sVdcB/FUJlcfvt9nXyErS8u+Y
         uqK/iR55opLevUldlUcjtc+ChimaM6ZKP/fw/c7xEMfMo3T3p06mKFBnbDrQfjXa0tyG
         J/HA==
X-Gm-Message-State: AB4q+uFleN5omDAb6sYELRzRsAbATe4Bl/HzMN4/llbpVPaskFiyW4cE
	e956+FJlwpfaRSUCjUPed3gS6TueL5//iSfFGDSEiEgOeSJPxFwY8cUrikMvIv488g==
X-Gm-Gg: AZFdTZelmIoZq2/XohUZoErt1GOh49fPTfcgR4agpKpBWdty7QEWhX5LvUitDbVFWUL
	NZWdISTpBMkd1jPk6SDJ/XzXRKsHaVjkPTja6oXrjn863HSRi8AfwatDGNmNjpgiIg6dtKK6/9i
	fFLpQSg7U3L3L/cSOYdtuMJrQhpE48NpWnBSjupz9YVdQpyvc9IHNW6MjtaPpn/IpkPkkoiZ7yp
	7YRc71cLZrg11P+LNsj2bqtSvdDCQutV7XpPgEdRqwMF8cKnwqQncyJetI8TMD+JSWA82ATJ8o3
	ijdcTOEdjuFJykPFfmV27+t7pnUAAztYvOodHVjT4+ka/+9Lnx9KxQzUGLCLHKof0Ne6PovvoT+
	FSebnS16h9hOuLeKt9TbXOT2i8DjnBczT864ComiRlJB15+PG/kqzuggESgjEmun3MAIE69PxcE
	YOfbOe0DuiBOPgNw2a4LmHJhMrlJ7wLALH8Ojh8FSfK8iFimozSnFked7nZPeJKW69Iq8AeNuQM
	xIb0mg/RZ/y1Hoc9JemSdQlCjOnFwnFMzrK8uIivDcE7qOdrLzopFJFnG8yv8vUUdTrOVrXpgZ9
	I6h+ADHz1Q87B5CNqixLYd6duSzZUvJyuRB3Cj+KFcOPt+Ddnoa+dt1twq59F4Ur1fblrCNEIea
	ir8bIPd5FPHyW7oZ0fZEfXPmNta/SnqtiylG3wPNQmZusjTPsL7BZnQ3mN2mEOYMC+FFA8X6xu8
	p+UK+YBOeDR2uzS+QklLQASStcSuOMZQJG4ZW9ZaKZSA0lniTIdsD9Wo3/wHWUGwpp8KeZFc5aI
	S+gUP10GblPWTgZg9A1B2tMfBOTOS2SX4d97jD9TLsxU7FTh5T6g04ePtZ/MSC+cjCr0zFV3tuP
	XSE2MIy3NJ95c25zPVvU+C84uj3hTs0ozH9Sp1aCNIK7ifpeN9wfS8g7H8h0V6o=
X-Received: by 2002:a17:907:9413:b0:c59:90ca:8a65 with SMTP id a640c23a62f3a-c59ea801c58mr1005529266b.12.1798463735919;
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 02/12] wifi: ath12k: keep the TX power over a restart
Date: Mon, 28 Dec 2026 14:15:22 +0100
Message-ID: <d2bdf363eb451508f58a431a698801bea49d4cd9.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

The driver sends the TX power of the radio only when it differs from
the value it sent last. After a firmware restart the firmware is back
at its maximum, but the driver still has the old value and skips the
command when mac80211 adds the interfaces again. The radio then
transmits at the maximum the channel allows, whatever user space has
set.

Forget the value whenever the radio starts.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..1186379ee09a8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1041,8 +1041,6 @@ static void ath12k_pdev_caps_update(struct ath12k *ar)
 	 */
 	ar->min_tx_power = 0;
 
-	ar->txpower_limit_2g = ar->max_tx_power;
-	ar->txpower_limit_5g = ar->max_tx_power;
 	ar->txpower_scale = WMI_HOST_TP_SCALE_MAX;
 }
 
@@ -10026,6 +10024,8 @@ static int ath12k_mac_start(struct ath12k *ar)
 		goto err;
 	}
 
+	ar->txpower_limit_2g = 0;
+	ar->txpower_limit_5g = 0;
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
 	ar->num_peers = 0;
-- 
2.53.0

