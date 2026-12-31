Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680841;
	b=Ty+Sh0gG1yitXPrSWd6CQhae3djqgxzcGeDNiGESC08wDJE1FerPfGQ+/lw/K1Wr0ywK
	 zR4TcF+cynpuKhtx+OqS8X7jGBHPX6XxPbvPtNLBANGl+oJbJoWC1Tm+e381DkJopl7iq
	 6WyOxIL6WACEDwkGGfTWBXgCc8Oob5bDBtfI25Awb7Vl4/u8vXogSAEBqHRzcgQ8qTzHo
	 GrbpAoiT0hhee/dIb+BHHkFYsc9n72OnRiR9+9SfBi7L+T3EKK+Ju4TUgIxiASWKHqwJz
	 h8HHIYvnyEWqH3jIzdJClA0U1OYqUCIL17JYt66wUNofb1ze32mO7jvzkt4R2E+2oEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680841;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B4dQJfTl5O1xZmMEdeGzhCqEzMWv6zbTRbNqi60+Ons=;
	b=gFYkO+peH7O1549ZG3aFBLPFhdRQS10h4DA6wb70FXbKgVU9t5gPt0K+4CVYasm8PIY9
	 GH5udS0caqrY461urNQtwzRZXkjcFE3YavwOFgYcxcFpbjB21Tl1Ptt/eKDzHzZ+kbIe2
	 n30VMbAgXxcXqxdWoIakYjzgWGq7KflAdK23OQ8KjfplVPTEpgcXAZbp6drw1I2mIsosd
	 UBUWoKTJifm1AIaRHMcRxWhOacd0Q8MMQcGEN0OKmTqOHAzHrjkuC/5+oBFCUoqUWB5Nv
	 DasHTyqGIJiA255M9tJriptWC+X2SyJwCZO5m2YRhqSQcqus4G5g/FubeMETVB0sIkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YQFBrxO3;
	arc=none smtp.remote-ip=91.218.175.115
Received: from out-115.mta0.migadu.com (out-115.mta0.migadu.com [91.218.175.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AEF606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AEF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YQFBrxO3
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Hmspf1h8WgwhifLw/DyExJ47D3FVRpH8Zc0yd4topUE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798680837; v=1; x=1799285637;
 b=YQFBrxO3ZghCDKYNchZDjl1MYkDR5K5PfZ2tKePbZImpcvvCZKrBwMSd5dsM9WkE9wEh4+VA
 3qxCUpCM657WN3f4bxySvUjtTV7NqA8IgMM34jF2dbnPDoCaFMcYgnEG/rVY5PWufhCdnvkEd/x
 19nom1byHC2IUe8Inu9Oni84=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3f3af12b9bfca0d0;
	Thu, 31 Dec 2026 01:33:57 +0000
X-Mizu-Trace-ID: 3f3af12b9bfca0d0
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 02:33:52 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>,
 Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: =?US-ASCII?Q?RE=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_88?=
 =?US-ASCII?Q?22ce=3A_disable_PCIe_completion_timeout?=
In-Reply-To: <1433eed1441741b9a3840af0783ff988@realtek.com>
References: <B1681D09-C553-4E77-B410-0E7C29DACBE0@linux.dev> <20261230133000.7908-1-abdelmalek.amirhassen@gmail.com> <1433eed1441741b9a3840af0783ff988@realtek.com>
Message-ID: <881D4C96-9534-4C76-A7C9-1672B11E5EBD@linux.dev>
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

On December 31, 2026 2:23:03 AM GMT+01:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:
>Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com> wrote:
>> Hi Luka,
>> 
>> Thanks for the review.
>> 
>> > Which PCI ID does your Lenovo have?
>> 
>> 10ec:c822, subsystem 17aa:c123.
>> 
>> > Do we know if this affects RTL8822CE in general or only certain
>> > platforms?
>> 
>> I can't say for sure. I only have this one laptop, and I haven't tested
>> 0xc82f. The trigger here is on the host side: RX gets stuck when the CPU
>> enters its deepest idle state (C3_ACPI, 1048 us exit latency), and it
>> didn't happen in 10 rounds with the slow idle states blocked. So I
>expect
>> it to depend on the platform, but not to be limited to this laptop.
>> 
>> I would still prefer to keep it for both IDs. Other Realtek PCIe drivers
>> already set this bit regardless of the host: rtlwifi does it for all its
>> PCIe chips, and rtw89 for all except one RTL8922D variant. Commit
>> 9ebacb1e7e75 also did it for every RTL8821CE, although the timeouts were
>> only seen on "certain platforms".
>
>I looked up vendor driver. It seems like vendor driver does it
>unconditionally:
>
>			Result = pci_read_config_byte(pdev, 0x98, &tmp);
>			tmp |= BIT4;
>			Result = pci_write_config_byte(pdev, 0x98, tmp);
>
>> 
>> If you or Ping-Ke prefer, I can limit it to 0xc822 or use a DMI quirk.
>
>To be conservative, either way is okay to me. Or just keep as current
>patch was. 
>

I think we can keep it as is.

Best regards,
Luka Gejak
