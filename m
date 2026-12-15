Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317184;
	b=Y8JwaVfCYMioRWdyBJsFNvhC+mbpMVb8Me2UX5PkObdqEX/Yhyp8AEzNbX74whyE6zL2
	 M8P1djZYxJvjXj3iTbZfuffVUDsklY2qO1A10PLCUoRiB//R4JMFAVmS5CQOARVfO8o2U
	 dSV4ARwS2HKVNFC2cfVNc9sNV9G3fvZMaRjiUdQeVXcsDZjCfIDJkFNkv7llC3jfBCa+n
	 gXixoyugbv1P5+0mOV4GHroeAEvVT3xttsDku6SANXE66xZjzaLxS4pUszTbZzjbEvK8n
	 mnStX6ERdJvJh+91PsLrMdP5/JbMeqcXIspn/Wb/CVuccuiAbKgaNat4CKfwPWWDNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gILwLFxQ3yKCi5BnaIs2zeSEErsxEuCXa+uYLGkB73g=;
	b=HY5QrBDRolmj5HiIqAklg2ksCeM002KjQGWRkqjSaduFJSPqNEytftKrEPw27559g1Mk
	 zji+w/X3SN6s0e+QCgeG4Hm94+bSL3xDrgZ0a3RDSPj4ySmvYBvtFh4ytunbejBkOhSx6
	 2e4B5VvHNHVeYcQqghultgzrCN+Nx0WYOqRrJJL9mAq9zrJv+TcHcj0FK/DDMU/lu/ocQ
	 0/i31K9la2bZ0Thz0C2cD4BrOilzaiwqoIwXpQ2QmuVkk7i4qTefdhAHWp/HSmAkMZTth
	 DvBbSzyPGSDdC5ReVPlQNjdaXu4XpFktJ0gmbdP0LhGnyPDo7AfMQHIGtiz9AbMFNwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkcBWFZP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iiiB+oR0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A6A606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkcBWFZP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iiiB+oR0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GECH3333494
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gILwLFxQ3yKCi5BnaIs2zeSEErsxEuCXa+uYLGkB73g=; b=JkcBWFZPKeIZh3C5
	ehKkyFSxq2IUEuHBEWEvCdffuxbFQjV20U2fyIATxmXicfhhoTfTWIvb9H/whtbV
	mAjBp3b5CrN4bw/T9gl5kbuW7vQCP3xclcr0v6mDSumAFA9sGi+L+LNZcmRCQJC9
	09zG8ipq43vGlKJbztPaNnnBsNkr4IlEViM61rro6z+LHsAj3I52mcbDqHym8dcE
	DmRwVjCaJNxNUtd9sQe/VAREhGhivFVgHBPR5zwMpDxhQ7VIHTvZS9uUNVdrWD+n
	aMECGeDFenQvCl52T/yunzqiHcOPEN++mv8DViUrMAPoJqLTcP1ef1+iuQdOOxnO
	TbcLFQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fc8b1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 06:46:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so5864835ad.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797317182; x=1797921982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gILwLFxQ3yKCi5BnaIs2zeSEErsxEuCXa+uYLGkB73g=;
        b=iiiB+oR08vr8WnUEZ/nR25xqRdXt/psW6xOAfBmmhUyQmEexUJ1U0DJTNAUkPSgUym
         sGD7/MunLB3O8yYH3zBi49XzwwPYA2GsVF50nDd6LBQ3CCNMvW/gzLcI+/kThjebBT6b
         lCPk8DQ6WK4A/O0SgEezvbHBuf9AbOMHCpjxMEdQCM5aiL4k86qY5PyK7sKyXAUKIQP7
         /zHpmYjqLzqcB1CDs9VSgiVjE79j1LvwWzf5zkKzXN4mWX7Vzhot8IWXXfZynoapXI52
         IjdPAG7CabcwAm1CslSgAhPKwT+Z2e2cnUxQ02A8a94E53Dc2Bkx+OB7GEixadxZtnYe
         D5VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317182; x=1797921982;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gILwLFxQ3yKCi5BnaIs2zeSEErsxEuCXa+uYLGkB73g=;
        b=rxNGkfm+cMQmAZoGicJtBoJ0MmkLQz5YfguTX3RQrNt1GD4hgKbSpMil4RKODy1mSU
         BJLS4JfM9ZXMoMheXj0k1iBgOrXvXMT5iNwEKmGnT0JpCc1BSEnvGo9ZK++x4irhg8Kp
         rH1aL2oa5l7JdHCRBLTbNL9eZzV/QQYL7RdfCIaFoOJDDWL8rRv4cf/Nx8TYtaw8rV7N
         5kRfjubawmSOttleDIdB016uaQMndKS5Fdn+Slp/vNDe5T7zL56iVarXVaJax+GpevAV
         RCPx7bX+mffyTeqgjJLstLTqAaWF6sXi95v7yCj1HXuZAy3e6uxVC70RMRPe2PJTYEU6
         3Y/A==
X-Gm-Message-State: AB4q+uHY/lQLOrMdXWUZfCve/MbRay2XNJos+dNu5YrfyTcxu+wIMTs7
	vWJ1aDQoN/SksKox+FWtvcBFsGVgK1sy4t4Y0ftTHLhe2hUL1t6BroUxR6SQZFya6ds2bK+EB77
	TBZl1Rg7lILHf2MI/5JybHfQhOTxtkTCcqitmkkp3nKAMcUUzaZJaP58QlntG74q6xfd/7933gH
	j17g==
X-Gm-Gg: AZFdTZcs0w4o77IFcRP4n4yKzcCxAp59vbNCDobyTXqtFIxfe3DJK+lSOyRGjZdHwHj
	6QeTYn78rOEph78AFl8YQ1P/x41YyyPq0sBvgs6CdM3xuZUW9JBHLjsR5hDnnmnCuQSy8t6VkDp
	2QFXPZajMbRVFkkAzczb2ha22bKOM8cqijgq3OnOqyT7P6BZ8YDFKrLRQLbIWlfn6sNDVczhtsV
	gkH/9nKtSQQIHy09qh9zb9xYz0KLE/QvU87PZ/vSiHo3Ii/I4bHzwoHsl+wIcghR2DIOCLBKcSF
	omDDNXcWNLFQuajiL8vhQfSCy0G60LcnYl+fU1U/h0ja/Q4Kf+tIphlvbqToxw6QB9MFJR8aGhc
	B5yOp7PxDHWx7LV50tihd9iOeTa9TR+Dh64suDYTPh1OcSpW+EBg99WGP2+DXLRNbgrTXFwSab0
	fR5uhQ+VyKGCsbZ6MG7XaFksFRqorVufrd
X-Received: by 2002:a17:903:1547:b0:2e7:67ad:8e9d with SMTP id d9443c01a7336-2f50416cfedmr9022305ad.30.1797317181785;
        Mon, 14 Dec 2026 22:46:21 -0800 (PST)
X-Received: by 2002:a17:903:1547:b0:2e7:67ad:8e9d with SMTP id d9443c01a7336-2f50416cfedmr9022235ad.30.1797317181258;
        Mon, 14 Dec 2026 22:46:21 -0800 (PST)
Received: from [10.133.33.72] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f50dc468c4sm7055425ad.40.2026.12.14.22.46.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:46:20 -0800 (PST)
Message-ID: <dc60f1b1-5353-4e8c-b128-1b2d4e13a233@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:46:18 +0800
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
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw
 object from ath12k radio object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfX+F0tWt6dlLtf
 ULMV/rv1yHewWxsYCxvTF/qhTt4fUptIln7y2foyGUITiC9+kbOOwJiDgRojZ+ugNYzBSHA7tsY
 8frHMcs3WrdCRh5p1sUAInhbk4YDJRx3IvQajwqLQxAg1yzcxMWZbWdMgrCEvTJINDbE4mEB1Yx
 sohhirPN3/s8CeU2EQDDsz4HvXHuySE9ErcLL7Fnm/ePkcZdatTRZqbRy3Utpbd8BB/hKy4kZQi
 xQFoPkOHAM9xuWKb/5iCMtBQHEgDEJjsLhE563+K+TBBB9J8y60S5W+ozm7FMoZU6OvfPcIZwhp
 l2VUTYPBvv60YGCAlh5jvn38MPjnw9omrPHca6MMKFA8+qoVdEUdQCYXysWwd789L2gx54RXC0J
 dv0Or1cGOEjyJjGSVp7BKpZ7KhGm1kkZZMFVe4HXXXSAkFHJMZKgQOT9YLlEdOoMsPyEx1FOQPA
 pwdwgZVoJ5Gb5MuAy3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfXyLnaEOMIMwr9
 7GOaTRDrQ6bsYXNu4i66k/0EuS6bDQVQS59GQ6lExEzdJ01uUsf2KmY26dzUBYh3bC1cB+kaSg/
 BrRtZOdhRLZY7kmjMm5Ia+UYJOssy4M=
X-Proofpoint-ORIG-GUID: TqwdrLqYUEBKiC52KHHvk_jvTwCQh3Va
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20e23e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=6tD5pRgg3ilNykwOf-UA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: TqwdrLqYUEBKiC52KHHvk_jvTwCQh3Va
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150026



On 12/12/2026 10:35 AM, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed through the ath12k
> radio object (ar). Avoid this unnecessary access, as hw is already
> available in this function.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
