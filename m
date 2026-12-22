Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976527;
	b=c6IZeUpOg0FoIxDSV0fj1zpQTHkCgn3rne80WwgxX8bF/fKhoVTWkoxTtkJfC62GUnWE
	 NUWLf+5/IGt/ewFmsImq5o8Ja/w5pY+Wl8FTSkHfzU+F8JpDeCFSoZyGXzXNEPQ5QnrTk
	 pRoWu8O0wksOXtU3b/W8RokitIDI7ZTcdqKaKyrUnRmxFJYlvbXfaLSsyboxTtJoDDBfE
	 6bXO/mGEuOCKGbmJHGind7Wxj184rpw9LXIQq4QkLx8IxKFkxGo1KZFB3lzgmbhx+7npE
	 ysYQwv4vI/fxeEyRNGTz9og81AyGHDdN0rkKrsfmtVT3/LUV2X4Rks251o/WefDPXhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=;
	b=mjR26BZk+KhvjBYdtpAttKAkV/zNYUC9JF+31j5GVwBSRQLZTKyMpTuf5fyTeGanWn2I
	 lzq/WVzJ3gPQcL0gNOPWv/At/3Q2Z+piWbIF1FNCfSw/5qFdKFIJAVPM1+P0fJ4SAj8rY
	 5Q/FExyfA4zEXy0ZI2ydCQmCA4Zk4lhqo9YKVYVeU1S+w4CiXwQCmkGCfbsGJ9yntNreR
	 NDAM6TNc1sLe7HFMqiZBF/6zd5btJv1N0nXKHWow9sUXOuWtd9V+CPXjXiiq5j/15pjZR
	 0Ckpg7pqBg9J4vtEWNNYCqWmik6IcegzuFN3nk0K5ysnEbZ01q/XgGpMZL5AUgaQrNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AGva05+0;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA36E606A691
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA36E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AGva05+0
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1419785a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976525; x=1798581325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=;
        b=AGva05+0uDBg4ELs7sBecnyIbM5hlq1pGnZidUGBHsMdNSA5nLdvWEgkvYBhC2c940
         kQJbU5BzmLmxxiPdRKfUsn/qqmU8OJHeHfwNtieFlZ9vASqHXul7A0SHTRGukGM5JXGf
         SUeQB7aA18RMbTwzPDatWeyYpQ1mjbNY4MTxMMa+Dc/vZgIyzzLh+9mVjyAxgqRnFJTm
         u3zFnzsFdupTdKVLeJW+O1J8aK0m9hMtFScI4gNyU8qNRJZxdb+r/2v/4UfMEUGsbs4k
         HckIvrpySEDmKsnKCw23sToeZcqeKioj8h1u6Ah0q26TJErJGYpwQ5AXj/nWeO+q/jCE
         R2zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976525; x=1798581325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=;
        b=QpBwMr6IsLtMGv3VUIPF3vwwtrQEOMQ98eqaR8HDSAKGDQh1AQpTw5kqq7P98QEqZ1
         WFo03REzytv/emLPaPB5inIYzU199wytja85/NkllSpTDERf17Ghy7OAaGGYC2afQqHX
         wp5b9wmN9frXmvb2JCviz2wA/GNFv5PvPBzGAS108jR+nh1yozwoFs4dW1vRwwvUgQyI
         /4ARLB6X0IlSQdliRbmm/2s6phC2yfVmQOqC8RLLWtHznW6SoD9tqEAlTbJ2AdOacOvi
         FdwXFh+u9mw8+Nb5YbpN/WUqLhC+nh21rahVAkMSmywPw7vADX+ZCpMSbKfxgD1Sn0RZ
         1X3w==
X-Forwarded-Encrypted: i=1; AL+hErGuGhCrgTF4ASNt9FXuywJo78274ngUOQFEup+wt1wvVFBi48F4GQuwgoXYKRj7/cKg6mxb55Px7Z6rfH3/6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/BklhJQv8YddtyxfHXSt6W9gyelXgLgWaxj7/5WAAkbP4RNt7
	vAPrqYMkE5LioJMc52R/AmhU1/pN5mL7JdOnsf1aU5W/7hVrLqu6cQs9HSwDKyNfpg==
X-Gm-Gg: AZFdTZeDYxx4vQRV6P0TnVXrt31B3731tC5CB6ol8/1uNFPKmbPlO1xK3UC5rmTSoTn
	HjkXdwclr2JPDpjKhDdktE3PA85+xArO9hY9RVEu9ZjR7rMXvfuJJg95eypCSvWr3IdytIsJatP
	mPfC67EzsCt+Ic7hZG8cSmdOkbew1Uj0AxlBRJ8RB+RZTl7v6uGIPGd4Rxsq6HSORdv48CtvmlE
	9E8H0EPQgNfRjrSthcvqCSexGY0+/8OmhOHMm2M/SdFbq77yt6eRGYKZ5TE2bbhVxC7YCZtzdvZ
	A1p0XPzDPyF5pWsSMHRHWt5Fwl2gjEfa3cQ2WE41p88+KFeV+ccYJtF3EF8x2CjMObtYHnut93z
	Z22+zzd4Sqa4C8+MadNJVDG7IzRN40KcfklaEFv+wlCTHJ9WDpf/HwzeI7c7iTA7YC9PQl99S03
	1EUq/bUDOcxkSq13YM2+QbSVMAat9dJQRhlktxdeA3+8ZDkbFWHYym7eu0DiVGPDgE2gDFGrFdx
	dFy2PvHrk+nHrRGbnFNampnw8opsiDZwclXSmNpKNJPALXu2GK+ukByUhrnKbhaSlicW2nsEdoi
	2uCjz2Og4yraDMBhpQguJwU7RfAOkCuerumKAPBo1xxCpPQV0tymCzDCT7Do0kpCH0rsuPGMQ9W
	ZqkEeOhqcPrODDWDFQu7zciqn+jQ1WwH8lYmCTDzbZ84zgIRW+13iy+KbxBuKlwL2eKKY8b2t+6
	LN1CKM5DwSN0/4taMHvBjLUUfyRDNpTqgTsnKCZ095xuJbReIRDSeg7YzZ2OSD9c0ifq4z77T/2
	D1nfbY2fGPmx9VohYIaGv0hy9+MPdBFGCXhwNbFHFYKVXBkZ5kgKC4LQ4jw7+ApKA29hRGSz+G8
	khlPoiXGNaAogyxOYv2lRAHzqjDvi9kjU4aOgqeKw/ABve+i079G
X-Received: by 2002:a05:6402:2353:b0:6cf:f1d1:f9eb with SMTP id 4fb4d7f45d1cf-6d30055aa9cmr2082130a12.44.1797976525196;
        Tue, 22 Dec 2026 13:55:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:24 -0800 (PST)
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
Subject: [PATCH ath-next v5 13/15] wifi: ath11k: keep the cooling device across a firmware recovery
Date: Tue, 22 Dec 2026 22:54:55 +0100
Message-ID: <20261222215457.2646267-14-julius@bairaktaris.de>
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

ath11k_core_reconfigure_on_crash() unregisters the thermal cooling
devices of all radios, but ath11k_thermal_register() returns early once
ATH11K_FLAG_REGISTERED is set, so the recovery never registers them
again. After the first recovery the cooling devices and the phy's
cooling_device link are gone, and ar->thermal.cdev still points to the
freed cooling device.

The next ath11k_thermal_unregister(), from the second recovery or from
driver removal, passes that pointer to
thermal_cooling_device_unregister(). With CONFIG_THERMAL_DEBUGFS,
thermal_debug_cdev_remove() takes cdev->lock in the freed object. Without
it, thermal_cooling_device_exit() only compares the pointer with the
registered cooling devices, so it unregisters a cooling device that was
registered since and allocated at the same address.

Since ath11k_thermal_register() is a no-op during recovery, the cooling
devices stay registered like the radios: do not unregister them in
ath11k_core_reconfigure_on_crash(), and unwind them in
ath11k_core_pdev_create() only when this call registered them. Their
callbacks do not reach the firmware while it restarts:
ath11k_thermal_set_throttling() and ath11k_thermal_show_temp() return
early unless the radio is in ATH11K_STATE_ON.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 50556081e09b ("wifi: ath11k: thermal: don't try to register multiple times")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b3ae8cf17c237..9b04d4054b348 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2073,7 +2073,8 @@ static int ath11k_core_pdev_create(struct ath11k_base *ab)
 err_spectral_unregister:
 	ath11k_spectral_deinit(ab);
 err_thermal_unregister:
-	ath11k_thermal_unregister(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_thermal_unregister(ab);
 err_mac_unregister:
 	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
 		ath11k_mac_unregister(ab);
@@ -2343,7 +2344,6 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	mutex_lock(&ab->core_lock);
 	ath11k_hif_irq_disable(ab);
 	ath11k_hif_ce_irq_disable(ab);
-	ath11k_thermal_unregister(ab);
 	ath11k_dp_pdev_free(ab);
 	ath11k_cfr_deinit(ab);
 	ath11k_spectral_deinit(ab);
-- 
2.53.0

