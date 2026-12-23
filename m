Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028487;
	b=oTWKcolnyBcTolc5+N4By/3LnMEmQBxbnqev404tUxsGTB7APhB/m9XvoiaxplFaBo4z
	 h9G3VA1kLjO42BWx7K2uLNHxvjUR0sWIw7x6GFzdUZsc6FrPNumj2qa9oo2pnTH4yT90h
	 hky2HF3VTcqz5TrPebO22NR3LU9ofu/d25TN0tBMT2JtUrRon7VQmjTzlbTMEi+aAH0nb
	 yfs02y6hc9eHktOWGFT9zNwqPz/+aze+sSTpkjzB02KO3y5R0G2VIMa2WA2e0wRvAxceE
	 YwCBGvH77d5jqQYhTZyjaHLqrDlbvXXl460P5OG7aVLt7w/VcXKwjvDNRzDD+Mw75yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
	b=GWLfjY1RIJIM2WtIW7kVxyv3bbQwKkvFjQFThTf1pU69W/gUsjVa5PYMv0ZUYHikOM8J
	 zoqE6L5lAtMv/EiXY2Da7QR3LYFIPvspmQHqAeTObLGYWbSsihUmqogqFjF4FEdeLKhSl
	 mX57ULXU2dS9AmXBmIaJV/dAaerrMAHi+WR6YD4R72Qra0/LYqo/S5CuxE9iRfU5zRqLU
	 Rr5eOdCDTWVtMKN0zDUKmmCxIffugfIb9TA0lKjWXYO38kmf1fxWR6GtZ44IcZq+Zdw/9
	 7LDY43cORSaiBTgYGWHD9yUI6IkxZ0tDHvULO+qbEW5NrnFioRF8yAVLCRW4Pwgcu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DaH4y9gW;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88F760A260A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88F760A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DaH4y9gW
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so255693366b.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028485; x=1798633285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=DaH4y9gWw4HcByDWgnbbrPeTjh+d1/mFO8WUfau5IT32cudVdknZVcqYXrtcTAtHoo
         ZuVS8aEyZcY1ep85CMXBenWZv7iwF+wZqt4vV7g3B1W/p/GmCXmvwmrzxDtCV+X2n5Qy
         Unv+HWNQsZtJB2BSj5pmesYjbVJy+9YD7YADB9QnkKl1rbbhRigMOIkbFWNLMM24vkLd
         /tQbSGyN4wS4mpURE7GNON2xvffnkgNj3kBb6Wfsi9LtiPoUpy/NOVp4rxJ/JHrAFfKl
         csrSiNTNQK+0noYR9F7kTnmlGfX46PLnoNYBnsOazupxKAVaNjJkH0BC7t2iL35b5XFH
         xO2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028485; x=1798633285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=hj7yn7VWE4TDnEYQ11lcMKwMaf6kG9aoUkNHiB0EZKuvOrVIEp4vwiF0IzZaPJ6fXo
         UKkIiCpMjL4EPTvkjRnb6S+26uE7BNMEEJWM3jK59ZLN0+iD0Wp2PW+VcPfpgHpQdYAx
         Jgi75rf3AVtsaTK1YzVdfBoZT+gyUv6dHuA0Him4Lb68bt0/eTjnw3DI+2HhVUmZW6f9
         X1xIaLhMIDnCWrDmH0Rtj6oYDKNDsQdHPmpRsKyIW4nQcp1MZJioV1e3kqXYezcOTrUr
         Yu6TjK20clmwGukTVLBgua2HZSjPJf2aAWWm4p/p/Ar0fYxKDWe/T3wcI/XveB7HjXGp
         15Bg==
X-Gm-Message-State: AB4q+uFiZarZ8WNy0uwNVMaW9LtY171kyUdFViMc5UlNP/nd+80itE/z
	qP8lNvAsuXMJ2lwCJaG/lNFInfr7eesqiA6AkYXtjNAQu2eMppuKlynoLPePzboyWA==
X-Gm-Gg: AZFdTZdLoMCLlIwVfAabq3GWRc3Eqy4hK58NZeAMpiylVZreENBkXu4TuX1Ps2ZXTHt
	7S00L78ngH7dzZWlA1dCoyjjEqR9tQTd41S6oujILklEa5yret+N4SqvfVT+7LbazBTiuHveL/Y
	+Tu1qgZ4DZyHJMh0StYEezicjsAsjPTp6RJdrLMlKpvQPGwLpGdu1uvG22IDqwmljabqo9K/SAg
	zIblUYZYdl0WSYGOVUo0XTHDtGii6cSlMDgC1LPOKrKnGl8n6cw3oozMWghZjV7Pznurv1+RruY
	kTquWp9+5t8xakafJWBq184Ot74zqgz7Ew4TWkzGAwdbsxJ6FIB6ZvMqyD9Xfk+CDpTCnmS8Ayp
	1ZgapGIfnCZN7YAsMegf4t+zCvcR6wVz0Oeh+jlpESMlcjIx5pF5Pm7oXO7oXFNlHyOt1RLyYav
	xxkmwZ/KlYwgR+hyTQiXIZak4R34zMmtZb/X6qgPYfrQzh0+hH0Ss2wkCu4AQcZwS0AGjWWfxO9
	LywzWyoK19DGswNgPrq1iCQ+Buu4dCB5RUP1f/2H58xO36MpCr57248jiaPWVsShJ+A90jWJ2Jc
	YWEhIhoSEZIepj68BWHncS3AuHqHbuBCO5MxRoNM3oOdVlVBDUJkSf1wFb3/aeBebJPmttIJMGX
	TWpE5UouLgZyaaoI4jqZmPfNVIFyH1KilO8wevLboURN/2ygh9ZgmrkDpy6A5zKUsExOsI4TFFL
	NWdBfrniqREQVlUslLr2/fHNboa0gYZWOXwlImnTY0SK2BllJ2oqhw7V3aqplvX1GrIRmE9lUE0
	6BTIRjrHNCXry4dt4s3wXDFhJ+nfrjpw0KBmDmmUCvP0U0uV5z+MtQHecU0AQD+4RYtY3N8PxOs
	UIux+U1L7zYbG5eqpwqaP9nR5TZOWf+VWw==
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr366519966b.13.1798028484953;
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 6/7] wifi: ath12k: bring up the non-transmitting vdevs after a CSA
Date: Wed, 23 Dec 2026 13:21:14 +0100
Message-ID: <03ce8e600a5102503522e1f80502c4720efa730f.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

After a channel switch the vdevs of an MBSSID group wait for the beacon of
the transmitting BSS. When it is set, ath12k_mac_bss_info_changed() walks
the waiting vdevs to bring them up, but passes the transmitting vdev to
ath12k_wmi_vdev_params_up() each time and then clears is_csa_in_progress of
the waiting one. The transmitting vdev gets one vdev up for each BSS. The
others get none, also not with their own beacon update, because the flag is
clear by then. They stay down after the switch.

The walk covers all vdevs of the radio. A vdev that is not part of the
group loses its flag as well and stays down, too.

Pass the waiting vdev with its own BSS configuration, and take only the
vdevs of the group.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index b5604fa08355c..8fb5f740271b6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4995,14 +4995,21 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 		arvif->is_csa_in_progress = false;
 
 		if (tx_arvif && arvif == tx_arvif) {
+			struct ieee80211_bss_conf *link_conf;
 			struct ath12k_link_vif *arvif_itr;
 
 			list_for_each_entry(arvif_itr, &ar->arvifs, list) {
 				if (!arvif_itr->is_csa_in_progress)
 					continue;
 
-				ath12k_wmi_vdev_params_up(ar, arvif, tx_arvif,
-							  info, ahvif->aid);
+				link_conf = ath12k_mac_get_link_bss_conf(arvif_itr);
+				if (!link_conf ||
+				    ath12k_mac_get_tx_arvif(arvif_itr, link_conf) != arvif)
+					continue;
+
+				ath12k_wmi_vdev_params_up(ar, arvif_itr, tx_arvif,
+							  link_conf,
+							  arvif_itr->ahvif->aid);
 				arvif_itr->is_csa_in_progress = false;
 			}
 		}
-- 
2.53.0

