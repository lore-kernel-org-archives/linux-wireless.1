Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591564;
	b=R6OBlmnNhwsbMhYulxSFtX8/SOjEWixjIa9lBuup81cIG9PNTY+jOvFQiI1Y9UOkcqaq
	 SUwg4ePCkEzeVqcxi2WB9bVVwnfMCWXlzlF/HOs5n23/NDY77NvAXrHhYwdbYD5hjuAhV
	 cpfZUiuhS1z75D8EvJDAwUiPNHEB57CBX4mhfTbojgqlikX6b14WQNh9midUBF9o/xHyp
	 wQKxJOYW9uCe7EudE5y5YeNShyd0c1yjQ8YiWObLVwiar6gLTcRR2vtNUe+BDA+chyesN
	 sqceQkiQ5Bhk1vVWR46g4H4kVFz2DdRyNKzv/HMckl42Vv2AvghRGN5otnqYS7/VQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0otHF1DCy/GOf6N6n83f891z6gLO2vHGzqOhMs//AjI=;
	b=nH348jlLQ34DpD4C+girEgFZiMLDMYQt2NMBnM4aDdJSmak/r0khLyQu89a/YzAACFwa
	 kLdnb6GCORJsuIg7f2UqyV0yNy9WMobQGH+BXhrPgT7pCatfGx4KZ94Yh8qsMHmPUTtCp
	 OaWNalA8WcSl5pvVVV/Nls9oqtkO0+kgizV3sdCyfrhMxK3plU6C+vm7Oy/yxKsBZWZnV
	 YkmUT+/Gq6IoZUvFfD7jcCMUgH7AY3N7C9MjFDeBnXSOXPVH0w4DH9j/1S3zsV0msmK6k
	 d9+JBE2aDCCbU5jVHhfBwXoxdXKpP/j8DPeMMqGaoS1RsHPCe/+ICtwRT6NiI/vn7Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnKoS1Np;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51A0606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnKoS1Np
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so13941205e9.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 02:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591562; x=1798196362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0otHF1DCy/GOf6N6n83f891z6gLO2vHGzqOhMs//AjI=;
        b=gnKoS1NptdISjDRfrVVocxO0p0Wv6PX9GdVQ4exQSEdZvkrzYWHPRivkXVZ17LJiei
         xhwZMrnhp6FIrce+xuLn0QMQp2Qp2qEksDQuzg3TV083nbhjiOG2z7XA5cgZViEtlNpu
         LbXAS1N68sMq4JmOuKRscwfMBqrnN4E3FvYyXBf6c8HBz+Qx8AOfzOxetCAJmyJP9dEJ
         N+aOjuaZYsz6i4rL611Rarjurt//UPKeJ1Zv0ZxI1qnUw4mkvLvyA7l/9jbUa6zFw6WK
         b66B3odSdwFQwhBJRWJTnCPcPZW1zi4R3dD849dzmgSV97Oyfhcaw6BfYfnE9G+Xm9rq
         x0iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591562; x=1798196362;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0otHF1DCy/GOf6N6n83f891z6gLO2vHGzqOhMs//AjI=;
        b=JRkHSBI6KqYwIVvb999mzqSWF3WjDaWMe641OzKqsqIjvFP6xbPLEodcXNpJXhMLu9
         TTGZGMVtwlwVZGEddomSTcuWCUreiPiL78ThcVEHtwmJ6j6CU/3ffkk+hBXigiDduZhB
         o/pEt4P/8je8GZTo6gVT3GU5GewIUwrsTqSm4CxtFFFM6Kte+mSgoW+ZVTQVe8WfLf/r
         7f9Ovnf7NZo0ZyaZ13Z0eHMpUHHFN0o1EeXOG3Ab4IUkZcvXUVhn8djaS5tiSnGVjdhB
         T2P30OI/v9ZVwVpaVCFTUs0pKGsYOYxkZ+dZ8tSYrEiPU6Akgt1KCdGjAsUSCSn3o3LP
         gjvw==
X-Gm-Message-State: AB4q+uHnLDBS+ICYcciQSDblkNfJ6YnX/OqJQ9IqrR0BAeoDzZHq+M7M
	9zGt97snD8Ahq7+Ic/V2IBpF5nyKNzPJi01OnR2liWVrcPqkOj5vVXNPkOdlPw==
X-Gm-Gg: AZFdTZeU3yznBzZwAuxN2nhooSxYDA2wmRV11ZDMzllojOE+dR51KuoboxYfDsy4oJ3
	3vy6GTTEh+GT45WSW9uNnFi1hpciGs0xfOqkPs3LqefwSf6m87gEUfhIV5EDLen/X/n8i/7mILj
	p1kRHtKP8gykR+ub00UWUCpbsTobLeYaG2NktErV9fdiZ6sMRNgr/r/zd44LjpDXPuWJ0XV/uWi
	YOkzqP/HCjhhTvqpe2XihLkb90y6XPWcnyIJEdU0CnhuC2MoZC+ICbuv7iMcC3e2bUhi5SZRI+Q
	PS1qxyranKTopn4HkNdLQ8OB2leO8xZD8VeFeLjdK0E++bPmRcsv0/4eBxmbjLa6UPdWJPuHw6c
	gM6NIbMjKwTY65IYgjmyi0B+HE4/OlFPAetGrkBhigXrOS9v4sg790h1HTEkXr1+6zI7rh2H2ey
	OX7XaGKeFB//fbRm6mxbQMehC0hWJVzC3hO44UzxZKq3ervDLabNNLdvSKnFeMqoGFBVTwGhjOC
	lVO+vy8Rm0LZycqAuUxSLpAD9Cg7OCv2s4PWbtN5kYkUAHLSJF8Y5Vuc2IFZSSYFTH9bchOCpB/
	gk87cONyueDK7bw8Z/txm/il1sIub8G92buU5tF7W/a2blwwyDhxFPQWhw==
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr79360215e9.18.1797591561843;
        Fri, 18 Dec 2026 02:59:21 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda368faffsm60494385e9.0.2026.12.18.02.59.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:59:21 -0800 (PST)
Message-ID: <f98539ed-e4da-4c21-9a2d-2b0cccf8d7ef@gmail.com>
Date: Fri, 18 Dec 2026 12:59:19 +0200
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
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without
 firmware beacon filter
To: msingh2127@gmail.com, Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2026 15:44, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> rtw88 enters LPS with rlbm 1, so the firmware wakes up for the DTIM beacons
> only. When the firmware has the beacon filter (FW_FEATURE_BCN_FILTER) it
> watches the connection itself and mac80211 is told so with
> IEEE80211_VIF_BEACON_FILTER. Without it, mac80211 monitors the connection
> with the received beacons and declares beacon loss after 7 missing beacon
> intervals. With a DTIM period of 2 or more too few beacons get through,
> mac80211 keeps probing the AP and sometimes gives up and disconnects
> (reason 3, locally generated).
> 
> RTL8822ES with a firmware without the beacon filter, AP with beacon
> interval 100 TU and DTIM period 2, idle with power save on:
> 
>                           rlbm 1        rlbm 0
>   beacons in 30 s         166 of 293    178 of 293
>   beacon loss in 30 s     9             0
>   disconnects in 20 min   19            0

Does the vendor driver have the same problem? It's not going to report
beacon loss the same way, but you can add a counter somewhere in the
receive path.

> 
> Use rlbm 0 (listen to every beacon, still sleeping in between) when the
> firmware has no beacon filter. Chips with the beacon filter keep rlbm 1.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
> The measurements are from an RTL8822ES (support for it is not upstream
> yet). Of the firmware in linux-firmware only the RTL8822C one has the
> beacon filter, so this changes RTL8822B, RTL8821C, RTL8814A and the
> 8051-based chips; the RTL8822C keeps rlbm 1.
> 
> Developed with the help of an AI coding assistant (Claude); I reviewed
> the change and tested it on a Jio JMSC200A (Amlogic S905X4) with the
> RTL8822ES.
> ---
>  drivers/net/wireless/realtek/rtw88/ps.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/realtek/rtw88/ps.c b/drivers/net/wireless/realtek/rtw88/ps.c
> index 908d2ea35726..fe2b6cc9b8ff 100644
> --- a/drivers/net/wireless/realtek/rtw88/ps.c
> +++ b/drivers/net/wireless/realtek/rtw88/ps.c
> @@ -241,7 +241,11 @@ static void rtw_enter_lps_core(struct rtw_dev *rtwdev)
>  
>  	conf->state = RTW_RF_OFF;
>  	conf->awake_interval = 1;
> -	conf->rlbm = 1;
> +	/* Without the beacon filter of the firmware mac80211 monitors the
> +	 * connection with the received beacons. Listen to every beacon then:
> +	 * waking up only for DTIM beacons lets too few of them through.
> +	 */
> +	conf->rlbm = rtw_fw_feature_check(&rtwdev->fw, FW_FEATURE_BCN_FILTER) ? 1 : 0;
>  	conf->smart_ps = 2;
>  
>  	rtw_coex_lps_notify(rtwdev, COEX_LPS_ENABLE);
> 
> ---
> base-commit: 6c17058df51333bde765894cdb421862187d8c9d
> change-id: 20261216-rtw88-lps-beacons-a12425e35fac
> 
> Best regards,
> --  
> Mayank Raut <msingh2127@gmail.com>

