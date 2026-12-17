Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476758;
	b=NxtiV5SlETUaNC1hjsj3+JLI+CLIbj7GC7LNuKSMyvBduB0D+6xblyolc4nq86nn3MkJ
	 AyT4NIAHlxdGokWpwFCEnGdbXfr9hg3J6Yr0ZsdClJGnDfkAkgU72VoF4hQpsT9TLl8b3
	 y2kGfhUlhVDUdmfQf4C2CrHMV574tRMp7L0ll/SMNSpeQndzxUCSNb6cdO4ZDzr/EOhDe
	 O12jOj7yCownpbzmzW+XIhRFmgQJ6DhD/zUbk8ojrSa/b2wX+XN8rlgW8jM+rVW4kHLGz
	 zbDFhJjmX0BMN7LHwaerGcnwEH6DAqkOI3cRzjsk8G6GshXgY82MruQydRDYCHcD/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=;
	b=Ia6bb9ZHM1AETi0LJZ47L/cdVECTS+jW/IP3g66mGhSnq35vHBfXYI3fFdPvDncZnySi
	 mNV2f4F/OapzQnvjHKchIjPqm4bHKlw056zRbNGB6YaEf/V1GRDTZj7Cv85bLy7INAX3U
	 dnVeNYGMa7Q8Jg/dTzL2VWKLSfWY/iN/YeGK4XUOMdNJJldKG3SgnBw0wwT5GsvngErQl
	 /DRsz5Hxsze4FrOuxzrjE5viaVyxTVIhag7467Yz0Kmud7iHOvRbw/UxkYTg9GsRs90iJ
	 02cgDyfmLxPsyxpU7eNM182fc7jPj9ipneLedfAc45xqTrjA9mBvFNOp+/710MHqGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDozPbTW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGTkqN9w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93802606A331
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93802606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDozPbTW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGTkqN9w
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuKZj392360
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=26CPZXx/eM2
	byzyVq3ydysFqOyjIah9i3juQyWRXzpE=; b=DDozPbTW2QT5OEZIT+/iq9eALsT
	uJ7pyW+n/WlwqRcvcEu15IEMN6NNJldSt9wfjG7q1U1lPnheDOQzdEvzVBxtYr0W
	v94gBcH8pZPa1ILj9KM2GauM1XQJMCHi87GOmFCEu+1iS6ifNyP80kNaPJHduRrm
	aSqUmg0ap408AmB0sQ/gRACF1uPTiAqD1hMsdXRPvJ1foBFHsPqsDC01HQeOtrk8
	RdS/tVZ5z6BYoLGFHiXJgQ482VEqqDkLvTXkAdsph6ZQ2Ks8jz/wZT875CnSb1M7
	+tPyCRieEDsrdCiextZfHkMvn/LdL1VkPmOsIK4TF5XTb2Tj0e/N0BjM42w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46m4qn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so345034a91.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476755; x=1798081555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=;
        b=VGTkqN9wcIT8wnBf9JI0N/ixL1yHhtv6fWTnth9A0ggQVPPw050AXFITTCKGaNPh0+
         1cGW3TEdZ9PPGzWjFn+hDpNQkEBGCEE4DTLM3GeolrNG3UOZr4Pe5GTYZI3dZau3VTX7
         UBiA+Te7FFtOGRoC+TUwrxziNjifWvLdGUHKUfoJ8Z9SX+YzRLsnFC0IbDrJaeK7xSfA
         vo/ppG0GTa54wCxkbojfvMJtl9rdcjuXhtOcv2dTJ5S1iBxen201leCEL4t7wBMJ4xmj
         IgG0u6JC2iG3u11TZIU+z7VYjqFUgLEGwm9mlZmAJ9NDZPUmU3/XPPj85KFnHPmfYGJ2
         YGuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476755; x=1798081555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=;
        b=zUN8Zi3P1cvA5mxrX1wX2WFawjmRFz1R9nb7dHy3KuSsp2EUpl3t2TixuOxbFwYhMj
         m47fVGwmqmJfcDFg1vsE7+rNCOJAm8vWN6Zqm6wQcgZYw7Z+RX1BbV24xGk4MKIfe8H7
         0DtegSsxpMn7BJwnr7gmgy/eHAim19BFKau66QiWF1PNXO46mzehI1jnFKBnvGf1LsCN
         zn5dYmdvaCKvUzY9wxN9VWIr1wmFVjUAUCdrL8TbcCuT+XLX/0oA7uVXAphBc7I0KLon
         cqN8Wd9imsPYHDB+574gQh45ZkiztNJMqA005JqS9t0UjZWWgkGB1qAAR2+ekqqfaNiz
         FHJQ==
X-Forwarded-Encrypted: i=1; AL+hErHnsCApmTghSSPWyF6lsOySgFe7Ctg2efQ/1GsLX08bihAxjnKq8BkXeVu/kWTF1QzCF39CX0k5PNUwNtMH4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4zMGlY3+ZM5/ISqqM5T09Wui1ZQXlUmHrtHFIaFJXbP9Yz6nl
	ZhUnukcvS+YbbhdjU9D5CcFEosR6VOqpE+L/Qz9TLnyO36J1mfR9TkdnOIqWyC6T47v0lUIjki1
	l3P8x91xITCwkIzYDtFF2vetmHj+EBT+qTmRTc+NWB44GJ5n4zygEXL0dQqK+IsgVEQw+DY2/IP
	QTXNSg
X-Gm-Gg: AZFdTZf5A/Bt/W1rb2T8ZZrDG7BSXRU2IYyE9LfCtHcy6/3kzSmeUjk3XMQ/gAiq147
	qwUsUp5B+ngM/fVqPdYnoBar5vIn+Id/rPekjB9VU9gAYj+yWS0r5Y2ZfWsUvPG9QmdTK41cHjN
	pPxIbpbs2biTnYc9OX97Lfp+YGbcGqQz0zZHgO+RjSomsmyNGw9zl9B/62yv51Db1eFDb0zV9fG
	4Dixrjl0Z/aQ8ZHkFaAkRUW3vh9Psnsf+I1TVMA5VkyCZkpky0+M4zXnzE9rLiahH9RbxDrE6d7
	4EKzBWDpHTdxgCA5Furq8veh5kG9drNjmVWelF3jAlDyDU2oten5L7sbfmn22NqR+jjZPDlgPkc
	Alc6dw92y8OAgvfTMUX5QLHuX1vJfhjTof10/a/+tj9kyEgheClVd3nk0/9oZ4+8KwIY2/yNhYR
	Z1Ld3gCvyYSg0=
X-Received: by 2002:a17:90a:e7cd:b0:3b9:5b4b:eccf with SMTP id 98e67ed59e1d1-3b96f55cec4mr310830a91.7.1797476755231;
        Wed, 16 Dec 2026 19:05:55 -0800 (PST)
X-Received: by 2002:a17:90a:e7cd:b0:3b9:5b4b:eccf with SMTP id 98e67ed59e1d1-3b96f55cec4mr310807a91.7.1797476754685;
        Wed, 16 Dec 2026 19:05:54 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:53 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 2/2] wifi: ath11k: fix IRQ imbalance when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:38 +0800
Message-ID: <20261217030538.2426787-3-wei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
References: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b235194 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=-kTEiRAIVPYMpQclB0EA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: GcuvFkZTgVG04DyqlOrVaT0YQuPrKY_M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX7BRIhKKTNXL8
 jKdwCfLz6fKEGdxEdb41kAhjcGAoW6na/ay3uujvvG77mRjyc8o2cQ/6QvwzOMhxn6kCu6wjCA6
 MwWDVyJys1/4zWPaq22o3dS15gIh6pg=
X-Proofpoint-ORIG-GUID: GcuvFkZTgVG04DyqlOrVaT0YQuPrKY_M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfXz5vLN62j9HCb
 3WFxWznvAa8GkSaE790BLGo+IeqPRIh5uAJ7QyxNCdqGIc47QwbZP0x48O2Us98SlVXfI/rVxls
 87aUIEwqtM6honzsYhslRGv46QfH08ECagNWLTxl1RvS8Uy3uiSYhI/H360lf18ei33jb9zlidc
 xg3iTavhtoeCir94ZpjlymrkXfcSJC4eDpNxWiLpLiIwhuNgkjQspOoHVHLNFNLktJ9MGik8dVM
 GB6sOsZbhNTaAe/VAiF/j/ZfSykHqJOAZMA2HHjUnvrfMVM15fWMqLPIkUo7bO9GzntX2QWs1Gz
 5CMkJp/Uu/aYBI1M50aX7id1sidSdLEv+kJs8CXFqnt62gTrudWyCfznqKId64DUygu3n1DjEdi
 oRE7698ruYkighcwVm8gawlWc5jF5sBP4nccpKucCAtMzA1F/oA8+yVMThhEO1hHXJqFOgaCScZ
 +V6yL50Rp2OVrWhNVPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170011

ath11k_wow_op_suspend() disables the CE and DP IRQs, but
ath11k_wow_op_resume() enables them again only if ath11k_hif_resume()
succeeds. It fails when the firmware went into error state while the
device was suspended:

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: SYS ERROR Detect
  ath11k_pci 0000:01:00.0: failed to resume mhi: -5
  ath11k_pci 0000:01:00.0: firmware crashed: MHI_CB_EE_RDDM
  ath11k_pci 0000:01:00.0: failed to resume hif: -5

The IRQs then stay disabled and the crash recovery disables them once
more in ath11k_core_reconfigure_on_crash(). Restarting the device
enables them only once. The per-line CE and DP IRQ helpers only change
the IRQ disable depth when multiple MSI vectors are used, as on this
device, so the CE and DP IRQs remain masked and the recovery fails:

  failed to receive control response completion, polling..
  failed to connect to HTT: -110
  failed to reconfigure driver on crash recovery

The next system suspend then crashes:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  Call trace:
   ath11k_hal_srng_access_begin+0x14/0x68 [ath11k]
   ath11k_dp_rx_process_mon_rings+0xa0/0x4b0 [ath11k]
   ath11k_dp_rx_pktlog_stop+0x6c/0x140 [ath11k]
   ath11k_core_suspend+0x54/0x220 [ath11k]

Enable the IRQs before ath11k_hif_resume() so that they are enabled
regardless of the result, and disable them after ath11k_hif_suspend()
succeeded to keep the pair symmetric. This also keeps them enabled when
ath11k_hif_suspend() fails. ath11k_wow_op_resume() is only called after
ath11k_wow_op_suspend() succeeded, so this always pairs with the disable.

Tested-on: QCA6698AQ hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: ba9177fcef21 ("ath11k: Add basic WoW functionalities")
Signed-off-by: Wei Zhang <wei.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/wow.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index 1cde779bb34d..15643833bf5d 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -746,15 +746,15 @@ int ath11k_wow_op_suspend(struct ieee80211_hw *hw,
 	ath11k_ce_stop_shadow_timers(ar->ab);
 	ath11k_dp_stop_shadow_timers(ar->ab);
 
-	ath11k_hif_irq_disable(ar->ab);
-	ath11k_hif_ce_irq_disable(ar->ab);
-
 	ret = ath11k_hif_suspend(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to suspend hif: %d\n", ret);
 		goto wakeup;
 	}
 
+	ath11k_hif_irq_disable(ar->ab);
+	ath11k_hif_ce_irq_disable(ar->ab);
+
 	goto exit;
 
 wakeup:
@@ -784,15 +784,16 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 
 	mutex_lock(&ar->conf_mutex);
 
+	/* undo the disable in ath11k_wow_op_suspend() */
+	ath11k_hif_ce_irq_enable(ar->ab);
+	ath11k_hif_irq_enable(ar->ab);
+
 	ret = ath11k_hif_resume(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to resume hif: %d\n", ret);
 		goto exit;
 	}
 
-	ath11k_hif_ce_irq_enable(ar->ab);
-	ath11k_hif_irq_enable(ar->ab);
-
 	ret = ath11k_dp_rx_pktlog_start(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to start rx pktlog from wow: %d\n", ret);
-- 
2.43.0

