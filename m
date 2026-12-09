Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844341;
	b=mvJEiaqykeL+3XzkKFFR8fb1nyd0y2W4DLrQlBjkb5dKjfPRwawQNOG7cOFcYmrIecxG
	 VPKEFwvua08lmPRSKYjMbQw4eo2nVrLqq3o5ul82C1vXES52OkcEVeNg2rgBFI8KWFdRo
	 /vA/yHLDCK/+XH9XwtQPNCyrfib6tht7ILqf2zt3436OQfkHt1EwlRzH0n5+WlTCLFxe4
	 8+AFKyuzJlpiqt0L4Ct8fB7j/yPvMnw4V4WClCI1vqj5ESH0Az9u7/oLvitRR+K1ASWhL
	 sEBSPpqfZnjcmEVenaf0m47D+TTil+vp17ljIaPkFM1j+qOBrMZjYmS9ZOKWguTEJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
	b=fUc87qto/XzXMCS687IpcOMcCnR1Zfi0FGvWA1dkaWZz95nlaWxVOSNKmXpiCpmQVz/U
	 40jeQaJS+X9GPHqFlgYyni97Wf8iLH1nEHrKxGQpIJiGVKck7gcHa1XTFKwg4sLjPnJtu
	 tufs+1LJKm5GEcHni6gBqy4EFRe7upGBW7lNIZslny47cxlQnVXiAfKM6hTb00cbeU7Uy
	 rhVOpKv1+YpVxgW0yOThXlLGlC37vrbeE07NmRwwA8Bhb2MdPxRH/4ONjEmelHrozqF2e
	 vX9iVdUhFJFqhGOsq4udgXHSEUGd3tQfLN2ad+lpxEubgS7FUTfdRc7ebzU0s1d/lPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRa3N77V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88F7606A32A
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 19:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88F7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRa3N77V
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9UIB3135466
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 19:25:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=raA8N23KTyt
	51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=; b=H5iSf9VouDzspnm6Izpb82yMAIs
	zhjtV+FHuLqoJ5wm2NWkFkB/W3HezmvvzWFT0EBmwMvIHxjw6rHxnfA6GVEWtCOm
	uwK+2laLWiwScFYgz2jRl/dcQENWFYeaw9426Y3UILqRCBjXrZbq3fK4QVh6zTft
	3bwSaWN1jZb4Cqy5WQBB5ujYDFRDgE2L6R9yBdOPo2U8Fzyq2IRdBv3/b98WmTrC
	Ip1pthT1fKVK97PfMjcAOalEEDz2+DqWGmyMnA0ExRHBxdom79onNRvhE264w6p/
	mkt2Cnt1fgCWYEu/HR2uw/mIFIT+7Rw/N9q2rUGkQCKkFN8PclO82TB+YTQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520pa1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 19:25:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1062802a91.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 11:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844338; x=1797449138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=hRa3N77VULkn7f6RGfPpPhPyyj9wQ7Ew0nnWtAJK0/NKcYCYoaDx8d18rvi3Rah4Fg
         bYIF2K1fWPd8byNCQwZsjybUHJn/RSmn6StdG5BXYQPrHcxjjA2nZ1OpL2lAmIP9/LL/
         Z4m+1lUY14xgKepSI6s0gm4puWqN871PazcNJnE/ZYo2uaRKg3wjG6+SYXr3WHpNtBOa
         GP7AXg3powiNVCVcfr58CG4FYlO+rF4WRU2aoSGA9u4Ws6O4c3+LW96YVfo3Xd6kJafI
         wJ90+8yK0/Ev1+oWB0t9sK561CO7o12ojDOuEPDbjanaB/WYluFbpdeEEMTqRFZYUUfu
         tfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844338; x=1797449138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=uAuWTMm9mumPJdlPsqoghCS59vHTX7qmt+ucBrt80RVkhqumDDwNGCH4v0zgyuyVrS
         Egvt4irT/lmcVX4/SlW/BHPzv+zAB4BkZOqYmtXqVjdZOpzddtBFWbrwtcrR/1qXUN1m
         Cao5hO+RJmeTzZRcRtBPofQoolKmIfDL/hvYl1rc8lTf81sxZroC6e1ivajhZ425Np0i
         FMp9EPm18z82is8HeCtfvONDmdCHeIhYat4uha5/SAC+EjS1OTjM1IiOP3w17/54QFkl
         xMPGtvjtuapUXQkCJEmATuVlDIb/yizKaIPqNqpooGzsPtkOLapVmHq/pEwzX257YB2n
         vjKA==
X-Forwarded-Encrypted: i=1; AL+hErFcxWnFzTP2hhCdXAsv3TAlCzq4vJgWYbgXYqPn1WbUZXYQJG2oYvYugY88ZeoGKeeOe3TB8whSHuK2XosTfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9jBKIKI0pkX7izj9uxBjKwvcWwfJDUbw0VnxPEp0MjxcOBJKB
	qhep3X2ns28aAL7hoLg8qeCiPZ9DdKznO/7yYzeHrxd1cNI/363Z+OA0088jS+hABZAyneZiNAn
	vhWUtDUi2//V8Y3epGkJqHzD+7boZg3dfQs1/iBHCML82DIBEws7xHyT05rAfvUMFzcQDRQ==
X-Gm-Gg: AZFdTZcgy6vtyYYY0IPVSnP3T8dZj7uOD0KUq8jobcYaMTPyu5pT1FoA+nLGqa702ai
	682uKSiPOLgipfXlRujVnFtSDx9uX9mBRYTAGSCsVWQElDMBBIQueS6HkgNPvfF7DirDaKrXxox
	wJt8tWVQlEWJVHiTqkqAW4DETFWuS1p77oPZ9A9+fB/jOLw+RqpM6NCov1Pu1j+1m1pMyye5MYT
	LR7aIpBMQ9ReROM+H5SJA4An7BGLy035dJjV5BnYWOQ5gXAq1N6CfNU2e5lOcQOrYQn85b2y0rv
	lgn8HCeTeWuLKp4zEcFyOr9QX0Vo1QGwlBuC2Q6V/ZDw0gd3IboDx6aKHrmN80no2W8bH7Q4KMK
	RUWwOOLlqxuZiUP/36eVEnC25bTNn38KHh8f5Mnf8DmYThKpxdk4u4BaglmErRYFNurMecuydlI
	S/
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953852a91.32.1796844338283;
        Wed, 09 Dec 2026 11:25:38 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953828a91.32.1796844337615;
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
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
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 3/9] drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:45 +0530
Message-ID: <20261209192451.2978605-4-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: ER3df0ZRvkgZprHxWerqE4nnqBUg8WWD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX6To3vEZmp6Hd
 6g1hBS3LjHFX6t0WO0Y1+J7SkxOR1oGFeJt8u+8It+Ws68XJ2g81ekNrBxTDOC7UXjxuioQK74t
 0ygpP/BzaIlb7WReyuyWUNV3DqvZjIENCiWLEnyHmc7G2HcmExPf8hZwZBUxJsmliEynvX8gb8U
 ln6g65j0aCPgEJaujw8ho8tyb1WhuVzGNqoT3DOM+YKe2APVWqwB4d5zFakY4PflDTvomqXmZzo
 cIeI0qDoUo1u0e93xwmpma+tClRxN2gRnG/QM3NIhImyeZWxR4xE7txkt2wVHCyllauQK3yQO2p
 AGjp5a2b5bG0z+80QLRk9zRRBtLE1ev8QxsaSMolJOvvqJA/xFUPDX0SSGKhtx8t3pvG6wodDeG
 GaoEHMAbk6pqBmP3J0N5gySZLEvfkKKTL0oDuczwmYHaBCv/S+3Zm0tTUykwLL70hq23gHewfmY
 Dybkpy0k4XEigx+spzg==
X-Proofpoint-ORIG-GUID: ER3df0ZRvkgZprHxWerqE4nnqBUg8WWD
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ab33 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=zg618T-2U28-L6wfSYIA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXz/m7+941oOk3
 7ThaAgaaXeYgwPNxWuM8vIs/SNZYOPgqMeGvKLxQMsNd9uwo5IbvVP0wEIGtvZC+ekR3TJMXJDU
 lrs2mDwagjbaaa/eBh3L1KTgX9xmb14=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

zap_shader_load_mdt() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context.  zap_shader_load_mdt() also calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is the
intended behaviour.  However, a new qcom_mdt_pas_load() has recently been
introduced that works with a PAS context and can handle everything
qcom_mdt_load() provides, along with additional functionality such as
shmbridge creation and retrieving memory from the shmbridge buffer when the
same remote processor needs to run while Linux runs at EL2.

Replace both with qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
using a stack-allocated struct qcom_pas_context initialized by
qcom_pas_context_init().  zap_shader_load_mdt() is guarded by a
'static bool loaded' flag so it only runs once; the stack allocation is
sufficient and avoids any heap overhead.  The manual memremap/memunmap
pair is removed because qcom_mdt_pas_load() handles memory mapping
internally.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..63a572a15620 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -34,11 +34,11 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	struct device *dev = &gpu->pdev->dev;
 	const struct firmware *fw;
 	const char *signed_fwname = NULL;
+	struct qcom_pas_context ctx;
 	struct device_node *np;
 	struct resource r;
 	phys_addr_t mem_phys;
 	ssize_t mem_size;
-	void *mem_region = NULL;
 	int ret;
 
 	if (!IS_ENABLED(CONFIG_ARCH_QCOM)) {
@@ -121,39 +121,32 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		goto out;
 	}
 
-	/* Allocate memory for the firmware image */
-	mem_region = memremap(mem_phys, mem_size,  MEMREMAP_WC);
-	if (!mem_region) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	qcom_pas_context_init(&ctx, dev, pasid, mem_phys, mem_size);
 
 	/*
 	 * Load the rest of the MDT
 	 *
 	 * Note that we could be dealing with two different paths, since
 	 * with upstream linux-firmware it would be in a qcom/ subdir..
-	 * adreno_request_fw() handles this, but qcom_mdt_load() does
+	 * adreno_request_fw() handles this, but qcom_mdt_pas_load() does
 	 * not.  But since we've already gotten through adreno_request_fw()
 	 * we know which of the two cases it is:
 	 */
 	if (signed_fwname || (to_adreno_gpu(gpu)->fwloc == FW_LOCATION_LEGACY)) {
-		ret = qcom_mdt_load(dev, fw, fwname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, fwname, NULL);
 	} else {
 		char *newname;
 
 		newname = kasprintf(GFP_KERNEL, "qcom/%s", fwname);
 
-		ret = qcom_mdt_load(dev, fw, newname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, newname, NULL);
 		kfree(newname);
 	}
 	if (ret)
 		goto out;
 
 	/* Send the image to the secure world */
-	ret = qcom_pas_auth_and_reset(pasid);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
 
 	/*
 	 * If the pas call returns -EOPNOTSUPP we assume that this target
@@ -165,9 +158,6 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		DRM_DEV_ERROR(dev, "Unable to authorize the image\n");
 
 out:
-	if (mem_region)
-		memunmap(mem_region);
-
 	release_firmware(fw);
 
 	return ret;
-- 
2.56.1

