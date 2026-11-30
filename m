Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057488;
	b=q7LpkyflI4K4/Vjhp0Gpr1mmMkSWTHdibvj3++KoBvu8kKoV4dpRYhrjdtQV8O5uO7Sm
	 4qN4w2PnR5f28sxCSaX6z0xRsoVQH8S5cBCncr6TxaN7cdl4bCBYOq9RVDisHEFggjC1M
	 81D6CQzm7/kWeZ/hWygfOCdLIdh5Yrz4/GDQ/1wf1HbY1UyUHPmy8vFq5hZaxb8mJr2sZ
	 uuANmeDCe3E7U53yNQTugFOkORH0Gs4zAG5/dfO/xo0Aji3FLgJczsq6hGlB7pB0YwOpO
	 qxXj7A5K4TCikbKPl/8Nous9qVQ9Kw7tmYq72AR8rHN5IFWyIR0NHAwa3VqneGdKT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cbQrzZWzZht7HnHZ+adHvfXvpfnCWm9SPD7WH/iwDWw=;
	b=gH7A0y41Cyz+rM1v4rgnh1MLgTPln550L//7h1VIg7BHWdAfsFiZcynb+d1r5M81yRbx
	 pXINUvOR50XZ70a69Fj8u5rAEp/r7YV/CVZ3QsFCMsm0hos+bWuUiduknLg3/AD8MSejm
	 73AVZWsJ3wdk+mvJo9NBA8lVV7Wb2oskHZwsMPwVp/auaJO6SPqJBOmqV3PmayXKE20CY
	 2HXHuQh5ZE4bn4MJUSql44cfrlydpfmojAx/iTWel79P+HQompcuOSWYcQhTAozPq5wbV
	 uOwHxlWZEuI2IJ6Rx4ChBDw4jAx60o6Fb7tSUPSJsECE0ILfpfHQDWIhaPtil4BgfpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cWlQXSYZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqXN3TTw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7EA606A325
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7EA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cWlQXSYZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqXN3TTw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuTH2556644
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=cbQrzZWzZht7HnHZ+adHvfXvpfnCWm9SPD7
	WH/iwDWw=; b=cWlQXSYZBOAf+PgKTX+pwOwJ/iztp3lddTNDUZ2IlCjmJ6d15dZ
	w/PkuwuHSTTKsdkBOW7ZivsHEXPdMWFw309lN0G0YM9ajtfh3Q+g2dTB19PqMb0t
	/qyCmyLGkpJJ6j/V7ko6LJ0FvQsHawzJHOYOI24VXOb6xpbh+FGxKQSYFhTsN4KQ
	3kSUESCOKBQaJmN9oZ+4KrL7pYJtHK1GCpa2TUtG49dS7JFJw1ekZWF2lEWW4AU/
	X0XTy2Cu6q/BPiboLqXksftvF/55sgqnGyTb1aTq0ja4lkpVQFJSLILSZfZgN44t
	lVrYn3A4udw5VidGW44EewI0tX/HqH87+pA==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wft8da-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:26 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b16539e0dso6707256eaf.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057486; x=1796662286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbQrzZWzZht7HnHZ+adHvfXvpfnCWm9SPD7WH/iwDWw=;
        b=eqXN3TTwFQ41Dpw+S4jqDA9ZUNxAIO/ZfTgot8+8SOe5Oy2rlcpo1P47kum2u1QUAf
         RUKAMHHqcyfuCBy2Kfa+3TTJpvzn8JjyB+JxiJjO1dNJYWydxX14ap/DGxQI6xHxc3UY
         qJqTMKhIvkes1uCBdvkFdHd7A25zC7oXyhCE/uWHHK6F6DacaGU7OAvn4GKFzmtQQmB3
         mw0vNk3Lm9kiiWx78CTddwIJhg1xqcjpRQNHgNAsoYTxWJgdo7tP8XT/2c+tH1GSHTsM
         hzTy5IM0c0GG7/u04WrRS9fo4K5haR603eSUtfylsXSMBb8eIXTxbHVVD5kwm1NTyvmQ
         005A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057486; x=1796662286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbQrzZWzZht7HnHZ+adHvfXvpfnCWm9SPD7WH/iwDWw=;
        b=UCkW95u2rSwEYq8tguTrAlqCb7yDNLV7DbmHzp4XHlLKF/VK+ViWCzfXKqxmL3ArXi
         IbWytvfHd7mLif+mm7ba9Fd2ytWpj/ly1Lsw3PbJh1/62+XfpZgD79qORfdTVukrHDev
         7slybIWRsXja9SUgGrVkIGnXnzSI0jUqTPMz59AX3gk9RwpejHm/xRY+wctZY21LQqKW
         0tA7quQdyRX0wn1STHGCPiI7tp8vgYFG9F8yvFd2TDfi1kZqhC0m1BknW/q3pzBpO63b
         lSbtLidfPscPyTvKFruWpGccX+3YJAfBJ8xntkxwu7OhfAGqnaNr0Lvn0nyPmaC6oVd7
         5yfQ==
X-Gm-Message-State: APuU4Z8Dpn5wYjqwq6kBeiGvu9rR7/VYb9gQHSrWSsumCsVfLXKR0tQn
	/7ipXcxtM4P8GCpQEVgPQEytSLaX2Xwojrwnq/8hdmPFQDGnh+oTXXf/yFbdvp6Y3IURLwYFz6z
	KH/7VxrZk5jQLjo7pSiIYMLTK/a6ycTYGdwc5772CV546ubfWOfPIpmMNGHtWSnPMpiVG8w==
X-Gm-Gg: AZFdTZeWC2V/qdYeC5+MLJPR11vH+/lQ5rskYbUJeMqNtD3vLKRAh6hVIRI6Oo/aTpB
	Pdhp9rX4kWjdeI0sygMU3DdQ3/wbjAW1sg0eBraIGEhU24AGJ8GWfrMmtNbPWqxEIqEroGE3YGp
	3X4Rs1H2mjbo05PBtRmpgm/uKXkWg+rENdZgxszf8B2sq41+P2SB43BgrIjEUvs5FjV9mV19hWR
	F1Z+YniZeOqvbhHLewglogKnPIcbD9rml6ZznkNi0ATDjBWVsWedLdF/cyF1gVxwtUvq54o0JWe
	8IC9d887XgEXNY7kd0L+/FY3SZvZuUA/HjivL7fqFC+gtiwgGfxzUUSmvwAno9P/dfXPlue2KQl
	nk7635cftuDV5FSc/MNusMo+BFwKQzMQPiUtI3f4ozvYSky2vPKCDsHK7r+MI78/cP8yA7owPZE
	sjTgocb0UmcFw=
X-Received: by 2002:a05:6820:c5c7:20b0:70c:8247:fc73 with SMTP id 006d021491bc7-71b3959752bmr18692638eaf.81.1796057485818;
        Mon, 30 Nov 2026 08:51:25 -0800 (PST)
X-Received: by 2002:a05:6820:c5c7:20b0:70c:8247:fc73 with SMTP id 006d021491bc7-71b3959752bmr18692610eaf.81.1796057485344;
        Mon, 30 Nov 2026 08:51:25 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:25 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 00/21] wifi: cfg80211/nl80211: add NAN offload support
Date: Mon, 30 Nov 2026 22:20:47 +0530
Message-Id: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX7VwPkBuufO8Z
 S2o6Q1sn6rohiVU2avJmCztMomaC2dPkKW8Qh1yGOvYL+Huhpho3ASH4FqW1IFkcY2JIpUgwZMa
 UzCdGdGXhlwaq0ijOHY46oemc3YgDc8=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0da98e cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=6vUxKK6v3uNhdW5GPbYA:9
 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-ORIG-GUID: uK-_J8VxJ632zIo0tdsMlmFf9wZm62yW
X-Proofpoint-GUID: uK-_J8VxJ632zIo0tdsMlmFf9wZm62yW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX+MKDkbUvw6Ui
 inRav0I9Jx7AeyDZ944Ufdsk/i1MwsxMJAz1kss23nc0bPLFL1bXTBlyqC1dveYaOQz0WqA1Tdc
 KYRydGUQL2Vmi/fFm391c0ZDviemsA6a6XhlFweQZIQF2Gl6Eb/RMTYIUO3IdFqi3eUsk1mpPza
 N2/mjPKXWqE+GjzsjToiode+EOqTcQcs8tV4+M6AbUbdMJtETS3yH648PtqjYhR3JGhmVOSvHcA
 +/6xDYTpfqzIhUaCcTaa716eRjjsoku5Sxqlj9Bdw0XJUVFyIv9z8ugoFMA1BY4gb2QkutbnDUV
 I011kQSg+yfLaRuhMcLKdYgdNj+8vttZkh4J7vnUNhP2NaXBgFKyJ/QYjGo7vg4NYDC/qyX7dVD
 RsHjmE3k4LkEOrpNs1tI/4VdP3iutb9GLH2jZ5XS2FBf5Z+nF+jLRrvYtLSOHR91ZwuS6mm8I3a
 Fu+hUhfQVVOzeAB4YlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

Add cfg80211/nl80211 support for offloaded NAN ranging and NAN Data Path
(NDP) session management as defined in the Wi-Fi Aware Specification v4.0.

The series adds request-based and discovery-based NAN ranging interfaces,
discovery offload extensions, and NDP offload commands and notifications
for session setup and teardown. The NDP interfaces carry transport
information and NDL QoS requirements. The series also adds publish-update
support, extra NAN attributes, group key capabilities, an optional 5 GHz
channel selector for Instant Communication, 6 GHz channels in NAN
schedules, and a Max NDL Idle Period setting for NDP offload.

Offload interfaces are capability-gated, and 6 GHz NAN channels are only
accepted if the driver lists 6 GHz in its NAN supported bands. The
Instant Communication selector is optional and only changes behavior
when explicitly requested. Driver and firmware support are required for
the offloaded interfaces.

NDL QoS is limited to the Minimum Time Slots (u8, 0 means no preference)
and Maximum Latency (u16, 0xffff means no preference) fields of the NDL
QoS attribute. Traffic QoS parameters (TID, service data size, mean data
rate and maximum service interval) are not included for now, since the
specification does not define their field widths or units. They can be
added later as optional NDP attributes.

Changes in v5:
- Add two patches: allow 6 GHz channels in NAN schedules, including
  320 MHz channels described with the NAN Availability Extension
  attribute, and add a Max NDL Idle Period setting to the NAN
  configuration for NDP offload.
- Document that userspace must not add NDI peer stations or their keys
  for offloaded NDPs only in NL80211_NAN_CAPA_OFFLOAD_NDP, and drop the
  unenforced duplicates from NL80211_CMD_NEW_KEY, NL80211_CMD_NEW_STATION,
  NL80211_ATTR_NAN_NMI_MAC and WIPHY_NAN_FLAGS_OFFLOAD_NDP.
- Refer to the NDP callbacks as &cfg80211_ops.nan_ndp_initiate etc. in
  the WIPHY_NAN_FLAGS_OFFLOAD_NDP documentation, and use the
  &struct_name.member form for the other member references.
- Fold the leftover sentence in the NL80211_CMD_NAN_NDP_STATUS
  documentation into the rest of the paragraph.
- Drop the note that the publish-update service information is only
  valid during the callback; this holds for all cfg80211_ops arguments.
- Accept only the NAN Identity Resolution attribute and Vendor Specific
  attributes in NL80211_NAN_FUNC_EXTRA_ATTRS and reject other attribute
  types, instead of documenting an unchecked restriction. Drop the
  sentences that repeated the USERSPACE_DE restriction for the extra
  attributes capability.
- Rewrap kernel-doc and comments across the series to 80 columns and
  refill unevenly wrapped paragraphs. Wrap code lines over 80 columns
  where this does not require breaking user-visible strings.

Changes in v4:
- Use strict netlink validation for NL80211_CMD_UPDATE_NAN_PUBLISH.
  Generic netlink does not allow relaxed validation flags for commands at
  or above the family's resv_start_op, so genl_register_family() warned
  and failed, and the nl80211 family was not registered.

Changes in v3:
- With NDP offload, userspace configures the local NAN schedule and the
  non-evacuable channels. The device negotiates NDLs, including NDC and
  immutable schedules and their updates, within the local schedule and
  honors the NDP QoS requirements. Only peer schedule configuration is
  unsupported because the device manages peer schedules.
- Document that NDP offload covers all NAN-supported bands and that the
  device supplies band-specific capabilities and regulatory information.
- Remove the NDP channel request attributes; the local schedule provides
  the NDL channels.
- Add the NDL QoS requirements NL80211_NAN_NDP_ATTR_QOS_MIN_SLOTS and
  NL80211_NAN_NDP_ATTR_QOS_MAX_LATENCY to initiation and accepted responses,
  trace them, and reject QoS attributes on rejecting responses. Report
  QoS_UNACCEPTABLE when the requested requirements cannot be met.
- Build the initiation reply and reserve the NDP ID before calling the
  driver. If the reply still cannot be delivered, cancel the accepted
  setup through the termination callback.
- Replace publish updates through NL80211_CMD_ADD_NAN_FUNCTION with a
  dedicated NL80211_CMD_UPDATE_NAN_PUBLISH command keyed by a non-zero
  cookie. It updates only service-specific information; a zero-length
  value clears it, while other parameters and remaining lifetime stay the
  same.
- Replace the Instant Communication frequency attribute with an optional
  NL80211_NAN_CONF_INSTANT_COMM_5GHZ flag. It requires IC and a configured
  5 GHz NAN discovery channel, and is independent of Discovery Engine
  offload.
- Remove the termination-command documentation claiming that other NDP
  attributes are rejected, and remove the unused local variable from its
  handler.

Changes in v2:
- Reject both NAN function add and delete requests when the NAN Discovery
  Engine is in userspace.
- Rework NAN function configuration with separate Data Path, Security, and
  GTK flags; move Pairing Setup and NPK/NIK Caching to NAN configuration.
  Validate CSID arrays and PMK sizes, securely free PMK storage, and clear
  request skbs containing keys.
- Replace per-field NAN match attributes with the complete received SDF
  management frame, its frequency, and RSSI, so userspace can parse peer
  attributes directly. Pairing Verify is no longer a dedicated API field.
- Make ASAP and single-burst behavior implicit for NAN ranging, and add
  NL80211_NAN_FUNC_RANGING_REQUIRED with NAN FTM capability validation.
- Document that NDP offload owns NDL scheduling, NDP keys, and NDI peer
  stations, and reject userspace schedule commands that conflict with it.
- Tighten NDP validation for local NDIs and security parameters. Let the
  driver assign NDP IDs and select NDP or NDPE based on peer capabilities.
- Add transport information to NDP initiation, response, request, and
  status notifications, and let the initiator request an NDL channel.
- Redesign NDP notifications for peer requests, setup results, and
  termination events.
- Add publish update by cookie, extra NAN attributes for offloaded
  functions, and group key capabilities.
- Add Instant Communication channel selection and validate it against
  enabled channels in a NAN-supported band.

Changes in v1:
- Add a patch to pass the Instant Communication frequency for NAN
  Discovery Engine offload.
- Reflow the NDP PMK and PMKID kernel-doc descriptions.
- Remove an extra blank line in include/uapi/linux/nl80211.h that triggered
  a kernel-doc warning.

Kavita Kavita (5):
  wifi: nl80211/cfg80211: add NAN ranging FTM capability
  wifi: nl80211/cfg80211: advertise NAN ranging support
  wifi: nl80211/cfg80211: add support for request-based NAN ranging
  wifi: nl80211/cfg80211: add support for discovery-based NAN ranging
  wifi: nl80211/cfg80211: add ranging results to NAN match event

Shivani Baranwal (12):
  wifi: nl80211: reject NAN function add/delete when Discovery Engine is
    in userspace
  wifi: nl80211/cfg80211: extend NAN function and configuration for
    discovery offload
  wifi: nl80211/cfg80211: extend NAN match indication for discovery
    offload
  wifi: nl80211: add NDP offload capability advertisement
  wifi: nl80211/cfg80211: add support for NDP initiation in offload mode
  wifi: nl80211/cfg80211: add support for NDP response in offload mode
  wifi: nl80211/cfg80211: add support for NDP termination in offload
    mode
  wifi: nl80211/cfg80211: add support for NDP request indication
  wifi: nl80211/cfg80211: add support for NDP status indication
  wifi: nl80211/cfg80211: add support for NDP terminated indication
  wifi: nl80211/cfg80211: support updating an offloaded NAN publish
    function
  wifi: nl80211/cfg80211: select the 5 GHz NAN channel for IC

Vinay Gannevaram (4):
  wifi: nl80211/cfg80211: allow extra NAN attributes in offloaded
    functions
  wifi: nl80211/cfg80211: add NAN group key capabilities to NAN
    functions
  wifi: nl80211/cfg80211: allow 6 GHz channels for NAN data paths
  wifi: nl80211/cfg80211: add Max NDL Idle Period configuration for NDP
    offload

 include/linux/ieee80211-nan.h |    2 +
 include/net/cfg80211.h        |  488 ++++++++++++-
 include/uapi/linux/nl80211.h  |  376 +++++++++-
 net/mac80211/cfg.c            |    2 +
 net/wireless/core.c           |    4 +
 net/wireless/nl80211.c        | 1290 ++++++++++++++++++++++++++++++++-
 net/wireless/nl80211.h        |    3 +
 net/wireless/pmsr.c           |  110 ++-
 net/wireless/rdev-ops.h       |   64 ++
 net/wireless/reg.c            |   11 +-
 net/wireless/trace.h          |  451 +++++++++++-
 net/wireless/util.c           |    3 +
 12 files changed, 2749 insertions(+), 55 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
-- 
2.34.1

