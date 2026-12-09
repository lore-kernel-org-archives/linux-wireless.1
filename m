Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844349;
	b=yDiLFhGAd4hxxp2KvBpNOXE92ZyzxE8q//gCKykXv/7WZTq/8MxwjpwLTzTRfWC/0gf8
	 q4elTcjXLB9SWLAsURRn4DHatvuB1Gh9HlCGNknNXNHKAdI5MiPunyFCqqKiBiNJp8mWS
	 aOR7+PksNuv13eBXuj2ujcyBFSvrJQqu7xi4hyJ9u8g1KYqbkq1/vQ7gRFO7W5FedD9/d
	 +CigNyIQ52zdvUlOPGM9Bmm9EvpY1XfUvTJvggP62oIMyuWLHUhW5NgNUO9JNV7d4Dg9x
	 z+2uIBM743Pd1XgxneTxA/9PnnRILx6Kn5xepCZ5xFZWyIu1caKN/tEflgofDVopZ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
	b=ucL/5MpG7KuZ1IkTOH/EJ0jwozVTr9xnivCCflvnuxFK9OaGOOTWkiyvh2Hdj4Hz36aQ
	 dVa3E1sCPRY82lNx361bH70N7GQcCyYzqLah94RbCqlIxHhhARSJR5tYWuw1XAqgZ+dYD
	 nNN7v99VmrchO8n6YdLCfBVZZMlbVOGMFrMPavM36BDCc8fq4tmCio7TvtG166zjCC5X1
	 9yauyG3aS1x7PVXkrcARHsl/8NTiq34XgLzYN8UVmxyvU0n3CmGf9O8YLeVwkFqthsCew
	 AZPQSvtqD1ed2QQVclTIme5wBI1azq4XvuPuoqvaB6v/gwFbWf8HQrrcZtDNie2ZjpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p49g7ZSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iug8fGe+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582EF606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 19:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p49g7ZSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iug8fGe+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fj2i2218841
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 19:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qC2Ve+aFDHr
	CUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=; b=p49g7ZSbIju1rW6Nk4BU33zIoOB
	ovlzXgEi5b5zrkU9/eyar3fFKhw5b61awP7evkRlw7C/S5/8y4FLhJrHZPEjTkYY
	iU5o8LlvFzDwHeWlBFaEk1STgAdZUKQZCh8OzB1Yy8q6b8NR5Y4SKM+E89i6cWrY
	OB/zdx15wQf9A/fkBEr2aJdw8nQpclit4637TzFSrbeERHSoFuSThZfzQOBTZPP7
	FM9l7rKUAee/v1cjduu4ITkN9kXL58U0MKjJV4B10KqPzJnkNEpAu8mnEgCZbTLl
	gABgdQnbrNU/EwBowGoRlf1Y3hMdUiXS7CEMUMMK+8KUFS85Yo4NZaxKDMg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqhb17-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 19:25:48 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so998519b3a.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 11:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844348; x=1797449148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
        b=Iug8fGe+wjC0T3A8j+nyt3p6EqFu4EJtsDB7f5xU4+viSboVlp08StAIWsxkFAfxFY
         1VJ8wFEZYvMIq5ERC4szeUDWohHlWyzHDcoLrvVIRBpEji8Yds0eTNHWVXbe7ihL9Ftr
         z7mDP8agjtQ9a6KAWPJ9a/yHM4Ix0DJiFsC5W5SEcQFUkw69VqniUMZ30OduixJY+7ip
         OM1sS09xJqpQ/3tTNn+jXCJvOzCJwaVGKP1j8mYlDlhUVOCnwM/vRggDg8UHWdvDYYay
         XCtTpFf23PgtM4EwwOScdLDMIMBNUuSRV2BScIHb7lFef8TFMXt4t7vql2IWJ3WWcQr5
         CC7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844348; x=1797449148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
        b=m2bijtNTq1k2PgmzSUXJb59RaHnhmmM5Lw6C2hKKNuSMPQXRO3nV+gcgD2FfRfc+uP
         G91mk3fmqJzZXd2/FMUQXk6C+xtLU2fn7a+aEd8Tia3nNv4LW7GI/I2SB6hXzPAofoMK
         jXfVN6ZslmFcp2xAWxsm7FBSfMQ77jJcQuQygP9rjbw7uJgEERLB4d741Ko1enls/kmm
         IEY0jZyLPin3zgxiaKJgoylfqTV2s/EQwD4p65nxbbo/Ho71qSWREQNKD585Km2g1h1U
         XKZ7UJ+FxsSxoCpI5Th7LmvTUHvk10wf3x2BDoAMa2Uibxou7hPKdEXapfI6l8rmfAm0
         uuPg==
X-Forwarded-Encrypted: i=1; AL+hErEoRr9P7t5KNKO9k31/yf1TKTzW6Ue06Y/ruIBRKcZJLgiCq6UZnGoH/MXVnmzVU/+Zw3PPkyO5oKoox+KOvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEQDjdacBu1eSB7Y8Z0xs9KhsJXxi5E00bJK6DfB6QuJ7Ya+jN
	6fNhPpSGqlpiqgiFpbb9VJ5AlPwmpCojpJxUAJLIE7KA678cDfDyVdFZqtyK0jN0m95LLxJRGqr
	yJb9PCkhzZ7yv7ryKhq748q/+tD9hTaQv13ISb2rz68+lUX8sXz7MTTXtGXjnDnvnuLgVxg==
X-Gm-Gg: AZFdTZehvblPTb0TjJzc/g3zoCofS01MOYQnLiZJpug7UjGwEr3+IKQkvCpGRuw7XtJ
	ZoXB3XPEdEhHxdq2vIR0JXghJuAS29u9PJa9Yq/kk9mwVB4FxoaOUpD4N/kSypQKm/Z3hQ1l42V
	cb7z4fhQfttiIaddyOR8RE1bMNGN40Cb+G7wSioYHqoDCtMMsKDbjWTYIqUTtv9TaU7zeF+BShN
	CuUd31eKCH6aL3Qwx6l3FU2LMWVZZGVnWii2ACaW3q5oe7REuQDoiEhg4l8px5pw+dbOAkX3bSi
	0EUkTQyNzOBVFhsrILBIKGd9LwuRwLrzV6oXuQFuJmYDUu3B5AdO2pJoV0KJNXSI/sQ3Jtc2Avf
	z0CPjAlS/XH4IABjYijbfT592Aax1X0dqka3g5H99fYyVSrMjgrw8vpk6WNp0Q2gMK/vJtLBCod
	nR
X-Received: by 2002:a17:90b:1652:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b86f35ed02mr3924116a91.48.1796844347689;
        Wed, 09 Dec 2026 11:25:47 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b86f35ed02mr3924096a91.48.1796844347156;
        Wed, 09 Dec 2026 11:25:47 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:46 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 4/9] media: iris: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:46 +0530
Message-ID: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b19ab3c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=0taKFLn-hLWpjNWZEgwA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: 5KeX9-s7FzgNCGyvIP2oe1SZnD98BHAV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX7urQ4lnEonvo
 tzN8BnnKzT4wxIcmqL33pv7pnLKjk9vtkTAz9lalvLXOjlt9+NAu1MUwOzX9C65e+Lnxvg3GH76
 qOIcg0TKzusaRW3lPpJUelwPT2ptCjU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX3NRbY9uUw1eS
 sHpnUgrzE8gm5wl9i7f+G1kOe0jHqCuA0UYEECJW4wTnKj6XmTB2irgbcjhjK3zvQkipuy/f+iF
 yesMDZSWybLdcW7V9HPcapzzAr45htE4ot2xKQEzRDE5csvgSv73mSkzVnvwmPMzv8DIjIdgKat
 VmrgUKKTb4eqeCqdCcH7stjNe+aVnNMPIHFreojXwmcNVT71cJ3t5tkbyl7DA6wf9jYX2xDqw64
 Hi1VUqPHq+YdrySNM0tWJRMV0ES3Vea/rQJhnOh1g6/Fmd8UCUFJuHqwZFw6zsAWT9cfufX3ahA
 YSrVT4ibXqb9nzJQDJc+33FbozXwPAh+ltrvudNEp8pJHB1+mQZNOQHYIVLaUMiMHfHvS9B/QPt
 TqlghvVNhy7xZ4xBRt1RXfrqEIGrOnyOUrnEOn2SDWrHE0YwUuyX30dLnseHT4Xe4efjsT8GYUh
 e/ZLx0zCUlBPKjDSl3Q==
X-Proofpoint-ORIG-GUID: 5KeX9-s7FzgNCGyvIP2oe1SZnD98BHAV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

iris_load_fw_to_memory() calls qcom_mdt_load(), which bundles
metadata initialization, memory setup, and segment loading into a
single API that does not expose a PAS context.  iris_fw_load()
calls qcom_pas_auth_and_reset() for TrustZone authentication,
which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with
a PAS context and can handle everything qcom_mdt_load() provides,
along with additional functionality such as shmbridge creation
and retrieving memory from the shmbridge buffer when the same
remote processor needs to run while Linux runs at EL2.

Embed a struct qcom_pas_context directly in struct iris_core and
initialize it with qcom_pas_context_init() inside
iris_load_fw_to_memory() on each call.  Replace qcom_mdt_load()
with qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset()
with qcom_pas_prepare_and_auth_reset().  The
iris_detect_firmware() scan retains a separate memremap window
after qcom_mdt_pas_load() completes, since it needs to read back
the loaded image data.

Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.h     | 3 +++
 drivers/media/platform/qcom/iris/iris_firmware.c | 9 +++++----
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf652bf39..01d1e4377812 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -9,6 +9,7 @@
 #include <linux/types.h>
 #include <linux/dma-mapping.h>
 #include <linux/pm_domain.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <media/v4l2-device.h>
 
 #include "iris_hfi_common.h"
@@ -82,6 +83,7 @@ struct qcom_ubwc_cfg_data;
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
  * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
  * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
+ * @pas_ctx: PAS context for firmware authentication
  */
 
 struct iris_core {
@@ -129,6 +131,7 @@ struct iris_core {
 	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
 	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
 	struct dma_iova_state			*iova_state;
+	struct qcom_pas_context			pas_ctx;
 };
 
 int iris_core_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
index 16e19c65c7ba..b0f07a9e5a05 100644
--- a/drivers/media/platform/qcom/iris/iris_firmware.c
+++ b/drivers/media/platform/qcom/iris/iris_firmware.c
@@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 		goto err_release_fw;
 	}
 
+	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
+			      res_size);
+
 	mem_virt = memremap(mem_phys, res_size, MEMREMAP_WC);
 	if (!mem_virt) {
 		ret = -ENOMEM;
@@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 
 	memset(mem_virt, 0, res_size);
 
-	ret = qcom_mdt_load(dev, firmware, fw_name,
-			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
-
+	ret = qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);
 	if (!ret)
 		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
 
@@ -232,7 +233,7 @@ int iris_fw_load(struct iris_core *core)
 		return ret;
 	}
 
-	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
+	ret = qcom_pas_prepare_and_auth_reset(&core->pas_ctx);
 	if (ret)  {
 		dev_err(core->dev, "auth and reset failed: %d\n", ret);
 		return ret;
-- 
2.56.1

