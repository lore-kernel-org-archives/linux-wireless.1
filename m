Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515816;
	b=fymm4Nd6E1S3IxkRS3G9pNPZKZSKQEJkWi7YqLRt6IvCPaJHEKObr4qWsiOz2cmxBcb0
	 fC4raCCWUXxixKkD2AumzUphqvFfNqWGXOn979RcY7lZ2+czII3D/o0NJzab3UAxUfLVq
	 WUkJr6dUkdEoTU2wPIFWnVNhD9L8j3FFWiZzwrbrqtqpljMwNVFdDlhQUK23AX4RtbW7y
	 11Vh5lt/G5Pt68vv1ZLWrr24eNs3rzM/fRmMGDVO4Xvz+9Ti8BGkAPfN4CF7RPBjQKmVd
	 ONDDFgy4BxDTkdFwB+y+fedCY3Xj72KZDqbLJiCBMdSjE2X9tdWnWOtHxIhQStyH+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515816;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lJ8cT0HReNIG0oPDY1ZQLq/2LtoXnLtDQS+ISXKL5W4=;
	b=j9fvX5qJCX7R1Cvxxzb5ZHow+wfEuMpBXFBo0Q+kUec35KcT0tXQPhyuv6kdjaL+l7J+
	 kzROX/Nodzt3RvZFtVGNtfAg7m+5EP+y0htH2pNJR1b9mEMToRoOUtiDFENMXmbdfL1zQ
	 BNHv50kADxI2c1OMVDt7K+UOAToolFuJ9aav8cIfsa9wVF8hEScQwkRZ+qstTZLByCq6x
	 97/SIpU0jrA/eowGMU+tduQUkNERAMzb25byaeiAxgQcF5dsZ4iu88jb5oyIzQO4ARPXz
	 l76zXF0XK6Wk/+ssDjIWJHAaCTEJQYcYjY45V1jvuxbnZVsDT8oXm9FBKd56k6CrIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wVSWSJlP;
	arc=none smtp.remote-ip=91.218.175.70
Received: from mta0.migadu.com (out-70.mta0.migadu.com [91.218.175.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD27606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 13:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wVSWSJlP
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SSfz6A0rXRRoHjtZDoj0GuwLARu3C6aut692hsY8SiI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797515813; v=1; x=1798120613;
 b=wVSWSJlPHTgwwIB+c3f++opOa7UM+HYjOQOZsazFBPva5JaNu8HAlfi9IzjshdRb3s6tiff4
 2EcWVSdMoTADh3+EfZdibxNrh+C0lYlN1HOUdDMwXHe8eFAkrf1uYFgzgpnwfZ68yhyqi82Qx9f
 mZcfRDRBF0/5GxAax2baUO1Y=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6b1602ffe204079;
	Thu, 17 Dec 2026 13:56:52 +0000
X-Mizu-Trace-ID: f6b1602ffe204079
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without firmware beacon filter
Date: Thu, 17 Dec 2026 14:56:48 +0100
Message-ID: <20261217135648.27546-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com>
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com>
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

Hi Mayank,

Thanks for looking into this. One comment below.

On December 16, 2026 1:44:38 PM GMT+00:00, Mayank Raut
<msingh2127@gmail.com> wrote:

[ ... ]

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

As far as I can see, this also changes LPS on RTL8822BE and RTL8821CE.
With a DTIM period above 1, it asks the radio to wake for extra beacons
even on links where mac80211 already gets beacons often enough.

Have you seen the same beacon loss on either of those devices? It would
help to know how the patch affects the gaps between beacons during LPS
and idle power on a link that was already stable.

Best regards,
Luka Gejak
