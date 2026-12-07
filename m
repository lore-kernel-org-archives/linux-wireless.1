Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635490;
	b=JLTLV9qqlRYIsTMLtJ6/3x+taRraVxTRDmkmfGMfY7ripOsxMrnHu5FQMbkZB4mBsgXr
	 R0yztKcZa/P/qifOmeqNw0XYhXe2yiDYyTIzeu1sEWBKOUnXx2i23ZwIDI0PImVSWG/8P
	 A4GGVwxuljwcoypTv0JoaIcY4fCsRYfXHSActBYrLpMyKuUKrfdDfoHIyP36JSXMY4QUj
	 uH9oqjRQlPaNA+8+LNYuWhSstLxPW2cQhyNyqXLYpvbNJ+wgBalsnlE3hQQyDWeBwgu9t
	 GMXgYjYZ0Le9pKMnPx7rxpEimP5NFckBR5grOveShXLKwwCPQOzgeEhgXxGsA6upiYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
	b=n+c8ysyfnR/g0kU20NasUNAmPYEBKO1QrEEG/Jnm7PE2q2RopMXJyavWtY+527QsSMTJ
	 zi0mo3fqTPFs3YLOxOhenQz7FIXZnPBFrQ20+6zYJO2x9VrMyr6ysWDWT+RJMmk4aHygl
	 JYXRovK5FvDqNBNp7r32JOOWmiPNxFuq/j5Zt4zDoHLXYz2RMiIgZ8CK863zjGE0aTt3+
	 7wMvDMN/itGK5IR7Js/bNELM3sKUG7MiWOCUs8a4UEXQQni76CxB+E7LKkJp0C3xmMIng
	 sSH5ro3SmEqa5ROJfLA4dnk+EaLYe6DWhPFHdkgCWWQKla4IFWPHsA+Agh55iDBcDgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/0bSY88";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF9F606A69D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF9F606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/0bSY88
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k4ki2373796
	for <linux-wireless@vger.kernel.org>; Mon, 7 Dec 2026 09:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=ORPzmsW+budKeNmN
	OsnawHo27GXZqN6s69C0+mbmxgxjoaLNh7+8OtN/kHgamoLOYVrbPA+DCitHvkyJ
	bBC0vODP31tI7+iuzRJMxmvy1BGuXWrpPlLG0AUwAVcHN+fm3Y+SwLzGwkxr1bSW
	nuoryOiGO32p/4CjSp43eIX2X7ommX+MrMZHmhhwQwgI+Y+5FYCnrFIc21fhDFKf
	KeibVftDd3e1tSea+XC834ooQzzt0SKKH5Y46wJ3hAReGrPTGTkrbzGlDi13U12E
	TMlcliSzP6Qkz8FRzyZors7xhBI8UiPHbVtXy5Wu3RID90f2XP+t0zlJequM5VRC
	EXV2dA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6q0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 09:24:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc37ee6562so630154137.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 01:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635488; x=1797240288; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=V/0bSY88TNZ1/RF6fLGB6s99bHidCE4kyHbWtpW5Ubxj/5XyUlpU85FgJ6vqIdYn0z
         vP7QGGPKWv5FOw8ri4cJ7gTu1gup4btKBjXNWfIPBI3RhRmIs9v0wmHSn91BHPqffT7X
         Zlzwud++8OORQxgRvQ2On68D/SHTjPNNjChIZVqhL/28mESx9cRuJ5hlimZMcS4a8S7v
         1s3q8AhBLfMRMRsLCaeetiS9GBqhkZudhfjG/ptZWG39Cyhk2g7YR+hi5/SfwRfdFXHZ
         p8PLyVzS87B4wpf1q3DsWScRCBTMcTPPtLLgtvWqQHooNHeeAVWkdxQE6pDE2wFBz81E
         nKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635488; x=1797240288;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=STTbETBHofGKRa+95PexYTnXzjdAmHEpJjIAZuuwBI2eDBe3v/LV/0mgB8lDBhT/Re
         iUcY+VHCDDta8tNkaEneWOO2o5k8b6oDr/BY52WgazUNql2GTCjA6q1nbxiw7r/RV3Xa
         CcTiI3TSiKzBLrbFEJLuRJhA6CglICQqlseyQzBeZ0KDCPeNJ1qB00mLNikEx7RFmmx3
         fPkjnBOe30JLR5QG+xLUzMXDuIcb8OTli9X0WDj32vK5sCkicbzLjFc7m4Q9x9A0viRh
         PKR36qq8cRV5P4AczS37DvXsO8hHgeqiSkQpeEGu2gcJQ9NOBNeptOdUkZBfl8tCRb2x
         8kQQ==
X-Forwarded-Encrypted: i=1; AL+hErFG2TSaSxv3BlciD40+dM7/fPKPExW/YY+Z1b7KsZtJZFQWG9KuXa7G0fr65faH/M+ISF6+Wda/YJ/kqahl1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+g6andUn8/PsZ5sSQHgNt2nEzuexsSAZ9tvmBbjgslPyjXzsW
	8EtH74Xzc3jnsRrx2Ekd5JjmNz8Gk7YDbYwkvQYkOSQtboLYl7mUJ9OH1h/7qMbzW7LkYCj7KMg
	8iwhpom/EBOY3xRPbxVtlQow0L/1LJ0sPdxJ5hra1dvS1SyihFC6r27rpxGcYa845JLb4NQ==
X-Gm-Gg: AZFdTZf1dR8NmWQzL1zZE1lt6uRiZ/NfXxw2dmq4bCQ3g6THc5/wbkPul5ByHOLBzXt
	iDfBhBp+CyiCasPTTtwyR3Jy7N5K7xXTqGnZMcgZdPZFFrUBcC/3YFUvqEZ3OnClzQJvTQ5T8bY
	netoLABgBJIhAL9fqzW+mrc53wgU8j04cpfxjKNvT2xKElvgAZ/53dCAjGSczGEMr46zOI4CCPL
	+GPme5YUKTiC7m3Wsq3kPjGJZe01kM+I0ouKM4ZSp1lZ/d3UkE8GQVyZN67eOUadmdrJ9A7E75A
	/+mOMlckgAsnojXa4yFDOljZmipx2bYxWo3glD/WmS3A9JUBOlS5mSfM6IsIf9uUZ8Uj1SObOnX
	u4sFxWrI90pbCTflpcHbJ8MeDhUcRxhwInMldHsR7x5tAMSSXrUwA0onJFuSKGQQ3ZgrRdOSbT+
	R38T8ansGnsoZghnQQrGQofyuIyVN+2Tt94Qf4rkazPze8SbE6Fdeh64h9CcY+YLhwVvCExXFZI
	KwVSBuH7S5N7CxuVsst7bNHG4MW
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995640137.5.1796635488070;
        Mon, 07 Dec 2026 01:24:48 -0800 (PST)
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995610137.5.1796635487552;
        Mon, 07 Dec 2026 01:24:47 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:46 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:24:40 +0100
Subject: [PATCH v15 1/2] block: partitions: of: Attach partition fwnode to
 the block device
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
Message-Id: <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
References: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
In-Reply-To: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX1kScbuYDB7cs
 Ky0U7BIAvNe/l5S2wwxIAqXux99NQnsrCigOIouqxhizrg844k5mxK9BqHb0w+M1lBJSatY8MK4
 K2oTduvr3RWwS0U0g2O0IxyILqVaplA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX/cEFbQ1vGi3o
 cW76xdPHmTvQmZ4gXYHGBSKa/i7kstPs+1Lt6zFKYer9sgI3ZnAPp1hPyObFQtoFDg1WPbjdd5G
 tRb0OBFLhQDhJTjT0+dX+IaU8+SD7DraMNxeYICj5ua8vLcKjNZApGnGj7AJjb0ZhszJ7Z544cD
 zIiH9I+LfU5TyrUXHmltGFL2zGoOJRXwb9vCA1JcjwKZ1uv8+u2/4Nk1Ki30Yr7RM1qHpSmdSC2
 J9ZUclpSMYJjzUb5u7+1JhlVqDaB3QCxUqaV4Rc4UZmy9qBPn2xhNPVBMoG0H67iEF7njIEMurf
 aWR+ha6AP6rYlvIuIzzmA49mxQyAswDtywbUuiWpfZs8oqhI/s6q3mZt3pD3b7kAQwkEf3TsGWR
 u3b0a0NFxC2VoY5apP7Fotk7bFou5swQhMSCdE7EHzsYwlvXN72AbrDuOXC3cMElWrfn1IkKXPn
 pAse4ogMKAc4qPjSzeg==
X-Proofpoint-ORIG-GUID: FHazip557NF1kNU-qjIpwaZk4dM2Nqbj
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b167b60 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=_IYX2gaGVZBpxN60pRUA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: FHazip557NF1kNU-qjIpwaZk4dM2Nqbj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device with device_set_node(), mirroring the
whole-disk case. This lets consumers describe per-partition properties
in the device tree (for example an NVMEM layout on a partition node) and
look them up through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL fwnode.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 20 +++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/block/partitions/check.h b/block/partitions/check.h
index b0997467b61a54a8a621b9c155c8329289649460..326081499d9a6be730dbd659c110449cfa06921f 100644
--- a/block/partitions/check.h
+++ b/block/partitions/check.h
@@ -17,6 +17,7 @@ struct parsed_partitions {
 		int flags;
 		bool has_info;
 		struct partition_meta_info info;
+		struct fwnode_handle *fwnode;
 	} *parts;
 	int next;
 	int limit;
diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..eee954df1ac6ef7dd4f02ad5c9d49aed778bf015 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,7 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +111,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
 	return state;
 }
 
+static void drop_partitions_fwnodes(struct parsed_partitions *state)
+{
+	for (int i = 0; i < state->limit; i++) {
+		fwnode_handle_put(state->parts[i].fwnode);
+		state->parts[i].fwnode = NULL;
+	}
+}
+
 static void free_partitions(struct parsed_partitions *state)
 {
+	drop_partitions_fwnodes(state);
 	vfree(state->parts);
 	kfree(state);
 }
@@ -139,6 +149,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +258,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	fwnode_handle_put(dev_fwnode(dev));
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +306,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +356,7 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	device_set_node(pdev, fwnode_handle_get(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +463,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +578,7 @@ static bool blk_add_partition(struct gendisk *disk,
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
-			     &state->parts[p].info);
+			     &state->parts[p].info, state->parts[p].fwnode);
 	if (IS_ERR(part)) {
 		if (PTR_ERR(part) != -ENXIO) {
 			printk(KERN_ERR " %s: p%d could not be added: %pe\n",
diff --git a/block/partitions/of.c b/block/partitions/of.c
index 53664ea06b6540e3d1155141adaafac7286f2d21..4fc7c80c407de42b2b31be2c82e0e6bc2a30c9e3 100644
--- a/block/partitions/of.c
+++ b/block/partitions/of.c
@@ -3,6 +3,7 @@
 #include <linux/blkdev.h>
 #include <linux/major.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/string.h>
 #include "check.h"
 
@@ -62,6 +63,8 @@ static void add_of_partition(struct parsed_partitions *state, int slot,
 		partname = of_get_property(np, "name", &len);
 	strscpy(info->volname, partname, sizeof(info->volname));
 
+	state->parts[slot].fwnode = fwnode_handle_get(of_fwnode_handle(np));
+
 	seq_buf_printf(&state->pp_buf, "(%s)", info->volname);
 }
 

-- 
2.34.1

