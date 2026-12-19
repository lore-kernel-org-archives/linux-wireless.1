Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646589;
	b=INIfdMjdk8wsVWvuaYVb2+XQMy8u3DBrGRDLJZUhE15EYDZga5ZFyP8leMP9ch/M8e8H
	 Z1Dspj3V3omBEhYEQJYv9OTwKHbLh2jY+4bx/9qbHNN4z9yQjUvBnBy6edwLv8L+bpTMW
	 +ZQnZA+6Jl2HF3FxMSzcaXVPhhNm17lQRjU9QQFGWDPpBDRw+qht86wJJbyE1FYIoPOYf
	 IQsO69T2ecErw1x0fOERtgHDoNM5jLJn9bPRLhQWmLYY6mfMNjBLA0VflIdEUfDrXhkmb
	 2N+Q9MrIdgemiHni0y8a+Vpv49OLrFihD/O0ZtzQDvHpyGXKnKTdLF8Ck44WkgXjlzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
	b=x1bBsPDfEb38JwANgu/XhV8PhOhLqMQ4zoMnvR4nInGo9VNRGvYyUXlaLW4gBep0hmoV
	 XzK2o9PgJ7EauU6KHnsGP8juPu3cGYoEbozIf7OnX6MAgM2x8Z4oJ38bDNtD239vBt1Qq
	 7gOwxg8W1mKn9uW1M2RPneBEHKpe0h95Y8+9v4UiT2Z2skXxWuG12cGtZnGapRG32R5Xk
	 bKNwlFuGHfWsdBWUnB0Zkd4hBu5ZQ1WQxwcfl8QEUjwf4HMWlfnCVB9B/kcIV2OJ9mXgt
	 MicyvaSodKKKNOsgAVQlcD2lQihJlZiYOwfMQnnaRXhVoRYrCsOziG1z7rqCEvRx6HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jALOkfdl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE23A606A32D
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE23A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jALOkfdl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRGdL637999
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=; b=oiJmfIQcirN/7/Qv
	PRcf38wQp0EfTEZA2r+Z5AT27aU9Ez46rauBTGJI9eMZ2MkRkfoFRqrtqvIaECD2
	+r5GcFbs1LgKBhaU+Pw1/FPSK4RNwRxwmpKoAuISdwbvkguTm5ANQx0bvfPliPVo
	L7jGdxYq3Qk0lCemOSdUKFEwcZQQB1AWbbQNqrEGx157j2uVK6tHf+YHwzG1hxlE
	hc4wX59v/IyznoeBcvTnntiAxZVUXUkmYxN7FBm+RsIZB5BO9IEyKqGeA5K5XWt3
	nKm1WVanby3PhEcqDMOskPZIFRyHr1kwOBXWnWOUK4TP87p+xaebwsi03LnU7mNK
	+Rkxag==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk9ss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 02:16:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f583ef6a8cso3429145ad.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 18:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646587; x=1798251387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=jALOkfdlPPhQ0e+MUy30yT4GB/9JNYsfBzAp4MUWQr966fSls9Y4jQl1kLYzeWz7SI
         Uy2ygerSqbqDgAtzw4btzqVwW27DpxIsPG4tgxeTJCFFQIm77H6PAuBYT8OHjm/ly+Dq
         s+Cy9gHwP1yGFEHavjxMSBT+hck+eA2KLLbNQ1EjBLV+bvzw2im34GbviTKt4WT+WAZk
         orStl7XKjFFlhuhPA01GrZNS57JfsLviuptZZQoPX901fkc8/StzcoL297QwiZPqKjUI
         C2LpHxmFwj4j9sKne5DlIer9UR+R5E25ukg8rdqQo/FmMOtn+m7+gBH3sBTt/zljQpX7
         J5Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646587; x=1798251387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=2CrhP4TWALSFB+xbjcaw04NXU4ZxO+tJl+c/agWZD975/+pDqDHlJWkwZBWEz0M3rZ
         kTElrGGFy98/PthplvpT8SqBQRnMIicL6ChuOuh/sEWGs6Z05S42FtrR2qY6uTXJiCbU
         tYCcLgnA83dvMd7mQNJoNc7EoRyau34yDpU8fU8j6O5Cp+mnY8zqAyI735Cf3sM3OR1c
         TGOF/XFC9ihJZSgIRcCqyBkfOTlt9dqQqcKbC5u/cicVYOiY20BJ6cB1Xzt2hSlki6eB
         UjU0McoMbidp0g65q1LFIA04anixkeCOLhIyalF5vx4ijIyYQkMw5dQbZDXtRfS1Sw0i
         Ddcw==
X-Forwarded-Encrypted: i=1; AL+hErHZ3CNarBfYe1GwrwHtiqxBjNMFg7YLNkDp2noQrGuxYuAmsX7zqVytsjCMRz7Hpp9veyDa1IIxr7xH5Q+iqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKzmBjH0G1o9+yZctkzEL9hQIHeef4VqO/0KqegEOhMWw48huM
	wVqO7aSHC5xNDC5UrfNBvMZwuGUiuuhLIi80EnUhc0vf00RfT6q8HRHrj63u8yyrbd5ELeTaLQB
	zq1duyYdQs2wSle/aMtxw/zBkZneQsyIgPghChXpKTJZDozVgzwkNGgC3W4qoJamHlf3zpVNERQ
	ZJ+Q==
X-Gm-Gg: AZFdTZcIJdpDwDv5bCTC0zVdhIMvm+OdxvqUH+yscZ6ti1j75JrNvkyuyGHnGNLrqGz
	U5oO3sjC5GNXK+OtTKMNUgQduhs8j9/ZKyflsm0anXNENxSEjFRPJ9MxHimkyZg/GlVHIOOMbQC
	hR0YwPrdYsDRVsQDy//ulYVZmawrr1oPtD9rC2tzcZ8i6wgEv6ZPU3RFA8dJZXKRoR05D1YxZ9o
	i7pUV4HuMf2n2ZpARXoElccRJLfYHggUHMPegc9JtPPoWq11VytMskTSl+XhkSWTDdG9WOYoXkL
	7PbKrEke+Ylwsfg+Qnsc1VLNN1pcpov8hGcqYnv2MqW8oJNSGSabRN9O7cznZD3nqnNTt/pTar8
	wC5gdcFKzmu9jVoFz5jx7RP0BKT2fF5kMk7DKrN8S3SGIIepW+YHjjW2oas9PKnKixOrXJ6tKJs
	yuRQIvEVATBEWAOMgmcjY=
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746705ad.34.1797646586708;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746445ad.34.1797646586177;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:25 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:57 +0530
Subject: [PATCH v7 1/8] PCI/bwctrl: Set host bridge OPP around link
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
Message-Id: <20261219-bwscale-v7-1-060f9fa00d66@oss.qualcomm.com>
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
        Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=4115;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=n/co0BdSPMyk04HJHcrcEygQbaWj9Bss+uLstRUZ7h0=;
 b=Y4GueaumNvDmKZeEZWUM9d91HHnzH8mvuLUuLxsAJsCta7rDWtpKgm89wVCbVjnEFMxsD0oNP
 GSufIAleOfWCLZpEDe9D8NSll9HHDWIKDZ0majrb6Bblh9MP48sX9k0
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: 4kJ_e29Er5STBczQ6Rm6ssB5BYSrSbIN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX2D3ysrDInJgU
 MYGm1aJZC6vzkC0EaC/XP7GndRwTHLrGCyazLw5Wjq0LCIqYZgPknlmWMbTU582A2kuhMpCwh8F
 SshigQw9z3j7xYDHPM26rxaqxXh3m6e0WkAvyb8JpJGgE8FZllk7qXcxqa4sELGzwEgnAIluU+N
 utafrnRHvp1XnkCIpUDmlYIrZBBh2g/fj7U/xg4oPdyEgC0CJbcrf5ad8gCucvUJsml+PxH37JN
 Q43PkZ96hDZOSkRMksLB28mb+7TesAiCvCrXSDJjc3GgnFhVNIAp2K+CG4t/HXItGw7e+ym2diC
 +O5JTKRLoptUmIqpQAez0Mc8nrQA1J5vpEWylQWjHlduA3udX8xEgHlwG9OnQJHgf5vA4D7jXCq
 X21UWlNk0oEnN1zxpRUMMn3ERgkCs/otxkmwEplcxpNhUx+Ak//A7KAevs6F4E2WvyZkdtYrs+0
 ZASHRqALjm/+4eYoXmQ==
X-Proofpoint-ORIG-GUID: 4kJ_e29Er5STBczQ6Rm6ssB5BYSrSbIN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX9dOHc52hk+Zu
 s95iggD03pXOQSd5KSDGmIMRRdG4OGNWGevgfkMtYAEYtFCk4Ix9B7pF5T/kic9XoGX6a9tMA7q
 Q3vKd1dNGpqBQefcvYFzURtHWowdTVY=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25e8fb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=hUa5GYndBBsDDOPyP6wA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

PCIe host bridge devices may need their operating point raised before
retraining to a higher link speed so that hardware resources (e.g., RPMh
votes on Qualcomm platforms) are available at the requested data rate.
After retraining, the operating point must be updated to reflect the
actual negotiated speed.

Add pcie_set_opp() to look up an OPP on the host bridge parent device
using a key of (total link rate in kHz, LNKCTL2 Target Link Speed
level). The total link rate is the per-lane rate multiplied by the
link width, so that OPP tables can carry separate entries per generation
and width, e.g. Gen 3 x1 and Gen 3 x2.

In pcie_set_target_speed(), call pcie_set_opp() before retraining only
when upscaling (speed_req > cur_bus_speed), since only raising the
operating point requires pre-staging hardware.  After retraining, call
pcie_set_opp() unconditionally with the actual cur_bus_speed to settle
the votes.  Both calls are skipped for downstream ports of PCIe switches,
as those are outside the host controller's scope.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # x1e80100-dell-latitude-7455
---
 drivers/pci/pcie/bwctrl.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index 3b1122461ffd..1c52559244dd 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -28,9 +28,11 @@
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci-bwctrl.h>
+#include <linux/pm_opp.h>
 #include <linux/rwsem.h>
 #include <linux/slab.h>
 #include <linux/types.h>
+#include <linux/units.h>
 
 #include "../pci.h"
 #include "portdrv.h"
@@ -98,6 +100,37 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 	return pcie_retrain_link(port, use_lt);
 }
 
+static int pcie_set_opp(struct pci_dev *pdev, struct pci_host_bridge *host,
+			enum pci_bus_speed speed)
+{
+	struct device *dev = host->dev.parent;
+	struct dev_pm_opp_key key = {};
+	int ret, freq_mbps, width;
+	unsigned long freq_kbps;
+	struct dev_pm_opp *opp;
+	u16 lnksta;
+
+	pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
+	width = FIELD_GET(PCI_EXP_LNKSTA_NLW, lnksta);
+
+	freq_mbps = pcie_dev_speed_mbps(speed);
+	if (freq_mbps < 0)
+		return -EINVAL;
+
+	freq_kbps = freq_mbps * KILO * width;
+	key.freq = freq_kbps;
+	key.level = pci_bus_speed2lnkctl2(speed);
+	opp = dev_pm_opp_find_key_exact(dev, &key, true);
+	if (!IS_ERR(opp)) {
+		ret = dev_pm_opp_set_opp(dev, opp);
+		if (ret)
+			dev_err(dev, "Failed to set OPP for freq (%lu): %d\n",
+				freq_kbps, ret);
+		dev_pm_opp_put(opp);
+	}
+	return 0;
+}
+
 /**
  * pcie_set_target_speed - Set downstream Link Speed for PCIe Port
  * @port:	PCIe Port
@@ -118,6 +151,8 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 			  bool use_lt)
 {
+	struct pci_host_bridge *host = pci_find_host_bridge(port->bus);
+	bool is_rootbus = pci_is_root_bus(port->bus);
 	struct pci_bus *bus = port->subordinate;
 	u16 target_speed;
 	int ret;
@@ -130,6 +165,13 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	target_speed = pcie_bwctrl_select_speed(port, speed_req);
 
+	/*
+	 * Host Bridge resources may need to be scaled for targeted speed
+	 * otherwise link might not come up at requested speed.
+	 */
+	if (bus && is_rootbus && host && speed_req > bus->cur_bus_speed)
+		pcie_set_opp(port, host, speed_req);
+
 	scoped_guard(rwsem_read, &pcie_bwctrl_setspeed_rwsem) {
 		struct pcie_bwctrl_data *data = port->link_bwctrl;
 
@@ -154,6 +196,9 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	    !list_empty(&bus->devices))
 		ret = -EAGAIN;
 
+	if (bus && is_rootbus && host)
+		pcie_set_opp(port, host, bus->cur_bus_speed);
+
 	return ret;
 }
 

-- 
2.34.1

