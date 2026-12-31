Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709558;
	b=M1G5v2lq2uL3cHq4rOAp/bhFwNLV3gvu+7kwoYlPpXzhoyXCxoX7phSDKgDFvTnB4+/q
	 Z7ASEppR8A7r6558ZrDHs19ht68USq/LV5CYPS6YU1Oi+R2fpW13xLsP4IUN+jCsTyeOF
	 ZWvUqym9Rz+xeD1DVAD4FGw4WzuHROVvfTGTsurI4VU2n6gFItG0NgmKmToq+7eokhMgL
	 XE3/SwxKLl9tFdk39nc2gcQFXJvSL0p3XgmHOnn6qgl08VyQ4jb2INXSHT1wcTQjjDA8S
	 TBM3vu+tjBivy+cCwlR2/3GKgVOXUhHeCJ7t/V7+ydIUvlbRVydq0c9q2DeWLqLHUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=;
	b=lGW4DspJ/WbO3+pfFqRK4ySVxIvRYKaNE6nDXEIG3IN9en/rS7w7GprDbJYK/MDpsKWI
	 z9fLLDFryuQUFlJQCL4kfmu4dqsln+9CSOgE0MO+w2qGC1Z0HDQIMgE3nkokGMlEW8CsX
	 gL6YGTySx0T1pIV1+zvDXIN3bifV/rz4QM45w8z400QHjFCtD/jQvWPfGBpTf1i/ncokj
	 2QjvxSdV1P8WHCV8Onr0TArhGfQ45h4O+9lhpDU2OxWW4zvhmOWRBky2OjH+gCBbWVCX9
	 0zMr1hDUQt0zyu4sTTe8/QXd788HTqFa98JfrdgK1zRFqXC3csCI011raYd5NZIy5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wk1HnCn;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DE3606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DE3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wk1HnCn
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so7088470a12.3
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709556; x=1799314356; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=;
        b=0wk1HnCnEZJb0IQ1X5RhKQI1EvsJOD4GcV4KBWLe+iex1q9ZCwXKYfx32T1JQ52zEG
         JmfxUtsxQmAyCa7aaZN/EuBtGULUSGPoqhxzIgrqRryU7fwVEr31haGP1CUZ3bCCqbzP
         tp469es/+IjegubgJk19QLnS4qf0rmgEaGCKSIlUAz49Ap90rSKekfhm2+Nc4PIMbmop
         xkW32GX7ca6Rv6bPXo3FJRGLqYrjDuEHhkIwYmePtsd+GylkbMlnvoJhIcPrRXG9RTGw
         McOomafBRfVnu9dFUOzNHRUe4weWFZKVvRxgitaEUlJMQ4yiL16NNW25CJVsBhj6pCM/
         OyUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709556; x=1799314356;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=;
        b=2Zq1ltfW2m96HJOjfR7TQ2YPD1KGqfxmVZAzujz8ktgWORUaXTbDWbOJuKyKZTzTOw
         x6dGSriuM0oDhPIU5PfqyxJDl3munpQCSSkqHLxuBFs1v2EZIOzbktEHA1tsRUq5VYxb
         Co6+ZQ3Tk7hG/M3kPC0WHn/wZDFWS3rASnR2rpM3Y6o35UwJ/BOWlWaRq/DCc2NJz9/t
         6WWTd4I6vwIm2zTxvun+IilWi+JWB+3ElWbyDvPjyx4KRB1XmWFQpvNhGlzk+ZGvoZPR
         PY6QGXZ6fkD4l3wPYFkVGF/+9jDrs24hhytNRGdMLZMPJdN4C2BQcX7ui1CM0ezRZzGw
         nBdg==
X-Forwarded-Encrypted: i=1; AL+hErGUP1wX9GVucZz/8f/qarN1jvtEL8EhUmTkJrf9kgZLrR2ZeE2tvAtA0jJGyxGbea/g9BDvgu7JK7AzJKhjvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ8bAWgXZv9ZFa+O4eKXRU/ivYVLp1ArmrfXIM7p7EImkz3IBQ
	/ktkdbCayi1UX19xLhIdBB4Cs9w1xdAPErgPdQjAmtk/IW57+KOke8/s
X-Gm-Gg: AZFdTZfUM8d+DoJSNa2TvFcQW+qpdEGIbxs9yepNlCUf7BYJ56riNtE42F4IO3S+iVY
	qdSoizuRTqvW0/Vm/vEzMuISWNHYNCfG26jauNWEoSs271lGKAXnfEO3rO1nnwCzqgYv2v6RYKK
	zJudSJmWeT6gMDDn1S/+zTVoMoHxsITB4r0MyD3QXRgigbzkOpuGMJPhzfVs8+jgeJnAFVjpPdt
	QVG8jBOWfqCFY87buxIXTvHXgOTO8xy5z2WngF8YNMo3/jHThdPI0K21en08nOuGopMxP39BcFf
	FLuhf4tPr6L7Ie6BmCVIVbh19SlIGvzqhCKEPRBpyNGGYx4ogNMCBIC4T1PSmnZnO51dCkGJL3E
	1YabK4iPvUlDUdMy6bxJkM8W7qQq5YNgpkPqwpBQA/ziBhq9UG0GWvwQ0jfIbNDNIAz6jk4cu/B
	eIsToA0uXiWVjdwugMUcjdwCiu+8H+DGda/0u03k4EGB8C1/TcqoN1Rz2CCi2VxILL+g0dCcEAt
	5hP4Xs76XhNRcbnjADy0LGMSkjilb9xPhAuYSQ75adPCX5CRDo5uFtE5vopd+4WyAX5w/+iyVB+
	gXNVHjntdPuKGdv4u3USSQx23Qhodrsv5VmskLzfdFEPNhmXeOevy9PtMMCUQEoLkKs1tvw=
X-Received: by 2002:a05:6402:c710:20b0:6d6:ff4a:4c86 with SMTP id 4fb4d7f45d1cf-6d6ff4a501cmr6452525a12.3.1798709556135;
        Thu, 31 Dec 2026 01:32:36 -0800 (PST)
Received: from desktop-e5kmkj3.localnet ([64.226.75.86])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a5f1sm9749869a12.1.2026.12.31.01.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:32:34 -0800 (PST)
From: Mikalai Kaliaha <nikolaikolyago@gmail.com>
To: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Cc: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Conn O'Griofa <connogriofa@gmail.com>, Jeff Johnson <jjohnson@kernel.org>,
 linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>,
 Tawheed Makhdoomi <_@tawheed.cc>
Subject:
 Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
Date: Thu, 31 Dec 2026 12:32:32 +0300
Message-ID: <L5ANHUJkShiidG9TQSFMoQ@gmail.com>
In-Reply-To:
 <CACB3TC+oTHLdNW8W+1Snh3Ct4Z9S87SDYW3q92uz=EratJQ3FA@mail.gmail.com>
References:
 <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <58d5c13e-3892-4042-99cc-ec7bc9f18452@ixit.cz>
 <CACB3TC+oTHLdNW8W+1Snh3Ct4Z9S87SDYW3q92uz=EratJQ3FA@mail.gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Thursday, December 10, 2026 you wrote:
> With that, the file with
> the bit has run on 01387, c10-00459 and HL.3.2.0.c8.

Hi Shunsuke,

One more result for the shared WCN3990/hw1.0/firmware-5.bin on a
Xiaomi Pad 5 (nabu, Snapdragon 860, ath10k_snoc). This is a different
WLAN.HL build from the ones in your December 10 report.

Fedora 45, kernel 7.4.0-krjy
qmi fw_version 0x320f048c fw_build_timestamp 2021-07-30 10:14
fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL.3.2.0-01164-QCAHLSWMTPLZ-1.424057.3

With the stock file (crc32 b3d4b790), iw showed MFP enabled and an
RX rate of 780 Mbit/s on 5 GHz, VHT80, two streams. The AP reported
6 Mbit/s for the station. A speed test gave about 30 Mbit/s.

I changed only bit 12 of the features IE in a copy of the stock
60-byte metadata file and loaded that override after a reboot.
The resulting file matches yours (md5 7218bcced78fedb354472ea6c6510539).
The driver now reports:

  features wowlan,mfp,mgmt-tx-by-reference,non-bmi crc32 eda01cc5

The AP now reports 780 Mbit/s and a speed test to a local server
reached 560 Mbit/s. These are observations from one tablet, without
a controlled same-server benchmark or repeated reconnect tests.
The radio firmware and board data were unchanged.

Codex assisted with the metadata change and drafting this report.
I ran the tests on the tablet.



