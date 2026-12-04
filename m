Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394766;
	b=EfWqilxWKUWFMaiLBiSGrDvubIWsp+vxe/8rCtp5bItWHsSJyGZWjtuseR5AqQ64WRSc
	 pu+1gHZ1cw5U4OW78MYjL8duIVurKmL33LdDmyNyUFQFFWDTDaMxzdzodxPamY2SEeSkm
	 /PNO/jU0hMFW5oWOKPIoTBNuaSNxs2UddCJdJ9P7BxHuIjMKz0RCNcAInVzY6W8MX6sRk
	 S1fQns9d1m0FqCih/oFbJzdG/tbxSo9P7atEh4f4/WhJ+3amIkEsPHXEqixc9cit4CL3d
	 VXpKGGol5YsSusvKBx2XiQ9ozdL1pztuYqvkFKLKcsF7CncwTspol6xtluT+pq8bnDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jDcCWfnxVwcoy9boysoLnn+w44WTS0m4zolKLHNlDTo=;
	b=lopKSJQEwCMybXf940rjLrK1V9laWCZmNLqjDDHZE3vYePDS/JQoHHzsvAKr2VvaivCK
	 UZP7o+Uc7f58cq3GL6DZXESPMxPsGidm8dQAjaRJ6Bzuyx6aIL4ofp907NI9e3mbaGUHe
	 PHEQ6J9RpCm9r8RGvCOsP3+LrnhuaXH+QYNWItj5tS0dhcTkmRMBJ31lZXY9YZoK43pca
	 SW0FHEZiMm/WwAEScDWvHq7vYnfZHepcD9rv915aXMBO0jTZCqxjITh/shAXuKNMu3Ah4
	 UZWjsOCg10gSgicRp52+UFnNhtU/Lv+Os6B7erMxgUciA6iWHM4YSQpMKSKp6KSWaaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PJXCUuR/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NoAaXoea;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D463A606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 14:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D463A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJXCUuR/;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NoAaXoea
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ERYaV1243116
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 14:32:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jDcCWfnxVwcoy9boysoLnn+w
	44WTS0m4zolKLHNlDTo=; b=PJXCUuR/Y0fkwrynk8om9ssoxNzYjUPu4Us//8Rq
	R9pqu41/4m0HMt/AsmUfPBg7GMCrVp477gTGN8BnbG1iZ/PSoZWFQDD2PwEA/ifD
	fJq8kCEYfI/2wTW1rmkq5GBLT4tf9hgYDFxxSYG4W9fF+3+CeN8jQKfiuXs0ZlMM
	Bt1dMs33uER5SqkD+loy0HkvAFFbW1rZX1gn8yp0iei+FXb1FvlrRf6GUvQ5P52j
	sx3Tv9aYNakPaGet5O1IFkF0oYX3Xlv/9dg6LY1pMDMMgdO7xQaSW/OhTvsLhFmQ
	sqt1DA4qiy3bTA4B8QAL7+ocKR9F3n+TyC90YORxhgKKKg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7psp4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 14:32:44 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0e4c2f052so15539627b3.3
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 06:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796394764; x=1796999564; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jDcCWfnxVwcoy9boysoLnn+w44WTS0m4zolKLHNlDTo=;
        b=NoAaXoeas7MIZEY6UgQ6kxKn1e0OXe/jZydQouK4R+vSl3aVmV+dLUTKAzRz/Linc7
         qU7vm+1wRmICiulb9iOmPvjcabZU1wAFQICGT1tTWkTprV3NITf7SAOmco2ZRaSxcWWZ
         8DBxB7MEYokmQsmpfmapXj1nW2pudaYanDEi5Nap1q5Bt2c2dFzAkPc9aZ1L9yjEKKmg
         6311XBGDvOX4j9kOK9gi0ukfCs94jl4JXcaCzZtoAAtH0lHd+AieC1x73Lww9jG6pQqM
         kpErej1rkaBJ/AwV8yCYZ+d6/Ok5PiF8xvDoxgKlk4zX7tcUwvUfAMlKRpxAS1TshbPd
         gjXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394764; x=1796999564;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jDcCWfnxVwcoy9boysoLnn+w44WTS0m4zolKLHNlDTo=;
        b=qQE5aHI4pU9Glw3amSr89qF3G/aeP6QmZB4eFy8kivCWRAqw5KAxvnYfpbxOXgNbK+
         v6dnWMA2HXEYatgxy2PKg3QwDePxarHXe+RnJXogexwZ0jO9091FuS2zFjpTv1UzzZTB
         naNY5jFVD8WNWrGO9HNObxRSNJJjSK6K6QYQijSg6QTNi42SY3o9pEekETOaKC9CMZwZ
         ErSQy7lpwhoct4Lw7kD+1Plgb5PPDod0hpvo7sYdAfrnJMYbTGzaixAC4x6RpY0GvhMe
         eW5gb06x8e6b6cFBLD9r1qfZgJAiYB0ge0+S3pyYdo2sk/M3Ynr02EgXIDGtZJYj/FWQ
         NZ4g==
X-Gm-Message-State: AB4q+uGC5/7+qGHt/jySLG8ECbllL1hk35qH9UcYa7ooOqxPUytvF1BG
	sgItqM12vzj0ryOqWA4g/Gh+ARcLLfzUEp1koXxf8aHvLwPz2XBH0oFInYMh5c9bzcCqr/ixWYa
	INxQ7hHp8wps1icNrlJKXnSSVuHYahlYYy84HwEbC6o5w71I52n80W41nIPGpquEciVcYqA==
X-Gm-Gg: AZFdTZeSMCt5wiGb6ajCUln1Adnn/FK/uJ/mFWgjUoB25Oj9gH5MbGmElKdL1q2KXkD
	KoAs1XunVkPR8S2JvTPWH6ywvTnewQekUd8GmF81UZzyzQROQTEtGSTUAMGp/UYF4TWG5HYQsf3
	jITcKJKnhwl001hoTnp46ITVY8xhRp6i8fA3TuuZTZoASsOmfR7EQ7VJg1kjCSkpDNa00DY9YbA
	48VWCI7IGvvGNFWAAHghSxPb7uJAXa2sD0e4mUcc0q2SrDZx6nqhKb+T9EUxaAGJCcp3RdFqXc8
	wloOiYdPDeUs0Sv0v9i33bxfRiK/ZESNZ0Py0yFPiLqWnjRfAAKLfAU5nq78X+D6BlsB4TzgwUF
	t0Q7OpqO9WUpwGsYGAAl9l3sGhB4UhAH42H9feRUabN9EAWq8kSp3pyw08bEhYQ==
X-Received: by 2002:a05:690c:6201:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b660d53242mr12802497b3.28.1796394763867;
        Fri, 04 Dec 2026 06:32:43 -0800 (PST)
X-Received: by 2002:a05:690c:6201:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b660d53242mr12802337b3.28.1796394763246;
        Fri, 04 Dec 2026 06:32:43 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm5883098f8f.10.2026.12.04.06.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:32:42 -0800 (PST)
Date: Fri, 4 Dec 2026 15:32:41 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
Subject: Re: [PATCH ath-next] wifi: ath12k: fix datapath lookup in
 ath12k_wifi7_dp_rx_process_err()
Message-ID: <axLPCfFtcjw2Iy-0@lore-desk>
References: <20261014-ath12k_wifi7_dp_rx_process_err-fix-lookup-v1-1-4670f8f98589@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="0LB29dq9kJBJYwfT"
Content-Disposition: inline
In-Reply-To: <20261014-ath12k_wifi7_dp_rx_process_err-fix-lookup-v1-1-4670f8f98589@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NyBTYWx0ZWRfX1+fdOIccut9a
 Ij+yFKMWRroqFt54tkgQFZHZV0KiYqbtE6TuOh7Wv7Kz/E+15HsouBdP1ZEhZVfd/e2cKk2gvTR
 7vmSgkq+SvxbTsIiseOJxhj2i4vnbDqXU4pJS/BghZHKMJnCljIRMLqkfQNF96/WdiO35OO5pOG
 D7g2WyXrFMY+nD9efzYGU8EnHFqvIk8OEbOJwOpvYvgmTuXOvkBFoT1gmo2w4m/yhAVC3McI3nm
 RkEUiU9h7AOETRMM1zV+D5TFTQN9mOnD4qlUYPTyw9N73m8fex63vU/R4NeRdsptOpxEL9SIFf8
 Cp4Uqe37i8Bn04vOkmdWkAtOAJvOGB5xDtMH5Q6yobxI0nQuyddGhU8TqWMaTXodB3t+uq0jqMg
 lHZAE1D6DTCPWeehDwGzolmJJpodc7xfrrIn2p5fGPdOR9Sf6mv7WGy2SIGRE3q9NTpEfQyjeWT
 zjEUlWSG7A+huJs7wJQ==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12cf0c cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=3KZFoJKSpRKhbBg6Nm4A:9 a=CjuIK1q_8ugA:10 a=rgLfd2eqPrxI30uWTO0A:9
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NyBTYWx0ZWRfX9ZiTHuosB1VE
 /Hdx9t01IaVYoprQTpd3aAAvRXGnSeCXOP2VInWald/a2/acFU6qtnkWeL/TF2l7VwPoISJe/4F
 aUpalEnAtI3oCJcjrtzWM8TfQzi5i68=
X-Proofpoint-ORIG-GUID: 7RdI1voyJ6LsIBToPW5TkPM1_vsYF1pZ
X-Proofpoint-GUID: 7RdI1voyJ6LsIBToPW5TkPM1_vsYF1pZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040057

--0LB29dq9kJBJYwfT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> ath12k_wifi7_dp_rx_process_err() resolves the per-pdev datapath with
> ath12k_dp_to_pdev_dp(dp, pdev_idx), using the local 'dp', while
> 'pdev_idx' is computed from the owning 'partner_dp'. As dp_pdevs[] is
> indexed per ath12k_dp, this picks the wrong pdev when the REO exception
> descriptor was sourced by a partner device in a multi-device group.
>=20
> The error is currently masked by the drop condition that only processes
> same-device fragments (partner_dp->device_id =3D=3D dp->device_id), but it
> is still incorrect and would misbehave as soon as that restriction is
> relaxed. For this reason do not add a specific 'Fixes' tag to backport
> the patch.
>=20
> Look the pdev datapath up from partner_dp, as already done in the other
> Rx processing paths.
>=20
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_S=
ILICONZ_UPSTREAM-3
>=20
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Hi Jeff,

do you have any update about this fix? Thanks in advance.

Regards,
Lorenzo

> ---
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/=
wireless/ath/ath12k/wifi7/dp_rx.c
> index a32c804403e8..633cb91b9e5d 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -1536,7 +1536,7 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp=
 *dp, struct napi_struct *nap
> =20
>  		rcu_read_lock();
> =20
> -		dp_pdev =3D ath12k_dp_to_pdev_dp(dp, pdev_idx);
> +		dp_pdev =3D ath12k_dp_to_pdev_dp(partner_dp, pdev_idx);
>  		if (!dp_pdev) {
>  			rcu_read_unlock();
>  			continue;
>=20
> ---
> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709
> change-id: 20261014-ath12k_wifi7_dp_rx_process_err-fix-lookup-d1a2e08e6c96
>=20
> Best regards,
> --=20
> Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
>=20

--0LB29dq9kJBJYwfT
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxLPCQAKCRA6cBh0uS2t
rAhsAP0ZJG8bPF6CuWPIkqqb6AWjW0QSjC6EXlP7wbMz9CbOPAD/YAmrMhyM/5B+
sw+/uyxadPsb709FCofqxjgEugMnAQo=
=eD7X
-----END PGP SIGNATURE-----

--0LB29dq9kJBJYwfT--
