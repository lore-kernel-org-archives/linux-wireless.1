Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332886;
	b=z6dML2bEhjLA/3tOwy37BW8G0wdP+6WXqM0YaZylWOkCDUA4qc+ea24me1RjXcuFOozu
	 xGz4YlqwhOsg6CyI0qQemhC4kwxoSgi8U2Wm83PqOi4iFR8AG2t9JTSZXie/DjXL49GnT
	 hlsGOyJj+oVJbd5pQtj1KxJo6FbOCPAPRBVPRSvp3DZRlzXwzkaQsyk6GC+LRokE8Qfey
	 YlwClxd8fmsomfd+zMcbFC0F4XLIbFjxov6ge/25i/Iq9Y/SsXtlq1Pw/UH15q5rD8joD
	 2wumpz9QTMPTGolsuhcVSe5qh9u+Iz34jpA91tVmU7gG/+W54eGBDsu0hY/pPX+MfnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Change-ID:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SPIpwLjInxh0c1QCiRk6kmLZJKLD7qiOHt0NXeisxDQ=;
	b=MQnBBDR6DdDnvTkRTPZ8qUaEWA5DNEgdWTLf9VDtV4M7pbw4E4uMXf4tEg2jgHrzYikM
	 yg51Ubl9xmO9SvBpqSaZ452u/vo8mBGhDKEaMnYMe4acGVY74yF+nnKf4HgBhtYNn3/zK
	 I4fR8onVLmWh3cVk9MoSlokX44u/GvXUD5l9T3DF+Qmc5LaVeHf17XqmocWuL+oFik4C2
	 xqN2volU4kycuF0lPAdv0mx1J8ORVBBf7w3sGk9kbRxw8s1kZxQ5yILnkvpg04TzIErEO
	 HgJYrs1VxqCNwXrRGDFqO8kBkiKkMTVywYRccSlWoQc3Rlm/OCF77obR4/61dangZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WWtOAo+O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MYnDUFq/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74081606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 11:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74081606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WWtOAo+O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MYnDUFq/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAIKoB4029583
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 11:08:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SPIpwLjInxh0c1QCiRk6km
	LZJKLD7qiOHt0NXeisxDQ=; b=WWtOAo+OldNAzqstTFFXUU9PRnsC8+mE5C/JZ0
	lDYLrg9MZhU/EjJlAUQtOXy2Jgj1bYdU1YSjalIXhEPDoxUM15gnDKDj6sH/PFYR
	nL72D1ni8Qp/d/C7B3bBd/2gvSjgJBPVq8l2XrJNxqi+E/d8hWtQCVFhlZ85hk/o
	RLs+07D6yRIG+252ocySEyySeQsG3+P2w7XSQFfTsXDK1+NRnFgK76PVmIgp7tO2
	hbJDu3Ex4L8oDdWT68aGv4g2VeDeReUuzV/hED6pXt7xsaMiTwUQVq++s0vztLW9
	3j3QTiEXgFH0Z6+TV+vytzjOaIIHFZRCOa3lDLXUyLPIuQdA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09ec7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 11:08:05 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e798e36558so501177b3a.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 03:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332885; x=1797937685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPIpwLjInxh0c1QCiRk6kmLZJKLD7qiOHt0NXeisxDQ=;
        b=MYnDUFq/nykgQarFW3rVz3A33dZPpU2RmBRpBopcl+44aBCVED99mYMQLsOkTNkBkJ
         FHZWe4eKc7rnkKTcvIhVQ9YDYObG6gkQih7katJgb6XIxzhkHtDPADj0PBqUKoVn4tPE
         U0jzHtU+DMzVDWxmT3fT868glpb7680PJMQotvp1XwolZsOD3vkUCPSJdcK+p+V8T7qB
         t2uFagenx7SCvuKstirCIOmKkr8MbilIxHM4m66wdC/qchzdx7wn0zTeDyu72uG1vMHu
         6mWgYCdlsJxA87UYcn6nqlku7btd9WLWWi+kCjTNQ1QBZOxQf2lNRlC5vGqB5Uc2tegE
         HC1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332885; x=1797937685;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SPIpwLjInxh0c1QCiRk6kmLZJKLD7qiOHt0NXeisxDQ=;
        b=0q3pJgVycJz+IduWKS/Zj8H0KI0rA6MW4kLGu/CHZKc5s8Ks+/H4VZN1QtQWAuOWbx
         ljbWMSdhA8sUwcIcrnkXAsmhvOyMTDS2HFnb/iyJYsdXixh0xdUDDQOe6j732xTx7OiJ
         MYbA9yRIV/VK1EPXaZvsgeU9N2lqAyzoxXkrlHOfDqgtiOsl+kkOy1dmq1rAn0fk8vpK
         tGtlxgrDFvU6Vnmop0TN9/sM2VG4+Bz2hArrvhU/Vj2frLEs+od2aAwBRi8D5Y0fyKaE
         hzhLaplf26YsEwiEBlZHx+dXY0hxeZ6RlJ7dawLu8wPZ05tSe7xsq0VTsMM9SZ73k+1b
         5bkw==
X-Gm-Message-State: AB4q+uGQF7o3YtVXGjYPlQZNjYdRY2Qu9T711NxGqcobA9kkku9bWDtB
	DiBYC8smCGWXwlDreuiPresD7WBGm4iQf6xXFXAUtSVmEUlCZeFoHCmSMTDKKFcifwxt140bhz8
	L506bmdeZaryv5xasCU/SjvWc8bbL5TVsysN3+cRSZ9XD5ekrEShIw4LvV2Wlls3ilcznjQ==
X-Gm-Gg: AZFdTZf4+BtjkC235uLnzHV6eQjIYuxu/z0DolWNvkKC49ktwMt3egP4FJtWaarUdhw
	ge1XPe/gUaWJTIeKs6KytHGg5N9aZlUKhfeu752+0xnoDWyVimShMG81IkY3Te1gofnUm7i6NGU
	ka+/6tqlFQUoWu3qugCNKvQQEBTBJuiaKxf3e9fpB3uH/0EigHNj1kKTxATyP8zkUf7QDNzSNpI
	nOoauXcjO4jPBxzatJa1l8RMun9fkNDYxPlEjpA9qNe3LqigARrP3phShJMKN+WmTr18ADKd/ey
	0LVCw40fs+ZEgnHcSyixsEv1ItGnCyuNXidq12KtLqDX0SeJoChST4h8T4GLCGsA22EbuDZE7oA
	f9lMtWs6hIrLMKAfaNCcNe39PZbxZS/oGfUswe6F2NenwjJWjQSuXXeNYrk+8vgUtR3h8SqpHat
	Puiu4WwBHGjyW1
X-Received: by 2002:a05:6a00:1891:b0:8e0:e9e6:6365 with SMTP id d2e1a72fcca58-8ef3a1a8060mr1209524b3a.2.1797332884520;
        Tue, 15 Dec 2026 03:08:04 -0800 (PST)
X-Received: by 2002:a05:6a00:1891:b0:8e0:e9e6:6365 with SMTP id d2e1a72fcca58-8ef3a1a8060mr1209484b3a.2.1797332883539;
        Tue, 15 Dec 2026 03:08:03 -0800 (PST)
Received: from hu-jayshukl-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm1708182b3a.33.2026.12.15.03.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:08:03 -0800 (PST)
From: Jay Shukla <jay.shukla@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, benjamin.berg@intel.com
Subject: [PATCH wireless-next] wifi: nl80211: handle CIP in connect path
Date: Tue, 15 Dec 2026 16:37:40 +0530
Message-ID: <20261215-b4-cip-connect-v1-1-d2e5043f03eb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261215-b4-cip-connect-4bf3b14bf2c8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX2jsztC0AYRwf
 BsraJoKha+k1Kn0AEbULlh6rJCSp5l84VuYJT6KKB4ZVvCnYYCyXLlikeaWAmZlQc84dPnypPP9
 uZ+d805y/vvalscVegRXrvQn/dZAPH+hTRIg1tGikGTIwPqLNuNhnmP2I1C8oXh4z/EVyISWmX9
 JYBjrfYkCagsGTZ7TF/PH4odjjLfVXbZxM7E516AM6p5owL48L7D6Z0ZtFG1TN7T/vXusLFUwpz
 qcdlTJOlI9XvAnlP1POJL2cTO9P61amsVNaOWReMEMinhI/QvcYRXPe1mznxGN5J7DP1cS3DecK
 1RsicM0gtawCjz0B/eSoMJeWyTFZjuuri3POzNblg104XJ7kO8KpPeLnPEDp94S/2DM9KcOhTnl
 1My15n+EdW+2ESrMaormr0NsxfAcJpoSxlTr4tMsAckSrLdxhlW0xI+9QlvsH73OxHTA57yFPRj
 zNhwrKRmCb/uT0IbsIw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211f95 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=HIZ8Opb7rYDmyKTeCz4A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXyDg6Rv6wUPFr
 OX8pvP6pW2sIoYIc4PIaEF1VB/4mSHTwZZe6spQsOgVpLlwov2C0X2WRUJKLBEEq/nYq3PnhHX3
 7MeE3qiUAC1RGLusSClKj+TQQahyr28=
X-Proofpoint-ORIG-GUID: V2_pGPS_nrgNZmwNh3aZ99tP5afrLAOr
X-Proofpoint-GUID: V2_pGPS_nrgNZmwNh3aZ99tP5afrLAOr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

Commit 3191dfbf0779 ("wifi: cfg80211: add Control Integrity Protocol
(CIP) APIs") added NL80211_ATTR_ASSOC_CIP for NL80211_CMD_ASSOCIATE, but
nl80211_connect() does not handle the attribute. As a result, userspace
cannot request CIP through the normal connect path: cfg80211 leaves
ASSOC_REQ_CIP clear, and the driver does not receive the request.

Handle NL80211_ATTR_ASSOC_CIP in nl80211_connect(), validating that CIP
is supported for the interface before setting ASSOC_REQ_CIP, as the
associate path does. Connection keys may already have been parsed by
this point, so free them with kfree_sensitive() if validation fails.

Signed-off-by: Jay Shukla <jay.shukla@oss.qualcomm.com>
---
 net/wireless/nl80211.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 8a5c9dd9d0db..56ac13eaeb18 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -14691,6 +14691,15 @@ static int nl80211_connect(struct sk_buff *skb, struct genl_info *info)
 	if (nla_get_flag(info->attrs[NL80211_ATTR_DISABLE_UHR]))
 		connect.flags |= ASSOC_REQ_DISABLE_UHR;
 
+	if (nla_get_flag(info->attrs[NL80211_ATTR_ASSOC_CIP])) {
+		if (!cfg80211_cigtk_supported(dev->ieee80211_ptr, info)) {
+			kfree_sensitive(connkeys);
+			return -EINVAL;
+		}
+
+		connect.flags |= ASSOC_REQ_CIP;
+	}
+
 	if (info->attrs[NL80211_ATTR_VHT_CAPABILITY_MASK])
 		memcpy(&connect.vht_capa_mask,
 		       nla_data(info->attrs[NL80211_ATTR_VHT_CAPABILITY_MASK]),

---
base-commit: cf8d283d5db69d013f68d308a08494e48075f6a6
change-id: 20261215-b4-cip-connect-4bf3b14bf2c8

Best regards,
--  
Jay Shukla <jay.shukla@oss.qualcomm.com>
