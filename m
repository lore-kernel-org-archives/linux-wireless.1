Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207347;
	b=reQJ+8u+oR968d8FGkkWP2mYaJniMJ95SoJAYW34o2a/is42moGm9pZOOrbWqeT3Oe1K
	 IRpZU0zB/nR0KCn5Sgz/CAz7r3ygOgI8XUJOmgpSrVtfdxX+uXUshVeP5WB9zRN6iyECK
	 uEsvVsaweMLYbquzfOMEwKwBVrKGdmM+quUgt74fE5nIWC2WVLAoS33ijf5tROY0bw93x
	 5zA5UtlESg74hblcIuhhKO4lb1jUfwFx9FNfTiU7k3YWT74IJ7UXmzPVgxNSio7mRYeLf
	 QfGG6RhtoiG4WIxfCE9wvlu+XNXmwpyhwdzv8lD7GFC8dZgIAn5CrjRFH7QKxcVAlBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NkrzmEkAHq20EuRRUrKrlZyfF4WbhgXictoe8bLCbvg=;
	b=CEh4oQe8Biyu0JzhP6+LXhVIx6swJ8pawBqEOy0mTWFooSvFxX+3Rg3cH1WGVwz+6yl9
	 3asfwLMhpS2BAhBLAZ1T362gM9+1zOqTsszticPJBUyMSyTbDNBeDLfX5PFEDCPbhiPoo
	 +tSyxCqhTrdbFNjOxycF3yEyHL/4bs0BHI3FGZfOp0yFPyN1CZpo3Slue6FAaZJUy2t+X
	 4lmhCUnaLZf/6mnosb55VSeqLkeq6htvcCRBirhyDK75wy8VaD8iUKEMF4hODE+TXXwzM
	 LCMvyEncsNCU+Is8Q4G3HuQ+ZsJG8pZLU20nlY3pGNlDuRcxEbP2PrgfbmShfdyngEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIOoIqW2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QrcaNBVz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEB3606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DEB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIOoIqW2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QrcaNBVz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRaC4111165
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:29:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NkrzmEkAHq20EuRRUrKrlZyfF4WbhgXictoe8bLCbvg=; b=IIOoIqW2q509Zyo/
	Go09oena2GteWanrI/sPlKOVo5BKXac+zjw9lJcZEDCAbAV8zTIm6AWGCzMx/l3T
	PqQlQZWJgajfZhgMPyeEeqRojLLcnWjsRjraN2HJveQaUQR0r+vPQW+qQ7p+agaU
	x5+zUZykwGauaxZMHnMVwf4gnWAlfngdbETSdnBoSJxNieKqdwpml0MPEW9OAzVw
	2I/XRbBRK7/ftn2iAhx9FYIUtVkaI5ieGzXwosX9Q4wAWYnu//Ywvxwe6TilpOLQ
	Lc3bawcRKBXUWXBWr+gWPGvWWIz07ApnqTFUuefy5opIDokIb3nMpHN9GHgs4uDw
	sj0kbw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vku60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:29:05 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so7738561a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207345; x=1796812145; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkrzmEkAHq20EuRRUrKrlZyfF4WbhgXictoe8bLCbvg=;
        b=QrcaNBVza5Ve/YMgNchbHdJ61BTqdL2J1a4/jGEw4WMT/IZlECqf9VpvESR6CcZ9Kn
         /KiGk+l01aILDXbjexJGzb2sg1GHNk/IBhEzaQZTrwz06AZPYcK2C0LIFIviLLqhPRu8
         N+3JsbWR66+GABA9wpKyKq5yN2+i72UkdQlEb8fS9PwTQoqNlXyOWsyour93FMZGLNte
         2jtbrbRHOumlJzfnvZKJxFiVR9gn6Y1lWX19j1GhqbSUVUCXtRu5UjWJfNZYmBRVgdhC
         ygcBJY5zQeemijPRSd30YhplfiaXnazYe8E2WhkKkAfeqzcFZBkJDBYRuAZUT1xOF1Ri
         98gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207345; x=1796812145;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NkrzmEkAHq20EuRRUrKrlZyfF4WbhgXictoe8bLCbvg=;
        b=2ayYtlf6p0CDJTseM3Cmsb3XfYE/hAvz5Cjkk4tWrOPhnJDlD/49CsRkSZWRTVhG9s
         +jSgdLCGBMlj4Y3SGgU9O2UcuV66Fv/63kxg6/e/oTWYUSdwqkqQ4WyZqEsQ+fNfwtU2
         S9DSzMc9TXCp9fyJ4IXD7qlINcXkBJPluyl0h7Ft9a4dzgXE22PBDice7ehyWPp3LjM3
         EfbeCGubjyw4YvRxbTkvYjLJIrW6SpojhTgkPrTtZvG8Tb+0Q/T87sjrTdRmiGS0/FIa
         BjaI7RylVqKXdr3ja520lHOcTVC1WyLSvA69cj52tXFE9KHetcke+6WCygZhOwsHnNdh
         M7Yg==
X-Gm-Message-State: APuU4Z/pgCBmF/c8WkLnHyoCRdTjp18U95+fKU0KZe7DUMIgYkIamAr4
	xElMdqIsy11FBvBVNXyeafsRAM9xYvTzRqqNecHa5WufyKvRPoUC8Od9+CMTCuGjHZQ/uKrPG4q
	lPYpvFa8XkU9/I7aaX5do5p/kypu5pHOBXXeHRMlBx5oAE8ff3230ha45x362CA1MAB96
X-Gm-Gg: AZFdTZcjhiXrVWt/Y9VHUZnyWBUMsCNuefLy7psFkQLEGwDfmvx2AIpQAJM81eP1Spj
	iHl5EAdU0nbxTLyIIu/9eTv4JSPeWjhzy4Cy/EjrrkgHOWQ7GSd5wk1Wkq+zau0L6y7BXNg1IDk
	cFoPf9Y9NSl81Q5u0AhszTP8j76IC/HAirEFX2tZPmEyZGvqOwi5aepwnXb/9Gcg9KkS+UJH+OX
	qQgd5S/gE/owNwJnWngjd5arejd30CBhhkIJhqzlPPWJUb0t5NsVA7JUCyN8VNzp3CY21qMt/0P
	xF8SZSjC4fqjZG5okqXMiZzDbMZpd2ueDObyGAUaK56RDiGcpdMfaQusTyVtdt+wyq0NAlPKbWi
	IUs9NtoZvwrns6Kmri1KRsqNKO3OkKbpi3UdoMQB8OtKQJUSRSrkkUANEK+AaSGyq/REp7KwBIW
	ll5as8Y8Z+ggXp0GEcxnuXNROY71Rl3r0EwaN7jV9Pb9IIUn0eiOTUV8gL4Op/1vWc7RUG0Ck=
X-Received: by 2002:a05:6a21:918f:b0:3e1:bb25:126b with SMTP id adf61e73a8af0-4014db580b0mr52528414637.36.1796207345120;
        Wed, 02 Dec 2026 02:29:05 -0800 (PST)
X-Received: by 2002:a05:6a21:918f:b0:3e1:bb25:126b with SMTP id adf61e73a8af0-4014db580b0mr52528386637.36.1796207344641;
        Wed, 02 Dec 2026 02:29:04 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:04 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:09 +0530
Subject: [PATCH wireless-next v5 14/19] wifi: mac80211: filter uplink and
 downlink frames based on ST states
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
Message-Id: <20261202-smd-v5-14-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX+GDLRbpZd45s
 sZyHi+7LVaTrbNoPDx4A3nWkNE2GuWIqX5Tqzb/VbnTC9uPmPqM8SY/FMimvpZDq1XgSNPTiIcp
 vwGbItimGFSdg6fS4N3wfuE7WIDKV8Qx1dTfQdoa9ckRlTyWh4USogjrV5ibFb2OhsUYsm6yvmy
 ToIkc3kLYw1ekc0IN0J0O+/7UVorKg5cIeRy6h2+9xBCFT52NmLIXFuw0/2Tu6RiFQnJwmMWJkw
 AJYl8UAQt05FxLOuiPxlyCxKiQtV35mf4luZky7TaMir44iZbyp1JJjf5GLX7JaL8rmUEJo8H/h
 hRFrVWLRAb0T+gD8WRp+HkkmIT6053Flrb4vMuwQbgzWcF/xaevbrn8ZsiVVTF3JQ2FRxl6f3HK
 IZokqkQ3pS4tv7f9k9V+tQCX4O5VxQRrUWss0hUkZQOivmsNVtspOqgdxwsJVBv60ZzJeYfCIig
 VsTzmDo7BjdQK17OVog==
X-Proofpoint-ORIG-GUID: 7-xlHII9Hd2frPrLNdAsUxdVNeDecVMV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX6zQWane9+Wld
 AvaXu3rtFq3BNvDAaZHeIg1Uo7kO2A8kZLnHDq+05RAnPQw57ZlShPisvqmW15yQ0sWpKCVAR6J
 gWkVLY4US5jF8fSJ2jQ18bOnJlfZl4o=
X-Proofpoint-GUID: 7-xlHII9Hd2frPrLNdAsUxdVNeDecVMV
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0ff2f1 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=t7-iOsA2CWLgBYMPSPwA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

During ST, based on the state that the non-AP MLD is currently in, there
are frame filtering conditions imposed in both uplink and downlink
directions, as per IEEE P802.11bn/D2.0, Aug 2026, subclause 11.3.1.

State 4a:
 - UL/DL: All Class 3 frames except ST Execution Request and Response
   frames are disallowed.

State 4b:
 - UL: Class 3 data frames are disallowed.
 - DL: All Class 3 data, control, management frames are disallowed.

State 4c:
 - UL: All Class 3 frames except QoS Null, Control, and UHR
   Reconfiguration Notify frames are disallowed.
 - DL: All Class 3 frames except Data, Control, and UHR
   Reconfiguration Notify frames are disallowed.

Add the filters in both tx and rx handlers to implement the conditions
to avoid exchanging those frames while the station is transitioning
'seamlessly' (state-4) to the target AP MLD. The unexpected frames will
cause out-of-state operations and leaks in the context transferred.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 net/mac80211/drop.h |  1 +
 net/mac80211/rx.c   | 45 +++++++++++++++++++++++++++++++++++++++++++++
 net/mac80211/tx.c   | 43 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 89 insertions(+)

diff --git a/net/mac80211/drop.h b/net/mac80211/drop.h
index f433ee17cce5..fe037c94b2ca 100644
--- a/net/mac80211/drop.h
+++ b/net/mac80211/drop.h
@@ -109,6 +109,7 @@ typedef unsigned int __bitwise ieee80211_rx_result;
 	R(RX_DROP_U_UNHANDLED_MGMT_STYPE)	\
 	R(RX_DROP_U_NO_LINK)			\
 	R(RX_DROP_U_DEFRAG_OVERFLOW)		\
+	R(RX_DROP_U_SMD_FILTERED)		\
 /* this line for the trailing \ - add before this */
 
 /* having two enums allows for checking ieee80211_rx_result use with sparse */
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd17691..a152471151a9 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -1628,6 +1628,50 @@ ieee80211_rx_h_check(struct ieee80211_rx_data *rx)
 	return RX_CONTINUE;
 }
 
+static ieee80211_rx_result debug_noinline
+ieee80211_rx_h_st_state(struct ieee80211_rx_data *rx)
+{
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)rx->skb->data;
+	__le16 fc = hdr->frame_control;
+
+	if (!rx->sta ||
+	    (rx->sdata->vif.type != NL80211_IFTYPE_AP &&
+	     rx->sdata->vif.type != NL80211_IFTYPE_AP_VLAN) ||
+	    !rx->sta->sta.smd_sta ||
+	    !test_sta_flag(rx->sta, WLAN_STA_ASSOC) ||
+	    is_multicast_ether_addr(hdr->addr1))
+		return RX_CONTINUE;
+
+	switch (rx->sta->st_state) {
+	case IEEE80211_STA_ST_NONE:
+		break;
+	case IEEE80211_STA_ST_PREPARED:
+		/* 4a: Class 3 disallowed except ST Execution Request */
+		if (ieee80211_is_st_exec_req(rx->skb))
+			break;
+		if (ieee80211_is_class3(rx->skb))
+			return RX_DROP_U_SMD_FILTERED;
+		break;
+	case IEEE80211_STA_ST_EXECUTING:
+		/* 4b: Class 3 Data frames disallowed */
+		if (ieee80211_is_data(fc))
+			return RX_DROP_U_SMD_FILTERED;
+		break;
+	case IEEE80211_STA_ST_DL_DRAIN:
+		/*
+		 * 4c: Class 3 frames disallowed except QoS Null, Control, and
+		 * UHR Reconfiguration Notify frames.
+		 */
+		if (ieee80211_is_qos_nullfunc(fc) || ieee80211_is_ctl(fc) ||
+		    ieee80211_is_uhr_link_reconf_notify(rx->skb))
+			break;
+		if (ieee80211_is_class3(rx->skb))
+			return RX_DROP_U_SMD_FILTERED;
+		break;
+	}
+
+	return RX_CONTINUE;
+}
 
 static ieee80211_rx_result debug_noinline
 ieee80211_rx_h_check_more_data(struct ieee80211_rx_data *rx)
@@ -4305,6 +4349,7 @@ static void ieee80211_invoke_rx_handlers(struct ieee80211_rx_data *rx)
 
 	CALL_RXH(ieee80211_rx_h_check_dup);
 	CALL_RXH(ieee80211_rx_h_check);
+	CALL_RXH(ieee80211_rx_h_st_state);
 
 	ieee80211_rx_reorder_ampdu(rx, &reorder_release);
 
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index cb9ecac25a9c..aab0f8f6bd9c 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -308,6 +308,48 @@ ieee80211_tx_h_check_assoc(struct ieee80211_tx_data *tx)
 	return TX_CONTINUE;
 }
 
+static ieee80211_tx_result debug_noinline
+ieee80211_tx_h_st_state(struct ieee80211_tx_data *tx)
+{
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)tx->skb->data;
+	__le16 fc = hdr->frame_control;
+
+	if (!tx->sta ||
+	    (tx->sdata->vif.type != NL80211_IFTYPE_AP &&
+	     tx->sdata->vif.type != NL80211_IFTYPE_AP_VLAN) ||
+	    !tx->sta->sta.smd_sta ||
+	    !test_sta_flag(tx->sta, WLAN_STA_ASSOC) ||
+	    !(tx->flags & IEEE80211_TX_UNICAST))
+		return TX_CONTINUE;
+
+	switch (tx->sta->st_state) {
+	case IEEE80211_STA_ST_NONE:
+		break;
+	case IEEE80211_STA_ST_PREPARED:
+		/* 4a: Class 3 disallowed except ST Execution Response */
+		if (ieee80211_is_st_exec_resp(tx->skb))
+			break;
+		if (ieee80211_is_class3(tx->skb))
+			return TX_DROP;
+		break;
+	case IEEE80211_STA_ST_EXECUTING:
+		/* 4b: no restriction */
+		break;
+	case IEEE80211_STA_ST_DL_DRAIN:
+		/* 4c: Class 3 disallowed except Data, Control,
+		 * UHR Reconfiguration Notify
+		 */
+		if (ieee80211_is_ctl(fc) || ieee80211_is_data(fc) ||
+		    ieee80211_is_uhr_link_reconf_notify(tx->skb))
+			break;
+		if (ieee80211_is_class3(tx->skb))
+			return TX_DROP;
+		break;
+	}
+
+	return TX_CONTINUE;
+}
+
 /* This function is called whenever the AP is about to exceed the maximum limit
  * of buffered frames for power saving STAs. This situation should not really
  * happen often during normal operation, so dropping the oldest buffered packet
@@ -1883,6 +1925,7 @@ static int invoke_tx_handlers_early(struct ieee80211_tx_data *tx)
 
 	CALL_TXH(ieee80211_tx_h_dynamic_ps);
 	CALL_TXH(ieee80211_tx_h_check_assoc);
+	CALL_TXH(ieee80211_tx_h_st_state);
 	CALL_TXH(ieee80211_tx_h_ps_buf);
 	CALL_TXH(ieee80211_tx_h_check_control_port_protocol);
 	CALL_TXH(ieee80211_tx_h_select_key);

-- 
2.34.1

