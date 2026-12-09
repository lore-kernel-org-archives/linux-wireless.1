Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844398;
	b=hNSl85G7BKmUMRSznkNUCBch8nzY8o81IT7IGuCvqofUnU5SLklR/i/wBdoQDYITCpaY
	 39+s1plxcUsK0LiPJb8YmEoThzsfiezNeEFSA1ovpnyoXu68FFPMX7+wpdsH51HRNqbii
	 uyn+LueFUuksp6YAnMO3iQE1XgHFHggjJ4C49/lk1AO+6GlmlUgoX+Zodzvgatxj1/ZPE
	 EjLEwwXS1mmBlt7OGinSyqNRdx663fpeh29OfvIrJ/E3FtVgxQ4kmCulf3nLfW6V29xxe
	 SfqI8CpBJ8APo0mN/cizQVyLElXECG9EjVyQ5nesmPeWAkFD94ZBBy6SOga70d+lqxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=;
	b=clqFAEdkScTGJSRqJumlRPb38uQgmMb4vin/Qs+taqUkSnD8DpzcQjH/0DiTTLC3Jl/I
	 PFkrUv8I3wGH+/5dSCG1oTK4x1JDmv0VZDulQ5DdjbzjlQm/8ll8w+fvHf8RSr4N1VdTt
	 oa3maOO1Szo0GCZOBc8Jc9xU3epK97M0KqF6PoTHAhZzzxwSDyAHvaOI8tJJJoCwY+3gb
	 Lsz9BktFnPpUFhPorQrp6wVztq50Halx7Fkd3mZPMexaZqeact59BDazl3sjQEbepv7hN
	 0QfnTzL/cIQ8rTvJE4p2he43tea6TYNQUiIOCivCkIJ0s67EsCFg8+kFKLw8PmO/DUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Phjl0uvu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEwtncLU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE8A606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 19:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Phjl0uvu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEwtncLU
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8DEc513181
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 19:26:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zoEQL1NENhh
	Ipvcfl9pANJnCtAsJtq3TQep56LuQZmw=; b=Phjl0uvua66SvXKM9WIfgHIwggk
	wASSgZ0be2JgKeI1rzbwQE8jRlALWWRT1u4hSOTfgdSHZ7ZT+NFNKQnWwnwk/Bfc
	P6bGILCrM1iu6gimTNZiemERub/66/FtskvUG1iLjh6/wU9ydvCtbHALhMnT1k7/
	+vrkibQ+JXRKKbjom1/Jzda6tyYxCiCetuZ68z7obJSvDk0b6iF8CfkpxPkDZcgy
	LCTgQgPxN1V4t3nzQwtgFtxREpDcR0glBnAeAifH4AUim59x9WnYQ2HqYYubH56a
	tVH/KGFJ63FUpsbeN4vN6CR4IKzPHl2QgwxLbB5mlhzkUzQARt+vledbi5w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0am3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 19:26:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1171336a91.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 11:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844396; x=1797449196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=;
        b=ZEwtncLU9sCzYHmZpKR6G+Vrx/PzlQpS7gSuGq7YRmpqH/9xf7VKC4uJyM5VyAyPar
         t7zahb8Y9DJcTICO6lk5dgFUxikxUBHUYOVdZLNmakwROFOHY7Hw+cMwv2WlF849qYKu
         MeFam/MsOHGYpOIb2Ebkg0HMZrUDt1fM2+ZzLyWMRauEhpkZXnakCCv1+NEsk/uunTAN
         71orVjN+VbKnICwo6mCXsh2hubprkYfoYP7Dwpj2cOLF5XfXUhzqGc7wUJ73roDZd9Ho
         bvsPHxZPPiYGDxVIb5dpyloXNJhv0QfsqxMUNfFwjTIPQnhRUC14ch8OP34QeSc9j1r7
         8fgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844396; x=1797449196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=;
        b=RRqi9SBI5MjaLc+jx6yaW7Mn0/Py4CDqB1X0nhgjiiSn/IeRM/xlr3nBlRsAQnJud4
         FFk12mNrnnMXGMGzibAfNBy/b5Y8X1o+Ji+i6n+Y8TV0NogXvkSKgmwEsaehT17ZhhO9
         6Z8Njg2ze14HHS9v7qmPTV/LEy+s5AFg6dJDDnl20T9Wm5kZXp2v0Pf6GNDEOqGGN08f
         r0lQqTPsnfDb7opoDU3hgaVnFcZo1qwIplbV+pIJmGxk/FLm5Eh+bEkrAKrUygHPp2wY
         ZxGIQVJd1V0cFoLzvCwkwJm+h0G/CYnQeFGNv+1xyi7CwCz3mFL/5qOhRJrHdjb7YlNm
         UygQ==
X-Forwarded-Encrypted: i=1; AL+hErFnUDX7u1JT6cRZ3TUlxR3ZebgGE1nSOKXOnDRFT9esWubNmsS2EqzC+ko8pQXUyHz0PaMvh89lAuOlaaGMBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmEZ3sgIMS6KXsDsmXXddod2fiuXX+BJyGWXcdAt4uvGIv4qfK
	ZC+Vemc0ilZx/3YEh3dsEaPkxvtiQ90mjSSmit2BUjRJVxA2cVn3e5TgQLvSno9eu3wVsKCrfdC
	SiEGuiIZCm916FIpAD26mVcnDBfavYBhFlRIi/CuFTEuyKXmSlEg3kwn8ZfAiRdrw6SJg6w==
X-Gm-Gg: AZFdTZe23Ad8ef6RqfMfUTesIqOWDxNwdjqBnREyxAJ6VHKYWdRKCEyMU5NbLW5Nn3O
	TP3zzUb0Z5a7xiTm9v/mMM30aDoT5vfvoaXDOcJLtwy+mpSOXr2c0ee6URTNwdE4Djl01uHsm1m
	JpFbqyu4rtf3cHWDcnIvppEYVHdfgPNJLEZ3eB9plDGEGyzy0jYvA0KHPcpSwD/YUsAHGGjR09c
	pfxMvaRvYLAtIQrP2yNGkhvR/hRhND7FISFKOEmP6ejxDupw6ufLAVLSU1i6ynBj17g6DATwkUr
	ZU//flzyFaN/IBrqePBndZvgAawUyOSYR7lCU6fuZM0iVoDjsF7fmGdIrVFJpMI8aiqGq5t7w8o
	kR9vxqP5LnS9u5b/FaUYr+xAsjue9f3fv8FjiaGxurSKd8ojlZgBbhRVtzFQK3roQPepXNb19qg
	We
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr3661235a91.12.1796844396366;
        Wed, 09 Dec 2026 11:26:36 -0800 (PST)
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr3661189a91.12.1796844395769;
        Wed, 09 Dec 2026 11:26:35 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:35 -0800 (PST)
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
Subject: [PATCH v4 9/9] firmware: qcom: pas: remove qcom_pas_auth_and_reset()
Date: Thu, 10 Dec 2026 00:54:51 +0530
Message-ID: <20261209192451.2978605-10-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: LP9INXe9gz9w0Nz_m4IgTb9MDaE4e490
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+Qazldfurod3
 vIC2pMsjZTC0uKoZPOR2bHfbWMBOZAqjXZCzSkOGp4+A4pU8D+lsKGRyHdkXb+bzYbdvS813FqA
 7rBE/y910YnF7mmCuMNd48RoQZirolg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX2l7GROzsOyhT
 xvPscwbbNZmnTWgzq1dtr/y/I4my1+MWjJsasElrR6BbO48+nHuyQvTLYr5ct5POzsTV8Y+I6yY
 LLBZsIFj/rXw+T2s3mYlZ6PooCCS52djenhapXsS+1fo/bgVFOs8QjlCVrcawZgXwvcQmm+qNzC
 9i5vNFhptSiF0OM5RCepqkbD3vsDgDkN4kLggLTtjmJovamnVI//pcE3yZ92FN9dmLJgJkLWER4
 Mn9c4pmR9okd09LPS4fWZagYnGF5ezUtdHuAkZRRvKb5VCUOveUvdfxYJ0dJAutPeVHZgeHjzir
 g0qS0T2p3JlZnEHPH+PhymdUk029umwmh4NDqQx9jTr1DILHTM1Ee4AvJD5Qhheh+VQ+REwCMQk
 yNJFhkIjaDGbFYjSvAh+D+4R2B2FSHgOnWhGw2wOLZZn9PrssvIpZWCQuGt1GWkMsGrL6O27Nch
 DURkvOddkWNCHTavUxg==
X-Proofpoint-ORIG-GUID: LP9INXe9gz9w0Nz_m4IgTb9MDaE4e490
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ab6d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=sV0Ut8U-cAKt8JUqj3YA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

All callers have been migrated to qcom_pas_prepare_and_auth_reset(),
which additionally sets up a shmbridge over firmware memory before
TrustZone authentication.  Remove the bare pas_id-only wrapper, its
EXPORT_SYMBOL_GPL, the header declaration, the auth_and_reset ops slot
from struct qcom_pas_ops and both backend implementations.

The internal helper functions (__qcom_scm_pas_auth_and_reset,
__qcom_pas_tee_auth_and_reset) remain as they are called directly by
their respective prepare_and_auth_reset implementations.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 16 ----------------
 drivers/firmware/qcom/qcom_pas.h       |  3 ---
 drivers/firmware/qcom/qcom_pas_tee.c   |  6 ------
 drivers/firmware/qcom/qcom_scm.c       |  7 +++----
 include/linux/firmware/qcom/qcom_pas.h |  1 -
 5 files changed, 3 insertions(+), 30 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 7fb3eae7cedd..689dc10250ca 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -184,22 +184,6 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 }
 EXPORT_SYMBOL_GPL(qcom_pas_get_rsc_table);
 
-/**
- * qcom_pas_auth_and_reset() - Authenticate the given peripheral firmware
- *			       and reset the remote processor
- * @pas_id:	peripheral authentication service id
- *
- * Return: 0 on success.
- */
-int qcom_pas_auth_and_reset(u32 pas_id)
-{
-	if (!ops_ptr)
-		return -ENODEV;
-
-	return ops_ptr->auth_and_reset(ops_ptr->dev, pas_id);
-}
-EXPORT_SYMBOL_GPL(qcom_pas_auth_and_reset);
-
 /**
  * qcom_pas_prepare_and_auth_reset() - Prepare, authenticate, and reset the
  *				       remote processor
diff --git a/drivers/firmware/qcom/qcom_pas.h b/drivers/firmware/qcom/qcom_pas.h
index 481343669e1d..52a101fbd34d 100644
--- a/drivers/firmware/qcom/qcom_pas.h
+++ b/drivers/firmware/qcom/qcom_pas.h
@@ -18,8 +18,6 @@ struct device;
  * @get_rsc_table:		Peripheral get resource table callback.
  * @prepare_and_auth_reset:	Peripheral prepare firmware authentication and
  *				reset callback.
- * @auth_and_reset:		Peripheral firmware authentication and reset
- *				callback.
  * @set_remote_state:		Peripheral set remote state callback.
  * @shutdown:			Peripheral shutdown callback.
  * @mem_protect_video_var:	Optional video secure memory protection callback.
@@ -39,7 +37,6 @@ struct qcom_pas_ops {
 			       size_t *output_rt_size);
 	int (*prepare_and_auth_reset)(struct device *dev,
 				      struct qcom_pas_context *ctx);
-	int (*auth_and_reset)(struct device *dev, u32 pas_id);
 	int (*set_remote_state)(struct device *dev, u32 state, u32 pas_id);
 	int (*shutdown)(struct device *dev, u32 pas_id);
 	int (*mem_protect_video_var)(struct device *dev, u32 cp_start,
diff --git a/drivers/firmware/qcom/qcom_pas_tee.c b/drivers/firmware/qcom/qcom_pas_tee.c
index 1fca2712d791..525b8a02ae82 100644
--- a/drivers/firmware/qcom/qcom_pas_tee.c
+++ b/drivers/firmware/qcom/qcom_pas_tee.c
@@ -331,11 +331,6 @@ static int __qcom_pas_tee_auth_and_reset(struct device *dev, u32 pas_id,
 	return ret;
 }
 
-static int qcom_pas_tee_auth_and_reset(struct device *dev, u32 pas_id)
-{
-	return __qcom_pas_tee_auth_and_reset(dev, pas_id, 0, 0);
-}
-
 static int qcom_pas_tee_prepare_and_auth_reset(struct device *dev,
 					       struct qcom_pas_context *ctx)
 {
@@ -412,7 +407,6 @@ static struct qcom_pas_ops qcom_pas_ops_tee = {
 	.init_image		= qcom_pas_tee_init_image,
 	.mem_setup		= qcom_pas_tee_mem_setup,
 	.get_rsc_table		= qcom_pas_tee_get_rsc_table,
-	.auth_and_reset		= qcom_pas_tee_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_pas_tee_prepare_and_auth_reset,
 	.set_remote_state	= qcom_pas_tee_set_remote_state,
 	.shutdown		= qcom_pas_tee_shutdown,
diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index e246749363ba..35a87ad25829 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -868,7 +868,7 @@ static void *qcom_scm_pas_get_rsc_table(struct device *dev,
 	return tbl_ptr;
 }
 
-static int qcom_scm_pas_auth_and_reset(struct device *dev, u32 pas_id)
+static int __qcom_scm_pas_auth_and_reset(struct device *dev, u32 pas_id)
 {
 	int ret;
 	struct qcom_scm_desc desc = {
@@ -905,7 +905,7 @@ static int qcom_scm_pas_prepare_and_auth_reset(struct device *dev,
 	 * memory region and then invokes a call to TrustZone to authenticate.
 	 */
 	if (!ctx->use_tzmem)
-		return qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
+		return __qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
 
 	/*
 	 * When Linux runs @ EL2 Linux must create the shmbridge itself and then
@@ -915,7 +915,7 @@ static int qcom_scm_pas_prepare_and_auth_reset(struct device *dev,
 	if (ret)
 		return ret;
 
-	ret = qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
+	ret = __qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
 	qcom_tzmem_shm_bridge_delete(handle);
 
 	return ret;
@@ -1015,7 +1015,6 @@ static struct qcom_pas_ops qcom_pas_ops_scm = {
 	.init_image		= qcom_scm_pas_init_image,
 	.mem_setup		= qcom_scm_pas_mem_setup,
 	.get_rsc_table		= qcom_scm_pas_get_rsc_table,
-	.auth_and_reset		= qcom_scm_pas_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_scm_pas_prepare_and_auth_reset,
 	.set_remote_state	= qcom_scm_pas_set_remote_state,
 	.shutdown		= qcom_scm_pas_shutdown,
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index d80aa2b43def..417831df81d1 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -48,7 +48,6 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 					      void *input_rt, size_t input_rt_size,
 					      size_t *output_rt_size);
 int qcom_pas_mem_setup(u32 pas_id, phys_addr_t addr, phys_addr_t size);
-int qcom_pas_auth_and_reset(u32 pas_id);
 int qcom_pas_prepare_and_auth_reset(struct qcom_pas_context *ctx);
 int qcom_pas_set_remote_state(u32 state, u32 pas_id);
 int qcom_pas_shutdown(u32 pas_id);
-- 
2.56.1

