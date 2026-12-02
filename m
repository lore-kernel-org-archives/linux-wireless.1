Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207316;
	b=KFDWTd+oEPqk8i9d8u29arD0q6EZigorLujv+2uz3Iuosyd54aiYPEx5f6CTCfkR2zlx
	 ShLsIgwUq0jm3hCoV6LDeQWhf0n78UHaswO8Fyxw3QuXyDFULekQa6es91MksNddApnzu
	 /Rfw3D4HbQxS27nKB9hi6gCfJI7a9xMrD9W/JI/dQDxtt21CXTEdXoqZ87ppVQAUxA/XV
	 nxpErijBSw0w6jl4iw0tC2oPaAhJDV50BE52H+WEl2t6kpvshXO/JoSBOiWsUfjMujRR7
	 XnSm0teJ0En66K9N1L/fAKqWjgIVM1ON9IEKC5Cru/khCcPVnqxcO/ONUQoT8+2/WhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WvQwQBBG8sFxrwOCUBW5E564zoI1BRnW5mz++sp090I=;
	b=1Ef+/zDhkogsvo+mHdd7krYLRY9WVSk1DPeb31h317JrYsWrlo3QPgr9XbWUdcWCX2/K
	 DS9/ncI4qjN4jcbLpUBymrOUi3hAQyHAkI7KF0xsZBrWP3slEw6wWXiAsZo3TWuRyhCD+
	 77xUeVHDyv9cO6myoUQoqvrkdg167ay5Uslkf+a7pIceK4xXsMgPLPSqLxWEallVGmPJU
	 2vSkgpar+XT1j1ZVC8NDTHafyqLz/Ojue1ea/4qx8/S+c/bid7uywG1t8yOq11yY6uMKr
	 8utvX97PZdmKwQm8zB+fpnSv6VBph4JC2YVe+h+S0u5rIbVcsU3lzCSy8FRxgB5uc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTLzyP0w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O8RFTjgP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761B5606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTLzyP0w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O8RFTjgP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9iE018888
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:28:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=WvQwQBBG8sFxrwOCUBW5E5
	64zoI1BRnW5mz++sp090I=; b=fTLzyP0wkIdxetmC3WV0BDbt/BHLnJN/Ilva1J
	XY5SeOKRNzqjKSW0xujHR3weKFxcLaQ9USULpvBVCQ44e3/wBr6rdY18ogomYSO5
	nawH8LoPaIwzRZf8NJuctjAOkZkMxXym8QFnf7Z5umZpJvWOnIhs/LI996foY6pU
	7Xk2vvnN8USM5VFz1O8+04V299YKRluEjSQialGWMzufPSdW0GEgOWttY8eM1VXW
	+QVpjNktv+qtE8dNt+0L7zOB/3VOZpTa7vHl0HNpVotZ9b5vD/gBFFsg4UUA/sww
	12lJbMu1mUIOUQvpHX02H3HtAUtj0LfKAGDWQ1Cx+keyg0ug==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0b25v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:28:34 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddf34086c8so7689000a12.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207313; x=1796812113; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WvQwQBBG8sFxrwOCUBW5E564zoI1BRnW5mz++sp090I=;
        b=O8RFTjgPB6l9r4K9Noi3Ggmn9mAQHrG68LJAqegn4mklrKLgIFM+R+ERmgdbgKpW0E
         l25DDjM08jP8gInPI1KlhqpNQV1LkDHjZ28gC+iVzyH5v23Qx8gX6oW2USv7bt+1vKHw
         v6Fa6bVGGBzLIqLuNwRfN9akJ7LvLgB6G7/Uh0j4P5HEKxdfVL33PNNyo+Gfd8e2QXMs
         Migyo168nl7Hfrv76hWulRo1GZ3h7fmPJyfqHs8U5/QBj5Yxk5KsJCpNO/A0Bltg6zTP
         6hY6j2FK9ZlyV/0vUFKzjs5xqmarx1zMblzCeWVHC1j9b03HA4Pwxi4aYT0Wv8FtBzSo
         A6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207313; x=1796812113;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WvQwQBBG8sFxrwOCUBW5E564zoI1BRnW5mz++sp090I=;
        b=CUQuhCD38GHeD9XIPEQN+Dq9hy2Tsd0I7czYL7Sy3axG+uQrlhMKGTOaMObQR+fXSg
         JFg5Fj7dsnK0AQEHIoBS+uPidJHWI9K0m6Mz0v2RyM3VyoHI6X9zljV/KiM5FtsR4/aR
         jHmxDhf3so3HIHYLK+6geHzJ9r7jNyz66dBOSdHz1tOoXdpPpxuxpdE9Wb8J5QXXKSGF
         IkiFb0CHvdjiZGbtz7sH3+g2VTQjZZRwDH0fsblvcHe0tCKVoJm6IyiGnPhRuElFvOII
         cXLy8sNz6HaBZz26Iiw1LeDgUdStcY04yRejQ3g8TzjwUDhDLZtHtgbsEQJZRLGi6YVl
         Ufgw==
X-Gm-Message-State: APuU4Z9x4PNL5MFoNRRNSbvEBWqLxGAl+FeeWQhZkEljSQd1y4nsg4kJ
	OzEal+SGv2ay0GWFGSCEz69Kv4yPZ/fpCLoiR54POYVFMSFflJozezkgaD4SkBKWrN1yvOWLp7G
	a1PsBcUttXv1fqX7V/JAjKvPy48jSjOcG38XcJd9KdQANu9wZaQ/Tuw3cPF7gWlUbNsGI
X-Gm-Gg: AZFdTZeJBgWE0z8lS0KRfOMHdylybkvfuKTswUaWGy32q/hMbsfXrZhSFEzs/mxDf+p
	xqBWHjzVlOhSoZK83nqHLF/3Zs4Nb3ID3w/3VTLNqpTQYKydVq83Y6JgK7VXjD3cUS8GvPWyA/H
	4NL3cOojfg5kQgDvUZG5MBrpUivjbBkqUHiRiuD4IaSh/FOZ5NIxPDHbAZL3jC1Y76yBAvGVPhR
	itHBYusaJRTr8XCpw2F7i/G8HYEMfsMdrZ3vriHsAz3WM4Rlej6x+0zcwu/aVoaO/QZ2zVawqdm
	pDkPdcUX6Z+gvYFTtVA53dBhWfrH/LMR+Gr9K+CaFkP8qHU2n28y05IXcT2Ht6WIhMhF0BLqldL
	XVCUMoI2aDUExHtkaP1eGGU/WKwWU6ymH1kWmUCcEPWZlgLaN09q8i1cYgYUaxJX1z7qStjr/wA
	Kkqz9KQ3RI0kU2xpEuPKemb9BTOIbCFQGSGRo8l9846abyFvG36OWxwQ33FyWr+rfaAiF4f+I=
X-Received: by 2002:a05:6a21:4d91:b0:3f9:ffde:7cb5 with SMTP id adf61e73a8af0-4014e45b208mr41384003637.86.1796207312868;
        Wed, 02 Dec 2026 02:28:32 -0800 (PST)
X-Received: by 2002:a05:6a21:4d91:b0:3f9:ffde:7cb5 with SMTP id adf61e73a8af0-4014e45b208mr41383976637.86.1796207312220;
        Wed, 02 Dec 2026 02:28:32 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:31 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Subject: [PATCH wireless-next v5 00/19] wifi: Add Seamless Mobility Domain
 (SMD) AP support
Date: Wed, 02 Dec 2026 15:57:55 +0530
Message-Id: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK3yD2sC/3XNTW7CMBAF4Ksgr2s0/o3NqveounDiSWOJONRDU
 yqUu9cYiRVsRhrNfO9dGWFJSOywu7KCa6K05LqYtx0bppC/kKdYdyZBWvDgOM2RC+uddQZiJw2
 rn6eCY7q0lA/2mwoekYhnvJzZZz33gZD3JeRhukXNIeWbmhKdl/LXqlfZ7L1F6taySg687zWA1
 zGIqN8Xov33TzgOyzzv62jpq3pQIcDeqapUdFJ5A6iG0b2g+gnVlVqJymvXjUaEJ3Tbtn/ZA/D
 sOQEAAA==
X-Change-ID: 20260908-smd-16986850d725
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX1ShFMv1lPuQi
 ++ywyZZy7S4C2/tNg1IiE068IQ0hVrXtKwIvVBE+DDHtKwwBtvDahVCfBYlq/QeIKUi6vbUamcB
 aR/zTzDJyFE8eFk+IqG+OfbVeJTK/hIpRNF6uJXWGTeu+7/NUKtvnTsJaC/sKWHfhdSegEFTgQ1
 QS/E3IwnM0vNLUw5M8vsIywUOyzzz3J2IyxbVnIDj90n53IJehp/YmfnJdSVrV9bryL36fUF16W
 jK41e+F1YVeHIf9BnDRSAMlIzJrNxyjoSxcgEhyxMAhAfDu+zQYKyw/Rhf55B1SOE07++Mzjs8L
 D/wpg8l6FujJiCCYZBtDbo33KpVH48TFauvrsE5LmorBx53dbdb1ZDlEmhuKkBJjFJ1eN2c4VcX
 r5q9tNxGf078HodcYyz4B8Z1WIoQHCY7NoV41iUdiEgu6O791bAvMe/zvaEyqI64s3YLGTsoOzQ
 U5hsCKV6EQ2v0B8RUrg==
X-Proofpoint-GUID: q5GpkJGlq_MSAkafKF1OuaETCSJ7l5ys
X-Proofpoint-ORIG-GUID: q5GpkJGlq_MSAkafKF1OuaETCSJ7l5ys
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0ff2d2 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=oj_VlsrpTkSlttZXBpIA:9
 a=pcRw0M2nrLOtZIwx:21 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX0upgFt5+4vLu
 hdJU/pGkyFgioTxVpvO0QEWcO64AmPGZTbFuwTAzVRt7UTT0x5Twyioj1kVOtaR3R/zeV7IGaL2
 1acwtagM5FhFugtBm9fg/8NdwSNBVJY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

IEEE P802.11bn introduces the Seamless Mobility Domain (SMD) - a mobility
domain uniquely identified by the SMD identifier MAC address - where
a non-AP MLD that is associated to the SMD Management Entity (SMD-ME) can
transition from its current AP MLD to a non-colocated target AP MLD
without requiring reassociation via SMD Transition (ST) procedure.

This series implements the nl80211, cfg80211, and mac80211 support for
SMD Transition in AP mode. Along with a summary of the ST procedure, the
design of this series and patch structure are presented below.

The ST procedure broadly involves
  - ST Discovery and association to SMD-ME
  - ST Preparation
  - ST Execution and Downlink Draining
  - ST Context

The communication between the current AP MLD and target AP MLD are via
Inter-AP (IAP) communication (solicited and unsolicited) over the backhaul
which is managed entirely within userspace (hostapd) - as per the
discussions on the RFC [1].

The IEEE standard defines only the type of data that may be exchanged via IAP
but does not define the format and method of the IAP communication protocol
and keeps it out of scope (subclause 37.16.9). So, those details are not
part of this series.

ST Discovery and association to SMD-ME (subclauses 37.16.2 through 37.16.4)
===========================================================================
A non-AP MLD may use techniques like active scanning, neighbor reports,
or BSS Transition Management to discover the neighboring SMD AP MLDs.
Once discoverred, the non-AP MLD can perform authentication and
association with the SMD-ME and negotiate SMD capabilities. While
generating PTK, based on SMD PTK mode, either SMD Identifier is involved
in the PTK formula or only SMD KDK is generated.

 - This series supports managing the associated non-AP MLD that has
   negotiated SMD via NL80211_CMD_NEW_STATION.

ST Preparation (subclauses 37.16.5 and 37.16.6)
===============================================
The current AP MLD and non-AP MLD can use BTM frames to select a target
AP MLD that the non-AP MLD can transition to. Once the target is
selected, the ST procedure is invoked in two phases: ST Preparation and
ST Execution.

The non-AP MLD sends an ST Preparation Request (UHR Link Reconfiguration
Request frame to with Type set to ST Preparation and Per-STA Profile
subelements of the setup links for the target AP MLD carried in a
Reconfiguration Multi-Link element) to the current AP MLD.

On reception of this frame, the current AP MLD collects the non-AP MLD's
dynamic sesion context and attach it to the same frame while delivering it
to userspace. Userspace then sends this information as an IAP message to
the target AP MLD. If Per-AP MLD PTK mode is used, DH key exchange
happens in ST Preparation to derive the new PTK at the target AP MLD.

The target, once processed the message, will set up the links as rquested
and sends back the ST Preparation Response so that the current AP MLD can
send the ST Preparation Response (UHR Link Reconfiguration Response frame
with Type set to ST Preparation and statuses for each setup link) to the
non-AP MLD.

 - This series defines the layout for STA's dynamic context and supports
   reporting the driver-attached STA's dynamic context along with the frame
   via NL80211_CMD_FRAME event (this avoids roundtrips between driver and
   userspace to separately request context for the recently received frame).
 - The target AP MLD leverages the existing flows to set up the links
   (NONE -> AUTH -> ASSOC).
 - This series supports moving the STA to the prepared state (4a) via
   the new STA flags (subclause 11.3.1).
 - This series supports programming the STA's dynamic context via
   NL80211_CMD_SET_ST_CTX on the target AP MLD.

NOTE:
(a) While implementing the suggestion to follow the approach similar
to how radiotap headers are attached to the SKB, for tagging the STA's
dynamic context to the frame SKB from driver to mac80211, an alternative
approach was found.
(b) This reserves a new field in &struct ieee80211_rx_status as part of
an existing union (please see this patch [2]). Since this was simpler
than _pushing_ the context pointer to the frame SKB and _pulling_ back,
this series follows this approach.

ST Execution and Downlink Draining (subclauses 37.16.7, 37.16.8, and 37.16.10)
==============================================================================
When the non-AP STA is ready to transition to the target AP MLD that it
has already been prepared with, it can send the ST Execution Request
(UHR Link Reconfiguration Request frame with Type set to ST Execution)
in two ways:

Via the current AP MLD
----------------------
This path traces a similar flow to ST Preparation for context collection
and reporting to userspace of the current AP MLD, transport to the
target AP MLD, and ST Execution Response back to the current AP MLD and
non-AP MLD. If there is a Nominal Maximum DL Draining Period Duration
field is present in the ST Execution Response, the current AP MLD may
start the DL draining period to drain the pendign buffered frames to the
non-AP MLD.

 - This series supports moving the non-AP MLD to the execution
   in-progress state (state 4b) via the new STA flags on the current
   AP MLD upon reception of the ST Execution Rquest.
 - This series supports moving the non-AP MLD to the DL draining started
   state (state 4c) via the new STA flags on the current AP MLD and
   implements proper validation for these flags as they are mutually
   exclusive.
 - If the driver completes draining, the same can be intimated to
   userspace for cleanups using NL80211_CMD_ST_DRAIN_COMPLETION_EVENT.

Upon successful ST Execution, the non-AP MLD moves to the authorized state
(state 4) on the target AP MLD and the unauthenticated and unassociated
state (state 1) on the current AP MLD, without reassociation.

Via the target AP MLD
---------------------
The non-AP MLD might send the ST Execution Request directly to the
target AP MLD when the current AP MLD links are not reliable (RSSI drops
after ST Preparation, etc.,).

When the target AP MLD receives such a frame, it cannot collect the STA's
dynamic context. Hence, the context is requested from the current AP MLD
via IAP and then programmed on the target AP MLD. There is no DL draining
in this path.

 - This series supports fetching of context on the current AP MLD on
   behalf of the target AP MLD via NL80211_CMD_GET_ST_CTX and
   NL80211_CMD_ST_CTX_EVENT.

ST Context (subclause 37.16.9)
==============================
The following information are part of the STA's dynamic context and transferred
from the current AP MLD to the target AP MLD during ST Preparation and
ST Execution:
 - Block-ack parameters and timeout per TID
 - Next DL sequence numbers per TID
 - Duplicate receiver cache entries
 - Replay counters
 - Starting PN for DL individually addressed frames
 - SCS stream descriptors
 - MSCS Descriptor
 - EPCS authorization info and priority access state
 - WinStartO for existing DL block-ack agreements

The non-AP STA may optionally request that sequence numbers not be transferred
(to reset SN at the target AP MLD).

This series suporting ST is structured as:
 - nl80211/cfg80211 set of patches followed by their corresponding
   mac80211 set of patches.
 - nl80211/cfg80211: patches 1 to 11
 - mac80211: patches 12 to 19

[1] RFC: https://lore.kernel.org/linux-wireless/fbf4209c-4fd8-4047-96d7-7fa34d9ba44d@quicinc.com/
[2] Patch ("wifi: mac80211: handle UHR Link Reconfiguration frame")

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
Changes in v5:
- Renamed SMD BSS Transition to SMD Transition (and ST) throughout the
  series
- Used wiphy_ext_feature to advertise SMD support in ("wifi: nl80211:
  define Seamless Mobility Domain (SMD) device capability")
- Removed SMD indication in AP setup from ("wifi: nl80211/cfg80211:
  define interfaces for SMD setup and STA update") and ("wifi: mac80211:
  set SMD parameters for AP setup and STA update")
- Refactored &struct ieee80211_smd_ctx ("wifi: cfg80211: define layouts
  for SMD BSS Transition context")
- Refactored per-TID attributes to use nest of same attribute enabling
  stricter policy checks in ("wifi: nl80211: define interfaces for SMD BSS
  Transition context transfer")
- Replaced dynamic ST context size calculation with a static size in
  ("wifi: nl80211/cfg80211: pack SMD dynamic context along with frame")
- Removed netdev tracker from ("wifi: nl80211/cfg80211: add support for
  querying SMD context for target AP MLD")
- Removed wiphy_lock dependency from ("wifi: nl80211/cfg80211: define
  API to notify SMD Drain completion")
- Refactored ST substates to just be a new state notification in ("wifi:
  mac80211: add driver_op for SMD substate changes")
- Removed ("wifi: mac80211: send BlockAck policy in AMPDU action")
  commit
- Fixed up ieee80211_*() wrappers in ("wifi: mac80211: add mac80211
  support to handle NL80211_CMD_GET_SMD_CTX") and ("wifi: mac80211:
  define API to invoke SMD Drain Completion event")
- Link to v4: https://lore.kernel.org/r/20261106-smd-v4-0-62e39487f51a@oss.qualcomm.com

Changes in v4:
- Fixed clang warning in ieee80211_tx_h_smd_state
- Link to v3: https://lore.kernel.org/r/20261106-smd-v3-0-1723950e3cf8@oss.qualcomm.com

Changes in v3:
- Replaced deprecated dev_{hold,put} APIs with netdev_{hold,put} APIs.
- Split and sorted the patches to list all nl80211/cfg80211 set of
  patches followed by mac80211 set of patches.
- Relocated context layout and cleaned up driver context with standard
  fields defined - ("wifi: cfg80211: define layouts for SMD BSS Transition
  context").
- Split ("wifi: mac80211: handle UHR Link Reconfiguration frame") to
  pass @rx directly from ieee80211_rx_list() in ("wifi: mac80211: pass
  rx_data directly from ieee80211_rx_list()").
- Added nl80211 DOC for AP SMD operations in corresponding patches.
- Added SMD state based frame filtering in ("wifi: mac80211: filter
  uplink and downlink frames based on SMD states").
- Added DL Drain early termination event support in ("wifi: mac80211:
  define API to invoke SMD Drain Completion event").
- Fixed up commit texts and kdocs because of patch reorder.
- Rebased on top of the latest snapshot.
- Link to v2: https://lore.kernel.org/r/20260924-smd-v2-0-bb40094da1d4@oss.qualcomm.com

Changes in v2:
 - Replaced SKB extension with a mac80211-contained solution using
   ieee80211_rx_status to forward the ST Preparation and Execution
   frames along with the context.
 - Fixed cover letter, commit text, and kdocs to clean up the
   AI-suggested style and words.
 - Fixed the build failure from v1.
 - Rebased onto a latest snapshot of wireless-next
   (6c0b7357e3c7f365ec51dd8d2b626130ee983ce1).

v1: https://lore.kernel.org/all/20260908-smd-v1-0-65ad4ab30fbd@oss.qualcomm.com/

---
Pooventhiran G (17):
      wifi: nl80211: add ST sub-state STA flags for non-AP MLD
      wifi: cfg80211: define layouts for ST context transfer
      wifi: nl80211: define interfaces for ST context transfer
      wifi: ieee80211: define APIs for UHR Link Reconfiguration frame checks
      wifi: ieee80211: define API to check if frame is class 3
      wifi: nl80211/cfg80211: pack ST dynamic context along with frame
      wifi: nl80211/cfg80211: add support for ST context programming
      wifi: nl80211/cfg80211: add support for querying ST context for target AP MLD
      wifi: nl80211/cfg80211: define API to notify ST Drain completion
      wifi: mac80211: apply SMD indication and ST sub-states to STA
      wifi: mac80211: add driver_op for ST substate changes
      wifi: mac80211: filter uplink and downlink frames based on ST states
      wifi: mac80211: pass rx_data directly from ieee80211_rx_list()
      wifi: mac80211: handle UHR Link Reconfiguration frame
      wifi: mac80211: add mac80211 support to handle NL80211_CMD_SET_ST_CTX
      wifi: mac80211: add mac80211 support to handle NL80211_CMD_GET_ST_CTX
      wifi: mac80211: define API to invoke ST Drain Completion event

Rohan Dutta (1):
      wifi: nl80211/cfg80211: define interfaces for SMD STA indications

Sidhanta Sahu (1):
      wifi: nl80211: define Seamless Mobility Domain (SMD) device capability

 include/linux/ieee80211-uhr.h | 125 ++++++++
 include/linux/ieee80211.h     |  43 +++
 include/net/cfg80211.h        | 123 ++++++++
 include/net/mac80211.h        |  85 +++++-
 include/uapi/linux/nl80211.h  | 219 +++++++++++++
 net/mac80211/cfg.c            | 134 ++++++++
 net/mac80211/debugfs_sta.c    |   3 +
 net/mac80211/driver-ops.c     |  18 ++
 net/mac80211/driver-ops.h     |  53 ++++
 net/mac80211/drop.h           |   1 +
 net/mac80211/ieee80211_i.h    |   2 +
 net/mac80211/rx.c             | 141 +++++++--
 net/mac80211/sta_info.c       |  67 ++++
 net/mac80211/sta_info.h       |  15 +
 net/mac80211/trace.h          |  91 ++++++
 net/mac80211/tx.c             |  43 +++
 net/wireless/nl80211.c        | 692 +++++++++++++++++++++++++++++++++++++++++-
 net/wireless/nl80211.h        |   3 +
 net/wireless/rdev-ops.h       |  28 ++
 net/wireless/trace.h          |  60 ++++
 20 files changed, 1907 insertions(+), 39 deletions(-)
---
base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
change-id: 20260908-smd-16986850d725

Best regards,
-- 

