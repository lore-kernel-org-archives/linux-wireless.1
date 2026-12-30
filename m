Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627636;
	b=G0NOV8A2jyPk29yBaQe8ZinIw30/McwihwajirkFh0C0ve+/xDWIqu4wBved7Ibo8JJg
	 /tR0pvWkiKwdDAHNI/HbVBHEJaGyCB3zSjdjBlffvmgBexk0V0dFyFqTAkEpu+XQ/0BdM
	 E/8S3hQANGBGM6lgCfCo/wbOBQNGMt08vNvoaS39roXMe+h0lDB/F7NQwVZyIEQ0jWLbo
	 XDce/Bi3ucmIY3j0SkxD3FSgojpwMOZZUC/WuXr3AQqj8w7mhlWL2+4pLANWKL8YxnI+l
	 st5PY0VdSFEgSGY2BuW59sMDquf75+EXHRkh10JDIUDGU/ZTaFKL3x08PzzW9KKv0cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627636;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z+NzioAQ+T2kSzNZLyglBTVekh5ZOpa6D3AHOKxmq0I=;
	b=U/mpFIrTDSdnfRiU0LwQWVq15qYv2vlh1P3bqA4yHzL4h82cSgCOtHdb3HBUYuZpRarB
	 LbsXX9vyMMZ+LUyq/yJgAHgPdYcecGVFIHFzjR9q/eTLrjyxFlQYX1aDdtE5IuTkKvr2o
	 yoFiuKWyLyM+Ff6D1uvpQjGylfLRJNVa7cr3tRGn9r+FZMI3bSYFqaendVhc11/eBEKt3
	 PxszPLPqCzTnJztj27EK19xHyPoZLgLgwTVoDa7TL5YWL/8YTrpl+l8aazeVW2T8/bhws
	 U9WbQEV+c4H4j/rohU0poM14jZ/GevG++uOhm9PltAC1MB8fL/+1gSLbH3u6Ra+1IEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ByT5vFXf;
	arc=none smtp.remote-ip=91.218.175.232
Received: from out-232.mta0.migadu.com (out-232.mta0.migadu.com [91.218.175.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C150606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C150606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ByT5vFXf
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n5l1BpQkpL0ZX3kIz8xSAvS/+jQ0rf8/DXQoILeTw4w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798627633; v=1; x=1799232433;
 b=ByT5vFXf+zERYKKAqyPtZeHMEK+vbbfi61x6K8rpJBE62ZnKA8d+0Cf4Wl+aSk0RFCuvrLI8
 wqTJhTrWZL7fdQKnqXBC2j5UEAD7prdl1NDQ0GK85xR8Le/NUo1q1zrAX1QNaNMwipnzuOz2VgG
 w5ucFsZBkE2zCH/zZdoCJyz8=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1a14cce96a9f6d8a;
	Wed, 30 Dec 2026 10:47:13 +0000
X-Mizu-Trace-ID: 1a14cce96a9f6d8a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:47:08 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: =?ISO-8859-1?Q?Eren_=D6zen?= <erenozen@protonmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_1/5=5D_wifi=3A_rtw88=3A_don=27t_?=
 =?US-ASCII?Q?lose_the_hw=5Fscan_error_while_an_AP_is_active?=
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-1-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-1-d74a1b17213c@protonmail.com>
Message-ID: <43E6C2F8-CFDA-4714-B27D-03311F37826D@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Eren,

Thanks for the fix. Two comments below.

On December 29, 2026 4:09:05 PM GMT+03:00, Eren Özen
<erenozen@protonmail.com> wrote:

[ ... ]

> If the scan setup fails while an AP is active, rtw_hw_scan_offload()
> returns the result of the beacon download instead of the error. mac80211
> then waits for a scan that never started. All TX queues stay stopped, so

Maybe mention that the beacon download has to succeed for this to happen.
If it fails too, rtw_ops_hw_scan() already sees an error and aborts the
scan.

[ ... ]

>               ret = rtw_hw_scan_prehandle(rtwdev, rtwvif, &chan_list);
>               if (ret)
> -                     goto out;
> +                     return ret;

With an AP running, a setup error now reaches ieee80211_scan_completed()
through the abort path.

        rtw_ops_hw_scan()
            rtw_hw_scan_abort()
                rtw_hw_scan_complete()
                    ieee80211_scan_completed()

That queues scan_work, but we also return the error to mac80211. In
__ieee80211_start_scan() mac80211 then clears local->scanning and drops
the request, so normally there is nothing left for scan_work to do.

I think we should still undo the scan setup and wake the queues here,
but leave out ieee80211_scan_completed() when returning an error from
.hw_scan(). The same goes for the existing error path without an AP.

Best regards,
Luka Gejak
