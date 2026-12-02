Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191778;
	b=o1OJB40sR+rCUS5mEu8/UqPv6WMWgkMPVWwoS5nFlupRMyc+R4PR+AdzY6K/g74/jamu
	 LZi4bGrZYP1SzjtiIMs+1m3xd20fg3Z7q/0StiG9bQvGMOKQGTOzjdNwUNVg7+03NPmI3
	 2hxRa/3dDFoIQ+mauiWc5/WmabsFFcJRCv6YU34SlDHIfS0/6KMorI85hM+9iK8BCtMzI
	 bG2XYXP72jgTto+7pIW2Jni9rBEaydeT4gXS0++u72FOjeoEDw3cJihoREi8w87rPAecc
	 ROfmruvU/um/rxiaxAoOyoO2Be/ofskOs1SufIlecgIwvDhYgbEwMlLyjsKlapwbNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=;
	b=mu0rvEAjhsc0BSxYCBPNs9RlflMLEE0cZaeqyqnx9uSMaVzfmqPL9jhJQLJxn95DnLDU
	 i2VP3nXi3DXvDDK2ySasj8pVrd5Zb++yb+G0/ztSG3OIEE1KV1rmwNrXBr0fVOzQR/4En
	 bTe6xEojDx1ClVabbUgFRn2k9LQVxxqo6aNdaf4KMG1dceQ3eiHRwgD+ZNo7W14tGGWpi
	 KwHJb7qETkHtOAO7kQpkoewIxADXqisMXK6iL3BBxd4AFPwVdOPHmXGFDRxaS1O7EeVpK
	 Vj7z0y7tt2ePf7TAzb8t7+gcv/GrB1b4P2tbcbiGrhw/WmpAJoKCcjOsUGFOEZvKr7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QipIK+Fd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkq+T75a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E4960A2627
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E4960A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QipIK+Fd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkq+T75a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22tx5e2665453
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=; b=QipIK+Fd8ke03WRj
	A3ejCkhXazh4MPnPxvLYqNyVcj94vRUPKzr9CsjZ0xb2H9um/SE8tY8rUxLvvPB7
	WWL6KSPvmf+ccCXREtsJMb1Y6x+JLhlAduwrk28pFOXJ0j5SiQpDRBd0pNLkVF0+
	L+Uj3TGwiUy5YmuhR3Zq8vas/1E6inS/nQx6Cf7RVa7UvEP4VVCT6M+mrMq0mS9W
	mpTQTXSkJaeMUT2X5HknF6dN+xb1xGfUZeu3YPJa9ooBrEHzs8tRJFsZUQzJzExl
	exiBPso6EKMIk/+80XCpZe4pnX4sDFPPinNqmDm6rxzyAjrHLcpFcpX4CWAHoupC
	OJUfew==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m921wa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:36 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869accaac2so8289141eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191776; x=1796796576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=;
        b=kkq+T75arL/kDijc8CPcw+8N1NAfhmmsQ4RPfycWm5o1E26IMCsiUnHpl6mp31ch7x
         HNTNIIWLBz3ynoCEeaJmsBEitpqZMMUP0jYSerIfZl7HyInDRey5pdp1CyFlPkUkPo+J
         ShUPLjNxeMU/wMgICnzCyX+zyI3ZTFB91vzmF9RTikq37DXx1nxT+4ASn1gEbXD+XEmx
         IwvSfR+J1BNVOoNVP7FFaD1hkj60J+qEGdN3NUmZyvbV3LwauGTEauHhOEfpOgYrvh/7
         jIDIdaAFgwpcb4XTYqVqT0MnACpiiJremQWesnCpx20hApVnolYnAPMA8aaYNIEuhWkq
         OMNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191776; x=1796796576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=;
        b=ix39Z8DrjCPwxbcRdCgrVST1DS9NzJ4apeyf7+cksQP2kL7JF/SHZN1qWO8H2yhM5h
         eniqbA88e2pAu1vQ3cuAU/t/aIPxfgU+dPQD98JmpXM/leojpz4uhs7ttrHCox52mDOn
         qvS3issWwTXi/H2R+cZzUR7vIY5P+lQKV8kdAkqnlbG71//1F0jg4fY56HrgLUPTcdZV
         UxDOKSGIY64sYw+4IcwEj3ffodFK6fYuXe7uYlz9kFWxcloKPY7ECEP8AS9EAb8AUdRz
         rclxyDxvEovS3tnHLJai/czqhSlenQbFGvnHFYIFtUvJ/9ARN7GN0bdI7I0wz8t8kEwC
         AMHA==
X-Forwarded-Encrypted: i=1; AL+hErHKN1wBNzFe6PrMK2+keCowbAZiWK5t/0QfN7rxMRNUl+CvNdRCpDG7QxpPrycloxsxp0ZsrMOMsI8B87fdSA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/ah5b3z+vHIJ5yvAkz4IUrqDin+Q9amsV8Rwk8V2U3aCdOkJJ
	buzXSO8gbEbryt2hb0J6jDju002QPtH2b4sRfwl455q/RAjXHL1s1MBPhH0TSSQGkVdNbRULsnb
	8/OWZo/XTPgLx79Y/w8SWBF0W46Vb3ssgtHQpgP1DVT6jjB4sgbwvhkp/kva9B6JgxXQqedhFlt
	rPInk5
X-Gm-Gg: AZFdTZfJLn9K8SIUpTKiQB5MNTOv6ZQi0ZaVEA1kYAnbsadbuIY2mF4l6mdYZAQBfxS
	REvQMf2G5RCqeuqmm6KBmUJSPztSwigVCNkXYwrM6IlMfs01kCYr4nfS7p8CxbhePG+cYB0lyPP
	NGXbHVZNloJdb4VNte1N/aZNa0STThmsPlYncGpSfEyOI1crnNOaexPVAaril1NYdy83le8TkL2
	NQ9Wo/iZg+JtjRMn4QoXqpVeh73rjvLmoUpXfph7SPqvXcFq31diXHH98K1vs76Y4ZE1OHmYa1E
	2IpvV1s1Us3BDcTeFS6FIa/pxzaK0p3CtcEdy7Mv3VxR/W9o7su+vBotIojy2MJWyRDdFwGNLcH
	IE+IX7T9hs+HU+/ujZl2c2wJrRzhF3X5IR3Fo6nxeBy7FShD3maqD0q4KgX9B0AZBaShS4+ks4Z
	MH1xYYoTKDSvUBMP7g66kwhtc4
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40727197eec.7.1796191775673;
        Tue, 01 Dec 2026 22:09:35 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40727176eec.7.1796191775118;
        Tue, 01 Dec 2026 22:09:35 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:19 -0800
Subject: [PATCH ath-next v5 10/12] wifi: ath10k: reject scan requests while
 the device is not running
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
Message-Id: <20261201-recovery-v4-v5-10-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1791;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=PersES4uSNF624lc+VRlFFjQk3wfpKh+M0H6aGUwvrA=;
 b=lpRMjCjZU555XBRzQzTtcTS10atglM4a7XG5O7Q4P/GsW69cb9PJZ4hWJwk7sCVepvblTwgTr
 hcEG+PLgTnpCyahedUdjWq7BVfAhsjCrbqEgIFAlE2oEKLYEDmWCF2l
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX8S47hS7BeoJn
 Vb4SRiNeYLxPOULx/U+DiVKUYshU0COsLA3QQp7oiR9YuNfq4NS/oxV6M4nviB1wRMIMpaFmDj2
 GiIAIIOtQYOSgleU8weqUQ4z7MpEG7+SOQhRHmqAEn744I0h14WFTgBdh6U60MkO0iKFs3rjpEz
 7zBl7XUJ8vVDe082rVHrwATXkRDzf9MaQTEssAOLdbIxUuYe+jUjlr1h8tXX+GkTQDIdR+zp8I1
 5rB9ux1d3/WQ8UXU02yEp7w01Eiiiuu+IhdN4kc1KfcdetqRSoT/ALoI7oyWI97FmKah4Z5DzWN
 /KkMbyUW7fH7mofdfnHYt6V1aW11HW/iYa/YkXdlAoe2svHUroXGR620irBCK61Lwiy1VL5QNUH
 Ufc8XrbzJONZ3NxWkl6TJYXDkP1EP1cNKYZc3Q3XNoCXWdqv8eUFCv4dXnLDPusO3z9jBijlSk1
 rZMVTRhDN0jUK3kY2yw==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fb620 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bVNB9YUvG8vYEfrUsegA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6AJD4vHVPhwl
 /TOtG4nTqXK/n2UJoDGZrFAaHaYesqKi1KU2anFR6YPFoDOlhEi3YNn7pvppvTcXpXwodufy/bi
 70ujmOt+sJyeYEzsRiZASgjfanuqRsE=
X-Proofpoint-ORIG-GUID: peAwm-6Kn_sS5Na5HzbBZBDk4HvsE0Bk
X-Proofpoint-GUID: peAwm-6Kn_sS5Na5HzbBZBDk4HvsE0Bk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020024

ath10k_core_restart() releases ar->conf_mutex after halting the
device, and ath10k_start() later takes it again while powering the
device back up. ath10k_hw_scan() does not check ar->state, so a scan
request may enter between these operations and be sent while the
device is powered down.

On SDIO, ath10k_wmi_cmd_send_nowait() queues the command on
ar_sdio->wr_async_work and returns success. The queued mailbox write
may then run while ath10k_start() is initializing the chip in BMI
mode, resulting in errors such as:

  failed to stop wmi scan: -108
  failed to start hw scan: -110
  failed to read from address 0x868: -110
  bmi communication timeout
  could not write board data (-110)

The BMI initialization then fails and the driver may enter the
WEDGED state.

Reject scan requests with -EBUSY unless the device is in
ATH10K_STATE_ON or ATH10K_STATE_RESTARTED, matching the state check
already used by __ath10k_set_antenna().

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/mac.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index b79f12103d3a..74fc667d5252 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -6414,6 +6414,12 @@ static int ath10k_hw_scan(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (ar->state != ATH10K_STATE_ON &&
+	    ar->state != ATH10K_STATE_RESTARTED) {
+		ret = -EBUSY;
+		goto exit;
+	}
+
 	if (ath10k_mac_tdls_vif_stations_count(hw, vif) > 0) {
 		ret = -EBUSY;
 		goto exit;

-- 
2.34.1

