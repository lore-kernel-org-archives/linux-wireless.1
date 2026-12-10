Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917445;
	b=NQdC5dUvIrIt0EB+KZVAFO+Mp8dPelbvvM9HBpI6N0SxH31KLXahtN2uCKkBUqMDfOv8
	 fFKs2OOvD6pCb8H36ozIx8SMSUhEvuRtR50iYOfOcxjTGQuXeHfkS0xvBZh5+dMYNluzA
	 TPL7orqWPc0ihtt4PADeZdnYPMwkGJ4oyJNsNA/MIpZX20gCV8ptR1IsSw/1pJJgrGhqV
	 tioGEpEuNW2/CnOlDvlRWqmTt3Mz0kDP1hElGDZQD1X/FPSY7U9yl+4LIBQ7CuePSLjdS
	 I3wO0aDqrQYk/eUmvzDzMPmZ5pJY+mtEiNAmZbZhe4xnqKaaQKcJRIYTQl7G7rzYqWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917445;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=s6G/0/ORrBGYVdiP5skYuX+Df0PsZ/baE88p32XzxNE=;
	b=j/QrC37iQNO8BUPzh5OVsFWZ8dH+9TCY1FmvvS+PMllV/3K6rHNd5P5bCBZ/4G89BcFP
	 4r+41Q+U1Yo9rjEGb6/r3i5nwg5fC/oEZMrIrXYeyOTksF/q9rn38gp6rVUZqxfFomo2Q
	 nl1VfX2AiaWgM2Zispl4NoVO4IblWZO7Fi2ALEews+d7iGWj0f8umphcAxJWjrZtVPE4y
	 cDiaayEVzg/xLgywC0+rM9+PlgjMebHRXRfVXpfgM9sPFP2yqG6KIRObwtPPo9ZSNQa38
	 UD7FbnL7uoBlO0qPiufdNTwJZUnCse8gN4UZTUHDgkfmH1uE956aRfBU8iueg21oTtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=chA1JCPx;
	arc=none smtp.remote-ip=91.218.175.57
Received: from mta0.migadu.com (out-57.mta0.migadu.com [91.218.175.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9609E606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9609E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=chA1JCPx
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HaV0zMg0BR2aDSZCes1yU8wuJ34X1piBkmwIs3gSvl4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796917442; v=1; x=1797522242;
 b=chA1JCPxD/1ELktglhgt2chNlIeqr5S4i4bXDP3s3MynDUG1eWq9K3DWJtlhvwicz/weTrUi
 PTL81zUNxjCgNEp/LoJRaUh6EDsc33FOEEASOteiG5b9mInXIjsIy7CVzzNld3mPffN8/5MGPMw
 jp6ykXzMp6yBglH1nGPYrPzE=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dcaad658296dca1d;
	Thu, 10 Dec 2026 15:44:02 +0000
X-Mizu-Trace-ID: dcaad658296dca1d
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Ping-Ke Shih <pkshih@realtek.com>
Subject: Re: [PATCH rtw-next 4/5] wifi: rtw88: 8821a: Add Wowlan stub and related settings
Date: Thu, 10 Dec 2026 16:43:57 +0100
Message-ID: <179691743228.1004843.17404209534576369047@linux.dev>
In-Reply-To: <2c61839c-daf3-4108-91fc-9517ca737f8d@gmail.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com> <2c61839c-daf3-4108-91fc-9517ca737f8d@gmail.com>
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

Hi Bitterblue,

Thanks for adding this. One comment below.

On December 7, 2026 11:11:52 PM GMT+02:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
> index 33500bc7ed5f..a5720e83fa8c 100644
> --- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
> +++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c

[ ... ]

> +	.wow_fw_name = "rtw88/rtw8821a_wow_fw.bin",

As far as I can see, rtw_core_init() requests this firmware on USB too,
and rtw88xxa_power_on() fails if it is missing even when the normal
firmware is there. That affects RTL8821AU and RTL8811AU even with WoWLAN
disabled. Patch 5 adds the same dependency for RTL8812AU.

Could the firmware be optional for normal WiFi startup, with WoWLAN
advertised only on buses that support it and when the image is present?

[ ... ]

Best regards,
Luka Gejak
