Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287616;
	b=j0O8nnz0WWgmC7Qh8wkNTmTz3vb89FsG8dwknaPc8yGQx/YqOoNpPOSCDQKx71qHMkRs
	 Ob+mOrmtDNartz2ceZATmPfMVVG8Kuq2u5YVU7jpx57ySayLOCEKpxXYZmd49PN5W3Qu6
	 gLbuUTWZZVaOeDHTenT9JTH7iBi5nuO9TDEDODU7HrFmQsabl5C9nJXcF5ZKp+7l/812V
	 jjWB4i74kEfXPnXffrfrrxIAUX74P8yef8/nhsyf3Z4xvi6T5BrYb3NxNgKj2LqBx8l1c
	 FIxTDt4R4HlKciK8DnCiE+roYojrK6+NYmZruEGR9UHa9DT32JvER5tRxWGR2pe/fPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=;
	b=dsZ5QAlERI3IgD4fssyLc3mxb7VYaT/KDYZcZLoETCjSGbRXoxU6w1cpFyxAzSErMV7b
	 IgPPSXFU4xYcWXneW4NfzOZ3cC2ZpQgXl5GwnM4g3PVTIjAOWXO6VlMv+1HCSGd0jqgLd
	 5TYOLnnnTEhzlMXef/nPsGgd8G1rMXgVGPx+1E9VdH+D97onTPJGApBolylyF0TGpnNtq
	 SbNUs5naK5sKmpyrxAJN6Dw7jA5vf1n81wx2Aa64OzNMTVVQMh28fBWJydnmPd9VKFTRA
	 9sApOefaQsfaWXQTBGaDo3yl8RrKuegdQqbAijQSTsCabOwOxyiscK6Td6MmUZgmMAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DEMrnzZF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eih602VN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9582606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9582606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DEMrnzZF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eih602VN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK935Z349186
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=; b=DEMrnzZFL6mQTrSD
	fmAWHSoC/WtI9ey+a//nmeWfKWZgInQODlo5M/hKBLV3zAaEXIIcRY9tBREdc46d
	iyDwQWqG7CFBBr8N3YbVDIQbSkFFwn1mBiMTVcRIV05ywavX8IrblBHhZSGLEG2z
	bsYtxmrWiMz/qrkkBealUBNuvA17+RYhmF8dP+H5qTF9wpJVJE7X6S2GM3iTEO79
	6g0WLDZEtkFw1cBh2PdTq3Zm7FiuSMWKF18iFMdb2WBJgnMcXZT+EQNsn6Q36+Bb
	QoC2+2zFHV7WN3yVPh586XeMuW3BZe1JyRlcOd5mOh2Xz5JtNjx0KYgaUdbBC+sK
	sIGn9A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ktqcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:33:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso53006eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797287613; x=1797892413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=;
        b=eih602VNgr57UvmQpAEFLUYPchlacA6/oAQqQMa/f+sdLqD4SXCHSuWM727BX6eRVS
         MflZTp4g6qNxJtwOOOtY1GwzK7tI9AUII1ignJmnKYjm+UpLVT4n1n+0HT2OPffCnOsK
         IghLsOSOrPmfmk/RinTe8Lf/IvmSyMMCPX3VPY8VNRDHtKlIjYwtHa2HTJ2yfsFOyXWX
         TQZnlXu3hkgngCJPv4sbo+aSQV4Fynn8ijwj4HarZK+WX7fZS/+njKAivFvvGnU5Q4iF
         wn8HM5FqMsjBlz9iErB7hS5+d/LQIg9zfUr1CX9xzRJp4KrB3S7a7cMZtVxYQMeNzxEO
         Lj+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287613; x=1797892413;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=;
        b=KT24LGIsMhtl5h0nBfsstTLRbHdGNFrjxs2B1K+EAtzrMSG5/H9i0VMpxfIduBUOCS
         3Wuie0tdCQ6dt6V1Bx+bVmBPjpE1iMM7jLRhEh/Rs0I8zVcd/8jOlm/GyrdR1ztCugXc
         vw4klL8Y94RT4DNKNPLvupM03M9i/vgds3oAkYvO7sLk7eV3mLeA5FR3YMpt2irHkk3t
         vabG4j0KLRKmbmljDHzikGWABPeBjTK1THkznjXd9YYjWlLckfhCRVSR+lqzmQ/tpZkS
         y0op8swtEYqBpub49TYz/n1n++8c6PeLl4r799hMmHzt+IwvzelK0/SvygfHt1tgKRkS
         In9g==
X-Forwarded-Encrypted: i=1; AL+hErHFJ2CcIAnxTiN/ktJcY8in0n9d8rq4vZDO/saqTs0SvTBUaj3cM05zNZpsk7aTvVG2okHaQ+xZCA2BRxxnPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8EHDg58r4sHSISQIxeuQUSHPIgJHSQnfXsanohF3bJi5ECqly
	RQBRdml0EUYciqsoV7a97Th/XCz3jLfpWwemSSotzvBtGk7jYxWfR6cBq4vENwGOTImf4ZBfLD/
	u81/vJUo+T99YzxrplhI2M34to8lcHtYZX/19Rr9WT12/fQVswmPYEiKYJyV5X8y3ZF81RQ==
X-Gm-Gg: AZFdTZdS4S2vHH/UGGsK3qohwsVp73PFdO4upR1RlfK/ZiPCNDdBRJP1MGLduqOuP41
	5KUugkT2Pg959EXnTTZonlefuS0jzduebo08Bvhxt2R9u1YfCrBlGQ+BYcls+1RZzpHcB9EcWFV
	twVz92xFmLBV8ScWFmrOJe5T58YK3obDkUYqYLbK609q64FpYQoqb3Psyn3lOxkrM89SPzwAMeL
	EpC2Jk21p+BAk0OhUmULbGpOHFwDOr1ub5VKiZfpOqeLnTy+3SkIsOZl6HvBNQgXl6SZVGM1KAG
	Y5OIOTuUnmrmRgtAS1EA9jTISRiBYfpv0ouGfmn3Ywr2g4Nxj0JlPr5PzLPtQjHsShNwB0pxycy
	SBLlOqgvKHwl09SNIXGEHChHM7fzRpf5IHKmDw4RklaBWZKcn4FZCX1s/8Ur9iUEtreXlX1Q48x
	5Js+6Ep9ntVMaQhlDq9WTgwIqVnGwPaKYGWFFZLN4=
X-Received: by 2002:a05:7300:5bab:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a40add92amr206318eec.10.1797287612960;
        Mon, 14 Dec 2026 14:33:32 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a40add92amr206254eec.10.1797287612005;
        Mon, 14 Dec 2026 14:33:32 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm28146683eec.23.2026.12.14.14.33.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:33:31 -0800 (PST)
Message-ID: <e90428f5-88dc-4197-81d5-36f12babaa14@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:33:30 -0800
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
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Birk Skyum <birk.skyum@pm.me>, Jeff Johnson <jjohnson@kernel.org>,
        Mike Garuccio <mgaruccio@gmail.com>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
 <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfXwuQ1gWwmYa7a
 Gl/VBuzqKua4Ebxx6a1ki1MQ47ounCEZKOeqm9q0cMhknCVwatE9CmaUw5pdz+LtXfAwXOABdIo
 AruBaYSMN2tjcTBQfODPLArzBs2X1WQYYedz4aHm3eRyQZzu7DJqjp90d7ouSY/IYo4j0YKNll6
 ir5iPqzy7Jua9m0HkZlX3NL67nPfUR4E5W+m3LOrMkP8vuyivJVEZp3NmJ0znh++picFhprqfyp
 uhjaRKGT3SDGrOMqq11bcsbUeA2B77WMD+NccS/c3QIJ7GjiRnbPyiT0gLOzHTEXipGJHFS7TJF
 /DLsNcuZh5HDRtYzq4sRqcmG67ub9vJ4MidOkVV8b6MQxvfnl4vntzMmAN0uEro4sFGpGMC7251
 7Tk+rToQ/nNjqIghiQxjSZL4vf56ata7rMR3Ik453Mlj55PDtv+5+Ouvl0ZFTwdbeDPKRGYOxDh
 ugsTyH0+RC5sc7OP7Bw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b206ebe cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZZZ2gqsw3lMqGHfnVTkA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: K6tuYZududYfdY4odBNIv8WAf8ixxFn0
X-Proofpoint-ORIG-GUID: K6tuYZududYfdY4odBNIv8WAf8ixxFn0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX0Vi6v6tgbCXY
 NUVZYWWB7ZM98xBQEZYWaK9TYgS8wUyGENz/VL+GEGaXjXQh7cWFAzYN4vFNjmX+y2sEgTGFefM
 0ups9XZi4omG3SFoLkvsGEnt6tkptB4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140089

On 12/13/2026 9:20 PM, Baochen Qiang wrote:
> 
> 
> On 10/21/2026 5:35 AM, Birk Skyum wrote:
>> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
>> restart as well as for a start. A restart is not paired with a stop, so
>> each one leaves the count one too high until the driver is restarted.
>> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
>> channel context changes, for example when the AP changes the bandwidth
>> of the link.
>>
>> Since commit 18ae7d0cdd76 ("wifi: ath12k: Avoid CPU busy-wait by
>> handling VDEV_STAT and BCN_STAT"), ath12k_wmi_fw_stats_process()
>> completes a WMI_REQUEST_VDEV_STAT request only after as many vdev stats
>> events as there are started vdevs. With the count too high that never
>> happens, so from then on every station statistics request waits the
>> full 3 seconds in ath12k_mac_get_fw_stats(), with the wiphy lock held,
>> and logs "time out while waiting for fw stats done".
>>
>> On a Lenovo Yoga Slim 7x connected to an MLO AP, the timeouts start a
>> few seconds after the AP narrows its 5 GHz link from 160 to 80 MHz and
>> repeat every 3 seconds until the driver is reloaded. While they last,
>> channel switches take minutes to complete, transmits fail in bursts and
>> group rekeys end in a deauthentication.
>>
>> Count only vdev starts, as ath11k does.
>>
>> With this change the Yoga went through the AP's next switch of that
>> link, from channel 128 to channel 36 at 80 MHz, without a single
>> timeout, and the switch completed in under two seconds.
>>
>> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
>>
>> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
> 
> there was an upstream report of the same issue and I had suggested the same change. So
> maybe we should add Closes: or Link: for it?
> 
> https://lore.kernel.org/all/CACfdPNH1Hgz70gYNRFBupxzjpOyBAVBPdxF+f_OLRUwMwXmXFg@mail.gmail.com/

I've added that info to the 'pending' commit:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=6364a846767668e7ea5a8b121414c788d02550ed

> 
>> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> 
> anyway:
> 
> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> 
>> ---
>>  drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
>> index 01f8c65..1b46723 100644
>> --- a/drivers/net/wireless/ath/ath12k/mac.c
>> +++ b/drivers/net/wireless/ath/ath12k/mac.c
>> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>>  						   &arvif->reg_tpc_info);
>>  	}
>>  
>> -	ar->num_started_vdevs++;
>> +	if (!restart)
>> +		ar->num_started_vdevs++;
>>  	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>>  		   ahvif->vif->addr, arvif->vdev_id);
>>  
>> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709
> 

