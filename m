Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395266;
	b=KGfMiRZBlTambwm88wrP7W5oDjC/gEPJbVRj2kPpQLXvvKQE2/La9mUIYpwqg0rIeXy/
	 DMSOeY4oJb7suQG0Yxc0ZV4RlNuztHHOYi9lHo/L5VWNMtoXlmo7GJUeYjd7UINREp40D
	 dUyJJgpl6tSG8f6k6uh5f4pOUWJVLn7hKrxVnKmhZIuFWi7BzYFeZpInW4f1lcnRishWd
	 5i/JCVN6GY3EUA8GmvfST9Gi3hvkP90TiA4fSrueNZiNGwzAqB2z93kz6liNfmcGuof1c
	 4LS6A47n8MJOhWadc/FSkeeXHsLrK6AWUYHNJ1ofcLoZfrVGnmaMfsP6O0sw18YTBJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AXOitfLfDwD/vHhoWGY3yBq1mLIKoPooRkHdkSJfuGY=;
	b=1lOmW80wqKagWRnxnhLd+mvSRQ2oHki+QcxL0u+jeUSkk2fQtJvGC5mIqp3ELXGSujyx
	 sZhZY6dVcpdzIWHhDvxysTjL0st6R2se9td+e+A9hM8bgHueEiyr/Rtbq7bJVlDVdyBxw
	 0Dl0lX+/+vwUnyC3cCA3HkrhTgtXZayYLISTN1K3Q5Vse26fMNx8vjAlA1XGXfmofTVg8
	 TBOWLMh317zOZqIkdF1hJIpUc++qH31UD+0eh4HqPUaXe7uwKBakYfgvHo7YMne1yO8RU
	 7y6n7yUFYrUrttbijWjHZuyI1YVDGOTw/42MK89jftnewDWmiKeOosb3CFaYeWq7scw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fi8EbBUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NVnIfX/1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB42606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 14:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB42606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fi8EbBUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NVnIfX/1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQjJs3534278
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 14:41:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AXOitfLfDwD/vHhoWGY3yBq1
	mLIKoPooRkHdkSJfuGY=; b=Fi8EbBUpB92VWoBGYg0F8bFZ2Rj2bbFcXAK5qj22
	jRtKQ30sz/gtoBL3ZUbH7Esdqh5OeF7wtxIcO6qaqnlSqRTqUH5kkjUT7Xgtkdfp
	GpUhUzlRytVuDWpVQ0jAPJsH7t506S8boBC0mSRpdXDJr40Bm1LRdv3da8+Uw64c
	opPsFbuQr7SYNRW/ojd8Lpru3crA8Nv3COKfvyvEWGWkiZKcxSX3Vu+z/WwJf+D8
	uLt9JE1ra4oRz9v8Ed6hlPBmN1v/DgMqTSx5m16BbRM9gtXADWlK3+Yz6MxZPVUW
	wpq/tmWerS/tgTBSxLW2mz7zQ/0wPEEMUi33EsZhpidPnA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uhnga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 14:41:05 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so138191185a.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 06:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395264; x=1797000064; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXOitfLfDwD/vHhoWGY3yBq1mLIKoPooRkHdkSJfuGY=;
        b=NVnIfX/1mK297++kYw9ZY2QUWTHM2FowMTQcDTWzg3oe/ENPk4iUOJQewb/H63SAdi
         1X+yxsq720NCueDdIhncBKwrbGd1zzXX3iqPCqTUimHnQP+/rcMUHDSRO/t6w4oD3LDq
         800wCGm+dCqPZi7c1Q6KpPlWAt8VnKK2wVIxNDGEDzTdaE7H/s2NE0IvIjaNzD+xzCIr
         5N3B1zG4VGYZv1upJbK2GV5vdIYo5ZpNNcxpF6HGiPls4Qh0Ds+VxDjh2Q8w9po/8fSM
         kglsHXF/VoimgjrEhMRzn2dJZxzvEXC5NX+DAgLD8+pRYBHhQu8uQ7BEkRV4f2AACwVe
         OEUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395264; x=1797000064;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXOitfLfDwD/vHhoWGY3yBq1mLIKoPooRkHdkSJfuGY=;
        b=refMDktigPCYyKO/8zSQ7p1pZs9+6QbeWnZpN8CVKQemO+wX3G+esxQKK69Z93OY6z
         T0nx5VK0HOY02R5Vm7Qj2128xPY62jKRxu4hqBLolchhTORx83jwB3/UrpQpH/Oh0RXo
         jxSQRujiknoezXw7fTHVeJCY9nmSAN4NEUfgjuTWNSuTv2O/3sZQFkpeJgqWOXhrTyld
         taFnz6tp4nlS7aIOacx9k4H2U9dKrRXgeB9MKuXYP8Xhap4wSK+TIjvJbFwzamW4p7sJ
         b8XjCL5I1Krz0e6TW4mE1ioKEUsWUdNinownPBfpBkVWj/xv3sPe/NEH6B0x4D8W25ZA
         OWjA==
X-Forwarded-Encrypted: i=1; AL+hErF9iK7UM+m3iTTFSiqT6G9Hsl8zfWynpIrDfHUNEC7Zdu+1aa/pKEUnJ1pKKZtAnPnOeemevGVBNK3ScdZKzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gxcHJzF6Fvpe/cu/wVEo4dNFTAteHzGikW1lx4Ab1wShR3VEs
	lDEk2ZcACuCN26t9xhiN79O1JhvH4CCsmYH7c0pcOWomBtjdJoEZWCwTUvge1m+PKj4IJWAme/b
	+af9Tx/SwWPFBJ4PcHdILHO96cbvi9R8FIM02eSqisdrdb8M5OLQl+U7YAqP0Jh4a4wcPag==
X-Gm-Gg: AZFdTZd4IAaIHPQi+5Jpax0TEAl9dtjac1/50VvCPHTLCgbXQTd36BvSKUe3kPOnvJO
	6EFDEy470lWNEP6S2I05rhLRAE9IVUnDkGi0MYWJUAPSXvx/36OBdjyJpXODOB8Rsq8OGJom5fM
	tbWDf6TrB1+Ix5Jpz1GYZBSO3LJ0Ypb3jPJGbNynzeGU75oWy1Kc3u/N/9j53AyLmOcn6QN7cNB
	f+1arKcTns5oG4d3H3tLxXNbS9pctPC4enufxX0xbl4XML3jbP1UMqcAaXmpG9uiLhwHAJQshNx
	zxhdmojExDB9MSIJEeDPuJT44EREDVgMMbO3pZn7W3Tin3mveIv8jMVqXUPTPHCIndux6TyfvLs
	2Oy5VkoVBU2jCR1j9IQ8c4AUNTqCrfZQ9MU2DYCavUfkAyl6j4ftvPIUhnKwLUg==
X-Received: by 2002:a05:620a:880e:b0:949:7497:7c1c with SMTP id af79cd13be357-94a82f1fd13mr324965485a.60.1796395264025;
        Fri, 04 Dec 2026 06:41:04 -0800 (PST)
X-Received: by 2002:a05:620a:880e:b0:949:7497:7c1c with SMTP id af79cd13be357-94a82f1fd13mr324955785a.60.1796395263024;
        Fri, 04 Dec 2026 06:41:03 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64c040sm122686866b.81.2026.12.04.06.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:41:02 -0800 (PST)
Date: Fri, 4 Dec 2026 15:41:01 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Kalle Valo <kvalo@kernel.org>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
Subject: Re: [PATCH ath-current] wifi: ath12k: fix DP used for WBM error
 buffer refill
Message-ID: <axLQ_Z5zbmEQZ3YX@lore-desk>
References: <20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-v1-1-21eff2270080@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="ucd8YTV4CsbUMQmt"
Content-Disposition: inline
In-Reply-To: <20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-v1-1-21eff2270080@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: hO2YZqfrkLk2h_ywkqidMDaulNKmsiO4
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12d101 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=2NkOiLrFIAxAN-kG7esA:9 a=CjuIK1q_8ugA:10 a=Dbb02v_TdBqjwh6La2YA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXzfYTyDArFnhw
 2wBDe+yekBfLea5IN0C5cp1n7Ltydrh1Tkf6dT6eKdc/Q8EZvWnVTfi8fGeapzgkI414Y+sB54C
 Syw2H7bsdz/T0n0RgXs8Ho19xBuU1ohCyaWMW71Vcy09OsNymCTdsJUHBkVuG8901PFFglFeSnB
 4cpne1pylxlrBQqm/hpcfHnnm9A8d4eu2XNKsbehMz1Hn/GtY9Zj9pgOgOpsSoqMpdm/bk6T67l
 00+LSEHRm/sLLzyeOw5KoC7jZ0N8M2LRn3XA8GeWRy98J9Kp5da1AU3jyR/IGLF1DJWnkQ06hm9
 QgGkkCfLvrRe/BXr/CwtOBrpKv66goExTWjL3wnNeYrQQz9GX9sRlTjxqgRh6MLO8CAsLB/eWfD
 x4Yjcc318Yns4jd2cycbzh/8mXeuEqdSB0YSX0+KcAd+bt6SYFZBP+uIehcsuH78EUmr9j+/+XT
 OuTTg02Z6XflPWXKgSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX5NmdIEeMWnKH
 5DUDyC9Zl1LTHMc+LSoXk/Vqo6kgNqzMEKpyml4JyrH9JEOAsz098hCger+EthCdaeGJFYdRWX0
 WVMjoG1Trw/tkoNJAmnrGjET5ITP8UI=
X-Proofpoint-GUID: hO2YZqfrkLk2h_ywkqidMDaulNKmsiO4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058

--ucd8YTV4CsbUMQmt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> ath12k_wifi7_dp_rx_process_wbm_err() replenishes RX buffers belonging to a
> partner device, but passes the current device's DP object while using the
> partner device's refill ring. This can map replacement buffers with the
> wrong DMA device and access the wrong RX descriptor state in multi-device
> setups. Use the partner device's DP object consistently when replenishing
> its RX buffers.
>=20
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_S=
ILICONZ_UPSTREAM-3
>=20
> Fixes: 1d18b197bc4b ("wifi: ath12k: add partner device buffer support in =
receive data path")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Hi Jeff,

do you have any update about this fix? Thanks in advance.

Regards,
Lorenzo

>=20
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/=
wireless/ath/ath12k/wifi7/dp_rx.c
> index 95d87dd67872..c3e4ec0ac281 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -2052,7 +2052,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath12=
k_dp *dp,
>  		partner_dp =3D ath12k_dp_hw_grp_to_dp(dp_hw_grp, device_id);
>  		rx_ring =3D &partner_dp->rx_refill_buf_ring;
> =20
> -		ath12k_dp_rx_bufs_replenish(dp, rx_ring,
> +		ath12k_dp_rx_bufs_replenish(partner_dp, rx_ring,
>  					    &rx_desc_used_list[device_id],
>  					    num_buffs_reaped[device_id]);
>  	}
>=20
> ---
> base-commit: 08a3f02fea636e97a7422d1512f76dacdb5b0887
> change-id: 20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-2=
c7ec293f37e
>=20
> Best regards,
> --=20
> Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
>=20

--ucd8YTV4CsbUMQmt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxLQ/QAKCRA6cBh0uS2t
rJ1RAP9Fris/BmDFBSn086F0Jg4FQm93yHsdwYBxL8I/Jr4pxwEAqKvB81Lv2OtY
KsXymE0t1ygOTnrI5cuj7vF1S1Y6AAY=
=b0sb
-----END PGP SIGNATURE-----

--ucd8YTV4CsbUMQmt--
