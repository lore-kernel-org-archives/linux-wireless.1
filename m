Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682746;
	b=IOP/VtlV3Z8qydK3mAIEuKOcxoiaeXubIbnG/QhZrYDw51ud0pv23suXt/0Vm64WB+22
	 AWqenHufOuNm+P2yUs/QxrwYBBNljZRRp4fL4dYi27ILgOTWg7PtceYP4Et8Ll+RdB/Nn
	 MiBf6W+ffdsqvjC8G9/Hdhj4YYVd+0lvc1uMPYlBGQ7tC8BlPA0h80jDmz5cqy5nK7/dP
	 RKaN13q60jiOh72jXEu3g+DjrB2OppiRIBWpCaDAVl0/CfjTHdMNvYP55sHv5GDVLsh3T
	 lJJ0LjkxjpO0b/9IDvZG1/KWwXbMXLlEf+lAiVlvu0ojbr48Bm/maQfHKqeQsOUxgwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682746;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X2RkpfdfnBlsenyCOR8uabKhAY2k4MIhA2Bhv7VLUkI=;
	b=NqC901MJ2VaktK/43DpLQB2s74c+uoVmM07Ci/hk9O7IBWbeQPHB8CODgE9ncGOO7neC
	 WS/hkbJ424qKuyD1JLWsichWQSly9vpurAreVjZKR93iELZ2fCQ4TEv2LcMsJ0Eooz35n
	 Gvvoe9c2TbjMZELnG2B8rmjvexTAWvaGnOZu5gw0Moc4yAzkKXK3TG7rOPkh6yP8bTHCe
	 Zv6s8dyQatdGq7y5i/lezZ/HsXv17aM7ZzGejDGOBDb+gvYe+epw7PtTB0p5TArpw1SMb
	 wgWcZZhI4WkhUPpl9igt91pNVFJcDXVkYVZhuZpnlSSAcfNZt2GEcSptFbSGd1jk6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WS2vbumv;
	arc=none smtp.remote-ip=91.218.175.35
Received: from out-35.mta0.migadu.com (out-35.mta0.migadu.com [91.218.175.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0428606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 02:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0428606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WS2vbumv
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WrI67v641FcASo6tM7ceVgJa1NxICtK24yPErdlwjYg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798682743; v=1; x=1799287543;
 b=WS2vbumvlp0Yr8+ZclVOmTxjc5KDVr9Uri/EySK//Lc1G1shAqrkqioiRf0n5vvDOHheNUKz
 pjdjxjf+Dpu+EBJvDKxO5Giu72YBB3uFoXSDnysWf9yHgiyiwFPoW/MFp39aC66mSlpN6ZffmfF
 Mjm5p6dRYpIRzrkK+a8L7Sz0=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 32cf7a5556599fad;
	Thu, 31 Dec 2026 02:05:36 +0000
X-Mizu-Trace-ID: 32cf7a5556599fad
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 03:05:31 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>,
 Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: =?US-ASCII?Q?RE=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_88?=
 =?US-ASCII?Q?22ce=3A_disable_PCIe_completion_timeout?=
In-Reply-To: <c695a64a710c4455901c4c1aa765bce7@realtek.com>
References: <B1681D09-C553-4E77-B410-0E7C29DACBE0@linux.dev> <20261230133000.7908-1-abdelmalek.amirhassen@gmail.com> <1433eed1441741b9a3840af0783ff988@realtek.com> <881D4C96-9534-4C76-A7C9-1672B11E5EBD@linux.dev> <c695a64a710c4455901c4c1aa765bce7@realtek.com>
Message-ID: <DC48EB56-5382-4DED-AFC9-19D0D69AF739@linux.dev>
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

On December 31, 2026 2:59:32 AM GMT+01:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:
>
>Luka Gejak <luka.gejak@linux.dev> wrote:
>> On December 31, 2026 2:23:03 AM GMT+01:00, Ping-Ke Shih
>> <pkshih@realtek.com> wrote:
>> >Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com> wrote:
>> >> Hi Luka,
>> >>
>> >> Thanks for the review.
>> >>
>> >> > Which PCI ID does your Lenovo have?
>> >>
>> >> 10ec:c822, subsystem 17aa:c123.
>> >>
>> >> > Do we know if this affects RTL8822CE in general or only certain
>> >> > platforms?
>> >>
>> >> I can't say for sure. I only have this one laptop, and I haven't
>tested
>> >> 0xc82f. The trigger here is on the host side: RX gets stuck when the
>CPU
>> >> enters its deepest idle state (C3_ACPI, 1048 us exit latency), and it
>> >> didn't happen in 10 rounds with the slow idle states blocked. So I
>> >expect
>> >> it to depend on the platform, but not to be limited to this laptop.
>> >>
>> >> I would still prefer to keep it for both IDs. Other Realtek PCIe
>drivers
>> >> already set this bit regardless of the host: rtlwifi does it for all
>its
>> >> PCIe chips, and rtw89 for all except one RTL8922D variant. Commit
>> >> 9ebacb1e7e75 also did it for every RTL8821CE, although the timeouts
>were
>> >> only seen on "certain platforms".
>> >
>> >I looked up vendor driver. It seems like vendor driver does it
>> >unconditionally:
>> >
>> >                       Result = pci_read_config_byte(pdev, 0x98, &tmp);
>> >                       tmp |= BIT4;
>> >                       Result = pci_write_config_byte(pdev, 0x98, tmp);
>> >
>> >>
>> >> If you or Ping-Ke prefer, I can limit it to 0xc822 or use a DMI
>quirk.
>> >
>> >To be conservative, either way is okay to me. Or just keep as current
>> >patch was.
>> >
>> 
>> I think we can keep it as is.
>
>Then just change the comment.
>
>pw-bot: cr
>

In your opinion, does commit message need trimming? To me it seems rather
extensive, for this change at least.

Best regards,
Luka Gejak
