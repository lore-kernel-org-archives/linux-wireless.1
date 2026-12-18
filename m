Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610809;
	b=u+vli/bveDw3j2xe4IUn6njR5M5w2llxx52PLebcEzGCya+xuJURhChRcuLzvoYZfj9h
	 cD/sqf+hy8StAf0QkRoBaRIa8Q1+sHfQgfCJMq/thd2N28iJzHCqk/C/hSoYMvUhQaMfS
	 cB97DI9isafujIwe1mM/E4yvWOKRgbR7hO72AdCHQ8W4TEqhGdg3tf4uGcirIbCepdIiP
	 c3DCSFuEZOp/kYu3w8kUqXP73yPFxwtpNZbimxKxGSRsiQCOYFvV94Gqwk7Gpj1h/M6Ct
	 DrN9E7dA6I07wPf3uziPQxELHEY+F4rpsyQUe7IqdsY1T2es7kFtSmpoBHi53O1Jdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YZLRsiA0v0qTUCTsBCSfvZXE0XaF2KZjr5WuFd7Us90=;
	b=rjxebSTOHf42kwru4H/epoTYIcgwjDO1wjqMy3cEWkho51t3C/l7CEMXAzFizueulEFq
	 Rm8T5iKpuT9XEqTIGZagwU2Ot49Gl+ew6XWiE5O6v0bPvGKaty8nIlQb2QtP8o7F/9AVF
	 rFZNcAMpPrcDVjN+/HVf/L0YpRkCnluHnGmcNQK/mGJw4vzRdw6EonK+/KVIyErYsMt0a
	 iqXA5wyLdcYC8md+BvZFvGp9GLwgDz+vdC03xLlbkaw28nZmCReyiMvOK84iK+XmrrmmX
	 8A4lgcId/wsig34g727NOHk92laCq5S93UKOVULX6vhBe1NSe5mhsTJQO/+s9+f1qpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXgS3wsw;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9DF606A33E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9DF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXgS3wsw
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a192844so320463766b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610807; x=1798215607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZLRsiA0v0qTUCTsBCSfvZXE0XaF2KZjr5WuFd7Us90=;
        b=eXgS3wswTNqoxef+lnoZnYwlsEu273Pdu+ScEwY6AVK0nvqdOvudYkMm2c3/3/kJxY
         rEIUDGmPOBROkdOKp9GnSF/do+H89SC+KIUC3Z0K2aDvBGlXk4whsB4l6f/Ek5OZ5Yn7
         ulvWMg9oHWkzJQhh+O0HImP5MViagZCU35yyE1cmCvT7qRruZbPrL9iYcyc7xbrFMlPY
         31DsCovx0ZZGu0a09o5+r7nfCnOx5QCAGg+74b30Qmj5Bc7Vocn2dVgInU0LQukbOOAi
         hBAVE7uo3jk1R7NcBYiVGellpy6r/6m8vrI0Xor4NygZtRYSGLOKrXxy2gg7q7NG0185
         kLSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610807; x=1798215607;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZLRsiA0v0qTUCTsBCSfvZXE0XaF2KZjr5WuFd7Us90=;
        b=mlOMAMBZeOYQ5DcfrPUexcLR6/Mz+6ybu2jeFc4jploLWo+znvTKAvnIdkG8Bganpa
         ZYLYQXpdtmCtq9VtHZmFXPPAxU1ZOKN2Ub5/SFI0zCPFPr6N64lb2EOQWLw5EiKMHusG
         4GvHIRHxGmSv2IffOAjUaTgByqajRVqUk5GUaMVsDAdktGeHNBExUX19jIpPQkAqeNHw
         0XwdBhW0mN/Yo+P0ImsoBbCgSLZT8TcBFEuXAXLh3bwthOT3eUZt1QOZ/SaPdf0dkEaA
         e7mG6p2X1Ngc8sa5zTldwl+7PDmnKsqibRTmoaYw9mTC28PF9ARHkrc2uniayIRUu+P0
         R7Yg==
X-Forwarded-Encrypted: i=1; AL+hErEXqcDb6dZhmuoIK3E4o0p5+V9PFrOXAwjMMek35Dkqi9DuDj/1fihcXsvBVZcgtFAxPTcRbDigGcr/+cNJBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5CNYU3aTqNl/BeJkf4OstXThJeE1eLn7oZb7sBIAO+cyMz4sM
	qKlsHXVMSgRUhaIMYUamZBL81/pTc1XnXq97vSJcXwkRbHm2k9UUc+VN
X-Gm-Gg: AZFdTZcLwtAlJYqfHkpJ1UlDz35yjRkdCUioB2hiKTDYWeXSpt0NK/PmDyclxtQnCb+
	YJtwTXr4papUsxm8acUZRK5OrwjVNI7Jqutb9/UegJk83A5xYEjV3b4WQW301rork8t0tmOblhg
	rjb+2J8SjM9N8YZYIeozc6RNeNx7qdpw7EJHU1GEaIa3qhwAY5ryuF0Y9mAjKROlpxPdEiyEcAP
	RGwugyKh3l3ripRZeNAnN0v9QXWajSMM1hyiAJFOIjuMpKGFBOPzZ+jH8wnj2OSa5g72X+kqkgN
	BBsvNOTzlAXykK783fkp5w7ih6O9yYg+EQ0U3MVrTbM+KtFLPHfj68JxaO+scIHO3tUsIqMegys
	nI38h2eTOfcGeasUXaLhB0LZbcK3uHTIo53rnCBRWgLkPoL6xDYmx7D7wXIVfHr3jkSZEf7e7UN
	obD6HqkjAOnM+iJ2fL1Fe+8cJ0q+unzSBqutM48TecxqUsmZwLdCcehRExt+kMRrQhBQ9p6F60r
	cTrLbmGxi9IqeduYCqt7gO6Hg6KIBnhuA7glTTTJwZMoxAo7D1+UOiawmNFJAyPgsNho5aIFbRX
	SK/EbvGI5G42AiHt73hHCH5ch3NfgkLrByXXjt0NSAQt3kk2KSR+wLHfEe/i1PGyBmtPB5SILmi
	IqShcEhCa2O5SbazWHWDESalRS8NLlMhGPGmqMbYaJtLei9FYMUXLmp3xQAyUCGxfroQ5Tyzdex
	1e+7fF8AzUdhh8ZKpQuPVhVlY=
X-Received: by 2002:a17:907:b40e:b0:c56:4e60:6165 with SMTP id a640c23a62f3a-c56bf43f352mr231544566b.1.1797610806739;
        Fri, 18 Dec 2026 08:20:06 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm273497166b.54.2026.12.18.08.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:20:06 -0800 (PST)
Message-ID: <e47da7e0-6e1a-4cce-9114-233ea5eda20b@gmail.com>
Date: Fri, 18 Dec 2026 17:20:05 +0100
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
Subject: Re: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
To: Ping-Ke Shih <pkshih@realtek.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
 <5e72f496-1dbe-42af-b9d7-b8b47f52fc58@leemhuis.info>
 <06dc9634-b170-4355-a1ac-dd1ddf711fec@gmail.com>
 <93d611aa170a47039f873152b5833f42@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <93d611aa170a47039f873152b5833f42@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 18 Dec 2026 00:45:26 +0000, Ping-Ke Shih wrote:
> In 2e57a53c00d8, I only thought power-save case (and a little MCC case) as
> a quick workaround, but I missed the case of scanning while connected.
> I think this case can affect all WiFi 6 chips, so we propose a way as
> below to be a workaround. Please test if this can help.

Hi Ping-Ke,

Yes, your core.h patch fixes the scan-time RX drops on my RTL8852AE
(Lenovo Yoga Slim 7 Carbon 14ACN6, vanilla v7.4-rc7, taint=0,
fw 0.13.36.2, 5 GHz ch 52, 80 MHz, WPA3). All tests ran on battery
with default Wi-Fi power-save enabled.

Because the separate P2P-device ADDR_CAM issue [1] also causes drops
during scans on this laptop, I tested your patch alone (no other kernel
changes) both after deleting P2P-device live ("iw wdev <id> del") and
after s2idle resume where wlp2s0 is not shadowed:

- Scan gateway pings (2 scans x 50 pings @ 0.1s): 18/100 unpatched vs
  99/100 with your patch (and 98-100/100 across reassoc, link bounce,
  BT coex, and SER L1 recovery).
- Active traffic during scans: ARP (1/10 -> 10/10), DNS (0/3 -> 3/3),
  and 25 MB HTTPS downloads no longer time out.
- Neighbor scans still see both 2.4 GHz and 5 GHz networks normally.

In short, this workaround resolves the scan-time drops cleanly on
RTL8852AE. I am also happy to test the firmware fix once it is ready.

Tested-by: Fredrik Söderström <tirithen@gmail.com>

[1] https://lore.kernel.org/linux-wireless/38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com/

AI disclosure: An AI assistant (Antigravity/Gemini) helped analyze logs
and draft this reply. I ran all builds and hardware tests myself.

/ Fredrik
