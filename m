Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397676;
	b=0V+pJOmX65P4wcgvIeakFP3kDaoP9oRTWeHZUs5+kyrBufFs0PzcLWccNr9HHbwRLxE0
	 kgOC++QurtwrR1AMTsFXBbzpqHKl36A4Z2aYvPwyd/IA71LNyr5/L/W4IgmSqljGSBTRZ
	 t70+clxquN81XSQ7gK1hyGN/Hb8xYPvKYMol8Fs00DZwoCZP0Tuegq2XWhim9RByEBxyL
	 ZemOS4ulgQv/b9sHjxncDqcNVGn7l1dg76/L3O7cJrRQ9U3P7vavfFCw1LY4oM7hm7RWW
	 +PoaCllJLxKy0T2053U8ytNC2EbjhGLJM2pV66RxaLKdz4rQjvIvEIUgRSitjEa7njQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
	b=qMwd9WTWKy/dPG1OCCqWJI/ANQ+9h+PzguJ7nGmTKKqecIArPk0eJMwC+JS3xn7steM4
	 2XI/fUf6Pb+9zUCVnCXxVRFA75T9EvU6TdZzoWofboJhl89OliAh5xRLsGvGpCXZluRcM
	 j+xdM/kw3Yx2a5HZ/hAiTCRFsFfkk+eaS/KaIYlmaK1n1jD5dBMTNuSlA2Bch0GrPYkJv
	 Sy6YpujiPUrCUEELI2St/ANmLDzFZgrD5R/d/XFi+VYvIgNL8OJmRJjoAYKyVGgo13Yfr
	 HHIKQRio89/eAKPhc6K1dn30U6zaRLiwHY89fAA3I8R+ZtdLmOEjxWaAV+F18jBGmBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C27606A32D
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmKZC3188613
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=; b=CFJ5wVlL8dhx4Cww
	TI20g3e7dl7FLxDv185qBbcmHEuV6A88pL9f7qQSsdMJgb/Nk70hE8iU9hyveT+j
	YcbkM0zpWPNw/noQmECM572kFGbbN4DvwUuA8wpO6FD/DXUNyK0kJJff/8zf2eBs
	663CZGUQOIDDEMnFD++pnRsKbX926hW2KuwFeqdJWqwy6CuEavembS6q1iu0Xjo5
	JnAtn/56cDBo7eyqW+ciYU0AMhBcMHIvI67mLd3R1NHYx091OgdOOhcUlFy4Z8Gt
	9QOGtbytCbO2cmoyFdkQkmaAUE1MCCwjL/BNEoW794Nhs8wAgy2NpiO1HZDBSrZw
	xeeJrQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9tuw7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 18:54:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953fd87160fso32435785a.3
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 10:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397675; x=1799002475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=FcC8qiAURou9rVUtqT1exAri3wPfe0ZCjLOhjLPSgr3qRnzWtKvIc3siXVcHdaWUS1
         5VgBTZSGF8toG137Fxr0mDAlp7gvEe7dqBmW/GAytxS7ukELJ2oWCmIktt5Dh/dEO3JO
         4yzyFHQl0FjUK0g1RlK2q7CEf5/x41C5sHMeHgaGT1V+dH2jlM8ZJ41umqEE8dJZ5juy
         C0DQnKj4G56JoS0ffQAIfrTF3w2zTSLsf82FHBpPLgkLVimmizDWp3uIFWecRRHCTpGm
         BE35CJDBGkWR5uMPe3EnZbnR+ZGwuwZt6CARN45YhPA8cBvZ2DdfRD6U+plcIgN2koog
         GoaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397675; x=1799002475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=ZtZK3P47PN4TmAfcrL7MQP3oszbx4ohSkOzas6uoSUkkIAzdaQTqvdDuGKHDlMQB57
         l6zpVTPU6y/0i8JVrS64oprq5KRWQMqX0O4S88okF6ieu7LhwBYqcoCInJchHxmErg7w
         w4QT8I4ftgx+qmRS+WeWVja39HYvLQkP/hXuL762krXAw+IOwA5plHJZa/ciATB+4EvI
         kx3T4G/8XwgmFb7eD7+hGmxkqCEHFHPM+1y5sf5/W6acqE0ALgsjGBCct1tb1hwu53uQ
         2K6q0+NUVY93tRA5kDUz8LE+oY9n7dU7BQ+aSW7ZHczG9Ev1HW9iNUbJjgOTo7Q2XoRu
         U3FA==
X-Forwarded-Encrypted: i=1; AL+hErHJ29Y7D5UZkCihCQppTlUB6XM9vyvkzSDPrLmj3GVVqAhLkGs9WBd9zgruLO8vyqVHvyihQcbNFbJnX3+KYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZHGInhHCEOUm13grrVou6B64aHOFtVl5QkSlAzi9GS3iNOxg+
	wPDWc3/DeenXjFiwJn1H6ecshHZEIjo8aa/fCxyrOoWV/b4rgFXf/ZNyO7A1Yal8UaRl34xWaFd
	yzdjjM3lE0Gb/gUUa+VEtoIxrCKs3LoKUWzuc7Zw9+jPqNGSUbareImmWiC/QXhjphzJIkg==
X-Gm-Gg: AZFdTZdHAS6cjK3LiqJw895GxNfPysnQ6yhk1/MP0fwOJB1J1Xy/W0SkQUXXsxtP1v5
	umMXEdjFQhivTtc6t9O3gV0Yes0/iH+BlrIUH4objHLofJss3fsbj05jSp1CLSVfl8Wh8Up+nLL
	JqyQR4IDg2mpF+b+POvsLq5qJHNh6ezlbsYgSZcDDQXElbLe6kHqFLodKXQrOHCXZLE6pvZ6064
	Bl4kQ8fJDssvEHYCpETMCv6V9Xkld/5Q1YpRZ3mdb2C7exkXYAypCzhgMXIE6cuY4TS1x04s22n
	OVHQih68j+77WFouVoWrpYgGLL4rxwn+QN9LS43e1BbuC6Zy89zo4xJDIHZxJido+TXiVfOA+OT
	2G3AP+aEK+y3isCz9dBpYF+MfMzIvGvAtSRrFxr1KMw7Tq2NXXK5CU0toDK/4FcVbj8ckh0+Gvu
	D9F6ea7xygqulS7l2awx8C/zAwbX+VF1f27ESN92qubeOMyqbXPbwZ8iU1lUSDT2pWWeRJbByg
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266735485a.1.1798397674828;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266734085a.1.1798397674465;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:03 +0200
Subject: [PATCH v3 2/5] regulator: dt-bindings: qcom,qca6390-pmu: document
 WCN6851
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
Message-Id: <20261227-sm8350-wifi-v3-2-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kp2cEs3gvYn2l/j6FJ5knb6J6fzCy8eVhPFz/NZQNm0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7ROrB26MEHxbddAwc+9rcafCXdVkje4Lz5i
 J0sF19fEDmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe0QAKCRCLPIo+Aiko
 1cfsCACrCt1+S/5P4RMVCR8iB3PXHrc35jYeWKsR3Lxx7UynZR4k6TW8QBC+43Giq4LluXsWNMC
 Nt1VAiZaDSN6XaFYCKiVphT9ywWkfIl6/q2aeek8bzua29yFKn4dxOj3BPHBKTivkzyeeuWvjqu
 DD22xJEtDWJE1VQYS1x84p9L+RAhtCnBo37pBn58+4s3UsFiyPwVCYsffSo6xMdBKhku5Vl+1Do
 oNGlZiLZMvVQvPv/WWpbX0hK9MpuSvRAPDFog7C6IVTwBAMrSVmsPq6KR1xPmCMnou/zHX0NaRN
 RRf6CFX79EotkW8ERQEwr1iU5sfU/2QgwVudRWNkc5E0xj40
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b315eeb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=_jZoHPq4qSgluh34qd0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 3KIVJFjF5gb4b21uhUqVeA4byc8Pv1-U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXyYBIeOknPZBc
 CrInQvmNkbovlu1Hduxv9I8lV662nUNxlL/TBES20mUR6Y8XUe3xypy2pdGjFjZp015qm+ZuG5z
 s1mqdlYFthcZ5n+Wd+psjzUaccQGNM7Ron551JIEoxWqvcqN50v0kDPB9EvxuIK8d0WJ/51tGNF
 zA7Vx3/fI05neIBr+fcNVPmdAm0C5dJeNRgEXyWdx1DWYs+AOKSS1lNom3+q08T0oPkyjHb051i
 IaLPnWlZ+sceyt4+aEtr0ofBFNQyZyEvgQly2wl0N+L+t68w2ymHBWebf3kowoI2ErmN+1Y/b5o
 jOBS0VLIVekBfvIkvCXqZskPmbIJi5QELPKpnCORY+uNVJ6xxYPKNz3jGzOacj3bAb57sAGTsWs
 8hIpwNBKRQG4SdizZleCdBWS0IdZxOcAa6vbC+0aZcw47sNMgZy9AEOwJJD3GlGqdWcewIQIbYd
 EY7oP6g+q2HOro98wgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX8a2VZpX20ONL
 QwN4VNpNv9WsVtSvNFSrvROUOmqSmVt74lPkp/S3NGxUcSUMGQ7UGm0UwbRkH4yBssy12/gXavN
 bUSSpbMwPWE0dHF2G5ZM1Ul+E2dZIwQ=
X-Proofpoint-GUID: 3KIVJFjF5gb4b21uhUqVeA4byc8Pv1-U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
index 105174df7df2..3d3c6fa7ecbc 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
@@ -21,6 +21,10 @@ properties:
           - enum:
               - qcom,wcn6755-pmu
           - const: qcom,wcn6750-pmu
+      - items:
+          - enum:
+              - qcom,wcn6851-pmu
+          - const: qcom,wcn6855-pmu
 
       - enum:
           - qcom,qca6390-pmu

-- 
2.47.3

