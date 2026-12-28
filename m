Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463737;
	b=TzSSZX5GAH46xPVVJrkEPY1k4FppCTzysWK2tDt/rYXBSo+Ri0Jho2onwQDih67Mtmn7
	 qV+6zNCXcTKE3qTXHfspwk+Qw0uIR8B/ce+tydRpmpi70IaXQd1eYkKBfByWN6Cz7V5mj
	 UWnB/G4rn1wEzTgA/Y1jR9B8VYV26UPwGPZ7LLyzhcoQWLAzsxBigUmfKBF1tnaLWQ/iv
	 cIonHDQgCWchh3FNTAKXBEShGlVnd9weFbIdyxABmFC0j2KbGdNp3bWEnsr8svn089ltn
	 xvMZVVsu8qN1GOCKnOoTKf4E2QKmgMESHg563EJeUJYlMpbXPaHoeUHXGbHhI0qBluw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
	b=acBXT0APUm8He5tufJNSgVI/ZqCWyStauoZaTYr17U1N3rIGWw34YGPs7pJRJo2kw9zU
	 uokBItCCE7bWo8V7uYr/AMtG5l/8RHhMyKZq51uZCZTpseSsJXTgds4byRKRsi8pDUbX6
	 I2sWyo8ZbACvoNpgc1ZxUBU7wawtWHkGmK+mWm8wjqCHWCFIS784kXNONWlHlK+B5Ts2r
	 DleezYnV0dWfogifahfuKctwrnp3CmjN+OKspHwF23gELB48Ps1tGe53HLFzzfnum0Tny
	 KvlYVK2+3l/E47xXUOhgloaTUMJXJFUKqtrPChdkMDp+lBN20/c0kn9/T8bhp7iif3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=h9JCAy6L;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B52606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 13:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=h9JCAy6L
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559e9bf774so675945566b.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 05:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463735; x=1799068535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
        b=h9JCAy6LoPCz7yoGWwKM4tzHAYoh6i20KvkLsQSRXsioXJskPDP1whqgAJwMBwZPkE
         77OLRhx5VGAIWk0jHC+9OdIIwIVCr54OqK7yWNAJ3wbbMyJ/imDWo6KGhwoj4VpMv2Pn
         YiyGEukurhNqEWb1UqIc/mdmnvzUnXwLroTgkNQOhLVLbEjzIZ8C07XKtA7otEH2RPxq
         YMCP2GUkKeWiBxvXJ42600Gj7LZRFR/UhJEOX/DzRkSqtHgdrsGds2N0+GEGbpG+WAqs
         zzF64uEkICaohDwruK+3pZwGRSqPfWAMtERt6pzP3BMpa2lMahe7SLBYfF+0kerJL48x
         HIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463735; x=1799068535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
        b=ZcxtIReeMok0cD9bQlyBnDw49Oq2aitugs6o68UYm0tdJSWCUAi82l5BgTdy/4NUU6
         l7wIX9nLAFti2Ah1RuB7v0B5cVcqVDAUaD/6dsvh+wkl/KPOPuT8yT4Y/V8ZIawtZHiD
         VButXBR+qUphWkir+i63LzkTtzPhWEb3UQyTQvl5nsBemf+w9+nKvBntMbQiOZUJ3Ll2
         5k3KuCcYK+MUhmMIc13c0znvaxBrPyfnAixAcylPe+VlI029C9P/y4o7XiRrIA6cJFcB
         w5yaRc4IdEFTDbyrw5hvhg659BBH9lXnz2ahCIv869YMXSuXnL05jSesdDVOdL51w6uO
         pJDw==
X-Gm-Message-State: AB4q+uH/llHbb/r3xd5oNgc0Ek3vBVwrVv+P4XzGnrq2NKM4RCzgvlmP
	R6MkfGBe22gDfoImP/9euZRgIz2CFNAz/9IJ7Yc4HxmN9sTw7JidJoKQlYOr03sFFg==
X-Gm-Gg: AZFdTZf3G9oKBSINvFw4EnBd23AGGz+PtCcldq8HGW+Kp13zsOlEu05aestUreNGu/X
	iXd7XxV36f0LwM3DQbGdfuztY3ElETCqdvlu1tn3boiefIIiyJ+15OR6Wrl6rja+BS8n53BaZu9
	iik8ZB322SBW7AKOH0NAz1YAU1QPaQWK0GW8EZJTWkQvl+7Ep1faKxdsKCsjOrvLk3/dL9nZCad
	DngDp2EtRosCa1jNomyDscCgztrc+n0Eyel9h/Rl33lyOExza551kLHD6c3n7n5QiY65omcYtk8
	QRH/YCwf7CHEfik9rGL+rRCvq3MCmHb9ilSxi5XacQ+dVHK2p84Jhmo+uT5Kml2+pAFkai3djVD
	DdDrJBxQFUmHUyspLuxUsZ0QZnzNkEZqOfDkT4jcx+kmqWX9sKiPj9UyCPgfKDcWVwgR53Ti87h
	c0wKACPjCINVPiAzqa7EJF/2BazMVcpSuIZifCFHQcHXxGduLiImxZIJygFBnD/hJXoAIW4yaog
	HB8HV0HTyxo6MslwjomJmuNxT3OSRSC0o5ATROmXOejom5S4mCITlUl0GE62PYhDy/GM1SGOnzJ
	5+8iIv0q+VIMfT761/I41gOKrs5up1E8Ociud5CW18pGfbAEt4skLZ9eYC8xzoQsBMjBwygQDlo
	35rLQCugYWOqZmywrhzloobLw6oRL9YmIo5zXup6bnVp4E7fBvYLRRIMMmvSm1Vf1w1EddbE2f/
	w6hj37yZbYsTyyNYD/8wOPeXC9N7xf4fCS1wccSpLQQnjw2230cI2lRPHY29rdrzoZNFPpMnPwz
	jrgYnQ6Wrq78KXyrdHxlcqQ8QeCbnUDXZSuJRo+SZCizdDBz1e1mJ+hGu0OsXxvvRdHGWh4ts0y
	0G/ti/QVc2wq52S2zEKtXoJC8EXN7yfMd4RNexPjIpkVOh9cMesu9wzi9I3gkrM=
X-Received: by 2002:a17:906:478f:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c59ea7d3b6dmr1204456866b.16.1798463735088;
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:34 -0800 (PST)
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
Subject: [PATCH ath-next 01/12] wifi: ath11k: keep the TX power over a restart
Date: Mon, 28 Dec 2026 14:15:21 +0100
Message-ID: <6ba26c4785c0a93a7dd321dfe5059a49fd689e2e.1798033252.git.julius@bairaktaris.de>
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

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e2948463cd595 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -727,8 +727,6 @@ static void ath11k_pdev_caps_update(struct ath11k *ar)
 	 */
 	ar->min_tx_power = 0;
 
-	ar->txpower_limit_2g = ar->max_tx_power;
-	ar->txpower_limit_5g = ar->max_tx_power;
 	ar->txpower_scale = WMI_HOST_TP_SCALE_MAX;
 }
 
@@ -6715,6 +6713,8 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 
 	ath11k_reg_update_chan_list(ar, false);
 
+	ar->txpower_limit_2g = 0;
+	ar->txpower_limit_5g = 0;
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
 	ar->num_peers = 0;
-- 
2.53.0

