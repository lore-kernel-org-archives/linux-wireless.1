Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476749;
	b=mLDNlrEWnqHJwhrmro9giFRyBwNWBsWDz+k8+W7XFw8hgE5JdNzqeSqiAcyMA8ey5Kmj
	 xaScPLQJjgq2YWmFDsQpU+LOA8OdlVgoo+NpRcjfjIzf4CCul04gG3rsBmvHF8jN76+sp
	 4t1gi+tDYe/2sLnPvZI7q58XRLqRrrAM9Azfn3gAQGLsUmRzec4m78je8agyl+shmqxqu
	 2Kd1u9wWsS3FzypfpRwEFHerZYo14gffZ/MvNpxTXz7RrW7scLeEeT1tPYgILHLVBPMmu
	 O1ycvK+eDFw9wefAuSt1+3u8S8PPbyuW04CaDdotf8hs1P3GYkTveaFBhz3EWkMLQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=;
	b=CSCE4fzPWs5nHrtiidpr1DtZjWh+9m5Xd3lf1L1Kf3gkFN+T4qic6BR0CA+zbscVF8Xl
	 COYROX04a4PsQ2TMC3ZVktANGIh/sx8DOFWcxSq+QFqaVcbIqZPgWdnjMf2crulCjnOt2
	 ts5KdeqpB9/ScnHhc4oWy9/MI2kwBw1gS20zD2f8IR1KMXvgINiGp75qSwgRJR0XJ8Wa0
	 HeS3To0BYdAFMOIdhYEGgUG+VnR1qQSFht92aF7EoBurnbxhxKqdBFNHJ8OcT9hS8s4WD
	 pVstXKGn5neYq7fQU9C2nVwkPQ/tr1U3zobzmSKI5+ZKCbEBGXMTcHVNEXAX1LLhKkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkuczdZU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2r5IZKl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA8D606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkuczdZU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2r5IZKl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuxIO394172
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9L
	TYGi7cGA=; b=FkuczdZUXv2HPuPDf43a6F21JlYXdFNHV6c7hYKzpQ9ffA+yEGG
	T4BtXBAarDBwhRcuXV9GsBUdT3TRTyE6sm1Tah3qn3d0C/JmjsHh/bY52C3KEhoc
	Wi68x1ixi8IOQ0vq9A7MSi4n6N00ehZAb4UsmpxOVza9lnZL6SxeL7DrtTps2dwJ
	LzbtUuYkcOtC7R8ls+7+iFWPwloAEgfokoti/SgAGJl7TGEhcOO9EumaEwwGEyJA
	uEDTo6W68Vgh7a2Khb0+fgjSRpnpAEuW4suHjeVB7g5yPQCD7hUpvdi9Icgl5NR2
	s/C33O2HMXuXN2cqSRh/uPFvGo2d1WqqT7g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46m4pv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:05:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so311639a91.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476746; x=1798081546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=;
        b=A2r5IZKljixEAnRweLzEKD/HpJ4jeDColPpb9wEYfTFNMRqBePcMBer1sZW0x4GdPt
         YHTxf76wgtd4UulvFg7GBJkd2Z/bzySgxQh/cB9tNqsqqXSmia283vjWZ5FuaZWoE3An
         y/rOhWrI6pcwT22lGEPHACI8exQoTADQbC0VpXB3qnmL2cdVJvsemsbi0/qRo7R1OUCf
         r0j/Q7fqo7fG/ZZ9bLeDfAXG3d8hnZLIR6mZTsFrVejWjvStQaN8UA5IhzZ/AIRHZ26I
         qDIgCHjB1rHKWejFkncDtqY8YpRFaJZGnzD+hslzbkyVB0RyJ6pdsH0qIOCmWjouQeWI
         4ITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476746; x=1798081546;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=;
        b=irBJU3ngHjHTHjxztvxzWltNxxpMLRvXQsd0vUTW0zY7IGSIJSXI5oonGaFfcfoQJi
         TRB9H8yw4F5EKe+2M698KQq1EEIfObM2tFsya3buTmAgGCkpfqFIGL2aqw6wFW9uj2nS
         s89BcZtd06ePuvgZVW1b/r6w2c/nXrVaKhdtJLoWiOq67a4aeR9Tz3vw1HJ1GgQa86eT
         hZTIzZskFUg4BXvQWiscc43pThEOfB4DtkgRJuV4WKft3+FkTmMzhF33PiteZC7b2TyF
         b0BXINOsWGrPeUZIbI3TS6qN0qC+9/mpUl7m37YNVb8npfLcVqKo1VStqHFAamrLk/+G
         TD1w==
X-Forwarded-Encrypted: i=1; AL+hErGgmE6BFXHPEG2ib9PWSyEZqALpNUyRM9jhduKUE5CFFOWjL5b5aoJXZ1/CZBdyy/CvNwGeNODKi1fWT4BnWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkWJTP5yEHb/iTuN8X9kzGwVQ6eOVWjoZIiWJkzHFhIFilhDDr
	EQya0mffXNx2im61edwOxM1VB/KBbYIsS+NUioc52jd0LEZXbaoEbqnWgBfQgjcjBwwmzzcvo0z
	VjKbZzAW+73hW/EAaUBTn9xtD213EGxRm59Sil9O0/FhZ7whSk9qAHT4JLuZ3vQaPrc6DD5c7Eq
	FkhKld
X-Gm-Gg: AZFdTZfg3UcyG8j1XsWGiSIt+lX+2uIZnlCOdMIWT4w1/LyIq1bgT2wjsfow14ZrIQ8
	PTNoBP12QZb0KgZMJs6OmyTGsI/SYK4feng9cCgYQLhddtCBGwxUxTii819KdPGvnAePNFAln08
	u5703zLWW6/fWStOmu+56GeIKngOrjzhNDAAMFlvjJBnBaf1dqmu4URJkuWy5GdEI2ygBxExCaw
	p0M8bOziY6oWJ3l2LkP0y4B9/WAHFCpjnHL8o9dOCym4pGuWs8vq3FauNnjJqNsEa0ScIjkQK9G
	jaSwfR9gCnzp5dS9G8b/upXXPcDo3EyLGVCjGaA9z1ol0fBcoM/359VIBom6v2dGcuqunC1CsXV
	Fipb/pV2GJQlHdL7wUYwalpsv+rupHDt++5kRMBOKdQdkcG4PHX7m1RZKVSTCyWWNymF8KKclhu
	RQnlGxaICTF6M=
X-Received: by 2002:a17:90a:ec83:b0:3b9:48d9:45d7 with SMTP id 98e67ed59e1d1-3b97029efd6mr293579a91.57.1797476745879;
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
X-Received: by 2002:a17:90a:ec83:b0:3b9:48d9:45d7 with SMTP id 98e67ed59e1d1-3b97029efd6mr293547a91.57.1797476745390;
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 0/2] wifi: ath11k: fix firmware crash recovery when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:36 +0800
Message-ID: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b23518b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=wV2vJDRBvtx1sA61hdoA:9
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: nbYKYGW2IM3T1EVk4KVDntctjrL8cngv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX0/vqhvFZOYdK
 +Rp3IiKn1UX2SqNOSgClSLrcT2Nv8OdX2Tm1RTwlq9uqCn3VC1TLNcjBsNmuZL0VO5eCOd0yEtS
 XMn78jURTNrK4BicLX2DcEGNu3RH5Ig=
X-Proofpoint-ORIG-GUID: nbYKYGW2IM3T1EVk4KVDntctjrL8cngv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX5JxcRCOjLkQo
 yRYMF65GgS8w6mFyTodsOCaJkN9DqL2muwuDFTnuDooS9uilFvFAddZ1rKMRMbBBQXQQDTPcqBv
 Ue3QUKIGPWMOvNpCtS4rvXzMeiZTV4Tb0swcu514/IQOW4taMSO3hbpPEZjv7hXy5CjQA74iI6G
 C1g7R5Zns/VVbGevmWeUr4RLywoNmPFPd7CQRyE19i0MQJemvTLB1HsWyWmvonhTaHCtaSwupTF
 nnN+WRRzBqK+74OPuaFFgOlVG4MPG4uO2HjZboegHwVCefzR2pA3cnBA3wmHuCqRSVQiNHIQ2Zq
 HDQR2Lap7okp7Md1JBsjNcHS1O1cX88KbtLjZKUXpPP23QVUj3pFFpcVy4vuwm0Q26FDFZ5yOJu
 UyveA/qoPgAmo5u3FsE7S2C64C0MnQnPT0Kp1WFrisafg+ly3tMEriODgf0/t0HNzaA1l4X70wm
 TwdbCEYS73LYDE7wFGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170011

If the firmware goes into error state while the device is suspended
with WoW, the WoW resume fails. ath11k_wow_op_resume() then returns 1
so that mac80211 restarts the hardware, while the firmware is reloaded
by the reset work queued on the RDDM notification. This series fixes
two kernel crashes on this path:

 - The IRQs are not enabled again when the resume fails. When the
   firmware is reloaded they are still disabled, the HTT connection
   times out, and the next suspend crashes with a NULL pointer
   dereference in ath11k_hal_srng_access_begin() (patch 2).

 - The radio is not halted before the restart, so the old arvifs stay on
   ar->arvifs. Bringing the interface up again after the firmware is
   reloaded then corrupts the list, which caused a "list_add
   corruption" panic (patch 1).

On this device, the panic fixed by patch 1 is only reached once the IRQ
problem fixed by patch 2 is gone, so patch 1 has to be applied first.

The IRQ problem was found during suspend/resume stress testing on
QCA6698AQ hw2.1 PCI, without any special test code. The list
corruption was reproduced by forcing a firmware hang during WoW suspend
(test-only code, not part of this series), with patch 2 applied but not
patch 1. With both patches the HTT service is ready again after the
restart and the interface can be brought up without a panic. Five clean
WoW suspend/resume cycles show no regression.

This series only addresses these two crashes. It does not change any
other part of the recovery flow.

Wei Zhang (2):
  wifi: ath11k: halt the radio when WoW resume fails
  wifi: ath11k: fix IRQ imbalance when WoW resume fails

 drivers/net/wireless/ath/ath11k/wow.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)


base-commit: 79916aecb9f36c8213f7ef1024a59fb930a11839
-- 
2.43.0

