Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267816;
	b=lgl6TmP/dEvenj9VICYRRIfcRmBmGmbHyNdpEA78h9D0KBMj5Iv5slIUdljA7PvQNtNr
	 GBSd4+jxZr8kcRcUyXGIzH9l8Fxt6dzRqFD/IthtrwVTYeydVuSLxi89s9sWPXwwdjnSm
	 MPdAFoBuG3DE73LkhmGx3yYoXTz/+ytCY3bjJzDq/QTYbqwD4Iejfc2GQKh0mbanWmM1X
	 nbJUAR7VSk7VdFwQ3mi6szGo1Dh66SfwUMrHxexIRFzU+k6VR7yjmhC9piteS0NyNhNVE
	 W8N1IG2qlS4ZV8GXj8nNTGjhQ1NoYH3h+MxhLIVrkgey/kDyYmtAbeILYT+oqRLm19Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sOAikpon6R+cP51OjeepXtAe46d60NEkf0Bfyd6BmWU=;
	b=YLHdrANxHwxDeEex2bgZ7caM5vlKvaQfSDZ7Ctns6uXiitl4nS1moj9Oy1fwRZ0+UosM
	 D+/jaLZYBsXiMjGQ31WzTB1+FOdXtAiVt+osU48nsG6txQ5kIawIMBWBgcG4iQ35pLapU
	 ZD6EtuyGh9EgXgGJ4OuXKRo5I1pXuRm0CbBG8+9ww5LuGMYc238CfWlA2GTCf2NgOgk+4
	 OVZYkDCzoWh4pHDR7Gpwg/z3XreXstwdhyv4WTwhES/4qvmrhh/nA26k4Wo6SMLHaN7mF
	 Xhe1q9aXv1otOCubWLjpTfu0m49Rz/LOEZAVBaSC9+p7Z41rp4b5bO/bLHKQb0Ojk/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eAb82goi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xat3BH5n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D201606A32C
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D201606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eAb82goi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xat3BH5n
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBOYH3451129
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=sOAikpon6R+cP51OjeepXtAe46d60NEkf0B
	fyd6BmWU=; b=eAb82goiOZqQmcIi9ATZ/VMkgjua2DAOMVeVMLlEJbCcrmN6I4O
	9VI3ncsEmyuxRKhyw42SEzEa+IGz+0yfUECAUaom2WS0i+ORmzVEOXcj+B10i68S
	BSNmFxK88cE5SiT2fhZ8BRfsPh/SrguMHbf68S4sIyTSsecFMMtwika2R70xa5A4
	P4zhLzOavCWWmYxLGguI0FltoDJjGPyHXoFZjMD04Gn7gVmJW4CVvmzcta1QcDAX
	iUUcYDOd6hU3kqT8b7/6FGa+Ynbffah8gAUGjuoKqknkytIdIcGbdybUpXLLHP/b
	P9/if82tUKmo2qKtyBnrcTt+iW8jvaXr7tQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfh3p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:35 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso197938b3a.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267814; x=1797872614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sOAikpon6R+cP51OjeepXtAe46d60NEkf0Bfyd6BmWU=;
        b=Xat3BH5n2ozLTx8+KEd/v/1lcSiiDnkeXadUkcm7CsuEVsL9R8J/Sdjxw26HUEgOWu
         97Fl2y7hJTR6RqVjEZ1oFeOTw3lEUpSYqzrn6hRLGtrpI1dkSyGup3ttKo2tufpLaF+E
         tg9LHbgIotikrvfes3w/M5c7f7cvloZEKz3nK/zsTLD2paVIaRk0ejAeFtHnPTVx5wge
         bH0zmDzphtBihYXK8EbNPJy9IL0poMe4AK2PRezelW1eYcLBsMwl/0VwSrMaEdSQUZEz
         uj2GSWFz1SePNaGCOhow/8n1RghwvauwyiVMgriYhhHp9zF81X5FvDbBP/GjpKZlicfl
         g9bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267814; x=1797872614;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOAikpon6R+cP51OjeepXtAe46d60NEkf0Bfyd6BmWU=;
        b=lhMweRFTB0+g33fzPQ1jgpta+Sg+7sBP8MPD3DaFLh4VVK+NvsNeoQQAb9EQdcKYFK
         rJcpIveFST5xj42K3bpuPvnXz3NuvEm8kjzQcHuevs/83HBev5Vq0oEq+yiYXarRzQN/
         lMr9Yz1QZ0RyOyNOhIjbfInYKOVGS+zlIDKzrRE3WiTsrO+ZZZdvZttBiLGZd5CmKjoC
         TUvk3dMpCf7H9P/nLlRlzHkHXVHGM+wY6AWumhTi/ARJnPTVXWauRWOP5JQHUGH7nH0T
         3/hORUFrc3MPdCahsALobEaCIB5IK2Ka+KVH004/Yw8xSkfrFb2d2U3TaAq2gRXd9ojx
         p1Yg==
X-Gm-Message-State: AB4q+uFjJgYuhkIAybQglUvyq6ynAj1sW+uxj7wpDrZmIaUX/I5Y+Cn4
	NoQypaTjhQuJUoOzJ19v62FeaaevZsRoZJgRhaki8JxRlglj3jG033gt80LX/Hp5swqEEJzzycm
	V4ybNTUmT3r3S+/iGz9NV1dC775msBbaYMueB6v8pRT6UO4jwNzBih0trRjklP7wk4QrS9A==
X-Gm-Gg: AZFdTZd5HU5vhs+umft+SHyF9bz8SdcXzNY5Adz2rzRZg7xf4sa8CyRgDe2pUCzveia
	OUAuWJc4k4vX7RFsDbqHerVry8TizTQWtmmRQh2ug9Pa/cATOJA2q9Chs1Gl4HMQcrzSw5O/8h3
	cJb9lDa8Y6M1hE9Rmow+eT2MTV7mdvuFDOhwnPeWrFL38mkhw/OIiurPdn75qe0wib2/R72fR3g
	UUrhnRmJmn+XHXX58n3AdQoiuf/ZPt+IQSKILu0lSizap6T31BDSYkTNEUGG6XkWK96crtygymh
	jadgGqrqgE6RDuesiD7+dsow7xg5um1lKoZbGRHnue5bOz9BMZ5gxlyopZObzYCdH+1Sf70KwkW
	wbzs5xU4J7EewqXoDox252FdafyKvZje8u1eUbaQag+jY9eMVvFMoZyNz1LTUotNRsnM28U0KzD
	Al90qraZHiF1YDNznMzNRhucSEpMpHQds=
X-Received: by 2002:a17:90b:4483:b0:3b8:a697:fc69 with SMTP id 98e67ed59e1d1-3b92b422ca3mr388892a91.42.1797267814057;
        Mon, 14 Dec 2026 09:03:34 -0800 (PST)
X-Received: by 2002:a17:90b:4483:b0:3b8:a697:fc69 with SMTP id 98e67ed59e1d1-3b92b422ca3mr388867a91.42.1797267813507;
        Mon, 14 Dec 2026 09:03:33 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:33 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 0/4] wifi: ath12k: fix DP and MLO initialization error paths
Date: Mon, 14 Dec 2026 22:33:04 +0530
Message-ID: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: HdKeCLGtpydpKrr7S8QSySxseWgVYrYm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX4zJy2FL3AUML
 Vsc45d/2y8VT6n+0AqqcK9aYZx4pHDH6E+GEUzbWcJvAfp/Gjx+AAVzc0r9LKW9fqXt6NRP0ngf
 oFiPvP7zyXZSORFKodxQMivHgo3Zo62gzKV+3LPn9DiYKM5kDQWDKkLnFl3AZHgBgfMKw4Rgm2g
 x0SdocmEXNTLFJDZjlxaV5YVH/OligB/KG84vUuTFbKLaPcpAKYPMX5ggaTc3tpHr0qrQ/QHF7F
 SCKJKdaUkDgMqVpVqULk1cvb+FV9ap6RcUqQON8UREGjNP1ANihqD/RRnAPVLlsUTo3x75vpvU0
 sfpmpWg+q35RqsgyZXtlWC4+uQmYRLr5tTBZe6ag5SD+mC4+5Gv/6tonHG64Fjc3rI6EBM9XdxW
 GnVT7Np4q3jGeAVQBI/zE7YwQXVELKW4qt9M1A72cvEzdkH2vcJ10c/bwe7sVzUX4gOzCVs8IaL
 SQRuJ2lskh7iXQXSrZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX6wPRIWpMZcfH
 qYd5Sqhp50ngH1z+w6EmNUUOrLtcLY/4zZFKMeRIKYIRUBY+hHEF5cLsQ++Gt+G1hgMf1odEy5w
 B8K45Kzzc74LGEv/8oWhnrPZ/LrdT+8=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b202167 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=YBTDjeoFzLEeGGdlQGkA:9
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: HdKeCLGtpydpKrr7S8QSySxseWgVYrYm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067

Simplify the WBM link descriptor helpers, then fix DP and MLO
initialization error paths before the DP and HAL architecture
refactoring.

Reject initial RX buffer setup when replenishment posts no buffers,
while allowing a partially populated ring. This prevents initialization
from reporting success with an empty RX buffer ring after allocation
or DMA mapping failure.

Release the previously allocated WBM idle ring when link-descriptor
setup fails. Keep idle-ring cleanup separate from descriptor cleanup,
and call both helpers during normal teardown and later setup failures.

If MAC MLO setup fails after earlier radios have been configured,
unwind successful radios in the current instance before entering the
shared error path. That path tears down earlier hardware instances
while preserving the original setup error.

P Praneesh (4):
  wifi: ath12k: fail RX setup when no buffers are replenished
  wifi: ath12k: simplify WBM link descriptor helpers
  wifi: ath12k: separate WBM idle ring cleanup from link descriptors
  wifi: ath12k: fix MLO setup failure unwind

 drivers/net/wireless/ath/ath12k/dp.c    | 36 +++++++++++++------------
 drivers/net/wireless/ath/ath12k/dp.h    |  6 ++---
 drivers/net/wireless/ath/ath12k/dp_rx.c |  6 ++++-
 drivers/net/wireless/ath/ath12k/mac.c   | 13 ++++-----
 4 files changed, 33 insertions(+), 28 deletions(-)


base-commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf
-- 
2.43.0

