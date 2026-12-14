Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290863;
	b=Fhd2Q5dn79PnEO5HvF+q9Xv+EoIDsM95ZwFZy8czPP5q6QFIDSReREt3JTVNPKsDdZF5
	 DOHexXxAHS3D10DvusHvWH0ybB6u0y7A2VpcLisvVFppqIeKVIEJsOSQz9HW4FvVd/U/e
	 glUGl19bQaoq4N7c1ZgIXuUwQJgG152+OV5IES8h2PLrmCjYKZP2hEm7gwuspczrU/hvR
	 4EmQZyPp6DJLe5b7BcRiR7vsMMTvxavHMO5SV/rYDB4cfQCI33V6zZ9bNeQ6a4UZITpHH
	 4ykPR3Mwv/3TXFgbvraQPbH0cWbsvIvuMdCEtxTQzQwhH/saOp7WRSHa4PcWWErymSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:Subject:Content-Language:From:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=04Hvqok9qtQ2eVfb+3ZW/F1O6z5pn/5q3AK1yWv1j14=;
	b=okBleN+aHxE+yY0cr6jzFb/+bJ8u+Xcw+x+DaPZHyH+HEuhFeTehDyghYTArLdafiUiS
	 WgueW11TsIdHNcd+MrYYUeJG7is3zzn0+CqTp84OkufU1pCyPETHLWFp2Lu1Y+fUJYY7c
	 oFG+wZBSQIbBviCjePFW6BXPFyNm5aOBlQk9CofKNzigRwilnWuhl+ZOGIqMPy3/PWNFE
	 VTtlu4icRDYtyCpk9AzDc+3KZpFx3mDb1qFrLuPLVckqDYqcRdmus5c/8ZQfb91x8UmIx
	 +/ulX60lsiCyBjoarYrgdMGCfbPBY251Bl9EaB44mWdygTVV8w8znBGDs5KpYHpg+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1NgwG8x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elgVHN11;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21864606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 23:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21864606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1NgwG8x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elgVHN11
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6OJY1623563
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 23:27:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=04Hvqok9qtQ2eVfb+3ZW/F
	1O6z5pn/5q3AK1yWv1j14=; b=E1NgwG8xxI0FJ8H5HR229Cv5n1yfPq9P3p/9cu
	CvG0hpp+2fyWM+zGWR5kZp8yYbZXDFMjmSoS1PMD7Ut1DYkGAsWRw2TwBRJ4/nOz
	BJjmQzZEB4ojzIMQtIG0c1XYMJRK0OFRo3FmyEzmaj4c2keEH9x2u2AlpPT1HU78
	5R45PVyHtG9qXvuyeoMvEqTYqWQx+ANkoMhqGe3lH/mMAJnh+n2BH8SdSUiZeSVE
	cYHfs/4u475WMyUs9eVfqSzbR3vuWWOJuexGVrn+tc5FUK1eJe7MZWBAQVvQuEuM
	vPnZ07gRY+TSaHpKkYZ2/VlA/wGpAVZyIDs123e0rMnPldXg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2kdpw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 23:27:42 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so50469eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 15:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797290862; x=1797895662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=04Hvqok9qtQ2eVfb+3ZW/F1O6z5pn/5q3AK1yWv1j14=;
        b=elgVHN11jLy71jCbA/GRnsyZg3LnI8xchBWLdpTBlEalaZcuy8Nb8UxH1wHIKqbuEb
         pMYFeJ6AtBjEqI5D9zLXna0a6lWPGwnNz9BnJ/g8IGDNRB6vdm4aT3ZvQWtBxG0Nr+gP
         ic3FSBI/V7boRDUdCTsPOiNcKB6nDd/GMp09McCfxzN1kuhB/ojvPBIgMA00qto2wkjh
         gyIa+CAnKVRJX6Uqwu5hGwG5l/zhYVVk4hxLQL9pOJca8hF502ncbSG2TMKez/wm4nqd
         3ZzdIhtQdUAOiRjvNNDkqJwU53EwmAsrgDjPkZtO2b7q7zZKKkD7hPG9zCiJGeXQ/c83
         BxnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290862; x=1797895662;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04Hvqok9qtQ2eVfb+3ZW/F1O6z5pn/5q3AK1yWv1j14=;
        b=gUGTjC50zz++aHLTT4Y3jIZpIOazJrUd/k799tyHcmxu4/UhQStQUrpefdMI4h6kRa
         fsWbUyxWek0i3iyceGxr7BECLbkf5mj8hlINY0iZv+R8TRJ7ZcfM9LmptbgIK+ryIq7P
         sV3UjdzZRm99yAncLBDdtQLhJbuSSasHDxhD7ssYGorh37ysvWvHB4Sva997NzQox1OY
         b4E8feIwOINEZrWTbA2Bl5nwj2UfQfqlA4ZjDLTuXvW6dFgAr5WrCwV1f7qzhGzZqkiG
         oI+3FPpK/Ah5aThCvSRmz8SmxMARCRjypmh10B7SAdk04MBzeZCLo40XVXYeVgebv6jv
         gneg==
X-Gm-Message-State: AB4q+uFxruDuhoNKym/V+HUnsIw65cnNKXhpvp2+wZWiDkh+gJJxAEW1
	WkQeB0fSmh0Lpb/qJelKHpqhgFpIsZJON+JbC7+qD1thw1FYQdiPn4f7yd7Gpdgp0EItzPSpTH8
	rlO2gC59OyCcu/mpJglV80HCOTH3cPVImkYGyetGKM1vQBFqd81ivUh9/oKeX6Fjmkk1/0VLrtC
	UmVg==
X-Gm-Gg: AZFdTZf4xNEiS10dNZe496zuh0/9KvoqEkD05JR4U1p5DOCQ7QqPfUp38YyiiadPkaw
	8J3auC893Ixx2sRqPibN79p2NhceXIij7O8DQFe6ErePw1h3K0wX5Afnkp6o2jDakrhUYkSJBwq
	rLYFv66HAsLH+rUdGsmXGIFM2kIlfLA43pibZMju4vSF6mQl7mzit6XqjAKo2cf1nbts6c8z9Rx
	9VKZxr3MBsdojWNPBDFCQmMRX4CQQHauly1n9+7Xkjfj4RMpeBdLah9kVUo9zCHSjNnjj5Q+n/X
	VkjwPYXxUQtP6Ibp7x+/npK60LTFzBX09yd+GW2gAvG5hnSUTPamizmo9OycEqUhC1LAqybUQmQ
	8sGtpLmCBG3SKbYOAqE/fLGZ/R6zg9IWKOfZteMwF7Ynxtq4l3pohPd22HZFX9clEllAdyqtprG
	7mHsyzSWnzMEarA0AsOxM=
X-Received: by 2002:a05:7300:c39e:b0:38a:2384:ca9d with SMTP id 5a478bee46e88-38a3eca636dmr573151eec.19.1797290861149;
        Mon, 14 Dec 2026 15:27:41 -0800 (PST)
X-Received: by 2002:a05:7300:c39e:b0:38a:2384:ca9d with SMTP id 5a478bee46e88-38a3eca636dmr573130eec.19.1797290860511;
        Mon, 14 Dec 2026 15:27:40 -0800 (PST)
Received: from [10.81.91.45] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm292360eec.8.2026.12.14.15.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:27:40 -0800 (PST)
Message-ID: <dcbe5406-6162-4757-b37e-0ec0e6a012af@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:27:39 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>
Cc: ath10k@lists.infradead.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, jjohnson@kernel.org
Subject: pull-request: ath-next-20261214
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b207b6e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=Msx5mZOcC9S2YtWDUiQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: LEfMJQfO2TcWwosTILv2jSJyygFQ5ZBc
X-Proofpoint-GUID: LEfMJQfO2TcWwosTILv2jSJyygFQ5ZBc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MyBTYWx0ZWRfX8YgC6DtCUOLZ
 aOTjPTRJ5VYePUC0j63KRYbteThWn7MbLmeHH+5umESr0Zf4kQc5GvJHwN+ZjBvNqS5uUXAKE1r
 jc82QImuEQVAT0msImaPhMDWE7rHJHf7Ib+G4BVY86UBmFliX+Jhg4yuPPIiycB7/VN6TaiA+U+
 Ckn9gZJKq1w31b3daoAcTJTmvN78/nNfAXxaZ4w42hC34K3vEVgDocF+2sl7hzCWfxAlVTNNyYy
 eTq1UiV78rNtpNIXr0fMjfvatN79Duj/+BmQNux/QsYAaSh3lns0PpPOfy5pGxJ58HbLhTd6ll2
 DDNMFfad+IjT21mEpoXSiVm+RW6k+lbXmT2NlC1zUR1sA1ypgHUeTqF4lhVXRBn+SDrNzYCa08p
 df0JeWm30J5JCLvjYLoM6qg0mE4rXWXCFr5FD3/6WvydIdmPYRhaJ4rrOBMg729YvvsOFuf3I82
 iPevXIOE4rPP59oQWkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MyBTYWx0ZWRfX932hvzGjLY77
 +mZnvGf2dPISPwEE1PSsgmQjLFUT6KSfb/4X56e+uR5L4v94k90RiAImZT3wze+th3Ser8B+dF3
 BstC57vVHumcHZUIVJ/DbQrPSmENAcw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140093

The following changes since commit 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23:

  MAINTAINERS: wifi: add git tree for mm81x driver (2026-11-24 14:07:02 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git tags/ath-next-20261214

for you to fetch changes up to 07bef03ac183424011014ae0186214326d68f415:

  wifi: ath12k: don't count a vdev restart as a started vdev (2026-12-14 14:34:02 -0800)

----------------------------------------------------------------
ath.git patches for v7.5 (PR #2)

In ath12k, add initial scaffolding for the QCN9575 Wi-Fi 8 chipset. More
support will be coming during the v7.6 development cycle.

In .mailmap, continue adding entries to redirect e-mail away from disabled
quic_*@quicinc.com mailboxes.

And across all ath drivers, the usual collection of small bug fixes and
cleanups.

----------------------------------------------------------------
Aishwarya R (1):
      wifi: ath12k: add hash table for peer lookup in struct ath12k_dp_hw

Birk Skyum (1):
      wifi: ath12k: don't count a vdev restart as a started vdev

Chaitanya Tata (1):
      wifi: ath10k: disconnect stations on every firmware restart

Christopher Griffin (1):
      wifi: ath11k: read a station's TX rate and durations under base_lock

Faisal Hassan (1):
      mailmap: add entry for Faisal Hassan

Goran Sustek (2):
      wifi: ath12k: report size 0 for unsupported target memory types
      wifi: ath12k: skip unknown direct buffer ring module IDs

Guangshuo Li (1):
      wifi: ath11k: Fix potential SRNG configuration leak on init failure

Hongcheng Zhang (1):
      wifi: ath11k: add usecase firmware entry for QCA2066 hw2.1

Jeff Johnson (2):
      wifi: ath12k: Use bare functions for ath12k_hw_params::wmi_init
      wifi: ath12k: remove gfp parameter from internal dbring APIs

Karthikeyan Periyasamy (1):
      wifi: ath12k: Avoid using dev inside the HAL object

Madhavan Ganesan (15):
      wifi: ath12k: refactor PCI window selection to per-device layout
      wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
      wifi: ath12k: add QMI support for extended firmware binary download
      wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
      wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
      wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
      wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
      wifi: ath12k: add unified firmware image support for QCN9575
      wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
      wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
      wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
      wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
      wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
      wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
      wifi: ath12k: Refactor NSS handling to support firmware-advertised capabilities

Nagarajan Maran (1):
      wifi: ath12k: move arsta grouping from rhashtable to per-radio hashtable

Nihal Kumar Gupta (1):
      .mailmap: add entries for Nihal Kumar Gupta

Orel Fichman (1):
      wifi: ath10k: reset TXBF before taking the vdev down on disassoc

Prasad Kumpatla (1):
      .mailmap: update email address for Prasad Kumpatla

Raj Kumar Bhagat (1):
      .mailmap: add entries for Raj Kumar Bhagat

Ramya Gnanasekar (6):
      wifi: ath12k: Refactor peer handling for Wi-Fi 8
      wifi: ath12k: Introduce ml_ready flag for ML peer ID registration tracking
      wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
      wifi: ath12k: Authorize AP self peer and use correct peer auth mode
      wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
      wifi: ath12k: Add dp peer assoc arch ops and mac integration

Shitalkumar Gandhi (1):
      wifi: wcn36xx: validate HAL message length in rx callback

Sriram R (3):
      wifi: ath12k: update peer index translation and ML peer ID allocation
      wifi: ath12k: Add peer create confirmation event support
      wifi: ath12k: Add CUMAC device configuration command support

Vitor Soares (1):
      wifi: ath12k: report TX status for broadcast and multicast frames

Yadu M G (1):
      mailmap: add entry for Yadu M G

 .mailmap                                           |   5 +
 drivers/net/wireless/ath/ath10k/core.c             |  17 -
 drivers/net/wireless/ath/ath10k/hw.h               |   2 -
 drivers/net/wireless/ath/ath10k/mac.c              |  25 +-
 drivers/net/wireless/ath/ath11k/core.c             |   1 +
 drivers/net/wireless/ath/ath11k/hal.c              |   6 +-
 drivers/net/wireless/ath/ath11k/mac.c              |  33 +-
 drivers/net/wireless/ath/ath12k/Makefile           |   1 +
 drivers/net/wireless/ath/ath12k/ahb.h              |   6 +
 drivers/net/wireless/ath/ath12k/cmn_defs.h         |   2 +
 drivers/net/wireless/ath/ath12k/core.c             |  83 ++-
 drivers/net/wireless/ath/ath12k/core.h             |  36 +-
 drivers/net/wireless/ath/ath12k/dbring.c           |  16 +-
 drivers/net/wireless/ath/ath12k/dp.h               |  92 ++++
 drivers/net/wireless/ath/ath12k/dp_cmn.h           |  20 +-
 drivers/net/wireless/ath/ath12k/dp_peer.c          | 210 +++-----
 drivers/net/wireless/ath/ath12k/dp_peer.h          |  46 +-
 drivers/net/wireless/ath/ath12k/fw.c               |   8 +
 drivers/net/wireless/ath/ath12k/fw.h               |   1 +
 drivers/net/wireless/ath/ath12k/hal.c              |  14 +-
 drivers/net/wireless/ath/ath12k/hal.h              |  11 +-
 drivers/net/wireless/ath/ath12k/htc.c              |  18 +-
 drivers/net/wireless/ath/ath12k/htc.h              |   8 +
 drivers/net/wireless/ath/ath12k/hw.h               |   6 +
 drivers/net/wireless/ath/ath12k/mac.c              | 454 +++++++++++-----
 drivers/net/wireless/ath/ath12k/mhi.c              |   4 +-
 drivers/net/wireless/ath/ath12k/pci.c              |  46 +-
 drivers/net/wireless/ath/ath12k/pci.h              |  11 +-
 drivers/net/wireless/ath/ath12k/pcic.c             |  27 +-
 drivers/net/wireless/ath/ath12k/peer.c             | 209 +++++---
 drivers/net/wireless/ath/ath12k/peer.h             |  13 +-
 drivers/net/wireless/ath/ath12k/qmi.c              | 485 ++++++++++++++++-
 drivers/net/wireless/ath/ath12k/qmi.h              |  73 ++-
 drivers/net/wireless/ath/ath12k/wifi7/Makefile     |   3 +-
 drivers/net/wireless/ath/ath12k/wifi7/ahb.c        |   6 +
 drivers/net/wireless/ath/ath12k/wifi7/dp.c         |   4 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c    |  98 ++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h    |  18 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c      |  23 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c        |   7 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.h        |   9 -
 drivers/net/wireless/ath/ath12k/wifi7/hw.c         |  37 +-
 drivers/net/wireless/ath/ath12k/wifi7/pci.c        |   4 +
 drivers/net/wireless/ath/ath12k/wifi7/pci.h        |   8 +
 drivers/net/wireless/ath/ath12k/wifi8/Makefile     |  10 +
 drivers/net/wireless/ath/ath12k/wifi8/ce.c         | 404 ++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/ce.h         |  13 +
 drivers/net/wireless/ath/ath12k/wifi8/core.c       |  31 ++
 drivers/net/wireless/ath/ath12k/wifi8/hal.c        | 435 +++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hal.h        | 171 ++++++
 drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h   |  88 +++
 .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.c    | 124 +++++
 .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.h    |  15 +
 drivers/net/wireless/ath/ath12k/wifi8/hw.c         | 250 +++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hw.h         |  14 +
 drivers/net/wireless/ath/ath12k/wifi8/mhi.c        |  70 +++
 drivers/net/wireless/ath/ath12k/wifi8/mhi.h        |  10 +
 drivers/net/wireless/ath/ath12k/wifi8/pci.c        | 105 ++++
 drivers/net/wireless/ath/ath12k/wifi8/pci.h        |  11 +
 drivers/net/wireless/ath/ath12k/wifi8/wmi.c        |  57 ++
 drivers/net/wireless/ath/ath12k/wifi8/wmi.h        |  13 +
 drivers/net/wireless/ath/ath12k/wmi.c              | 590 ++++++++++++++++++---
 drivers/net/wireless/ath/ath12k/wmi.h              | 157 ++++++
 drivers/net/wireless/ath/wcn36xx/smd.c             |   5 +
 64 files changed, 4184 insertions(+), 595 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/Makefile
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/ce.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/ce.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/core.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hw.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hw.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/mhi.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/mhi.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/pci.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/pci.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/wmi.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/wmi.h
