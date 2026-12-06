Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598295;
	b=jXYdg4sFUw+bszVM7nLrCFN9OoqMH7Kelm/ka+pW6ohF/DbhvjyBCynIQKpN0BJq6Qah
	 8Cf0WJefEWhQlecn/JnYOspamNfLaEauFCRff0kdN2BpLBHhwBcsYHZoDuuFk4JDnyrbK
	 fFemFdamBLvrbhtNz2J5NfB2XfFx1DuR+/ECYyjBJWyCPbQsANny1oMFVSUR78+TjE0X/
	 aj8sVk7ZuBISocmtrfOubBldKM59zw9PZMp5bJPjncuGYHNNq0S+EW7fay9iiiPirw8Fu
	 m1v+fyZXqIFxUIncJ7ctn5lx6g6aMuMpf9nAqdZT3LmHuAHfo9IuF6mTNXy41ZK8FVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=;
	b=nnTH3JQp1+zcj2cUgv0ufcIFnZESRrl839YSRXVAcR0a36vTuyEdyDCDNWbb38k9zNmc
	 XCNsW0lfs6PsrXh/QDxQ/qtphfasOQfdWqD/f2M7JK4mtMccnGFJFE7j13sAwp2SA/jJU
	 /maG/YUSB6zWyeVbbe3O/Z+/AjIF2mLIllH8EXIDyI5qfSEEY7PkvA4ibTMYaxyvHq1YC
	 vhVsABrlVcfSvlpmk32XoisLKzWoVxDtHta+j8afl0yF/pRbjtHn+PU4EVq6YDtY2WZGg
	 CT2oubPikQikRJmX3xfRE3bnsAHPWqfTsHBW9JkrQx7E9ICrV3WaVHVvysZklD1nqHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VZUhZH1B;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2352160A3828
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2352160A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VZUhZH1B
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5272b99fabso173846766b.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598293; x=1797203093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=;
        b=VZUhZH1BbQ6XGW2auEJjTemfVkfR90VppNMnJM81QZ+FgALTrN6saJPQCqu1+jw+jW
         PYZhuyhhoVPwIhXjl+EZr21UidpHag4rIDsLiEsciiUyrLekXoBb69ptRY9vDaVRBhl0
         9L/6WCYRxNnUTdLEh6SV2aYX8rJS6Yk8X3YKP+idQPqJyfNMD1g01W965r7ECnkCsVB9
         QBtHEIH8NvK5DboBko9zKvIeeWpJboBXD+EBc//++DN2PUAoJ4NQDfmddJTX/g6QQye/
         2isXrPVmriF9PtFerueopgDco61Be0zEKkuntOgoJp3uRFt8ssquVrtQTzY1o7eh9wJ7
         428Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598293; x=1797203093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=;
        b=DuEYhAvn9qoOOTpjkpkGZ7uCQL8GMDw1awZI5hrbnI1I7j7qLzlIjSCtf/DmNX8g1W
         TIOKX9YjxYont9ebZJpFLIF9FB5FtaePB4YmqEIBbueJv2RXfEHtEWf+cTePoqZY+uCJ
         JLfL079XypMhUfm3rCwIBNe5NHErNiJdMl7wJ++4MpDnRTSbRIAYQjTkrVgOAWCX71d2
         GMjKiVP4Ka7eiv6va9IJG9i1NhvtONn9eRUHBH4L4Cc4TW3mq45dYEvh37/rE0UptgRl
         SPf0a4khasrTtqknGTbieIPSrVpMTJlcUPIMYMQDsjlDsF2CGJXRV2B8FIwn0RxRyMij
         lKUA==
X-Forwarded-Encrypted: i=1; AL+hErHv3E6hTMdNXrKCRCM6khMYeyptIesNL1xBr9o+dkNfkWbUlp8YtYnl7HysnPryaavxRpghGMagCL2lFeRMLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/YX/2YVI0wouQ1Khks7BsMZMGMdIfuUdFt+UtY6vs6il0N0mt5
	D+CXh/ZJEgbM0B3TKuEbgPI6WbU2pIqElxyO6RAqWi86m70oc4NvQv8X7sRNqPl2ng==
X-Gm-Gg: AZFdTZf5lpccuxrmT9o9hRkgdYIwVLbETHpknGZOvJh6QCaoIIu63JC2TLsZf9d5Aie
	C1EFMTs5FkpTyvy5d18WTwyBTZFjLMcyhAL3bZlk06lVB/KfFa21JV2CmXTJbnNil9BazQ2DuW1
	bkfyEcj1nHMPQkbCOapABjZMhCFTFUx2mP4PnUerLOQxXOWaUIpx783rKrZZZhbvtgJ4laMfANv
	0cXiE96l4YbYuesGMbuWLHQ1kC78oZHGfUpp1vp7WtB9aH0nyg4Qde/ymn1H00AhwrefW0/d4HO
	9wTCtkyPyHf1fkKsOv+hSN04RfP2iTOlrk/gKK1f2DmKgP1tDplFicgs+0V7efmxt0EwYj80Psw
	Vx7WFL5rIxJQ7eoVX2cKoYiX/ByAUKqdrM7LeAeCN9W/or+E2nG5hBG7vV04N4424AwYTJZ0o8M
	6/XNKY97Jbr+lBwwAKv9LNSkUzeshCaCfqrt1bHo1utLFj6RvmlAkTBpop45Y7SWS2tMZQivKYa
	4y6L8ZjHJbPcJxXXFDlFXrGONRB5gh43vqAUPIM6v+szU5YyN7b5OGzrSVAl1KXhcSMBn2vwdvO
	ldv5FmyCO/i6wWjPOSVnxJZ8RVAkXtuxXcdSNPirXbnqRPdW50Je7nbKjcepFHxy7lqIUqC3kgH
	nzzs/Q8TzDaIi3jFXZtTdnbkwZaOPIZqOSI7D8xv7XbcYQ5N2jw86IKaXvnJcDPW8JdBioVdxOH
	XP9V9e3zxue9wh9n5K+SDxTBiLYg43m9re4jeijnwg/yfsr1jZw9OdN8gkgEnwFtbLltsdiGBhs
	o5rBBP23AqEVgsPyKjqwa81Tp31DULVeU2II3WYNOdWO5uvktR8oiZmDrnKfPELEb9k7pYl2IPE
	jTrgD5Lum9QjHRpK0quijtcMeevrL4+MyaXwqLHfqTk=
X-Received: by 2002:a17:906:eecb:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c52622437dbmr515485166b.29.1796598293486;
        Sun, 06 Dec 2026 15:04:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 09/13] wifi: ath11k: clear is_reset before a reset ends
Date: Mon,  7 Dec 2026 00:04:32 +0100
Message-ID: <20261206230436.620621-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath11k_core_reset_done() ends a reset by decrementing reset_count and
completing reset_complete, and only then clears is_reset. A firmware
crash reported in between queues a reset that finds reset_count back at
zero, does not wait, and sets is_reset; the late store of the ending
reset then clears it again. The new reset runs with is_reset clear:
ath11k_mac_op_start() does not wait for its firmware in
ath11k_mac_wait_reconfigure(), and ath11k_core_restart() treats its
restart as one without a reset and never ends it.

Clear is_reset and fail_cont_count first, and order those stores before
the decrement with smp_mb__before_atomic(). The atomic_inc_return() in
ath11k_core_reset() is fully ordered, so a reset that sees the
decremented count also sees is_reset cleared, and its own store wins.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 03ac3cb098301..ed6763a0fe432 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2573,10 +2573,17 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
  */
 void ath11k_core_reset_done(struct ath11k_base *ab)
 {
-	atomic_dec(&ab->reset_count);
-	complete(&ab->reset_complete);
 	ab->is_reset = false;
 	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath11k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
 }
 
-- 
2.53.0

