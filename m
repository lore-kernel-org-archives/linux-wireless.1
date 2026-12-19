Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646602;
	b=Zc408WAxOjp6TIGRCdYmCoFwi6Rf/AvyNkPL35C5ZDVBqjH8uklgZPZvB3qjmjcwirP8
	 SnoPF1xo/9cRTG7y1CG5af370/EKUFu9ZmQVL078FdbzRGeQ9A71y0YlBtDzTYbsD9GAM
	 MQlNJwGNcNnl0V1GGrw9pVhN4W71cWdGcOhNcVVbwNzQRMZUdEI7o/4HkQURdYfDvuK1+
	 aB92c99ymY7S55idemeo0VK3KiQdU+Sr5CW2bJzBDhyqsfaQK7Mh7M5PWONMvECz5s790
	 KQcZCPLTKqf105wZw7A22bywFSMqP+9c31SXQkOvB/ZfKe3j69v+kojEdbFOExJptNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
	b=J9EgKjvGi/xsI6pNs8GXGlOYCzsWEtzLPgxTSo58U9TtFYBNXstkJyc7L3SxaUpETCY8
	 cUnGhBieM5V6HP3etwmOOOFlPU749PyWsyqDF+Da/rbkIC6T/X7qXsL3mA7jzUtK+/L6q
	 rSDzeUsBWCk2MgXdo2JiwCydz7cNGiFCNJOU9lLhU7LQlY2Fi2lVeb7QZksuG/e7hKySm
	 7k5+hdf01JUpVtFXJjyTbtDXPqGzD/l3W1y9bTCvcLfGH6hVX4gRV2nf5gmB199cvqa+I
	 bLTqB7a5Pd3H8/buDDMfZ7iBRfvaN4HCswWz9PkV99Hd545C94ows5W2Wy9EBIj2xAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG4SXjlL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23264606A32E
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23264606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG4SXjlL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQmoV862791
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=L3O3fRBia46uTPDm
	OVkuGCJW2xC+nJxCk/swsTacERw2m4vCrIm8Jf/pK/xyC2AJ2Qr+fUzTIiuRtrin
	ht8w0zQyU5kr7Ijn+DX8Xh+zugopCJhjx0rBc/dYkNtXwpqaeVupJ9gOKBK7Xuq/
	C7zpjArf+ZEEO8w32dpoClmKcRwlclTpmJmsg7qNu+WD0s6D82HOmYkRCDo7hnm7
	w6i4ZoUtJXS/6FF1TABq79nXktN6SfpKlleQgMMBALLtgwS9w1mnb9LJVxyRsT3t
	3HP9OQzCjfoXanr4D23ollbKf/UdQqa4axFv4rY5B2JX7Ta+LFIgtGyBeGTSFdGg
	KWUUXg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc6wq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:16:41 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso26770935ad.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 18:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646600; x=1798251400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=jG4SXjlLGTV8U9c2Kqxr4bzmPNaXDL2s6U08+QEswt0UiQgPMS79EPQ+YX+SDsBIoF
         jc16SfJy7BqnpI7rq0dXbRiny0KtM5pXqtHFOv++1CwYSddVZtMTNbik/+E9Yum+6Xnn
         vEjpiIE9sZa8ow6GhqmuLEr9bNlaLgplts2CAEYq8lfiQgEK/Kc8mF4iShdepI6+BmKu
         Q5zK1ncCgORLU+OvZF/AqPQOV5svqJof/wJa2CqLWHiGcwHY6b8Jbo1cc2t+euzJOuP7
         kba5jDyKa0Q6SPsN/PFJ4L+1wLU04GEIjVZ8pNeYZwZmqbLe3Hw2j8c9fVlaXbMy72Mj
         rPFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646600; x=1798251400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=UMt5FaEtzEFmcXJwWskjwUZHeL9ePffLhgdYri1llEvps89LBGrDBAPGMQEWnlXrrG
         LMIw4ifzrguqgDELsaLuSjm187bGG0qPtzm5tI98VsFn+axw68f5P273FKbbmrxm7CMn
         flUKGLOeWWp8+sPF8OTntpc1l+oNli0+u4h2OGka3MEWz33wp5z2zZQ2ok7eiIo/4Uw8
         +mi5wWcRu60s7dZHSjy4a1/T4LxOdo+R+toXfNpkZO+cBJYglUnxCYkADUU1IkqZFcPD
         Xmroxt7UtFOjIj4DyYMI6JRciR2qM8tQFFJomfawbW/YrDZxiplWLu31dctcyhLWF2+b
         WpDA==
X-Forwarded-Encrypted: i=1; AL+hErEm/oyzKuTpPuF3gLz1lUN66mcLXsJfIe3VW3t4ajavT/3A3Gtelz4MHD7NApeKpkp9RqRBIaVwHUXCVw4DJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFE78uF5/VGQKMCDbVUjSQXPWu9poTXIKMS2qKxm9trE3qNa90h
	71jieU4NGAzyCxgO6d6PUh9npcvOgGtL80jvZkOnvGG9GKi4j0c6SMOdbJpC0yyBep+Beew/Ept
	g+9kt4poTTehZD2HDEMgpVNJaaOb/m22pnAvEo8e6PBtAYc9JlRSzVJqeqN+u81eQQxRlF65n88
	6qAg==
X-Gm-Gg: AZFdTZfHGQGmVNNSX0hX0VuPs/RpMsO6NhndvFzQyHm/6tENMBSAkiUtvolNK0E6hFN
	8s3+Ynd/nd/XbKcvkhV8O4lTPR2/1zm0yaEeKaS/KaVQGyuQ58aU4xfJjxeeWgoH+Q8RtL/N4zS
	HaixX4EVuATY7U2qURz6dDvPvsjC7iYakereFOPjaK6UIHsZIKoVVcth2UTnsg8Hp3W/VWa1neF
	S6kP0FUaywgEr6nfMQP5rwJeMoxP6nkok9tStS17PYQmOnMEP7WVGbYRWl7Hfxknc9vS8+abA1A
	u7r10H83fNUxLglCpCGeW9/jo+74k8GUBA92J5n7AAUNIyveS2AqDV5b5E/V5asbHHFi2XW77Em
	TMhxoJ0VlRGH2GX7XxLgHSrgQrKbIssUwxjg4z43l/Fub8WnUuASBOVEevp1a/5pK1GhiZ2BjX7
	enobyt+FhvNblx6G5WLjQ=
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1685185ad.27.1797646600354;
        Fri, 18 Dec 2026 18:16:40 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1684855ad.27.1797646599848;
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:59 +0530
Subject: [PATCH v7 3/8] PCI: Export pci_set_target_speed()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-bwscale-v7-3-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=855;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=RNGh4QKQMRokvWRWN14LUTJO1uMA5RhMSgp1CUm30h8=;
 b=stBIS5zhWJvZue1U6YyJTZa4yarR6bzad8+xwYGFYWIMEgq9hTD7TCxdnplfksrTMNrK5JdCt
 D8VMkhWkSRaDTZPnEPZWy3z7ydkbe7c16x4MCS89TTI6SuDbLLu4436
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: _1oAxH2F3HqAIZmp5TYBD3j52ZxAIzme
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX+kt9KS1Qkp2Y
 mW9stz4pM+M9mzV4qpn5WH7SYqg6Dar95HtoRQf5fP0pIHNXwrEl6+vZEIXkUHdIt9SbaoF+ADL
 u6Sw6d6VWXxcZuG6VYCYR3N+QBwddT8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXyzHboRYCae+h
 rieResHnyXPDe1cikTDLTTW+Hl1VoDmmbaNjHJL9a+9huhXGAPwCnqJ6guk6hHjtai8rNZ4HOwS
 0Yc1cGK+aoCu9B+DG+TyZCndAO3ecTZue8XSTG/w24KOvZcTJfTQBxFRPHXYpKGFp71ZY5jccBu
 0Bu8i0WkgKO4rvg10tBUcOjQYz8Wj+6RomZ8NKITWZWlQJOPxbT07aK6htidv9sDlCndXhDhjbz
 NlZEXnZRUF3R/UdNme1D71ILtei/WJr8U1lyyemaeiFCF4qi4WE4Hby0NNPq5zPYhtTxlWVS/Uy
 eJtyNWFSCSlqq9WnnjUI3Frg6r1TLFTYYeiLsJ1jO9PToHi8X1hyQJ+A2UEXw9QWit3znYZ5EGD
 L36UP1KNrGDNdhxRa+e2S9Rojl8c67WxKLb7LOz/DU4OEzrScWeP2OpzvU41L0Y3YA31+yAlzwU
 bDPp5l9Xq9cnb9f/paA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25e909 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=dU_qYTB3Ykt35GqUzKMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: _1oAxH2F3HqAIZmp5TYBD3j52ZxAIzme
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190008

Export pci_set_target_speed() so that other kernel drivers can use it
to change the PCIe data rate.

Acked-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pcie/bwctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index c1e749df5bbe..0512ec62dd5b 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -219,6 +219,7 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	return ret;
 }
+EXPORT_SYMBOL_GPL(pcie_set_target_speed);
 
 static void pcie_bwnotif_enable(struct pcie_device *srv)
 {

-- 
2.34.1

