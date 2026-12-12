Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040578;
	b=Qk+9xdrlPARw/UvNLD3ufMtrP8BKsw45aKhViqb+V0h3k8+O+8gaSYk31ATtWYe6XVJB
	 +PLme6nnGfSRao+hwCSAa2lwAEIjwmthdWeZVg/0tvfR1B26WFkdUGpdaJDo+J3ILHX0q
	 uQdOPoKyDk8Y053DbWDYQ9cMqTUeYhn6+vYzy+MIO0Y51vB3ywxp9TQmYTtDtPZxTOWxd
	 0vP1xq2YFKWJtZ0GcQdWO6YmaEDbXzx0Vgx+X/+2k57X16/AzP5N460XslE42ngNEpY3s
	 TSNgm8QB5/zBWJT8Rjhj4vL7wmkjVOU6DSFuleyDPJRbsnoDgn/BNbQlvlPugcQozPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=68zzalTCEwPtmYdT/agMDeSIn/qvEbfjXKhoLuRUWYg=;
	b=Sc31aokroGBJedxVmLDHD8Z6FdQesarwrVHXOrzxedzUGIJRvjXIRfl9QeyZxgTXEtCK
	 C94LN6ost3IBG1iGlglER1gJjnJ8S1p46uEdL5RhvOXpqKDi3gwd1Wq+NTyu0K7WOnB8F
	 8HW1u5uc5kkwKs16lJK55r7yplkl8lRhEY7lSjUHACN9DOgvWFx8M9D4T+eQqSPeprcKi
	 J78fM6wzq6trlTMda4mhNs8nxtp7cu9we2ZD7JEfG3m02UjvLJDZ3eCtEoHU6BmPJyC4b
	 lY6iTOr1az7CahbSXDDJM9BoUbovblWG3hLagbES/cvMeAFSXJaI7KJ0mz9kxoDl3NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fd8EgFS/";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17570606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 01:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17570606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fd8EgFS/
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e9316550d7so204259b3a.2
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 17:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797040577; x=1797645377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=68zzalTCEwPtmYdT/agMDeSIn/qvEbfjXKhoLuRUWYg=;
        b=fd8EgFS/C/KFD4kmG0YtBoHCIfbg2AdRRWbtDm0oBVLK1lqr7cPIspYE/tO7hCIfns
         leJGegRHIW0c9klQJ3bX3Y2GY/3ssdOujz66zZuSddQWYxjOqtYBRnPbMlBH79zfN4b8
         lrRAvtHYSfuFEIfy76y6b8IBKCV1NxYpu4c2I5KiLf1Ki01R3e9qBrJY3FXZpoN2J+Qi
         eYWFYIRLm0GGXKjN7nx+0EwAinxNIa5IJtxS8O2UmoDl+1q1MAUzIqC5qbWqdfjFeoqg
         1MAAcIWB6mzN3TRLlsGrEobbQxGfR8V517UnDnEQuULesAWtlKfGIKdsWC2Npur3jrJ2
         3njg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797040577; x=1797645377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=68zzalTCEwPtmYdT/agMDeSIn/qvEbfjXKhoLuRUWYg=;
        b=G0JSh8YvIm07szzLbIRz8au9pQ+nsKU3rlvukiVX0hlfBC7YWP74nvuS88w+mRV7ti
         /vsu6WmL3HTwCGanKmDFJVPBfuiCYavVYkhpkc69CUWfP/ZxzwP+QQk/V2lqG/n9B5fx
         /XQtxxjNbTx5l+19g6O6grw5xVEejG6VAmevLvTeybG9Vz3Zfy10r6pAZmUwuWeSf/Jt
         7uIOgbU860fxu2cT3oX4gZ+9yhGZWxh2Z844Ej2dSjyIPE1TMWg6gD3IXllROR4tp8k9
         8mG3gDDeZlavGBfFpc9o923bn6mgJwKbF7tayzZH9mvrQUtnAR92lozlTkVJ2GztSHwu
         2wOg==
X-Gm-Message-State: AB4q+uElPiAo4pz5DWPFcEG6MGiGBknddiHrW3hZth36SBRW1ckdlR2u
	mCWRlxfF//eVhseUd88PCj3QJeZjFrrd+KdZf+S+QkWICCK9DUugWO2w
X-Gm-Gg: AZFdTZft0b4pyZycA9rXP1cSM0WXYinSSRdetDG0y/BNIFtUqS1gxREOo2OpR6ynE2t
	O9RRQ2f+mN5Sd6O5UU8iVWEO7ve63YRPGKgyxvTTMIFGFz9rNE/18lUJ2R40vZftlDAJRCIHH66
	EBBPrs+DRp6V8wIGLVOM8GymzWr5S2UcDUPKmdDs6E7X0+bOjvge9ule6UlnJfvoX4ijoqjqPej
	2mun1vnnW+0OHSDUXSMlzCjUqzRYSu4c6tplX1Oj/mny9fWAKbNFcvQ0YhhLWPXeSRZ0tx11haa
	DLnKWIuitsra9Wev7Bki/6nwRTvb/ZQ3wE+gR8FBfkeX+0nuci83wh77pwxUo5gktgbA8PzG6cj
	cKXfXuEpyPJC9abBJs6ZoZZLFEm3qRjkDYua4Vg4eoB1yqQEoud2OWphHE3YwB+WOZfE+zWDCTU
	e53zm7gVN2Y9ISPhokqLLD9OKPDk54+u6m/Yk6SBTSXwKCuKrh6ws4LC+Nblpf2mGC5zVXq4l10
	zALZrkbX8/uH32X/dcbbolPOHTQVSxqDGrsjKQjKL9RNpi7jznSO+DVVd358BLsU0bALA0k/OzV
	7SG/eDTQKgvwXLTiBiQMGVOJIMa21v7WSIoIZJI48Mtn7U2vliIEXvOjJjfpztlODj4m4uTKGuS
	20dEbEfHw0vGrYYeBKK+DCpe8CZdCiDHJlYLy2VBaXYvYrR7nsfNmHpciXqF1hNPUGMbnqX2Mc1
	uJ6n5tdJtyMdCmw3abeMFPlGgU0uIfMhqFkCD+7Ttm93LrSPN5lPgXGPlsgbM=
X-Received: by 2002:a05:6a00:18a2:b0:8e3:ad00:dc73 with SMTP id d2e1a72fcca58-8e7c525cc6cmr4248424b3a.35.1797040577265;
        Fri, 11 Dec 2026 17:56:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2308sm2848336b3a.17.2026.12.11.17.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:56:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	David Bauer <mail@david-bauer.net>
Subject: [PATCH ath-next] wifi: ath9k: advertise MFP on pre-AR9160 chips
Date: Fri, 11 Dec 2026 17:56:02 -0800
Message-ID: <20261212015602.741512-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: David Bauer <mail@david-bauer.net>

MFP_CAPABLE is only set on AR9160 and later, or when hardware crypto is
disabled with nohwcrypt=1. This leaves AR5416/AR5418 and AR9100 (AR913x)
without 802.11w support.

These chips do not need hardware support for it. ath9k_hw_init_mfp()
already sets sw_mgmt_crypto_tx and sw_mgmt_crypto_rx for them:
ath9k_set_key() then sets IEEE80211_KEY_FLAG_SW_MGMT_TX on CCMP keys so
mac80211 encrypts robust management frames in software, and
ath9k_cmn_rx_skb_postprocess() clears RX_FLAG_DECRYPTED on received
management frames so mac80211 decrypts them in software. BIP keys are
never offloaded to hardware.

Set MFP_CAPABLE unconditionally. This also makes the nohwcrypt check
redundant.

OpenWrt has carried this change since 2020, including on AR913x SoCs.

Signed-off-by: David Bauer <mail@david-bauer.net>
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/ath/ath9k/init.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/init.c b/drivers/net/wireless/ath/ath9k/init.c
index 417c728869ae..9dee8d333d51 100644
--- a/drivers/net/wireless/ath/ath9k/init.c
+++ b/drivers/net/wireless/ath/ath9k/init.c
@@ -917,6 +917,7 @@ static void ath9k_set_hw_capab(struct ath_softc *sc, struct ieee80211_hw *hw)
 	ieee80211_hw_set(hw, HOST_BROADCAST_PS_BUFFERING);
 	ieee80211_hw_set(hw, SUPPORT_FAST_XMIT);
 	ieee80211_hw_set(hw, SUPPORTS_CLONED_SKBS);
+	ieee80211_hw_set(hw, MFP_CAPABLE);
 
 	if (ath9k_ps_enable)
 		ieee80211_hw_set(hw, SUPPORTS_PS);
@@ -929,9 +930,6 @@ static void ath9k_set_hw_capab(struct ath_softc *sc, struct ieee80211_hw *hw)
 				IEEE80211_RADIOTAP_MCS_HAVE_STBC;
 	}
 
-	if (AR_SREV_9160_10_OR_LATER(sc->sc_ah) || ath9k_modparam_nohwcrypt)
-		ieee80211_hw_set(hw, MFP_CAPABLE);
-
 	hw->wiphy->features |= NL80211_FEATURE_ACTIVE_MONITOR |
 			       NL80211_FEATURE_AP_MODE_CHAN_WIDTH_CHANGE |
 			       NL80211_FEATURE_P2P_GO_CTWIN;
-- 
2.56.1

