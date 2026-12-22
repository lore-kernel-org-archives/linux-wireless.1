Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976510;
	b=YPAADolDOsUqsn1/+idgUCQykvJeITA7kF7fqjAj7/ydphibN2F8auuHTdIMWZ/cajJo
	 PaokxGBFcdg03O+VaAIjxIii2Eyw+oAc26/oQdoZ1E/WvvkBM+rT1z6vrLfhKF8cpsYSS
	 ULFnIc9JnPy9uLY3v48g1gxcljoIwkJWZoqNius1WkME8jJZqyDbti4HElsVqGSJNM8Mr
	 4wxJSKSjZ/qfgk3x1Oow2Zn1nYIB8NR9k+5j6yOaWrWSF89dxSXpJXrJ+E5A6o5ra+ghW
	 GQl53xcmBuUjyoioFZZY2wJwDE9jGwMyf3Atv1VNIvnj+YVRx2Q+F/4xdnrR2Md4yQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JZRWEuD1R0HfHI5vQ6aG/+2w1RlV/Zh6enxLg3twXsc=;
	b=K/n7ajaeEr3wdQZLUcpW9ePNOU0z+Mk8Lxj9Ez3Re1OWO+bQ/VI9Td+DcaKuAy9g4Ubu
	 Lt24c/khgTZIiV1gqV7QcFB4AzuTHYwnOXN5PKh6mAccpolhX+jCkDJ/CIzKPXoDB6a7N
	 2BvYtGk0XRqnMVLeVS9PJxCCBMgjPn0MHdNK0voQf3vE3E7KYrgL31HYfCmzdeRLk8VEM
	 BURHsnd9Sa4v33/GxEQYOvxQ0XsOOVR6QSvgYqNGSzFl3qsGQoiMShQn76uuJtByLbaG/
	 0aX1iWWMrXhxTCnBjh/4NIbYfL8ZCyhvRxbET+siq07MKFaLThWExBkuHnmNQiZBX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=r6RF9mT+;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A134E606A68B
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A134E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=r6RF9mT+
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso1095519a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976508; x=1798581308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZRWEuD1R0HfHI5vQ6aG/+2w1RlV/Zh6enxLg3twXsc=;
        b=r6RF9mT+brZ07vKDseluDPxOSn08wtAUWqJtXiGQTD7GrumDX0iUEwYqfrv0IXA0Dg
         o++bIPRQsbwspF4OEtRIRXu0gZ2VMFtsr3JDDv43eExIROFrNhUDwdqbZaXnfsrCWWGg
         xomtlRx1sx0c7L8sUNpqGFgAhnL1kI6EHuJiO+WGevXsTOy72cUDUMydGOX+kLn5jgnI
         a6I/bqnDREzpBW4TOtyc30VGALl8vHaaFgtl8x30KTBoCnEdbh2r1p8D+DSr/cTyV1EQ
         ITnnLdQPQI3uYkE2J6my7NDMaYJFIXqJfGNZaCwys6RhcgeixBSsuixnkUXNkgJPn7Ah
         4yxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976508; x=1798581308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JZRWEuD1R0HfHI5vQ6aG/+2w1RlV/Zh6enxLg3twXsc=;
        b=w9hI186PRzXCkQd/TBi/ho0VQHJxV0sIiCqlYKuIvc+0EbiYPL4k5culeYryjHKFvF
         FPTwv3jvEhv4Sg3ht2IoZAt/MwTzTLzj9K3PvDNwDLUzNf/nTMRo6SZmhV2LeQ2AlUWi
         6rKyUGAwfI5xTfadMg0wvqwO+edyI2VfEMK93SrGr3vqMMc5xUnI6Fog1Tl3uRv1sVw4
         UMQ0SU2apE4uNE/4pLSloY6GKYFUztjXYB8opDRpEsDr0Jo7daFSPwXvGyImIBiS2pjL
         gQVCNIs1QKHhNgD5cUX20vVDdTowABC6wvYG7moN+dfpeLqGr6kVL+gh/E2jnkxtRv1j
         DMHg==
X-Forwarded-Encrypted: i=1; AL+hErExs0LgILy9kSrHBd62gy8XTfYNfPvb5iu3A8hd7YBVQhNa8scLJfdkktYj0R1MN/fvUPs7E/jMflnNamy69g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAolDlO7c/BdLN+0q+n2VMQpICvrQfPtwL1QUMlH1Uy9MKOyPa
	AnbOPp3F0Ajx48ddhCbS8TmqjXHNp0pg5S5ZunDNzdso78lX5/F6orkmseE4S7qOsg==
X-Gm-Gg: AZFdTZdaIdeS0v7HUVNq2X09GuXvBSxDa6D2GhXt1Way8AIrdWl4vyuAY+rosfkG3zC
	Hs5in26IYK1eB+220aYel2q+QQnSHAnpp3O/2e7VfX3e6cXkM/ghC/7TVOrQzQ4oQFwo8336PSO
	B098jTMUzCQYcaftHomw+3DD2JPrWIdOHVJxs2/ujBylJG3libc5B1AlaOOgHt+gIVMbmi29qET
	fHBE75PhC6Fs8sqDKjbaV3nCdChMaURkZnlJ/SFvHusip0ZQcax8Vt8Qy36nEWt7AHJ51PvN/y3
	9RBmk2kvup5p6oJRBPKu6a29FBn78OajlyHWmtW0eILPRy5BF26aAivIIUJkz48Zu5TfrvxF712
	bTgzKtJSaCt0mWAHU04ez/lu13U7AmTz3kLzCmHrsfrQFsi9+JwiZNr8A0uXgOgB1j+c/BmKYNQ
	4cqr/4S9rGjKOOmr/u8JmXk+uKz85S5LjMWrGSvJIXfAYOsZmhHuLq9tO7M86WJOOIv3j4cTX29
	NQRP4NjeNJiQnJlZCbLsZgLwtkDdq+YgDyeGVGnDsUJovjeXlRpQ91obNPB7S+G0QS+K5HTIf+Q
	kjQplqktdz94IGyR23Z7aFkp3D3CrHIsqUd8JPUC+o0R4Wv1v2NPTM5TuSu2HUXEEiOT37EXzuJ
	CqrPEE7sJVpFQS4BgthW8vaMl2LoJZ1A+bDnUxkckGTdSDldk2ZL/QH+JwPDTOXOOqk4tZbCGaN
	dWyn4+2NEvbyzneYDhBjdxPfzuy2F02aug4+GHLmlE3KCTtKFXdcpjTUrmADn5J6wPGBeJBj13Z
	R4f7y3JS0rsslR2zigVaqhaiKn01LQchxlRvUSVHPC4AK7hH5rHa601BatrOk0mL7nB36zQf/60
	oik8nsV9XdqiXbWYnnNaBmB78Aos/HY=
X-Received: by 2002:a05:6402:4145:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6d2ffabd41cmr2124609a12.21.1797976508021;
        Tue, 22 Dec 2026 13:55:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:07 -0800 (PST)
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
Subject: [PATCH ath-next v5 04/15] wifi: ath11k: clear CRASH_FLUSH only after recovery rebuilds the rings
Date: Tue, 22 Dec 2026 22:54:46 +0100
Message-ID: <20261222215457.2646267-5-julius@bairaktaris.de>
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

ath11k_core_reconfigure_on_crash() clears ATH11K_FLAG_CRASH_FLUSH right
after ath11k_hal_srng_clear() zeroes the rings, but
ath11k_ce_init_pipes() and ath11k_dp_alloc() rebuild them only later. A
WMI command sent in between passes the CRASH_FLUSH check in
ath11k_ce_send() and dereferences the NULL tail pointer of the cleared
ring:

  Unable to handle kernel read from unreadable memory at virtual address 0
  pc : ath11k_hal_srng_access_begin+0xc/0x60 [ath11k]
  lr : ath11k_ce_send+0x114/0x350 [ath11k]
  Call trace:
   ath11k_hal_srng_access_begin+0xc/0x60 [ath11k] (P)
   ath11k_htc_send+0x188/0x3c8 [ath11k]
   ath11k_wmi_cmd_send+0xc8/0x2f4 [ath11k]
   ath11k_wmi_send_peer_create_cmd+0x78/0xe0 [ath11k]
   ath11k_peer_create+0x138/0x500 [ath11k]

Clear the flag once the rings are rebuilt, before ath11k_core_start()
sends the first HTC message.

If ath11k_core_start() or ath11k_core_pdev_create() then fails, the error
path frees the data path rings with the flag clear. The stations stay in
ab->peers, so removing one later, or removing the driver, makes
ath11k_dp_tx_send_reo_cmd() write a REO command into the freed REO
command ring. Set the flag again before ath11k_dp_free().

On targets that do not restart the firmware after the cold boot
calibration, the QMI FW_READY handler clears the flag as well, also
during a recovery. FW_READY follows the firmware start, so it arrives
while the restart work is still rebuilding the rings. Clear the flag
there only on the first boot, before that handler starts the firmware
itself.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 5 +++--
 drivers/net/wireless/ath/ath11k/qmi.c  | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index e29857a503b1d..844199edda2d2 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2299,6 +2299,8 @@ int ath11k_core_qmi_firmware_ready(struct ath11k_base *ab)
 		goto err_firmware_stop;
 	}
 
+	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
+
 	if (ath11k_frame_mode == ATH11K_HW_TXRX_RAW)
 		set_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags);
 
@@ -2324,6 +2326,7 @@ int ath11k_core_qmi_firmware_ready(struct ath11k_base *ab)
 	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
 		ath11k_mac_destroy(ab);
 err_dp_free:
+	set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 	ath11k_dp_free(ab);
 	mutex_unlock(&ab->core_lock);
 err_firmware_stop:
@@ -2355,8 +2358,6 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 
 	ab->free_vdev_map = (1LL << (ab->num_radios * TARGET_NUM_VDEVS(ab))) - 1;
 
-	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
-
 	ret = ath11k_core_qmi_firmware_ready(ab);
 	if (ret)
 		return ret;
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..a176e6498ec92 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3291,10 +3291,10 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 			if (ab->hw_params.cbcal_restart_fw)
 				break;
 
-			clear_bit(ATH11K_FLAG_CRASH_FLUSH,
-				  &ab->dev_flags);
 			clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 			if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags)) {
+				clear_bit(ATH11K_FLAG_CRASH_FLUSH,
+					  &ab->dev_flags);
 				ret = ath11k_core_qmi_firmware_ready(ab);
 				if (ret) {
 					set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
-- 
2.53.0

