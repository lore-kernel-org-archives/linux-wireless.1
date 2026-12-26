Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265091;
	b=2QowMifimA0I58SaSsLu0QYpZX7LnTJHTXLMPBjfY35paxlk4DxusYdlKyBk8P8t2bn6
	 4yQ13w+s0xTAvjH/94XabB0RqbxnFYm8Pz+bxagIZtqLIVVJPr5W/qRM3HR9J2HaYBD10
	 l1+FHLef6Qu1cUdFvz8fKSRnqJSWnZHAQtKML69XfLExHiIeDTCP8nY/oI3Sgv3Q2AcbW
	 nRDJqYnJSddJt3eLczTu4ixIpQYnPIcudD/ba5o6gOoFNSUc8ETnZgTGgiFhA0j90SmKF
	 rKaTcSN9u2CFyLOBekCJ65MGwdzvCi6GpspvIpRXDgybrHi1JQP6+X87fRmGVJc0wXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wuX1mXMKfB/qhjlbO0REgcsY/pATlUAuuhTzgywZd5U=;
	b=mxGhtyh4sl9SefAhjW03m8gnG3ai/c8NbB+XkB+5i0E1KctkOZoictl8UQp1jDOxwDmZ
	 GM2rvuz4R5q6MQj/oO2Bj7Vj0BLFiGs9w7pNptLrtjyKmJVbP63lGZtdJVCCjR/8sHn9Y
	 OSMIyhnorsdWHB20m2XGAgctqovtR0wAItsecjNXgOj2qAisWSVZvuyTlxc8stpA7eIip
	 We1fcJrmXJvP0vQ/4xI3dLMe0MKeY2GBnThPBrQlDmcmYAuGO4psM/Nu+qF0XzLb9zt1H
	 U45JcML+Mbapie9lja6quredD4M9rnjH01BPilT0O0wXP5K/2ANxsaBhmMaxSkY4CMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7Mb6xTY;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACAB606A338
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 06:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACAB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7Mb6xTY
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1758634a91.3
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 22:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265090; x=1798869890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wuX1mXMKfB/qhjlbO0REgcsY/pATlUAuuhTzgywZd5U=;
        b=E7Mb6xTYLdOfXE3TrjVokVTr9tsjfITL5rD5wfw9VjSLelTY90N+/nCNfTtD3cgrSa
         qaGSyRS2gnoGTwoCrb2koMDDGNDNaJBca7CyiguekGqaRYUkGBcdGKsIV33blyhxAS8y
         RvNKy8JZDyaHqsOtHazcUnfHSIxnOLii45xmWDPsMDlpXHFAoMWcYicbZwZp0EjNmEJ8
         JGzHV8Qi3MOGDwWspWIiqxOUj1Rinwpor7NexOOoatDZKBxFAHbOiDXs+2XVn1u8kAbh
         xKMd0FPVv2i+woRVFzbuTfQrBuQwCszAjB62QvIc1+tQHtWVvfSseXuT2zpqPCKHeQVO
         bU3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265090; x=1798869890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuX1mXMKfB/qhjlbO0REgcsY/pATlUAuuhTzgywZd5U=;
        b=NTtA+dDTFJ05tQDSBr/jykMZcNTKbyXgtzqXRebuKZWKHaI00YydnuBVQAjJrFkIv1
         G6vOc+2iiR8wIRq6z6h+fgKv+HUtAmXp6XN57rgBqZDgYVU0Bs7/mxsoEU+50bHzNAfx
         5EVjdLkxD55m+sHtvm52Tz1RieCed7XpVlUzBbpKjKRjSa/LtazlZIsR930iDqLDtJEs
         Bz/C0aacmKU0S+ZJD94DKylio+E4F4bQ5wd4mHcjGbzDA59qMzmCdGzITiP64rOYQO8c
         HtOq03lmDAHaTEDOQ9gJnysLsXf3xKdcwGuNangPPYBTkVGpl9Mnyl/Kngdlg0p0R8ex
         mmlA==
X-Gm-Message-State: AB4q+uH7Tq7tKY+Xh6lEQIVw26cwYIYrlfQrEqgIjpoeSHRmC4sM6ejK
	KErsNdkL+Ee5AIh62U4iXCUcBGAPxnUwedxXPmcoOylE4qTD0rkDXXEW
X-Gm-Gg: AZFdTZdxgXZV9ewvicibybD38VhERrokuz77q8he1FLV7VW6Z+OVrE1Ll/lBN9XCy2R
	tLiT0Pi+pmmX/fWQ9pMHwUUikG8C1XuavzIViIXVUF4g2gIAcl32nqhWo4qpKgbf4QDE6ntD42r
	xlwQ+R1/Cag0Gkfv4P81wa+8Uzaw5ACHN63tpf9g6gZfGetJ+b/XwGXedO/OdkhP+o7wQgozwng
	Xu9jPlnWf9N/UlHlPZTElE3UiNH2iwRzdfG2ZeMU3Sszz97caWQ5d8a7ARY8kMpIzLr1xq99MaV
	u+YFfHf76Nvgz1E8kLztJHnPQv3EmUAUZKQGyOwxJ7wXWBVFPwRx7l3Wug6R6fBdz0cpnzEYtoE
	SGBd2wAM88SLfnNBapBrbGLOBWc+yXziCfzFuvZ6qZWLArVGhIYDXY9F1MHloH3UnXwusvfaDag
	admIJ54a6JLF6O9zpPQ74xVsAggduHV++XQNtPSOsqjyoA1+ib6VoUiJb+54RaEtImgs/PTbLMd
	X2atU5i6qwCW8HRqHV6zFpu42bCNO9D4mFV6wpilK7dhuBSTRllJgyLZpHxpOkuSQ3EZ2alCZI4
	bEaAfichL10JQlcXtbO+Eld493I/UjxMBw==
X-Received: by 2002:a17:90b:4b89:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3bbbb4bb564mr11209098a91.26.1798265089820;
        Fri, 25 Dec 2026 22:04:49 -0800 (PST)
Received: from [127.0.0.1] ([2a09:bac5:3989:e6::17:325])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm8488759a91.15.2026.12.25.22.04.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 22:04:49 -0800 (PST)
Message-ID: <4f6060cf-9b99-495e-af4b-5f3b1bb29d0e@gmail.com>
Date: Sat, 26 Dec 2026 14:04:46 +0800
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
Subject: Re: mt7921e: failure to reset causes network drop
To: Devin Wittmayer <lucid_duck@justthetip.ca>,
 moosager <moosager90@gmail.com>
Cc: linux-wireless@vger.kernel.org, Felix Fietkau <nbd@nbd.name>
References: <anG46qbvCqCHGF-f@fedora.fritz.box>
 <20260910055018.29328-1-lucid_duck@justthetip.ca>
 <aqVwl7fe5zHVYXT9@fedora.fritz.box>
 <20260914212726.15728-1-lucid_duck@justthetip.ca>
Content-Language: en-US
From: Alex <yyc78573@gmail.com>
In-Reply-To: <20260914212726.15728-1-lucid_duck@justthetip.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

I am seeing a similar |driver own failed|error with an MT7902 device, 
but in my case it occurs during the initial PCIe driver probe.

My hardware and software configuration:

  *

    Wi-Fi chipset: MediaTek MT7902

  *

    PCI ID: |14c3:7902|

  *

    Subsystem ID: |1a3b:6040|(AzureWave)

  *

    Driver: |mt7921e|

  *

    Kernel: |7.3.11-300.fc45.x86_64|

  *

    Distribution: Fedora 45

The relevant kernel messages are:

|mt7921e 0000:05:00.0: enabling device (0000 -> 0002) mt7921e 
0000:05:00.0: driver own failed mt7921e 0000:05:00.0: probe with driver 
mt7921e failed with error -5|

I checked the Linux 7.3 source code. The failure is reported by 
|__mt792xe_mcu_drv_pmctrl()|, which writes |PCIE_LPCR_HOST_CLR_OWN|to 
|MT_CONN_ON_LPCTL|and polls for |PCIE_LPCR_HOST_OWN_SYNC|to clear.

In the PCIe probe path, this happens before |devm_request_irq()|is 
called. Therefore, IRQ handler registration occurs after the failure.

I have also tried removing the PCI device and rescanning the PCI bus. 
The device is rediscovered, but the driver probe fails in the same way.

I tested with SELinux in permissive mode as well, with no change.

Regarding PCIe power management, |lspci|reports that the endpoint 
supports ASPM L0s/L1, while its upstream Root Port reports ASPM as 
unsupported. I have not yet verified the runtime value of 
|dev->aspm_supported|.

There is also a Bluetooth-related symptom. No Bluetooth HCI device 
appears, and |/sys/class/bluetooth|does not exist. The kernel logs 
contain USB descriptor read timeouts (|-110|) and an address-setting 
timeout (|-62|). However, I have not confirmed that the affected USB 
port belongs to the MT7902 Bluetooth interface.

Most importantly, I have not yet captured the value read back from 
|MT_CONN_ON_LPCTL|during the failed probe. I therefore cannot confirm 
whether this failure also involves the |0xffffffff|readback reported in 
this thread.

Has anyone investigated this ownership handshake failure on MT7902, 
particularly during the initial PCIe probe? I would also appreciate 
pointers on how to capture the register value during the failed handshake.

Regards

