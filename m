Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191769;
	b=Hic8/++czcf/+OUr2O7V4z7GgCCXO6n+ZxL3sTrHeoMPMkI+5Aem26BZ+xLTQTe2ZbJy
	 AFQVHGFJEF1/q3TlSNXCPXWTjOo0eEe36iSei8lHKjY5s+xAaiLYcDRIctgBdSNbWxrz4
	 vM6TynHwxcZUpfFcAtHUnikJLPMcrwVrnjLOOq+jut3UeSb/DxoxWbi5bSIUYVCFcJftx
	 AkYdItg9SrTXJXY9ipobkIWeTALmCOdsmmYkuAVH04sc1opfwKjWk9UdFZ1V9Yf1Y7oo0
	 s/d/DDvMMPgu5LzR6ky7hRUSIQMeSpg+P1sFW0ARoK1zI3j5qq4R6CtNiHnOM79cf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=;
	b=2aCuIvI1ND/YJGYLgxhfeA3/dE1FxdLOUBeC8BOscnA9Ua/9ML5I6SrZNqvO50UciiOL
	 ZwpxA7ns9xN2xzDn5BoWdA0oa3RJGe/5gcPXwYsHD60j6WDXsoaEhWCd5DxH+huvolwMa
	 35XEypcqlJAGdBJjkTuyk22gSGrQhBsRh8XY3HUteZZNzZxExn17J0WbK/vx30puxEMZZ
	 mGRP4k9TiCUbpk5Q+u6thAUns2zLAkFtwnwBMVZYx+OSoKqzojrqw0Z/FxrBhuASXsb0E
	 70rrfaIbgJ3cfm1/EniHWBk/8LeLkQH6hsVs8rR4z6Zs9v89HWf1TSc5sSFGIjLlwiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TroBQSid;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsl2uB3A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB494606A32F
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB494606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TroBQSid;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsl2uB3A
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uHN83686942
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=; b=TroBQSidEd2kROO0
	F8al93lQ4kImIyrRDj28nHNVqLkGTujLlU3v0EhaIWvZw+nfvL3sJXJsgTatEBDV
	IiPMmPTRM+CKmt7bO8KppDuB5hktzcGDiaVXjh2ulQ3Lh51MAT4eRxUAuDQZJ2tE
	2DM4B5y9n9HgBWiLKPBtNc8xH3bIm0owSH82OdwKz/ixnWHBNzs2xdKdYevF7zJJ
	FtGvu/v0NmgUihE3SiUawiUS71Sbs2FsRx9/7rpYkt+MNopvehNji5TS+Su+Zjuz
	h55A6QUWCca3YS674BLIWTUqthDVFpmIanHMUGLngRi4JJi/VGOjlbg6U+Xhdnvs
	8ifqfw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k09ywt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:26 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14801854eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191765; x=1796796565; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=;
        b=jsl2uB3A/IONS/sumsmO045KnUlOM76yRtgpsqxEk8FPPTlPYoB65dG29bLgz0IxRb
         0g+z6sLGD0lvhkw9TBDA8ikRtXsB5mr6qskaPekBgWilpvROsoknD6cNf/hBStwG2N+b
         veY7KjKa7ZTL9hXHp+g4KjHV1Dloz0rAxt/Lp79vMNQSanarU6jJHkT3pQRXPOtBzESJ
         HhdYm4796Zex50sEa64B/3VHIXrob3ex15AapwM90r6wnCMV0qqFJXb77SZzBxc3rV96
         NDPo6F2Kw9EfFzPQP8xGHl6AzlrvrOeSfXAycgGOUlOFRvvB67X3gy/9S+bv5MIJ4nS9
         FdlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191765; x=1796796565;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=;
        b=bZXK76BvC658mD32baWIjMEtp0dxhpyYQXjv99lr8kpbho0RuzHCvS7W25iU36QVG0
         eGPL+PjnhKGN0zZQzWkmjrUzkNsIsEmP5DwYCzFRoviYKiCyjzBMTaqR2MfqQ8xbqhH4
         uq7VhlBtZ4j0mBNGhnVIDc0bfOrZusQ51JcTGiz1i6ab9W6hOwrpi76G138yYNhFA3pY
         LJOqRXX8ZaQQTWj7bLJgT8XAHnyDld02KSCwGixvNpu2UZAS3lGj/Zdd91zD0S+o5p7f
         8pCDmMdjOnR5INhZvNRvK9SSsGiBAhsEX+6ucP786eNWtD8Fk1+uiKlox0xoNlwygq6u
         JjDw==
X-Forwarded-Encrypted: i=1; AL+hErFw92ACZ21/pnNnVJ75dR5oRxY/LucwXguG5bgk48KL1zwDwEdlMaB2NCgyAkCSOM4ftTcz0fH/vtpBK6KFcw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+84Fqv7JbXi4OO/jUPLn9gv74u2VZ0wwTCwqy/OW78pK5k1j7m
	lkSYOgwXmd2/GilpMja3h1H8YKBeiNacgTpnuCB3QyS1ZGxb3hPdFIQCO2uz37JLjTsYu7+COvp
	NWsgw4xDSyQllrFrPSY0zPGsDjlkrE9R2Xs4y0GVvzFevpP+flaQTySVYXA9kblxV9xuw9d1F3W
	i+vEaE
X-Gm-Gg: AZFdTZcUHgjcreYT8rB1J7EP4/IKVtUMsFH52bh4PeI24mQSLt4TjZdYl5ohtxvPoiI
	oiLxHKbay8cBUBgqXIgLTYAJ81YwM1Ug9HX/bFRUgLxTP/hpVpYJj6taGbDMHOXKC4djvWBoSVk
	tXbWTZEvyI0fAdOPqjnldRkHn1DUr/7OfYSMlBI9s0nqVLGvQM5aOfb2496RSg4OBgBdQUKPhOV
	OHtUPHNisDBxtEM6X0LgWzBiaSqQnOi6tikqelaNBea2iwT/EQbw6YDrWV/1CrdA1SpLOgjh/MP
	k8HBkaloX6xQw8YhSKiOOrIrCLLIxJMexu7czFJDdcY8Ri1r13vkYw93aF6+i4yg320yQjt3CSn
	uhzij+ReIPmFYAOQNdcuoimZLDc1mqnzPzgIPx1/RQy+WuJNTxpFBQm4LZgXY5FpBMDAB8xp/PR
	EcPxjCXMvzADgAZZ7Qa4FBmc+6
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr31883340eec.0.1796191765321;
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr31883309eec.0.1796191764709;
        Tue, 01 Dec 2026 22:09:24 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:24 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:10 -0800
Subject: [PATCH ath-next v5 01/12] wifi: ath10k: fix SDIO aux workqueue
 starvation in recovery detection
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=8263;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=Uqq4lKNLTpbnKoMbWpSqx/w//V7MCIBKw9lvUK4hsC8=;
 b=wR/9X+++K5IBYHM1b/2QR4tGK6wP+z5RKdYbBnUTgAxr5r8vPr7ZFysSzAfGa0I8d6wsY4sDj
 upUFztMu3xvBg7u6+lTy1ja12yvfHp11G05A7pnSZaNe6ByvmAp5QYd
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX28x6pih9YlWO
 0wQj0xhRAJCVYs/moP2+Pz+h2uXkMgnXXxDR9Mnw+glXFaLRmaqBOgJkwpbXL0szl2LYy9MFC+m
 NDPhOOIiZ+GWs/Vdys1p/s6cePTlZAuydPWsgoyNlRIAHnh+7TrbI0oledMUh9uVwRsXeKDjppz
 VhIVFl3Y09JtrAUf6oOFV70QJEMfXHKxqDzzZx5BJPqF7qtd10GaKFJfguKboVvrsNbvufMORIr
 tNLsU8R2B2jwUGhxQNq5m+fkskSsDJRE4BpT7Zsp3BlaWzN0kCADA2u1eNaNu+6HIQR74qtMr7T
 V30Flfq9fKa0tRtLv6VtPju3LAPknzdPe/yW1hASfPfAjjzFVlyKu3UORRafLhw0IJenTBqVkH8
 Zk/of+AFE7xjAFX4Mmgs7Wxss0o5oTd/rRU52kk47rO/JGugUTkoUHj4JjeheYLoZ3yC1FNHzV6
 HYR7KOjslxGq/iDISXQ==
X-Proofpoint-GUID: sgTnypGAFNKrggvT3HN-bWrpvEzHu_u9
X-Proofpoint-ORIG-GUID: sgTnypGAFNKrggvT3HN-bWrpvEzHu_u9
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fb616 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=R-HyCTxOwtzRwdezAWwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX5Nwoom+TJPmE
 ceShl//pLRFmct+FmYzmMnFXjwvRE7GbEDYMnjBqES3zBZz0eo5Xi3VTHK+p+EKAifOXW0VE6Oc
 nv6jhZ4Ml4iQBJ1i28ES+QnUq9/YhGs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Recovery monitoring runs on workqueue_aux, which is also
used by SDIO RX dispatch and WMI SERVICE_READY handling.

A single firmware crash may generate multiple recovery
triggers. Recovery detection currently handles each one by
waiting for recovery completion on workqueue_aux. On SDIO,
this blocks the same workqueue needed to deliver recovery
traffic, preventing recovery from completing.

As a result, otherwise recoverable firmware crashes fail
with:
  ctl_resp never came in (-110)

Treat duplicate triggers as part of the same recovery attempt. Use an
atomic compare-and-exchange on pending_recovery so only the first
trigger starts restart_work.

Convert the recovery monitor to self-rearming delayed work. While
recovery remains pending, the monitor periodically checks its state
without blocking workqueue_aux. Cancel the monitor when recovery
succeeds or the device is stopped.

The monitor is armed for every trigger, so ath10k_core_restart() must
also disarm it when the device is in ATH10K_STATE_OFF and there is
nothing to restart, for example because ath10k_start() failed after the
firmware crashed while booting. Otherwise the stale pending_recovery
blocks the next real recovery and the monitor eventually marks the
device WEDGED even though it is only not started. Clear it there, and
arm the monitor before queueing restart_work so the cancel cannot run
before the monitor is armed. This case was found by code inspection and
has not been reproduced.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: f35a07a4842a ("wifi: ath10k: move recovery check logic into a new work")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 71 +++++++++++++++++++---------------
 drivers/net/wireless/ath/ath10k/core.h |  2 +-
 drivers/net/wireless/ath/ath10k/mac.c  |  9 ++++-
 3 files changed, 49 insertions(+), 33 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 2aa18adb31cc..ab461aaf5c01 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2535,48 +2535,51 @@ static int ath10k_init_hw_params(struct ath10k *ar)
 
 static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
-	struct ath10k *ar = container_of(work, struct ath10k, recovery_check_work);
-	long time_left;
+	struct ath10k *ar = container_of(work, struct ath10k,
+					 recovery_check_work.work);
+	int fail_count;
 
-	/* Sometimes the recovery will fail and then the next all recovery fail,
-	 * so avoid infinite recovery.
-	 */
-	if (atomic_read(&ar->fail_cont_count) >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
-		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
-			   atomic_read(&ar->fail_cont_count));
-		ar->state = ATH10K_STATE_WEDGED;
+	if (ar->state == ATH10K_STATE_WEDGED)
 		return;
-	}
 
-	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d", ++ar->recovery_count);
-
-	if (atomic_read(&ar->pending_recovery)) {
-		/* Sometimes it happened another recovery work before the previous one
-		 * completed, then the second recovery work will destroy the previous
-		 * one, thus below is to avoid that.
-		 */
-		time_left = wait_for_completion_timeout(&ar->driver_recovery,
-							ATH10K_RECOVERY_TIMEOUT_HZ);
-		if (time_left) {
-			ath10k_warn(ar, "previous recovery succeeded, skip this!\n");
-			return;
-		}
+	/*
+	 * Pure monitor: only ath10k_core_start_recovery() starts a fresh
+	 * cycle. Bail if there is nothing in flight.
+	 */
+	if (!atomic_read(&ar->pending_recovery))
+		return;
 
-		/* Record the continuous recovery fail count when recovery failed. */
-		atomic_inc(&ar->fail_cont_count);
+	/* Record the continuous recovery fail count when recovery is late. */
+	fail_count = atomic_inc_return(&ar->fail_cont_count);
 
-		/* Avoid having multiple recoveries at the same time. */
+	if (fail_count >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
+		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
+			   fail_count);
+		ar->state = ATH10K_STATE_WEDGED;
 		return;
 	}
 
-	atomic_inc(&ar->pending_recovery);
-	queue_work(ar->workqueue, &ar->restart_work);
+	/* Recovery still in flight; check again later. */
+	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
+			   ATH10K_RECOVERY_TIMEOUT_HZ);
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
 {
-	/* Use workqueue_aux to avoid blocking recovery tracking */
-	queue_work(ar->workqueue_aux, &ar->recovery_check_work);
+	if (ar->state == ATH10K_STATE_WEDGED)
+		return;
+
+	/* SDIO raises several triggers per crash; only the first one wins. */
+	if (atomic_cmpxchg(&ar->pending_recovery, 0, 1) != 0)
+		return;
+	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
+		   ++ar->recovery_count);
+	/* Start a fresh failure budget; the last cycle may not have completed. */
+	atomic_set(&ar->fail_cont_count, 0);
+	/* Arm the monitor first; restart_work may cancel it. */
+	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
+			   ATH10K_RECOVERY_TIMEOUT_HZ);
+	queue_work(ar->workqueue, &ar->restart_work);
 }
 EXPORT_SYMBOL(ath10k_core_start_recovery);
 
@@ -2655,6 +2658,9 @@ static void ath10k_core_restart(struct work_struct *work)
 		 * or if the crash happens during FW probing
 		 */
 		ath10k_warn(ar, "cannot restart a device that hasn't been started\n");
+		/* Nothing to restart; drop the stale pending_recovery. */
+		cancel_delayed_work(&ar->recovery_check_work);
+		atomic_set(&ar->pending_recovery, 0);
 		break;
 	case ATH10K_STATE_RESTARTING:
 		/* hw restart might be requested from multiple places */
@@ -3769,7 +3775,7 @@ struct ath10k *ath10k_core_create(size_t priv_size, struct device *dev,
 
 	INIT_WORK(&ar->register_work, ath10k_core_register_work);
 	INIT_WORK(&ar->restart_work, ath10k_core_restart);
-	INIT_WORK(&ar->recovery_check_work, ath10k_core_recovery_check_work);
+	INIT_DELAYED_WORK(&ar->recovery_check_work, ath10k_core_recovery_check_work);
 	INIT_WORK(&ar->set_coverage_class_work,
 		  ath10k_core_set_coverage_class_work);
 
@@ -3806,6 +3812,9 @@ EXPORT_SYMBOL(ath10k_core_create);
 
 void ath10k_core_destroy(struct ath10k *ar)
 {
+	cancel_work_sync(&ar->restart_work);
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+
 	destroy_workqueue(ar->workqueue);
 
 	destroy_workqueue(ar->workqueue_aux);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index dfee432615eb..e8fcbef38ca6 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1207,7 +1207,7 @@ struct ath10k {
 
 	struct work_struct register_work;
 	struct work_struct restart_work;
-	struct work_struct recovery_check_work;
+	struct delayed_work recovery_check_work;
 	struct work_struct bundle_tx_work;
 	struct work_struct tx_complete_work;
 
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 8e604697d6c2..c224d3db10f6 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -5427,7 +5427,11 @@ static void ath10k_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_work_sync(&ar->set_coverage_class_work);
 	cancel_delayed_work_sync(&ar->scan.timeout);
 	cancel_work_sync(&ar->restart_work);
-	cancel_work_sync(&ar->recovery_check_work);
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+
+	/* Works are cancelled; clear stale recovery state for next start. */
+	atomic_set(&ar->fail_cont_count, 0);
+	atomic_set(&ar->pending_recovery, 0);
 }
 
 static int ath10k_config_ps(struct ath10k *ar)
@@ -8170,6 +8174,9 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
 
+		/* Cancel the monitor first so it cannot bump the count after reset. */
+		cancel_delayed_work_sync(&ar->recovery_check_work);
+
 		/* Clear recovery state. */
 		complete(&ar->driver_recovery);
 		atomic_set(&ar->fail_cont_count, 0);

-- 
2.34.1

