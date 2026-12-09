Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791817;
	b=MYrzh+ghZV7PpuBNJNk4RoWjKqjqUqc9kBr94G854e0uMeCpCod3zC8g+GKsw8SMwKJL
	 whSnxVIi/Zpo+1WZ7W0GTLP+8F/qw3GRPjBph/0kLN6E3ZB29bYv1Gvtg1LPMDH3Gv94n
	 8+uDDdrF82I1I0Lh5BIMUN2gw9jJKV7Eye/yip5D+i2pZcBbG6DgkeMaDO779f5u+oKGS
	 oSf33kht0sEIvWk91B6PJtW5sZCeYqCKHitFe8gQTeUnWs04uS6I+IJfHLTmxQIDBlt3D
	 y0Juit72fWa4B/iRdYcaUnqjxQD46v5y0bjP7/FF5BNPtbo9DP8Wlr5v4jrt9WUkdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YI0x4cMy5S4URa3ZIOQ4OanUTAIBbR18G+0iT1+7J6o=;
	b=i1yTzL5hCPyvpaLNK0gnAN7HvkAAghglC2oBkGbCtiuoKCyuAH7tl7oUGsgNXnxvBSsE
	 WDEoP//UIjylGPzSQ04I/Uflh1vLKNG9vWOBagezfLCHDIi3K3KbLguBl1Q/3GAf3DdFX
	 7LIovlquAwa/opROnFjsbcSlTAgP5nsm7ne5730EI/o3ft7fizG6dqT29RZnyDRFEK+J2
	 a+nByPpixftnC4U5Sb468PrZnO2yjtlJ+JxD6uxYJDO+Mz0DSYq1LKwOWH512GcC6Fy1U
	 igbOd25mJO8tLYvjqYrHxh/Xr9DJdWtHaw5XbL9dZVeXI4fyKS0wFSiCZzE3M6xXonQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFBjiLir;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W9S8e5Nv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C44606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 04:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFBjiLir;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W9S8e5Nv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94H7gj2796139
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 04:50:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YI0x4cMy5S4URa3ZIOQ4Oa
	nUTAIBbR18G+0iT1+7J6o=; b=MFBjiLirLMP0tcQQhHwW2F3hGVfAPhbQr+OqMD
	kivAbYUIEymFtgkm3nYQy1HB6YD43eRSOSxrE1xx+su1/GIcMBPLgz3YJH0n4F1J
	lTZ3F0Q7fkQr5XcoEfIiY95+6fi2nmMooK2FijAlZdpFnPyecAZCtr5CAdjkPHfc
	BxtAAyhYY6kCSytUlK6L9Xp5Cduq90XAqNKYamDKmcEy4KFwlSWOZ4zLBCtkiEnl
	WUnX6frJiKUdfMoi/DSOIqAtI4OJbki8CM62sWoyDA737u/Tuqc2eX7MZ4cxrO2Q
	KIsaC/QFGtNo6+ggtOjgSjlmBKIhv900Ve3TujLbNLipJTzw==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv1xnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 04:50:16 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c17d920f9so258142eaf.2
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 20:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791815; x=1797396615; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YI0x4cMy5S4URa3ZIOQ4OanUTAIBbR18G+0iT1+7J6o=;
        b=W9S8e5Nv5khVUq5qBiCH7rIQu6Q1nh0KeEPwjXKjphIwLMedtfN+gVo0j2twgEoo32
         JO3xqYq+6tJZ9/nfQrBUbdkvsWGVkIQ9UCCbVOSvn/F7VSiNyS+9QXEXNGIVjfNLHMIP
         yTBvmEQN2x1VSkDbSLnthAlqqRTv71KAjY2bVNqazIlkBI8tkh1VABGkH+9U73ivNwh/
         j2aZOzN+g4HWt6UHRGyRekqUlp1pj7EkvgmZOsfsAeTrH6gRIws/yi1EPGJVWF5QWxCF
         ZLTk0BHrudHcR7FrIxLY9hbPu5VpfOQkjWTmAEk9eAbv1ZfqpfyAf4FYQ/f+ngObFpWR
         KZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791815; x=1797396615;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YI0x4cMy5S4URa3ZIOQ4OanUTAIBbR18G+0iT1+7J6o=;
        b=lDclHldLSDUeSt69yK0uUc4DzIWyJmCh/3XdKVehS7XdVt0PsglJ94EbQoBvmRlUyr
         Eftvn15yWjBiTc5VYH2H6FCGVWL/m4QDMNeL915f5XSfR2gV4nvC4dv8PBsVezS7eUGg
         LzNMBLkLWwh1prRjmXPXbJzsw15Dq+ZxxvcDoqhEe/Vrc0C+O1AjvgvKi83TCnrPTiP5
         ErIEXMl/1mxPik/dCXI01uWCCQBw3irjAlx74oLiU39KdLECBwuMCKxiMTUciaTcm7Wp
         ETxx3ikZJSoFJrp+sbi0J5uRdQY1qd9s30xvcAG7AXJeBPeT3QYY9oJ2ooqeNoQ7wGXC
         /Cvw==
X-Gm-Message-State: APuU4Z8+Krp8hNHrf3vuBQnGRBMRlK1kCMKPfmbOks30mcIoayxE1HB2
	CiJ366QBYFnU7SxOuG8/P8j+FO+WM/noEUQEfiLfSQ0MjiTwu/yzY+vDTnU8p/CilZO8pvwE0Ut
	iDMwQy+B0KNX12EeGiU9j1kBWscrB8M5Q3yTct8fiJdXDf5mVnyFLemfebweNRz7qoVeeLcMeKv
	KIgVdB
X-Gm-Gg: AZFdTZehhjO5TP3rlDEnW+c4SxkCTWcDE9FjNJTv3wGzGV8cozCAzYeYRPoo1Cc937S
	hNie030vtnVzb3WGrEEk7oy2GDDUMaozGQBtRFp44OaJeza7to54tm9XjwS5QRqLPkWhY6U1AFn
	FBPqf6lEriORwNjdIvudkXzt7YTsJL4nDLWLSw4EC/oov1Cr8my2JK+9pj5SPrXKAB0HkTizuTv
	Ss7cXcX4sd3RfyRtVI9vcvApRmZ3wKf6q4p3MG4Sk++8wqvbqgjomcHLE+eP6STKN+7vGLsn72e
	2u3Z5vyuSb1CT3QsHlhprTWsenhWrnDga09xOmS+ld/hBqKgXZQ5KNqISe12mjsHyHhEdbK7JEl
	sJ5TFPqFBuxAHxgrZvwLkWV/iFbJ6u2n5I9FkzX9DEW2RJg+1ABtDRwCmUOlheuDIg/hez5qzxr
	8hoihQFVT9XGZ50Hm+UA==
X-Received: by 2002:a05:6820:1692:b0:71b:845a:3383 with SMTP id 006d021491bc7-71c29a3eb7cmr1263542eaf.52.1796791815402;
        Tue, 08 Dec 2026 20:50:15 -0800 (PST)
X-Received: by 2002:a05:6820:1692:b0:71b:845a:3383 with SMTP id 006d021491bc7-71c29a3eb7cmr1263531eaf.52.1796791814914;
        Tue, 08 Dec 2026 20:50:14 -0800 (PST)
Received: from hu-yuzha-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d969a15sm1222978a34.17.2026.12.08.20.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:50:14 -0800 (PST)
From: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 20:50:12 -0800
Subject: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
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
Message-Id: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAPeGGsC/x3MMQ6DMAxA0asgz1hKLJWSXqViCIlbvJgohhYJc
 fdGHd/w/wnGVdjg0Z1Q+SMmqzb4voO0RH0zSm4GcjR4ciN+kw73m0PbrbBmLPuMOcyeAsWQ2EM
 rS+WXHP/rE+K2oPKxwXRdP2kRLD1vAAAA
X-Change-ID: 20261208-wcn6750-suspend-pub-d9b1292a9ce1
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        "Yu Zhang (Yuriy)" <yu.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791813; l=5595;
 i=yu.zhang@oss.qualcomm.com; s=20250722; h=from:subject:message-id;
 bh=1zXIZKE8awYEWcXoZyBYMmx+2qJijbx6ouD83gDM/B8=;
 b=r1K3nc/vcINKRcHjAQUceDkxMOQtLjEXe74ILBAw/s4fPcM9M9v0M+YuK0roaIQtB0Fs4C0zr
 2BkaXEo+p7HBc6AZeiN7qrMcxD25LwahRgrtEMM4O1T1WlT70BtXPAD
X-Developer-Key: i=yu.zhang@oss.qualcomm.com; a=ed25519;
 pk=M9igDIvvzmK9AGkBaNB9CmMYqCS2v509W3JnmgOP4wo=
X-Proofpoint-GUID: Ofr5c64mYQMQKyX4xL51lA9oLd3-ZAxl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX9WS07s/e/rjW
 yX9h4LcJdzdTcDwyI/ITfuhbmsu+l9LuCLrY9rJOaPzcy8gGSqYUMWvdUvKOGEcnoQfGYwULHKn
 scLwV2MgwRsCVnKoucufma3OP80sy86AgmdDrl6xdnTn2mSTl/Ia0S4rFfvX6/hAQ2OF56yp+C2
 o0pu24EtRoRSQA8vDI/S2PCZM25a7NUgL4t4O3md+OozT0MSWFrV8TMADqaqIDwQAq3Y60Ju4no
 cRl6YGxzZwVcsPIQuPsTtKbWM4Ez8pgTWUCutb77FVkcUZBZqBQce2SMjH0kY/r4sAlWrH+HAMD
 eEVyPdKncZOb8d8Gf08O2k8vW9XqiBQHdtkYNVaBrnyyYUScjGsAxjV+Jj0H/yDx7md0IRl2NeI
 cxso4UqasKs6RbBbD44qx2WNUCcuV6E0CyeRokrFaWR9kQBGNE9bI4o0oMfEGzyEZ/UU+vTCk8n
 VlgG24TJvc2TcZxEX9w==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b18de08 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bnrsWV66QYz36EnaengA:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-ORIG-GUID: Ofr5c64mYQMQKyX4xL51lA9oLd3-ZAxl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX2H7OmUVe3bBR
 CXfpfcDEiqfe5l0BYY2e2yrM6Lof+B+twzgmbdTwMIsyaj5uD56VcAneqX181SXFIJwMMEIftWM
 LMhsl7DOpUfobRmY3JGt64BoMIkOE84=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090015

WCN6750 does not support system suspend in ath11k, which blocks system
suspend on platforms using it.

Enable suspend support for WCN6750 and add AHB suspend and resume
callbacks. Use the WoW policy, selected from smp2p_wow_exit as
devicetree platforms provide no DMI data for the quirk table, so that
suspend goes through the existing firmware WoW and AHB SMP2P sleep
handshake.

As this path is now also used without WoWLAN, stop returning -EPERM from
ath11k_ahb_hif_suspend() and ath11k_ahb_hif_resume() when device wakeup
is disabled, and only arm the wake IRQ when it is enabled.

Non-WoW suspend is not supported on this chip for now. With the default
policy, ath11k_core_resume_default() waits for restart_completed inside
the resume callback, but after the firmware is powered down only
ath11k_core_restart(), queued on QMI FW_INIT_DONE, completes it. The
firmware only comes up through rproc_boot() after the callback is
already waiting, so the wait times out.

Tested-on: WCN6750 hw1.0 AHB WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1

Signed-off-by: Yu Zhang (Yuriy) <yu.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/ahb.c  | 67 +++++++++++++++++++++++++++-------
 drivers/net/wireless/ath/ath11k/core.c |  5 ++-
 2 files changed, 57 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c5e98823e9fe51fd717698ca7257..3edd4bcf7c5ae32ecab65242e9bd8d06d356afa5 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -723,19 +723,19 @@ static int ath11k_ahb_map_service_to_pipe(struct ath11k_base *ab, u16 service_id
 static int ath11k_ahb_hif_suspend(struct ath11k_base *ab)
 {
 	struct ath11k_ahb *ab_ahb = ath11k_ahb_priv(ab);
+	bool may_wakeup = device_may_wakeup(ab->dev);
 	u32 wake_irq;
 	u32 value = 0;
 	int ret;
 
-	if (!device_may_wakeup(ab->dev))
-		return -EPERM;
-
 	wake_irq = ab->irq_num[ATH11K_PCI_IRQ_CE0_OFFSET + ATH11K_PCI_CE_WAKE_IRQ];
 
-	ret = enable_irq_wake(wake_irq);
-	if (ret) {
-		ath11k_err(ab, "failed to enable wakeup irq :%d\n", ret);
-		return ret;
+	if (may_wakeup) {
+		ret = enable_irq_wake(wake_irq);
+		if (ret) {
+			ath11k_err(ab, "failed to enable wakeup irq: %d\n", ret);
+			return ret;
+		}
 	}
 
 	value = u32_encode_bits(ab_ahb->smp2p_info.seq_no++,
@@ -747,6 +747,8 @@ static int ath11k_ahb_hif_suspend(struct ath11k_base *ab)
 					  ATH11K_AHB_SMP2P_SMEM_VALUE_MASK, value);
 	if (ret) {
 		ath11k_err(ab, "failed to send smp2p power save enter cmd :%d\n", ret);
+		if (may_wakeup)
+			disable_irq_wake(wake_irq);
 		return ret;
 	}
 
@@ -762,15 +764,14 @@ static int ath11k_ahb_hif_resume(struct ath11k_base *ab)
 	u32 value = 0;
 	int ret;
 
-	if (!device_may_wakeup(ab->dev))
-		return -EPERM;
-
 	wake_irq = ab->irq_num[ATH11K_PCI_IRQ_CE0_OFFSET + ATH11K_PCI_CE_WAKE_IRQ];
 
-	ret = disable_irq_wake(wake_irq);
-	if (ret) {
-		ath11k_err(ab, "failed to disable wakeup irq: %d\n", ret);
-		return ret;
+	if (device_may_wakeup(ab->dev)) {
+		ret = disable_irq_wake(wake_irq);
+		if (ret) {
+			ath11k_err(ab, "failed to disable wakeup irq: %d\n", ret);
+			return ret;
+		}
 	}
 
 	reinit_completion(&ab->wow.wakeup_completed);
@@ -1340,10 +1341,48 @@ static void ath11k_ahb_shutdown(struct platform_device *pdev)
 	ath11k_ahb_free_resources(ab);
 }
 
+static __maybe_unused int ath11k_ahb_pm_suspend(struct device *dev)
+{
+	struct ath11k_base *ab = dev_get_drvdata(dev);
+	int ret;
+
+	if (!ab->hw_params.supports_suspend)
+		return 0;
+
+	ret = ath11k_core_suspend(ab);
+	if (ret)
+		ath11k_warn(ab, "failed to suspend core: %d\n", ret);
+
+	return 0;
+}
+
+static __maybe_unused int ath11k_ahb_pm_resume(struct device *dev)
+{
+	struct ath11k_base *ab = dev_get_drvdata(dev);
+	int ret;
+
+	if (!ab->hw_params.supports_suspend)
+		return 0;
+
+	ret = ath11k_core_resume(ab);
+	if (ret)
+		ath11k_warn(ab, "failed to resume core: %d\n", ret);
+
+	return ret;
+}
+
+static const struct dev_pm_ops __maybe_unused ath11k_ahb_pm_ops = {
+	.suspend = ath11k_ahb_pm_suspend,
+	.resume = ath11k_ahb_pm_resume,
+};
+
 static struct platform_driver ath11k_ahb_driver = {
 	.driver = {
 		.name = "ath11k",
 		.of_match_table = ath11k_ahb_of_match,
+#ifdef CONFIG_PM
+		.pm = &ath11k_ahb_pm_ops,
+#endif
 	},
 	.probe = ath11k_ahb_probe,
 	.remove = ath11k_ahb_remove,
diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43dc9cca00c3e91d47734e7d07e6f..3325d568e7f8faa9b97bdb64c9aedcc0680a0963 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -625,7 +625,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 		.fw_mem_mode = 0,
 		.num_vdevs = 3,
 		.num_peers = 512,
-		.supports_suspend = false,
+		.supports_suspend = true,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9074),
 		.supports_regdb = true,
 		.fix_l1ss = false,
@@ -2688,6 +2688,9 @@ int ath11k_core_init(struct ath11k_base *ab)
 	dmi_id = dmi_first_match(ath11k_pm_quirk_table);
 	if (dmi_id)
 		ab->pm_policy = (kernel_ulong_t)dmi_id->driver_data;
+	/* Non-WoW suspend is not supported on these devices for now. */
+	else if (ab->hw_params.smp2p_wow_exit)
+		ab->pm_policy = ATH11K_PM_WOW;
 	else
 		ab->pm_policy = ATH11K_PM_DEFAULT;
 

---
base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
change-id: 20261208-wcn6750-suspend-pub-d9b1292a9ce1

