Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479394;
	b=o+tE92vGmtm0LXfxQXiJOFTfhodxZi9o+zfENpK0QFCFdv3jCXdQN3/2Cb9PEm/JYwyk
	 vu95rReC2xO+d9Qqryr66kD7F/zNSw5XRqD3t9WOOaNM2GszrJ0jJt+xOorFWziH4db/B
	 wOADdh3s9TUgH3eS5RMFJUfKVbUybQ0ERXE2fPoUmAmAM60eJpuYaBNB1sPsKy03NLauw
	 X8pHoAlMaMbBDN703q8zfaBt3Z3GRMoTlEtAyxjR3naV3XngBS4Lg/0nzZrgPVN2L3BL3
	 NjyXLdowVaq6pFlB9/tfeHA79kRp4nQ9JgxgVIXF38j+7ShcJ6Gd7BWKDCc24Ac9imw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479394;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zi88tGNl1aarLOYZFfohOQZJd95vC27FNyRgmPmzsec=;
	b=omRiDLkbnTyGee3Sml98hSgYFtC197Mt4ZEUiE/9YkTkDVN4gL7B2EWYz1F+52oPa0Bw
	 KIPqhYtAwfK09kpVBwhL6XEd+QNypC8Tz9WntnNeZdiCajO9Kc2rKd7uEieSoIL/utsZN
	 U4dsxOq8jh5juofiye28bXirsdS+TxJKr2gd4Qb2ZXCMkAobYMd7sxoEvhXe5WueFmc89
	 Yjrkd4Fy3GTrfl44JNV+vY9ARw35YCMU2qK0qn4f6qwZW5IDlBGzA7hDc6OzdSdhm5I9x
	 LqdXXgkVaApRu0/iSZfMBdtU2Q3G6dc/o17iVTUHbWX0LVMTeN00NubftPDh1TUKJPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=CBirQcxa;
	arc=none smtp.remote-ip=95.215.58.247
Received: from out-247.mta1.migadu.com (out-247.mta1.migadu.com [95.215.58.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196B2606A690
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196B2606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=CBirQcxa
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j88uhdoUYN34DUlFbSRqxhrjVpANGd1xkrBJK3J5ZoI=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798479391; v=1; x=1799084191;
 b=CBirQcxag4LxVXsjyEd6nakarKFgTY/rfekPPTwcP1/2v9akhGBGqeONBTZJlpocbHWq2baK
 R59toA8o274LpJwy7HeQ01PicTlep8THcM6sJx+fmC9VCkdaMxnhM5Un0TPG9Mp01rT5Z7OLq2A
 yDhlD044Lht52xy/zTapeov2dYjbi+Tn8xjVHB0Tbpkzdw6AjOoHWf+x5eg+UlbXfjUb+SzKxUv
 4pmekqUc3LzYLnD8sJnFJJILCOQrc5hkgmbF5tnUp7yB2xQ7k/iJAYgl9nALEBUYbDm9MufVsE+
 kVudZu5WSHm2rkvb9EEzpXig/H4IrDEDjAQjMu6Z6Ew1g==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f142cd7ef700d3d7;
	Mon, 28 Dec 2026 17:36:30 +0000
X-Mizu-Trace-ID: f142cd7ef700d3d7
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Drew Noel <drewmnoel@gmail.com>
Cc: linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org
Subject: Re: [REGRESSION] mt7925e: ~100ms latency stalls with firmware 20261126113102
Date: Mon, 28 Dec 2026 10:36:23 -0700
Message-ID: <20261228173623.9144-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228035800.92610-1-lucid_duck@justthetip.ca>
References: <20261228035800.92610-1-lucid_duck@justthetip.ca>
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

Hi Drew,

If you haven't tried the patch yet, please don't put the whole 20261224
firmware package back for it. You noticed it changes the Bluetooth
firmware too, and two people have lost Bluetooth with the new one [1].

Stay on the older package and add just the two new Wi-Fi files:

  sudo mkdir -p /lib/firmware/updates/mediatek/mt7925
  cd /lib/firmware/updates/mediatek/mt7925
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
  cd ~

Then reboot. Linux looks in that folder first, and your Bluetooth
firmware stays as it is. To go back, run this and reboot:

  sudo rm -r /lib/firmware/updates/mediatek/mt7925

If you've already lost Bluetooth, go back to the older package and shut
the laptop right down before turning it on again. That got theirs back.

Devin

[1] https://lore.kernel.org/linux-firmware/CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com/
