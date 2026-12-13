Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157576;
	b=JME1bciks8vRCzIQ0weGTRfGXu9MUQaA/wHcJ7xz1z55nyEwje0Q6UojEGZ4CWMFw8PT
	 k9gLai1iaBg0y9Xc9t89y43GjpDY0/frxdEb8Deq/LoQ04rxdSnlnXRllcEyykyvM933M
	 g8MrgosaEl1o1/HINOvZaq9F4y7s7cwEORoZZQJwNjdy0VQimVXS7Y+Y4mjWPqY3LVpzJ
	 C+uDIKAT+GswxMYa+JnHNc890HZVjOu8Xfr94AV29Sk20zXL2dQvNGnYhd5QcJKjRRx/m
	 brw5YeyEdhmXlBrFAasR9NqqvJzGo7Kc55lU8amiDypiG01vbKQ0rCDXLJkjDk6bTiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X0VaVOpenh4LBbiy4cf9+Elk8pfG3GWlyVKDGyAcnHY=;
	b=i26iN8+E0gmVRKeGWAo0YqN7vZFAGbCduN9yvBlPD+TlNwICgI2QYw1UvOYZALYff29T
	 iKd/Xooh1fZgi46AjoSk0/FYWvz40gcu52Z1FhtVloTshPVdQuianZsOh3dDXUwWYdbfY
	 HVCYAbsfToG8t1IjKKTeYJDoxulvaZ2Ibm5bbTwgvRS6q5MyhJ/B0ivDmRDBqas8jE9SK
	 3bWTn8CzxMlOapGVeP+oZWEFf8d87+yA06olUKMc7vgV6VcfDEhuYi4eixi9WrEmVbDAL
	 59DjcfMrBgBsvmRUeTXQ1KcSPwkK5y2oB42dVxu2rtThcXlqjASlEXGt5VKPUIMu5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5r6dNTk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tmy/hCSV";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087FE606A334
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 10:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5r6dNTk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tmy/hCSV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTES2188432
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 10:26:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X0VaVOpenh4LBbiy4cf9+Elk8pfG3GWlyVKDGyAcnHY=; b=Q5r6dNTk//OhkISk
	4Sd58OthpCjSDCmfo1aLVBEooncaVNI/pAmcLgoa4lS/lbLIhjzH6ThzptRVfU8h
	zbcUey5ikmptHyCr/YbKVmTSHD+qt9c1I9TnYBwwb1q+zV/KXQWVh7qE64f/kPEU
	1uNX9LNMJ5TcWB/9HhfJQl3Q1jdW/w2HrqvD7lD0WCU2kPAW9pf5fkNxEDaJeEog
	R3Z/CbaLpRg5AAO1xFwG6eRsW3pcpCF5Tje/m2Kk5w+59qVCZnMKtoH+ovRB2YYP
	gfJddnM8VvvB2M/YVjFMid++LOn4/zkrs3nb1rV6tbXajDw9hQiU9fgGgMg+OqrU
	TBnGvg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq2fa5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 10:26:10 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so3943936c88.1
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 02:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797157568; x=1797762368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0VaVOpenh4LBbiy4cf9+Elk8pfG3GWlyVKDGyAcnHY=;
        b=Tmy/hCSVMIFaZBfbLjMlxsKq2WxGuD71c7ELmWXDPw/I9m8IyQTD++j/k/Q4rQP4GM
         ZpfOi2RdHUKxMMmV8w0JW1L65M4mf13ncrkHbt9siBktM5jw1R8OVCv4kUxyM2GslXpv
         e1ac/SuQIUYiLh/3N7oI7E/vXlIniFU3dHm0GKB2dHkQlwpIfTXn2xHuRAh2Dd/so0u3
         TUScfdz0KkdXrevKGwQxmOkppXCd0c43JjQyDyRQThxlQ3nj1vVxtT+ty5v49gckvnoE
         B1usqg+ZYwoEAoVd8V8ipcPeozazDwT7cvXMPu/EKsuRq35ZhaaMCY8oJTu8G5MOg0vZ
         Ycjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157568; x=1797762368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X0VaVOpenh4LBbiy4cf9+Elk8pfG3GWlyVKDGyAcnHY=;
        b=wtMTa7ocgibhiYmCyzfaTKbNDs8cTaRS4Hl8lqyXUr6U/t4K9TZfi0sMErl6CJhhfW
         ksn3JNfLaNDgR+tFA4sa3FLg0QkuVY9wDBlCaAbOecpQv2D+Xk9EqAXf8lsGuZVvQYHZ
         P4q+E8q9jAsyQtyUMmI4h4E4Z0Jf0UpBisUAFvbtvNWyrC414KfJEwr4wJw/2eHZhFBW
         ttQv0z2R0qWYrusxnzII7sZ4IcClyQdh99CGb8tWO3HSbad/SMRppnjUa+GZeCY2Kxx9
         ErbgqSKa53C0Xt5lUSfBDPvwD1yu43rWHEs+99FxBYJyi0YYA8hba/dxRoyreZUfrloH
         FIVw==
X-Gm-Message-State: AB4q+uHd7nmKRCnJtcp0CzxNF38LQJ/UU4SAhm321aVvwHDACMla9iFB
	qWftnPf5+xJhCLh0topbjAgHmGc6XS0cQWYcNoPLnY6BEshqZ+YUOQz9pibLd25w9l7qkStdIm+
	L5jFKF/A+mKx6SQsENEjwHJ7pv436H6F5FeJu6vz810RmfshQEnHdxo2v8Ln+orfyr/ZXGQ==
X-Gm-Gg: AZFdTZeITLXnYnxySv1OZc07mhjUG+0TtsYEnx6El94jysfsm/a4voZ2smSlHAyJAk3
	0hnISw2LtPsDz3BqPFVQ75p0O/wT8R1i9CEGOPL5XnIoPtkkZEhPs0vXUfHkum1PyY1Co9YpHgR
	zGpFvUipCZgTFwArIM6muHLSnoIAvaLTNRdHnvfv7rQht/q+QF6wgGUVrt3D+Nc2ipGcesS/4u4
	5CXpGVLrH+Jh7fBbLLbKh3Jq3KxvVsZ7k51Lu/HRdgEdpvOSR+mqWrcYVWJCRq1uXBQrLscmMtE
	W8XaCfNMMbc74fmRGXHFqUKprHsa4R1vQnKoWK9WSNmbyhQbp8vsW8p6fJq/wrXy2jpmzRPt+/b
	fCWuQx7mTXbSTRMqILVLaN9x3C/3Q1GEmrmlCanOzQcwttWDPre50gfNSNu/TGzkDAPZzj/EHLk
	z/ZBPcJIo=
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr5338057eec.38.1797157568264;
        Sun, 13 Dec 2026 02:26:08 -0800 (PST)
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr5338025eec.38.1797157567801;
        Sun, 13 Dec 2026 02:26:07 -0800 (PST)
Received: from [172.17.2.215] ([157.51.133.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7729041sm20239173eec.27.2026.12.13.02.26.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:26:07 -0800 (PST)
Message-ID: <fcc1efa8-e080-47e3-b78a-5ac8d86ff923@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 15:56:04 +0530
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2] wifi: ath12k: protect DP peer key cache with
 RCU
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261202055753.339220-1-aishwarya.r@oss.qualcomm.com>
 <c28011c9-f4e2-4ddf-812c-dea5655b2964@oss.qualcomm.com>
Content-Language: en-US
From: Aishwarya R <aishwarya.r@oss.qualcomm.com>
In-Reply-To: <c28011c9-f4e2-4ddf-812c-dea5655b2964@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA0MCBTYWx0ZWRfX8R8lT9Rutk53
 fsAC+v+ekwhMiiaEzN2V94KMIh6EJ5Gcw8Eckn1rejA6Fl5OrUXoAqWhjjLOTPXYI03YhLxdb6D
 a4VBKAWyQ+7zQS3iQtMH8SaUoHVIddxXo50rEDLITecj8lOco/+vzIngqgWFHyXE7/V30EQ3Oni
 0PQgG0absP5uIddglnwfYOz8hLPSIBu9I75rl12UHKI1Du/LVe4EVhsDpviBHh53xrpredN/zRc
 wQJY1c/zoNGEE5B6EW/TgjYlN1HVMztsaxVl+/Zr/R3bSztxm4WefgNLVg62J1wpJHB7Muc4Eri
 098EUAtpGuoXn3UlgwZ3MMwPQMwbhcES4+hJjV6UG+ZxYTM2uRvEuRjb+nsNDquMym7ibFrEDlh
 dIwwsH/fyi9d2naES25BQI8jVNtXNVOpeeZWiD7vxm4KfILNoAlt+AIGvvnZ9wxz2T0q/govxXj
 EAKXYjSJCdIcn83Luwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA0MCBTYWx0ZWRfX8k8DVNAr4l8k
 9vyoID4/Cw5XgM0UsI2Y5WuFpKDCHypd1jgVT/KNpc+bRz54qYUiKOtvEEQrIaYUz+Kgrfm1x7T
 TTywfA232BcssTzEIgpqk/ZC+qIJXdE=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1e72c2 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=n9P6RhsTCVM7hXfG9CUrzA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=n3_BwfDni315KQiR2KYA:9 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: T8Vo-4heNVvcYMxjJXRCfTNdPRHDeKXM
X-Proofpoint-GUID: T8Vo-4heNVvcYMxjJXRCfTNdPRHDeKXM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130040



On 12/7/2026 7:47 AM, Baochen Qiang wrote:
> 
> 
> On 12/2/2026 1:57 PM, Aishwarya R wrote:
> 
>> +void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
>> +				      struct ieee80211_vif *vif,
>> +				      struct ieee80211_sta *sta)
>> +{
>> +	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
>> +	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
>> +	unsigned long links = ahsta->links_map;
>> +	struct ath12k_link_vif *arvif;
>> +	struct ath12k_link_sta *arsta;
>> +	u8 link_id;
>> +	int ret;
>> +
>> +	lockdep_assert_wiphy(hw->wiphy);
>> +
>> +	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
>> +		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
>> +		arsta = wiphy_dereference(hw->wiphy, ahsta->link[link_id]);
>> +
>> +		if (WARN_ON(!arvif || !arsta || !arvif->ar))
>> +			continue;
>> +
>> +		ret = ath12k_mac_clear_peer_keys(arvif, sta);
>> +		if (ret && ret != -ENOENT)
>> +			ath12k_warn(arvif->ar->ab,
>> +				    "failed to clear peer keys for %pM link %u: %d\n",
>> +				    arsta->addr, link_id, ret);
>> +	}
> 
> missed one nit in earlier review: ath12k_mac_clear_peer_keys() now only uses arvif to
> reach ar->ah->dp_hw and sta to find the dp_peer. That dp_peer is per MLD, so the first
> iteration already clears every entry and the rest is unnecessary?
> 

Thanks for pointing this out. will fix this in next revision

