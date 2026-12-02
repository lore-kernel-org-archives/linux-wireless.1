Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207341;
	b=4JyJ0o8wQhyUKjIeDHuQDJxIK7f+1Ilu8dbwkFZuILjcmRCc6KYG8T1mLeO0f7txYVlx
	 coOrmT9ei1TY2meqn6FuvBrJAmSftMyXIeSQ6kAZ/s60NtkQY9pwCNeRYLS32ZTQW7OAm
	 Ezjex68CQSjZ1wkaLmd480Pmkm9O6NjspikY0iiEnJKV+Wawq98BiUVbRABskQpSfwQiz
	 jSUgojBWcicgmCFX4guu6qTfGPysOqHkL2p7PHrKcBWOYLwxpkpD1nLNKms81O91YFWiq
	 ZtluUtrP+gFSYxUXIpzNRLOzjjpZHv5czaQTDOsIaOLmQZhVP1EOT8Rg+JUi6qjRqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rRdUrT2e5pCpF4ZyiOmokYnbICneEfFCD5WRW6S70oo=;
	b=4hQPm29tQjHG+zZqGmT57G7rtBtUstmT8ZPf14ps0+ertOusvoCMHXv5m71hjU43YMHL
	 2kpgKd/JwvCT928cbC3dnGZuQPBUC3PJY7rlmWAgqms7wbWJyZovoWllnJrIi8SqRTUD5
	 Fk3aO0xrNaJHTu1tqR7vi+a0eWThUZZALc6xwiAyxVMfOSjTHDkM2ofSvIjlDHT4v6kAs
	 jGq5ag/7+beaMPmVDq3gzvyb27R83QncvOpLWg/0zTwXsOhAPtLIgbG6RuzQGsTgsR5gU
	 9Ub4ktztej8+owQtKaCDDEnhfUbU72nCIkJBfU59u6RaohuUTxJxGGus6cAmb7HPjRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm5lB79T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Da17ApJ+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10C2606A680
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10C2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm5lB79T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Da17ApJ+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGvI3829943
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:28:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rRdUrT2e5pCpF4ZyiOmokYnbICneEfFCD5WRW6S70oo=; b=Xm5lB79Tvmz/K1ig
	EZiE6HuJdDij4+/hptIHTqQkwKT2ULk34goVcppBlr9ryoNb218NjNOJsBptlY2U
	R+ijyQl9pQLwjLpwPyBg07GljNI+TfEehyP3P08ElFANd/hW4vnCJUJFT1zgG+Cd
	7ch3SN0MaSwvI6R4/dWJE3sSAsgRXUF8MrAEj2NFyCSydWreC+8iC/uWXw3wFrNG
	6gfoXFosW9mlIw/Chzsc/68kvMcIUXg9fcBLok2y6qtz8jJ6hb1+1FyHXCXFTISn
	+t2OWRnFW6MPC1R//X8RmPvnOhfeBp5/z4np/cjFe+XjvaL802E6M9KWs7W0GBn3
	ADXGAw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k2ej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:28:59 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd3b9e70f88so8113163a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207338; x=1796812138; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rRdUrT2e5pCpF4ZyiOmokYnbICneEfFCD5WRW6S70oo=;
        b=Da17ApJ+b7AfTR7hek5xicajl8Z4AqF003KEye8blf51eGuvHYYHcrp43CSuUKa/T8
         ohas0zgrBTu3Tr1t/PGcW7QknAcgEFWyGfw/wGIMYqbLv7Czfd91GuMkA6nHU/qjkPxH
         T0s/sZNknqvfRMyMlJUs0GbOncbNzmeA9y7AxrwH+sfuxyyJY5nPhTiXZ3bDQCX5Knhd
         rZoS67uvQ8u4DBmfzGuBqNr0sD3iQff8F1rpXsxvIMPuDq3LCKGbVjapkAOXz/vcMvZ8
         i8zRV4tb0pRLWTss2NFYwoW4HqgalyDhM95QNphqyaLpcidpJnEdRqmXaoFjJlF7i/yi
         X99A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207338; x=1796812138;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rRdUrT2e5pCpF4ZyiOmokYnbICneEfFCD5WRW6S70oo=;
        b=GsO1FuKuHHurbxajrIheyeeXpWkvQ494YGpQ17aRQ0krnabIdD/ALKPEBp6TMbYxPL
         Vez+FyjuSCx1tN9c+Y/mmoLDtci3lOA0tdaLeqggoVL8lAlgfOgItLP1n0DoAuGPi0/4
         5mK1DXvErvxxvm5QHyd1HGuIl9De7FYNpXcMIu3GJRBN6Hhsig/NaUBOAvXNpsD89VAk
         QoVXmvtaCfotEJXUECwciKsUIF5co1UWOuW2pVJAxYEd5c5FeE7KlRCGSneX1wwj6W2j
         Z/cefRDSAdt1ZX8m0rgXVd/YmN/Kiz21oQKYqT9tC3yFMhOE2TjztKH2gHuMf3aaSX5B
         iu1Q==
X-Gm-Message-State: APuU4Z/qW37B9ry9qUoCQeSgGSE1UnUAHtDcS8fzRLXjKKsIndKzsyU4
	EsSqpz08F+K3NaHyKY1/zvte1ABxxXKqy245DaVaEtsjxc1ZuyMqfQ19IxBnHpOXuWn+cGEMIPG
	zQkvvTo9hNStmbfax/fixwgCuyyelUAQ5knYj+WPH9SiUNqj62PcXYTWN7yzCTv8kmyh3
X-Gm-Gg: AZFdTZdLb1ZQHh6oTOE5LqMXlyyCYSaJDWVQny7MM3kPUcLBaE9oxLuqWu9qFiItB7O
	SccoJbvk7ktY7ZVxHSPUz4N2kmsPOFwW7EAnIHkHW+h9TpNargQ0g9aqOdM79btbDRK/k/9Luha
	NU0z+8l/ea/v1a4FQXc5k8k0Ye5jvfAJ8RzxZCP90qigN/sVuVLilN2WcYg8KaWfe8GaGInh8TK
	y5R6ScckIqIqFRC25OxPPPWcRv15wuFTPYR5x1bdrkQcpZ36j6yBHLzDH07k22nDfaSHpZw9GR1
	0Wxui2DNVoOsJ9xWSpB4+GtBgwnbjy7SEiymxFUtHIH72Y1xaDrJ1LH4AtzErgE5tqvUvitzcYN
	y/+cJXnfY4Cc9EvHSmg96TxdFNCwkse1E74x76j/rEfGCCcKhge6zrWp92/O8Dx1kn2r2pE64Ie
	DxBzJWFfhh7jPMYdCQJ7Wvwh1fMurXBGRuOFBdGzstDvqspy/Bikvf8Aeb7B0OMaslUFLS/k4=
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr47639004637.36.1796207338156;
        Wed, 02 Dec 2026 02:28:58 -0800 (PST)
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr47638976637.36.1796207337670;
        Wed, 02 Dec 2026 02:28:57 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:57 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:06 +0530
Subject: [PATCH wireless-next v5 11/19] wifi: nl80211/cfg80211: define API
 to notify ST Drain completion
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
Message-Id: <20261202-smd-v5-11-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: Y6ZJPiAQFFgOvAgH-kqk1KgTjwO2nFOb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX3r6yR14a1CU3
 IkDAvyFrKxJ0sbx+H/If9aYjr4+qO8wgS2DrkQqQ829896VBHbOiZQ8Rt4Fcp6venvhBOfCK6yr
 v8GTLxX9z7lsZKU0mByca/U2pD1Etng=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0ff2eb cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Cpox9tfc_6GxUX4H5cEA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: Y6ZJPiAQFFgOvAgH-kqk1KgTjwO2nFOb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX362628Tau3Uy
 B3lgEJ5uKzikZP79HxPTa2XKaU+ZzCPDgu5otPObHGEkUwjP/8LkpdLeHYK9bJ1SuQIR6CQ5UON
 VRMufihQ61yEFyvae9lDe7SfUk4zMwYRHlkpwAd71SIZq+0ssPJtSHLWWanApPXAFrcqr3MahWa
 J8d7AClx1yx5EXrj0ajMBP0rtE26yEdInwZeA4d0XIUa3+v6dpK/a3sKWrIZF2yHRrde7kDQn4W
 W3LM7H3hEv83M82wVpRIEFyQJpvFCBLLH86FQC3k/0+sB7/1MXaq3FCG/gwjfST/tcQCXwQbrUp
 zd3Dwvtarz9kiWlnL9j9A4+Q7HUoGIiBRTV6JEEnjMLljP8nxwyS7A3TEGo8zty4ZofrwPBvzoa
 KYiO91x6Kan2t0l8hhKOGm4Eeby+oioO5Uwbv6ivAOI5Y/5hEjGK1rOwY4HQ8GlsycRTnpHV4eF
 ZFcC7PA6mZ3Pf/G+nJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

The non-AP MLD that has started transitioning to the target AP MLD (ST
Execution) from the current AP MLD will be in downlink draining until
the Nominal Maximum DL Draining Period Duration field advertised in the
ST Execution Response frame.

But if the AP MLD has completed draining the packets before the draining
period completion, the draining can be terminated early. Add APIs for
the drivers to send this completion event to userspace to perform the
necessary clean-ups.

Suggested-by: Rohan Dutta <drohan@qti.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  9 +++++++++
 include/uapi/linux/nl80211.h | 11 +++++++++++
 net/wireless/nl80211.c       | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 53 insertions(+)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index f07b7064dcb1..c77de0205af3 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -11542,4 +11542,13 @@ cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
 				const u8 *sta_addr,
 				struct cfg80211_smd_transition_info *st_info);
 
+/*
+ * cfg80211_notify_st_drain_completion - notify userspace about downlink drain
+ *	early termination.
+ * @wdev: wireless device corresponding to the AP MLD
+ * @sta_addr: non-AP MLD address for which DL draining is being terminated
+ */
+void cfg80211_notify_st_drain_completion(struct wireless_dev *wdev,
+					 const u8 *sta_addr);
+
 #endif /* __NET_CFG80211_H */
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 0e59769161dc..2f30a1e3cb04 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -442,6 +442,12 @@
  * AP MLD can request the context from the driver on the target's behalf using
  * %NL80211_CMD_GET_ST_CTX and the response can be reported back using
  * %NL80211_CMD_ST_CTX_EVENT.
+ *
+ * The current AP MLD, after successful execution of the non-AP MLD with the
+ * target AP MLD, can continue to drain the buffered packets if a non-zero
+ * Nominal Maximum DL Draining Period Duration has been sent in the ST Execution
+ * Response. Drivers, however, can terminate draining early using the
+ * %NL80211_CMD_ST_DRAIN_COMPLETION_EVENT event.
  */
 
 /**
@@ -1614,6 +1620,10 @@
  *	(requested via %NL80211_CMD_GET_ST_CTX) to userspace. It carries
  *	%NL80211_ATTR_MLD_ADDR, %NL80211_ATTR_ST_CTX_TYPE, and
  *	%NL80211_ATTR_ST_CTX.
+ * @NL80211_CMD_ST_DRAIN_COMPLETION_EVENT: Event indicating to userspace that
+ *	the Downlink Drain for the station, identified by
+ *	%NL80211_ATTR_MLD_ADDR, has been terminated early by the driver.
+ *	Userspace can remove the station upon this event.
  *
  * @NL80211_CMD_MAX: highest used command number
  * @__NL80211_CMD_AFTER_LAST: internal use
@@ -1905,6 +1915,7 @@ enum nl80211_commands {
 	NL80211_CMD_SET_ST_CTX,
 	NL80211_CMD_GET_ST_CTX,
 	NL80211_CMD_ST_CTX_EVENT,
+	NL80211_CMD_ST_DRAIN_COMPLETION_EVENT,
 
 	/* add new commands above here */
 
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index ae54b96bc573..d3dccf932b5d 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -25377,6 +25377,39 @@ cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
 }
 EXPORT_SYMBOL(cfg80211_notify_get_st_ctx_done);
 
+void cfg80211_notify_st_drain_completion(struct wireless_dev *wdev,
+					 const u8 *sta_addr)
+{
+	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wdev->wiphy);
+	struct net_device *dev = wdev->netdev;
+	struct sk_buff *msg;
+	void *hdr;
+
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_ATOMIC);
+	if (!msg)
+		return;
+
+	hdr = nl80211hdr_put(msg, 0, 0, 0,
+			     NL80211_CMD_ST_DRAIN_COMPLETION_EVENT);
+	if (!hdr)
+		goto nla_put_failure;
+
+	if (nla_put_u32(msg, NL80211_ATTR_WIPHY, rdev->wiphy_idx) ||
+	    nla_put_u32(msg, NL80211_ATTR_IFINDEX, dev->ifindex) ||
+	    nla_put(msg, NL80211_ATTR_MLD_ADDR, ETH_ALEN, sta_addr))
+		goto nla_put_failure;
+
+	genlmsg_end(msg, hdr);
+
+	genlmsg_multicast_netns(&nl80211_fam, wiphy_net(&rdev->wiphy), msg, 0,
+				NL80211_MCGRP_MLME, GFP_ATOMIC);
+	return;
+
+nla_put_failure:
+	nlmsg_free(msg);
+}
+EXPORT_SYMBOL(cfg80211_notify_st_drain_completion);
+
 /* initialisation/exit functions */
 
 int __init nl80211_init(void)

-- 
2.34.1

