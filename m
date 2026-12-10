Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917374;
	b=XBrr2dEXYOocLtGAEwVgXZ7nS9n26h/MbzT0magXndf8rOvV99tFYevLNtYI+46vPWVs
	 T5bFPL5YCY9XxaB2q2G6CBmOVYQ3/wb5KQKf3oh6k7Mioq8iwohUFBikV8y9hEq0ycIJO
	 9HO7WXLNfy8z5N8zzBRm3E6hII411yIxlP9XqKkZe5rrnoVBPWxi3U/6M+WaQyYZ5puoy
	 Xraxpi3QMPUA/JH7QhdqaJILMzqqMcbH+TYmufbJN7Ai0EKSU2LrlfJOJSlEgmqk5IICP
	 ftAfvB2VbTFsoBbINOQXX9dCN1aW922wZsv7g3syq2Vp3Ig0+3L0ndDYQRurOQfZ0Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ancoeHnY9aLeQMKzXY8stu98rFfqsucvlGSKiS3//+A=;
	b=23Qy4sK+XEPK8sSk7wCNu1RBoVyVsIN42NtL6b48vGVJaAvTEaCtWIn2OoDoBicuzjQm
	 bO9Sq1OGEESDLywHiEbDO+yeNOE545AbdXeIo0iYQFzY44ETDOCfomj6qL3VfF0eqNFI2
	 A0BE8UGDCr2II08G+t9x/EDt6w6qalDpHY6TgIITlKvo/FaCFw+dtV/JrUWSCEanLfDK5
	 T1C89aCZwzMWF9X/jOwJ8l/SWFdYuD1wyk2OdvDE1xjb7Qny68FGWZ9qWn086PPbjQbJG
	 cvjOqyrTBmg3yubZnFhf3PxRvnczJkNjMYgTRkzmcl07shNo9IqxTkk7iWiXO6LxBFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDOlEF5E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ksKQ4HVW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761F5606A329
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDOlEF5E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ksKQ4HVW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrxBH1715494
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ancoeHnY9aLeQMKzXY8stu98rFfqsucvlGSKiS3//+A=; b=fDOlEF5E5U9LV7ub
	63/Aj9ACOg/vEyOcopD2q02KkRA3NaYRCQ/wlyMaRC+UvKQlh/YbGGt/FSlToXv4
	TNTkiPKD/F3K7Wn+vSkvDLmUW7bqoX8fod0AVzKHwA1/AHbQ19J35nC+OEuTgrSl
	jNmB5slBHemuAo9yzyxQRKAzWgJjusM8DaUtmbMAwVt1tA8XMyjldW76B2UMzVaR
	29Gxmq0DdjJ3wQpXCg5g4nJ8/m5EZ6V9BXohQjgsjoT9AHpMFgxCEx9C4PtpZPH6
	btrN6h/UmCIeCpmj+3F9XY1T7zNrx4HU9BwVufVO8iWqqpCllzmEhy3sV5OJpi+J
	a9ngUg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8h1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:42:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so2805668eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 07:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917371; x=1797522171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ancoeHnY9aLeQMKzXY8stu98rFfqsucvlGSKiS3//+A=;
        b=ksKQ4HVW7AVtuWBveVerjcUggOq/ZuvrneEAAkN2fdUkpdXdMzXdZ8X35lkFrPtQXC
         29vjq7+y6HJusGsArgXuFSMJLhBbdw0WTac7RScoXqTjGxar3OxSr5pmKY2ly7FH5Xx9
         0wBBVN/Bluen2eYF2bCUWY6u4XX/L0qyg6TIFNLbI1YEmt6jYI5xnJCROhcD7OWkxu8G
         sFIWorKnIiF6/vcA+8CStZeZR1pTWbTJldIdOscE0c6EXOZIH2v+KmCpXaacUgeGyc3V
         f47RKx+/KY1rRIK0XBSldGCCf4tdD0M1EfSHqT/AzSHq4+qSpqujg1YTkq7J9unpo6xc
         yWVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917371; x=1797522171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ancoeHnY9aLeQMKzXY8stu98rFfqsucvlGSKiS3//+A=;
        b=1S9m2Y2QwM3fwt6RRQpp3T86jAvUKXzNIr7zwhNzZg8n479eY2cEdBYUg0qFV9f6Kx
         wfsHjFKlTH/jYzcsC+374pTwKMqPGmbjmBnwXyZMEAFUJT5AAvpw6hUJn+bF5QNAO8+D
         x4rLm0IuJTGWaISjdVAIhRlFQQyqpENwnEoWhqyUOnF/0jJNlyioWWb+NruAwhD/eHit
         LMNGkYr0gixfQGY6Fz7etjXNnSLN9zrNcXto1r7Hy2xYLbPcrUm7Lo84XTTv0r7kNXVO
         tPmZyXbORaNQIj5zkI2KgDLGrsdYp16tZ7VU+hWTBSC7g8bHdvpHWJzNu7CVA+GC3/kz
         q8/Q==
X-Gm-Message-State: APuU4Z+4Cqo7zBMi4eJfv6UnGlJ/ktoJhMqCD5kJpHBOkuqWEjI/zYBC
	13lPxBxPNcxc6bQDcQSa8k91F3JgG/FxslaIZcnxycoA6RTSRExflGmRQC4mSrV1kEN68OKE1QN
	jWJyzqCC8QdOzbFECE71WSU2gpHBi50TLxcIX2O8f84zz114BPZViVxFoNM/QyjWKDw1GRgegJU
	MuoQ==
X-Gm-Gg: AZFdTZcRju9zZ8Q2MaHDBHclUMcvMF/E5mPhGa92Jq+ccJYqLYIXd6Q2lSQM7JXdcFz
	QEeta+8ncAA1tZZtZbTLwY+NzrvF7BQVno5peaeCF8MBaGMbVWZuC0GlYdIiM27LaMLO4FslO34
	wyNLli9+ggiW+/15TvjgMptthr4d1sPbMn9TcT5JY0iPfYZpoDO/zINK636Crb+Y9HeTcXBbgWc
	OicQbKp0lJmbfwv0k/gBs/jDShJ+RlS3f/4/Sx4a5fmWXxz1iITWxoMegFnSn8J+slItE1FGrmB
	eOrhEJCdwIKsSWJoTtSxk30JSHazBY6dhlmC7OGws4B/q+xIUA0E+NHmKtlVbAJtyaH4CJMtd5f
	M8a0C11oOe90qCm9SOZ4fuJ5dJn1VW/9VMk32MYAiOP943EWuRCP5Sxdad9VDe2f2d02wcAKuAG
	bpFklUgn3CMZo9kYlxrLo=
X-Received: by 2002:a05:7300:b106:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-389bc5ed72emr7796054eec.20.1796917370797;
        Thu, 10 Dec 2026 07:42:50 -0800 (PST)
X-Received: by 2002:a05:7300:b106:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-389bc5ed72emr7796016eec.20.1796917370210;
        Thu, 10 Dec 2026 07:42:50 -0800 (PST)
Received: from [192.168.0.3] ([49.204.132.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm23979296eec.22.2026.12.10.07.42.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:42:49 -0800 (PST)
Message-ID: <dd86ef57-2a01-470e-9366-3a19c8ac8e6d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:12:44 +0530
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
Subject: Re: [PATCH ath-next v3 4/4] wifi: ath12k: use ieee80211_rx_list() to
 deliver packets to mac80211
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
References: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
 <20261204-ath12k-rx-avoid-realloc-v3-4-d98c7fa283ef@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261204-ath12k-rx-avoid-realloc-v3-4-d98c7fa283ef@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GeVMDrLDWb7nDg3_Omo_gq2zspRafEk_
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ac87c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=xQHcqhivFKTqK0cfspO5uQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=WYjkKoXYxhk2KMsMG9kA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXw3WtJXSiRARE
 BXIJYSRIuDKb/BD0Jw/ulIN6z2BL7R7OjRRKig/1O/JsAOCDHX2ToD2Wh6n4n2yVNsnZV1C5AsO
 9J+qslaaDcGj/do606jgq20cpjTDMpc=
X-Proofpoint-ORIG-GUID: GeVMDrLDWb7nDg3_Omo_gq2zspRafEk_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXz8YW7OHWAAEu
 Wtn+1KdBr/jHbbuVd3kLUL+zUBbi7pNHNJJwG9m9id1WqXzcvZbw0EEiGuHXKs0dne3FWi+mPJb
 JiL3I5g23GGzcX45yXkl0Xaof7SgDX9xsYN27HXbJx7c0rN7O5Ba5n/FUHaTu9KPV2uLgu7H5Ex
 Jf/7LzpHo45kRJ+7XLWfu/364r6RRSQCTt9b5wsQmhLlN2eI5dXh2j1UoHFSvkQdMoQsvkvaAYm
 h1TUWdnsRIMkWOl2Tc6ee2McHKN6BWInbQF4J6M8lbJyEVwMm4t/lz+unUve54aE4+C2eZVz/IA
 TWHVRDaxGnSo+4yJ6abHlv2rD2bkZ7ZvhY+2msatYMts5PFFtzXlZ1tEvbGgzyZ0sJ4Rd7iqNWD
 8ZSDpRyUdkvSipCj4seq2xuB8nMIjh3infO4gEu0zd+T5KpjG6iH9cDDmubXIIOjKbWLpulc0qS
 asDSSTwyTlrqYSqp88w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062



On 04-12-2026 21:32, Lorenzo Bianconi wrote:
> Currently the regular rx path hands MSDUs to mac80211 one by one through
> ieee80211_rx_napi(), and MSDUs spread over multiple rx buffers
> (MSDU_CONTINUATION) are first linearized by
> ath12k_wifi7_dp_rx_msdu_coalesce(), which may require a
> pskb_expand_head() reallocation.
> 
> Rework the receive path to collect processed frames on a list and
> deliver them to mac80211 as a batch with ieee80211_rx_list(), feeding
> the result to napi_gro_receive() once the received packets have been
> processed. Delivering frames in batches improves the icache footprint
> and lets GRO process more frames together.
> 
> While at it, drop the linearization for multi-buffer MSDUs: chain the
> continuation buffers on the head skb with frag_list and deliver a single
> (possibly non-linear) skb per MSDU, running the per-frame processing
> (h_ppdu, h_mpdu, link station lookup and rx_status copy) only on the
> head.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 236 ++++++++++++++------------
>   1 file changed, 123 insertions(+), 113 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> index f151f7de5554..0d938cedbf0c 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -442,113 +442,99 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
>   }
>   
>   static int ath12k_wifi7_dp_rx_msdu_coalesce(struct ath12k_hal *hal,
> -					    struct sk_buff_head *msdu_list,
> -					    struct sk_buff *first, struct sk_buff *last,
> -					    u8 l3pad_bytes, int msdu_len,
> -					    struct hal_rx_desc_data *rx_info)
> +					    struct sk_buff *msdu, int msdu_len,
> +					    int rx_desc_headroom,
> +					    struct sk_buff_head *msdu_list)
>   {
> -	struct sk_buff *skb;
> -	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(first);
> -	int buf_first_hdr_len, buf_first_len;
> -	struct hal_rx_desc *ldesc;
> -	int space_extra, rem_len, buf_len;
> -	u32 hal_rx_desc_sz = hal->hal_desc_sz;
> -	bool is_continuation;
> +	struct sk_buff *last_frag, *frag_list = NULL;
> +	unsigned int frag_len = 0, truesize = 0;
>   
> -	/* As the msdu is spread across multiple rx buffers,
> -	 * find the offset to the start of msdu for computing
> -	 * the length of the msdu in the first buffer.
> -	 */
> -	buf_first_hdr_len = hal_rx_desc_sz + l3pad_bytes;
> -	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
> +	/* The MSDU is spread across multiple rx buffers */
> +	msdu_len -= (DP_RX_BUFFER_SIZE - rx_desc_headroom);
>   
> -	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
> -		skb_put(first, buf_first_hdr_len + msdu_len);
> -		skb_pull(first, buf_first_hdr_len);
> -		return 0;
> -	}
> -
> -	ldesc = (struct hal_rx_desc *)last->data;
> -	rxcb->is_first_msdu = rx_info->is_first_msdu;
> -	rxcb->is_last_msdu = rx_info->is_last_msdu;
> -
> -	/* MSDU spans over multiple buffers because the length of the MSDU
> -	 * exceeds DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE. So assume the data
> -	 * in the first buf is of length DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE.
> -	 */
> -	skb_put(first, DP_RX_BUFFER_SIZE);
> -	skb_pull(first, buf_first_hdr_len);
> +	while (msdu_len > 0) {
> +		struct ath12k_skb_rxcb *cb;
> +		struct sk_buff *skb;
> +		int len;
>   
> -	/* When an MSDU spread over multiple buffers MSDU_END
> -	 * tlvs are valid only in the last buffer. Copy those tlvs.
> -	 */
> -	ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, ldesc);
> -
> -	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
> -	if (space_extra > 0 &&
> -	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
> -		/* Free up all buffers of the MSDU */
> -		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
> -			rxcb = ATH12K_SKB_RXCB(skb);
> -			if (!rxcb->is_continuation) {
> -				dev_kfree_skb_any(skb);
> -				break;
> -			}
> -			dev_kfree_skb_any(skb);
> +		skb = __skb_dequeue(msdu_list);
> +		if (!skb) {
> +			WARN_ON_ONCE(msdu_len > 0);
> +			goto free_frag_list;
>   		}
> -		return -ENOMEM;
> -	}
>   
> -	rem_len = msdu_len - buf_first_len;
> -	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
> -		rxcb = ATH12K_SKB_RXCB(skb);
> -		is_continuation = rxcb->is_continuation;
> -		if (is_continuation)
> -			buf_len = DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
> +		cb = ATH12K_SKB_RXCB(skb);
> +		if (cb->is_continuation)
> +			len = DP_RX_BUFFER_SIZE - hal->hal_desc_sz;
>   		else
> -			buf_len = rem_len;
> +			len = msdu_len;
>   
> -		if (buf_len > (DP_RX_BUFFER_SIZE - hal_rx_desc_sz)) {
> -			WARN_ON_ONCE(1);
> +		if (len > DP_RX_BUFFER_SIZE - hal->hal_desc_sz) {
>   			dev_kfree_skb_any(skb);
> -			return -EINVAL;
> +			goto free_frag_list;
>   		}
>   
> -		skb_put(skb, buf_len + hal_rx_desc_sz);
> -		skb_pull(skb, hal_rx_desc_sz);
> -		skb_copy_from_linear_data(skb, skb_put(first, buf_len),
> -					  buf_len);
> -		dev_kfree_skb_any(skb);
> +		skb_put(skb, len + hal->hal_desc_sz);
> +		skb_pull(skb, hal->hal_desc_sz);
> +
> +		if (!frag_list)
> +			frag_list = skb;
> +		else
> +			last_frag->next = skb;
> +
> +		skb->next = NULL;
> +		last_frag = skb;
>   
> -		rem_len -= buf_len;
> -		if (!is_continuation)
> +		msdu_len -= len;
> +		frag_len += skb->len;
> +		truesize += skb->truesize;
> +		if (!cb->is_continuation)
>   			break;
>   	}
>   
> +	if (frag_list) {
> +		skb_shinfo(msdu)->frag_list = frag_list;
> +		msdu->data_len = frag_len;
> +		msdu->len += frag_len;
> +		msdu->truesize += truesize;
> +		msdu->next = NULL;
> +	}
> +
>   	return 0;
> +
> +free_frag_list:
> +	while (frag_list) {
> +		struct sk_buff *skb = frag_list;
> +
> +		frag_list = frag_list->next;
> +		dev_kfree_skb_any(skb);
> +	}
> +
> +	return -EINVAL;
>   }
>   
>   static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
>   					   struct sk_buff *msdu,
>   					   struct sk_buff_head *msdu_list,
> -					   struct hal_rx_desc_data *rx_info)
> +					   struct hal_rx_desc_data *rx_info,
> +					   struct list_head *list)
>   {
> -	struct ath12k_dp *dp = dp_pdev->dp;
> +	struct ieee80211_rx_status *rx_status = IEEE80211_SKB_RXCB(msdu);
> +	struct ieee80211_rx_status *status = rx_info->rx_status;
> +	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(msdu);
> +	struct ieee80211_link_sta *link_sta = NULL;
>   	struct hal_rx_desc *rx_desc, *lrx_desc;
> -	struct ath12k_skb_rxcb *rxcb;
> -	struct sk_buff *last_buf;
> +	int ret, msdu_len, rx_desc_headroom;
> +	struct ath12k_dp *dp = dp_pdev->dp;
>   	struct ath12k_hal *hal = dp->hal;
> -	u8 l3_pad_bytes;
> -	u16 msdu_len;
> -	int ret;
> -	u32 hal_rx_desc_sz = hal->hal_desc_sz;
> +	struct ath12k_dp_peer *peer;
> +	struct sk_buff *last_buf;
>   
>   	last_buf = ath12k_dp_rx_get_msdu_last_buf(msdu_list, msdu);
>   	if (!last_buf) {
>   		ath12k_warn(dp->ab,
>   			    "No valid Rx buffer to access MSDU_END tlv\n");
> -		ret = -EIO;
> -		goto free_out;
> +		return -EIO;
>   	}
>   
>   	rx_desc = (struct hal_rx_desc *)msdu->data;
> @@ -557,56 +543,74 @@ static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
>   	ath12k_dp_extract_rx_desc_data(hal, rx_info, rx_desc, lrx_desc);
>   	if (!rx_info->msdu_done) {
>   		ath12k_warn(dp->ab, "msdu_done bit in msdu_end is not set\n");
> -		ret = -EIO;
> -		goto free_out;
> +		return -EIO;
>   	}
>   
> -	rxcb = ATH12K_SKB_RXCB(msdu);
>   	rxcb->rx_desc = rx_desc;
> +	rxcb->is_first_msdu = rx_info->is_first_msdu;
> +	rxcb->is_last_msdu = rx_info->is_last_msdu;
>   	msdu_len = rx_info->msdu_len;
> -	l3_pad_bytes = rx_info->l3_pad_bytes;
> +	rx_desc_headroom = hal->hal_desc_sz + rx_info->l3_pad_bytes;
> +	/* When an MSDU spread over multiple buffers MSDU_END
> +	 * tlvs are valid only in the last buffer. Copy those tlvs.
> +	 */
> +	if (rxcb->is_continuation)
> +		ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, lrx_desc);
>   
>   	if (rxcb->is_frag) {
> -		skb_pull(msdu, hal_rx_desc_sz);
> -	} else if (!rxcb->is_continuation) {
> -		if ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE) {
> -			ret = -EINVAL;
> -			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
> -			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "", rx_desc,
> -					sizeof(*rx_desc));
> -			goto free_out;
> -		}
> -		skb_put(msdu, hal_rx_desc_sz + l3_pad_bytes + msdu_len);
> -		skb_pull(msdu, hal_rx_desc_sz + l3_pad_bytes);
> +		skb_pull(msdu, hal->hal_desc_sz);
>   	} else {
> -		ret = ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu_list,
> -						       msdu, last_buf,
> -						       l3_pad_bytes, msdu_len,
> -						       rx_info);
> -		if (ret) {
> -			ath12k_warn(dp->ab,
> -				    "failed to coalesce msdu rx buffer%d\n", ret);
> -			goto free_out;
> +		if (!rxcb->is_continuation &&
> +		    msdu_len + hal->hal_desc_sz > DP_RX_BUFFER_SIZE) {
> +			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
> +			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "",
> +					rx_desc, sizeof(*rx_desc));
> +			return -EINVAL;
>   		}
> +
> +		if (!rxcb->is_continuation ||
> +		    msdu_len <= DP_RX_BUFFER_SIZE - rx_desc_headroom)
> +			skb_put(msdu, rx_desc_headroom + msdu_len);
> +		else
> +			skb_put(msdu, DP_RX_BUFFER_SIZE);
> +		skb_pull(msdu, rx_desc_headroom);
>   	}
>   
> -	if (unlikely(!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu,
> -							     rx_info))) {
> -		ret = -EINVAL;
> -		goto free_out;
> +	if (!rxcb->is_frag && rxcb->is_continuation) {
> +		ret = ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu, msdu_len,
> +						       rx_desc_headroom,
> +						       msdu_list);
> +		if (ret)
> +			return ret;
>   	}
>   
> +	if (!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu, rx_info))

This drops unlikely() annotation. If this is intentional, please capture that in
the commit message.
