Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125673;
	b=wnEIJuuH6yYByu2b2ye0Hak0kirYoa7FEas13okTFyYxP7sDDu9mL/awTC3cvKyDLjWT
	 KJkOZryxui1txHkhN4qyXnA4rGLqWX4GF+dfYFGnTmr9fl5fa6Swac0t18/KwgeHpvb6O
	 swQW/MPmA3W0nA/aiLjmFpdfiWY5FWRZEXs6HR3k0y8lYxJC34tXwO269A0muAgetfecR
	 j7FB6kRMUk0IIRFDGR4n9xNgzK7n79EVx4yCxjWKrH3B2sHZ6xVB7QivxB5HjL01tZ4LZ
	 k04GkKpuwP8rdn77l5I4GIVkuQtIpTNLBp2fJUk3ql/M7UXeFD27JS6OwQnn2DI2YHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GXoV6nOvbVDojIDejhLDSnNyzO5/E6VuwQhJHELHkXA=;
	b=pZojx4G2dARL9oP4lUACFLoFARusfyojX0vLAvFnBDlv2XG7/0ElAwpKiTdsPhRcgF54
	 bnDbNB8px1PAQ5kFXym49+c4RINj9W0kgQbt1KRkQXaRbbfqqai0d/AMMuE4YnP//M/k0
	 kOL2IAbbMXnkjmo4PJI+KWR+K8JwyocRT6287wYrQgOz88G7Tp0jo3nCwhwObGgVOTmiF
	 58Njww/plH6R4DoW3lr9ZrdQVsCUlM2eeicsfcc4jqwkh/xDg+2ZvcnHHjQJ6mxfMFky0
	 hUX/HkBdIkmee1fc0ljmsWDmGjUAuo/rUw07oqNTW4FkGfbeMkNKgEeZuLOYNwV0DUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYaecifc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CIPd6QoW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B70606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 01:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYaecifc;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CIPd6QoW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCNip2k439717
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 01:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GXoV6nOvbVDojIDejhLDSnNyzO5/E6VuwQhJHELHkXA=; b=hYaecifcJj4DB61T
	qAbflnKKVNNx6G8H/m8JREoZf9QPsN6XMKdc57HAjCX50Ty6aO6H1j6oWLwhA1kr
	YEjGBDllptKnYSx8K8HYYUExHL9rnm2fmBXpC85Lgq0oXEtBKKXvMfKwPIwVSlQ7
	cIPrfe6VrgtymECiJU9CUZ6tJrWeWLT5LsHgl2M3Kcq7EsEfLw//03LbXUKHS617
	bgPOM4oE5niFzbqJOjYVpRecbc4fB6UqzgWATmjyyqkMT5jIfrZApYup3Fqs0oUJ
	6Yn4LL07WHkDEo9k2Y86+g8FmJzG6b6jE/Ual0mGWuk6n3ZLDBAMhOuA2p0/Ny3a
	u1C3kQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9s5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 01:34:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so2637014eec.0
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 17:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797125670; x=1797730470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXoV6nOvbVDojIDejhLDSnNyzO5/E6VuwQhJHELHkXA=;
        b=CIPd6QoWMG6Qr81DUZJ64F2Je2W9LOsCY/hDJqxZYyQWiovuh3j5EJpgPXt+xF70c5
         rwsCsrJh+WxuV9tGkfzap1Oh/O99lAkcFyhIVXrVL0fkOISC7RLs5IfOYD9B4MFia8lk
         rxY0KKkUWL85ZcsE/yRiKDNKUy+NMTOENg8Tt8GAkpgGXEbpqx/aII3SZ/tpzxQsK1j1
         uksyX0jrCUA2QR/ZhBBbHn1rjZ1xQCm6BexYPYSdJqb4436/vRI58XYJp1gOn/YyBdiX
         N73Nzt6720rzWCZ+CUXy0yw/KKwRYTGcvFSqW72+Nc6YpFqSmgBeKskU96EuY4n3XMC+
         uUrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125670; x=1797730470;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXoV6nOvbVDojIDejhLDSnNyzO5/E6VuwQhJHELHkXA=;
        b=cYBAUyezIZIG6Vy7/hyqleEaOtU1wgl7my4QBSvFz9SI+FThenGX/499Zg7tGHLqxk
         0zVcbaKx1tAFbFCMZlxAM6KRFinEBQUiKd8sRPiSBlhWNoS8faiYQ9jqbW7mjopoYASe
         8B7XncuDp9zIHpIYW/oa4+1N33/Ok2T6qp8Q86rakQDt0dmksc79q3UMEbdXUujEwhpS
         jCwjJB/BWUt6pbK4BaQu/R/HG6MGZdqLC6evYaDfIZK8glam8ukfkDx2It98eDRX2bBN
         53u6dmncpUO63rQn9JvOrNjOO2dLqF525kRwQ3d51K8dM0hSWnu/1Xy0tlaMHEIhJQph
         20Xg==
X-Forwarded-Encrypted: i=1; AL+hErEB7U/8MR/gBdbXfjTIgb2+hltsmnxgYfnhnkJ27xpuCGZnYS+/MiTp+QGhmWptYlAy0KL05Eda4M+Y4gpqmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+jqZdWCshtEtdQ3rkqzkZQsGmE5lTN4H26EWtSFr7I2EBv39aw
	iP/y+UtWcAZG0IQkZxF+NurU+TGyoho0bGhE+nChVm2l5ORafwcEhFt9uOzYX1hJoS3TJr+cuiB
	WkdJ4griuivLBbl5dVYYOtvUeXqL0RoLuvoL1oXaAOTJrQ5/kpZ5B7EKZyhPWZNwCxYbIWQ==
X-Gm-Gg: AZFdTZdssXywAjXtjy2QybHk59Cd+GCzD2Gpqg4c/4CHmyJ1JAKX4PakO2383PMX27I
	WSZI3XSRwDkfuEU7rmqq+lEwrwCtXL2ZcTuKy9MKyrMLcX+BdujoludmHgfcf8rMkJKDpFBpJbS
	9RYDOdP4uFYeMdtC7Gzlg59v1V7DWEoY04BsSNmn/vV/NfCSWiNxOP/XR1r0HYIpFTvS9SHoRxy
	o3eV7eYDeGbjB/fNO/Gm7FWTCeTqb4WYEZF/iwUNZ2FYhO3llcB/mQInRz6iYRJKGC2LDt1yOSK
	rvMVBozjE7GUfA3Ybn1F05ip6tsm511vPtSby8Nt95i2EC7QSSRJHF6msgoUeFMPnzfsVBdp71a
	vTLGldMp0fywmUB76QEpPTAB3wgRzmr89giiZAENq9/aQKenJIX1XIvNgWTOXKsam8FjFvcykuy
	EdpEOy2C23kOB8GGTTCstAROA50lhb3SDoCDe3gh4=
X-Received: by 2002:a05:701a:cc4f:20b0:1b6:2d54:4045 with SMTP id a92af1059eb24-1b62d544142mr570259c88.38.1797125669950;
        Sat, 12 Dec 2026 17:34:29 -0800 (PST)
X-Received: by 2002:a05:701a:cc4f:20b0:1b6:2d54:4045 with SMTP id a92af1059eb24-1b62d544142mr570244c88.38.1797125669351;
        Sat, 12 Dec 2026 17:34:29 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm11869923c88.6.2026.12.12.17.34.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:34:28 -0800 (PST)
Message-ID: <4ddd38f5-427c-40b2-80e5-6bb248a04fc2@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:34:28 -0800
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
Subject: Re: [PATCH] wifi: ath12k: set cmd->scan_priority in
 ath12k_wmi_send_scan_start_cmd()
To: Uriah Welcome <uriah@uriah.dev>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        Max Honcharov <max@honcharov.dev>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
References: <20261208125130.274961-1-uriah@uriah.dev>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208125130.274961-1-uriah@uriah.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNSBTYWx0ZWRfXzfJtf/HmxWsb
 J/fGaukcZplVgeVoZIAd7tV6y3Btk0Jt3nJ/5LvjxsxTb/10bJvSzhHsf0kXz8LzznD9jmtYY9H
 9JtJ5pQIYWPhmlih9rfM9dBEzlXavbNxOij9HSOgymrHg5bKPdlHfRRDnBNNR/0zEuiKULpd8uD
 gGpyNdEyZeeniqG+2ji3qvd9h+moG9QW/AK6UoTOHm3yK3Y7NEQRJe7fI0E73zlp5UBuAQOaOlO
 zjjEWEMKBsshwNWfrfCl4sALwQG0Bu0d6A14ly2j5Y6BJphX9OzoUrf0K0SYdLmY6hCtnbuno4h
 wKKm3+9fiM52F24VdiJV2qFTVNJXztxAEuQCrb+nlCfSKM1F/DAKkvhxJQzmCq69cYMNnYk1yih
 5Hhg3WKdcVXuMG5C896i/7EgpuoZ4N+Q0BLTPzavcgbsfWy42RP1z9LMwZMZpA9gpWyCwaKIj5U
 nAm5vjqHeNlwf3nYOug==
X-Proofpoint-ORIG-GUID: XTYgNbkcxrjaLTPc1K0jR5t7VqPngQdQ
X-Proofpoint-GUID: XTYgNbkcxrjaLTPc1K0jR5t7VqPngQdQ
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1df627 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=MwFFIjIyO7By_o6xdlcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNSBTYWx0ZWRfX+hth0m1yfEty
 IY251LB6YiNGiqgR6+6vj/I7XpSZrBXUCdvLeH77hYjSBn0kZUOCB3QRoJaFDu/8mUeDlXk2+0W
 dGkCUzPclJo1bLDsbThAgWYSuDK9XMQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130005

On 12/8/2026 4:51 AM, Uriah Welcome wrote:
> Commit 591de41d7008 ("wifi: ath12k: add 11d scan offload support")
> updated arg->scan_priority in ath12k_wmi_send_scan_start_cmd() so that
> host hardware scans use WMI_SCAN_PRIORITY_MEDIUM when 11d scan is
> running, preventing the firmware's MEDIUM-priority 11d scan from
> preempting or canceling the host scan.
> 
> However, that commit accidentally removed the assignment to
> cmd->scan_priority. Because ath12k_wmi_alloc_skb() zero-initializes the
> WMI command buffer, cmd->scan_priority is always sent as 0
> (WMI_SCAN_PRIORITY_VERY_LOW).
> 
> As a result, when ath12k_mac_initiate_hw_scan() triggers a host scan and
> immediately calls ath12k_mac_11d_scan_start(), the firmware's 11d scan
> preempts the host scan and delays even single-channel quick scans (such
> as iwd's autoconnect_quick) by ~7 seconds on boot, resume, and after
> disconnect.
> 
> Restore the assignment of cmd->scan_priority from arg->scan_priority.
> 
> With this fix on WCN7850 hw2.0 PCI (Microsoft Surface Laptop 7,
> firmware WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3,
> iwd 3.12), post-resume autoconnect_quick scan time drops from ~7.58 s to
> ~0.42 s and PM suspend exit to Wi-Fi connected drops from ~7.94 s to
> ~0.70 s.
> 
> Fixes: 591de41d7008 ("wifi: ath12k: add 11d scan offload support")
> Tested-by: Uriah Welcome <uriah@uriah.dev>

every author better be testing their patches. you use this tag when you test
somebody else's patches, not your own

> Signed-off-by: Uriah Welcome <uriah@uriah.dev>
> ---
>  drivers/net/wireless/ath/ath12k/wmi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
> index b0610ce7d..5c79b8e33 100644
> --- a/drivers/net/wireless/ath/ath12k/wmi.c
> +++ b/drivers/net/wireless/ath/ath12k/wmi.c
> @@ -2704,6 +2704,7 @@ int ath12k_wmi_send_scan_start_cmd(struct ath12k *ar,
>  		arg->scan_priority = WMI_SCAN_PRIORITY_MEDIUM;
>  	else
>  		arg->scan_priority = WMI_SCAN_PRIORITY_LOW;

IMO we should not be writing to arg (since that should be caller-supplied
info). And looking at the patch history, the original v1 had this logic at the
caller
https://lore.kernel.org/all/20230906082948.18452-3-quic_wgong@quicinc.com/

It moved in v3:
https://lore.kernel.org/all/20240905023511.362-3-quic_kangyang@quicinc.com/

I suspect that was a rebase artifact that the reviewers missed.

> +	cmd->scan_priority = cpu_to_le32(arg->scan_priority);

so I'm OK with this, but IMO the assignment to arg->scan_priority should be
moved to where it originally was proposed, in ath12k_wmi_start_scan_init()

 	/* setup commonly used values */
 	arg->scan_req_id = 1;
-	arg->scan_priority = WMI_SCAN_PRIORITY_LOW;
+	if (ar->state_11d == ATH12K_11D_PREPARING)
+		arg->scan_priority = WMI_SCAN_PRIORITY_MEDIUM;
+	else
+		arg->scan_priority = WMI_SCAN_PRIORITY_LOW;


>  	cmd->notify_scan_events = cpu_to_le32(arg->notify_scan_events);
>  
>  	ath12k_wmi_copy_scan_event_cntrl_flags(cmd, arg);

