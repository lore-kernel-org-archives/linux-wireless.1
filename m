Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508781;
	b=2bspkELSbe/j6ImXXgXj7F8QDelDGcIR6mF2c8e6UvDRWGhRyPrKGy6h3qOX6Zdkf2Ry
	 AGmYlo5nOXE9iP0H1lJl/03rTdr5c1Lv2ldbnq8eokvSanCRq63IONuK2KRctRFkEqQZt
	 H61TO22nu8PJUyCeXlfdH6ZwaFIl/lOsAshglKSrJTJ6i3iC3JXnfkqz51c/XJUvLVp5L
	 hHKITb3PlSYDRcCkJJh6Sb8OUT6Laja4t0nQAmRaQLvmxoaY/87i0dEY47cpBZa0rCj1F
	 NwQohUOrgk+VDTLk6/sP258SbXtbffQdQzkQDteli5sZ9cH9oIM1i44gozXXVDHz6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=;
	b=4alr2VVkha1kx22hX9tR1wc/H4heixamrQam0stYhlt52hjstEEclB3H/XGCfEMuzP2w
	 Kf5ZhjIYaVIaTqUARkCDayimEo5J4sxfXPHIao10sLfp2HBqEc3TARWsZq43yFdH8PVEq
	 U6ccSLo5mzETp+diDr+KP+3zHIuNhiVH42ly3eh8qXhhg1BGABBjQeytWKgb22edWP7Vk
	 TmKZmpiZdsqiWYnefy4Ro2Tm/xaUEpopLBkbDrwjOBEgRXvF2qc7QqZjuFZ1kqaSKVnrw
	 Muytkys0mMnxZpYntuBLXYuZffq0x377C8R2oJB/vy4kydqkRfQcAt6iuHXwlZN1KNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B24TgOAB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMiZ5SDa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65757606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 01:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65757606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B24TgOAB;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMiZ5SDa
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0CHgk2279375
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 01:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=; b=B2
	4TgOABrnWSpEIc9Vf3OVW48Lu4s8A69mQJX2bhCEnnkj01QVmZBmNurE2zUt4Oln
	A5YgtljF0DdjSwwADfjVi3QfRggsQpNsi8y8PAN8em01KTZt36anPECvey4yQnze
	ptmbNsPGIHPnf+NwYRrKIEexZisEDnXPMaE/I+oDWVKVgcqGNGnRUzPbdpPNkLRu
	3yn86s8gcux5BLOpq28smSp8ncgHg19FG/wt6dVvheVvpb7OIWXD0hZ+y5HjHu8x
	IcVXEgVd0ROdeCaXKPyreXE7P45sIovQcHIXTu4/V4DHEWcTr1QF+ZqF9TMtfbBE
	1KDdN3s7UkNa91iR6gEg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rtnhk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 01:46:20 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2283d705fso3190572b3a.3
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798508779; x=1799113579; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=;
        b=VMiZ5SDaFknT1VtfAbm443NRSAHxToxcXeXASw9Feu/sCgVsBzgQCHc2Pwszcg9/sq
         8NwzSDoCnvjp69tacGG//hjX929fmeRCxuQ1gOx5hiwmGN++glP+GCaJIJbppPWOD0zE
         JwYJF0+HjBYMK+eZkAl1LGNQnVRpZNRgumEiqji/ep7J+OyOIPUXrdO+FW/rbLRobDmN
         XYvHi7rHtev5WohuuSPayPqxa8BPWoznEJssfyIKe/WeA5suVaRPmo1xuhzRM6GKnMRq
         AbBgaLOefECkjkAes444ISWDcEIojhArd3/tx9GL0SMGIPXjHqaRSpYT8wE5rJocW3/R
         OCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508779; x=1799113579;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=;
        b=BWlnC0pbb1aHiXZsykDXPHdVqvUs27+CIzGVtvqHGI5F5S2wXBqTAhSJWuWQKHwM7o
         o1MZmdsXfkuSyv3AguyZzOTeQbKNEqdMjWG3uYfybuvzBbJ6IEicnsDaGT3IepWytsSZ
         8H4rzi8kvPe4UX4BwrAkgg9ExlCagavttNtclZJjSVVSdiFdheK0nxwPiK7NMmpODoCO
         AeQsBy1xxc/xK0VjhUcHohJhdHKSnxEQqVfmru8O0ee/TJLcF86sYbRkozWyNdqLU+2z
         m14hafnhFF1zlnnn6kgotlbR2agn3b9jAXGuU77HYFPqFSrUQuHdlk5a+whs6R3kaETU
         mG4g==
X-Forwarded-Encrypted: i=1; AL+hErG+lK6WPJoGXe9OgvZ+qRzW8a98YPwsIPD2DbQoZPzn/tOHMb8uNNjxzZI1ZAco8BL7FoyIcYG7hDC6U8pfzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5TCEVDeBFV5ToNKJ2rWDyfeb9ZcEDMr0wXxSpfEirHcIWKYpt
	YIpo+1mwG5ZRnQA4FMbonUCU9sGd5wGP7ljm+ed0xhLvR16yCoJ0o+bZ9+W0AVqiYX6QRNwOKG4
	+IKTCJ4nlKgGMzCyurwGAtEgWWQOfZB7DIvjGv81g8eVbUfrHEA0kZKTrj4hSBVt+++ijYQ==
X-Gm-Gg: AZFdTZe6s24KnjOJayP/yMOUzGAeT51ZmzWdKbusiskAa88Vit7xWodsB85IWIuBdR1
	qR9qlFNMikZGcX1VMpUsKKY02656apo/2yvyu3jn+M62zM4GGv+xIabj2DabPrlkt1b5V84Nao8
	2MlkuJtEAVZg/9pQhQDTymG+Y/ge7CZaIPLzAz0khI+JVeOZ32gI/zWbnb0Kkxj5BqoiPEr6o5w
	/48ZGYv1h0e/vtgZUjXqZE+kxRi5j0wcyFFKfM09lYNNIsBR4c0sy128Us7bTKWsMGGoDwFx0iE
	Hhivm7YQiDV8UCZzfGugNrJnSc0yhxFxCCj+iw9A8osb+ytGZmWemo+OSDTMBOpM94QDvZXnxbC
	UtZfwuVlnkjFFAO139OtkDnUhhYufsp4U4R4Kh25B5yJb6Q==
X-Received: by 2002:a05:6a00:4109:b0:8f2:3b60:ff69 with SMTP id d2e1a72fcca58-8f274e372d4mr16363153b3a.58.1798508779018;
        Mon, 28 Dec 2026 17:46:19 -0800 (PST)
X-Received: by 2002:a05:6a00:4109:b0:8f2:3b60:ff69 with SMTP id d2e1a72fcca58-8f274e372d4mr16363143b3a.58.1798508778425;
        Mon, 28 Dec 2026 17:46:18 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm21333167b3a.39.2026.12.28.17.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:46:18 -0800 (PST)
Message-ID: <6b3310ea.9ac388cc.261f76.186b@mx.google.com>
Date: Mon, 28 Dec 2026 17:46:18 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/7] wifi: cfg80211: gate DFS multi-channel
 combinations by opt-in
In-Reply-To: <24f93fe6bdc50bcdc901afe9f014d6dddad22621.camel@sipsolutions.net>
References: <24f93fe6bdc50bcdc901afe9f014d6dddad22621.camel@sipsolutions.net>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAwNiBTYWx0ZWRfXzdYl+nBi2aNB
 Tyq28Al+9NnrRDprvBMrnwSw5EGL6UhsnU31yd+ad4R3SjDTvcDsHnqyYBSPka2TE2wDlLXgMry
 fBp9LIOvrg8pMNY275MOP2YXFD3OiD1jDJgeJESUGdTeTSpRsInEcJT30WO+Jo3/35JPg1ENyeF
 o1SR4TR7tpllJPuSSzAZttzfMgQRUmyR8MsnQxjAJBjE4mDd0Q2F4jHFdwFaolL5trO1PuMst5p
 VxpMG680IWEOz4lbuOvRkqvpHx+/T4slEPAD8dWV5bolJDdyZiXcykpYUSyPBxyYbE7XXSOvb2I
 kAtfo7hhrlm4MtpcHvbiRFC1ru8koMIMJXhFcsphWX7E2bHfowt3vb62QrbUinl0/DQ5HrUWerP
 b8iQwA69JLOo4ovjPID6hpUs/CnvRf3VTY8mEMZp4HkB4+Lj8DA39wrStxo1jM6LuVQlbDr4MgJ
 /WCylmQuU7gFlM2wr8w==
X-Proofpoint-ORIG-GUID: c_MzKdzksAQqTDF_IPL2qNrHjnlkQ0XD
X-Proofpoint-GUID: c_MzKdzksAQqTDF_IPL2qNrHjnlkQ0XD
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b3310ec cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=stkexhm8AAAA:8
 a=qrpsFICr_B1s7nOvd5IA:9 a=IoOABgeZipijB_acs4fv:22 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAwNiBTYWx0ZWRfXzbjmthrjmRXp
 2toNcROH3LFIfHQxeBs+fx1xgPwz51F0frEU0NLdB8/lrwBze4GC9OjmL2VFBP7K/RmLYyd0Hnd
 39DthGYpqkd0gIg5JJDWarDZZ0qfDKo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290006
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list


On 2026-12-28T10:15:52+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> On Wed, 2026-12-23 at 15:03 +0800, Hangtian Zhu wrote:
> > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > that advertise radar_detect_widths with num_different_channels > 1,
> > even when a driver intentionally supports multi-channel operation
> > involving DFS (for example, DFS + non-DFS AP).
>
> I don't understand how it *can* support this?
>
> I _think_ you probably want to tell a story here about multi-radio
> wiphy, or so, but ... then you need to have that story and also put it
> into the code.
>
> johannes
WCN6855 supports dual-band simultaneous (DBS) operation. ath11k enables DBS
through WMI (the control interface between the driver and firmware). The
driver manages both bands through a single firmware pdev rather than exposing
them as two separate radios to cfg80211. In DBS mode, the 2.4 GHz AP operates
without time-sharing the 5 GHz DFS channel.

