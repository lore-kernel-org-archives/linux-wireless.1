Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400521;
	b=H2FycfYvVQSN2J80Ln1xmUBMd1d8vbWNcHgo9gvQZ+g5v6vVWfax9lCdHiUHeq4AvfWh
	 ANcWR+bFp4p/4BoPuUXSmwxvFG2aOgRH+w/7suCApetHpQHQnkaE4ZegVpw1g3zwlvcL5
	 bKf9YQRuwJAT2rlg8j+2gfZV7IAJEbrR2ePqPxK5O3aSg9v+Ki2K5sOUQKJNJEo8CIaCQ
	 SZShsGMXCrevj0+9a+ABY847k+KsIV2disrWNJZUYJwa7JnntC+IdEi3oWWACSgPa+HyY
	 821VtcJ+R4Qh+jB/SPcGScvJEz55LTrat/4uXLDQVDAxtXC3FZV7S6ywIUiGg4qm6Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ckN+srTFj3vXOwbqKBLR2jPwOTvhqD05PHHptU339bc=;
	b=LBSPI8p7KewI6hhAn6IhSO3HbR0mj44xDbspyunOs2vcKPOzBRB+VR1uSXsf5frr/QUE
	 Z9XDMxDBJiqy2Q79vmu8oQAem/AvnJ6/uOMEepf7fm9r06hQTTw363YeGoSAMGoK+t9yX
	 3CaNeXwZJ/9wfrtZsMi6pA8ftOoefNkFt902m8XT08lqf+zrIM+N/CdBOYdBp8kxCVarV
	 fEjZIoLpcuzZKEABGoTObCHKXGXRyIbsfnm8qBXfD6QwadfhOjO/A299pQOt6NK+0SvyQ
	 5kSB+BvZgT0uUrHLFas4LoG5PR225wnd72/NS5xsPToxncQeH/Kvb6PO1VSW0Z+V5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fMWOaVGG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTuaq4It;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FA8606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fMWOaVGG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTuaq4It
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1rJTT1779074
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:55:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ckN+srTFj3vXOwbqKBLR2jPwOTvhqD05PHH
	ptU339bc=; b=fMWOaVGGs2ZYjxUsYtPcKlzF/1ltpPwgtd8XpQJYMKnsHEwoqv8
	79mh8/Vcit43D0oW93LAgsHnwgwv6Tg/Y87rOIP3+R88LBRLHYDs/30wS8KNaIc0
	bI0ihE+FUwlGvBOUtuhEZ1wm4Bk8SjmqXn2bLGNThhjfKgm1Bwa7ihrQqVCiextA
	4woPWJEXd2dVuaV1C643p/HkNIiWP8OgzCxEd8h0/cuYslwNI/v6e5DUgwGopm2A
	0LpNoUq8hoKsNWqFQpOhAdxjifBgciKm4XcI51f2273uCzXZcEpAvaVEizgwNXj9
	KwQWZqlzJ03tHGLiX7wAHOaKXQPB3tk0X2A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcft4df-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:55:19 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso15458295ad.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797400519; x=1798005319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ckN+srTFj3vXOwbqKBLR2jPwOTvhqD05PHHptU339bc=;
        b=gTuaq4Itb0gAqbmDTgjV5RThcaVx3e7NxSqvFzheadOMdLemINQaNeNmt1CiWi0NTT
         H3+k/nKP6sWOogzqyUUM7TP0etJ0NNjJf+SxnLoRQfm1Jc9CnzLJl7EAjCFjNvDzILN/
         2Qa2H5krvCkVeoXHB+LvPgpx57TGdY8a8sVmrFShcok/kTnEK6428B9DzP4O2Xx2h6Nm
         KTAENidVuhSijmGv4RaDVv4areLbCME8O4QGUWf3NWGtD8lxVpmnis1JfHd+4ulF3tZa
         MynwKsMC0zoPqNr4KKfyeahKJRtuwPKgiI7nb8kmEcK4pcgyLky90knsQ9tH40vmPh0b
         km7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400519; x=1798005319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckN+srTFj3vXOwbqKBLR2jPwOTvhqD05PHHptU339bc=;
        b=J7MrPBuKY3HYSnUdmuH8Gd2HzmihD1prZguaRDNR6AiDQulYHCmHGIrcdqKJobdkT3
         gbUfi0ruEfEKpw+L1ZrqyInNermt3wy3rHFU4ZwYkS12SK2MGNVVQ+xHzWAfJTiKfwC2
         tCCmE3ywwLlza+0QY3lppfFFICjF4cksp9ASSV96SZbf3DJzJqZvBxUOJkinDKrX8WLm
         Qv7rnzZO9yAmeyz0lMl6yT/DF55+GUaDfPp1+N2TF0jAYAIaFzNAJxzityrBeUk4FOLI
         SNigjPPddN1UoO88sSjcouxOsmnVkilPSMxtik35QoNISs6/+NttGWKeIEP42SYHKl0+
         3vaQ==
X-Gm-Message-State: AB4q+uEgoqwbOutSa7+1j1CdNcah7Wam+M0zxf37crM7cu6HE66HtXuc
	5neKTbK26zODcMyO4EwjikltYxaJBxBUvWPee7HeJsrIQTLFPjhiNICvBfgt406jMtMxFB83gy9
	r5PaIWinBplHG6kII3Sbn82GUlrUwbUFkpr1NcbXuUR6ypwckj6DAgWcOanY/uu5NkdTf1g==
X-Gm-Gg: AZFdTZfmTKfy2O44JUfYYdw42/OzH0l3YLlkQ4OBhakmSt3jDkT4B8qj+smSZbmxTSk
	4boVxcVb6v1qy6r2ko5FkURevbcLWlve9ZwZPwn+IH6qk95K9nXSTmAF2WtgRFJWLh6EK0zwSc2
	6Qkyixk7vQl90JNMt7qGw2hwe0xoeO/JVGHzRITrUIvMLlkcu14uM0iNmYH66HCIKmAO6cWWgmp
	TwnGHMv0vaZB21vBiDsk0811UJoe0tUgkuFCN+6Z3Tda9BN1QN377/z/aNhynVS1TwC3ZheGwG/
	A/bOhxQLUqW+WQrH7nCTE0qAythxi9DwRsMHU+DvqDsW7U1S14BKcBq0a7BjMMielusY69j+MRF
	Q1lTeqKyy4Y2xnA8K4sfUhc6u/q2T/WoW/GFrSiO5UCiw0AbQWM2yzKFLGBw4AhiZbOUbs11KXH
	C20HUTBdsao0B/sF/WMzcmCu+Lpk6KVEEI50KcDsKBEvYmw6wlm2uX4n0glXR/CaN9ArUyX/ShA
	2RFc3Bj1IOjiqb/ixanHg==
X-Received: by 2002:a17:903:2289:b0:2e9:821a:5527 with SMTP id d9443c01a7336-2f51f26ab43mr13696235ad.12.1797400518672;
        Tue, 15 Dec 2026 21:55:18 -0800 (PST)
X-Received: by 2002:a17:903:2289:b0:2e9:821a:5527 with SMTP id d9443c01a7336-2f51f26ab43mr13696065ad.12.1797400518155;
        Tue, 15 Dec 2026 21:55:18 -0800 (PST)
Received: from blr-siroccolnx01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm35043375ad.49.2026.12.15.21.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:55:17 -0800 (PST)
From: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        Ondrej Machulda <ondrej.machulda@gmail.com>
Subject: [PATCH ath-next] wifi: ath12k: fix NULL pointer dereference in thermal cleanup
Date: Wed, 16 Dec 2026 11:24:32 +0530
Message-Id: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2227c7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=H89nKPEaU5uE_j5nmu0A:9
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: Ljb1_urTOojxhxJTKYYiIPXPdeja29bk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfXxsg8GgrBHxoI
 6KJgOpJcqhgkWRhEceKEWTogc3VqtV62eKAaGsLUZVambmYAYk1HrfvVPZqHWiVE0pgNseFNGQH
 WsPt9MpPiedcioQ5/zVG4ofNjI/VrWIq12luXSHSoFyUXRZpAA3G/3DJdsVf27Yc7IVlKIsSDsK
 ABOg7FmVoEjsKKRBvQea/kwOTqd1BYQnN10s7r1wbe402fbSyaQOZg8LwEVa2fujuCnFga9ecbt
 x4Z6+A00EP1XvtsiHMqxoZi1liSpDZwV3iy6Zi2C1mOwi5IbSvtvg18GnD79fh3adiwjhuKgCrE
 MEK82UPgy38BAkEzhMJR3f04sUsodJ1x4s54doApsKsg6NyE22G7l/vULH/9Rmy1y8h/2HjIv70
 ax5PuqDbUtLSW2Ma10UCVTvsCowqhf364cHwT1iz0ZAKRgRnl3kIy1fJ6sVTlMbGxdcIdIw/g9X
 V9lia6fyOBCseZkR0Bg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfX9/8I/UxOUtbn
 Zljgpr0DjEs3dqoEp6HPgpQUOLth8H5EcuiTJGoiHRdbLDo60bh8YjSQrDr4rVcTARnJDpXD9oL
 FbeHT1In41AIGqUlxlK3hpafteVp0aY=
X-Proofpoint-ORIG-GUID: Ljb1_urTOojxhxJTKYYiIPXPdeja29bk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160023

ath12k_thermal_cleanup_radio() calls hwmon_device_unregister() on
ar->thermal.hwmon_dev unconditionally before resetting it to NULL.
hwmon_device_unregister() dereferences the device pointer immediately
via dev_name(), so if cleanup runs on a radio whose hwmon device was
never registered, or runs a second time after a prior cleanup already
set hwmon_dev to NULL, it crashes with a NULL pointer dereference.

This happens in practice: ath12k_core_reconfigure_on_crash() calls
ath12k_thermal_unregister() unconditionally during crash/failed-resume
recovery. If the rest of recovery then fails, thermal is never
re-registered for that radio, and a later module remove runs thermal
cleanup again via ath12k_core_pdev_destroy(), hitting the same
hwmon_dev a second time.

Guard the call with a NULL check, matching the existing safety of the
adjacent thermal_cooling_device_unregister() call.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: cd93e8c23ebb ("wifi: ath12k: refactor per-radio thermal hwmon setup and cleanup")
Reported-by: Ondrej Machulda <ondrej.machulda@gmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222385
Signed-off-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/thermal.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac1..49c9a0854135 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -260,8 +260,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 	if (!ar)
 		return;
 
-	hwmon_device_unregister(ar->thermal.hwmon_dev);
-	ar->thermal.hwmon_dev = NULL;
+	if (ar->thermal.hwmon_dev) {
+		hwmon_device_unregister(ar->thermal.hwmon_dev);
+		ar->thermal.hwmon_dev = NULL;
+	}
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);

base-commit: 177bc62afe97ffe44d9cc844859759ad14a98110
-- 
2.34.1

