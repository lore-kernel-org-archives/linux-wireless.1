Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397683;
	b=IypKBtRiHRNjcr8pTRdffHqUPGQXdN8CwLZEBjm+JyL5sZQZH3q0iROw+1vUA5E6ljTe
	 kaMTC8616ohoOVbC8OvGKwmlbMb3Mk9LZQhhiwP8qkIU8Sc1Ehs2sNSyNySj9y2XfUYZy
	 EQMh+c49E2hS4aScAU9ttT1SJsc6uCh5Qkewd6bTiEhWGQkiiSGqCpSDcMNHlo4s8CW8g
	 u9PMMbo+/yi7Xs77OrCu+6dRDK6IPl6ZWeceyF89wiog8RMyrJgdXc4KkXztxzxkBvcth
	 5rOtFb/99r1RGDgQQyAlkbvG17RG/j0k8v4ia+8skFarPKVuwFouWR0ymbNaYsGgmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mRiX9qBI0SFJQejSvR43jCKO2ft7g5DpXJeCs7Ja600=;
	b=0p6XtP8IRQQEZ5QK+nvBWboGpiIPIzEPQmVmNqvwneaOjdgao/R86kMpVebmxsOSFSqu
	 QvPQvPpJ9WOoPKX+2T7Z51XLGQFhYBTjuHoDI3eT9OK/WbcOX4eUO+XqnhsSHhk67iXe4
	 PhTGbkGJLLeGZer/4RzjrvgSVlyBcUHdIvE1g9Olz5ak3WYvRuZ2TJGuMIB+9iAZMc5L8
	 ZoVn/eSFa5XHtKgLQ29etDivPlpTLt7Ml28u19RNaSCC1jXcUc8hKCzlcCBksD0uMqQW4
	 TUUgLgxla2MCKNHLVtm/0e41xvFEDrE0lOuUbToT3SwJMU+clN2BvzDwFb8ifFRsg7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X/RT1EMh";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW0t0dcM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C39606A685
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C39606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X/RT1EMh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW0t0dcM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmBri3187812
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mRiX9qBI0SFJQejSvR43jCKO2ft7g5DpXJeCs7Ja600=; b=X/RT1EMhz5RvjoG0
	QlunlLh/sim7E6KFFhWeo5rQxCg6ZDv3khn5bkhNKbHXvlz6PmAs7pA5qNdzWhgC
	DCMJJUVMWVig/uB+O9fE2G6GN8lJtmswymVn7qLdmVL9XNRmYhCSddaLxFAkbqLk
	ky4TFf2LPbBn5OzQSA0VniztaHHGgPhU7JAPiblbvX8q34V+RzEd/utox9AmGODr
	B/os13NAmVd0vhiNKOnoiQnYMXHHt4FlPFtkwhDyHu/CWKz3wS/RPPML+U/fBOVa
	//masKhpYLpeUh/YrgFtEUqvMwmvU7m7zJ25FNkjuBxJhCVOB8s984DLzu2qrRg4
	GeZMqA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9tuxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:54:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531f865af0so881978585a.2
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 10:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397680; x=1799002480; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRiX9qBI0SFJQejSvR43jCKO2ft7g5DpXJeCs7Ja600=;
        b=WW0t0dcMsltpugTm4bvlIiVSzsM4rSTMdvzJZ66/H3JCQisoa+qu991hgL+zjXvXeO
         4MhwdreEyjAHiQUT5QmeQplLHdZKsLKAIyr02c3c7ZG99h6fFLaBzvSB3JNzQyhcnLs5
         pTi9zC+3Mfjgo5SbZgbls46gw89b41dKpxTCmq0JFrd1fTNFID4D1MMF6zwIaIkzZuMb
         wb1KXJvZHrUqSbE8jRRqTCb52c0b5WRHkKSnk58JSaaIRJ+VIKbdBKzlHhOdWtoJD3+C
         hmQGklyMjOBRJhRvUwpKb4+ys73OQ4yB26qPdrP+x44p+aUUmbBEaZMDPKHfPl2PM3kx
         twQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397680; x=1799002480;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRiX9qBI0SFJQejSvR43jCKO2ft7g5DpXJeCs7Ja600=;
        b=m1KkH/Hat/IF7XbKgHtla8pC61Iiec+stdW1037HKzC6v5RIvVLbo3bx2AEi7noxVT
         EppZubPexj5826452nuzG1Rn0shsS3AdPPfnxufo62NCEWKwfUGSUdQZ0oKfmbfx8hcs
         XhzGLRbCLcYNQE1aZiaX+kyN0aBumC17f1j66MOA1gheSmpQSgxJAwutkFYGECppFoQS
         PMPIioQT6VXWOwF+6JBb0TlDgJoTnJJcvteSHejfIOzroI/e1dl1EMDXaRIiwBJ4o4Jk
         9VtiAv+xZfpnleqPd5Ld5Dh7/bt0knrxgJLzKp4pyRUA16GUy0UiT/oXTM16BesrOMZt
         +PDg==
X-Forwarded-Encrypted: i=1; AL+hErE5zqaq6VYyXGlyQGKw1zPslvDIXtLIZUQk6hQYdo0hOu0YPvD/PvQRDlmWWQQp5OVRFCYLtImhX6v5JMdz1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsCc6aGxZgkLOS6TAbhjMcBtCN1JerWCcylErjqpAgT9nsWgso
	smQkpDxV2Lsk2uVgcJdL1h2Yf8g1q8r03cvmAXR8q5LOzj6M8ppBKdTB5TnsnzLls6vaI6YyWf+
	nr4LSFXOS0xMQqfopdqDj5GFkTlMeanzYdQUoEhZ4iG++53TCXRGjVXMW9lsaBlkxoxXU5Q==
X-Gm-Gg: AZFdTZewKiLvmiFdBTRgW4o+mDR2ShAHnQlrMw7VbjyLoQfSZhw7voK03GRDV9LOBhF
	r7VIWU/O4JGws5w1EU9ZYB5udlCzdTAiCZx1gqhx0dLd0pOhSfuP+T7J1J63pBA/dQPa5wahQZE
	6oOGNrQVeHBjFEeSv3nengx+hmEt1OW3H+jbXaDAmHZyTEJ/X/o07YUS7CcmRsK/z5dcdDKOnr9
	NWObllhq02WjrTws3zL8T1d/61+DeGga8YOJOeknhTFMidwKJGT/flDxz+myQYTeaudFbvDOvwM
	GrohjOsot4l0EZ/XSNaK8iIBxR76HyEccT9Q1neJAgOZ440DPSMGHspfCDt1qrAsF4fgZxlzUGD
	nl51A4bFxyJHmr1j5wKbMcnj1b703M0t9Tm+ld4tHccHQyOIPuLSyCLQZSPY5ltvTNxFfXDGLs1
	yDtZ8FcdGbucCvNbM14PR1N20Osz2XP2OLgS6SCiDhaemex0b4AhXh2RIIsvANASOSbLZ1Bd9X
X-Received: by 2002:a05:620a:290e:b0:94a:d3a7:2f62 with SMTP id af79cd13be357-9562c0022camr3021068085a.83.1798397680330;
        Sun, 27 Dec 2026 10:54:40 -0800 (PST)
X-Received: by 2002:a05:620a:290e:b0:94a:d3a7:2f62 with SMTP id af79cd13be357-9562c0022camr3021065085a.83.1798397679834;
        Sun, 27 Dec 2026 10:54:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:06 +0200
Subject: [PATCH v3 5/5] arm64: dts: qcom: sm8350-hdk: describe WiFi/BT chip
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
Message-Id: <20261227-sm8350-wifi-v3-5-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6192;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=WXallmlhTM0rqP9vJ/Tj1pXlOg4clWw1g9txui6LJPk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Zh3E2ldDFF9+2LbpQ/adgkMCle5pGty/T04NVHzkvzz
 Pr+xkCsk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQAT2eXH/lfEzdkkuWLKMin9
 Wc73uIIrz6+IYjQSUQzf9tau5frLdcG35etsjI683u9+kjvlHq9kkfKK4qAFPEK5t4UK/+t9aNt
 lKVkbs/P6jdbeVTzpPuq/GY+w2R8Mebfv1xXVCe9/B4bWC2UmafJ/0tnjIpvdu6RKTn3f4UfXZB
 tL9U4wdV869Cxke7VY5PRNN2cyF6m7Fecp7Z+xOOm2pr7mJxHOzqmTWi4KaYb5zl7NE1EdOn96Z
 av69RnC6wKnHnteNjtWlIMz1r2vNPpEc0/rRon/sh+U5s0s0TiovKLRX68nceWBSPtv+4tFumzU
 twuI9WldXynCFfY1l3e7gPRjyefTpn/lv3/yzYcj3WwTAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b315ef1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=HUr4GDXI46vLnc_GqjsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: iuCm79MRBsyDndqWMK_lULkJnNWoWiWE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX0rAOLcofyllO
 3+yohPXV3+KIoFJMgzL2B4KiMr/Cby0qaTGnqgQ4tWA9FnYckJrBUG5UX79/IAKsl3mFqf1ufMN
 TxkN06X16RG3e9Mqyu6cD6WbAWE3+dQ77YQ0mUgkgLzKQf0iaoOGNvvG/vDGF8vp7/Rhl5qo4lL
 3vtT6Mn51Cwcy2IC+uflauviFOPy1R9Nf9LYqKBNmGD0riq+3JKPJPDPEhux/ItDxhg7GFKgynQ
 b1zP252h9jXq1uE38ozsjWT0Nz4stFYPMVpTGOGEWAbnCbagIVl0nVc6jGpEsUJGGCNMdsHRghz
 4sbhl5WkC+J8kcWrMT+b94pWv/eMSwozQCeZDR75G2BJcKnx6sAX+Ie+zibqmduRItJ6eWwkhyo
 xw9aLDiTXS1nxtGhuYetRf/zxnoPyD5n83LMUWqPjGu5/gflQqeuB94j8pHYpDAszkcl9sbD1I/
 WwfIflxM5qsd14m8FQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXwoTKcJs0oZh2
 3xDGblCDs0GpQi5mgt9AU8R1/mThHLs3MFBQ6EU5XCoy6/6941UIOLj6R0o3IN3+FprasbIBDdp
 1MTP2Ely6f3ofQgDokZbK4gmYDl/pu0=
X-Proofpoint-GUID: iuCm79MRBsyDndqWMK_lULkJnNWoWiWE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

The SM8350 HDK has onboard WiFi/BT chip, WCN6851. It is an earlier
version of well-known WCN6855 WiFi/BT SoC. Describe the PMU, BT and WiFi
parts of the device.

The firmware isn't (yet) available as a part of linux-firmware, so it
was verified with the firmware files from the vendor-supplied package
(wcn prefix was applied to Bluetooth firmware files to make them follow
upstream driver changes, vendor provided hpbtfw10.tlv and hpnv10.b06).

Bluetooth: hci0: QCA Product ID   :0x00000013
Bluetooth: hci0: QCA SOC Version  :0x400c0110
Bluetooth: hci0: QCA ROM Version  :0x00000100
Bluetooth: hci0: QCA Patch Version:0x00001017
Bluetooth: hci0: QCA controller version 0x01100100
Bluetooth: hci0: QCA Downloading qca/wcnhpbtfw10.tlv
Bluetooth: hci0: QCA Downloading qca/wcnhpnv10.b06
Bluetooth: hci0: QCA setup on UART is completed
Bluetooth: hci0: HFP non-HCI data transport is supported

ath11k_pci 0000:01:00.0: BAR 0 [mem 0x60400000-0x605fffff 64bit]: assigned
ath11k_pci 0000:01:00.0: MSI vectors: 32
ath11k_pci 0000:01:00.0: wcn6855 hw1.1
mhi mhi0: Requested to power ON
mhi mhi0: Power on setup success
mhi mhi0: Wait for device to enter SBL or Mission mode
ath11k_pci 0000:01:00.0: chip_id 0x0 chip_family 0xb board_id 0x6 soc_id 0x400c0110
ath11k_pci 0000:01:00.0: fw_version 0x110c80c8 fw_build_timestamp 2021-05-25 21:43 fw_build_id WLAN.HSP.1.1.c3-00200-QCAHSPSWPL_V1_V2_SILICONZ-1
ath11k_pci 0000:01:00.0 wlp1s0: renamed from wlan0

For the reference, the driver looks for the board data for
bus=pci,vendor=17cb,device=1103,subsystem-vendor=17cb,subsystem-device=0108,qmi-chip-id=0,qmi-board-id=6,variant=QC_8350_HDK

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350-hdk.dts | 126 ++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350-hdk.dts b/arch/arm64/boot/dts/qcom/sm8350-hdk.dts
index 47519654640a..bef47eb2dfc7 100644
--- a/arch/arm64/boot/dts/qcom/sm8350-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8350-hdk.dts
@@ -115,6 +115,70 @@ lt9611_3v3: lt9611-3v3-regulator {
 		regulator-boot-on;
 		regulator-always-on;
 	};
+
+	wcn6855-pmu {
+		compatible = "qcom,wcn6851-pmu", "qcom,wcn6855-pmu";
+
+		pinctrl-0 = <&bt_en>, <&wlan_en>, <&swctrl>;
+		pinctrl-names = "default";
+
+		wlan-enable-gpios = <&tlmm 64 GPIO_ACTIVE_HIGH>;
+		bt-enable-gpios = <&tlmm 65 GPIO_ACTIVE_HIGH>;
+		swctrl-gpios = <&tlmm 153 GPIO_ACTIVE_HIGH>;
+
+		vddio-supply = <&vreg_s10b_1p8>;
+		vddaon-supply = <&vreg_s11b_0p95>;
+		vddpmu-supply = <&vreg_s11b_0p95>;
+		vddpmumx-supply = <&vreg_s2e_0p85>;
+		vddpmucx-supply = <&vreg_s11b_0p95>;
+		vddrfa0p95-supply = <&vreg_s11b_0p95>;
+		vddrfa1p3-supply = <&vreg_s12b_1p25>;
+		vddrfa1p9-supply = <&vreg_s1c_1p86>;
+		vddpcie1p3-supply = <&vreg_s12b_1p25>;
+		vddpcie1p9-supply = <&vreg_s1c_1p86>;
+
+		regulators {
+			vreg_pmu_rfa_cmn_0p8: ldo0 {
+				regulator-name = "vreg_pmu_rfa_cmn_0p8";
+			};
+
+			vreg_pmu_aon_0p8: ldo1 {
+				regulator-name = "vreg_pmu_aon_0p8";
+			};
+
+			vreg_pmu_wlcx_0p8: ldo2 {
+				regulator-name = "vreg_pmu_wlcx_0p8";
+			};
+
+			vreg_pmu_wlmx_0p8: ldo3 {
+				regulator-name = "vreg_pmu_wlmx_0p8";
+			};
+
+			vreg_pmu_btcmx_0p8: ldo4 {
+				regulator-name = "vreg_pmu_btcmx_0p8";
+			};
+
+			vreg_pmu_pcie_1p8: ldo5 {
+				regulator-name = "vreg_pmu_pcie_1p8";
+			};
+
+			vreg_pmu_pcie_0p9: ldo6 {
+				regulator-name = "vreg_pmu_pcie_0p9";
+			};
+
+			vreg_pmu_rfa_0p8: ldo7 {
+				regulator-name = "vreg_pmu_rfa_0p8";
+			};
+
+			vreg_pmu_rfa_1p2: ldo8 {
+				regulator-name = "vreg_pmu_rfa_1p2";
+			};
+
+			vreg_pmu_rfa_1p7: ldo9 {
+				regulator-name = "vreg_pmu_rfa_1p7";
+			};
+		};
+	};
 };
 
 &adsp {
@@ -373,6 +437,13 @@ vreg_l7e_2p8: ldo7 {
 			regulator-name = "vreg_l7e_2p8";
 			regulator-min-microvolt = <2800000>;
 			regulator-max-microvolt = <2800000>;
+
+			/*
+			 * This is used by the RF front-end for which there is
+			 * no way to represent it in DT (yet?).
+			 */
+			regulator-boot-on;
+			regulator-always-on;
 		};
 	};
 };
@@ -512,6 +583,23 @@ &pcie0_phy {
 &pcie0_port0 {
 	reset-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 96 GPIO_ACTIVE_LOW>;
+
+	wifi@0 {
+		compatible = "pci17cb,1103";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn_0p8>;
+		vddaon-supply = <&vreg_pmu_aon_0p8>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p8>;
+		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p8-supply = <&vreg_pmu_rfa_1p7>;
+
+		qcom,calibration-variant = "QC_8350_HDK";
+	};
 };
 
 &pcie1 {
@@ -769,6 +857,20 @@ &tlmm {
 		"HST_WLAN_UART_TX",
 		"HST_WLAN_UART_RX";
 
+	wlan_en: wlan-en-state {
+		pins = "gpio64";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	bt_en: bt-en-state {
+		pins = "gpio65";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	pcie0_default_state: pcie0-default-state {
 		perst-pins {
 			pins = "gpio94";
@@ -821,12 +923,36 @@ sdc2_card_det_n: sd-card-det-n-state {
 		drive-strength = <2>;
 		bias-pull-up;
 	};
+
+	swctrl: swctrl-state {
+		pins = "gpio153";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
 };
 
 &uart2 {
 	status = "okay";
 };
 
+&uart18 {
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,wcn6851-bt", "qcom,wcn6855-bt";
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn_0p8>;
+		vddaon-supply = <&vreg_pmu_aon_0p8>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p8>;
+		vddbtcmx-supply = <&vreg_pmu_btcmx_0p8>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p7-supply = <&vreg_pmu_rfa_1p7>;
+	};
+};
+
 &ufs_mem_hc {
 	status = "okay";
 

-- 
2.47.3

