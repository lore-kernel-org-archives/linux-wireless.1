Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.190.126.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392382;
	b=ytKuvLpeAbjqFWQmSi2rS/YzU+LrzEQJNf4vKiU7jtNC5bV+3Vn3nqApBuUTQc0WoRvp
	 VRuNeijbUy/lu9Jk6AyWN8yIQ5YkPYF1HDuutC2H3cIcTS/nFx08dHd6kQMp/egVqO+c7
	 b9hlxIsqrhWn+g9/5Um3WoNaYm+lLrcZwCb/WqQvjWk9jNqzYZ9t7tYhe/3rEO/8FuRKV
	 AVGgS9BCohWdHqxLMbPADjXrZyxjEHwV1VqcfOX0ejotiaCTuhC2yjuHx7qoJ7GpuqMY/
	 y/cPZuiIiBCMqPxR1TbO84VFIK0QvOuNi9xEowG7/PMXAAopBDKRtsXyerUTRoTFuHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392382;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:
	 References:Content-Language:From:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Report:
	 X-Spam-Checker-Version;
	bh=B15j0ISb9WOYLdLiKoC4oipx3I0uf8sI5isupAQ2OPk=;
	b=32Ei2euE7pqkTnJetD0Ioy2TxQI07i7lvbTee3cOSeTFtlZN1CDUd6r9zUnEjU2+Uvnu
	 sYk4HchVfxYELZN1nFGhxYyY5uqZCdru6drziLJF7x/TfqpmxN0O1ab4kNPjedW+vGpfz
	 yY0eq+sY0HFPmVUJyFOavU/rn3CBKUlBoNeb2x3msK5Mf/va4d2T1fp4MVH7BNJk2PHqL
	 ooEYQncgo0nXNRhCCR+T6u0F3LEpEoNSR0+URu0+iAk7BjOR7ibi4q4ykzPPoGgPsHyq6
	 eatkddf0SIDoJ0/idml2XqGec6j4uVAW3XxdfTWONBTZQtBs+C/f9HwZ5gB55+YaUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=systemli.org;
	spf=pass smtp.mailfrom=systemli.org;
	dkim=pass header.d=systemli.org header.i=@systemli.org header.a=rsa-sha256 header.s=default header.b=Sv9FrJKW;
	arc=none smtp.remote-ip=93.190.126.36
Received: from mail.systemli.org (mail1.systemli.org [93.190.126.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4824606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4824606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=systemli.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=systemli.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=systemli.org header.i=@systemli.org header.a=rsa-sha256 header.s=default header.b=Sv9FrJKW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=systemli.org;
	s=default; t=1798392368;
	bh=B15j0ISb9WOYLdLiKoC4oipx3I0uf8sI5isupAQ2OPk=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To:From;
	b=Sv9FrJKWgsOcC3XWn0EGhpYC9RP73tJh7HFFyDznHUOJJSuJS32WQWQHPVN/OvU4D
	 52MyxPzFJA1al9vjF5L4Htds8wmPtt9QvCwA6w1WV0DUJI5bLbhxtJ9enmsgHCKPAC
	 tqQ+Y/CK+6En3wY3hCNTZXDp/bA4XeijEobnBC5Dryq+mf5dFX638ibksSvnDlzuvy
	 yA4MTh4zmAR40ygGMZ7DucsKoBGwOI2pvBXZHelkQMHvyd7GoO1bQaJIUKeQGUryHT
	 bKGeCnJULribXC53qlBr6WTJFH0yIK0WQUlih1h62mH5ztUopE/OZGu3JNqLo6qSxP
	 J9eylATP8RUjA==
Message-ID: <6cd61f82-bee5-49af-891b-1677fbd24feb@systemli.org>
Date: Sun, 27 Dec 2026 18:26:06 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] wifi: ath9k: restore background spectral scan after reset
To: linux-wireless@vger.kernel.org
References: <20260915194327.30397-1-vincent@systemli.org>
 <179508869077.131763.40673485118239980.b4-review@b4>
Content-Language: en-US
From: nick <vincent@systemli.org>
Cc: =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
In-Reply-To: <179508869077.131763.40673485118239980.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Report: 
	*  0.0 ALL_TRUSTED Passed through trusted hosts only via SMTP
	*  0.0 DKIM_VALID_EF Message has a valid DKIM or DK signature from
	*      envelope-from domain
	*  0.0 DKIM_VALID_AU Message has a valid DKIM or DK signature from author's
	*       domain
	*  0.0 DKIM_VALID Message has at least one valid DKIM or DK signature
	*  0.0 DKIM_SIGNED Message has a DKIM or DK signature, not necessarily
	*      valid
	* -1.9 BAYES_00 BODY: Bayes spam probability is 0 to 1%
	*      [score: 0.0001]

On 11/19/26 12:44 PM, Toke Høiland-Jørgensen wrote:

>> A reset leaves spectral_mode set to SPECTRAL_BACKGROUND, but resets the
>> spectral registers and receive filter. The driver therefore still reports
>> a background scan even though the hardware no longer produces FFT samples.
>>
>> Re-trigger background spectral scanning after reset recovery so the
>> software and hardware state match again. Do not re-trigger spectral
>> scanning in disabled, manual, channel-scan, radar, or off-channel modes.
> Looking at this again, it's not obvious to me that the right thing to do here is
> to re-trigger the scan. Shouldn't the reset just set the state back to disabled
> instead?
>
> -Toke
Sorry for the very late reply. I have reworked the patch and sent it 
today as patch 3/3 of "wifi: ath9k: three fixes around chip resets", 
from my new address:
https://lore.kernel.org/r/20261227163001.18194-4-nick.hainke@posteo.de

I added more information to the changelog. Disabling would also work. 
However, I kept the re-trigger because userspace is not told about a 
reset, so a proram might run forever not receiving anything. A change of 
channel also resets
the chip, so it would switch the scan off as well. If you still prefer 
disabling, I will change it.

The version in this thread has a bug. Please drop this one and use the 
patch from the link.

Best,
Nick
