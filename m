Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400179;
	b=yjCpFXSyiTlM6rziLfSm2aj+DN4gbhSfJlsjeMBIvKH+JIsI8Ao5+cYnvkjLPcZ50aa7
	 cIfmwYXZwzlSLczGcUczkCmWhXrOVjP+oA+HqHibfb6t4XH8l2Vs4u7k9eyv7x6DeHGQ0
	 pAtcedIR29OedK6KfZpBlTdNMWcA96dh9Nm6h+STdI2VfRgU3HDeM0aQ3h92UPN2Qymof
	 C1O6bxre/VFtKTf3CjIX9vV+m/Xg2kA/r8Jd16k9oAbOJVyRkMtQwQLDp3EElQaAA/gO6
	 obB4kW4nV9eeBCnpzn/2kjMjxjF8vX6fqqEU9/c1ZmqeS/oDzepeBYFkLgWvdAhZpIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Kxf5ogwyESpq7DJ75e9rVLFXANle6/KzCJcW4GsBJ/0=;
	b=lqFFFFCWNDOeWkQTmTJ/hNkjvTfoWc9FKR924eCKoeVOurXOS6RPxKRMrcRda9goRCyU
	 I16kvvgEpk7SftCGvEZjU6qK1VofrbVSEobaBDkL+Ubj31D8AiYUy7ar4qRdBqJZgxfDe
	 s7EIMoTHdm/d6ZZ55h6qESooxYIwAuMwQjdkyYunn5+lnJqoKoOpQO9eyl+Imh7EkOJKi
	 /o8r6kgQKN8KysjQj0gvR7ufcARTBrzGXEve6rKtkbyYArmYNvw0Ru71DLof3QvPSonr0
	 2Uao+m4rb0cY5F5nWvw8+o19z2EEHt112yMWG5Xg1SdPEsDWEmrFP+CgYaRHtwcdIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ai3ElCxG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANlLN9+o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D9D606A333
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 16:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D9D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ai3ElCxG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANlLN9+o
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQxYq2725990
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 16:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Kxf5ogwyESpq7DJ75e9rVL
	FXANle6/KzCJcW4GsBJ/0=; b=ai3ElCxGsMhxQ8zkxLOkSjJaAEevNe/chFzvfG
	UT0DzXJwvgUhgEoa7Ji7o8cVbNMNjwou5ivp1usShRqX5k44wEsqAJCOFQh+YGtN
	5vxzigAAr8xzLgzJiu3zHY0R8XOzty4wpyxWUz2lpI4S/jSqCsfOHjr3/B6lO8YJ
	uvJiClxeoHm97H+s2XUkr4uI0DNgPWZ+MogpIx3rIcRjXX9ueI/zTQkyL/J/rtf6
	BAyu+x1B2dXn9eCRsBsk7YnlM6ALbI19nIvxkKw/b6Lqo8mU22nkdq9t5W66g9BO
	jEWvuBZJP7L2aU5WVbo1hWdwFB17IOKtNNHUsTs+NBiospIQ==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nhyrn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 16:02:57 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-677c4ca22c5so1724014d50.3
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 08:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400177; x=1797004977; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Kxf5ogwyESpq7DJ75e9rVLFXANle6/KzCJcW4GsBJ/0=;
        b=ANlLN9+opHOWJWI9TmeLIOx+L1HWUvr+JrwV/nLURYlnAmb/cF5jQtGpDxvLHy2b4A
         PM34vm0dOOlbhkc8knwrtHMZyE5VzpPcxEgzm6gWhqZgA/Ls7fPrutAINYXfLwDg1QgC
         pH5adSs6e/zlVtMs1zDLop5EhkEXv6hjXJk7hEWq8cLnXtW/PCmV/ftTdyXMexHSuK4A
         JvwArzSkRep1VAJZbadUyg90Ws72Av0MTB4d6uEayynp7q5diUV5wLD88t6STLwgrAlj
         sy3saPCJeUBANq4eylsf45Q83utxwjAIBO2m5F+R49mQLsCrQ1jA53hjLUwbS64cRwzG
         x+FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400177; x=1797004977;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kxf5ogwyESpq7DJ75e9rVLFXANle6/KzCJcW4GsBJ/0=;
        b=eTk3nJWyC5+2OwVlzLjDNFrNpDvLf1Ibl+SFE2Hlo7MxcCXeKlOWycSnA7cFzbK7pR
         iDZ2MEuDLpKuIcAJAVijl6a5pZVzgRA6PWvKOqScpBJBlc6k0vkuwOIzelndF3vAJEX0
         bMNcYg+K5Xf3syf8+16bdcGtfNeQYChkKTlB5ZlkELwUHos/y9Un1R+EpaKY43QxbPHs
         3ZgEVmvtcuma3MGM+OOwY4nkHxFvm5zFPIg1kV5wmCS/kfdx5o7msC+fiG+5e6nr4B9/
         NgDcM+qdwW9NPGsmscozXoTLx2nm+eYDY61rt65EmO4l/h9S1cdF/ifUwE9DX57x7RkR
         eyuw==
X-Gm-Message-State: AB4q+uG4yMjC68pMYTy+4K0r7I9/vXZemxv0CZDelmi4USFVG28DK+rs
	ZlSsqvUphJwd6EWj/ie1RiDKo9CwjfFKUt2/8J4sjLPIQ/l7znmjxNIIehELPf0Qo2vcxln+Kab
	G90fI8jcCGkPWj4p+glTrYFcBhV6qWzd3jW3oy81mzAcRS9QDDaK5FS788PGW4fKYkj5cOg==
X-Gm-Gg: AZFdTZcqM3muNf6qMZvspn3tQGX0aRAkJKpbILUvM2f7sANxaTZF+KW8ZBsFG2m3xIZ
	8hdse8668CQZy0rXEwW9QH8nLW7LiWLVQ0hGvfPYuL9F5hUJ/n6ofroFql0Qpq5zM1Wf2k0pqZS
	4jw0E9BAUOiuVj2qP0pdepVJlBxD9CYKdH3cAacuPC15Qt3OTtODDGUelDggJHeV02jOjFDs0ql
	61APkccX8168aVAOnDNCZu2KnFNLaFllXpA8CWrIFerFe4hQlJ6vCT+2E3sESqX9wOhODWKmLRy
	UPc7LweS/z6KrGd279O2mnuvcXN9iBFZ8w4ivT1HIm6vM9jAoYTowfga7BVIBCF13MBjJMAiZhn
	g9HPNkd37Mf+H/k+dInE6GrivoNgOdi3Tj9QCaTasMoiNkHYzvq+lHf98GZHYEEI=
X-Received: by 2002:a05:690e:11cc:b0:679:a252:70e7 with SMTP id 956f58d0204a3-67f6ec4b3b0mr1270011d50.22.1796400176458;
        Fri, 04 Dec 2026 08:02:56 -0800 (PST)
X-Received: by 2002:a05:690e:11cc:b0:679:a252:70e7 with SMTP id 956f58d0204a3-67f6ec4b3b0mr1269685d50.22.1796400173080;
        Fri, 04 Dec 2026 08:02:53 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm177091715e9.13.2026.12.04.08.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:52 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH ath-next v3 0/4] wifi: ath12k: rely on ieee80211_rx_list()
 to send rx packets to mac80211
Date: Fri, 04 Dec 2026 17:02:35 +0100
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNQQrCMBBA0auEWXckk2qIXXkPcRGTqQ22jSY1V
 KR3F4rgRtcf3n9B5hQ4QyNekLiEHOIIjagrAa6z44UxeGgEKKk0SSK0U0fqimlGW2LwmNj2fXS
 onXHnmmtFegeVgFviNsyrfAQ7dTjyPMGpEtCFPMX0XJeF1v7R9V+9EEqUjrXz+733u/YQc97cH
 7Z3cRg2Lg4rXdSXI6r/cwolbrUno1ujjTn/4JZleQMa38AIHgEAAA==
X-Change-ID: 20261011-ath12k-rx-avoid-realloc-6c8cb3e32165
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: 1sbwmZE6R91xJfGt7Q45hHEpEr64w59a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX9xcfKt0HFJms
 /rn2RCqPZP1Cgi759phjpT4kF6U9WXvAD54La/+XQ4kHQdfnUGF1OQddFZSI6WrOWAjQtlSvXo8
 1HWeiaMu4IvKJei9pC3IVAAdFylxNw0=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12e431 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TPqliz6P2RGULaa1akoA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfXyuVZJgR3/FIw
 s8eYIkpME7QM1PvWw6EPbLfA5tmqeuHPdmCWmmiVtFV0HAv+ppmN7JmLlu3Drsibm+VfUA5I6eC
 5wB8WHLJE29UZlIcKMKWzvIcdDmO/P23CzISo4Oup+TEFGEdpzfqXKuRZCa2YCk05jjMEpVeynz
 dnE+JPVP8XYwS7zAKkruDu786/fcRrx0BUtjuZ2X7NN9pPYuBIzO27Cz+3iSsPkMuVwtLM5OGoz
 uxZUWz/n3yJqxqMkgVs70VP8AC8EWEYBiiZKxQgyNbqYAVvsr2ViIMwwdW7rSvOEJKx73ylcSIO
 oYrHb2C9euSEBcwxtxAF5/khts11Fx7JYD7ce8Xihi+WOaU6mh98Ph0znXnkJLCbbeIs+nki00j
 EzOha1iojx43cufTNuN3fMjLXQ5qmp7Uxk9xOo3fo+Dj1eH35fVPp5ONKM2lvdDlrU1m8nDRs97
 vjo3VLThoShkY+L1uCw==
X-Proofpoint-GUID: 1sbwmZE6R91xJfGt7Q45hHEpEr64w59a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040063

Rework the receive path to collect processed frames on a list and
deliver them to mac80211 as a batch with ieee80211_rx_list(), feeding
the result to napi_gro_receive() at the end of the NAPI poll.

---
Changes in v3:
- Move defrag code in ath12k_wifi7_dp_rx_msdu_coalesce().
- Link to v2: https://lore.kernel.org/r/20261113-ath12k-rx-avoid-realloc-v2-0-46d186f8688b@oss.qualcomm.com

Changes in v2:
- Check skb length before running skb_trim().
- Move MICHAEL_MIC_LEN fix in a dedicated patch.
- Link to v1: https://lore.kernel.org/r/20261016-ath12k-rx-avoid-realloc-v1-0-0ce6cd99dd5f@oss.qualcomm.com

---
Lorenzo Bianconi (4):
      wifi: ath12k: validate RX frame length before undecapsulation
      wifi: ath12k: use MICHAEL_MIC_LEN for the TKIP Michael MIC
      wifi: ath12k: rely on pskb_trim() to trim the received skb
      wifi: ath12k: use ieee80211_rx_list() to deliver packets to mac80211

 drivers/net/wireless/ath/ath12k/dp_rx.c       | 113 +++++++----
 drivers/net/wireless/ath/ath12k/dp_rx.h       |  10 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 269 ++++++++++++++------------
 3 files changed, 231 insertions(+), 161 deletions(-)
---
base-commit: 22fcab4cdf8e8dba61b7e601046cff2c67f2c075
change-id: 20261011-ath12k-rx-avoid-realloc-6c8cb3e32165

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

