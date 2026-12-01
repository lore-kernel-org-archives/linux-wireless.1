Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108274;
	b=gnxD4VyuTTIKN1DdqaKPROLrOrgGnRAjS6IZR0p41HsYyjOWTB23v9on62pcjcjwsPlw
	 4vehq7U/WLlj6U9KwzlDU8BoxdMF2SXjAZFiWUQz76zvplvO0XxkBJkp4Yg6hZizQf5WX
	 mxQWWwMNXvtYEjZYqPEyNK/JyJOJOjRbkY8FHf9LG3x8JKBtVZw5ZcvuVc+nqn672tV3N
	 qe8b8RRPLvNv/ncOMEszms5d87TXL1D1xTN2RrIqOUPNwfV18NJrxTmFhz68KGBkDCWzE
	 P03KmsOVzU5ZrLVdNERgx3dWiaqZVtXd5pgIc/dg4ez5rOeSLvISENVuN6u4CkoK1oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SoJcYD6uo/GgmDwf54OadZ0ZW7PYHWmkgkjUhDNQ3y8=;
	b=jigKluYv5ae7F8EfGbVvMNjdmB+maU/2U3+00Gu62h0bcmDnpGbv+TT54jCmZRt7IMj7
	 O3+SzKp7q5alS0AbelXgHTtY4wGmld1bSqkiH9RTb86LlxXEez1MzH1dbYtY+wFxc31Ie
	 Uqz/Z+quNqtrnBNCNbZ9rvWowhZjI/8V0FhMFCHTjm7y13Lm7OrfL1xRoG3uCc6XUTDXd
	 lmwSBiuGawAGumXqpI5vADoejqjaYxpetz+55sp+EJtXVHJ6au5eI9SOfEuIgJvmazsgk
	 ZH7de4SUT1qEjyb6/XI9qVhN3H36WpP946Z/AEFBFAoJZ3zqvjVWJwWfOoxyQ4+CH7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GrKcAmU/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0AIEcWP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E1F606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 06:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GrKcAmU/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0AIEcWP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mgfI469077
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 06:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SoJcYD6uo/GgmDwf54OadZ0ZW7PYHWmkgkjUhDNQ3y8=; b=GrKcAmU/2/zXsL9T
	ITUgcy+aM3ejNv0ptlpxtI6Tqikdmhz5qiXudbyFkUzWoxoHrtxUkRNIUE+eRKb1
	n31fR1oUK3Nd6JSn0EUgTKSfftOpapNNmuehQBkaGcyNNz+aChsx7e5RdJsFsnGy
	39hASgSDh+3SRv7zONbCtsdNTJZQ0k3UFsiij8CwRyavq1daw0qaMPxoRKqJKq7Y
	FVOD8GOWSfGROUB42DNUnckx7R8g176c0Zt04w4o6O9FfMhgx7VN8sU7EgFf41dv
	sBxHLq+FuruDgFUbNQWzguT7NboLzhZ39k58L9fi7kNxWpwGz/NTF0Zza4MSZ489
	Jz85Kg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa2019y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 06:57:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so10873715eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 22:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108271; x=1796713071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoJcYD6uo/GgmDwf54OadZ0ZW7PYHWmkgkjUhDNQ3y8=;
        b=D0AIEcWP7gu+RYUdNpcSfds5gmJ1ddDwyfnlkCd+4WJiq32FVkTieIh77s/jEdobYc
         xEL2fk1Pbj/45Zev5HU7fESvpd5aMORMuqj56eASekQX1MYxRfyRNGnbk6UjCMflpoKy
         fpxtvBCyMAoPuBBz0mAOB84ZVKJRAPo4gbjVxXN5iY7II4ImTA/ifsDpWypDG4ED14vc
         sP9R7dplKV3x7qrC/lZnbcZLjaKOoz/gEd1p8lbl0V/n/w84EC/1kWeErD+0h/0hroDi
         7Q+V51cxb5W/TkMFo7SNOU9kRbQFC05pJqOleIyLhRsxEUYHyXYfnIGJj/VFp/HZ8r5r
         ocnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108271; x=1796713071;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoJcYD6uo/GgmDwf54OadZ0ZW7PYHWmkgkjUhDNQ3y8=;
        b=IjJ+BIWje+NNKC9faKILsiSJ6j57495IyYk19mX8vJA9CwRdicWsVL9trbWHbF4ncR
         1EPn/Cr2yUPgvcueQvg9SZkShyRSAdpJRk/oytB7qnB0N154lyx76NK7WYycGa7QZkSZ
         m1ndSEEWgsEQTfbh+aZr385Y0DprRKBf2yB/9ZB2q5URPkFE0U4J1qAWCbK5wCLz1XKA
         P70TbfW5WBj3Txtz5abydglEvmVF5AgM5zVs6WX4qpBv2XhcKy3sjP7sZGvPH5E4KawP
         EmujxpUTZk9596tA5Z3K0c/tZTGzL3uFbff7YzDlszWMDe6SwEzsymAzxnRE+6GXGkFo
         gYxQ==
X-Forwarded-Encrypted: i=1; AL+hErFDSfJ3RTo5VxsvTGV8izplS//zXbdI2KZlD43OXZHfuXAb4NgYql48GNOXYEADK54aZ+UMjcrq00l7nwJhkw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9nVA7tDtwlWf8IgxFuJ9WRlDokZU8lkijQEWfeXWk700KPNvF
	T4Pxwn3hKsIBO2rpZWFQALIrI/PflaQwUYzy9msu4FZzawDN86sm408E90mnOBfkLncsGi/qCXB
	Nva+bIenGLMnjeyNZtGzIEib47Y0O67bz9lLUgLsz0nZvyf758QRpmcQv6zByx0mK4ZDmOg==
X-Gm-Gg: AZFdTZfUZPToj1oPSsyCtjomZBmd3Mk5X65KdRkIVueCUJnD5FgE1yic6pmaP9majnO
	+SQ8XEgVbYZXUq+2v0Y1nFy8ggCvgo1m6a+84DiXXVCJv8rFBFB6s/Gpt4usmOi2xrfI26YjCcw
	FqBql9IAB/UrkGwW96eG1ZyK7Q5K8sQVDNmPhYhFp8zMzK2lSW6rDJmP+t8ju0TZngm0jNUGYbU
	VI2mAmjLnzP0HWiCjDCUTvIlkev5wpfOoPIpDpDnZ/4UdKzZAaPIJoNtORruida++hQkrxsD2j9
	7OwClA7JLfonlECvWsdAWbGOcVmxdWv8/n8BLKagp6dcQ10/5WAMX1XXElDbm2kufL7cQqUklvj
	63LNJr+R5ghmG4GopBV4f7XKTGIo3YsLp6GRvFeicZTyy9iMvMI0uiBnVlKZVb0kcEdvrjhqDke
	WNrQrNrOIYQ5YpRhsCTVlD
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr27661991eec.15.1796108270786;
        Mon, 30 Nov 2026 22:57:50 -0800 (PST)
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr27661965eec.15.1796108270241;
        Mon, 30 Nov 2026 22:57:50 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm133035203eec.11.2026.11.30.22.57.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 22:57:49 -0800 (PST)
Message-ID: <8f3969c6-3f95-4251-a628-c8239578d7d5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:27:42 +0530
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
Subject: Re: [PATCH ath-next v2 4/4] wifi: ath12k: use ieee80211_rx_list() to
 deliver packets to mac80211
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Carl Huang <quic_cjhuang@quicinc.com>,
        Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
        Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Cc: Wen Gong <quic_wgong@quicinc.com>, P Praneesh
 <quic_ppranees@quicinc.com>,
        Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
References: <20261113-ath12k-rx-avoid-realloc-v2-0-46d186f8688b@oss.qualcomm.com>
 <20261113-ath12k-rx-avoid-realloc-v2-4-46d186f8688b@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261113-ath12k-rx-avoid-realloc-v2-4-46d186f8688b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e6ff0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=WYjkKoXYxhk2KMsMG9kA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: mdn9MdxcBIVuVxQOTYDTYUZtRX8AZpLb
X-Proofpoint-ORIG-GUID: mdn9MdxcBIVuVxQOTYDTYUZtRX8AZpLb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX6Dsp8jGV3sIF
 tMYh4sY89P9tm4usdAOCeFQhhEwgdcuj3U4FQA6zDUu7xdRQGdv1bqBYvpD2tL2apywwpz7vNRu
 6W467AxcN8YzHxN2dkRgK8dx3kvvKDc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX8hDGJyDj639B
 GONQKZNg1Cs4NIBVUd+2fhWyRKIMdvNohjmbChHP/ninsSJzebvS4BKZPgZKC4Z1htWDc2WyuiJ
 /HmQlmCnjzblJLIs6Eim8TyqtVJ0LpYwiQMzHi7PDTs3c3+78Z2PSzGzRkEL/oscGq+EXthqUFd
 pi3zAyqkWlN9k9DnlTHMKv4rcQSu+0Hhk7Mfk5s9S9UCilHKpZxJZkUxlrjXCjK/2AidFsFe1p2
 6qx7hco3+kAFdD+sxElflW0piQkT/iqJUL7jwgzvJK6rF+8vjN3k2otckrjyszg1lIWqxLM7n3k
 FVVioL1Glfm0v29qHsOdEArpLEhWE3gqmKOmdM0jS5Prz0yRy4iEsmW3adC3XZZNFsg+CpqOdMv
 Xr4xRiJ5KbKzv7PxSX6w36IwkD2jKFBq4Nk9olVkfLXMk+jAf/bGkvNjTgeT7rxD9BCDZzxs6rL
 kwv8hzxSzGqzZvQQeLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026



On 13-11-2026 20:21, Lorenzo Bianconi wrote:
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
>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 257 +++++++++++++-------------
>   1 file changed, 126 insertions(+), 131 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> index f151f7de5554..c51faac4eb20 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -441,114 +441,28 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
>   	return 0;
>   }
>   
> -static int ath12k_wifi7_dp_rx_msdu_coalesce(struct ath12k_hal *hal,
> -					    struct sk_buff_head *msdu_list,
> -					    struct sk_buff *first, struct sk_buff *last,
> -					    u8 l3pad_bytes, int msdu_len,
> -					    struct hal_rx_desc_data *rx_info)
> -{
> -	struct sk_buff *skb;
> -	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(first);
> -	int buf_first_hdr_len, buf_first_len;
> -	struct hal_rx_desc *ldesc;
> -	int space_extra, rem_len, buf_len;
> -	u32 hal_rx_desc_sz = hal->hal_desc_sz;
> -	bool is_continuation;
> -
> -	/* As the msdu is spread across multiple rx buffers,
> -	 * find the offset to the start of msdu for computing
> -	 * the length of the msdu in the first buffer.
> -	 */
> -	buf_first_hdr_len = hal_rx_desc_sz + l3pad_bytes;
> -	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
> -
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
> -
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
> -		}
> -		return -ENOMEM;
> -	}
> -
> -	rem_len = msdu_len - buf_first_len;
> -	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
> -		rxcb = ATH12K_SKB_RXCB(skb);
> -		is_continuation = rxcb->is_continuation;
> -		if (is_continuation)
> -			buf_len = DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
> -		else
> -			buf_len = rem_len;
> -
> -		if (buf_len > (DP_RX_BUFFER_SIZE - hal_rx_desc_sz)) {
> -			WARN_ON_ONCE(1);
> -			dev_kfree_skb_any(skb);
> -			return -EINVAL;
> -		}
> -
> -		skb_put(skb, buf_len + hal_rx_desc_sz);
> -		skb_pull(skb, hal_rx_desc_sz);
> -		skb_copy_from_linear_data(skb, skb_put(first, buf_len),
> -					  buf_len);
> -		dev_kfree_skb_any(skb);
> -
> -		rem_len -= buf_len;
> -		if (!is_continuation)
> -			break;
> -	}
> -
> -	return 0;
> -}
> -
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
> +	struct sk_buff *last_buf, *frag_list = NULL;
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
> @@ -557,56 +471,131 @@ static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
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
> +		unsigned int frag_len = 0, truesize = 0;
> +		struct sk_buff *skb, *last_frag;
> +
> +		/* The MSDU is spread across multiple rx buffers */
> +		msdu_len -= (DP_RX_BUFFER_SIZE - rx_desc_headroom);
> +
> +		while (msdu_len > 0) {
> +			struct ath12k_skb_rxcb *cb;
> +			int len;
> +
> +			skb = __skb_dequeue(msdu_list);
> +			if (!skb) {
> +				WARN_ON_ONCE(msdu_len > 0);
> +				goto free_frag_list;
> +			}
> +
> +			cb = ATH12K_SKB_RXCB(skb);
> +			if (cb->is_continuation)
> +				len = DP_RX_BUFFER_SIZE - hal->hal_desc_sz;
> +			else
> +				len = msdu_len;
> +
> +			if (len > DP_RX_BUFFER_SIZE - hal->hal_desc_sz) {
> +				dev_kfree_skb_any(skb);
> +				goto free_frag_list;
> +			}
> +
> +			skb_put(skb, len + hal->hal_desc_sz);
> +			skb_pull(skb, hal->hal_desc_sz);
> +
> +			if (!frag_list)
> +				frag_list = skb;
> +			else
> +				last_frag->next = skb;
> +
> +			skb->next = NULL;
> +			last_frag = skb;
> +
> +			msdu_len -= len;
> +			frag_len += skb->len;
> +			truesize += skb->truesize;
> +			if (!cb->is_continuation)
> +				break;
> +		}
> +
> +		if (frag_list) {
> +			skb_shinfo(msdu)->frag_list = frag_list;
> +			msdu->data_len = frag_len;
> +			msdu->len += frag_len;
> +			msdu->truesize += truesize;
> +			msdu->next = NULL;
> +		}

nit: This multi-buffer MSDU processingt and frag_list preparation along with the clean ups 
can be better done in a separate function?

