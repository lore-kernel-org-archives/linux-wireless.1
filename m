Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844360;
	b=FMCFrMnDI4/YaBLCCzp/b40UNxX32MYh4nQeiSv2sBysCxoZYdL0Ucockx5XnhVTFVdc
	 ZevTm1TqGn/wKQ1jgZqWwkXLBpW2MWVeZPkGTnk2VDH+TKG77m66PqjdK0y5eXBZz9DsI
	 lpcdQyUvS2++tNHpAJoApFaVK2DnwA9Gw6fdjvOia18DqH3RJk3zc/THjQCbLngN6vnze
	 0RTnKnrlnzQQk3k8qtg8vaJ88Hy2MsVRYsjy0aJ6r1RWo/u3SPdLSxFH6VcoNf13qIoTu
	 A+kOTmVkGVH04SKJIGky7zFNPIytVusNfiQynrJfepHXlbH+FWxStGQ15LdP+ZsJwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=;
	b=slppcBf5XKXAU6acdeV1tm1Z49i7uZGbpMOWKSwLszEa4sZK32lKjD9fHJB/c6lqrIt5
	 4fgyTUHgy3l/C52nH/Xnxy79YLoegfSGlh2fxKfpKr7XOhJ7X9HWn6Nk6cXFzYsghXX4p
	 MAiDrgrl8dWNg987x9kV8HBMKj5QVYN9Qb09swVO6Aa9uUKNZ9TnKon2SFSiR7Nqo1Hbb
	 AziyRfzPtRZwXnmsyUb84j3S1DFCGerSnIq0etzYZnF5/tq/d6Y6bM6RNI9jbxBjBt3oc
	 iTNdffHdkPBbt7eeIyZQ66ihCyOQ/CeK3fv9fUmrli1LjrSxfJXao0Ja1Nw5+TKL9qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUSi+55i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A++oEfZ+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EEF606A323
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 19:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87EEF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUSi+55i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A++oEfZ+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9VvM3135513
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 19:25:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FCuoIVuyeQ+
	B99Tue11amol9a30EwKS8qHtjtE399aQ=; b=FUSi+55inDpwt92xnfthbLfrEU1
	/NY+qA986K5DMRZZmh/Tw7eg2mj3WTIVmSE0fZkQCpFDrk9Yr1FahSmVbXOJ5Rkr
	0SYiVAFl89NEuI08evldf2NDdr4CmrW6NVoL3sXbeKkiU5QKkcuvJdRYdts5SW1G
	9khbO17JG7sD8waVYd7QfRHKcFn8nFnJZKZtUQwnqyLbsbGMqR96/tadgjZh42uf
	CeOB7T1mlf5qYjb6f+ZwO7FYchkSMbKt8fSH2glGczEp4d03XfwEpzN5OlWqPcw7
	21f7HLC4u3XRafgYXUVuLzdsPWn8i+oZT21Z2u4u1jriB0by4YceeqZFxFQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520pc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 19:25:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so864930a91.3
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 11:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844357; x=1797449157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=;
        b=A++oEfZ+1ITO1bCMTQc4atmhbYZ2REYuCCzmExDWxSo7APiRZB59+e/P9ZUXACJhgQ
         zwu2eao+4lESKfDg9nEXVp9fOwEhio5rRMLSXNeFUt+J4ju41fdwls6XR65hSVDkRmUY
         fEaF8zel0q7x51MQybVcCcJdG1WMosksWNO5+Ji12Q3hyms3DdEPv5IikjPI6+3h8OHP
         7ls94JjOJGspvp12wGYe1oS+0NGu7xmPiMA9HqFF074y/FaYPohWlLUNtAHt7BGSvMBz
         AEP4E/ZawMRmfchVN4HbU/atJ9GuKSCnZiXo3sFCmMbq7Kt+9exL8XzA3OXPzZdyTPko
         5DUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844357; x=1797449157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=;
        b=NRlKyx2/2SmHvoxOZkwU6Qea6o9q8di/F5jKKPedssIDEGyoLo0uWX8ZFCk29ckeu3
         zfv1POu0WfUPSBtOg+kPXp4kV56D7B9VZ5yMHE2fo367xZD+iRvbEEIEF/GGpT8vBmVt
         OiIMisVqIQQNKEzpUDIRpBTPF+MJRJh1dqI0ef2zoiwfkYDoBEFCdIoVLgTW8wHkhtin
         /h2N/goi7wOXYejtPa0R5ZCPrdp0ZDpOZgpU/mGw27tSsmmhtHWaLZxoo6Dshxv2GTyi
         f/2sgXmOjmzcG85k5jKDIFjFSU21xWhWXlJvC3n/5iWsSREgHoqFVo9HWZibraJDxiHN
         Zbjw==
X-Forwarded-Encrypted: i=1; AL+hErGGc/mgOqxrph3PciAbv/gBLQhwPPO7C3wpNmFqdgMN8gaofhX77NxJ7sbsUbMu+viCVxO6fZhxCHJARGt4Jg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHr+7gTCoHvuj8wu0CeU5+PUOINaH2GW7XH1zEYUJBWpa6LQ2xk
	jngjByjpKUctVieaScXVFEbAZ9Ms0deMgz6HVEaIgqiAFkBEp6sDINXC3s1CCH+HqXjqwk0jnqd
	sbHFAd41Iq+O9cPJsbEN9gXV/A1mG2cD1d5wbWbe0hE/rjR6atnN5qOhs0LP7pRato2lrCw==
X-Gm-Gg: AZFdTZf+oZXdgP1h8dG2G2wAxnPQyPUovm2o8pRkdsokDN5pCNbgprRwGoYd4Z0UWJn
	oyL1o8te1CAoPRUk0M3T9j3ZPywC2hw1wLTXdOAEIhOn0WuoWkG6UCTmXwQ6YyYDmo8qGZM3OU1
	RdrHbBFO4uUXkTeOg77VzvYdwN+Rh3fKeQzT/05vkABHUhBOf1/Sn6xHFqbuGBIil2ZhuyL5DYD
	ytQHsxn9s9lq4sYEXEQcdNhITV1f13D9X2gst2/oApPTUkka4aqT57dgLnrLPKXjfPhYjKx7VSQ
	FFOFLshRSSGtw7s/04rLUS6GF8D8/5Pk9bV/tBLOFW16gl0fulkrPcBNGlrg3o65hrTfcqbHAg6
	C+/kOMkBPO2nl0LTM/Vn25JgiC4kDj4DZePyESLVRfmuotq04iUNoGNl668LiCmzF9OSZ9Lai4X
	xW
X-Received: by 2002:a17:90b:580c:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b86f7335demr3694225a91.64.1796844357155;
        Wed, 09 Dec 2026 11:25:57 -0800 (PST)
X-Received: by 2002:a17:90b:580c:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b86f7335demr3694195a91.64.1796844356668;
        Wed, 09 Dec 2026 11:25:56 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:56 -0800 (PST)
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
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH v4 5/9] media: venus: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:47 +0530
Message-ID: <20261209192451.2978605-6-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: U9EQoRlob9E0Hg8NcNQYeMCwJhPZAFm-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX0Zrvnlt4TOTJ
 4bL5VB952kcRnB1ODH81T6POAycchshd/2o1jw+05LEfKiI4Q+028cy38OddigaQv1H880pTnc7
 OQsRKeL7UObQReFuz4HN0AfDdh7DrhyFhDTsmRzG54vUf9R6GkCfgdT4LcNMcFt+fiMDZ++erRt
 AuPWwS+yOilinc3RdC3doWUhGI+3C7jQhis6hs8Z21LCsfVd0uFz3zZ2zTByI8dHf+853zXKabU
 Yzy1M3hjYLqpAC/Kr4mip6uWvhu6brifuVxgeJyDzE5W7To9SWWfBvvGub3FddVy1dIgK+JAm8R
 Uw2AajKb+KOJiyCqXeDRzhlqUdRLcbL8mOHbqw1ap/JdEPh1Ggc+tWDYsB1YcJsMDpRfshFu7/0
 nT59pOzeLL0oXuEvyCUx8CrdOV2du2SH9y70lVzBfi3vLjbRrhz6LDJQfEHnZp979Z127kHCgHy
 fTyFkVacB2N4d8U8ZJQ==
X-Proofpoint-ORIG-GUID: U9EQoRlob9E0Hg8NcNQYeMCwJhPZAFm-
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ab46 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VuDNxQijsV4jnZh2Ru4A:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX9M885rjkRKsV
 sgYq4Pv8HOvLlzqpVT6H2grYYL7zFtgwkI0xjV0zNJszZCZKETGz04VBZ9HpZ35cFANwiymCLiN
 w/sow1ahEZ84VHgjJB0op6HtRZrvERg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

venus_load_fw() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. venus_boot() calls qcom_pas_auth_and_reset()
for TrustZone authentication, which is the intended behaviour. However, a
new qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Embed a struct qcom_pas_context in struct video_firmware and initialize
it with qcom_pas_context_init() inside venus_load_fw() on each call.
Replace qcom_mdt_load() with qcom_mdt_pas_load() for the TZ path and
replace qcom_pas_auth_and_reset() with qcom_pas_prepare_and_auth_reset().
The non-TZ path retains its memremap()/qcom_mdt_load_no_init()/memunmap()
sequence since qcom_mdt_load_no_init() requires a caller-supplied mapping.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/core.h     |  2 ++
 drivers/media/platform/qcom/venus/firmware.c | 29 ++++++++++----------
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/core.h b/drivers/media/platform/qcom/venus/core.h
index 56a12d7ccff1..f1e852304756 100644
--- a/drivers/media/platform/qcom/venus/core.h
+++ b/drivers/media/platform/qcom/venus/core.h
@@ -10,6 +10,7 @@
 #include <linux/bitops.h>
 #include <linux/dma-mapping.h>
 #include <linux/list.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <media/videobuf2-v4l2.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
@@ -228,6 +229,7 @@ struct venus_core {
 		size_t mapped_mem_size;
 		phys_addr_t mem_phys;
 		size_t mem_size;
+		struct qcom_pas_context pas_ctx;
 	} fw;
 	struct mutex lock;
 	struct list_head instances;
diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media/platform/qcom/venus/firmware.c
index bf830d7d06cf..5547a342d2c7 100644
--- a/drivers/media/platform/qcom/venus/firmware.c
+++ b/drivers/media/platform/qcom/venus/firmware.c
@@ -116,21 +116,22 @@ static int venus_load_fw(struct venus_core *core, const char *fwname,
 		goto err_release_fw;
 	}
 
-	mem_va = memremap(*mem_phys, *mem_size, MEMREMAP_WC);
-	if (!mem_va) {
-		dev_err(dev, "unable to map memory region %pa size %#zx\n", mem_phys, *mem_size);
-		ret = -ENOMEM;
-		goto err_release_fw;
-	}
-
-	if (core->use_tz)
-		ret = qcom_mdt_load(dev, mdt, fwname, VENUS_PAS_ID,
-				    mem_va, *mem_phys, *mem_size, NULL);
-	else
+	if (core->use_tz) {
+		qcom_pas_context_init(&core->fw.pas_ctx, dev, VENUS_PAS_ID,
+				      *mem_phys, *mem_size);
+		ret = qcom_mdt_pas_load(&core->fw.pas_ctx, mdt, fwname, NULL);
+	} else {
+		mem_va = memremap(*mem_phys, *mem_size, MEMREMAP_WC);
+		if (!mem_va) {
+			dev_err(dev, "unable to map memory region %pa size %#zx\n",
+				mem_phys, *mem_size);
+			ret = -ENOMEM;
+			goto err_release_fw;
+		}
 		ret = qcom_mdt_load_no_init(dev, mdt, fwname, mem_va,
 					    *mem_phys, *mem_size, NULL);
-
-	memunmap(mem_va);
+		memunmap(mem_va);
+	}
 err_release_fw:
 	release_firmware(mdt);
 	return ret;
@@ -236,7 +237,7 @@ int venus_boot(struct venus_core *core)
 	core->fw.mem_phys = mem_phys;
 
 	if (core->use_tz)
-		ret = qcom_pas_auth_and_reset(VENUS_PAS_ID);
+		ret = qcom_pas_prepare_and_auth_reset(&core->fw.pas_ctx);
 	else
 		ret = venus_boot_no_tz(core, mem_phys, mem_size);
 
-- 
2.56.1

