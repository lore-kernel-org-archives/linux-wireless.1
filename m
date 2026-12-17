Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476754;
	b=BvzsoUOscTM3DnfD99dQPnKeRA2phGzkvAkBvBJ/w4Z674Mk+xNxG5eUw2Bdf7eRENtE
	 X063OSn+YTTaZxFRDda2WkPqGDt8CL1EImpZOM97uSr4/XH8Lr2kp1ZlRKQYNVPgJf8f3
	 NYyTKAYrlWmmUqgUn0ZHn7DJALd4C9+U9m0dDuazOzgAmOGvDzNNFSBUcBHR+3GcSv3KD
	 snfuw7q5QWmUYAFBmPaUlo+SYBDjSOv5maK6TqGIC2GfVxw12LvGljM3cKex09cz+P0p9
	 SDKFPJUYOzg5Y1N4EKUZCkcE32T9SP71M799CLsGv+0uqWdcnfGc8hiOBhz2IiZ8t9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=;
	b=XAQiwwi8u9qTKWK+IlCjTt96WYDMUbsPHE0BxPf7HSqAeI6BA12T9NZdXXhlHMPsqC+Q
	 tvKCDvUI65hTlSz4hXkgiq+jXvBxqe5TbhqEFDk9Ukg+RAxAoIBjsalEXz3w10FfTgu8z
	 peGPj3KmuzkEInmZ8e71nVl45KK/0zdR64+yTplYSSn6ZmNtMjUljYQZ8oALalEUZm258
	 hH/K9aSQNbb0xVAMrIc3Dn6tGlLJnhzZjLCiOmSV6O1vOq4waLpGJeMx9r+5IeDni9asj
	 /tApi+oRsmm6u654l9ik8xr/GDgwVIWDb4UiNy/vR2vmQNMHpBvCAOXEsvj5VypXQuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kY+sZwVS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NV7FpVGi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382A8606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kY+sZwVS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NV7FpVGi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuxIR394172
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1KZtQGjD2YT
	gePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=; b=kY+sZwVScyS1p3YHokqKNzxBm0/
	2ptdMPNA8KXVna6XicE2kSp+H2F0YXGmQ9xPxgrewFhZyhuIS1NuQcMZTlTuCOhA
	IeuB1yruPWYZDw2noqGKz1zwvQk9RHkAGPb1OAldZoPShH2bsy5Vh3pt83TDny5w
	8Z5cUENDxFV5iXjdI2hCBNGfgNAcc/lGt6dK10kbakoch4dQqn+m+aISrEXsqca+
	+r78vKfrSMyOIXHIcpZkzDkUNCeQoo909KrTkxKNGAqudsxpXqh4lNuTjUVgwNc3
	b5X4ksQUkJpV4mNcq1uw+lbSzPUj7OEzebOLLsuRK8jYPnhqSVjZ4bjD/Ug==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46m4qd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:53 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8ea828e2415so151590b3a.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476751; x=1798081551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=;
        b=NV7FpVGiDQIcdORn8uHvwE8SBJHnUFWaeCT3Y07cbqXm/8g4swVbbgD+ej7B1nzR1C
         2zUuQZs87hZzVnEOUqwMyBdnRbD+pu7UIbk7N5s4qikIfmUuSpzjqSq4xwFkl0tN0BQp
         pqNowwncF5yLGutWm9gsoVjXaGsE73XzQ7MVUJB7FLWJ6mjV0Xm8g2Bptg7/g62BeiUx
         ByEQSFnIej+K9A2HyZBePVnXPXSeXbI3bzBPf95C9FaqVEZzGWe+aRb0TtZBeXUoYsw0
         3kkpp7JcXUwDZOxOA9EUFYaGfUQb8s7AfBCHRepxP6HOAmnzOtq25n1dDNucFquIcNz3
         3FfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476751; x=1798081551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=;
        b=LoNd2m7OaFlBdnaYV6hWY0nQai3FpcT3q9Ld8vQIum1bdJ4K3KzLJi46ZAVfPYm0yb
         ArQDkHLwtIjCFMM2QVKRmY83n5vEDSiaihm9dU7Zyu/9jVNceoAZSh0oPWQs48lUKXtW
         9KLqOORmI/MI6d7FC/0OtpdPDhNOoG3RZ8L/+pvuSb4dVeM+9VuZ8hyLgguaRzmbIUzi
         09AmsxXEJuEra9lJ0dhojLmsj1t5uHoLiS2eAb2kMRw/Xaq42hNnWGIDXPpu1ymVatL1
         ieU+2s/guUsfnz+kSuXQu6PdBWQWiNuQSCuMRNW0fWPcLqTVp04fQw1Z5Px0p6wBj9jE
         agIg==
X-Forwarded-Encrypted: i=1; AL+hErEPO5eF7PU1QW1tXJe4RYjnJUyQEVqRYOFcRwS92J/egkmxsmLg/aH1g5gqy4OUx4HWU+leBy0YUysjUqLKBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQAh0PoPhz0kwkFjmeLcVev85KgeZRjiYUaF3uJDsJI/o2HAmR
	CoA1CMMzntxa9C2hgZR776PNqNpUG0MeQ+v+FgHVw7YekEq/vN/O67ax3U5x6gsFEznovRI2gHf
	68BE97pUzIgsyhapMbdN95qsJ026ZTR+weSmx6J/uPvd/SgnplctPwEGkYKyfh5pTc4cgOg==
X-Gm-Gg: AZFdTZezsEJwzpSLOmKBzD38NA3TfigpgGcxsHQn9+ynLLbvT/IXe8cOWxrJqa3dGC8
	ETrNWx4GXP23neQLOfSA7lhqKVIlW0kJ5xNt49CT9SBC6oU06vcGHttX0oElQaaDreVpwnztzrE
	ieohNF1ZOgIlx6rLdNAkyWVjkIUNJQdF4V+pbLH7mikeMv4I08ZINkmfywpVm/6ngRry39amT7+
	MkM15YnpVocZEat6EDnfzbdIaVKa9pv8gkZvPFOiBIIv/WEfLTNjubPuI4A5UoB6ybaeHXKsjPW
	Iy4tb6Ok64t8mYyZwbrlA6FBdk6ETTDsZ1H6KguhBkIs3E2cXS31mAqkbXCuGdoTXXWpYWB92tK
	ji2w9VBbpv+XjqDxg9eXZ24gngdYdrkFhHLFoRq+gXI0r780eb+/4opd+lN5Rw3GYZqyxG7uH2U
	P+0L22ny0Jl2k=
X-Received: by 2002:a17:90b:580f:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b9702dcb20mr263302a91.53.1797476751489;
        Wed, 16 Dec 2026 19:05:51 -0800 (PST)
X-Received: by 2002:a17:90b:580f:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b9702dcb20mr263278a91.53.1797476750903;
        Wed, 16 Dec 2026 19:05:50 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:50 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 1/2] wifi: ath11k: halt the radio when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:37 +0800
Message-ID: <20261217030538.2426787-2-wei.zhang@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b235191 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=wAptwbiWHf1Wqvq_76sA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: 1xlRTmLReHPO6ofwAJee6xkomPoSYZTX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX4T43oL+Z90Gc
 HEUGpZreuVn6oMvXEyLKDOIMJwRFvQvVsfk1mFa1meeOaxQPRiuWGivqxKHLBwMCetpKlsuRC0W
 iRk+nzjpZq6YS5uJ16Af7ITWXQQb2zI=
X-Proofpoint-ORIG-GUID: 1xlRTmLReHPO6ofwAJee6xkomPoSYZTX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX/7Cl/r7zDz2b
 aQXrzF99sP9IygGNpRLgtnS3FqMQ5IJD8xhctil6BVobygEi5vTUAGThalavMwAFeVQgYBI2yLz
 X3Qv7rLhwSPM0UIuPHyoXAMIqbibsPpUWsq6yj1WOW6mpIcc+oFDJNhGBcdHXV7oT+cLAmXuHTe
 PgecPfALEE1a7AKGVvhnOhOEbhl6nOqtplk8DSptotAr6vlbO0lphLO/ltpvkh9GhSJhNrD+FLE
 j3gXeVks8wBrcrBq7fvcL8GOybcx1jTUoHlJh0xtB1cTlsRugZBnITf1amzwDxjA1D7LJ+E6/re
 4LPqrijY3i914rWK3136/z+mvZaZp+f0MhnhMZLp0F/fIJQWexErNAMMsPDBl/sNSFXT00wtNFy
 SyikAaCkqM8pP0o3/j0B75YYRbDVuGXqRwfXSI2Yg2pEaP1kp12r1ozbNO8UvtOg83AleKuAozp
 AV2bFXB6f5woudKGEfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170011

If the firmware goes into error state while the device is suspended with
WoW, ath11k_hif_resume() fails in ath11k_wow_op_resume():

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: SYS ERROR Detect
  ath11k_pci 0000:01:00.0: failed to resume mhi: -5
  ath11k_pci 0000:01:00.0: firmware crashed: MHI_CB_EE_RDDM
  ath11k_pci 0000:01:00.0: failed to resume hif: -5

ath11k_wow_op_resume() then changes the state from ON to RESTARTING and
returns 1, so that mac80211 restarts the hardware. The firmware itself
is reloaded by the reset work queued on the RDDM notification, which
runs in parallel with the mac80211 resume path. Unlike the crash
recovery in ath11k_core_post_reconfigure_recovery(),
ath11k_wow_op_resume() does not call ath11k_core_halt() first, so the
stale host state of the old firmware instance is never torn down.

The vdevs, peers and arvifs of the old firmware instance are therefore
kept. When the interface is brought up again after the firmware is
reloaded, ath11k_mac_op_add_interface() clears an arvif that is still
linked in ar->arvifs and links it a second time, which corrupts the
list:

  list_add corruption. next->prev should be prev
  kernel BUG at lib/list_debug.c:29!
  Call trace:
   __list_add_valid_or_report+0x70/0xd0
   ath11k_mac_op_add_interface+0x368/0xa00 [ath11k]
   drv_add_interface+0x64/0x2b0 [mac80211]
   ieee80211_do_open+0x51c/0x6d8 [mac80211]
   ieee80211_open+0xb4/0xc8 [mac80211]

On this device, this panic is only reached once the IRQ imbalance fixed
by the next patch is gone, because until then the recovery already fails
at the HTT connect. Fixing the IRQ imbalance alone would expose it, so
this patch has to be applied first.

Call ath11k_core_halt() when changing the state, as the crash recovery
does.

Tested-on: QCA6698AQ hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: ba9177fcef21 ("ath11k: Add basic WoW functionalities")
Signed-off-by: Wei Zhang <wei.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/wow.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index d6c2725903cc..1cde779bb34d 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -837,6 +837,7 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 		switch (ar->state) {
 		case ATH11K_STATE_ON:
 			ar->state = ATH11K_STATE_RESTARTING;
+			ath11k_core_halt(ar);
 			ret = 1;
 			break;
 		case ATH11K_STATE_OFF:
-- 
2.43.0

