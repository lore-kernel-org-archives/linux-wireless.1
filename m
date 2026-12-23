Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028508;
	b=T0rLP2/jGSQ2+jJsXKMt/QKeAM/sdj4OZENQNknpCavkgV34rQma2r5IMDsDY4eeE/JE
	 WQEZQKtoF0jmbUSpiazoiezqiQQbY5iVa6Clznon3I3+aXNpE7XRMI4tOGYLFlfCyyAML
	 pJjPr+metGwREjdOC7cCp+9vK3R747+6bx3rhSFnSSamA7WZMRUgXpRPvkcu6RtUbH5Ok
	 EriSz64o2wBfgFCzQBSkBqjpRAWRVsWdGHsG8VFjFNoVdvfnCESTmOc1+Yf1P1D14m1TU
	 kc7aRWphyTJtiByDHgQn1mUSumL8c2+kgp+PsHDBrJ7C6+tq04T6xginHZfvLAdcrUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
	b=3fem8WakuRKqTZKKPhjbAROE5QHuKt90Y4p2bEN7QrDEX7bETTCTgS9T52nI8d5lMnfq
	 OF9vUFCqynExhVE0YA6rIO+HrCTghb3H68nD6XGSc5W7Xdjz+jxz9K8P5TrHWbfbgVot9
	 ettLa75ceImyJ7t31tybGO7XSMT4hzih75/nIcvsDE3fOwbqbN1OBzZQ4+r6g4BdG10Nb
	 Zo3Mti83gQyIEPWZ3GoVRYAaeRlokmSpgRWGpWRIjI3nAwWvby3jzxbvnEik/3RjMPB+G
	 3oxZqfmBDevtguEF4z1IbdSmWgQGjkS0clu9VV0U3HHCIGQUxFJ5/0g7VI3yDgvnvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oXQbx2io;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BCB606A33A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BCB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oXQbx2io
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2017156a12.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028507; x=1798633307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
        b=oXQbx2iot8D1HBcp+ZaR1LORT+JjUSjUOBaSlr8sSLYVgL8Tj74h+wmWxvm6cEKXFo
         hftrzrwFLvhEFN1e6aqJ9fyFqXwz3wW+CvIIaeA5KNvpv24xNIV20UWgzgW6Vsclp6lM
         G2FpbAWN7V/vLxOqSrtuUjMWluPOGzC9grjCuCD2MNBdOJMkU6MrY77+1KdUZAQ3IhvM
         L3d3VwKY3RGnwUN5w6E7LCCfTIKNpgV7BRecccDOUebAWuCp5jHMsCDC6aDsNrM1RMxV
         /G4rFBb09N7xMiF2lseY0ZG0J12Gx55DO3pdR66Tj5B1NhXW3pGI0pYfZu2V06q2ukD9
         IS/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028507; x=1798633307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
        b=EnMuW7mx+x0VEt0kPjbyr4qlJhM29UW+SfgagC6UBf/4Qo0Gp1R6gFh3cL7Ji4bRtl
         PAk6zROFGG1oQqiUiDHN1JUErw1kdiu5zLBZ8M10Tw4KfvEyv0HZrspbu0b6qbSThzkJ
         uDyzfn6v1RdbFU6HdwVkDTXG2nlsNpqLKZC1FWp8Ir3L52ACEH6C3xuaE/B7tcnDEA0E
         8v3qebg8ymW/bdyaaNtpETKQoD0MRrauDgONXyFezKfixP6lGjuuu7w9WmX2DoEdwi/h
         la9RZTsKkLhoXH8X6p0riUGMY+qfKNZt7WSSgo0gvuyB5H8x377d+TnvpGDIfR2w2ypZ
         Tz7Q==
X-Gm-Message-State: AB4q+uFPoXwJrueKDYAE9+jKqfJe4QHsL6tc/D1IDb40ntSnDoxH2vfN
	I9/GifdCw5AP3scHQNB+mXCz4V3Yand986fkoeiYrZUlTNWTzGt8jvOwkf6qlIuDGA==
X-Gm-Gg: AZFdTZcxmmwdDUptiIYpe2VfBAM9lRgOMNJIiVXC+6WU7xTOGRXL+lBSd0CwhavOK4w
	hmhN0IJdIRp0rxd4E7oqpLNFgUwOFfL4uJ6g9rzNOCjE6f5n5DrfbIjoTcOUmLzsl2kbwCYv9tE
	qo6GFqVvNyF+1UdvGXBPpleqsHtB0sud3LwbmO9OASb/so5Mb/FOxl0k73uGu8H90EzCCfvOBJu
	mglkUkKzfTuxj6IUD9lPPNKaZ8Bg6W10JhbwEaJwQmTLbtD0Llcej4bOo3TMRg1DmFO/dpTw52O
	3GiXVc3rFc3g9B6PNL/Yps7I4pyhPFiNUI+LUOCRoscB4O7UAmbowtD0SoPAtUF7H5RPDup3wQu
	N73VolPKhJRcVHdPQq1Nr458LWZlNpvE+cHvxC75cUiNn8OuzOigwH982g6H/toI/W26wiHp27v
	hSKSO27k4MLFowBX+QAH8ryOTSO/oplKAScKD0yxqelQxsc8rcSQPm9EUpEv+1Ro3es+N+7btb2
	S988c469wg5WJbzOUsdg5EUkxPqBSsNuT7jjqXqJ3LLHV0fvagtEQti9D8/T9U9DIdsAwudMybh
	K9dn4Oo7gUQuus5fraH2Z5xaMSecL+2OQ/dlm77sJq93rR/MMvYapfus4wwjJ0VD52mhhHQxqCg
	ziLWQd23uXHnKfbZf8C2xDLWQyxaNnJ2E+86saixt0//EOE+zMc/P+T8mccQSJ2ikiU1zIKkyzj
	qL+LS/NtoVsnQlO6/rlgrUVxhG8oCczLigbzYWzXt4HPibvuJWGVIS6cc7wKIg/0Z0cilUL86ws
	/uif/Lk8g35wrOh8M5cqQtseJ0E0SwrIIL+dnfUgRVNNTWbmsXDEoNOCRaqULjsc7/rZIpZxG8o
	YEjD1Vxow5YmfDiIdajVkkKRio4cSrCOKOPOsOgGE2XwehKUjNMH1Q4=
X-Received: by 2002:a05:6402:3511:b0:6d4:6896:c6cf with SMTP id 4fb4d7f45d1cf-6d46896c99fmr1270470a12.18.1798028506719;
        Wed, 23 Dec 2026 04:21:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 4/6] wifi: ath12k: keep the maximum A-MPDU length of mesh interfaces
Date: Wed, 23 Dec 2026 13:21:36 +0100
Message-ID: <34904990e8140560388f10ec662bd025da08ff1a.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

ath12k_mac_filter_he_cap_mesh() clears two capabilities of the third HE
MAC capabilities octet in the fourth octet as well. There 0x10,
Broadcast TWT Support, is the upper bit of the Maximum A-MPDU Length
Exponent Extension. A radio that supports an extension of 3 announces 1
on a mesh interface, and the peers limit their A-MPDUs to a quarter of
the length.

Clear only the capability of the fourth octet. 0x40, MU Cascading in the
third octet, is Flexible TWT Schedule Support in the fourth, which stays
cleared.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index ccc5e2d5e24a1..2a007f47b01d4 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8885,9 +8885,7 @@ ath12k_mac_filter_he_cap_mesh(struct ieee80211_he_cap_elem *he_cap_elem)
 	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
 	he_cap_elem->mac_cap_info[2] &= ~m;
 
-	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED |
-	    IEEE80211_HE_MAC_CAP2_BCAST_TWT |
-	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
+	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
 	he_cap_elem->mac_cap_info[3] &= ~m;
 
 	m = IEEE80211_HE_MAC_CAP4_BSRP_BQRP_A_MPDU_AGG |
-- 
2.53.0

