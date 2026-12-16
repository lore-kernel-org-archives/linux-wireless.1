Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448758;
	b=FIIMRXkPRvNO+GbMdxdmPPY68Y25tuXus+NJ+CL1jnGVc+OrczZGX8vQWXtLYPmHmcfU
	 jfesVC8JK3YFCSLqXgx0Kkd8twmFvaxvp9yaZZmVmxNqEyfBEj+7oyKGHzXn1nMUTpj3G
	 oOy9rh54viwZrK3EtnJZ/I+r1JAZbloyPY5vbaJXAH1iS+7b+bbRBzpYN8k/XtnL/+prK
	 gW/EBwB0Ukz1AMt62OKevSUVI0XRne1vM5IK7ABxrdgofm+1LPEWj/qpvqZqX6fkzhE3B
	 yy3ZFulS2oqqewcKaw76FLn0CLtAQScGV4RBN4PUmFLI4YVF+CmPvQ3jTjfwNCT07Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rAy0ATOWWaADj6NJUUTCzckB3fe/J7axy9hzHFiF0SI=;
	b=0Lte4iWOvb7DjpSM5PdUaPMeCR84P2Gn/M5qVAWhbunhkygjnwdC4k0BbKw+BtWp+Oyw
	 6l9E8dyBzQUFPK0TgMgq8xG5weHohMT6/TcSSL0XF/CzLVvr/Rnx54oJqcALBvoVCAo1t
	 X1MQIRO0Gu5kPn+muo3BFhTOITWmDJIqRtlAGi0z36JUWWYtXRGBZ2sB2yRkvQnSHkNum
	 7uYLVWCQV5dfh/Xtfy00D2Be88badZZ+DlBiorP0g26MABhHsz0UHYkdBwF0G+E+z1jNO
	 PNuw9X8rZdLsNu7fm40/o5CgHj7aAnBW1qRuNKSVrxUruJIpZWNYaJ6a+lCa1Uo82/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnXqfB2T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VB/EGZwf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF68606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnXqfB2T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VB/EGZwf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH51dJ450634
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=rAy0ATOWWaADj6NJUUTCzckB3fe/J7axy9h
	zHFiF0SI=; b=TnXqfB2T0TfDgMUBVBlp6KnTALmOsT0ruwF5S6GQ41tYopejC/l
	BTEDQmRu36O7t0UvfqglNJk4QKtJLZlP+YTPuHFw4VjtgInvhr+g61Z51MeuuY0X
	kswYJr1m4BPqjpXbVn+gQ7IkPlLFQa5CzNPrq7AITpUPLEvtNmZQ73zY5/rBrgCH
	jn7g7sDVwwFCG0Q1VGA16qB49j8+GnDjNzWOsrPuyShtxMPZHn7xqg+s67Z+QAQ2
	S70F4vXLT+I+MDd8X3Vybp+QQBTShRJFrtV/PLydKEwxPOTffBPVBt8iFevJDAQz
	ZzM/5Y1gl6Qkp3x90/srdeNI5zFVF7TelTA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxgmcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 19:19:16 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso21835765ad.3
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 11:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448755; x=1798053555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rAy0ATOWWaADj6NJUUTCzckB3fe/J7axy9hzHFiF0SI=;
        b=VB/EGZwfGxpxYIE1n8eaBKtdPvvtHHVx2YYjeoc2FdAXw+UpVwpynUZhdd1qVKFME+
         qV5JPzUrHQ+piNxfFU9Ta3onsG4Ed2qU4oDGLzEcFL4vXIrzIFMIf7UlZkzgSegntMNL
         vkVFuAZRvmToZYBbMpylv7BLMLkhu93oF2TWs8E/HtfZn/P1O4yKUYLeN/+zqITuaije
         /DiOzLy5GPN7DRFpjEDEZzSHIAdbzG0FgGad5upgKRYuq7qXgcwiz+vD5r3Brz0ucknV
         UNZff2AwEw9UVXxAize0R9k4rB2OJ8/aeyoTAXKWXWYxwvAYxg0+I5GhbaLn4VHYLl46
         Fm6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448755; x=1798053555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rAy0ATOWWaADj6NJUUTCzckB3fe/J7axy9hzHFiF0SI=;
        b=jjF9YwO5v2lfYfBsbwBQ0vOcXZFfBl6o1LQLEeqeqXgDIw46JKE1v4Ueud3MwKwysd
         2kcinSFzHw8XBW5lN1PnWzJgzWbjtw4p9xV2NekUk3SIK3Ily+KpXIS0iOr0PjbCP+4G
         XVM3Sa38m48M5aDVQGTeVoDCsx2OfO45FumgpPBPcs8uyIEqe4J0RQ3nEWhyWQLCMwQh
         i8rnatqGVuLq3oJgBI2CRhPFdwjYcUYbpCfamPlN/kWwv8pwdNHsteXKiOxMfhBXOk80
         AiWxikFLnLbHDzpaKlf3fbEZAWTJCGSbHhuc9CkOVxCUh2EX4HaKewt3B3MQdXFc7IE/
         8uoA==
X-Gm-Message-State: AB4q+uHsplRdG1cHcG6/VBFIuWTyodOQb5/19ZOl6CrJF4Wukv77AqLY
	SePlx2/idwt/FQ/djAcaAHm0Rwed48h7FFVszjaUn9wB84+WcATm9/pcH71T1C5Jp83zjS40u8B
	80WN1IF59dZaTc9hPhdcAPApTo3T0d9P7OOn0b7+sB0iLmv/2Rn2igPzkXROfEQfYo7tGVw==
X-Gm-Gg: AZFdTZfMjm414qlPPcmU5TNFZts5kxCGXlU4ASrhXs0tX41DWArsqW0ZW/MTx8R/ytL
	8YmuauYUdYMyyJHIHcrmIlxTWx558DYvOLsBWpNf1beuWz8g7j/dVxc/btTU34PPpTujpYfKvPb
	S53pfIvdS1k/TxgEf1pgb/AZPJPnkY9CGQLZfUYbFqJ+g4BOu65j5LZcupt+nuhPV57apF4PtjN
	jaejGm4KnwjEvJm36QM6Irhiw2Es9KBtzFllvyGScoKLI4jj7EuJX5PFE8hFQD817gwYU7NXD1/
	HHNnjIrZ+XrgId+vskiOp0bySu0olmFsRv8eaKKjHbT5v32bzwT9JDWTQrwo2KJMAMwmJm+6fmR
	lAnO4rf9AiH016B2DfjEG2zErWkYYWUaZMzeCllw+G4G4GtBXwpebJuQVgy8PdhiHU1lYPWvlW7
	ABVmq/aEWdOZRGeAXwd4ann8a+gKaZnYpEgK0r4feN1IXXb2DFsK2xctGpHF+irsrNq8hxsTnX9
	2CL
X-Received: by 2002:a17:903:2341:b0:2ef:e59b:f562 with SMTP id d9443c01a7336-2f51ff0c286mr41786495ad.58.1797448755384;
        Wed, 16 Dec 2026 11:19:15 -0800 (PST)
X-Received: by 2002:a17:903:2341:b0:2ef:e59b:f562 with SMTP id d9443c01a7336-2f51ff0c286mr41786225ad.58.1797448754906;
        Wed, 16 Dec 2026 11:19:14 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm54593575ad.50.2026.12.16.11.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:19:14 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 0/2] wifi: ath12k: fix DP setup and recovery error paths
Date: Thu, 17 Dec 2026 00:48:56 +0530
Message-ID: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: 0cjh4E7KVwTzbrpzt8ikyEkQcQ3B9zvS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX1QuJT3TdM/zL
 NDZjwvQ1fTWl+mMSBE/dqxUpq2iSH9TYIaJpM4IKOeqY3ZNsSU0p9OO4yJSRmLrICtuEBMgnsGN
 IVHeCvRwSSFLkz48qtbRQyROr9UzxqI=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b22e434 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=O7fxp-UiQrExhOH50QoA:9
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX3XnECA49zD6q
 cIOM8gany6YRtnVUj1RnpAciqUP9dVT6NAp/XpS0NS2z/TPM7/yUEVwzahRo5zM0e5xwakNr2p5
 wpE0FEyLOI6dsgx3Es++81ZUuFLeNGEtEnorpUBJJJcniMDAtJyK0GNgE2TxSz4HocKfpkSvDEu
 Kzc/kIgF+6TeYiu/6BVuYWRM2fEtMNUDGP98uvW7jkPN3Apob7EVmOuE6hSJkWGYugiusRDeI4C
 0XKi85ObiXL67huQzVj9q8H7PhrQkSqPVeDVE/Gba1luLpVNUgZGZp4Hf+oN5AICCAJKAhFamYe
 vkirkHKOUrwCc97qiz28HhZJxYZueg38SXFkYfkQyN4fDyM++GsWnEni1E0mtzOvUmOnWiItvNq
 D4kppK2Xj3uHATNxNyr9HxZQKN/Es558eWP+7/9kGiLzdns2dXyMxhNR7jRwpyMHVoDA5aWYeud
 mFtFHxETqBAq1ED76hQ==
X-Proofpoint-ORIG-GUID: 0cjh4E7KVwTzbrpzt8ikyEkQcQ3B9zvS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Fix two existing error paths in ath12k datapath initialization and
hardware-group recovery.

Free TX status buffers when DP setup fails after a partial TX status
allocation or a later RX allocation failure. Share cleanup with normal
teardown and clear the freed pointers so subsequent cleanup is safe.

Clear hardware-group registration state before unregistering and
destroying MAC hardware when MAC MLO setup fails during recovery. This
allows a later group startup to allocate and register fresh
MAC hardware.

This series was rebased onto the master-pending branch.

---
P Praneesh (2):
  wifi: ath12k: free TX status buffers on DP setup failure
  wifi: ath12k: clear group registration state on MLO setup failure

 drivers/net/wireless/ath/ath12k/core.c |  1 +
 drivers/net/wireless/ath/ath12k/dp.c   | 25 +++++++++++++++----------
 2 files changed, 16 insertions(+), 10 deletions(-)

base-commit: 1336367a89c8868dd3c5c82cc44016ec5f4f4656
