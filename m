Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373183;
	b=CFhCHeVwNr5os9xXMMjlkiHNcWAUwV0Xssh5l/7vx49c5a8r2rxiy+//4IsYOrfUyqBf
	 SytAKeiaTarLC8eu9rmFJZcfyvQv68t/0tUe42Hkay1If8oIHy4Dukpc20IqqsXLLKl9G
	 Qu9IDdqsVLhboR1E2xF6+7EDYO1Q/MLiY9acBxZn64epUiehOd9AMqto7T93PeVQfF53m
	 XGi14PVtJVfHOH7RW/6VRCTBVEG0KicoHlLEUFuMQXnYFbVyEP8sZ3TcdJQd9GTaHXY2D
	 5YZET+SvFaVg5ZuVvrhJ09KvuNlGbsKdHlK3ObmdWCaQZob4TNowfOHpU8jvxSt1AYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lfbRQo8EhYZNoxdiEU/+6p8dZZBtDZMKQm038ZHJEqo=;
	b=SETCqgQ7IvM25WIEyI0GKUxl5UhrWLrxGKVKxMgqiTWW9Lyh8K6/DO87884sOfXC7qIO
	 gGhrrTNw+VEYnYUJES5+qUm19LoI9yJ/uZKIbWbLm9qVNdyC3bd6N4XaBoGOqqWTXUutq
	 w4pdxkJflTGl7NfqWdPM+EAb05cGZr+K5RRWGTYswh3P9WrhGyuYTeIPgjne9pF2GB0Bn
	 whRGaJrhh68eMGOw9Xt7Y6WZS2KPS6wIEQkqUfK1oCVtHEQnkDDkDQSrSgfWujwpt9TJB
	 LLeoq2XDvyRmiybGimMoyCihm5kkgF6LXvFDjra/zJ/Z2gXg+2PloDxUD27pNbEOjEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnbUS7vN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNE+hMDM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BF7606A32D
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 08:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BF7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnbUS7vN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNE+hMDM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45IFmO3649992
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 08:33:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lfbRQo8EhYZNoxdiEU/+6p
	8dZZBtDZMKQm038ZHJEqo=; b=RnbUS7vNte6IRfe3+g4aeVZ2odSHuIBLwYExju
	zkqt1r42xwjt56zqseju2g3PcqsghysDSG4yFlabyf/IkKnJB20+1GKlc0/W1XO9
	UxDqxne7/JjNzS8ZPBsGsChRQQZ+Gb0IikHttG4lzxlzAP0fPidtik+n94OI2rt7
	w8EnRsyOnZSzDKq+ONAGHXY49WqaXijMtf6ZD6T8pZsWtj+D5awVVOm53N7bd7/r
	tuAXuhJU6SWaL0ZF1uvW2N9StVVTXQjbiR+bOjDw1370w+2hpm14xTZ9bm4AARuB
	nBvuTAZyvd78WOwStz4arHgCxgaLhcKcQ66Xoul+hc1cSMIA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w8kfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 08:33:01 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so2125745eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 00:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796373180; x=1796977980; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lfbRQo8EhYZNoxdiEU/+6p8dZZBtDZMKQm038ZHJEqo=;
        b=GNE+hMDMaFsyiOxA1tZFbOAHnUfEZwkZQREQ51Z2y/PHMVo/PnO0002rR5C3QbhiCl
         v2ax45epoqyfX4iPb8pIUH17zo/MYu7eM7dJTDiOaxR7ZbE8ZSzIUeL+MWJHqze+fi0L
         9UjwPxz+YVhZ45R0LsjkRuzg0xWUmKjkfBc0UbDI5t8RyYbNiAq2fCAcYGnfi6TaP1uH
         jlEgUM/rvlT1fnScPQRaEkJGcBpOoxFWSVt7+Qa34vetWYo22Z7/Q5fvtDQfwoVT4/6/
         4MsTu5FadzMVfJo0PUINdgTDR8Ir87QfdFYGEvnuuaAAYNOm4G9gg4X6W1k8JKpEx7W3
         mGqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373180; x=1796977980;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lfbRQo8EhYZNoxdiEU/+6p8dZZBtDZMKQm038ZHJEqo=;
        b=1NSzk95QpDz78n3vyzj2ATCQRCAn0UCoYri5GrFwuVMjLRZByvgg80qeayPJaSz26i
         xcckUZ6pA6kKZmol6byYU+1ptODBHRTCCfTZcsXOWRS9Q0yYqd3kOxZ+imnFR8GCnpg3
         eeCOa95R/8ExhY57wvgd8QcPR6+zPtd/OD7EkFRxP8wQEzYBjt0KpRELkc6yxGtZOAGl
         97Bob0iPqtISZpCLfbchSdPgqMHih2Y2XcDgopnCEK8jGD2AT9BEVEaAWMrq4rEwCEdw
         J2d/FdfE0Y3wpMSeE4RxUFx9KJUqGDySZQ1FMIiQY2TTYe3fCCj56dMSRSvEla9yfMtu
         On7Q==
X-Gm-Message-State: APuU4Z8bP8l4zeu+PTOuRx5gAtpC1KLDLTxsy3J91P6sm4V0uw4+QSQW
	vx+SoHzy1bh3gWW6IYS1DG2BZZjPha/xzB1INBPajSFBRLNZc1aEAvODK7TIBe0SzUseFr8ErKK
	9ErmyEgpMnrACT9j07l/vdScme8ZNJnQOP/vBZp7Mvob6n9QGY7+JXIzh9taFVbtwT2j3fPd+i+
	ztCwy6
X-Gm-Gg: AZFdTZcbKdqsBZIYLWXiFnaHyQTiwxyHPwquQ+8l/nYaJCyibf+Qe2YRaNn6pbeDHnS
	ykcL2PXwMPsTbj/LH9B3pzaV5ojM6mN8luoI0oqXUMMA1106LBTyW8UNo4NlbahQ1PfNISoQ8aB
	kI0cSZ4azBjORS7hjprPfufVgSN1IW6mlRNUlejgM4I7rej3U+SKU1Ss5h2wyqdfvP2UCCwEUm5
	v17FRlccg315Xp8H0U7glmSuml8Lbl8jfI/40XGPCOp9Rq4L9HLZKcnl0N6GYubmIPCKw+SRIaY
	vzk2wojOuxUChS0iB7bNnJ4Yq/rqYKJYB9GTpoUf5GCppH4wBW4fEBS4DvNXlPB+bhtK3zi7r85
	Lj0trBmNE/wod67J2GOX2EBZN4scRYejJiLH8AJP6XhBc4RGyur7R6OiVzBUYhGmEIt0YQiVc9t
	RTGRmILU4qgY8SXTw=
X-Received: by 2002:a05:7301:1a83:b0:387:11c7:1ff0 with SMTP id 5a478bee46e88-38752105321mr1379887eec.15.1796373179656;
        Fri, 04 Dec 2026 00:32:59 -0800 (PST)
X-Received: by 2002:a05:7301:1a83:b0:387:11c7:1ff0 with SMTP id 5a478bee46e88-38752105321mr1379859eec.15.1796373178756;
        Fri, 04 Dec 2026 00:32:58 -0800 (PST)
Received: from hu-vjakkam-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm5241919eec.6.2026.12.04.00.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:58 -0800 (PST)
From: Veerendranath Jakkam <veerendranath.jakkam@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 14:02:00 +0530
Subject: [PATCH wireless-next] wifi: cfg80211: add SMD Transition offload
 support for driver-initiated ST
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
Message-Id: <20261204-smd-offload-v1-1-57723db3ba95@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAH96EmsC/x3MQQqEMAxA0atI1gZqlFHmKoOL2qYacNqhERXEu
 1tm+Rb/X6CchRXe1QWZd1FJsaCpK3CLjTOj+GIgQ6+GTIf69ZhCWJP1SGSH1rhu6q2DUvwyBzn
 /tw8cknllVYx8bjDe9wMK47tlbAAAAA==
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        Veerendranath Jakkam <veerendranath.jakkam@oss.qualcomm.com>
X-Mailer: b4 0.12.5-dev-2aabd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMyBTYWx0ZWRfX5Nq6bb48k/Oy
 tsK3827Q9n0qXazgmxb/NxBxtuE6c6FF2Ts8o8OU6Ndr2f6SO7dZ12HyqgiieiVZZg50HjLOk7Q
 Zpam7j63KDfMqVWEzX6Z1PDNwxbOL3yzzVqdvJRoShhYWIfK2TBke44BlJYdrBOp386Hafyaly8
 wk0u0B9IYd+0w0UjI4h1aHbIoZzw/XuKEsO39NI3YmllEngXl+IV+o8KiK5zj2wTWZUDmOqWQSx
 0dNL/JMiC0d2fTDoIXmY7QEXhh07vvNrZTCxG71+XWeYMUdNKGCXhTWYcIjH3PJYmsGV7PDTRnG
 3PEVoy9+TJ9YQihCK6/jWCiJ2sniAmCTGkY31q7EoGMiKQiVKQpocw1RKalTRPmkVBE9qLZJ0ir
 OkvCkGw4ENYOwBDDsKDGc5cwOK7cgRDLXmxpj6lB1Pzs1W0cG1N0G+jT8uubZ8AevqBZgii+qJV
 P4wXFXLTFah9IkM7OmQ==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b127abd cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=M151d8xkOuHGUqMGv50A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMyBTYWx0ZWRfX7cD6IoL6yJus
 ZgpESrIQYdJk+W7moAaDAPR9vm6dd4GTAhuZbwMBIWT2NdB9efOnB6Gcu9+WDB39cDuO+MQ4xYu
 ZNjie+nWivF7LZAiE+EOJ2TDSgtywN8=
X-Proofpoint-GUID: hCZShoZG8u2Gm17BYLyy9xV4qw3nWlko
X-Proofpoint-ORIG-GUID: hCZShoZG8u2Gm17BYLyy9xV4qw3nWlko
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040033

Add support for a driver that can perform an SMD (Seamless Mobility
Domain) Transition (ST) between AP MLDs of the same SMD entirely on
its own, e.g. in response to a BTM request.

Add NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD for drivers to advertise
this capability to userspace; it requires MLO support. Such a
transition is a roam the driver performed by itself, so it is reported
via the existing, generic cfg80211_roamed(), like any other
driver-initiated roam. Add struct cfg80211_smd_resp_params, embedded
in cfg80211_roam_info as "smd", with the four ST frames' elements
(dedicated fields, not reusing req_ie/resp_ie, which remain
association-only) and, for Per-AP MLD PTK mode, the new PTK's
KCK/KEK. cfg80211_roamed()'s existing BSS handling covers this case
unchanged.

For Per-AP MLD PTK mode the driver needs the SMD_KDK (SMD Key
Derivation Key) to derive the new PTK itself. Add a smd_kdk/smd_kdk_len
pair to struct key_params and NL80211_KEY_SMD_KDK, so it can be
configured together with the pairwise key via %NL80211_CMD_NEW_KEY at
the initial SMD-level association, mirroring NL80211_KEY_LTF_SEED.

Add NL80211_ATTR_SMD_SUPPORT, a flag attribute for
NL80211_CMD_CONNECT with which userspace indicates that it supports
SMD-level (re)association to an SMD-ME (SMD Mobility Entity), mapped
to CONNECT_REQ_SMD_SUPPORT in the connect request flags. Drivers must
not perform an SMD-level (re)association unless it is set. Since SMD
requires MLO, reject it unless NL80211_ATTR_MLO_SUPPORT is also given.

Add nl80211 attributes NL80211_ATTR_PTK_KCK, NL80211_ATTR_PTK_KEK,
NL80211_ATTR_ST_PREP_REQ_IE, NL80211_ATTR_ST_PREP_RESP_IE,
NL80211_ATTR_ST_EXEC_REQ_IE and NL80211_ATTR_ST_EXEC_RESP_IE, carried
in %NL80211_CMD_ROAM for the driver-initiated ST.

Signed-off-by: Veerendranath Jakkam <veerendranath.jakkam@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 65 ++++++++++++++++++++++++++++++++++++++++++
 include/uapi/linux/nl80211.h | 67 ++++++++++++++++++++++++++++++++++++++++++++
 net/wireless/core.c          |  5 ++++
 net/wireless/nl80211.c       | 57 +++++++++++++++++++++++++++++++++++--
 net/wireless/sme.c           | 47 ++++++++++++++++++++++++++++++-
 net/wireless/util.c          | 13 +++++++++
 6 files changed, 251 insertions(+), 3 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index c166f97dcf81..250a26893f9c 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -832,6 +832,12 @@ struct vif_params {
  * @mode: key install mode (RX_TX, NO_TX or SET_TX)
  * @ltf_keyseed: LTF key seed material
  * @ltf_keyseed_len: length of LTF key seed material
+ * @smd_kdk: SMD_KDK (SMD Key Derivation Key) material, installed together
+ *	with the pairwise key (TK) at the initial SMD-level association when
+ *	%NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD is set and Per-AP MLD PTK
+ *	mode is used, so the driver can derive a new PTK for a target AP MLD
+ *	itself during a driver-initiated SMD Transition
+ * @smd_kdk_len: length of @smd_kdk
  */
 struct key_params {
 	const u8 *key;
@@ -843,6 +849,8 @@ struct key_params {
 	enum nl80211_key_mode mode;
 	const u8 *ltf_keyseed;
 	size_t ltf_keyseed_len;
+	const u8 *smd_kdk;
+	size_t smd_kdk_len;
 };
 
 /**
@@ -3412,6 +3420,12 @@ struct cfg80211_ml_reconf_req {
  * @ASSOC_REQ_DISABLE_UHR: Disable UHR
  * @ASSOC_REQ_CIP: Enable Control Integrity Protocol
  * @ASSOC_REQ_PROTECTED_TWT: Enable protected TWT
+ * @CONNECT_REQ_SMD_SUPPORT: Userspace indicates support for SMD-level
+ *	(re)association to an SMD-ME (SMD Mobility Entity), see
+ *	%NL80211_ATTR_SMD_SUPPORT. Drivers shall not perform an SMD-level
+ *	(re)association if this flag is not set. Only applicable for
+ *	cfg80211_connect() request (connect callback), and only set together
+ *	with %CONNECT_REQ_MLO_SUPPORT.
  */
 enum cfg80211_assoc_req_flags {
 	ASSOC_REQ_DISABLE_HT			= BIT(0),
@@ -3425,6 +3439,7 @@ enum cfg80211_assoc_req_flags {
 	ASSOC_REQ_DISABLE_UHR			= BIT(8),
 	ASSOC_REQ_CIP				= BIT(9),
 	ASSOC_REQ_PROTECTED_TWT			= BIT(10),
+	CONNECT_REQ_SMD_SUPPORT			= BIT(11),
 };
 
 /**
@@ -4975,6 +4990,11 @@ struct mgmt_frame_regs {
  *	and on SMD Transition other link IDs are valid for new keys for the
  *	new AP MLD. The driver must validate all link IDs, even not during
  *	SMD Transition, if it supports it.
+ *	If %NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD is set, the driver must
+ *	likewise validate all link IDs itself. If Per-AP MLD PTK mode is
+ *	also used, @params->smd_kdk is given together with the pairwise key
+ *	at the initial SMD-level association, for the driver to derive new
+ *	PTKs during driver-initiated SMD Transitions.
  *
  * @get_key: get information about the key with the given parameters.
  *	@mac_addr will be %NULL when requesting information for a group
@@ -9496,6 +9516,44 @@ cfg80211_connect_timeout(struct net_device *dev, const u8 *bssid,
 			     gfp, timeout_reason);
 }
 
+/**
+ * struct cfg80211_smd_resp_params - driver-initiated SMD Transition data
+ *
+ * Only set for a driver-initiated SMD (Seamless Mobility Domain)
+ * Transition (ST) between AP MLDs of the same SMD, performed entirely by
+ * the driver (see %NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD); left zeroed
+ * for an ordinary roam.
+ *
+ * @prep_req_ie: ST preparation request elements
+ * @prep_req_ie_len: length of @prep_req_ie
+ * @prep_resp_ie: ST preparation response elements
+ * @prep_resp_ie_len: length of @prep_resp_ie
+ * @exec_req_ie: ST execution request elements
+ * @exec_req_ie_len: length of @exec_req_ie
+ * @exec_resp_ie: ST execution response elements
+ * @exec_resp_ie_len: length of @exec_resp_ie
+ * @kck: key confirmation key (KCK) of a new PTK the driver derived for
+ *	the target AP MLD; only set in Per-AP MLD PTK mode, %NULL otherwise
+ *	(Per-SMD PTK mode reuses the existing PTK)
+ * @kck_len: length of @kck
+ * @kek: key encryption key (KEK) of the new PTK, see @kck
+ * @kek_len: length of @kek
+ */
+struct cfg80211_smd_resp_params {
+	const u8 *prep_req_ie;
+	size_t prep_req_ie_len;
+	const u8 *prep_resp_ie;
+	size_t prep_resp_ie_len;
+	const u8 *exec_req_ie;
+	size_t exec_req_ie_len;
+	const u8 *exec_resp_ie;
+	size_t exec_resp_ie_len;
+	const u8 *kck;
+	size_t kck_len;
+	const u8 *kek;
+	size_t kek_len;
+};
+
 /**
  * struct cfg80211_roam_info - driver initiated roaming information
  *
@@ -9504,6 +9562,8 @@ cfg80211_connect_timeout(struct net_device *dev, const u8 *bssid,
  * @resp_ie: association response IEs (may be %NULL)
  * @resp_ie_len: assoc response IEs length
  * @fils: FILS related roaming information.
+ * @smd: SMD-related data for this roam, see
+ *	&struct cfg80211_smd_resp_params.
  * @valid_links: For MLO roaming, BIT mask of the new valid links is set.
  *	Otherwise zero.
  * @ap_mld_addr: For MLO roaming, MLD address of the new AP. Otherwise %NULL.
@@ -9524,6 +9584,7 @@ struct cfg80211_roam_info {
 	const u8 *resp_ie;
 	size_t resp_ie_len;
 	struct cfg80211_fils_resp_params fils;
+	struct cfg80211_smd_resp_params smd;
 
 	const u8 *ap_mld_addr;
 	u16 valid_links;
@@ -9552,6 +9613,10 @@ struct cfg80211_roam_info {
  * rdev->event_work. In case of any failures, the reference is released
  * either in cfg80211_roamed() or in __cfg80211_romed(), Otherwise, it will be
  * released while disconnecting from the current bss.
+ *
+ * This is also used to report a driver-initiated SMD Transition (ST), see
+ * %NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD and &struct
+ * cfg80211_smd_resp_params; fill in @info->smd for that case.
  */
 void cfg80211_roamed(struct net_device *dev, struct cfg80211_roam_info *info,
 		     gfp_t gfp);
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 439a08654274..936edf0ec125 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -399,6 +399,25 @@
  *
  * Any prepared SMD transitions are dropped when disconnecting or executing one
  * of them.
+ *
+ * %NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD indicates that the driver can
+ * perform an SMD Transition (ST) between AP MLDs of the same SMD entirely
+ * on its own, e.g. in response to a BTM request recommending another AP
+ * MLD in the SMD. This is reported, like any other driver-initiated roam,
+ * via %NL80211_CMD_ROAM, carrying the elements of all four ST frames
+ * (%NL80211_ATTR_ST_PREP_REQ_IE/%NL80211_ATTR_ST_PREP_RESP_IE and
+ * %NL80211_ATTR_ST_EXEC_REQ_IE/%NL80211_ATTR_ST_EXEC_RESP_IE) and, in
+ * Per-AP MLD PTK mode, the new PTK's KCK/KEK
+ * (%NL80211_ATTR_PTK_KCK/%NL80211_ATTR_PTK_KEK).
+ *
+ * For Per-AP MLD PTK mode, the driver needs the SMD_KDK to derive the new
+ * PTK; it is configured with %NL80211_KEY_SMD_KDK together with the
+ * pairwise key in %NL80211_CMD_NEW_KEY at the initial SMD-level
+ * association.
+ *
+ * With %NL80211_CMD_CONNECT, userspace indicates that it supports an
+ * SMD-level (re)association with %NL80211_ATTR_SMD_SUPPORT; without it, the
+ * driver must not perform an SMD-level (re)association.
  */
 
 /**
@@ -768,6 +787,9 @@
  *	Following a %NL80211_CMD_ROAM event userspace can issue
  *	%NL80211_CMD_GET_SCAN in order to obtain the scan information for the
  *	new BSS the card/driver roamed to.
+ *	Also used to report a driver-initiated SMD Transition, see
+ *	%NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD (DOC: SMD Transition) for
+ *	the attributes carried in that case.
  * @NL80211_CMD_DISCONNECT: drop a given connection; also used to notify
  *	userspace that a connection was dropped by the AP or due to other
  *	reasons, for this the %NL80211_ATTR_DISCONNECTED_BY_AP and
@@ -3339,6 +3361,26 @@ enum nl80211_commands {
  * @NL80211_ATTR_ASSOC_PROTECTED_TWT: Enable protected TWT for the association,
  *	requires protected TWT support (flag attribute)
  *
+ * @NL80211_ATTR_PTK_KCK: Key confirmation key (KCK) of a new PTK the
+ *	driver derived itself for a driver-initiated SMD Transition, for
+ *	Per-AP MLD PTK mode. Carried in %NL80211_CMD_ROAM, only when
+ *	%NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD is set.
+ * @NL80211_ATTR_PTK_KEK: Key encryption key (KEK) of the new PTK, used
+ *	together with %NL80211_ATTR_PTK_KCK, see there.
+ * @NL80211_ATTR_ST_PREP_REQ_IE: elements of the SMD Transition (ST)
+ *	preparation request frame, see %NL80211_ATTR_PTK_KCK.
+ * @NL80211_ATTR_ST_PREP_RESP_IE: elements of the ST preparation response
+ *	frame, see %NL80211_ATTR_PTK_KCK.
+ * @NL80211_ATTR_ST_EXEC_REQ_IE: elements of the ST execution request
+ *	frame, see %NL80211_ATTR_PTK_KCK.
+ * @NL80211_ATTR_ST_EXEC_RESP_IE: elements of the ST execution response
+ *	frame, see %NL80211_ATTR_PTK_KCK.
+ * @NL80211_ATTR_SMD_SUPPORT: Flag attribute to indicate user space supports
+ *	SMD-level (re)association to an SMD-ME (SMD Mobility Entity). Used
+ *	with %NL80211_CMD_CONNECT, together with %NL80211_ATTR_MLO_SUPPORT.
+ *	If this attribute is not included in %NL80211_CMD_CONNECT, drivers
+ *	must not perform an SMD-level (re)association.
+ *
  * @NUM_NL80211_ATTR: total number of nl80211_attrs available
  * @NL80211_ATTR_MAX: highest attribute number currently defined
  * @__NL80211_ATTR_AFTER_LAST: internal use
@@ -3946,6 +3988,16 @@ enum nl80211_attrs {
 
 	NL80211_ATTR_ASSOC_PROTECTED_TWT,
 
+	NL80211_ATTR_PTK_KCK,
+	NL80211_ATTR_PTK_KEK,
+
+	NL80211_ATTR_ST_PREP_REQ_IE,
+	NL80211_ATTR_ST_PREP_RESP_IE,
+	NL80211_ATTR_ST_EXEC_REQ_IE,
+	NL80211_ATTR_ST_EXEC_RESP_IE,
+
+	NL80211_ATTR_SMD_SUPPORT,
+
 	/* add attributes here, update the policy in nl80211.c */
 
 	__NL80211_ATTR_AFTER_LAST,
@@ -6025,6 +6077,13 @@ enum nl80211_key_default_types {
  *	of peer measurement to ensure peer measurement session is secure.
  *	Only valid if %NL80211_EXT_FEATURE_SET_KEY_LTF_SEED is set. This
  *	attribute is restricted to pairwise keys (%NL80211_KEYTYPE_PAIRWISE).
+ * @NL80211_KEY_SMD_KDK: SMD_KDK (SMD Key Derivation Key) material,
+ *	configured together with the pairwise key (%NL80211_KEY_DATA) using
+ *	%NL80211_CMD_NEW_KEY at the initial SMD-level association, when
+ *	%NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD is set and Per-AP MLD PTK
+ *	mode is used. The driver uses it to derive new PTKs for
+ *	driver-initiated SMD Transitions. This attribute is restricted to
+ *	pairwise keys (%NL80211_KEYTYPE_PAIRWISE).
  *
  * @__NL80211_KEY_AFTER_LAST: internal
  * @NL80211_KEY_MAX: highest key attribute
@@ -6042,6 +6101,7 @@ enum nl80211_key_attributes {
 	NL80211_KEY_MODE,
 	NL80211_KEY_DEFAULT_BEACON,
 	NL80211_KEY_LTF_SEED,
+	NL80211_KEY_SMD_KDK,
 
 	/* keep last */
 	__NL80211_KEY_AFTER_LAST,
@@ -7289,6 +7349,12 @@ enum nl80211_feature_flags {
  * @NL80211_EXT_FEATURE_UPDATE_BEACON: Driver supports
  *	%NL80211_CMD_UPDATE_BEACON.
  *
+ * @NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD: Driver supports performing
+ *	an SMD Transition between AP MLDs of the same SMD on its own in
+ *	station mode, reported via %NL80211_CMD_ROAM, and accepts the
+ *	SMD_KDK via %NL80211_KEY_SMD_KDK. Only valid for MLO-capable
+ *	devices. See "SMD Transition" in the documentation above.
+ *
  * @NUM_NL80211_EXT_FEATURES: number of extended features.
  * @MAX_NL80211_EXT_FEATURES: highest extended feature index.
  */
@@ -7373,6 +7439,7 @@ enum nl80211_ext_feature_index {
 	NL80211_EXT_FEATURE_PROBE_AP,
 	NL80211_EXT_FEATURE_FAST_ROAM_OFFLOAD,
 	NL80211_EXT_FEATURE_UPDATE_BEACON,
+	NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD,
 
 	/* add new features before the definition below */
 	NUM_NL80211_EXT_FEATURES,
diff --git a/net/wireless/core.c b/net/wireless/core.c
index 96cd601cf0e0..bd55a5bb445a 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -1187,6 +1187,11 @@ int wiphy_register(struct wiphy *wiphy)
 		     !rdev->ops->abandon_st)))
 		return -EINVAL;
 
+	if (WARN_ON(wiphy_ext_feature_isset(wiphy,
+					    NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD) &&
+		    !(wiphy->flags & WIPHY_FLAG_SUPPORTS_MLO)))
+		return -EINVAL;
+
 	if (!wiphy->max_num_akm_suites)
 		wiphy->max_num_akm_suites = NL80211_MAX_NR_AKM_SUITES;
 	else if (wiphy->max_num_akm_suites < NL80211_MAX_NR_AKM_SUITES ||
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 8a5c9dd9d0db..0f761246e7f9 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -1220,6 +1220,7 @@ static const struct nla_policy nl80211_policy[NUM_NL80211_ATTR] = {
 	[NL80211_ATTR_ASSOC_CIP] = { .type = NLA_FLAG },
 	[NL80211_ATTR_CIP_CAPABILITIES] = { .type = NLA_U8 },
 	[NL80211_ATTR_ASSOC_PROTECTED_TWT] = { .type = NLA_FLAG },
+	[NL80211_ATTR_SMD_SUPPORT] = { .type = NLA_FLAG },
 };
 
 /* policy for the key attributes */
@@ -1237,6 +1238,10 @@ static const struct nla_policy nl80211_key_policy[NL80211_KEY_MAX + 1] = {
 		.type = NLA_BINARY,
 		.len = WLAN_MAX_SECURE_LTF_KEYSEED_LEN,
 	},
+	[NL80211_KEY_SMD_KDK] = {
+		.type = NLA_BINARY,
+		.len = PMK_MAX_LEN,
+	},
 };
 
 /* policy for the key default flags */
@@ -1786,6 +1791,11 @@ static int nl80211_parse_key_new(struct genl_info *info, struct nlattr *key,
 		k->p.ltf_keyseed_len = nla_len(tb[NL80211_KEY_LTF_SEED]);
 	}
 
+	if (tb[NL80211_KEY_SMD_KDK]) {
+		k->p.smd_kdk = nla_data(tb[NL80211_KEY_SMD_KDK]);
+		k->p.smd_kdk_len = nla_len(tb[NL80211_KEY_SMD_KDK]);
+	}
+
 	return 0;
 }
 
@@ -5486,7 +5496,9 @@ static int nl80211_validate_key_link_id(struct genl_info *info,
 		}
 		/* for SMD transition support the driver must check itself */
 		if (!(wdev->valid_links & BIT(link_id)) &&
-		    !(rdev->wiphy.flags & WIPHY_FLAG_SMD_TRANSITION_CLIENT)) {
+		    !(rdev->wiphy.flags & WIPHY_FLAG_SMD_TRANSITION_CLIENT) &&
+		    !wiphy_ext_feature_isset(&rdev->wiphy,
+					     NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD)) {
 			GENL_SET_ERR_MSG(info, "invalid link ID for MLO group key");
 			return -EINVAL;
 		}
@@ -14781,6 +14793,16 @@ static int nl80211_connect(struct sk_buff *skb, struct genl_info *info)
 	if (nla_get_flag(info->attrs[NL80211_ATTR_MLO_SUPPORT]))
 		connect.flags |= CONNECT_REQ_MLO_SUPPORT;
 
+	if (nla_get_flag(info->attrs[NL80211_ATTR_SMD_SUPPORT])) {
+		if (!(connect.flags & CONNECT_REQ_MLO_SUPPORT)) {
+			kfree_sensitive(connkeys);
+			GENL_SET_ERR_MSG(info,
+					 "SMD support requires MLO support");
+			return -EINVAL;
+		}
+		connect.flags |= CONNECT_REQ_SMD_SUPPORT;
+	}
+
 	err = cfg80211_connect(rdev, dev, &connect, connkeys,
 			       connect.prev_bssid);
 	if (err)
@@ -22238,6 +22260,18 @@ void nl80211_send_roamed(struct cfg80211_registered_device *rdev,
 	msg = nlmsg_new(100 + info->req_ie_len + info->resp_ie_len +
 			info->fils.kek_len + info->fils.pmk_len +
 			(info->fils.pmkid ? WLAN_PMKID_LEN : 0) +
+			(info->smd.prep_req_ie ?
+			 nla_total_size(info->smd.prep_req_ie_len) : 0) +
+			(info->smd.prep_resp_ie ?
+			 nla_total_size(info->smd.prep_resp_ie_len) : 0) +
+			(info->smd.exec_req_ie ?
+			 nla_total_size(info->smd.exec_req_ie_len) : 0) +
+			(info->smd.exec_resp_ie ?
+			 nla_total_size(info->smd.exec_resp_ie_len) : 0) +
+			(info->smd.kck ?
+			 nla_total_size(info->smd.kck_len) : 0) +
+			(info->smd.kek ?
+			 nla_total_size(info->smd.kek_len) : 0) +
 			link_info_size, gfp);
 	if (!msg)
 		return;
@@ -22266,7 +22300,26 @@ void nl80211_send_roamed(struct cfg80211_registered_device *rdev,
 	    (info->fils.pmk &&
 	     nla_put(msg, NL80211_ATTR_PMK, info->fils.pmk_len, info->fils.pmk)) ||
 	    (info->fils.pmkid &&
-	     nla_put(msg, NL80211_ATTR_PMKID, WLAN_PMKID_LEN, info->fils.pmkid)))
+	     nla_put(msg, NL80211_ATTR_PMKID, WLAN_PMKID_LEN,
+		     info->fils.pmkid)) ||
+	    (info->smd.prep_req_ie &&
+	     nla_put(msg, NL80211_ATTR_ST_PREP_REQ_IE,
+		     info->smd.prep_req_ie_len, info->smd.prep_req_ie)) ||
+	    (info->smd.prep_resp_ie &&
+	     nla_put(msg, NL80211_ATTR_ST_PREP_RESP_IE,
+		     info->smd.prep_resp_ie_len, info->smd.prep_resp_ie)) ||
+	    (info->smd.exec_req_ie &&
+	     nla_put(msg, NL80211_ATTR_ST_EXEC_REQ_IE,
+		     info->smd.exec_req_ie_len, info->smd.exec_req_ie)) ||
+	    (info->smd.exec_resp_ie &&
+	     nla_put(msg, NL80211_ATTR_ST_EXEC_RESP_IE,
+		     info->smd.exec_resp_ie_len, info->smd.exec_resp_ie)) ||
+	    (info->smd.kck &&
+	     nla_put(msg, NL80211_ATTR_PTK_KCK, info->smd.kck_len,
+		     info->smd.kck)) ||
+	    (info->smd.kek &&
+	     nla_put(msg, NL80211_ATTR_PTK_KEK, info->smd.kek_len,
+		     info->smd.kek)))
 		goto nla_put_failure;
 
 	if (info->valid_links) {
diff --git a/net/wireless/sme.c b/net/wireless/sme.c
index 7a6cbc2e0102..01d18873715a 100644
--- a/net/wireless/sme.c
+++ b/net/wireless/sme.c
@@ -1207,7 +1207,10 @@ void cfg80211_roamed(struct net_device *dev, struct cfg80211_roam_info *info,
 	ev = kzalloc(sizeof(*ev) + info->req_ie_len + info->resp_ie_len +
 		     info->fils.kek_len + info->fils.pmk_len +
 		     (info->fils.pmkid ? WLAN_PMKID_LEN : 0) +
-		     (info->ap_mld_addr ? ETH_ALEN : 0) + link_info_size, gfp);
+		     (info->ap_mld_addr ? ETH_ALEN : 0) + link_info_size +
+		     info->smd.prep_req_ie_len + info->smd.prep_resp_ie_len +
+		     info->smd.exec_req_ie_len + info->smd.exec_resp_ie_len +
+		     info->smd.kck_len + info->smd.kek_len, gfp);
 	if (!ev)
 		goto out;
 
@@ -1249,6 +1252,48 @@ void cfg80211_roamed(struct net_device *dev, struct cfg80211_roam_info *info,
 	ev->rm.fils.update_erp_next_seq_num = info->fils.update_erp_next_seq_num;
 	if (info->fils.update_erp_next_seq_num)
 		ev->rm.fils.erp_next_seq_num = info->fils.erp_next_seq_num;
+	if (info->smd.prep_req_ie_len) {
+		ev->rm.smd.prep_req_ie = next;
+		ev->rm.smd.prep_req_ie_len = info->smd.prep_req_ie_len;
+		memcpy((void *)ev->rm.smd.prep_req_ie, info->smd.prep_req_ie,
+		       info->smd.prep_req_ie_len);
+		next += info->smd.prep_req_ie_len;
+	}
+	if (info->smd.prep_resp_ie_len) {
+		ev->rm.smd.prep_resp_ie = next;
+		ev->rm.smd.prep_resp_ie_len = info->smd.prep_resp_ie_len;
+		memcpy((void *)ev->rm.smd.prep_resp_ie, info->smd.prep_resp_ie,
+		       info->smd.prep_resp_ie_len);
+		next += info->smd.prep_resp_ie_len;
+	}
+	if (info->smd.exec_req_ie_len) {
+		ev->rm.smd.exec_req_ie = next;
+		ev->rm.smd.exec_req_ie_len = info->smd.exec_req_ie_len;
+		memcpy((void *)ev->rm.smd.exec_req_ie, info->smd.exec_req_ie,
+		       info->smd.exec_req_ie_len);
+		next += info->smd.exec_req_ie_len;
+	}
+	if (info->smd.exec_resp_ie_len) {
+		ev->rm.smd.exec_resp_ie = next;
+		ev->rm.smd.exec_resp_ie_len = info->smd.exec_resp_ie_len;
+		memcpy((void *)ev->rm.smd.exec_resp_ie, info->smd.exec_resp_ie,
+		       info->smd.exec_resp_ie_len);
+		next += info->smd.exec_resp_ie_len;
+	}
+	if (info->smd.kck_len) {
+		ev->rm.smd.kck = next;
+		ev->rm.smd.kck_len = info->smd.kck_len;
+		memcpy((void *)ev->rm.smd.kck, info->smd.kck,
+		       info->smd.kck_len);
+		next += info->smd.kck_len;
+	}
+	if (info->smd.kek_len) {
+		ev->rm.smd.kek = next;
+		ev->rm.smd.kek_len = info->smd.kek_len;
+		memcpy((void *)ev->rm.smd.kek, info->smd.kek,
+		       info->smd.kek_len);
+		next += info->smd.kek_len;
+	}
 	if (info->ap_mld_addr) {
 		ev->rm.ap_mld_addr = next;
 		memcpy((void *)ev->rm.ap_mld_addr, info->ap_mld_addr,
diff --git a/net/wireless/util.c b/net/wireless/util.c
index f487c3c72df2..ed1fb4f14bf7 100644
--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -584,6 +584,19 @@ int cfg80211_validate_key_settings(struct cfg80211_registered_device *rdev,
 			return -EINVAL;
 	}
 
+	if (params->smd_kdk) {
+		if (!wiphy_ext_feature_isset(&rdev->wiphy,
+					     NL80211_EXT_FEATURE_SMD_TRANSITION_OFFLOAD))
+			return -EOPNOTSUPP;
+
+		/*
+		 * SMD_KDK is pairwise key material (installed alongside the
+		 * TK) and must only be used with a pairwise key
+		 */
+		if (!pairwise)
+			return -EINVAL;
+	}
+
 	return 0;
 }
 

---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261204-smd-offload-22a830c4b7ac

