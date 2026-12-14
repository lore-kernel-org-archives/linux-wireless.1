Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267824;
	b=T5uy0lzF3sS0xiOaBBHk8MKI5Zs1zSIe1boiVQdSBrMTSgGCxx2JuS/qJuIuNOhuxMAH
	 DeqtYeRfqsNSWJWgmTNTe0fxF2TMnCVMiRrMMFRplJlB+sX4rtKQuM4bfchGYYDN/8IYu
	 X9y0K1opa7+P2Kumg8aNcnYv6hWUmezAEf5gy2i6IcSH5B1pqCP74awV8M1eON+eK+pvC
	 4OpQG7L1gRel69EfJHnWhGBeAz30UJeIh1v9QSZMB1R0GQ5riMXa42/NB9PH98pKiHMJb
	 47E1dmB/zCwEd30M+wWtouYC/xHg0R96D1d2iV2zJofSDzHgKbOunhTcWOWOQllgQUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dz/gYPCNgvWr4eQ26UerfgxNjhj57MgijNMwVmgUBE4=;
	b=iyT2lNIEQSeL0g1pN4PulYp0Ddy8VyeXiy+0uNQ3L/I8CueV4s0u0xDPQP/ceMpM72bX
	 RpIqEoqfh7aUMtXe54j5C7VM0Q5dXkzo/AfsZmcIn2vrbrK2aDmis2mngmHyRswjPY3/M
	 nFu+4tzTVBeksZLCDzlVbsH2nAn8hCvZyHAjnVRO8U5GD2eqa1YyNtm6vmQacgN2VduZ1
	 rf2YCDTpt8QLZsgV7U8AEuVFAUObTlO23Kl/0Dz9BRo5CV3VoKVZtXjha5JAFAgOlob0U
	 lJtmFxMZyCxqwHlTzzPSV4TSYCxRQwBjcyueBG4SXdGf72/MF4LzS2EPJ3cefXjrbdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F1Om7jnU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfq6Qq4h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDA1606A32C
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDA1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F1Om7jnU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfq6Qq4h
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAwdJ1464913
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Dz/gYPCNgvW
	r4eQ26UerfgxNjhj57MgijNMwVmgUBE4=; b=F1Om7jnUAYcnO+YsJC0OLvgrXm7
	KFkEsVg126xNo1zPwSrUok+J9R3JdpUdBeGTAH+Fw3BaOFrd3pbSZcif5AjBHo5a
	dCtsrBgE2HNnsvLMnBj/f1X6mbOGTqP7nbGXHh1c/Evn0JjI53oSTqaCU+1pZVmh
	BJ3LPOsdAqyDz+R1YyunVJBeD36uovWUrvfhisXkT2MwMKbSSZY/g+DQdsjUY1iw
	drzNuclswMO1Tmmvp8a/aAIqJopb6VPCFPIFsRQCHN5Tyx5prnsHWYae8yRvJve3
	NSrvL8m51uk1/QV8Nd2D/RbJgJenz57VOEvG/6yR2zb+tUqHfNSqP9Dyx8A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpj0tu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 17:03:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso317724a91.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 09:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267822; x=1797872622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dz/gYPCNgvWr4eQ26UerfgxNjhj57MgijNMwVmgUBE4=;
        b=cfq6Qq4hiAXSU2Gk+v+EtyA1Pj2Kz0lOXYrhqgOQzkwb98J2lQqjHZonpfgGERdwru
         eLkGZ132U1ipAIEyHca90Gzi5MQIUUimi7JOQdsHbPXflau3HdA5Q1bFJZtZDVwDTXIC
         ZqDRTQNDNmsj6NMBUik9vdq1Ea5s/dOd3O2ozuFIZz4TifFJJWceD015OWKTdIfX+v1r
         tTXiyjmUA0a9wVIo46SV0D8KM7h43oscolKvwhWDbR3mFqv50q6SIRC1XQY9QnnHb5Zu
         51VyvgdtikkabYHN8ANYZx0oBrJ4PZkBTy+b2gHEb5yu/A7aPuEgYjaNYSlvx1q1UoeF
         DreQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267822; x=1797872622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dz/gYPCNgvWr4eQ26UerfgxNjhj57MgijNMwVmgUBE4=;
        b=2bIv+csSGaM6Et1ueJy0djfIAlY2prYtAT13svL1yyRVhKK/7eOrqAkh60GNUGXAsk
         WIZ2hwPyoBz/EsyJ5iLRla/vN7XLHVIkVIClnW6lhlUDhCbyFsgApWB0cL5KkyQUgvRl
         CON1c+SnDdjVJMmJoRp1QU77S6eR4G21ecs266VYzCc2lt3x5wq3bbtdv1b704PEtXG4
         j9xvmOu6lV1AgRTF9HSso/l+WrdU2uCtA5FYDLG5nvKhS3WH0dq5ed50aUQLbKFDBRFj
         gzEYCaQlSeA5gBi9N5JGbRTT8lVdtmwKr4e6rciv4RMbJvZcuG2rhTzA4bgGEDCsLEA5
         PxVQ==
X-Gm-Message-State: AB4q+uEZKkBl5va5aZQaEv7ed/VMZrg5IPdLaar8T+4J9uQGrLkRef7E
	J3D1R1MieahoaI8IvHPaJAex4kPtnjzcOlbhaJTsdc0se30+2tO0W8AeBrCcIZBp9X1ey2dTV/1
	KoWqwCFhbcl92a1gIzhl97W/bTr0QBw9RzB8GHRcavllQ/Vx3gU7hy2fxQ+Mxouv4BSKAGw==
X-Gm-Gg: AZFdTZfbTSeQHgTW1MEKrvSlEKQEk2s6WJA/rKcz25Knia3Q85U4nqDmywWXT9AT3tn
	cEmnKQGNkdfAyXprVwz7hPcqwHfgN7WKCTkb3+jeE6k0Atwx3FtQ+qOax/6p8G4hcDmcrmBChVV
	D8i1iAq0s03W0BoqDuUq/NDJ4UBn3j/+zNDu6X18FKlXx5ivoee5Q2lFm6RvnTfyVgZ/F6akcO7
	wg7LcghyBeJBNEZWJ9UN+jp0Fy6E0M0QlEg5EGngTSc1hp6XOICvaYa5kMj1b43dxXAYE688dng
	wKKTE8e2qszXOHIgIV1Q2a4O62bXL+SvEMt5JiLs8DtVzH3pIzfRgC41IHcKvjJJe7IsOeXHV9a
	vQYr/jiXN5unOBGPdP2E+BoDh0n3DfCh/zFjT8VkufRPx5Zq3BxHEZg3qNOH92z3DvA9iFwDRcL
	6olE7FAabg/hbC3HoEbm03MG5YQz/vlo0uOUgDkoIdp0fsVPa57PWaBK9ulIfxAcZumQ==
X-Received: by 2002:a17:90a:d2c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b92b40e85dmr490443a91.29.1797267821929;
        Mon, 14 Dec 2026 09:03:41 -0800 (PST)
X-Received: by 2002:a17:90a:d2c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b92b40e85dmr490420a91.29.1797267821334;
        Mon, 14 Dec 2026 09:03:41 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:41 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 4/4] wifi: ath12k: fix MLO setup failure unwind
Date: Mon, 14 Dec 2026 22:33:08 +0530
Message-ID: <20261214170308.676922-5-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX9cFfReapXIor
 dwwZQ6cWfWsQlzEEEzMkfK2XFmlHFP5qarUmxSLRX8yE4gQTwP2SnLYgBHU6GE/e/6jXpSxYl+N
 EB0miSxkEiOvzuZcUvHy80nE8qQe4ZqOLAIhiCE7fT6q3lmpH+LxcWRzwAcYjteAbMVIvJOgMf2
 Nv3RI478IAhddMWYB3d9Ly7YeXD8AjmxC7NwN5Cvfn6dlgyYqbkeUnTERLXPiCfZLyNOa76Eb6p
 OGuyMfwtpx48fW5JwoDNNOVWj4gPfewZllDTQwe84+GzHupd0vuufMhncuGz1kcPa2sK25h2kJg
 L/I9dj6c40S5P95iELdb0HgId+NF8fkyVexdNzytDXGvjcMtGoyXIcLW+IGp+GcAvcgqWWzeczL
 lzYfzeYO5klZIUunfbE4ysvYcJj9kIip9igmQYU52mKM4XVeF/jD537LTR9xX1PwTIzCgphzcXJ
 IPqu8A4JaVu3K79iDlQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b20216e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=BgPYdIiOcGAfHdBmW64A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: jPyCeZsg5eSM3kxHIBYnPbtTWJ5fY3sx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX7zk+ko0KeP8M
 PMZNNwsDzwR7KKLR0JdlmhIozANCQz4xi28eZzE+mdC2w20px4GsiRS8CxcLrnCaFOAwVH8kcxi
 IfNkY35N/dx43q28SHwZP4OR4USJ0sI=
X-Proofpoint-GUID: jPyCeZsg5eSM3kxHIBYnPbtTWJ5fY3sx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067

If MLO setup fails for a radio, the error path starts unwinding at the
previous hardware instance. This skips radios whose setup succeeded
in the current instance. It also reuses the failed radio index when
unwinding earlier instances, leaving some successful setups without
a matching teardown.

On a setup failure, tear down the successful radios preceding the
failed radio in the current hardware instance before jumping to
err_setup. Walk earlier instances in reverse order from that label
and use for_each_ar() to tear down all their radios. The iterator
initializes the radio index for each instance and matches the normal
MLO teardown traversal. Keep the original setup error and continue
attempting teardown for all previously initialized radios.

Fixes: b716a10d99a2 ("wifi: ath12k: enable MLO setup and teardown from core")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162a..9427f709684b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -15587,6 +15587,12 @@ int ath12k_mac_mlo_setup(struct ath12k_hw_group *ag)
 			ret = __ath12k_mac_mlo_setup(ar);
 			if (ret) {
 				ath12k_err(ar->ab, "failed to setup MLO: %d\n", ret);
+
+				for (j--; j >= 0; j--) {
+					ar = &ah->radio[j];
+					__ath12k_mac_mlo_teardown(ar);
+				}
+
 				goto err_setup;
 			}
 		}
@@ -15600,13 +15606,8 @@ int ath12k_mac_mlo_setup(struct ath12k_hw_group *ag)
 		if (!ah)
 			continue;
 
-		for (j = j - 1; j >= 0; j--) {
-			ar = &ah->radio[j];
-			if (!ar)
-				continue;
-
+		for_each_ar(ah, ar, j)
 			__ath12k_mac_mlo_teardown(ar);
-		}
 	}
 
 	return ret;
-- 
2.43.0

