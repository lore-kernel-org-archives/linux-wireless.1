Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646634;
	b=hGPqLtnuulRyqOexPiC6G7pMR4X/6P/M4WQrVHUO/28AkH6ILzoxLFGCteXxeqByuq9d
	 FLmP2Tvyn1eEHBViXQcZuLtUdpeN3Xt/QXBTTn5zeeVYX8Vijf8uUJ3edcrKoKbO8Fqbz
	 TAnDwYTQrvz6BUPYJZb4aUb4PJ0Covic4AFws4lZWCfuJBtRVMPt6CjiBXKc/0CBBcnYw
	 lHr5fQ9E3vgcby/NajY4BMgcuwgBYNkygHJj435UnTgB9vaGEdb2aSiymjVBqDkAf5TcB
	 tk9+hq+EGY/L6gfyytfenqgIB4gKIUhxMMkZS2KBh517twPnvD13BkZa3JegeA+gazA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
	b=E6d3YAlT26jm+e1WEqIQAT+GhFViGJ/fS7phpJV6DDQ8TbRImaVr4umvx+82of7+Ov9V
	 yV2ufBx8O9Ikj/IxpWHFoGPFz+B2PHnOlGg9cz8pXCjPJsWpK5S0h62vwyMTujOFOmzUZ
	 ESDQ/qdzkS7vUnBJui+q7zQlwHOH7Lwpubh/LUtT7NsDaA3jSpLyfrxEB2dNZbTc5e/0U
	 fJHPgCVrjohVLD7SPbB67GjlBgE4aShYDF9sHTHLrvShrfHKzzD1XIv/DjN7LenbB3hOZ
	 xl48kVPLEw+hehk5SZWi7L+Q7fsh3cj2USatKLlKx0iOno/V9N7mpWZ/uoT/foYqCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zi+CNPd+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B42606A32E
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B42606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zi+CNPd+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQvVT1129493
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=Bqu1+D5KJTAw5cnd
	HI6wp8JAL1CXjNROX0l8IHSTSApwTyKooCzh3PJGXpaaqYkpLxFWNo35Nwmj27uT
	oIhp/AAwY8hm80f4k6qDPl962KPz4MMKs4n32zGVTGaP3yk5Ga7yE/HL/aDMwR8C
	dhbOVFckbe4njyX+q7AmEBKBnBM1qOO/m63w+eELwKkE4zYXq7EzBV/yP1JyGDs/
	Ydi6DB+jgAgWenQFk9GEQEme/40LsW0MWkgtlbAX6R/qgtANocSoIzqipMii3Xb/
	cM9a3IrcpB/IwDu89bGozrqZG62IaJdpqwo4ZX+J39++KX45QksJzPdtF0Q7n4pV
	ivJaZg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0tvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so1467947b3a.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 18:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646633; x=1798251433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=Zi+CNPd+F1TpbbdxrOk1YjfLbcaovYoKzqbxCKBfo5xl11QGu9wagwMBzOFoOUGm4m
         hsHyCeBHiRwuZR7vyAODS2qpTjlSj6nnbB48aDIG1PIYpcTu1qKxv2b+WouUTPBM7vfi
         yD6OBswloHZYJr/lK1yg8WHfotITnC26SlF43xf7re4XUbjXVjAxEdlhk5mtiSjXg6P0
         y46wJGlqVL0rh6gPwPHLb8tJRNPtDF6F61VRbaz+BpHWWFONOR9gQqXEugkEmwjAh1cZ
         +HyI9zjgXrsvImxqthFoF5T9uYrk4TqupBXQPETVz7qvTMW0ljyDZOJe2votQDTdUF1d
         Tixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646633; x=1798251433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=H9F/R76SGr0oFrMZaJte1poZOdiJ3fJvSMTPkmeFoIPBiGoSEciBYjYA//rdHrx3F/
         nLFasVHlaE31oJkL7tHHVpdntGXcWeApYY/v6kXcSvTvWXqLk9UMkvwvF4WcDHUfAA3H
         xDac8/tHrBQhMx7oxQAmKzRTDZm6qwEfcgJvk2SoZ0lO2S4YSJf74OZmIsuM3mq8mlGr
         mUFGQbDnHWqyp5n3e52T/h/YEwn4fx5MFoIgu6n6a/EAKP8pISHMYh5CV5QRq+Wdx8Dp
         0TfKlgN/efiSPwfx/642DBwLjmLm90/SuWxyEQafzwECHFS/IpWNAfsjdaP8adHAoV8s
         pozg==
X-Forwarded-Encrypted: i=1; AL+hErGWA/lbXJ2W4bYJQcxniQOQmHgQFzTHjAW1OdOy54vfaV4XSgJ8ROT4B8KCvpbRC0u+/+e5xd3yj7SVf4dKaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF81K6tavdeQEZWewBbmld7JHjPUrDmcjaxAT0x/IzHieTDNmWr
	7gkfCUs3SZmBb4aV2d78Oc7qsBJGtsMqfqFkjNdtyD1OZDzW79L088XF7Op5kxmKd8yDlRgEOyF
	UDDyKv49xAMkOHb/RZZha9lCzcQh/Vo6mwnU1ME/KLfpmgFQwek8o2q1irms7jMfzHwFJWZ0s36
	LY5Q==
X-Gm-Gg: AZFdTZffU4KGRIgL4hDwTnXk+zt/mRbxvq3rqVZ9QOFb2dp3G3Hr+SD85mrUonJoMsX
	TlG5VXeEb5oUg2/oLtSBl/3K3ufDw8IZw7dTWYmY15yyy4uY+m8eZdeBwcUWJ15kkFUu9tEyLen
	UG4H8AKsDB6QmNSV79ShKf0fhLwytlmPbBDtLAmfNfIUQgt/VGy/p+o6P0ziGxv4cBsTjCoff6d
	8Z4braca+OljGgzcuACUitz6cbMn6WzGmCns1d+wW1XR0+L/qKop0ZJDM5nv9VpK3wSJb3d4c2T
	8amJKGfvAzVfdRj90u9blISh8JV8YBf9UP9+2pCOf1OC5OaTqhZnZhAxqIAAnjL/qYUtHsgWeWA
	2WkvIieg629m9+8pjRNwY6/ENOX70Db5DROFI5ij342G5KK7sIDg9qJ+keqReYQ2XWbM5zeWkYl
	tQKIQXcKHjhB8UytrBv8s=
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2677285ad.41.1797646632616;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2676975ad.41.1797646632151;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:04 +0530
Subject: [PATCH v7 8/8] PCI: qcom: Enable ASPM disabling during link
 retraining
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
Message-Id: <20261219-bwscale-v7-8-060f9fa00d66@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1054;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=i67JJonpgwfnxwDe7I+MDq9tUPpBUXXs5wrlDi9wsFQ=;
 b=YKAim5Zxr8AbRjqm5P54zO9n4+KcugyhTVS7FyNkinMqNzBDoaiGGAGLCwVNZfW4XMZ6yMLJ0
 475RZ+LzOwdCiq6qBc1eyglcZqZbIzGUDZLByFeg+5mUputFzoogS6c
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25e929 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=HRYS-n0XVFqaSR6kwB0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: K-Jo5EubvO-m8HcFPPcCWKzk1QSyL60S
X-Proofpoint-ORIG-GUID: K-Jo5EubvO-m8HcFPPcCWKzk1QSyL60S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX6A92Rd9f0gMs
 FKvv0hgLfa2NPFzsOj/deyjVCAJrgf1Sx9XJXLQFYs+waZpJ7mTRTrVda2um6R9CJKiatm4Uuk+
 w9rgiQa0b9H5yDmA+e4snQyG4y/IpUSUbhkrP3ymwCLyaiwHdHxG6fYMgulEYt1wlFaMyQtex5v
 qtkIT3ftORSC3rl3uhEa4o0r8nH/CuijQlZPB+AiOFRTEZZ2prQfNGwu11kFiDHhOtn8r9SW4hG
 hrUFy8R//RchsRcMXFANEp2ZOiFUYMWi2fNptFdXYI+lL6234g9IaZ6Qxh8TIrIQxy9UsbI0WOQ
 2V0r6pf1mdx9UC41IgSKWi/s34KWuQJRxflD5vwJpstZUynMc7g30XipFv8zVCwHmsIKDF1Fnky
 5kEdwMAQq7sgqKFnoK2x/w8CRe0u2XlMY7+nNZD+IuJ5zeDSayDWWuJRfEOleEmNLDm1Qo6fhLw
 0W603KAo3b0B1jm+wdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX9afBy+i2en/d
 KK/PWKV0oN4CTbSlC7LPSzaIWhNq7VkZtVLXsVyGwG8qKFUSBU7Rs1y9ABGzuLdRKsFfUUKDqFw
 TlyY7GeLSb+dF9OAwDVpvuqH9awZMtE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Some Qualcomm PCIe controllers have an erratum that requires ASPM to be
disabled while the link is being retrained, otherwise the link state
transitions during bandwidth scaling can fail. Future targets fix this in
hardware and will not set the flag.

Set the disable_aspm_for_retrain flag in qcom_pcie_host_init() so that
the PCI core disables ASPM around link retraining.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 3b30e483874d..43b91c9e0adb 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1522,6 +1522,8 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 
 	qcom_pcie_perst_deassert(pcie);
 
+	pp->bridge->disable_aspm_for_retrain = true;
+
 	if (pcie->cfg->ops->config_sid) {
 		ret = pcie->cfg->ops->config_sid(pcie);
 		if (ret)

-- 
2.34.1

