Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934567;
	b=YXNm3OFT44HzJToJmcka5MoMEbY+TULbhxfLh7a0tCxAb/NNkC2jJIoG0fxwAKAIbZYx
	 FnWGqQcqODeYmud0E/OC2G8R5NHhqGtFBskZZNQfSVCKwKbnER8JSdpPIeo8SsHALMg0q
	 ZoDzuiLigUG5lL7WN4JImx7lzjlsDkEv2iDAIn6d5dYPC2GfC0kIIySj22dU/vcitpzMa
	 LMlBKoXJ9nj1qMpgLkfzd7zE2hC+/nQGbc1EXLUwF5VlZleNcmcknGa8FbbOAHkhX8gH4
	 sg1lwV7fOKNBb45vzke82mjSIzIJD/1rcI76W97czV1ymDCSmlobxSAkCB4Jaeem2PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934567;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Nhq5zTA/Dfq0apOPuzEq3/a5uxQuMOhSAEVGalwURk=;
	b=4FSMF6bMPRNx3ITJLfuNAXIJbQcxa0eWGhA3CPdj3uD8sFlJVj7l0buKMXiycmX2PnPp
	 nO7kfDFZHnbw/eyvkIH9MyTTOzhp6oJpAThOJd/as65B2HGLcp2gbAuE1wZcIu6w5404J
	 D5ben6fJe2IAlVlNh009mNOp5b+GSnp2k9JdceY1uM2RxU+n3mDDNgXkWfMNp7cZ8c0al
	 IFcvPlpB8NtSM9fesR+HMTq7OHfSfwcboMs5mQ2iawVof5B9A9uzaJ0HIpFUqdH5NeAq2
	 vCiS5aoKa9KZqTTjzuXq/18RktNtfgLPF0urT2MPl6MWHgmGV9jBnMxvNjiPx/tdFbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GF124FEg;
	arc=none smtp.remote-ip=91.218.175.253
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9013D606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 20:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9013D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GF124FEg
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eqAJG3KVMsa1dm/21F8HcZAaZ0ZPBspKzJeGssS7PlM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796934564; v=1; x=1797539364;
 b=GF124FEgpSFR2c59fQvL1P+Y6f8SC3isjiXi+/hAlzwcCQPYjUgaTNW5PHCsJXXsLEMGPW9M
 xxw6MlOP7cyUZQ1HjoX6/90vP80eliLNyTYA0MfGOP0gXCLfUS18M0Dz9nTcGgeynPHBhZtNtT3
 sGG1mODkvRoptH2NKMqVBsN4=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6b25343eefb5c113;
	Thu, 10 Dec 2026 20:29:24 +0000
X-Mizu-Trace-ID: 6b25343eefb5c113
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Robert Beckett <bob.beckett@collabora.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Po-Hao Huang <phhuang@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	matthew.leach@collabora.com,
	kernel@collabora.com,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next v2 3/3] wifi: rtw88: add a module parameter to leave crypto to mac80211
Date: Thu, 10 Dec 2026 21:29:21 +0100
Message-ID: <179693455027.1116255.12779735394398324859.rtw88-pn-guard-v2-3-reply@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-bob-rtw-next-pn-guard-v2-3-8bf529dfa26f@collabora.com>
References: <20261208-bob-rtw-next-pn-guard-v2-0-8bf529dfa26f@collabora.com> <20261208-bob-rtw-next-pn-guard-v2-3-8bf529dfa26f@collabora.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Bob,

Two comments below.

On December 8, 2026 7:12:10 PM GMT+00:00, Robert Beckett
<bob.beckett@collabora.com> wrote:

[ ... ]

> +	/* mac80211 then does all encryption and decryption in software */
> +	if (rtw_sw_crypto)
> +		return -EOPNOTSUPP;

As far as I can see, this leaves the firmware without the keys it
needs for magic packet and payload pattern wake on an encrypted link.
rtw_wow_fw_security_type() only sees keys uploaded to hardware, and
the driver still arms both triggers. How would the firmware check the
encrypted payload once rtw_wow_start() stops the HCI?

[ ... ]

> +module_param_named(sw_crypto, rtw_sw_crypto, bool, 0444);

I see why you want a software crypto fallback for the MIC failures.
I agree with Ping-Ke about dropping the module parameter. It would
force software crypto on every rtw88 device on the system. A setting
per device would let users enable the workaround where they need it.
https://lore.kernel.org/r/3cc5135f8fb74dc19eb8ae648830516f@realtek.com/

Best regards,
Luka Gejak
