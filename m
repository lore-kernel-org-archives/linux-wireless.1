Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032415;
	b=IPBBYrM3jh1LS1q84bkjKdpWXn2qESOFfmz5B33BQ3NBdjUlhsNkzQgGxCFxptZvqWg4
	 +21HGoADlk81BtHheoVepDo0ZfiqrRriynJalry9UV1kW4KdBgm6Rp5iTjdQn8T0/aeM5
	 ABbXrXldICs1QYBBfe/CFC7cGgkjSG58Am1SXcHK2UZpjicTChRVifJcHrJLFM3YE37J2
	 c4/tyKx5YrdcS2vZAtXNRyWjwiDFC7tcLfnvG/tsE0j4EbuIjq6fFIYWf7TtMxfb5YXgJ
	 DA2TNENrxEm27LHtbNTIgvNg5Wo9iztTU7M5WadJW5qgPbc1Cd+veKCVjRz+ySlcW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=;
	b=ajk8badkCGEjdC64Ex/lHuGaT8CGtFVeBX+l1x+lnfyF8eYY5LxkwDLYzZoVAaijReRo
	 LVTkBhiFCZWTZkjIqZ110hu57dx8pESOWYFR8QuY8UXyNhObNRC3qt2egnykzE6DqJvBg
	 yW2dE6D2RRhjuCqmICYfqORSCsuLgNABOQb3PJcKYbRVz12NwHwlNjnbck1e+8SCCqgGX
	 zEFvtpl+hVrwdABKYTZfRORt/fGye1h1R4O2yCGmFF43wSH8svPY9FCF983+fLGGwsi/A
	 L1tZz1lG2or/w+mfIjK2iftZeDJIpBFs5PRpVt9vLLB6f2ojOK8DinfkkG0QuVP9Saw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LRXtF2aq;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA94060A260B
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA94060A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LRXtF2aq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59f95a796eso140428566b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032413; x=1798637213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=;
        b=LRXtF2aqZ6kEHbn/fIzGKeWU2ZkAKcmm6dX2mEd+KDyZx+pO9WDmKHIMJYVSyDaD1Y
         sKQj7gsTyMuVBXp70yntuQclMbV7r6detLmp3F0dgYvbVorhA3kkEtILunxuqrZy6k9o
         iUJnPRLRamMlrx2a4i0sOGS4xp/wlIFAGuGel+G6d4D2Kp6jhmfZXhePYACMrWGe3KS+
         DOmtrTsDMZnyCjZVDSEnv4nJn4UfpfTJAPB03BHBDU0G66WRjz720S9NCozPGtvQB/l8
         t4PnlFRrydU/DVr/TGM51eQm6ZkcvuFaiJ2V8o6gwJLGXLL+IzRieUILAVog+V+KGvl1
         ZFqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032413; x=1798637213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=;
        b=OXXiKd2GnhyoMyHCzlL37ecJ3HzhobQemI0aRcXst4IFy00+rHSdkpzrYFlHjyxKUI
         NfjOn7sM/MP5NFGeSiajzk2UbfW7n/PR2RVMY27a70Qx7s5Mogi6KM8QYCoV8/nZNNIM
         eCz/KFwnerEg/OQJSY8qHcEITXu2z6K4Yd1KPbnBcVee7xyLtR+tjPXSpNkC8ZbyPhUR
         oeVmQwFn+mzlsxuGiNw6N5zybXupatpIR1/O8REM5uKIQN3cTAmhguIXO52NWc+eTtsH
         KuPntAjbFhj0S58m3zTrii76rPdSej+PsmppHItkUyMnITf0FWONATpPocBZRZoR+8zr
         GiuQ==
X-Gm-Message-State: AB4q+uHuTcAHGktzwwDGvJ+IvxSkMG956EVWGXf84jM0qtn1KxCUxL9G
	SwhkSlvH3bdN/EWGLVMS033M3jkf35fPW6SzLDHZ/XJyMTCgiq9jdacIYTqOcm/LVg==
X-Gm-Gg: AZFdTZc6G0+y2QicqTM9l8qkRWNmOo40dbC5IbYSJ9zb/GsWSLRWmO5lPa2yBsQYwx/
	eqqfFY8Td5FOkyK4ZeRishkDkxAjWjiDUtypu/Y13SKkiQrgcNKogqKuuEjKlCF7ENcQd/CSfyJ
	TmMLMkLyv01nNmt2GZ12pySD7Czp2fh3VYmhJ0RPDXDRlN3X9B+azX0+scwahby9b2gAP5cIvBY
	UsaqO4/F54NQpSgAYZawsAXYbLYOzhNerxZpFmRjlXDewPHvJSxJEWMGoltmlpcGngG3h2p260u
	9DJ17PwG5xLOAEC3a+o01hmUsBAjjUHT94oXcU6I2bJNOeobX7XpNqh8jqni3ZwZ91Oyv/JHhbH
	h+pszyAoYp4uhq7DcHK7S2fwUwvdWNC/9GPB2sVAd6//1Fu/eYlrBXEoDAuUAV45b0BlSZCCBGk
	jqA50jw2/SLNDO3731ZKfQ4jr9vDZgIhDy4SlVdw0Iv9FxGhGn0OQxD5MtYP0Oorh1A0RJoLIOK
	WOpoG9JKw+d72yFwRSU64MS/N1GBBlkCMkbhmGiovyOwfOJKpBfTK+ZfoPK0FCl8Q7DqIZZIa/j
	NEyIs9VXjAU18Kwf/7Ce2UiP0KD/UvdqkY1EA0fFlEyCeJk4kqT3/OjTUX3+t2vYDqOK1ahNQLi
	Z/5NsTve1zgPjzimHLenFLOM55mWcdlytwsETVbvAAd6/4O5I/EnlFkd6Eb8TNj/hQHgRlJHFCE
	8xUlouetxI/opI5jiCemPq2efmz1aGGDVzIlzEhdOjMaIYV2Bokzmed4VWSM08d6Hnl6zpKl/Or
	Fl1Q3Pr1U7+Fk5IZTvwBrXtqVUUDvl38Zvj6/RpMmcYxcnOUxoHyOr/qdxg1fwm3WVaVQi2Nfsb
	RriseNA3J8lzZNZEwBrc34b1KJYobQ5Fng==
X-Received: by 2002:a17:907:d649:b0:c56:883b:26 with SMTP id a640c23a62f3a-c59ea5fda60mr348610866b.7.1798032413030;
        Wed, 23 Dec 2026 05:26:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 13/14] wifi: ath11k: send the queued management frames of a removed interface
Date: Wed, 23 Dec 2026 14:26:32 +0100
Message-ID: <8700ccff5f93c28a01543810f4cdf90c7e7e1d94.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_mac_op_remove_interface() leaves the frames of the vif on
wmi_mgmt_tx_queue, or in the hands of the work, which waits for the
conf_mutex. The work then finds that the vdev is gone and drops them, such
as the deauthentication of an AP that is taken down. To find that out it
reads the arvif, which is freed with the interface.

mac80211 no longer transmits on the vif at this point. Flush the work
while the vdev still exists.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 9317ed9278a8c..d714e2a82cea0 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7372,6 +7372,7 @@ static void ath11k_mac_op_remove_interface(struct ieee80211_hw *hw,
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
 	cancel_work_sync(&arvif->bcn_tx_work);
+	flush_work(&ar->wmi_mgmt_tx_work);
 
 	mutex_lock(&ar->conf_mutex);
 
-- 
2.53.0

