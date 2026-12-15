Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331486;
	b=ezpvBMcuMmJdiw+s+ZJiv64Krt5Uw43igbN0HG/Jhk5bWWgUz/C2oNXNmYIi0ALEQJxt
	 MuSCFHIkl5PGe77Jf+kG6tWQzbwVKO6f2p9Ai4pRjwpFv+B+TPtGwb1POVoa4ZWvsvlGY
	 3o+2PLSmGGZN0urydOV0qV3KdQGzGsyPqqxFQ4+R6aAyC21AMZMp5/Qgfetnm21WpFTvX
	 4L7cQDEjyNi/QOfhxQDLvv13h3mFfxnGF11Qd9/Hwqf3ZjAlnlb+TDv7SgT/ZGrYw2/4b
	 aMd2SJaYMoqo4bFz8cVXLpsy2KPZLgvolRlBSxgif2uzNu3KWwiO+7maP/ITEf3QtKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=;
	b=3dZ1GOpJYePf7ta08XG/k/c0EmMTwJ7dxDbMUTxsAw7h2326+hYguljHPLhDZINaKoLs
	 9GTtnyShWEelsYsD1y2LYKlJvzJLn6iPDPQ3ESYKFTYNQmVyD8iX/GH8/J4bq4VdELoUW
	 u0w4agwYMeaTf170NyjfXB/8bInQ1aqhzJmMLI0vD4yQs3hZ0dt9/QD4Qqw2+q4xuUfMt
	 M7yp1sfXm8MtxvQjGW6sp5qfL6jAvTSEqhAJ/g+pQuLqtUb4m9rZaHjmVtElUHh9/fkuo
	 1akqvJMCDHQq/5Hk173MtzdqQHF5X5qOYnmTMWMgaSHR4qRprB40QH6cQ/ukL5GJmXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMzpccLM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKuaCwiF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48FC606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMzpccLM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKuaCwiF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF98Ekm2170529
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=; b=dMzpccLM6peVkTC3
	E8yyxni4TokAH18IiIG4h8A7FjliR8gt+lzfHAS7k6q3PBW/Cjgw1eVCOHuqva4e
	mrYpSoU2Rlwl0txwrlMjRUrTYAF7FjJ47WQaDzSHT+8Z5FlyRK3Weyg1o5C23SSk
	nrcknp7UTuuobak73CEuRCp3ja9KFa4KkBvd1Ldgfi0JJDP3qp7KHfFfCSJ9hHId
	N921x+enAbT3zeeusfYh5L6YZHRwo22p9MgjH4caZNS2Yfd2tw5Fhn4HDD4GbmU2
	Y+u5hQlxCqiU8J+YBYRs0HxIJA2+7iZyIVE4myhWHvYcdJTv++Ev+K7DmAFuxW3W
	xfbiIQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9wnc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 10:44:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso152407085a.2
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 02:44:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331484; cv=none;
        d=google.com; s=arc-20260327;
        b=rpOOMMRiyvubLwg8USF5JatO+7zxk5ca3UJz6xMRgjSNNbGOaSRHfd6m6i6ENim00h
         flP9zbVp0lmESTG2/ut/DcNyu23ic4U+0e5N1TUKAXGJHxWnkmQN/EJvYUHyLxAyvV6T
         OaOB0bKeKYmsOaX1bHb8tIAfFp9qh/e81dVDabZkNk0bGZez201EyhvBV3O1UZoYSE6k
         Uii5NmXPWto+p5t9Gph/Vwv7bVwSpgHzUHSSj9JQFgHvAw0Zqpki4wi6Y5vy+bIJpdIF
         Vd+iw0DgGNJ7RQnXAKRAvvMfH8YkX3rxZ5Ts/O08r72yVOHNvkl+rHMZjtsvl5/kmQTW
         3eTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=;
        fh=BUqWovy5orSnTxYMo43tvSlrsvmERxHFFgUeSRA87xU=;
        b=UxreAauSys2y9Y//ptRQAwiHx4rgPhkCuApVjfZE+SPIqFOW9szhbgqCffBi6vgBhY
         Owef2VdkKGz60aXkdrFA/Cd9KsMWYq151UXyZwrtI/Wbnc9+WbMlCJHY9qyE3hFpB1/7
         hCMpBNSb3uQhZTETG2YzztFaLg5oXzERpEZfcs6B5BL9yW+X7iBmQM5jV9CjJ3TqTVlF
         KnkVO1N2+GaL+oY/OT6yYkqfpff01oZtCfKRr5bl7qCdOg+k361qmLHP/vX6j8tZF0eK
         0fU8Zelqzl4MY6lrR79t7UhwGAPiXNg1sbpLVlwp+XeyUu+QfpVykTTBU/tLb3nYJpY7
         iPjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331484; x=1797936284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=;
        b=RKuaCwiF5W1B8D7Wd/pHQ+Ipvk5mbi16jpfVkCPe+CG3WKD5IGeonWv2OJeOhs5Pgp
         trTya+CRvZiJoEEhcvemrn6Pykr2AkaOid3uOpnLcX9axtHrrEWNiGp1KkFgFXlZNyiu
         DDROBuGechF6KowY+3R0jn/PkdMzu8MqTXUt+qozWGX18ePIakEGa/dqRoKZrIpHrtKH
         r+4cwee6l45WMj6ezqXSgFhFJz+gnC24T0VRPhJwy/gbaBQVujx37eE5oI5DydzHJf6p
         uXTmeGyUAYk+l08bbOjEYmt7SG2NWxwPVjOJhDO3aYP7e2E5khqqQrbR7p1hAu1RLHU8
         eArw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331484; x=1797936284;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=;
        b=fU4gRqCtQAzsOyGhs67ffb4YQI+ALcKucVRfYFhyuM8bcgUZfWdvWnu02kI4vHytPM
         EjaXNP0WECE0o03pvwibGzNf49BkerNXUSa9CBykcp2fUZi3zyT83tW7Dbpxuny0OGTj
         xrK8nzBFCr7oFVt9Mk5pvvDnF+hULfOhxyT0ogvhMced9JYO89QyBo1Y1J3LGZwDUdoW
         UGuHhC25pubXGXTwkfsmL49C/Cs2K09hgwPN+QTxmA69jbFTnNQ3LzNRZzJ8mFoBGSSP
         Bd0BfFsz368EOQg3RCEN92GOkFVPym6obhcfK18yRDoZviFR3C+1t+L2DO40ZqvTzBOK
         KVnw==
X-Forwarded-Encrypted: i=1; AL+hErEmUx6E/NsvYbPngnSWCHvub61ows7cHAk4LFMzZHNE6zRMXYMU4i2sdIOh4ewy/+EIae0XDJVn9Gl6cEJrgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRiemScrTGfGCyi35NmdFKucDiVVQEr06sCh2Kf4215jqpoCRW
	Hn2926rRX8F0LvmPYE0rL2xu2mqEvNUQ1641y+MtD7JoX1dmBV3Nk/XvnUCPQUQNsUgAE5FE+Jk
	gCgL9ZDtaxdgSS+3u5npTi+Wq1wBY0TN+fOy/012WXw4bs39AkF8AUg8FRotrOpExt9O7XOBNkt
	wh4YViowNI5XsHP116h8vlsJEoS0r8fh53k/BmqOUWAa/z
X-Gm-Gg: AZFdTZc1tdDSyVGNMhs68kE88TwdjxXLArimchqkx0/XDSYQMMc/n0HsYNhi+Oq9Cs3
	e5KLJsEzIh2/DxpDFCOzPOCEHhop6Q3LZDnAy650trHsHgG8O8zV5rjSkfsUXKAOmYDOQVP1a8d
	WAdHu0sVe8xQtr4wKy2irQK5EsmEh/6LGvTp4a9N2OjCT3vlPyPm4Y7yubC00bjwcuMz4pfaxZW
	sSOSBiHdCFcmG1xjqVb5GmgFMkuaNzZpz3OdSD1GVQj+tdVSCwdZOSGlEAN0WdwtjOCM2CNKil/
	jetYa5guCR6f0S52SafkPDtskNpUO1oLHCY1rDc=
X-Received: by 2002:a05:620a:269a:b0:94c:b110:81cf with SMTP id af79cd13be357-94cb110961bmr236886085a.58.1797331483870;
        Tue, 15 Dec 2026 02:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:269a:b0:94c:b110:81cf with SMTP id
 af79cd13be357-94cb110961bmr236881385a.58.1797331483348; Tue, 15 Dec 2026
 02:44:43 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-6-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-6-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:44:32 +0100
X-Gm-Features: Aa3M54q6xRZ_mDN5wm87hr9BB7tZH66CUJnd2Ev3g7W-Ys3y2kMe7COpVvPQutc
Message-ID: <CAFEp6-0eeDWWrx3hmfrWZNEgRSYxRubtfWeFnVZn_pfFxUz8=w@mail.gmail.com>
Subject: Re: [PATCH ath-next 5/6] wifi: ath10k: usb: add device ID for Atheros QCA9377-7
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX3KKC0uA3YcCW
 B7+N+udGjJbi0dYxe4AYPtDAg/fGtMnnvhwHnCprjf+Brfb8gpj4sAb+EL/+DjpkurwJi12El8i
 unCAv+xnNIZmkdypc7+PnkiUwyi9COk=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b211a1c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=lxSLIqpKKTIRMb7SvDcA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: GqndkJV-AFBFTZMYDaPnP9EEO6pTkqKC
X-Proofpoint-GUID: GqndkJV-AFBFTZMYDaPnP9EEO6pTkqKC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXyyWGWACjhvS6
 /PK9Ygaab7BUCJr+JTKdJLhl7YFUFDMR5KKCHmPA9eb4jZEwUFZJkwmWe8oJOtLA3ZPeMu6IhLx
 8z3RUJyTn+K3g8bbqoEo3EAsrme++df9JLsAajmu2RmXLFBv+tkemdd1Q2MQ5odNiQSObDrt9n9
 CPYs0fdkS5ivkCC1HkH59ArpDwlQzi8PzLtzXYw5AbqZo2vyHuUjF08j+BuzR+EV6EDqqVQh4Ze
 DFfRn1lJZHc4gIT5jc9eiQ92eG1TZZltpOrin3tuKZu0C+Eksj3v4Ycm6GffJkqbMo5uGPmeXYu
 M9lgLiCNAiUOibH3GFw31nlNQ1etVYyRB79YxQyo/B/XfDfkkzNMDbpPf2IZSpMAEaH0+t1xtkG
 SIT7o3whvqKUQgCMPrkH5o5ThmzHChFsADDPgj0eegBQzju1PCZtneua9doMVRHzJYH7yinHkEd
 uE3IOkz5zSMas4FeqFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

On Sat, Nov 14, 2026 at 10:10=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> Add USB device ID for modules based on Atheros QCA9377-7 chipset like
> 8devices BLUE bean or SparkLAN WUBQ-159ACN.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>



> ---
>  drivers/net/wireless/ath/ath10k/usb.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless=
/ath/ath10k/usb.c
> index 71de38111c5e..9804ea0ffacb 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.c
> +++ b/drivers/net/wireless/ath/ath10k/usb.c
> @@ -1156,6 +1156,7 @@ static int ath10k_usb_pm_resume(struct usb_interfac=
e *interface)
>
>  /* table of devices that work with this driver */
>  static struct usb_device_id ath10k_usb_ids[] =3D {
> +       {USB_DEVICE(0x0cf3, 0x9378)}, /* Atheros QCA9377-7 */
>         {USB_DEVICE(0x13b1, 0x0042)}, /* Linksys WUSB6100M */
>         { /* Terminating entry */ },
>  };
> --
> 2.43.0
>
>
