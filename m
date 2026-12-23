Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028507;
	b=XhoHR/DmnfrrOKsltvsMtwai9HtSh5OpZug6NZkTCOhhrNuyAH6kqoV1IXkzUnl21lOL
	 TNzZpdZx94+OvXqimbuStUHcAL/pI7A4ApvzhmsGG8LBOiZT4xDbNYQhD3nrcoHgy59jo
	 uMmlZ1VqMYsbeXXuE5F27yRH0paO7ERxqBI5HB8lMcmF8ZXzo/9/hzpUOWmomw31bhzch
	 mooWnE2vnD36Ds3547DrlYe79Ho1MiI7kydJPHP2o/tSgdQcEbEHx1X6Qnp+CZZMTnphu
	 QwI5C7WYdzBIe0p/HNQmSvwG8fxYHziCVnZClD98O8P0Zu2dfUt9YLxE7cy8v274wog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
	b=YuyZj7+zSihotFQgteAzBUxjgydhB5J8uViynxtjRk46CMvlR8sgZo15Al+d4UkoNVv3
	 wrb3vLdd8PrdoEKZPjr0oUo0zKBSPMRI1AMw7cpcoATcBLyy+hd4vHaUMFZdxW8CY1+r2
	 GgQ4H7895ZWBCMdCZAy2+wMK/kexNcRRBi5GUknEo63C2vURkuv22iMpNTi2UImnuEVAS
	 lXAf1yYoGomjsz7TpA3bHX9pKx3sHrbawa9eiArRQEtvOS8QIhba5vVDmg/uGmaxJZ799
	 wte8zqDRdejoVsziW6uvhI0Snfy503bbKZwcZxsSh1LqnESR59R0YX3SvGKjA5VRQiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qk4rbX+x;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959D1606A33A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959D1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qk4rbX+x
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2061737a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028505; x=1798633305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
        b=qk4rbX+xFeGm3Pcya1khQ/5ZYS0WR4EKza1Yc1ZBbPVbI5PMnZedCO2yGcsCSCZApq
         uqaA8yXta9VuSkYCn7If8I1LxNZYcK9dHQQ8mVWigqFXUdoAAJ/rvKyd3dBnVwLQHjMo
         0JDpYbOhhd9Ijniw99K8pIgoZFuR9YCj3OM/17zxPU247XQlJ4em6fcaJTqd9sYnAlsd
         jIIbOEeV83bEfx4b3BHfe49HyHEHovVoN066cGlq6X4a1tK+WlFE1vK7vfbPSFeJ5q5I
         t2HhhKWco2DTOJ/sHBBDkYd9ClGR5VfQJpOBh9tSfRa4fnu9FAW3TFG4vW8w57leiUlB
         +7ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028505; x=1798633305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
        b=05Q2RsuzCJcF+N8Kttspu+fxYxxy8FW+z66O9LhPFK3RnhSaC2l7awmGP7bbIQP2Km
         X7ebDUVX24O1CD1z0B0KZIxTzRj/SkvvqKy/fwV5dtAcH1HD8+d7xMHfAuQHXZYptd+f
         7/J2wOO1xxf83qjkZdvZG+5HAZkNy5DdF0ed1Q44QEe7s59wnea6kuZ2uJwMddq1zFE4
         q5bmhOQwhtIzMpPad8IOdNyliYCbPhkUHAQMF2+ZVOFcXt0fWsr+f1M7bB7tssvURR3J
         Pttglo9MbGkB+LJXONp7KxQish38EwXNv+FJTJ3lx8K8v7+Txd6JDJ1qwg7s3I7lPPTi
         //zg==
X-Gm-Message-State: AB4q+uEhnUO31JWRQRw8sFs7gt61wqeOcKubsXXoBoba/Oag+BNok++3
	YPKYyN29dkW7lBe1e7SFBUkggLXu2XP17IcAmMdu1T6u0bhrWRXFmd8rGREBSuiSTg==
X-Gm-Gg: AZFdTZcRWIjjU2Xx2GPSNKUBHRQBMsm6BItGGfceXqJgLsSJFvVnANxb1dauIRcPdue
	mPokwmRnvdZJaVj3NN9xn64a26B6HK2vc9wjPO4F+Il6peQ/pZLHvad2LO8RScfMFljByKMjFgL
	cJLkBzBCPYqOOA+x+W9rth6rhgk8cbqSxd6wklLuiMpY2yT3hHAqYg+fTaTJ4tZMNXWO0AQsD1v
	dCwEWhk3pF+UR1ojrx4u8RMWnM/VPKklZ/UeuC3KgmUUTZH6VjegXZnKowItAr5Vfp269nRyjBN
	mavvldY3XxkM+wbtqXkGsL3jPE42x2F6wTU1t+pbpOTfcWjehWH6Xge2mCwLUOozXbiOtr7914n
	d+Udhs+DRupByDHAE+skztCk8mgCfrSf8M4WnGF9uZN/uGju6gYy9KKMLsTKraihBNaO/+qInm3
	2WgMOGkKb3AvY7TZ2WNfjMoCNz0Ed494zG0qJ5zvM6klLYhRlXGRlVHgD+ZhoS+bKrmxsYkRUIQ
	zkRXM+kRBHh80aIgEgFmxo3JcAOozDfEdXa1zGTIkSUuRfYbPhd31h/bjJIl/9S1zrU0G5H5epX
	VvWP6SRduL6fO6LbOcf/sTYxWUtUM4YrPEZuqzsZRr+4Z30wYou3ZJhL4RHmfxfzZoI7Y8cq2jh
	Ia6oCdm1P88OC7P20dZxkK+ElSYAIuHcaqLIt3yCnQFa+ayMZ8DMdhU97yGmMhCx+NaBC9VJ58z
	a4uOiPluV8RxQkW0YUmkCZ8n78DdKs9aegh43zgbiL/dRCHefwjnpH+TdOAmmMAssAPi3K2Z/g2
	iFSSNJvtMCupVtt21myrl3yerBAoETnHCHRc5DhHilCT30S3Wb2JIkpjH3d5487kzk2GWgdIlQJ
	+bB/igPv9dgLpJzSF3SRiUiYwnLRt1QX0EvXmfPNFtwpe9WaA+hz+9o=
X-Received: by 2002:a05:6402:5111:b0:6c4:998c:5281 with SMTP id 4fb4d7f45d1cf-6d2fed38241mr3501928a12.7.1798028505054;
        Wed, 23 Dec 2026 04:21:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:43 -0800 (PST)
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
Subject: [PATCH ath-next 3/6] wifi: ath11k: keep the maximum A-MPDU length of mesh interfaces
Date: Wed, 23 Dec 2026 13:21:35 +0100
Message-ID: <c0ac504ff3f204965fafc1b7ea5ccb21d0011312.1798010039.git.julius@bairaktaris.de>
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

ath11k_mac_filter_he_cap_mesh() clears two capabilities of the third HE
MAC capabilities octet in the fourth octet as well. There 0x10,
Broadcast TWT Support, is the upper bit of the Maximum A-MPDU Length
Exponent Extension. A radio that supports an extension of 3 announces 1
on a mesh interface, and the peers limit their A-MPDUs to a quarter of
the length.

Clear only the capability of the fourth octet. 0x40, MU Cascading in the
third octet, is Flexible TWT Schedule Support in the fourth, which stays
cleared.

Fixes: 13591a1c3899 ("ath11k: register HE mesh capabilities")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 3ce0dcf90543b..f254b9b3086cf 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5849,9 +5849,7 @@ ath11k_mac_filter_he_cap_mesh(struct ieee80211_he_cap_elem *he_cap_elem)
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

