Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971614;
	b=Irih2KhQgYnVZ7qccZ586DNwa/Q3jzFuEyVG++AgSnsecNjPwVFmqV0PdpA8d6SyYE3C
	 8A0LQeQrJnbGFTYrJDNMeNQ/sHWbOmqw7XxPXXyVE+khCBHXXJc2ety8aOazT420wB4aR
	 EflySFLPtk9Si5B207ewpqupgTnfYURnKwhtzhy/5KNnJoD6rupWYW3bkGiPIWIOcONeY
	 1824t0OANRu84HV2HOIAo4/3FuISb8Iaom/OWO5P8YyUHqdvd9SB6vuN8lEQxtTv2k3dB
	 XFZLSAA9Ie3LnI3Anp23dzMRbYBEB4xcWhBvO6qSIj5P4PEJAgzs7me/1AjPDyI7mGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=;
	b=S7/1SgyDkSwJCf3bpHTQlHt+zSDO8avADC1wXBKLR5+YZBk1atE+CK3fUJdtmZeiBjR/
	 NKLKASO+8Mgu181t9vfvmHRQWfYoPj0G0lHjTlmMlzjiv5yEH6yczC6eA5Mz2eIG1dzWY
	 c0ITdYt9AGYmuAYjwQbTCcm0sQwEYp4HJas1/1OG2g9xuAv/o8EONCXdWSirAhppuxbR7
	 8W5BBCA7qsEa9AWjNNUwR2TWpwH9yhPHo8lyeWwmdqX/QKS9o3uHyJn17I+syMpQvyY9r
	 8losGPHMn7PMf5e2v2fmaPokwBoplhtHdihIJZ0mT8gyluErGO3Nk0KEnRU0k1EafUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lny7EBDu;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF214606A33C
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 20:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF214606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lny7EBDu
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59f8a10782so45301466b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971612; x=1798576412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=;
        b=lny7EBDuQi6HRrp3aKyfx2o0BOMjSys9dR3IcsbC9YGK6CkQnE6iX5vZTKfXDPFU4P
         3YlfUO4init8aso47JgMS/lBLLMKbJkXiekJIWVHJblBGOpRIl878u/Gb5zf9CeeLDXt
         qURN2lI+ial6YZ/fUMMTtUwJrQGgambsPF+5ZVNTikAq7Mcni3z8CopW8Rs39WfMYsUW
         H0vx70bv5/dt37S2QSovaCi9btR3MVokc4ysifcTMc6PDoq2Idpe9yo+eiVr7DmyqeEp
         PCYzXwaeZltlcCrFi6Y2DcRMvs4jHSmfyh1BGr9lwSGaD300h/CmmHBXA3FpSkLhWkko
         +jPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971612; x=1798576412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=;
        b=wMSmKTnJod1TvxXNUmheXmy0+BB8W1GNSeqaVTjOqfdIGEtqjbHUdVxtjfu935v+Wu
         BHipC6l3SMQPgCU8dFHk5SwgPYH2xH+YdeUKOQr6zPUTErqWN+kh+kgUhbG9RuhrmgL9
         M4WfyAh8Vrj5HEzd9XNN3NvtGIyDzVL8keofyV8W7pKwnGK4nNSccPH6YQGFZkNWbvHb
         XRiyclThze9Rhs0Pa099RKlqiMimTR7wDQBhruiF4a3quDJrPvFKrLv6T0LtCt1Wm04w
         QIxCmQl9rTm3ql8wsQY9Ug5QDA2aNab9nBJ/uXypBnd8XG89P6VjqNZDg5IUowSCCXUe
         jkdg==
X-Gm-Message-State: AB4q+uFrgNvfkthrfrF+YwPA1+VNkIdXhhas9tXA9VCgljyDoaXPi0Qs
	0+91upqI0I5F3p8lPwPE122EH0arhGZ6JOLmHEs23+sw5a6crokNT0/OEvVXBQX9UXbmIAU6O9z
	Thz7Ak3ha
X-Gm-Gg: AZFdTZcT9bK451xZMWhQvqGJv11nzVyT4wdj4a8raHr2Lr1i0v+Zx1ytk/ELmzl9HDx
	QALmAgNPpGSgP/0zr0TypcCQKa/fXwObF39wlvUc++LcY+wuQraiydoHGdHdhtm/da97rti7eK/
	Q9L0B1IHh9Ag78c3ktCWBd/jf2qFdxP/N9Kqb31AWaWskYMTVG1T4VCxOMUiG3umLIAztLo2C13
	zIjW53h4KvKCRwZatlMqWyJ9WoIOi5pRT/AJwQN/Mql46UtdCTL8lxWWMJSQhxSQLOcrP/jGM8D
	Tm9+F2lklLvMjkf41rg0q5n47piNy5Jj9h5cSEZORdVk7N72sL/QWj5EtqpBtmcCvL3j8pTafEo
	FmkI0nsGnnvXUN64VPFZtjeruWF21acWTTYGSYHcqGN1Wrt0T2veM41oWElLsZ4jW+d+3iZgCg/
	mygW/mJgCuIcfsf4xfhaF76RSGSLA8+GPvwe2SWZjavvVLHwpbqsxESGsybQZTjaKO73sa/zl5G
	VFb8PDit8e5O/4NORMcyPTTUvjq1gMzjlaCZNYuYKKfQRy79UWeYsqFL5ydYE83zJXKLaSKqF/5
	mWYwyMNjqz+dGsZkCLzQNC3VxE7tYMhQVJ7teoql3awb/XpLJ2HJRGhlXw4LutSOTRAs6P8Xarp
	qARXPM6DaH529kVNz99sISK/Yo/LAxpw2CN8a1N1dyqxewR/TnntHmTU1nDf4aj65ir4FCPp9kd
	qyey5PobCq1upPShmSHVNfFFUnJ9iB6FAbWgC3zoUc6fqDPV4J6GpZauin0p5ZPU1PAHZJNqFIp
	TBhxkcdRSxgbCK4AqjlPJ+0NRzuu9kJY1XaYLxQt5ISCh2eNHASZeBTP/5UsQaFMqQ8ft9nY8+r
	JRyz8XeINXZV4HZEvbU/3N3bFmxWaKufZ0AVWTWMkCvPqfa36Wj7
X-Received: by 2002:a17:907:728b:b0:c55:dc4a:c2c8 with SMTP id a640c23a62f3a-c59ea8258b6mr220371566b.38.1797971612295;
        Tue, 22 Dec 2026 12:33:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 1/3] wifi: ath11k: skip unknown hardware modes
Date: Tue, 22 Dec 2026 21:33:25 +0100
Message-ID: <20261222203328.2715260-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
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

ath11k_wmi_tlv_hw_mode_caps() indexes ath11k_hw_mode_pri_map[] with the
hw_mode_id the firmware reports, without a range check. A firmware or
board data file that reports a mode above WMI_HOST_HW_MODE_MAX reads
past the end of the array, and the result decides whether that mode
becomes the preferred one. Skip every mode from WMI_HOST_HW_MODE_MAX up,
as ath12k does since commit 1e9b1363e2de ("wifi: ath12k: avoid array
overflow of hw mode for preferred_hw_mode").

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..8dddba877aff1 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -4776,17 +4776,19 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
-	i = 0;
-	while (i < svc_rdy_ext->n_hw_mode_caps) {
+	for (i = 0; i < svc_rdy_ext->n_hw_mode_caps; i++) {
 		hw_mode_caps = &svc_rdy_ext->hw_mode_caps[i];
 		mode = hw_mode_caps->hw_mode_id;
+
+		if (mode >= WMI_HOST_HW_MODE_MAX)
+			continue;
+
 		pref = soc->wmi_ab.preferred_hw_mode;
 
 		if (ath11k_hw_mode_pri_map[mode] < ath11k_hw_mode_pri_map[pref]) {
 			svc_rdy_ext->pref_hw_mode_caps = *hw_mode_caps;
 			soc->wmi_ab.preferred_hw_mode = mode;
 		}
-		i++;
 	}
 
 	ath11k_dbg(soc, ATH11K_DBG_WMI, "preferred_hw_mode:%d\n",
-- 
2.53.0

