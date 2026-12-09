Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844322;
	b=F3ZoMGMTafLwgCMAYaZ2vysmkHo2uruBM2MMX4qtb2QEdc1FSqldVTQbv+TrTlPZa1sv
	 YWdg/qALWeC2HXhE54F59YwlLrLgK76kiKqtQhgxyCBK0gcVpbnnx0gGpgL+x5YOapFT4
	 0Hyj3i/54cB9RKd9OsU8vLP3XHc9MmReFVovUVAcwqRSBBXdPV4NIj++mNymMz1oUMGrx
	 Zl/R/xbAmDoZZpY9Uxl2GaGzRjDePbLW20GeSnWTAWdstVTjuCMgaYUQU1bQe7LYBMkHC
	 gjQPwkjzDGRd13TB7EaM+2ShuXpdVOwww7E+2QFdRmrM6HsMYQiNcZJj16axStryMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
	b=OLkt8LGEWee5EQm/IgWCpCbBobwr3xcbp+2KT7EUCB0LsegqT/Km9p7eNhBvvbML/lvz
	 wlK1FBJtzoWkUoqjUs0IVuhqefqudpMFatLzsSDOqh5gdMzNoK5eGR9ENkRCvEXS4lpd4
	 X1pNetZeMf1HEZyiNxbIksVy7hXqvsXRquq4twPsbrHpdJnn6jCL2ROOa69MT8AGJKd7l
	 6YVk4b30EfFBMwSDdIQGDmyJhHfPKuQLYm4MTabqXGnaIH4I0FJ06J9mpQZCKFxNT67+e
	 +Q6QgdQCwMRVepIlQFR5wx4CEnzzfkKzCR0w6lfaZtZV7n1VwvkvOmsYsnnRT+i7Wkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDxmcuyq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5FC606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 19:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDxmcuyq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FsmGh724975
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 19:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RL9ykVM85/x
	p8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=; b=iNJVaI5dwrg874I9g0X1fGaVZPJ
	edDtKGa2iQC3xoG/USuinATy6g0t+eSiM8jOC84rubPstRkiwJ7Y9B9p91Gpa2W2
	Se8lK1xdPogdqEyWBWFKlFBgdzW+9pWpzvlqyjqv5mOAmSu0Azvnf3qEekep3R+H
	vASttRZokf3hBgz6g1dxl1oNa5lWvpj9pUNcKQahvt/VVq7SPEGKDM+UWslnLnun
	TXZviL5dyJGnkcr/FZFDL3hCBhR8IMYKKsCmQCa0PB34DlSs0PnndP7NuT2a725C
	4YNq6KY0faCMg60xwHK9g36EGrb9P3goFImA/jDakpiwfmYcHSCc7TcSMJQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a8um-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 19:25:20 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1183675a91.3
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 11:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844319; x=1797449119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=TDxmcuyq7zWpibRuvnHYbBN+C3JHlJ46zwz4BJiIL6HaysZurOXQlE+ScHOvu4SvNO
         JHRT9ttjaSmRXkqhcLenjqQi0wNS/OkYji1PeV5YD3CuQwzcPL7A18/s834LTTNk0fZn
         PvGG4GdRpVGVYKnhNxsIR8SYoAvmtgLjlmiSGgLTFCszL47IMlUJkLF3H1RQmLDCPskD
         tUPolQweFw1EJOUz28KoOrzDyKboP9WeC5j/BKpcON2/k9+MDvojkdHIqkhYuhZpTyqk
         /TyTU6d021kAwQQSsm5Qa1QbAKmMGHVm4US6dlGT3d5NsrBOfBn2eZcXxFeFAsRBwqEJ
         IYxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844319; x=1797449119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=ObWDln7XEm4rsYaFHan2xMw1C5QFfxkYVL3iu4qVSZe3miMVMTnITQ0YAtNJIXGPUr
         e6wybc1L8KGL+x3oHwmDdEGwcxK0hcjJurBSpr57wc8ATea4e29j8SgVCUfjsy6jtSxK
         6KIOM8QO43N6t5TB0aWHWoAXZ8kectcaLzZK2caHsoYDVtn+Pd/xK5cOv3V8cHGYODYb
         n84ZS/H6WXETEROEMGAA/KX5tDmbKRV8PeoYHainvkiWHvCzURANp691hbD1tz4sSVmj
         6UxGQTkPMBu4s5usEOge7gi70FxBEEypV4FS2r0hIsaqk2IN0RfLHmZLobP55FbB+8kQ
         z6Bw==
X-Forwarded-Encrypted: i=1; AL+hErGsxCmgIjzwlHaG+10EGsEx9qokaqEEzDbdH3HFOCoT4y0KZRjy5NBnt+VcOD1or6jbV5ihjVdT4kD5uGwNKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcx30IOzroYoYcUmcMnHNpKnQmEE+C74oH1dywpmdJ7QrkLPM5
	5xJ4mSAmpY+eKr8oCjrgXW/4bPR2KLCi1zyNdIWTu8ltH8uoeLsEpPddX0mbr2Z8qqEMYisKg1J
	K94Y+PXle+Zsyky6PuUbT2baDFESbd9n4bYiInAvjSJOFyLF8+/1AVfr8M4ADhBdp7puPew==
X-Gm-Gg: AZFdTZdhEwZP9rk7YDtaYLhI/EX3FuV3ymf7DZ68QL9oVNSqFNuJP4BCxVH+bkcNv20
	NZ7Cq5nksdjvD30gPYB92p56u6IJuhfoPbExxU5eROwdIWb16KzBnFqeGvav0XSEaDoINTR5DiQ
	fk0nt6GOCYmZNNz4lUr/7UYEPFAnOCwWe6j64wPPa5DSrNXrhZ7OeAWxFg30iQNhIYMY9hmUcud
	fofCsNuVbVaaSEXJaFJB8bIQbHaiHhg1cz+4nIqb42gJNutebAGz4yiW0G2Sau142IOkE6PO8ml
	/jyIsMZlCJWFHQUI3Aa5p/kkg4lmhYwMutuIoR2RygGtsiuzDjDbVSl5FtiuCxtU8EU+6E22F+B
	AGMDleNPsjkmdOsN/mbXZchfMNXVgawfRm+jSZzY5jj4c1Eeiux93lJ18hQZYfYDO/L2Ih6/gM1
	7+
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561743a91.42.1796844319392;
        Wed, 09 Dec 2026 11:25:19 -0800 (PST)
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561720a91.42.1796844318829;
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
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
        Alex Elder <elder@riscstar.com>
Subject: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
Date: Thu, 10 Dec 2026 00:54:43 +0530
Message-ID: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: m96FTa109ZO5H3uevtTtIKxvCTRNmFY9
X-Proofpoint-ORIG-GUID: m96FTa109ZO5H3uevtTtIKxvCTRNmFY9
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19ab20 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=A8JJMgtFIkyHT4jqAlUA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX03eBixolvyyY
 DBtRDq7uuTRnCmO7FF/RXq/26jjlBpJYU5LmiS7BYYMHOYjbdrEztgxXFScw5DtwhMNi6ZdnwdC
 slqtxx5ePrO9ptZf0ZCq+NIZCaiu8kk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+Xa7S2t7kJt7
 abM15SzZmS4uc9dnbwqVsByCit8+wNcHY7+gvkyYyIEj7lTW9nYtpSl34WQQy4tVBcnzHktCcNY
 EABBvWzBBJGVsNIBLYz8MV7wWkRv2pkjNSDknZysKNdCicuIOb9xX9I+nzOIkF8g59abusRkUqs
 8NKNjjhQQMRd4OIFaq4L4SpkfB+zghJ1uxwvW8wJrioq2xqpd23fizXJ9jmgURXGB+puC7sQbB4
 Xyb62gXNJE3C/FKuoCH7d9RlLzW4Y63XLtO4alcY/WYTMcskGohZzammyaxMBO5/v+uCA6eHJ5C
 qPGnbpdAB/FDd58w/CdkfMQx5UlE7cvponr/EA0+pD3U4rayEnAikhVfArgrXf360t2gIhOW2e3
 CGB4lTzrG9sZfCniVwI60zmJkdibCaTKJ/nXIGSUE2zFF3JcCeROHwglAHBVqxvi4MolOifDKZT
 P2qHqdz9n2+xBMszXzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

devm_qcom_pas_context_alloc() allocates and initializes a struct
qcom_pas_context using devres.  Several callers, however, either live
entirely on the stack (short-lived helper functions) or embed the
context in a larger structure that is already managed by other means.
Forcing those callers through the devm allocation path is wasteful and,
in the case of functions called on every power cycle, causes a devres
entry to accumulate on every invocation.

Add qcom_pas_context_init() that initializes a caller-supplied struct
qcom_pas_context in place using memset + field assignment, with no
allocation at all.  Rework devm_qcom_pas_context_alloc() to delegate
to qcom_pas_context_init() after the kzalloc, so both helpers share
the same initialization logic.

Update the kernel-doc for qcom_mdt_pas_load() to reflect that the PAS
context may now be initialized by either qcom_pas_context_init() or
devm_qcom_pas_context_alloc().

Signed-off-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 26 ++++++++++++++++++++++----
 drivers/soc/qcom/mdt_loader.c          |  4 ++--
 include/linux/firmware/qcom/qcom_pas.h |  2 ++
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 567b8e64ffd6..7fb3eae7cedd 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -14,6 +14,27 @@
 
 static struct qcom_pas_ops *ops_ptr;
 
+/**
+ * qcom_pas_context_init() - Initialize a peripheral authentication service
+ *			     context for a given peripheral
+ *
+ * @ctx:	  Caller-provided PAS context to initialize
+ * @dev:	  PAS firmware device
+ * @pas_id:	  peripheral authentication service id
+ * @mem_phys:	  Subsystem reserve memory start address
+ * @mem_size:	  Subsystem reserve memory size
+ */
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size)
+{
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->dev = dev;
+	ctx->pas_id = pas_id;
+	ctx->mem_phys = mem_phys;
+	ctx->mem_size = mem_size;
+}
+EXPORT_SYMBOL_GPL(qcom_pas_context_init);
+
 /**
  * devm_qcom_pas_context_alloc() - Allocate peripheral authentication service
  *				   context for a given peripheral
@@ -39,10 +60,7 @@ struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
-	ctx->dev = dev;
-	ctx->pas_id = pas_id;
-	ctx->mem_phys = mem_phys;
-	ctx->mem_size = mem_size;
+	qcom_pas_context_init(ctx, dev, pas_id, mem_phys, mem_size);
 
 	return ctx;
 }
diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index 0d55e9e0af3f..c6ec67e1da09 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -476,8 +476,8 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
  * firmware segments (e.g., .bXX files). Authentication of the segments done
  * by a separate call.
  *
- * The PAS context must be initialized using devm_qcom_pas_context_alloc()
- * prior to invoking this function.
+ * The PAS context must be initialized using qcom_pas_context_init() or
+ * devm_qcom_pas_context_alloc() prior to invoking this function.
  *
  * @ctx:        Pointer to the PAS (Peripheral Authentication Service) context
  * @fw:         Firmware object representing the .mdt file
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index 6a5a3860f174..d80aa2b43def 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -36,6 +36,8 @@ static inline void __iomem *qcom_pas_ctx_map(struct qcom_pas_context *ctx)
 }
 
 bool qcom_pas_is_available(void);
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size);
 struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 						     u32 pas_id,
 						     phys_addr_t mem_phys,
-- 
2.56.1

