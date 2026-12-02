Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191768;
	b=uBFttKMsomd8EmLXWl0Ag5dGBiiJQCvn7Y/ZVv8ajlXqzZjB/7Fuz6JTBZ9c7/vxGvi3
	 Iu9D53sz8vPBOHM7bWWTqUpKxPEkj6HFKViCCQNdeZvYM8vkt0OuqYMSz/YAiq11G+Nq3
	 MpNLvMAKCdg75XzAgI7CvbmhbKqDsjBWunncNqFbl4R+abHGCD9vCHfTt7B0XsmcudGUh
	 G7iBLcMqUyMebryuIGkEiqkg+Y42imHb6WwHFI907gZhYsJYzSw/f0p7zKUgy0qVXkDGH
	 9aaG4Bn+3G3Xh7fAWMCjzWHQAdL4U8xq7j8yAchNIQ8+xLxYXlH2/64Q6jHtUFvI0eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=;
	b=G0ZSX42aXc0JGPvm2YKRliDR384w3vQc/slHQPTNph6jF2udyydN9nQ8CosmVNzEU3zv
	 oPNiL3Z3i1qKnY86tB9t7kRTuzVTaxAgkFoWq6C7bGVEbWutqVLLbPN8DzdHILVwyi5Me
	 fwWpl1we36HwH3gZIb8dbHSNj9dI4F7qMUD4wyM+cBzvyo+TpiXBUWHBvdU77LdRwTuT/
	 IVhEnNWqWSWijtfek/VJAv9hFGwkaFrZtTbQR02dRgfGBf57oDfUgtwDd+6djoFxicDAF
	 /qYF9BLWOM4dCknxN2CDg59H4iE06F2pEJKxwT68V8qpG+CDc1INpXsS97zbiex1zfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jWq5DxLx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YVm7/4TH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD77A606A333
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD77A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jWq5DxLx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVm7/4TH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uCDS3933127
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=; b=jWq5DxLxxlESxXku
	sVnhxmqxj8jS2DZCcs07eB5zR7/IxoB8D3G3XYX2/vVEYJt0pUBIqAf5aMsLrhw/
	sBtZekPr4emwbzCTBC5ae4l9IVcejA3WUHZTMW8N3SLrbSqhu/Z7/NeuXnOaIInO
	g160z7hYny6dEZZPSFhxhlAFC1DJDuts/mzRutRieo8rWaMnJSspGq/W3BSatxLV
	eEjFfADXOtU4kKTbu+h4DHkIfkw/hi5L4G74ZEGMV6Ov2GTkX2r6lgaRKNo7zGwF
	1wvPWx/fmXN2Dd5llx0JgPLD1/F1Au54IgILYgdx+b57mcJ6o6qPs9acn20ciK/8
	6tIJZg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2dh2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so12343596eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191767; x=1796796567; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=;
        b=YVm7/4THEZUxp9pg1EL0pECqCF2llpzFLNcCTIuqPSS6FFjBA1AWKGTT8jAKXweqaA
         iwGYXmoRPy4xiynomqCFiq3eeK+hhBeINZQReHVtmF+3LM+EYjkbKt9uWKXk3bjqau+G
         PydJ4NAJ9nJWsIzE3sBb7o9pVT624ALCSH7bTDiG8Vd25iKSz8IUxb1E6g2uBJ3bfzvD
         qJLipD5R7t0bix39JOh95LBqtqU+tw801H3zp5PdciukfQX3oA5gUDHA7i1/wD6Qtkbn
         SNDE8dl+FzAj8tFA92LaprubdR2cbQPvKprWP0/vsd6qBxQu8pcwadM3qDx6s54iV7Rr
         USVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191767; x=1796796567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=;
        b=LQt892bl/fHETRLxHVERF0u6Df4Qn7hvzVoP0hl6NaHLdgwho6a3E1WD96LaiOM2vY
         zYQk9WoeeY5w1LucqMPlzDIHEG2bmuUbd94yzn+oWz/H83lO/GoqSADwOpaNaMXeml2y
         aa5lQAnR3YWox3kEIlJ5nV7VxxT5jEcqcsuqGBJOxQMoLIkyJbk34NOy4Dk0uA0ss5bJ
         Rm/xJiKqKTUFxOBTkYVrEvqvEYNQEKpbJZ0ImmuQgX0B8Pa18eQqHSgcLGPPPiHEzGGq
         ggqIyFCkHZyCqmp51EerxvMd+m0rr16WayUxuB9UsWX9lftSJXvMp9naW1axyFYedrOo
         r8Xw==
X-Forwarded-Encrypted: i=1; AL+hErEeX9i3LgYv5tdgnohLKR2OHIrEtcGjN+mgG5edLtNTCNcud5LjWbMqseCXwKQqpTN1VGV9VGWYhDaCjxba5g==@vger.kernel.org
X-Gm-Message-State: APuU4Z942ej9wzfvSFS5+lrjKJhOeynl750Lmz8EPZeFCMxXf+d4Qypz
	qmbLqUxVDSgbkipeJ06qW4DMKn/Ng+I5NsPF03/vsQcUw+xfqretL5ZwPJI1vp2Zwg2QFlSfcZv
	G1gxrlXbmRoWBH+GwrqbFhjCBRAT7Cud1DCOnLo/hCSB30uESY7oENtpSYyQ4L7Kmc7pzRzb2ZJ
	yXFSt7
X-Gm-Gg: AZFdTZcpIps158jUJpj4biafE02aJLFgWzV6rV04mw8Oj3QP5nOs2Tk3vRrzXb/KkI9
	zsHril2MkR8T8piaynAZ+rXepgLCkS0wTtnryD7VFhkDMeE/xR9rXBNwSqA5DERVmWhdi71WV42
	7D8WD48QHFc0yNANnxamKiT0+qd14iIuhZMZj6UCvI/2dRdzFKOW4BIbJ1sPTXLifNu1Mf21mTz
	16KsO6pcZZTC31O0BcZszCj9cokX3iNb8x+pkJUPyrO/NjAPg+NsR91raYv0nWgvVIGgp7XeBn1
	Max61bKMgJE+L/wvFPhKCdPPqBGFp7VF/RiHrDpvIQafhQiw8tPsn9WfsgAGb/ZjgN9PK/n+hDH
	Hlv5Uky+RtFhh+qAEZFKZl+P4yCwp4tCP3WIYVZMDQGwXJffMnT4WVTRP78rfTusIruAgBk+EX1
	VXu2MCiVIOrtXLzp+RaSY7fp+O
X-Received: by 2002:a05:693c:8843:b0:386:b526:251e with SMTP id 5a478bee46e88-386b52637c1mr26748497eec.10.1796191766380;
        Tue, 01 Dec 2026 22:09:26 -0800 (PST)
X-Received: by 2002:a05:693c:8843:b0:386:b526:251e with SMTP id 5a478bee46e88-386b52637c1mr26748484eec.10.1796191765891;
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:11 -0800
Subject: [PATCH ath-next v5 02/12] wifi: ath10k: replace the recovery
 failure count with a single deadline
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
Message-Id: <20261201-recovery-v4-v5-2-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=6094;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=3SLVxsYBazuy6smjII4OCoyEoscFXssA+0o7dPQE0gU=;
 b=zT/2XUdYfYWFmmwY9SOsQedsqBuAdmPez3U1+n71BwBP4iFlLRfUjQr3qohFOJEzdFhnS5v2n
 1pqKUqN0gYXAAN8JBN2F1+YVSjyRabVzAwWOAU6GVsVR96UTlWkwVWs
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX7gCOTM82sK0L
 3P8DpD3iGuFUqN9YPfBxocetB4MYEuD9SSe7mYMVDLQEZAx9zS9Fwm3XHXcNcvcqeLb+ZLooCwL
 LQT2O9X7fBubAJ5zoM1+hCImYW3iWtI=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fb617 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=XYBpr08n-QOV9fPM5ogA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: is75H0Yw7OgA2pz6qc2r7c65ihUtdb3C
X-Proofpoint-ORIG-GUID: is75H0Yw7OgA2pz6qc2r7c65ihUtdb3C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX89Xn7cA0sKcZ
 +9j5EwGfxHaXs2ec0LrHrlFf8Nwx+ExQyY7+YY01T5mM/G70+RstugkXc8vy153k0XX4KpGDsun
 gBHp/lgwZzK1cWcmtGG5TOKZh8ivGfAw8p7CwqL3+ipdvaTaPHBNKwOUzSSY8J29mzPLqsvbu4e
 P3ioTop2uSHzX3BRTLZ0JjCHO0FN1WDD3GR5zEIXTekYpTnmv6MwY0JcmQfpXNdpL1VsqPI/3Km
 lX4VKX6rb2hUf1sEB4op6rQCACYy4CTfD4XTbDop2FhlwaaJHPZ8kTcowN1CpwqmtA/64z5hMFI
 qS9rWZlzZVHYsEa5ktUAnKL1Djeorsnr+7J6HGslXswAGn3aN75DGWZw2F2r5YuyGoY/b6dkr0b
 ZHSl2LEBVhq/joXU+ZkcLl0JA2zAp+TqG76yeDeYVUj8ubw8KNfIF8iqAju73izeFiRF+UExXM1
 +qeIPT87kM6Uhu2W/Lg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

The recovery monitor re-arms itself every ATH10K_RECOVERY_TIMEOUT_HZ
(5 s) and counts the expirations in fail_cont_count, declaring the
device WEDGED once the count reaches ATH10K_RECOVERY_MAX_FAIL_COUNT (4).
Nothing restarts restart_work between those expirations, so the count
only measures how long the single pending recovery has been running:
4 x 5 s = 20 s.

Replace it with a one-shot delayed work armed by
ath10k_core_start_recovery() for the full 20 s. If pending_recovery is
still set when it fires, recovery did not complete and the device is
marked WEDGED. The monitor is still cancelled when recovery completes
or the device is stopped.

In ath10k_reconfig_complete(), move cancel_delayed_work_sync() and
the pending_recovery reset in front of the RESTARTED check. The monitor
runs on its own timeline, so after an unsuccessful recovery the state
has already been set to WEDGED and the monitor may still be scheduled.
Cancelling it up front also pairs the monitor cancellation with the
pending_recovery reset so neither can race with a late expiration.

This drops fail_cont_count, its resets in ath10k_core_start_recovery(),
ath10k_stop() and ath10k_reconfig_complete(), and the self re-arming.
The time allowed for recovery to complete is unchanged.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 24 ++++--------------------
 drivers/net/wireless/ath/ath10k/core.h |  5 +----
 drivers/net/wireless/ath/ath10k/mac.c  | 15 ++++++---------
 3 files changed, 11 insertions(+), 33 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index ab461aaf5c01..b617066df652 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2537,31 +2537,17 @@ static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
 	struct ath10k *ar = container_of(work, struct ath10k,
 					 recovery_check_work.work);
-	int fail_count;
 
 	if (ar->state == ATH10K_STATE_WEDGED)
 		return;
 
-	/*
-	 * Pure monitor: only ath10k_core_start_recovery() starts a fresh
-	 * cycle. Bail if there is nothing in flight.
-	 */
+	/* Deadline monitor: bail if no recovery is in flight. */
 	if (!atomic_read(&ar->pending_recovery))
 		return;
 
-	/* Record the continuous recovery fail count when recovery is late. */
-	fail_count = atomic_inc_return(&ar->fail_cont_count);
-
-	if (fail_count >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
-		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
-			   fail_count);
-		ar->state = ATH10K_STATE_WEDGED;
-		return;
-	}
-
-	/* Recovery still in flight; check again later. */
-	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
-			   ATH10K_RECOVERY_TIMEOUT_HZ);
+	ath10k_err(ar, "recovery did not complete in %u ms, will shutdown driver!\n",
+		   jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
+	ar->state = ATH10K_STATE_WEDGED;
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
@@ -2574,8 +2560,6 @@ void ath10k_core_start_recovery(struct ath10k *ar)
 		return;
 	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
 		   ++ar->recovery_count);
-	/* Start a fresh failure budget; the last cycle may not have completed. */
-	atomic_set(&ar->fail_cont_count, 0);
 	/* Arm the monitor first; restart_work may cancel it. */
 	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
 			   ATH10K_RECOVERY_TIMEOUT_HZ);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index e8fcbef38ca6..2e100dd246e2 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -87,8 +87,7 @@
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
 #define ATH10K_ITER_RESUME_FLAGS (IEEE80211_IFACE_ITER_RESUME_ALL |\
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
-#define ATH10K_RECOVERY_TIMEOUT_HZ			(5 * HZ)
-#define ATH10K_RECOVERY_MAX_FAIL_COUNT			4
+#define ATH10K_RECOVERY_TIMEOUT_HZ			(20 * HZ)
 
 struct ath10k;
 
@@ -1213,8 +1212,6 @@ struct ath10k {
 
 	atomic_t pending_recovery;
 	unsigned int recovery_count;
-	/* continuous recovery fail count */
-	atomic_t fail_cont_count;
 
 	/* cycle count is reported twice for each visited channel during scan.
 	 * access protected by data_lock
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index c224d3db10f6..a51eb070d987 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -5430,7 +5430,6 @@ static void ath10k_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_delayed_work_sync(&ar->recovery_check_work);
 
 	/* Works are cancelled; clear stale recovery state for next start. */
-	atomic_set(&ar->fail_cont_count, 0);
 	atomic_set(&ar->pending_recovery, 0);
 }
 
@@ -8166,21 +8165,19 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
-	/* If device failed to restart it will be in a different state, e.g.
+	/* Cancel the monitor first so it cannot wedge a recovered device. */
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+	atomic_set(&ar->pending_recovery, 0);
+
+	/*
+	 * If device failed to restart it will be in a different state, e.g.
 	 * ATH10K_STATE_WEDGED
 	 */
 	if (ar->state == ATH10K_STATE_RESTARTED) {
 		ath10k_info(ar, "device successfully recovered\n");
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
-
-		/* Cancel the monitor first so it cannot bump the count after reset. */
-		cancel_delayed_work_sync(&ar->recovery_check_work);
-
-		/* Clear recovery state. */
 		complete(&ar->driver_recovery);
-		atomic_set(&ar->fail_cont_count, 0);
-		atomic_set(&ar->pending_recovery, 0);
 
 		if (ar->hw_params.hw_restart_disconnect) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {

-- 
2.34.1

