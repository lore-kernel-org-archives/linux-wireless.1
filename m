Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781488;
	b=TTwutvmSvkRrwcbthfZvMjKvyeX+hKxrSSP5UnnG6WCyrSXzZPDfxRPpdj7ysrMLYUKk
	 f1e5hnWXgvUR6cT2eKK9lzHdJtuB4YhtSSxP54vAEMnXUBtm5DU1vrqJjWiPnmAaOpoR3
	 AFWVvNPMWxXA6P2LyatVtv2/8HjRbHZU+0BWbXeyTR9AgAyMuTJkf0+qM7vHMlC0bTdfF
	 x0b9fzDrJXPZQ/NzAlbUzpBimvZVnDck4S0h50qaJLiWoMQCJmH6yHwL0b6NDM0cjVfQD
	 zGz7Sx6FEb50ZpMBGebzFP8P4SSAIkOQaPgY+1lWIgKbQdp6iaDuq+nXVI4g4Em8vEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
	b=4HoPZXBEaYExqFMJdN0OO/I1UdJQbBk1ZNVdbR3Cb6Usn7oObOGFKwXiv0IV7QUH9ZKE
	 eby6BFNUZqA5YTHFTh6iU6e1YFzKA4rQf2QhmilfhcyVXka/WzIK6stdfFrXpRMwUXXDM
	 a4CGXwuh+sI4FU8rXXmupgnAvJuw7VMlKWuU296fwO2gFDofHvMSMNppuh3QxGcwJ4Yaz
	 nEZ0nCM06C8z1IZmewXAacP0cyXXYhgfc9HC0McUdqGg9TENkJW0dgN4LERoIKQqCF6uU
	 XJJpJpp29JTpfNoSK9GQKmh85bwOL9hwfT8pVTIXw4NuolLOFx6sbnJJmfQfjdBpOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMa7ojIL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIYdCpZd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D34606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 01:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMa7ojIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIYdCpZd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkF7o403430
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 01:58:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=; b=JMa7ojILNDsZEp47
	11RmpT96U0ZC5e0275NPS5z/VT6Sm0TVjVvWpvrvs3QBSkmWFGAg/QXHxhUoUTUf
	LJV029xlgsaxYwnV3xZMNCtx72dGr+6uodJMaAWVNd0/CRkWvr0Hybw1kvNV/Bol
	D5nRn3v6RImMORHwNad4wKHnp2LCOvE+XY9UpL8TiaP3eRnEpXho8O4O01/6+Ywo
	irk2qP4nt4zHwoIg3KaovE8W8hWnjrV1z43vn+Kz+SJgVXXT48fmxiZwZGjnJR4E
	Ehy83fVIbt35PzycTyAq75Z/JfqLdgPy8pm59TL/Ia3l1KUFw90raydcraAAzsXD
	NKY0Fg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nby3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 01:58:06 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1e7e3d078so4120965ad.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 17:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796781486; x=1797386286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
        b=EIYdCpZdaPAurVqOmfwxBiOiF/i993PGsbXxc1Oi02pS9aEv7ZdmmCIH7tZ3zHVq2d
         azb2XUAjQYKvrwDZUhLWLfq3Nl737VQbq3//d9usrH1RO7yyRFTLCqhnu3t4DgCD7WSx
         UHFb74hyJLZ1ngo8jvkIjijdILpyiIvjndrBxs8Qoi6iqGLmjaai3AvITw1S9DcnQPhs
         Co9spP4P6mlHoKENoNauFOhg7U7evuEdZc1VCwf0Pa5srfr8wHqe2lFtP+QGxNRN7RM+
         gng1IPZtvkuxlaNiPCCCYtZHJiBggBDeO4tcOzvbth6SNrGKdr3DgcSyTCUzQkP8m2Vd
         mE+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781486; x=1797386286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
        b=QMEKc/GJP8sfg0+YcnhExcPK6KD5Rx4PB1D+NY8G9Y6FCo+eeX+0Bqx0DgQhNjldHA
         /8XL57Kb59WJ2GMgiVTZ2yoy6z1cHIKZb5CNCX2E7K4Sn/fr3N7jLKuHyH89vHzm6/W8
         e1ytP3bvPcjPGVdIuQPEA1F5jkMczhPNeqn+Vqo5SjHxC9y8y8ul5VyWwvV6b+Eq9fsX
         zrZXvPtW+phUu83nhVGQ4OwXHvbmAxFa0R/Wxj4CNVMLFVySyNNyLWvqrwkZ6cKf5RN3
         /eRkEoS0pralpj06hOalaaKeb7GDR3gX9mCTs37MziZNlSaFG1wnhwXFiuBG34TM171q
         KHAw==
X-Gm-Message-State: AB4q+uGjWhzSgzo3wEjE57bctQnyuiNz4eqZVRWrWhC2F08IVvJpOklx
	t00pdhXE/2T21o0vGbNNRfzUI0lehN1Tvq9QDxDWnGcOCry1ptcaAbkLB0p2daAjTUhqlgyBoKc
	KPQ2dH136rwHb6ON/N2Hc2TclX89bXQSztke1dcKXorNEThsLVLzemuDtULEMvlJCULSxCQ==
X-Gm-Gg: AZFdTZcUIiOevgw+I5NSb7FFAzhLhWSkbymGthZO/FW+B2//yyr6jZyaSCih+oQJ6z6
	SvLlRZnCgQ/tFhuTEN/uN6S9kO+iUcdt4SDo3YkxX3Pe6XwQQC4z7q6Z+A0RokORhIIvez1HIyj
	LD2C55Km/BTqEclLsQkBwMp14oml36MqDRGdKoykeLWyBf5xGFarR1kR8Tkn/LZ7xsG/XHIR7G3
	NX1hNpgQz0P9rVaA4HQwdb/RtQtQT7j7KMnjecXJPtGoH0sxfalvvJpV7t+2D/iAzouL8JPCiCY
	LvQPLCVFEEpgdnF48c1YRXXkeIlj9+9EvHyfc3aaNxiriV2Ny5QLUH+8p+R+FCDS0XEPNVp5sAv
	VuYAWXy5e4g2u1GpSV3Fg9usUv5JA1guMN9/VclfYpaZ6PsyYDxd0IXUID7YXUnohhJvMG2K2o3
	pXcFfptp7n7hyzXS428AeXp+rFBWEb
X-Received: by 2002:a17:902:f552:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f42c59bd7bmr12564975ad.58.1796781485654;
        Tue, 08 Dec 2026 17:58:05 -0800 (PST)
X-Received: by 2002:a17:902:f552:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f42c59bd7bmr12564745ad.58.1796781485163;
        Tue, 08 Dec 2026 17:58:05 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm5044035ad.30.2026.12.08.17.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:58:04 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 09:57:05 +0800
Subject: [PATCH ath-next 2/3] wifi: ath11k: factor out filling one channel
 of the scan channel list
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
Message-Id: <20261209-ath11k-sync-regd-v1-2-c453e7e7bda4@oss.qualcomm.com>
References: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
In-Reply-To: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: YQHntGkUF4ZiDxM-mrsQcm-QtyHiqwKH
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b18b5ae cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=PYxnsgXHYamFJtHWfjYA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX3DIQbGR3Q9Rm
 5tYzVRmjjyLWAu0SBuNsZxW4bir4jVZjafMGNS2pM0NYZWMhXlBMqlxhql8VjMx+E4xlEsbc2ag
 b0qCxsuHC+kX0OTWVe1zRy28XNjtSpI=
X-Proofpoint-GUID: YQHntGkUF4ZiDxM-mrsQcm-QtyHiqwKH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX8j3N+inTU66G
 xwyfTD97J5VWa+v66S16PAmuUVHWlJxQxIl+Q2yMh25UAGk5WuWOGhD/61UtuIAM1Rur9ARCuqT
 9yzq7tlV3BJpoqwTF9UxLyWCgQ5KpMl3g3wswSBCuSIMcTDGGQuzEeNsB+h1pnEjy0KPkgB9c3s
 U/rKzZSf2uait4vIpCG1+VwtxZWLoYJmBJIrojm6spNUYa6slpn70K2m9w1no7TV7B/jDhaFY6i
 Ek8WQsBaSeCOVytkZGmfKWhCKNHShfjQXCSz2LnWFd72CKBVOsaDwkO6Qw6woVCIXtDoHg1sKNj
 RtbczD2dRk94n6AyOY3cuLHMW/7oVEV7w7hTxX+NSnsvOZ2Ut3m1zL3BlOP3OS2yDgx8fdzKuyi
 EGp6sX5udSOSkvQYVwLj/03/PMC4o4NLKqRl8Uk16OyTb2NGDej17he42oeWtfeczUaH84sbfBl
 uypn27B81gw1ti3/T6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006

ath11k_reg_update_chan_list() counts the enabled channels, allocates the
struct scan_chan_list_params, fills one struct channel_param per channel
and sends it to firmware, all in one function. Move filling one struct
channel_param into ath11k_reg_fill_chan_param() to make it easier to
read.

No functional change.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/reg.c | 56 +++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 3f3273c5c87e..fc1c0b163a25 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -117,6 +117,35 @@ ath11k_reg_notifier(struct wiphy *wiphy, struct regulatory_request *request)
 	ar->regdom_set_by_user = true;
 }
 
+static void ath11k_reg_fill_chan_param(struct channel_param *ch,
+				       struct ieee80211_channel *channel)
+{
+	/* TODO: Set to true/false based on some condition? */
+	ch->allow_ht = true;
+	ch->allow_vht = true;
+	ch->allow_he = true;
+
+	ch->dfs_set = !!(channel->flags & IEEE80211_CHAN_RADAR);
+	ch->is_chan_passive = !!(channel->flags & IEEE80211_CHAN_NO_IR);
+	ch->is_chan_passive |= ch->dfs_set;
+	ch->mhz = channel->center_freq;
+	ch->cfreq1 = channel->center_freq;
+	ch->minpower = 0;
+	ch->maxpower = channel->max_power * 2;
+	ch->maxregpower = channel->max_reg_power * 2;
+	ch->antennamax = channel->max_antenna_gain * 2;
+
+	/* TODO: Use appropriate phymodes */
+	if (channel->band == NL80211_BAND_2GHZ)
+		ch->phy_mode = MODE_11G;
+	else
+		ch->phy_mode = MODE_11A;
+
+	if (channel->band == NL80211_BAND_6GHZ &&
+	    cfg80211_channel_is_psc(channel))
+		ch->psc_channel = true;
+}
+
 int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 {
 	struct ieee80211_supported_band **bands;
@@ -167,32 +196,7 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 			if (channel->flags & IEEE80211_CHAN_DISABLED)
 				continue;
 
-			/* TODO: Set to true/false based on some condition? */
-			ch->allow_ht = true;
-			ch->allow_vht = true;
-			ch->allow_he = true;
-
-			ch->dfs_set =
-				!!(channel->flags & IEEE80211_CHAN_RADAR);
-			ch->is_chan_passive = !!(channel->flags &
-						IEEE80211_CHAN_NO_IR);
-			ch->is_chan_passive |= ch->dfs_set;
-			ch->mhz = channel->center_freq;
-			ch->cfreq1 = channel->center_freq;
-			ch->minpower = 0;
-			ch->maxpower = channel->max_power * 2;
-			ch->maxregpower = channel->max_reg_power * 2;
-			ch->antennamax = channel->max_antenna_gain * 2;
-
-			/* TODO: Use appropriate phymodes */
-			if (channel->band == NL80211_BAND_2GHZ)
-				ch->phy_mode = MODE_11G;
-			else
-				ch->phy_mode = MODE_11A;
-
-			if (channel->band == NL80211_BAND_6GHZ &&
-			    cfg80211_channel_is_psc(channel))
-				ch->psc_channel = true;
+			ath11k_reg_fill_chan_param(ch, channel);
 
 			ath11k_dbg(ar->ab, ATH11K_DBG_WMI,
 				   "mac channel [%d/%d] freq %d maxpower %d regpower %d antenna %d mode %d\n",

-- 
2.25.1

