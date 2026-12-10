Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868509;
	b=FK/yi3eyuDYG2uN426mDzCn+tPj99C9HNGGpjrOMASLHdA9oh7T5R0ebL+olWuDonO/S
	 3MoHRq+/fuollzQGHSFbeXRg+gBeM3wWFeH920jrjPDcueqdXvWRq/j8TGRoULZlcOBqO
	 pgEmu7Wr4Idodxk8oqoNdpgsV49FfJkPao7ZDfereShgqw65DvJuxkkGxsbKskA/ayUfE
	 VN4TnJ4A9UB4JseSXh2sQ4LxFboU30CoA4E88GD0fBOE2Xgpq3aYdxix5him/fv79T5he
	 0N1PrmP6aGGPf9WqceV6bmiVX/q25BHZgTgFStM+9QTdAiAtD+BtV87CYQn/7+z7eLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
	b=ajcENWrmqwuPVyYGciPKhlQWPjkvw3DbX4GqtKsZtAmbH+CcQoba6WZAbxCNfqmc1yj2
	 JqQFG05QEo7kChZbRP2z1hz1Z3cIZhw9h6/aplsGca7V9c0coIDZA2o6QPKiYYf5wIr1f
	 N0jYIv/6I1vI5MPLDf9WDOwousona5z+LKWeq50Gy3203Ld++QL2lBCNyYjIYXBebvb3n
	 6X5o85wyZAWncoUYJixJHnb2I4vaT7PpQ6xBo2CSgReGHKvyXxmPbHQYnXmHMyGZAsI6Y
	 CScfYj2qOD3CluknGWh12N4afbJMnAoXDZ+q2SDm03uYByshNYJ9PZmJ4TAzHJMOPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RmnbQt/g";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWzu8eIG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88230606A32E
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88230606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmnbQt/g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWzu8eIG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ld7Pm2095468
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=; b=RmnbQt/gaEQJb4Kc
	M2xAlUDn2dUVj6ICnz7PsV5l8aGqSAwKxKKVEQNu4sTo+6AFcVltCy9I+Co5YLk9
	aK1XEaSoKpELubk2HcVUwwuVZNWhp5EhKPJU5zAZ0dZUSdC3CL+yDoYEKQobb61L
	LVmNSGRnrO4rFdr0eVrTftZnXjlb9se2wPaEKNI7lsx4POQ0MhdykatqJG4QnCRp
	zBe9BJz81QERYr0kpZbXBtqdnCQxzdhhgAx38QuqxMqG5vKQcGOOpVNVSZuWSuGr
	42kyPLzKVNwxBb038L3WkyGoc18bkkVBjDjTLyY9V9lGmXEho4cFSVpGjQY/FXuR
	MeyVxg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mujn11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:28 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so1210866b3a.2
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 18:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868508; x=1797473308; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
        b=WWzu8eIG3Idc02mCIfFNwjrCkdPCqKR5RA4ZsObWYgk2lzp0o+NjM7C+Eq7XTlLvz+
         fKr4sP8ufPCoaXVcL42awzSLSU6JRfWLaNNrUIqD4qYmHX28iQq2Uou0TI9onD9E3dnF
         PPrbbVw7LKoPc1dR1/OGslv2jo8s2PPyK8NgPmK7vXbNme7Cvg5F4zMbN06Np7ItjNvD
         674AHpSgRUKcTzCY8buI5Xi7yqtc+zsSCpxbofrae5k3Ae10S4yaGMVfDecfqsr7W3gn
         K6t7m66SUKmlKkTXmEKB7OcWJldVj4nyKvzCq/OXyu9sBOiniraLJBoJCM/ZzMIA2g63
         7LDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868508; x=1797473308;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkPLjiElu6oXo1d89dbchiVwpEAp3JXOvkllzYGPCc=;
        b=kSF4X6nCNndCllcYzoq33DAMltD203ssPtOo4ZBF98zM149/vzBnW0lLPyft2D02j2
         izRMcYhLB2m89apgKQWqPz2ThehSjRDzwb8Sa6ggFfH3F8cx1j6vsycK+91AqANBUQVq
         0x1LZsdqkIc3kLxu3GsQ7GOy6eTR7qUENhHAR1unOZxDuoWCIOW3m0Dzqlnob/YD39vJ
         IVtB3UEDItiYuX4a/U8q4Lads26I+ROcBsalchBAODDBcZgeGAjBP7Qst9KGSdL5Vauu
         lbYdSO0r1Q0h4V+NGYfDqgpYaL+7ox8kSVSeKcvzRZpKNhxAZwxHQbsUNOMndLDzRcY3
         4pVA==
X-Gm-Message-State: AB4q+uEZQ/n1F4LHIjiJaNW1M1nAgRapBSA5tLzk1nE8K8vYKtWurcU0
	DPzlZ7k3e29QQZUB/Vts96tFxRPQao5mFpbL39TXwV8MDNdtBd+JCCv4n9qfBRy+UL8w6fMbfNK
	hj9UGV/GJ6mit6qCbRShDWW+JKT4z/xy6C3u893+ZBUZiC+Ei8e1fsdOAt5YNYtyeETDm6CoLfy
	/nQF0z
X-Gm-Gg: AZFdTZegstlKRp3PZtqFFgfm/osLF8vWkhDWgWyjFeKPIYuAn4a7oBRVRwX4gdO5t4k
	JRAH8fzaBLtYcJlFYpJxARvquqO6NPoqxigO17Ic3FawtmK2klOzienWBG+5RinR+ifmrGQBZHt
	vDbib/n9okfUUULCwZ2FUq6dePbHiZ2vLAZVFtmGWgEiNKdD+YdgjLk6Dms+SdPbI+69CazSK2S
	kDWIrXbQ1iT6YmxxWiXUQGqX32I7vh9ais8t7TC1gSChS19fMCgtfVn5IVY6eMl4aqt/PwuzsI5
	ZSkcQ6le/4MlT4sFzzFWSxaS5J9uFzDOgiZwvEA0jK3/po0ItZPze5muIYCeUxMKAbD9coDulID
	N2qSVdsfCPkIZL+LMZAYV5mf23p+FalqK3Sl9dphrap8RK35jWMsuiMcOmqoC98RA6wJYITMRba
	k4qcPlz2mrcIO8rgy9Fq+1Q0l/mkoP
X-Received: by 2002:a05:6a00:1d15:b0:8e3:d926:3be9 with SMTP id d2e1a72fcca58-8e4fb9a4890mr4513785b3a.28.1796868508089;
        Wed, 09 Dec 2026 18:08:28 -0800 (PST)
X-Received: by 2002:a05:6a00:1d15:b0:8e3:d926:3be9 with SMTP id d2e1a72fcca58-8e4fb9a4890mr4513774b3a.28.1796868507578;
        Wed, 09 Dec 2026 18:08:27 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf10sm2752901b3a.4.2026.12.09.18.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:08:27 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:08:17 +0800
Subject: [PATCH ath-next v2 2/3] wifi: ath11k: factor out filling one
 channel of the scan channel list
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
Message-Id: <20261210-ath11k-sync-regd-v2-2-6b9a4f6cabeb@oss.qualcomm.com>
References: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
In-Reply-To: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b1a099c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=PYxnsgXHYamFJtHWfjYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: gEW1dbsvZq4SjAM34Pt3k3wFtqxKG-GW
X-Proofpoint-ORIG-GUID: gEW1dbsvZq4SjAM34Pt3k3wFtqxKG-GW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX1qhGdzDSZsBr
 y2GQvkeRDAdQd5AcylIC09Cc9g/ijuY7hhInwjE2+5oN5JhQ3yzw2hLPqXPbuJoiEt2cnp8bzpe
 MERU/HcEC9p5N2JCgJuFm4f0pDxnCow=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX+QqZMSMd8DMb
 N3LllanhDr5ToB6+dYCoXkR60/ZJMMmzQoUlXd4oeciDWzWFJtf9i6I6fl85P2zgLyHM3m6akTq
 +GI/nsHTuozfWru5CVw3jCof5I3Exavco55IB7rqs/4g+iQTfv3gXa4bpdNVy9jQjE/AjOkhmzm
 UfzMpEpkaYkewAsJTi8toAlKOmwssLZuDEOOxIHBQUvwzGPXr4Ycm8LXxnr/DTlWc5tYAz3+fhO
 C6Nyd/t0gv1A7MoHRmVOYOrl1rDiwIVwkVL6nHgrPmbAzBoZqco55W+UEDK88JPOfSb5R+Dwbdn
 fP3SILpwKBMn1VnFTFBvEw/bwkYttrguBrllypQiBZMv71pxYVq6NXTnG2FC/VKQjOsLYV3UU8m
 gPSln4Aci5J1Z5zkH0KP3GTBIjuzKXUkOMqr8v8GJGI7Jvf7Nxfhh6qzsRezvxuRA5T94F5CyhI
 v1FefJvs5O1B6tHZfDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100008

ath11k_reg_update_chan_list() counts the enabled channels, allocates the
struct scan_chan_list_params, fills one struct channel_param per channel
and sends it to firmware, all in one function. Move filling one struct
channel_param into ath11k_reg_fill_chan_param() to make it easier to
read.

No functional change.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/reg.c | 56 +++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 3f3273c5c87e..fc1c0b163a25 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -117,6 +117,35 @@ ath11k_reg_notifier(struct wiphy *wiphy, struct regulatory_request *request)
 	ar->regdom_set_by_user = true;
 }
 
+static void ath11k_reg_fill_chan_param(struct channel_param *ch,
+				       struct ieee80211_channel *channel)
+{
+	/* TODO: Set to true/false based on some condition? */
+	ch->allow_ht = true;
+	ch->allow_vht = true;
+	ch->allow_he = true;
+
+	ch->dfs_set = !!(channel->flags & IEEE80211_CHAN_RADAR);
+	ch->is_chan_passive = !!(channel->flags & IEEE80211_CHAN_NO_IR);
+	ch->is_chan_passive |= ch->dfs_set;
+	ch->mhz = channel->center_freq;
+	ch->cfreq1 = channel->center_freq;
+	ch->minpower = 0;
+	ch->maxpower = channel->max_power * 2;
+	ch->maxregpower = channel->max_reg_power * 2;
+	ch->antennamax = channel->max_antenna_gain * 2;
+
+	/* TODO: Use appropriate phymodes */
+	if (channel->band == NL80211_BAND_2GHZ)
+		ch->phy_mode = MODE_11G;
+	else
+		ch->phy_mode = MODE_11A;
+
+	if (channel->band == NL80211_BAND_6GHZ &&
+	    cfg80211_channel_is_psc(channel))
+		ch->psc_channel = true;
+}
+
 int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 {
 	struct ieee80211_supported_band **bands;
@@ -167,32 +196,7 @@ int ath11k_reg_update_chan_list(struct ath11k *ar, bool wait)
 			if (channel->flags & IEEE80211_CHAN_DISABLED)
 				continue;
 
-			/* TODO: Set to true/false based on some condition? */
-			ch->allow_ht = true;
-			ch->allow_vht = true;
-			ch->allow_he = true;
-
-			ch->dfs_set =
-				!!(channel->flags & IEEE80211_CHAN_RADAR);
-			ch->is_chan_passive = !!(channel->flags &
-						IEEE80211_CHAN_NO_IR);
-			ch->is_chan_passive |= ch->dfs_set;
-			ch->mhz = channel->center_freq;
-			ch->cfreq1 = channel->center_freq;
-			ch->minpower = 0;
-			ch->maxpower = channel->max_power * 2;
-			ch->maxregpower = channel->max_reg_power * 2;
-			ch->antennamax = channel->max_antenna_gain * 2;
-
-			/* TODO: Use appropriate phymodes */
-			if (channel->band == NL80211_BAND_2GHZ)
-				ch->phy_mode = MODE_11G;
-			else
-				ch->phy_mode = MODE_11A;
-
-			if (channel->band == NL80211_BAND_6GHZ &&
-			    cfg80211_channel_is_psc(channel))
-				ch->psc_channel = true;
+			ath11k_reg_fill_chan_param(ch, channel);
 
 			ath11k_dbg(ar->ab, ATH11K_DBG_WMI,
 				   "mac channel [%d/%d] freq %d maxpower %d regpower %d antenna %d mode %d\n",

-- 
2.25.1

