Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403444;
	b=BltgKIyVpVTCt4u+9z8HSZrH5bMeBC0tL8wiUI9wroKCH7793cdzqJI4/BnR3j0kuEHS
	 sjbW8DgjWDHfaS3RlLa3G09YCXvcrqHIVGf4AjvBdPnetYxE3ZHIUTrgNuLuxf5wHNXM1
	 6TjuI2AE28LQIZfH6i1Xu85lzNHHnpLZQ00QSOMph+z9vsB3xqmMDuatX7w673mdG+pvH
	 b3m3+z/S+otZmYbi02d5vqdsbktc1GeEpwAaWOBKjULAOD5UMY5r1jGRJ6B+VId+wcXFN
	 gLuGNMRcu77omKphMz2RstemlEThhYv4zldiTBsQN9KcGHe79K/uJvlBlNnH3WPSv1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GLENRrhKEtOyWzDUznPyHzycIwM3i/mNwxDoVoM0hbU=;
	b=5FxQLPkXvX2rDecr9HT90Z6ZIeXerQS8dYxEqIaBXiMfNvit92qm6waNBzEHNdoJ6UlX
	 jGxpNhifpERaKNVsVD84T3zhqwp8WfuSDQkJSc+diq0XacsYFCa+46jZjn5i6Y9mih9q/
	 0QArSC+F30hvD6acsaRy+xHtuxEt2fpf3tG8SZniNL1UI7iNox+ELpqV0UDSSEf0xBhQ5
	 SxcAe9HxeAiUJ14YdttdpeFUi+IKczEIh/ALjqlhjl3rXN0YyKqF1g1m2Ks4VthajAPlQ
	 5JWQMQO4Ro4BiK6FYAI4Zb91EnzI9zewi6+xoYM67oddcEnEktU93TmtDAJOMe+jB5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TFdcz6Bi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hMqE0kcl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE18606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 16:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE18606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TFdcz6Bi;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hMqE0kcl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQiLg3960517
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 16:57:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GLENRrhKEtOyWzDUznPyHz
	ycIwM3i/mNwxDoVoM0hbU=; b=TFdcz6BizPUmDGYav+B+NSVVypWVQVzkSnAhld
	md7RIctrxvNkgqSi/QTYuyUYv+xnI0A1lnYgQYmMXSH31C06JFQLvsTNtLkd1gFv
	a9q2kA3t8i5M5tUEtUbTLqrJ5Pim4h5LMRdb7Y91pV9RJ6kGmyl3DyGjyos4DtFQ
	RDGTwrnRQcocw10kukR/BZubskWJJJQteaY3MYLjKROC0enCy1Ve75C2wTMSrjL8
	fOK+5cugK/A1fX71EyFQT2YnuBXF0fs3IPMaLI1gkAOM3xICy5hX3WB5up3gfeYl
	GLdFdrP7eUs+HM2AI9R5fSEpWVPc4najkRpvTdyioGxW63kA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s26xe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 16:57:22 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e93ada888so2015700241.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 08:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796403442; x=1797008242; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GLENRrhKEtOyWzDUznPyHzycIwM3i/mNwxDoVoM0hbU=;
        b=hMqE0kclJLLFEBu83c0mWQJ0SYra3DAKS0v5yXApXC41rhEApTpcxqUDR/rZL7AZHs
         xW1a000kd6jLRPKtHVRq6dA296Jmt0gblBkFc8ym12CXCGlyw/mcK9u6t9EDx3zaQ+zr
         FAke8T5d476Qn7XunuZP+tSDEjN11v4rpv5aAiRb1jzDbe1NjeeqM34RFkkbmaXEID9f
         cj0JwppzDVU70CcPfPldAnj4s5oOOMgq9pnOpviyf6guGVoSS4piTaEt27T+N8JeLs4L
         azur9m6NZBRfUn6qHg6IYpRYwVqF5Ui89/y9wv2QvM+aSGp6Ay0a5V/wVeVCmB4ND4RH
         4D1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403442; x=1797008242;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GLENRrhKEtOyWzDUznPyHzycIwM3i/mNwxDoVoM0hbU=;
        b=RiPoMGDVwjCIZJ1N54fMhm9cpigQHUSPT7I0Sb13V0S4XRPlUah/4lBGgVOCO/TPmn
         jKxJlgPnHO30pDH9yMhYSoPpODqm1K1prbz6lq4TWFxVMe7zsHzvdXAfPkdw1kYS7uvX
         JpHFH8n5eoo9unMEsU1/f5evwT8w6Lnz/kTM3Ekon2CqVN6EY6Fu9RjDB9iO4zxqsseB
         BnvD+pNkcEWbQB+dWP4dt8teR/V3aeVuyWmIbHQ6MRUhWKyktLhSKNX3OSVsMX3we80E
         dGP1adFRrUjhxUlurE1KlsZKpgpJU9CrCZcuoFsy3WNvcUiQv8kssiY8ETeFYKhwj5wt
         eICw==
X-Forwarded-Encrypted: i=1; AL+hErE1H6uOaZ8Ys7BZ8mk98VIdKPfu/9vh4PgSGYq3qEl7f5Zu/2SFC327r94W3eCwmZvBdGZV/Re8omMsvbGTgA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ae38ryOSGau7OCEBRaLrG0iygaFkJtNEdUJxKWoswaeYyM1QI
	U9xlCcrZAd+WEAQUZDMCykKf5rZ6WQBdCIikLSojPnwK6X+zFqHfo9K3N9lvRyy79MWMm9J2zN2
	phemrwAHJdzt+IXbyTs59YfEnBWPxOOXH/jpsQcytCgFmycfnXMnji1Eg161mzCfvZAgHZ3qxnM
	qVZw==
X-Gm-Gg: AZFdTZfXbhdT7luLUYBY8JXcBsVXYAitrjxlcGz51Vk8OkOyvHTvIfuxIa5eM0hFf3/
	vDH49Y+Wwh1biXFmykYVHsdkrPYxuXvcclP/80XIA530lfudiI7sgsKEZRS6q4kpSVFmqElpKvk
	TqGF/222Y8KbOGQLnjUS2qG4iG6RryMKOLSELS7SAmRdtySNxj5H6258sbr2o5AjdyhcHKfNIxd
	UIwI0rXexlocLIYx4Lq4YfjImmtMo5O32scGDuF0FXVJfwlbRez/UqYQQUfctgs/Uy97gy1zQwl
	g6f2A9Zf2TNpmDUnnvgOp27+Al71CZ/vNY1zESEWZW7OaqToK6dGzUFMSsw+W3bLvfJPepNCUkR
	7L/iBv/ejs9ED+m7sbTbGpMSM16mucTGvCyZx5pJhwkGv9FDkN0f9izEvlOXMI/U=
X-Received: by 2002:a05:6102:41a3:b0:7d6:a8d7:fd6f with SMTP id ada2fe7eead31-7dad6a1c257mr4698801137.21.1796403442168;
        Fri, 04 Dec 2026 08:57:22 -0800 (PST)
X-Received: by 2002:a05:6102:41a3:b0:7d6:a8d7:fd6f with SMTP id ada2fe7eead31-7dad6a1c257mr4698777137.21.1796403441639;
        Fri, 04 Dec 2026 08:57:21 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm6146952f8f.43.2026.12.04.08.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:57:20 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:57:08 +0100
Subject: [PATCH ath-current] wifi: ath12k: reset rx-status flags in
 ath12k_wifi7_dp_rx_h_mpdu()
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
Message-Id: <20261204-ath12k-fix-rx-status-v1-1-1c6d7dd4c604@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KvIX2dAJRT0KqULG8c6FGwZTRFC7
 h7oO8A70FmFO6I5oPyTLp+GaNxisNXUXkySEQ289Tfn7UppVOffVGSSTuojjb1TLvYZQl45ZMZ
 i8FUuMv/tHWlU2nZVbgOP87wAYnege3MAAAA=
X-Change-ID: 20261204-ath12k-fix-rx-status-df0b99d4e9de
To: Jeff Johnson <jjohnson@kernel.org>,
        Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NyBTYWx0ZWRfX5oD2LLveHSKQ
 IyfdAlOF1I/FW1jqMQJMje6B8FO+9TkWYW+vu+6KDYm1cW2WWK0a7d/6GxNPpmdP5LWMTKpE749
 K8GryP0LdZ/A63U3Ul4f1QJoz/jYRxlKjdIhx6O4vzcmiiihyvnwZn2iUetld8DRb0GQp8BH3Mc
 zNmjk7bGdcYU4iAm8iw75U+zH5wTE4KdpiRcNSitx21PVCAZbOEkomd0ow9wCqcxVGyP+o/n45s
 M3ygIuGBJjF8C2+KOWXnjMBKnIOU7ACgObtpmqlBA2ijq5XFisJsjoP2VB4T2CMnccgE8Th7phU
 uTNaAt2O5CbtAwKlPnhgPXp4C3o+4qAewou07cs9im1xeDZS0BgfV7F/T6oQG6s7mDNORBQK5zO
 ozgFt9ikraBOjfnEG667fOEbV2th9mL+gBK8jceIJuuX63vZqQosx03lVb6r/q7Z8siaGP8bPp7
 YpY//1zTaNJr8/yVDlQ==
X-Proofpoint-ORIG-GUID: 7rVVzZWiBdKInphr8sB7lWkOn2_RzPQ9
X-Proofpoint-GUID: 7rVVzZWiBdKInphr8sB7lWkOn2_RzPQ9
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12f0f2 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Jzp5y8E_7IvLzI26OsoA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NyBTYWx0ZWRfX9HkD6cVNy+qB
 wCh0fZ3swqOl8FFEIzvZ2os4IS5JvaiGVpIxgPeBryueDhjSDR1wxtgnu5pkmN/Jc01lEVf73kG
 N0p8EVzXDUZ5Rq+ix0BIQxdHatLOXow=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040067

ath12k_wifi7_dp_rx_process_received_packets() keeps one
ieee80211_rx_status for all the MSDUs returned by a REO destination
ring reap, and ath12k_dp_rx_deliver_msdu() copies it to the skb of each
of them. ath12k_wifi7_dp_rx_h_mpdu() clears only some of the per-MPDU
flags before filling the status again, but it also sets
RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and RX_FLAG_PN_VALIDATED,
and ath12k_dp_rx_h_undecap() sets RX_FLAG_8023. Since none of these are
cleared, they are inherited by the following MSDUs of the same reap.

A group-addressed MSDU that follows a decrypted unicast MSDU can then
reach mac80211 with RX_FLAG_PN_VALIDATED and make it skip the replay
check of the group key.

If an MSDU delivered as 802.3 is followed by an EAPOL or decrypted
group-addressed MSDU, for which ath12k_dp_rx_h_undecap() rebuilds an
802.11 header, the stale RX_FLAG_8023 makes mac80211 handle it as an
Ethernet frame: the frame is dropped, or its 802.11 header is parsed as
an Ethernet header. This can stall 4-way handshakes and group rekeys,
and lose decrypted broadcast traffic such as ARP, ND and DHCP.

Clear these flags together with the other per-MPDU flags so that every
MSDU starts with a clean receive status. RX_FLAG_8023 is set again by
ath12k_dp_rx_h_undecap() when the frame is actually kept in 802.3
format.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Fixes: c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023 type in Rx path")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index a32c804403e8..12a3e6847d59 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -386,11 +386,11 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 		is_decrypted = rx_info->is_decrypted;
 
 	/* Clear per-MPDU flags while leaving per-PPDU flags intact */
-	rx_status->flag &= ~(RX_FLAG_FAILED_FCS_CRC |
-			     RX_FLAG_MMIC_ERROR |
-			     RX_FLAG_DECRYPTED |
-			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+	rx_status->flag &= ~(RX_FLAG_FAILED_FCS_CRC | RX_FLAG_MMIC_ERROR |
+			     RX_FLAG_DECRYPTED | RX_FLAG_IV_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED | RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_MMIC_STRIPPED | RX_FLAG_PN_VALIDATED |
+			     RX_FLAG_8023);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;

---
base-commit: 0ccc0a1ac5af4f7c3398c6130930235839ac4d10
change-id: 20261204-ath12k-fix-rx-status-df0b99d4e9de

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

