Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609842;
	b=QJSOpasp/z6OcvnOR4XEa6L6fv3r6DtmdcIdf+CfV+hUEmS7X1bVNU8t2BqmpnubK5K9
	 Q3ocPkJ18lVgrWJ86/9PjnaG3FZHaS9efB0m7xsFioUFgw8eQLtIi0jOVKYe9WvPDrTci
	 lhqWFt5Lq7fZQ0IMCoukKw6mShH3fw3K+FU6d8K2vC9xsFSxvxNzovwINL7pGKU001lWI
	 qSq1/18CP0VVscLsBu2J9TUtimqrsp8ASfP6iVfVoOyQkxp/gi9my8pu1g2midSOmN9UH
	 yUQ77eQTD0bbZdffz0tJFUFOQsIIQ0WJxuJ0Kh8xAnWU2Bdzk+87Dqufi302W2d4TMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0LTgfdRwxmyJs0BRA0BzJimcbaCGI7EyQPs3i/fVsLI=;
	b=wAlB+nrOTQA4w5dAOSL5XWCL4aRikJC+IgXcyaACQkbCTCKIUpQ5yuigOGbDAYbBtwYR
	 w4vdKSWoH/l3xblch7CYBJRHsUzLlTRCGrxGKlmEXgB19QBAcdQZ1Qa+VK8YSnFG9sk0u
	 bNAvmkYoanhzZm9nYKZQ+OTAD+Ki5drfwONiwsvtW0V0F0tG47YjF2VwucG+keHCn4zY4
	 2Ql6UK7AcKYchO+MbHpwuuBt63pfovu3JEdJyXuHnZyDcT240EXbG8nFWgHNz/WpJIY1/
	 r6t9Hzmmu766pb88p+Bm7R5piZ3KjBamTeHG6C9lpukv2iFlBijewXZ+XMgc2OEuNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZVycCUu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MFDlbd0Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F49606A322
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 02:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F49606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZVycCUu;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MFDlbd0Q
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706kWc1027693
	for <linux-wireless@vger.kernel.org>; Mon, 7 Dec 2026 02:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0LTgfdRwxmyJs0BRA0BzJimcbaCGI7EyQPs3i/fVsLI=; b=pZVycCUuaTE6GHVW
	4pppRT+twQK62u4Y7odQMm1iBWNBo4GE1H/szIYQ3AFPNMefkt+v0W9iiuLLBvwb
	K6G/5P1UqNZpjiL8QxtZSTNo6t9ZqZhJgrXx1xcsyoaR4VErComtsf/conDzhn5F
	yFXp4K0Q7dmbbSJaBX4Pc9J10Bgz1Dc3pOpls3ByDhrviFiFWxWaWLFnhWwnDok7
	Hndzg2l7CW9h7zWJJxsS2XnAXvVfZ13I/5zQtksbLVo9o+qPefy5udMfjKwdCvos
	XlXX+1oSvBSPT6lSlCSySSYg3erAYoyu3vk2RuGXte7fwbg2dnY65ID9Ix+/lPCw
	g6HxMA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8d2u3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 02:17:21 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso2905486b3a.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 18:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796609840; x=1797214640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0LTgfdRwxmyJs0BRA0BzJimcbaCGI7EyQPs3i/fVsLI=;
        b=MFDlbd0QhPl0u9VMyDHWnx1kMzandQ5dWSY7pej1vAiozMHj30HJTr13rZbnaakYlf
         hmARp0M4mm0DDCZg2/c4Ydt3zVT5IgoXAVvJ6mPgt5wmoMo1AaUPEedbiX9t+3IqfQjg
         aP+qjdkILPBVmcj1+lJN6YTfT1wgdWrUuUI6HtoFvDd6EANCOQFfYNNyyQrdDZLdRzUy
         qP/XSKgUXOR9hjnvHCitxIhiCOG7SUKh0pWDcAA47Db5UlG/PYpC+xreHRM4VqeiVIoP
         mKZyGuZTAug66wO4gAFoPzlcO/1QT1etQ/V1OawiSJQuHmISGapkMIrlijJKMOAm4uXo
         hBWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609840; x=1797214640;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LTgfdRwxmyJs0BRA0BzJimcbaCGI7EyQPs3i/fVsLI=;
        b=siwbGeRaOezylMa7FzwAK59uwvCTB3Ea65PooiPu6VnEDrvidu+JhgcsFsMuhOSwG2
         8aDCtm0Vzqx2TlX4//tdyUzWQGzyWRx9maBQ5N4uJdylCLb+yGfLqLX25b3zmBGSc86O
         HmRUWfyze8tW/rBmBz6daaaFVEuddDXIURP52yuBYEY4q53zYiGVu5eOAfkq3FyENElI
         uCzn5LlAmbOCQjmDDPLTHQgyEJtbM+JFTh884zwYy4i9RoKcFa9v4aCaKproiXq7c6GC
         XDijjd11zBiS4zGLVa9dExgVPe0u9bzw76IVKdne3rsiHxxfKazu1lx+iVSkutCfYN6O
         qEBg==
X-Gm-Message-State: APuU4Z9w1ZMurkHrHaoqjCF8yyIo+LmRE6pdtm7lvSiZJ9v2UmBZPLbR
	0bVneU/UQXnLS9TnB1q2L/7IATuBIa+XlgKq7bA4PyZeyWrXveikGADIQjBxjyknxXTugf5rGzc
	Ic90ueniD3SayQdWJFAcdz/D7z41bsb7/LV0XaS5MAe0mLxxObIb/jFXOGQgYsPJMW75pJDsYCu
	Ez3Q==
X-Gm-Gg: AZFdTZcaJTks8473zn8PUp/XyajSpknKxyz6ry0gqpJXYP2KgpddQlHLUzypu3+0MLI
	Ntz1axbzpyBdoklt1OSp1gJ/++Uyy/RiqZe8qnqVKZtMh6KQF0yXGgC7Yjc+PQoB8m5KkT7zOme
	3p42DoHJXjc0LdAft3RVPmhDT0bquNmEc5MNfU0SLA9e7oc+7osrS9hgOIud4KvQ78IDPaUd5vl
	f5EiS+5mZPoAb5ZwkBRSeNORKj5Y8MXVEUrVBe8Y7P0HyETrUyaPy4PFMnLfIa6WzQMTY/Xx1NY
	IPj73KG+6tiyRLMHd3zdfwJ+7JiHehjq7Se/MV+fKIIu6X/BzoTPOVulEF4huXuHjoMJf78GY2/
	lLRb1tDK0zqywD1DkXRuqD3IgqifiPZdXlQ4pj8VGusbfyxYSOlYVJriJdKvjKs2LPMicbXad9Q
	L38wI=
X-Received: by 2002:a05:6a00:6c9e:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8de2e7c391dmr8087439b3a.52.1796609840331;
        Sun, 06 Dec 2026 18:17:20 -0800 (PST)
X-Received: by 2002:a05:6a00:6c9e:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8de2e7c391dmr8087416b3a.52.1796609839802;
        Sun, 06 Dec 2026 18:17:19 -0800 (PST)
Received: from [10.239.104.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm5010750b3a.13.2026.12.06.18.17.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:17:19 -0800 (PST)
Message-ID: <c28011c9-f4e2-4ddf-812c-dea5655b2964@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:17:15 +0800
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
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261202055753.339220-1-aishwarya.r@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202055753.339220-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNCBTYWx0ZWRfX/fq3Bcyg03PJ
 JbIHTEcZJlIz49FPCxFng4YyG0qkFPvme0qCKQb6p6Q8rLbLG8TykGAdZo1Yc0CVRrIRAMunoju
 VcxLrI6WcvwT41IN/hwyHuIpERlQSvE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNCBTYWx0ZWRfX7fK5RqIsXFRG
 yJVVBxSBKeBMdtU88Y7G7TMAvLMOytGw/XXmBhPbgZdOc2n5lQ/ipwxKyHQYiMzvzbGsiibLgsa
 m3bbK8+OXs6G9E2fs5KzS7+/neJ25VTRe4xa5pBuHu+7Tdyux+jLy/Th3k4y1F/Lzx6RX7J0z+E
 Vk8j62HlItsUd4vVYcNZgOIznh6xIl7FTbca2FNj3ZJsybGaMT3y7kSg8UakfVTXoORy/8SMllI
 rJhIgcyr1xfvQTKG5tuw7oOUgwIPCmV3lNXLCmWRi1p0uV8M6Mes1TIsqGpGE2rQ68M69eYypY6
 xdlGW61WqY6iy4u5eGjlcNALJIpXu/e3Wf8UmZnL5mw1V4brJfkZ7z/Cz35flk7Tvx1tYwDftAB
 Ee5odHzW9odEqfhLurSuZoVFBnaxGi+DflmG9ANlc6dQbxpZJEy2jwSyrbU0je+tHSOdudqdsff
 t0tXpDA6oMJ6KhJ6RDQ==
X-Proofpoint-GUID: pPpBvzxKbgfDjLx3MurdfEqUL6DDn_eZ
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b161731 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Sa7A8vskjuwnACSJzgAA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: pPpBvzxKbgfDjLx3MurdfEqUL6DDn_eZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070004



On 12/2/2026 1:57 PM, Aishwarya R wrote:

> +void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
> +				      struct ieee80211_vif *vif,
> +				      struct ieee80211_sta *sta)
> +{
> +	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
> +	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
> +	unsigned long links = ahsta->links_map;
> +	struct ath12k_link_vif *arvif;
> +	struct ath12k_link_sta *arsta;
> +	u8 link_id;
> +	int ret;
> +
> +	lockdep_assert_wiphy(hw->wiphy);
> +
> +	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
> +		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
> +		arsta = wiphy_dereference(hw->wiphy, ahsta->link[link_id]);
> +
> +		if (WARN_ON(!arvif || !arsta || !arvif->ar))
> +			continue;
> +
> +		ret = ath12k_mac_clear_peer_keys(arvif, sta);
> +		if (ret && ret != -ENOENT)
> +			ath12k_warn(arvif->ar->ab,
> +				    "failed to clear peer keys for %pM link %u: %d\n",
> +				    arsta->addr, link_id, ret);
> +	}

missed one nit in earlier review: ath12k_mac_clear_peer_keys() now only uses arvif to
reach ar->ah->dp_hw and sta to find the dp_peer. That dp_peer is per MLD, so the first
iteration already clears every entry and the rest is unnecessary?

