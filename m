Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976532;
	b=mNAut+JOHC80hTEj+A7bhECPkiWnPP2J/NJqeS4yL/Bz0aPSCyeGx7UBUC+NOpyFJ7Xn
	 uoIfoeflnoomrFOOnW4geuMxRoItB6bPprB5BEPGTs62TMcXgWDmnV6IYz1qLtUjLlaIl
	 RXUbu2HmdqV8YnuIY4lkiGsPjXH2HA7o9MtEgmwzjlF67XGXUG5d6lbel/T2j6VHzrdbq
	 ptNSWfiVMyhfRM1ol1LMHFqCsC6tbV046tZftt1mT0wgPY09w2lxJPn1+J+hIVOO/tTOs
	 aAsVGAgdXB/2wR4amlSaeodLn7nUa+Uvn3r/DDekQGobkt9IO852QKe+f/V8Wz9ldmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=;
	b=vzS45CzOQWd/F/KguR+0k0NQaXlSLaqu47w3Al8HSlcSB5GzRmv6EalgsAdBEhbQxILX
	 WrPxWCr8RPYA57PLdigFdHlBSQBPXNc8X/R7Wid0+CCDwzkNrToVbPc5hIH6SCbu+wCJF
	 Le4yNMFUXN8lIP3SdWFaGzLkEVFMWR3HiMchSY7Lbn16w1IL5jTiuU28LN4Gruhe/m8Zs
	 wyq8693amJGdOzeFy86L3mwWw9SQ7iGmuVruLSsDywyoPgyQsGugaUqCpFa5gnpRbikn+
	 yRNJzNdBkAKkfY+RpcOfNJzfWM0mSh+33y1iL2nw6mPly6Z4NvtWT+2CaCFwBitAuUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="Zfh8Pf/O";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49217606A685
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49217606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Zfh8Pf/O
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d20e63de73so1252741a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976530; x=1798581330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=;
        b=Zfh8Pf/Oruh2Ipb+69VVBfns14MtmxqiA8KaPrx8FFBYIoapI+R5CtMiZ7ZDJLcXKW
         dNjIv/uWe5Lc9eJsjxThw9FcPZ0Cw/JLOVLyR9LCjm35MjCdNZubwLhkG534wjduIXOp
         6oDxJB2syoQju7YV6c0RfbGwcx2j2j3VOq5wUC1SR00gSqswZIkFamDfvo40Z0+Czcdu
         2HdbECmKOdaMDUPi7BNYqdgqrir0OX1c7SMIG34iNvxNGXwVh3FKjrZYyoQYOdpB4BWn
         QnkMIm6RwUSnHMWgvwJLPNndgdZ0Lk/I4XhIfymqZOmFqRoZLQ8CP14I1Drfk6ifFtcP
         FFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976530; x=1798581330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=;
        b=lg2pQRXPSXzRLOr2fdhlb3qajRRMipuFQbhtPzojR6g2aG9hM81gG6r+yxrf6ged4c
         wCF7MU+blpMdWREB1d24IC9zf9BLNbhnMZgZYOwoJ0rgbcxDe1kcN995DD8Lhtm7ARy7
         kCPtWswN7mdVjBM6K2+fDrsha3udyw/tnK3gFElm9qjI8LFrPvoasukLT1q02bUpfair
         e/2L0LefQi5vE24ghaS6QwCy9fIBaTg8E9w4KiLljMyXK9c4sMtHOGI7stGUtdN8sEyE
         J6NulcZS9ltfE/Z6NX/VmZMFIuuKkqtEEk4cXsNAmTzpYyC1psvxLNgcibPWJ/CLdFcl
         OQhQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ1YiAItSqKNX0PTjl23IsvaDOVbntXtBIoCghlkmjww89I0ki/ahs66A4CkcksE/emdRZbrDtVaIAQLRwEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4RQvSTgOfYxDpQzVN15aaFTrkaKcrgp86I316LrIip9BuOR9N
	teUKV+AycMszquXRNRCY2SA/kKvS9xeOVF2py8YknWBV5oX+v47GWd9bEXOakut0Dw==
X-Gm-Gg: AZFdTZeFCjAOV6oOz3gFSg/Eq1QevzqZToismyJM/LMUUMdq9bxQni1tdjEhqjRRwwX
	UAwpI6qhA+b7Sv4ZmgbWnJi7GLO+VXR/+8hgLQAjulOzTZi2n2oGvfObj+6jY7P8gJChzD8rqkG
	K9icAp++UGLtUejf/BsONffNZ35b5H5iMbzstV4D4mH2lqsp2kMReH5VsWRMrjMDMKmuVIcSas6
	Bhkp6GNZKmMXKzBT2YI/1lM48D3lFiKDAbhBA/0P9B3ULmAIzevPFuztn1zgGAhBTEFDT3zvoBO
	UfZzJQvZgErprdxm66NNXg8LxDQ+juOb42JZKVWcxIpz4Dp6L7UTa9aApM5aMGxjKQFkhCvQOLI
	5WCrcpeUE/uinFU5q+tAROzahFdiu1a2Lc/u8dGIqiF8nWlf+gR/n/FCxUsg0BNGigOakLdA00l
	uhATZrKuR/HgK9bFRdCxUw0WAo4o6WlkEM33uB0z4kXPn4OROJTAFGV46vqmIBOi64KwXPZhf9r
	EHfUrYjNaH6A0254Ohh4lquqd/h14nYmNCkV/zVjjj7ZOOKsRzmPO+15ZWCWlMrUsY+jtWw9H+/
	dAqUS78jnxHnZP5TS4Ozf1Hrp/xKJimP518IXM7xNiWskObkNNfCc7fVDMK7fPXFDRyn/i9fY1J
	83wdKCcdtW0QuoEETf+uEOaZD2bUva41dh02Fhnx3ZThmSVG0oGv0g9hx3DccfPbMCNrc0Kwnfb
	pbSNrCIJ2zBncnLMj1Yb1CbcbZRH3WGEB9B7RmxsLNXURjQHTA9YMf1I+aL6Ox9fIAb5c4q8aP2
	HQkYtJlS/VhKlqen4Kwn0uuGIjGbMP3ksX/JhVPLrrtuU8/IaL5syKEh9dfPpzdem09jdInsyZV
	9twGB+JrDE1qFWw6vvLnYQt5xBTv9/w=
X-Received: by 2002:a05:6402:c51f:20b0:6c8:e6b9:643f with SMTP id 4fb4d7f45d1cf-6d2fcc6147bmr1436825a12.3.1797976529531;
        Tue, 22 Dec 2026 13:55:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:28 -0800 (PST)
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
Subject: [PATCH ath-next v5 15/15] wifi: ath11k: stop the work of the old firmware before a reset
Date: Tue, 22 Dec 2026 22:54:57 +0100
Message-ID: <20261222215457.2646267-16-julius@bairaktaris.de>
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

ath11k_core_reset() powers the device down and up from reset_work on
workqueue_aux. The restart work of an earlier firmware crash, on
ab->workqueue, can still be running then, waiting up to
ATH11K_QMI_WLANFW_TIMEOUT_MS for a QMI response or for a WMI event of
the firmware that the reset takes down, and nothing ends those waits or
cancels the work. Once the firmware started by the power cycle
registers its QMI server, the client points at it, and the old restart
work sends its requests to that firmware ahead of the firmware's own
start sequence. The same goes for QMI events of the old firmware still
queued for the QMI event work.

Before the power down, call ath11k_core_firmware_going_down(), which
ends those waits, drops the old firmware's QMI events and waits for the
restart work and the QMI event work, as the AHB SSR notifier does
before remoteproc stops the firmware. After it, start the QMI client
for the next firmware with ath11k_qmi_firmware_went_down(). On AHB the
SSR notifier makes the same two calls within ath11k_hif_power_down(),
and of each pair only the first has an effect.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 9b04d4054b348..c97d6a2afe106 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2507,14 +2507,15 @@ long ath11k_core_wait_for_fw(struct ath11k_base *ab, struct completion *done,
  * ath11k_core_firmware_going_down() - stop using a firmware that goes down
  * @ab: device
  *
- * Called by the bus before the firmware and the hardware it runs on are taken
- * down, while the hardware is still accessible. Every wait of the firmware
- * start sequence ends with -ESHUTDOWN, no WMI command is sent, and the
- * function returns once the restart work and the QMI event work have
- * finished, so neither of them accesses the hardware afterwards or talks to
- * the next firmware. QMI events other than a server exit are dropped until
- * the client started by ath11k_qmi_firmware_went_down() finds the server of
- * the next firmware, which clears ATH11K_FLAG_FW_DOWN.
+ * Called by the bus, or by ath11k_core_reset(), before the firmware and the
+ * hardware it runs on are taken down, while the hardware is still
+ * accessible. Every wait of the firmware start sequence ends with
+ * -ESHUTDOWN, no WMI command is sent, and the function returns once the
+ * restart work and the QMI event work have finished, so neither of them
+ * accesses the hardware afterwards or talks to the next firmware. QMI
+ * events other than a server exit are dropped until the client started by
+ * ath11k_qmi_firmware_went_down() finds the server of the next firmware,
+ * which clears ATH11K_FLAG_FW_DOWN.
  *
  * Context: process context, not from the restart work or the QMI event work.
  */
@@ -2672,7 +2673,15 @@ static void ath11k_core_reset(struct work_struct *work)
 	time_left = wait_for_completion_timeout(&ab->recovery_start,
 						ATH11K_RECOVER_START_TIMEOUT_HZ);
 
+	/*
+	 * A restart work or QMI event of the firmware before the reset must
+	 * not talk to the firmware that the power cycle starts. On AHB the
+	 * SSR notifier does the same from within the power down, and the
+	 * second call of each does nothing more.
+	 */
+	ath11k_core_firmware_going_down(ab);
 	ath11k_hif_power_down(ab, false);
+	ath11k_qmi_firmware_went_down(ab);
 	ath11k_hif_power_up(ab);
 
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset started\n");
-- 
2.53.0

