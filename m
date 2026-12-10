Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914969;
	b=KbxK3mChZHdtIVwVDx2JJLCUzT4J2mTv8tNegX9XJg9+NNj2qzU3avB9JRas+HMrHlIJ
	 bKaMxZT15ymiEH63p7d3gq5tyNL07tVh5m883NNvQdxxtf4sVgrXjDzxTCK44D7l8o/eJ
	 k2e/gaRPdme6o6G1BFw/EKVkmPAIXxhRxQo1+8UpC03xNIlK++a/UpTJtd3Y+2eZ5hwc7
	 V9B+OipvJS3Qpj7vg5mdIxhjeqfKArlAE83JeJxFDfPvXD29384v05Nvj1OMCWUU/TSxw
	 WsbdyD897hG9LzrYNgWjq9yiioaKO2UD+kkmFaZCLh4x06gYy77DjUaVk7bubxOgDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914969;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZptePbeZM6mzGNQob/BanxcqgOJuaj+r6O6tY2Aczwg=;
	b=xdlg0ujBTcKjmTfauOboROiSOoDlEJrdezACOOkKJbhAXnwu81bZmdNrpGjuK2D1C3qg
	 ZPun+K3QUhtuZgIJGI056MZy31dznzYRgV5sz3KPbFnHlwbsa3TEI0hoPyr8vZpO6VbzH
	 zwYeVH1pvo9Ld9tSlyTwxZKvVQyzF+tjgBhSfF2BZUNd66anZZpqiY/MZj2FKPxSor7vz
	 hhYHKxuUOM5i2EoJX0LgXV2uiwhAjM7rAdPUavZVo3L0UEo1jTB6LvRyA/BepNh2bpYLR
	 6grmnUDgAvGkiTzsMxrJr541BewPpxN78KaAddpC+sRcLrrHTO3RaJIm/ZXVQ8PUqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m9DaqxnN;
	arc=none smtp.remote-ip=95.215.58.69
Received: from mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCFC606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m9DaqxnN
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MeXuxm8QqzhCzJWUq7f/JjWhEmmIKu5a/zyjX4momN8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796914966; v=1; x=1797519766;
 b=m9DaqxnNLKHP46abucj1ghOS5yAolsk4MjQe041uXo7tjKheOvzijmHtT78hinqa3E8nsMX1
 1ji1T8xNHeu3Iuwe1kpT8N68F83t02FnIRrkyH9R5aUml93I3qd9AM3io29RpuWVBfURKF1pD0+
 KwzZN1MTHDPzdvzc1lAbC0S8=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4a6e343bb02f8885;
	Thu, 10 Dec 2026 15:02:46 +0000
X-Mizu-Trace-ID: 4a6e343bb02f8885
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: raise the TBTT hold time while beaconing
Date: Thu, 10 Dec 2026 16:02:44 +0100
Message-ID: <179691495059.971568.5205298597462487538.rtw-tbtt-review@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207090431.3520796-1-mehmet.fide@gmail.com>
References: <20261207090431.3520796-1-mehmet.fide@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mehmet,

Thanks for running the extra tests. I have two comments below.

On December 7, 2026 10:04:31 AM GMT+01:00, Mehmet Fide
<mehmet.fide@gmail.com> wrote:

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
> index f13c68e622e7..a0b3ef0af321 100644
> --- a/drivers/net/wireless/realtek/rtw88/fw.c
> +++ b/drivers/net/wireless/realtek/rtw88/fw.c

[ ... ]

> +static u32 rtw_fw_csa_guard(u32 interval)
> +{
> +	return rtw_tbtt_hold_us(interval) + RTW_CSA_BCN_AIRTIME_US;
> +}

As far as I can see, the reserved page descriptor still sends 2.4 GHz
beacons at 1 Mb/s. A 400 byte beacon takes over 3.2 ms at that rate. If
it starts 8 ms after TBTT, it could still be on the air when the worker
runs at 10 ms with a 100 TU interval.

Could we account for the actual beacon airtime here? The worker uses
this check before downloading the reserved page. It also uses it before
calling ieee80211_csa_finish() when the stored count is 1.

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
> index e2fe5e303bae..c094d5716d8a 100644
> --- a/drivers/net/wireless/realtek/rtw88/mac80211.c
> +++ b/drivers/net/wireless/realtek/rtw88/mac80211.c

[ ... ]

> @@ -484,6 +487,7 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
>  		else
>  			rtw_write32_clr(rtwdev, REG_FWHW_TXQ_CTRL,
>  					BIT_EN_BCNQ_DL);
> +		rtw_core_set_tbtt_hold(rtwdev, conf->enable_beacon);

I think a regular TIM update can also get into the longer hold window.
rtw_ops_set_tim() queues rtw_fw_update_beacon_work(), which downloads the
reserved page without checking TBTT. The download clears
BIT_EN_BCN_FUNCTION while it writes the page.

If a beacon is still waiting for the medium 6 ms after TBTT, could that
write cost us the beacon the longer hold is meant to save? Could the TIM
worker defer its download past the hold too?

Best regards,
Luka Gejak
