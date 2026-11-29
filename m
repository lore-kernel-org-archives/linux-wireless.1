Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953757;
	b=U2HCL52TQ5/JN1SqBYfsh1n2b/ySqvxdyyNXw3mjawOUlBchhsgZ6kHjsPOqHdO51toG
	 cKUR82v/fU38wtZAf1t8nTLHcLxndvX4al5+xhEqS6o4v+mGLsK68keWgXtCSp916FOPo
	 FTUHHVLiefezVuXqquSDk5X7eYm34rkE5pF0JY1Zbp5nQCycBV8VVw8bz+La6qTTB89cY
	 G+Y6x9F3vxkHlBh0m2hzs/UoY+Pym6vPLZe8cdEIIFYErd8o66NK/q3VyNDcNmcZCjJ8N
	 GajFTJuvr3dcJ1pZFe/MFUM36l9RLPysoOBGkn4Di+8XbsPGlNiGIPPdI6a2qIztk6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tG3gAJCYloreohYEbae2Pdha44MO/mwN+Xb0TB7tNEE=;
	b=ymymjGZ0Us6dNqxkBkMC+T/2sQQAxEesVADSzjh/MCEzUYySjWwIls/sO6H3ZMiLw8v+
	 x/nOdO6CG9otiBQKNFO0XvAiZqA6g+us6hUhYdzgKg5+a6n1lOCB8KztLO9cvY+Knhe0J
	 WBIXqt5O/MuBUcBUxXM/YXa2gA3FmUiq35gHZdn/Frhgh+JycBDtjC/a/EhIluwbHN7pB
	 Op5OTOs2nikQCxZUpar/+jQ+rh0qqIucGx0+CmKDa+DFh1zYm8ZGy9oMsV21wnNLlZ8U/
	 gnIXyYX1CA/PymNgezPkWjk6VrSqpWflLypVSvYqbHO9ZNPO4d+1d+zv83PXpF0cP7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getfabric.com;
	spf=pass smtp.mailfrom=getfabric.com;
	dkim=pass header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=OxxujDnu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0D2606A333
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0D2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getfabric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getfabric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=getfabric.com header.i=@getfabric.com header.a=rsa-sha256 header.s=google header.b=OxxujDnu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b467581b98so89413985e9.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 04:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=getfabric.com; s=google; t=1795953754; x=1796558554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tG3gAJCYloreohYEbae2Pdha44MO/mwN+Xb0TB7tNEE=;
        b=OxxujDnudUiP+Si/72Qa4eruw+zmfKOwTBU+mr7c6WdDrnW5xHQLp7vhFnvrJ76eVM
         WqwhbpAcZDPvMBfamIvxaY1QPADPJ6Vt3JykSMFLatYxhnbkOjJ2kfmmjCp1bf4HAxbV
         s70OMN/R3Fq5+uq3MBQg06KxmuC8j/JVXlyK0V6hwbZhrbK4+qBLGxxPb8zVvjGWscMx
         JZgSdMlP0d0JmrTLclxAIt3V9oR1RyjWVpG2DQO3LUX5PDRcmDh+39je3taCqu83iad/
         /gxaErD07D/qOLpolUd36VMEqmKH05SqDaUy++Qr6MmHdvPZAJfuAj2mXcWH02rnTUZ/
         cLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953754; x=1796558554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG3gAJCYloreohYEbae2Pdha44MO/mwN+Xb0TB7tNEE=;
        b=gGnvmsBLvEQ/vjSbJLYyhy4cZbfwbsRVz8JtiT1fKjANq2DBPLLCUEzf+ACdm35TXQ
         3+yuyvK6iuEeXVOkWE5kBoEdUQEWexQTZmDKK94VKKT0r9+HknbYoyHWWhsRgUDtA2O6
         N25M0DLDX9ZIdxOucTzIp7MvAkdAXCjYvKjkjyPRAro7gOyMFMJgSn+OV0OpZ14DjLVK
         t38Y+9WmDn3vQXBNvvDBm0Yhdb5TKzrdOhhlA3fTlQKIcSYbloVy2oBh9zb6qfUAokBC
         ZtGRmq2aC6HHK6HjQw91csqIVtpja6c8epevHddWdqXt6gqB+vEIkLBy09g+J+3zopkt
         1Xgg==
X-Gm-Message-State: APuU4Z8PRTPJR4pJp3CwqwqVWWHu+51RlGQu0GhLisqgDBfcAlFTHlDT
	14L03re0/t4OFZ4FEaMCtZfuUReV2IR5Ggd1Lq6uWSsICSZlHFgV8hX6ZojJbnRk6DlqN4fZlnB
	bwqISBXk=
X-Gm-Gg: AZFdTZfZWQT0Ev+hY23xssvb9E8KwAXWj42mYHI5t6LqM1CU3Le2JK/bA7ZVcLLmVMq
	UmsVePWfavTv94xiBTYxCPiSox31pKkY8+0tojTw5SvjNGyVQwWtFD7r4KcEokbpFw1EP59c24r
	MmpNROl2LUa2fzFAQ5+qWIidFnIl+5rmmD9cAw7+lZ1b4lgOcv5SHRgLNsl+e0iULo1V/B+RRYr
	Fu57lfG+JIpV38lyiufYY/FTg68VZDq2qnyHUqWN2kFjWPYiAOJ4BntPvgYIzLn2ztIPW3/+9zQ
	TA4qBgIa+aVPf1ud6o6UxtEsVsc/WLAmgpH4ob2xwk3WaMrF0LT/5KWB+bKiKj6BMrDKN+LGzTW
	UkdLj6xJf2mjGzkfynvf/HV6ausY7yC6mTVNjpaM+a6UWZlODpX/7whpRj4e2ysLEYNNwtO3zXS
	2Kf9gf/FYGIiUOSXkwGBdlvmwvvjexrqv/YU2KyBbuCn//97nbUj+wi3bOKn9+gmdKtalKyGATx
	tF4ynEfmtTZwd9oSJ25eNdk0k1/7GmRNgASfIW6l5pLaRc/VaR+BBGsC8EyFf6zC8F2TnUZeXXW
	6QDcNxBveJ1NablflVw0XNJM/7LzSYZRJpF+FdQQmzTzVEn3F1nVm+cTGCAlldqUBUT13Jac2W1
	tsrBPM+Jx3mSdfoZpnEYak45BjicHiVQR1TEU3o6CVLmQwtt04ze1jQ==
X-Received: by 2002:a05:600c:198b:b0:4bb:c483:ecac with SMTP id 5b1f17b1804b1-4bbc483eeb0mr3455535e9.3.1795953754246;
        Sun, 29 Nov 2026 04:02:34 -0800 (PST)
Received: from LeavOa-P3591.cs-robotics.com (bzq-79-177-131-204.red.bezeqint.net. [79.177.131.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm947769255e9.3.2026.11.29.04.02.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:02:33 -0800 (PST)
From: Leav Oz-Ari <leav.oz-ari@getfabric.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Leav Oz-Ari <leav.oz-ari@getfabric.com>
Subject: [PATCH wireless-next 0/2] wifi: wlcore: fix junk station signal on wl18xx after association
Date: Sun, 29 Nov 2026 14:02:29 +0200
Message-ID: <20261129120231.255314-1-leav.oz-ari@getfabric.com>
X-Mailer: git-send-email 2.53.0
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

On wl18xx, the station signal after association comes from a FW beacon
RSSI average that restarts at about +125 dBm (0 dBm before the first
beacon) and takes 20-30 beacons to converge. wpa_supplicant's bgscan
picks its scan interval from one signal_poll right after connecting,
and the FW CQM only reports crossings, so a bad first reading sets the
wrong interval for the whole connection. For example, with
bgscan="simple:5:-60:500" on a -70 dBm link, a first reading of 0 dBm
gives a 500 s interval instead of 5 s.

Patch 2 ignores the FW average for 30 beacon intervals after
association, so mac80211 falls back to the last RX signal. Patch 1 is
a prerequisite: some frames carry no RSSI level and are reported as
-128 dBm, which the fallback would expose.

Tested on WL1807MOD, FW 8.9.1.0.2 (two units, two APs, 100 and 300 TU),
polling the signal every ~120 ms after association. "Junk" means more
than 5 dB off the settled value:

  stock:         junk in 35 of 35 reconnects
  both patches:  junk in  0 of 20 (10 at 100 TU, 10 at 300 TU)

Testing was on 5.15 with the patches backported; on wireless-next they
are build-tested only. Raw data and scripts are available on request.
We are rolling this out to a few hundred devices with the same module
and firmware, and I'll report back if anything turns up.

Patch 1 sets RX_FLAG_NO_SIGNAL_VAL without checking the frame type,
while its kerneldoc says the flag is valid only for data frames. In
testing, only QoS data frames arrived without an RSSI level, so in
practice it is only set on data frames. I can add an explicit data
frame check if you prefer.

I used an AI assistant (Claude) extensively: to read the driver and
mac80211 code, write the test scripts, and draft the patches and
messages. I have reviewed every line and can answer for it.

Leav Oz-Ari (2):
  wifi: wlcore: don't report -128 dBm for frames without RSSI
  wifi: wlcore: don't report the FW RSSI average right after association

 drivers/net/wireless/ti/wlcore/main.c     | 14 ++++++++++++++
 drivers/net/wireless/ti/wlcore/rx.c       |  4 ++++
 drivers/net/wireless/ti/wlcore/wlcore_i.h |  3 +++
 3 files changed, 21 insertions(+)

-- 
2.53.0

