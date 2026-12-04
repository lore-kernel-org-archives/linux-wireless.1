Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395427;
	b=vEfOoFXVRuRLPJBKLnMeQlZfdKFhdzRPysWsfUoCQh1pjhjfUzTINNHYgXpvx9ZuxFD3
	 bE8eoKAXdZN0vBKIxvbeVOkVml+eR+hBbBlwSfhgctsC5OQtw0pv+hzZE9LbyXkYzalLM
	 io5+2derGVhMnu4TdcFV40CosdKLQlRj5GaxA6JlHP6xLBjns5EUUihuPj1iVO85zSN9B
	 GT2a/rRaY7hLB8M6+ARPZGH3SlECd6O5kigg+3S0DcpOBzZ6h9V1c+VkaaVckk4lDdhQC
	 R71FAqadybMJ1BfN76mOPAU/vFoByZ1LZAnbeq6TFSJAtCPnvps1gdmRYVIVZZAe9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KqlOWUdjGqR15UA2ZbU9MTCCD9z3DNavcQfXGxqmp70=;
	b=Zmy+cORAooVftiq2QvZSHVi/KB8vP11j+B5MUwtOSJkxrtRuENDvADbnsR9Ok/hP03Wu
	 l/Gvi0qSZAXSK7hNfuHHhzwHhut6qYnygsUi4WUuqpLP48ZuYZWs+ujLfBmVxn9/Py+lU
	 cYKAshIzouW5UUt1nfjhl3ZtaTGc49EgVKwGz0sMfSkSiH3xTcFAmO6DcPlUhZsa5EOlN
	 4Ew6S97qdkVkuzbJMVODPQ49jJIRv/bOFdiPcDcE8kRPNTlWGRlPAPnAVoqALrj9fSG1P
	 pADBUzxUtpnWHh/f+cKkK1ONSPyX8HRW4K0sy5CPttMsditkqucZXO0LficJ9oPugYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1NzpTql;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M/ZtoDKd";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DB3606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 14:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1NzpTql;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/ZtoDKd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQh9O2725319
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 14:43:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KqlOWUdjGqR15UA2ZbU9MTCC
	D9z3DNavcQfXGxqmp70=; b=A1NzpTqlfLqK3BC6jWQoEFcQ3EEmJN/mvVO0cKwz
	TsrraAIiVT2WQTH3yGqpyaQOxm8TUMqBxvnnZvHzvKEaZ0MucYBPt9SmA/2HhQzL
	RwlQsS74Dqgzm6XIJsHfFWQsET4sZQBCEztXJkrD8Ao8USFiIV6SKvdbsOG/FWRD
	aXknVNRpzlHAAcZfS+ifGZrop6Oyc8nTkk0aMpYLxukGCRanILInguvVW5h6L4fF
	/nENfN/BfBwo1vKLUrV6ZrdnWteCnowZRmbGFbOf8zAXr8Q4VZ1I8PQGo9HBTANQ
	WcVd7lS5Kzuh4EZs3fEWFrZKmQgniOB5TEOEp1rQp81mrA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nhpuw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 14:43:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso399394185a.1
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 06:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395424; x=1797000224; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqlOWUdjGqR15UA2ZbU9MTCCD9z3DNavcQfXGxqmp70=;
        b=M/ZtoDKdlgB4MS59yuoHIEXBSECZO2sINug9UwJ6i22FC5CXtluNGNo6DBwjvhwE9c
         LPwU0MZi1iDbNOzdbMuMT2+19KU7F6xlMshgYngcizK/xPISAS8gSeg+pBPXHn9sHJWa
         bSh3nw8IgPT0ZJWJxk1D53Rs4tUseiEoY/ebafsgbH+uo4u3z0llQWWvnxeyFHI8B1Lj
         VY0ENwc5ISQjHqA0Enyj4fFzuOGB0RSWWB9dXiybORYnS5tlhNlsOW2znnMFozaLqIAZ
         w8tdm/tZcajqgxKX1QtwrM0uIaxA0ZqaxCc7KltGoPqfQCqiQMHmoUfW1RiVV6XTjApk
         cQcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395424; x=1797000224;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqlOWUdjGqR15UA2ZbU9MTCCD9z3DNavcQfXGxqmp70=;
        b=dHpntw5v8yO91NfAjWmv1KnLTM53+ZCJIH8UmFgH4NgpYkDJfWZ3J4uhWOT+ueyP/Y
         CiesBEygEusS6cPojWWyAsKfBdwp0K9+Rl3lwTaF4WOyKO0kwx4bqBHdgo/wAGtsRtrN
         6oUSr63pcx2XNONyFSqyw4Pl3MtuIaGanJ6ijAqEicMYmGT5Dhe2x8gT7vQ/N5DChGoJ
         yy6gb/YT6qwm5xwLjjpUT2e9gGouuKl4dlQ6wYMbOW+X78pW2DD9baNvKnf7YJXchhtF
         99kq79rGSexG13xHuSskLsAn8qGYeK67ixdoKODBOrTy+QSDif3vv6otlo4CnfsDe3dE
         fsng==
X-Forwarded-Encrypted: i=1; AL+hErF1U1QvkxDTuyHxJFQTokn1HG3kpBXvegLfnZLRO2C0u7v4D4ULrrCzIxTtApgh+HTEDVQnsTWOkVuNcpZkmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9fmkOSHGMhnfWo70Qf8Gao6lG+OEHjrNJ4zmN8+tQnuGKNrqOi
	W9PaMwkOfwRxX71oOCABqOmoSJqA+XPLOaYolMZBY3r8BvHoRevbYLvh5Euj054uZF7CTIfIWB6
	or8OsXGw6lRj8DNYDsT72yq50ep0rajX0eUUz8qAPEaiTmjfAp3xSw/rVdPIFhWm3aIj7qQ==
X-Gm-Gg: AZFdTZcDqHQxvYDrxU1X7LvvFwQdj5hE435b3BEBdlAXR0Z8TI9j7yDk6dcX+IB5mg1
	qW93oGOq1IUgILp6wAhxs5wrCjygazneQt3U4XoPQwKKW5Wuwa7w70fOwNiBDp96eYQI9ZtZ+It
	OLLv6BP2j2uOWSpMFX8Y1WNoRNSlXDqNhWkDDH2jlIwHqmHY8Z+CLS+qh9dpBwJT23stIVmz5fi
	6xqwFwJfLwUNVhVFljcak4POfm9MGi14c1WacgwZ55Fn9ODdFZOWKaC2thpOVyYx7PVpffdCqqV
	7ViBowpKyuJYbzEHF6mF8T0OPhc7mwQJuTX6o/7Sui/FyDE+cauo65vloMvB6d1Ko4HsO4WqwEm
	powGCvRy8PbC/oqLpauhXZxY3xxH4ncrnX/Z9bFud2+YI2YKNXrNpPSpYhSXxYg==
X-Received: by 2002:a05:620a:6e82:20b0:94a:7620:2b91 with SMTP id af79cd13be357-94a762036e2mr543970285a.34.1796395423359;
        Fri, 04 Dec 2026 06:43:43 -0800 (PST)
X-Received: by 2002:a05:620a:6e82:20b0:94a:7620:2b91 with SMTP id af79cd13be357-94a762036e2mr543966285a.34.1796395422612;
        Fri, 04 Dec 2026 06:43:42 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380acfsm126319966b.27.2026.12.04.06.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:43:41 -0800 (PST)
Date: Fri, 4 Dec 2026 15:43:41 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
Subject: Re: [PATCH ath-current v4] wifi: ath12k: fix DMA direction for
 re-injected Rx buffers
Message-ID: <axLRnLqrYOX34xnQ@lore-desk>
References: <20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Dlm3l+ocw/dOCERS"
Content-Disposition: inline
In-Reply-To: <20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: KUpjW-Z66Sk5wmrQZ6FPLOVPEuj8Dp_d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX/xynHs1AEWBo
 CTSfOkLxPD1aWo/upZNvxsknrqLRx8bY+1tO/7lYtzhTtGCHVrY0fHJXOePnbFZVfx8+YhhWiOV
 Trc5aO1DZWUp69pOcPIQRfKmbZhuvmQ=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12d1a1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gruNMq5QYqUpZysPOzoA:9 a=CjuIK1q_8ugA:10
 a=YWxQxsnP8eegJHUgrdAA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX6SOXJXwkuvV/
 pEXY2N9Ptye9noJn54qXiCcZcgePVfDKubtKVtr5LNuMQA2hWpJOpLZz5P1b2fYjar7MuuxNgP5
 r36KOmXn+lfoovEW4sB/C/X0+tomKTl0sh2wloRURBaYec7fXx1hIxznqIH1cXZZySq5f9/JdWd
 uyaykhL/3anCeDhEeT58LgWMs+DvOkLPUTzGglUEVGXPw1dM99RYHs7HuQIpcO7vnDLnFwxf3b/
 FxG5ExiDOu0iGoUeviE99mPFVCTKN1F9AvvWMaqvf8WaepSEgTsERMgwU/qNaM6CQPgJn01pQw1
 /8mwMVTNVwPlcNMgxP7f2RcodaAxHR25blGG96pcS+Gu8v7uv95E/VMbcQxm/pwTqReQ1oCbifg
 xDTZKTWYDp1koXLTGAa8cfUX0b/ZAkZGAMy7vhJ3GMUJSeQdK5QpIoEs9xAmLkBurkdf62Z+7hI
 Z+Y5k6j7JmIHs6uizoA==
X-Proofpoint-GUID: KUpjW-Z66Sk5wmrQZ6FPLOVPEuj8Dp_d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040058

--Dlm3l+ocw/dOCERS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Defragmented MPDUs that are re-injected into the REO are mapped with
> DMA_TO_DEVICE, but all the Rx reap and teardown paths unmap them with
> DMA_FROM_DEVICE. The DMA API requires the unmap direction to match the
> map direction, so this violates the contract.
>=20
> The mapping actually spans both directions, since the host has written
> the buffer before the REO reads it and the buffer is read back by the
> host afterwards, so DMA_BIDIRECTIONAL is the correct choice.
>=20
> Add a common ath12k_dp_unmap_rx_buf() helper that selects
> DMA_BIDIRECTIONAL for re-injected buffers, identified by the existing
> ath12k_skb_rxcb::is_frag flag, and DMA_FROM_DEVICE otherwise, then use it
> in all the Rx reap and cleanup paths. Map and unmap the re-injected buffer
> with DMA_BIDIRECTIONAL consistently.
>=20
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_S=
ILICONZ_UPSTREAM-3

Hi Jeff,

do you have any update about this fix? Thanks in advance.

Regards,
Lorenzo

>=20
> Fixes: 33322e3ef074 ("wifi: ath12k: change DMA direction while mapping re=
injected packets")
> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
> Changes in v4:
> - Rebase on top of ath-current branch in order to fix conflicts.
> - Link to v3: https://lore.kernel.org/r/20261023-ath12k-fix-dma-mapping-f=
or-reinject-packets-v3-1-443f9e13bbc9@oss.qualcomm.com
>=20
> Changes in v3:
> - Set ATH12K_SKB_RXCB()->paddr before err_unmap_dma condition in
>   ath12k_wifi7_dp_rx_h_defrag_reo_reinject().
> - Link to v2: https://lore.kernel.org/r/20261023-ath12k-fix-dma-mapping-f=
or-reinject-packets-v2-1-9f436a26dd72@oss.qualcomm.com
>=20
> Changes in v2:
> - Rely on ath12k_skb_rxcb is_frag field and drop reinjected one.
> - Link to v1: https://lore.kernel.org/r/20261017-ath12k-fix-dma-mapping-f=
or-reinject-packets-v1-1-b94860e18ba4@oss.qualcomm.com
> ---
>  drivers/net/wireless/ath/ath12k/dp.c           |  6 ++---
>  drivers/net/wireless/ath/ath12k/dp_mon.c       |  5 ++--
>  drivers/net/wireless/ath/ath12k/dp_rx.c        |  3 +--
>  drivers/net/wireless/ath/ath12k/dp_rx.h        | 11 ++++++++
>  drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c | 17 +++---------
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c  | 37 ++++++++------------=
------
>  6 files changed, 31 insertions(+), 48 deletions(-)
>=20
> diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/=
ath/ath12k/dp.c
> index 83f9edfabf69..5ef4cf8b9b39 100644
> --- a/drivers/net/wireless/ath/ath12k/dp.c
> +++ b/drivers/net/wireless/ath/ath12k/dp.c
> @@ -5,6 +5,7 @@
>   */
> =20
>  #include "core.h"
> +#include "dp_rx.h"
>  #include "dp_tx.h"
>  #include "hif.h"
>  #include "hal.h"
> @@ -1003,10 +1004,7 @@ static void ath12k_dp_cc_cleanup(struct ath12k_bas=
e *ab)
>  					continue;
> =20
>  				if (!ATH12K_SKB_RXCB(skb)->unmapped)
> -					dma_unmap_single(ab->dev,
> -							 ATH12K_SKB_RXCB(skb)->paddr,
> -							 skb->len + skb_tailroom(skb),
> -							 DMA_FROM_DEVICE);
> +					ath12k_dp_unmap_rx_buf(dp, skb);
>  				dev_kfree_skb_any(skb);
>  			}
> =20
> diff --git a/drivers/net/wireless/ath/ath12k/dp_mon.c b/drivers/net/wirel=
ess/ath/ath12k/dp_mon.c
> index ae14e118fe36..3d9092ff9353 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_mon.c
> +++ b/drivers/net/wireless/ath/ath12k/dp_mon.c
> @@ -5,6 +5,7 @@
>   */
> =20
>  #include "dp_mon.h"
> +#include "dp_rx.h"
>  #include "debug.h"
>  #include "dp_tx.h"
>  #include "peer.h"
> @@ -558,9 +559,7 @@ ath12k_dp_mon_parse_status_buf(struct ath12k_pdev_dp =
*dp_pdev,
>  		return 0;
>  	}
> =20
> -	dma_unmap_single(ab->dev, ATH12K_SKB_RXCB(msdu)->paddr,
> -			 msdu->len + skb_tailroom(msdu),
> -			 DMA_FROM_DEVICE);
> +	ath12k_dp_unmap_rx_buf(dp, msdu);
> =20
>  	offset =3D packet_info->dma_length + ATH12K_MON_RX_DOT11_OFFSET;
>  	if (ath12k_dp_pkt_set_pktlen(msdu, offset)) {
> diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wirele=
ss/ath/ath12k/dp_rx.c
> index 36be543b7c50..7853d215d81b 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
> @@ -185,8 +185,7 @@ static int ath12k_dp_rxdma_mon_buf_ring_free(struct a=
th12k_base *ab,
>  		/* TODO: Understand where internal driver does this dma_unmap
>  		 * of rxdma_buffer.
>  		 */
> -		dma_unmap_single(ab->dev, ATH12K_SKB_RXCB(skb)->paddr,
> -				 skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
> +		ath12k_dp_unmap_rx_buf(ath12k_ab_to_dp(ab), skb);
>  		dev_kfree_skb_any(skb);
>  	}
> =20
> diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.h b/drivers/net/wirele=
ss/ath/ath12k/dp_rx.h
> index 82700474548a..7e1f12c68316 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_rx.h
> +++ b/drivers/net/wireless/ath/ath12k/dp_rx.h
> @@ -187,6 +187,17 @@ void ath12k_dp_extract_rx_desc_data(struct ath12k_ha=
l *hal,
>  	hal->ops->extract_rx_desc_data(rx_info, rx_desc, ldesc);
>  }
> =20
> +static inline void ath12k_dp_unmap_rx_buf(struct ath12k_dp *dp,
> +					  struct sk_buff *skb)
> +{
> +	struct ath12k_skb_rxcb *rxcb =3D ATH12K_SKB_RXCB(skb);
> +	enum dma_data_direction dir;
> +
> +	dir =3D rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE;
> +	dma_unmap_single(dp->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
> +			 dir);
> +}
> +
>  void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_bu=
ff *msdu,
>  			    enum hal_encrypt_type enctype,
>  			    bool decrypted,
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c b/drivers/net=
/wireless/ath/ath12k/wifi7/dp_mon.c
> index 1e29c13ad66d..2327ac05e073 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
> @@ -2722,10 +2722,7 @@ ath12k_wifi7_dp_rx_mon_mpdu_pop(struct ath12k *ar,=
 int mac_id,
>  				drop_mpdu =3D true;
>  			}
>  			if (!rxcb->unmapped) {
> -				dma_unmap_single(ar->ab->dev, rxcb->paddr,
> -						 msdu->len +
> -						 skb_tailroom(msdu),
> -						 DMA_FROM_DEVICE);
> +				ath12k_dp_unmap_rx_buf(dp, msdu);
>  				rxcb->unmapped =3D 1;
>  			}
>  			if (drop_mpdu) {
> @@ -3135,9 +3132,7 @@ ath12k_wifi7_dp_rx_reap_mon_status_ring(struct ath1=
2k_base *ab, int mac_id,
>  				idr_remove(&rx_ring->bufs_idr, buf_id);
>  				spin_unlock_bh(&rx_ring->idr_lock);
> =20
> -				dma_unmap_single(ab->dev, rxcb->paddr,
> -						 skb->len + skb_tailroom(skb),
> -						 DMA_FROM_DEVICE);
> +				ath12k_dp_unmap_rx_buf(dp, skb);
> =20
>  				dev_kfree_skb_any(skb);
>  				pmon->buf_state =3D DP_MON_STATUS_REPLINISH;
> @@ -3148,9 +3143,7 @@ ath12k_wifi7_dp_rx_reap_mon_status_ring(struct ath1=
2k_base *ab, int mac_id,
>  			idr_remove(&rx_ring->bufs_idr, buf_id);
>  			spin_unlock_bh(&rx_ring->idr_lock);
> =20
> -			dma_unmap_single(ab->dev, rxcb->paddr,
> -					 skb->len + skb_tailroom(skb),
> -					 DMA_FROM_DEVICE);
> +			ath12k_dp_unmap_rx_buf(dp, skb);
> =20
>  			if (ath12k_dp_pkt_set_pktlen(skb, RX_MON_STATUS_BUF_SIZE)) {
>  				dev_kfree_skb_any(skb);
> @@ -3292,9 +3285,7 @@ ath12k_wifi7_dp_mon_srng_process(struct ath12k_pdev=
_dp *pdev_dp, int *budget,
>  		}
> =20
>  		rxcb =3D ATH12K_SKB_RXCB(skb);
> -		dma_unmap_single(ab->dev, rxcb->paddr,
> -				 skb->len + skb_tailroom(skb),
> -				 DMA_FROM_DEVICE);
> +		ath12k_dp_unmap_rx_buf(dp, skb);
> =20
>  		end_reason =3D u32_get_bits(info0, HAL_MON_DEST_INFO0_END_REASON);
> =20
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/=
wireless/ath/ath12k/wifi7/dp_rx.c
> index a32c804403e8..f9abcd047a8a 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -741,11 +741,7 @@ int ath12k_wifi7_dp_rx_process(struct ath12k_dp *dp,=
 int ring_id,
> =20
>  		list_add_tail(&desc_info->list, &rx_desc_used_list[device_id]);
> =20
> -		rxcb =3D ATH12K_SKB_RXCB(msdu);
> -		dma_unmap_single(partner_dp->dev, rxcb->paddr,
> -				 msdu->len + skb_tailroom(msdu),
> -				 DMA_FROM_DEVICE);
> -
> +		ath12k_dp_unmap_rx_buf(partner_dp, msdu);
>  		num_buffs_reaped[device_id]++;
>  		dp->device_stats.reo_rx[ring_id][dp->device_id]++;
> =20
> @@ -761,6 +757,7 @@ int ath12k_wifi7_dp_rx_process(struct ath12k_dp *dp, =
int ring_id,
>  		msdu_info =3D &desc->rx_msdu_info;
>  		mpdu_info =3D &desc->rx_mpdu_info;
> =20
> +		rxcb =3D ATH12K_SKB_RXCB(msdu);
>  		rxcb->is_first_msdu =3D !!(le32_to_cpu(msdu_info->info0) &
>  					 RX_MSDU_DESC_INFO0_FIRST_MSDU_IN_MPDU);
>  		rxcb->is_last_msdu =3D !!(le32_to_cpu(msdu_info->info0) &
> @@ -906,10 +903,12 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject=
(struct ath12k_dp *dp,
> =20
>  	buf_paddr =3D dma_map_single(dp->dev, defrag_skb->data,
>  				   defrag_skb->len + skb_tailroom(defrag_skb),
> -				   DMA_TO_DEVICE);
> +				   DMA_BIDIRECTIONAL);
>  	if (dma_mapping_error(dp->dev, buf_paddr))
>  		return -ENOMEM;
> =20
> +	ATH12K_SKB_RXCB(defrag_skb)->paddr =3D buf_paddr;
> +
>  	spin_lock_bh(&dp->rx_desc_lock);
>  	desc_info =3D list_first_entry_or_null(&dp->rx_desc_free_list,
>  					     struct ath12k_rx_desc_info,
> @@ -927,8 +926,6 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject(s=
truct ath12k_dp *dp,
>  	list_del(&desc_info->list);
>  	spin_unlock_bh(&dp->rx_desc_lock);
> =20
> -	ATH12K_SKB_RXCB(defrag_skb)->paddr =3D buf_paddr;
> -
>  	ath12k_wifi7_hal_rx_buf_addr_info_set(&msdu0->buf_addr_info, buf_paddr,
>  					      desc_info->cookie,
>  					      HAL_RX_BUF_RBM_SW3_BM);
> @@ -995,8 +992,8 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject(s=
truct ath12k_dp *dp,
>  	list_add_tail(&desc_info->list, &dp->rx_desc_free_list);
>  	spin_unlock_bh(&dp->rx_desc_lock);
>  err_unmap_dma:
> -	dma_unmap_single(dp->dev, buf_paddr, defrag_skb->len + skb_tailroom(def=
rag_skb),
> -			 DMA_TO_DEVICE);
> +	ath12k_dp_unmap_rx_buf(dp, defrag_skb);
> +
>  	return ret;
>  }
> =20
> @@ -1298,7 +1295,6 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_pd=
ev_dp *dp_pdev,
>  	struct ath12k_dp *dp =3D dp_pdev->dp;
>  	struct ath12k_hal *hal =3D dp->hal;
>  	struct sk_buff *msdu;
> -	struct ath12k_skb_rxcb *rxcb;
>  	struct hal_rx_desc_data rx_info;
>  	struct hal_rx_desc *rx_desc;
>  	u16 msdu_len;
> @@ -1328,11 +1324,7 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_p=
dev_dp *dp_pdev,
>  	desc_info->skb =3D NULL;
> =20
>  	list_add_tail(&desc_info->list, used_list);
> -
> -	rxcb =3D ATH12K_SKB_RXCB(msdu);
> -	dma_unmap_single(dp->dev, rxcb->paddr,
> -			 msdu->len + skb_tailroom(msdu),
> -			 DMA_FROM_DEVICE);
> +	ath12k_dp_unmap_rx_buf(dp, msdu);
> =20
>  	if (drop) {
>  		dev_kfree_skb_any(msdu);
> @@ -1379,7 +1371,6 @@ static int ath12k_dp_h_msdu_buffer_type(struct ath1=
2k_dp *dp,
>  					struct hal_reo_dest_ring *desc)
>  {
>  	struct ath12k_rx_desc_info *desc_info;
> -	struct ath12k_skb_rxcb *rxcb;
>  	struct sk_buff *msdu;
>  	u64 desc_va;
> =20
> @@ -1410,9 +1401,7 @@ static int ath12k_dp_h_msdu_buffer_type(struct ath1=
2k_dp *dp,
>  	msdu =3D desc_info->skb;
>  	desc_info->skb =3D NULL;
>  	list_add_tail(&desc_info->list, list);
> -	rxcb =3D ATH12K_SKB_RXCB(msdu);
> -	dma_unmap_single(dp->dev, rxcb->paddr, msdu->len + skb_tailroom(msdu),
> -			 DMA_FROM_DEVICE);
> +	ath12k_dp_unmap_rx_buf(dp, msdu);
>  	dev_kfree_skb_any(msdu);
> =20
>  	return 0;
> @@ -1998,12 +1987,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath1=
2k_dp *dp,
>  		}
> =20
>  		list_add_tail(&desc_info->list, &rx_desc_used_list[device_id]);
> -
> -		rxcb =3D ATH12K_SKB_RXCB(msdu);
> -		dma_unmap_single(partner_dp->dev, rxcb->paddr,
> -				 msdu->len + skb_tailroom(msdu),
> -				 DMA_FROM_DEVICE);
> -
> +		ath12k_dp_unmap_rx_buf(partner_dp, msdu);
>  		num_buffs_reaped[device_id]++;
>  		total_num_buffs_reaped++;
> =20
> @@ -2017,6 +2001,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath12=
k_dp *dp,
>  		}
> =20
>  		msdu_data =3D (struct hal_rx_desc *)msdu->data;
> +		rxcb =3D ATH12K_SKB_RXCB(msdu);
>  		rxcb->err_rel_src =3D err_info.err_rel_src;
>  		rxcb->err_code =3D err_info.err_code;
>  		rxcb->is_first_msdu =3D err_info.first_msdu;
>=20
> ---
> base-commit: b1ed5a45b994a6473ca1cf34f35a1bf87f1d8e2a
> change-id: 20261014-ath12k-fix-dma-mapping-for-reinject-packets-2eab34ca5=
acc
>=20
> Best regards,
> --=20
> Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20

--Dlm3l+ocw/dOCERS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxLRnQAKCRA6cBh0uS2t
rDl4AP9kRU/UPyxxgxPa432skV1Cbg5p6BUqtO3Zc5bIcsCxUgD+NOv8GkjmU1by
tv0mLyb78sfGYecJTjyvyZMI+YsCOAQ=
=lcd4
-----END PGP SIGNATURE-----

--Dlm3l+ocw/dOCERS--
