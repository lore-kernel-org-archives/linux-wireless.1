Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368517;
	b=mDphWGDCRpKlSDLraTmLb0/y+h4QjNaTIF8K0IMG++2+lkZ9r2QZWVvCeL7WYoMim/by
	 zcAczWtCz7UuB1gdVxg00Mg2gikKNSkq2frj0OhN2HEMVB3xmCR9JDxOOfMsIPwt3FPeR
	 gAQlams+jVXJds0/z35DoxPj2HMq92qo9EkeLVPRCAv5FuHzL/VjQtzFYv7uMXFZx+Ye7
	 mpuCh+KIKSbf9MASrGPSpfldQhvJCdCJebmpAeqFcXd4Vk3AcdH4m5oC2iDtCQTxQFKsA
	 ePQgpshckyVNqlOcFg4OrriD4EmuwW6qoAgsiG36CatjoLQL1rmTFji3o7xLtUUEzUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=TLcs4CW5vhlnq+wikKLHn1pphbNEdvnI7EPfjczC2c0=;
	b=oyFGbmmmCKbR8FWtKWwpvOzcIfJPi9bJcvmuRCIvkykVKoUulFfH+YpmJ3oNStD6OQqb
	 +7/y4jxQQFbrhuMAHs0n1x7HrvSZsMCdo0KaNnryCm3uBHHLXQB//LCfVl6WfAY4dFCqn
	 3v6oRRb24vWTAXkyUDXTTQDuDIBrzkOAaG7vw5Zord94W1f3dIIJLVOQaokXE/UzvCux7
	 ng/2vqdKdY5CTxB0zn4E2xzJZFWGe+2nU1XFE53boZUtoSlOsmVkNZeLELCx/hl8Y9v0a
	 SHFIlH+pJWTFADZK1aIuOHLDdRjFy8Xf37f9jpR94iYvDoteZJ8glA3NZKHhljuk1aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojMBpDJ+;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ECF606A681
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2ECF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojMBpDJ+
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1000268f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368514; x=1797973314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TLcs4CW5vhlnq+wikKLHn1pphbNEdvnI7EPfjczC2c0=;
        b=ojMBpDJ+lPWG3EoeMJmG8SEd3psaFhHWiHN/Di6mCXHe0g32iWlFOAw3OYadLMpTg8
         Hq45AQp1o3mIyDoVvJi+keRQEf1BqUJqcie3EgS0lvJBdj9SWzGTXt43kksj98hinZum
         H5FGHqI0WsNXb6UfU6htYNescer/QP9SVZdebopMorJMqBqPFlnHuH/sj7IBqdxuS961
         6xC03GmOfXlEozV3BrRCbos12KTMVkc7YDDdvEdevM4X0aMxqH4aQJXXbRCPp68uQxoh
         RNFZryqWZfvsHQMIqTKiItH+trU0jZZbxKiSNY2FMab0XhGdIm5ZAse0u4yudDwsE3cW
         qImQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368514; x=1797973314;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLcs4CW5vhlnq+wikKLHn1pphbNEdvnI7EPfjczC2c0=;
        b=Nipykwz5ua9zpg8/2OdY7iQZ9rD4NUqXYRIakFvzpT8MG7prgk1IyIYkv5dnxz0zPj
         TZwTY0nzl9b1TtLEqGohdR9imTBctf3Lwg4uCp1mbGmeA/xfVPVdQ5915aC5Ho5CFmeE
         Pj1vVn7v319xy9r143772DBZ5cKOZ/5rcLy1C4SaB4DiU4Dk/bU4WwQDbuVU/hNcf8YC
         M4DxGN0u7ruo31D8PyNxXYvM0vpGQXcdBof11gp5O1w8inMab4qgy1qjBNNbAoM55Iel
         TVnSEW+GL05+cGydPwb2l9WB20LPjBaEzBbxkYcuPQ7QDPI7sU08a8yPasqTnYltdsAH
         tF9w==
X-Gm-Message-State: AB4q+uFyfXPg+s7YB/7z1SSEidXe6Th0hPZi2byAep6f7WZAPlKiB/3R
	obWFDVpvBs3OiGmQhxuIylhzGzC+w18DWxjtQBq8yOBjGS/29qIXoZzdTT5lRw==
X-Gm-Gg: AZFdTZe38mXtUSLplHhy1Js7BVO59KSq2iQ4QSkQvhKy69HJgiKv/7qKtWAyLWAoyp/
	rcAyhDeF1kwKFr2N1JKLrzV+o0lzeib2/GmdI3gTckKC0Nhh2dFq6Z2ThYXmuyhtGi8hKHjCXsO
	jNtxUb5weuls1reLtX3xZO8QwZcTxRNESWkOPak/NndBxcMN820C57bYUNS3Vc7wDGffUadgfmM
	X5+bldVXpxdApNU5uqZDD5RDCiLJ6FDo/LxF81ANPzm3pqN029joSMdX9m0wEa9jtcGPilzHIlR
	9ktNPmhTpYIip7ngFbsWQUsd29kij3Rojvp+xlBUG31502DdkCwvyrLm4zezxRMP83bhMRLsE/h
	7lsQi70/ph1HJ7s01UV1opcDl81v8wm8HlvPSMvxc/nPuwyIQZ1qYsMMYfpYXhmr39OuiQ4P1tV
	tlG5w4vz6ufOSK6KaG+nkKhajzyuEKWzVZS+djJAZPAfIZr9s6CMPZmiQGx7bRr7NRsG4LVoW99
	nsx+ks507h/w6jtxMIhNe0xoMqYi9Y9B64UFzHsvt7/8sih1CCDIk/b77a/n0Dw5SFYluXW8t8a
	WLmOa/HoEBUFpeRDr+caejAOGlivYDi8LSNLmih4aGILogLnz7hKq04qU+I=
X-Received: by 2002:a05:6000:18a7:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4ea807b3489mr103553f8f.54.1797368513979;
        Tue, 15 Dec 2026 13:01:53 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm765278f8f.42.2026.12.15.13.01.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:01:53 -0800 (PST)
Message-ID: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Date: Tue, 15 Dec 2026 23:01:52 +0200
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
Content-Language: en-US
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: [PATCH rtw-next v2 0/5] wifi: rtw88: Support Wowlan with
 RTL8821A/RTL8812A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

So these are mainly to support RTL8821AE and RTL8812AE with the same
features as rtlwifi:

https://lore.kernel.org/linux-wireless/4c0eae7568334475b3b9a57e50f5c912@realtek.com/

I would like the USB devices to support Wowlan as well, but they run
into a problem (not caused by these patches): the laptop freezes after
resuming from suspend to RAM. The screen is still black when that
happens, so I have no idea what is wrong. After a few seconds the
laptop's fan turns on and stays on. Maybe the kernel gets into an
infinite loop? I tried no_console_suspend but no useful kernel messages
appeared.

The freeze happens ~100% of the time with RTL8822CU, and close to never
with RTL8811AU.

Adding "msleep(500)" at the top of rtw_wow_resume() or enabling
RTW_DBG_FW avoids the freeze with RTL8822CU at least some of the time.

v2:
 - Minor improvements in patches 2 and 3.

Bitterblue Smith (5):
  wifi: rtw88: Enable Wowlan only for PCIe devices
  wifi: rtw88: wow: Add firmware status check for 8051 chips
  wifi: rtw88: wow: Support pattern matching with 8051 chips
  wifi: rtw88: 8821a: Add Wowlan stub and related settings
  wifi: rtw88: 8812a: Add Wowlan stub and related settings

 drivers/net/wireless/realtek/rtw88/main.c     |   6 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |   8 +
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |  15 ++
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |  15 ++
 drivers/net/wireless/realtek/rtw88/wow.c      | 172 +++++++++++++++++-
 5 files changed, 211 insertions(+), 5 deletions(-)

-- 
2.56.1

