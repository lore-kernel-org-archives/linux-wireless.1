Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222668;
	b=rkO8tRLSbPt8zmc69Bvm+JGEz99tnVJfEP5+VmNA4ljXJAVwsVR6m+1/7TUDFHNuah5n
	 s1cGis1f8tN+CQN5pYiu2c+/8NVg8lbBZJ/IWIHxKeOkF9m7EF43zB+HVClxv2cFyIp1S
	 YhFuSFIrJueNUk3JnTn/z9HJPkhcZs/WU+IjxB38AsDfT6tlPrFhSNMdDVk9tR2zx4NtH
	 C8ybgxtcbwTjKBDhpqCsxK/pNFMaD6vHnNXDr/Rw4Xlbyd3onTv9YSYzQHxlEyQ9MtjJz
	 /LZxcaeHlMvE94pIR1aGiz0j5yy7G/6N/AhRtuKk7qMRq9BI1vTd4+SzKwDZp/qQiag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222668;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GVI09alE6xMRJENojc3bckdyQ1jS1/IXkgH3stwa0kA=;
	b=1MneW1CqLNQ3FikQ62kxbgMlMEe7WxyoAnz5XnzZkHQnIsZkTvylTUiDaOMZg8ZZP5uE
	 N135EwB5D6uGneytW1mCrUDh8DWuNAFbjRISbdnhbWyAgIa6eHeqLcegBcX2NuiPNn0B8
	 asCDLft0beI7WtNKjLFctwCnlJvay0j2YX6vE46MoNXNujKGwwEP3HX456KaDZlNsUspe
	 WQpO5LtZuznfIVG0AFIv5GGoG03UWhzWgJtJ9Y+L6RvVuo2oNN0pv6w7elMHMoE0ClvUz
	 F5W0fyHXPc3xAl3j73MbCod35ChNFyd0mcfBGoMZ1hz3rIx1c8NydwFjZha1Ts6h2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vQPIZuwF;
	arc=none smtp.remote-ip=95.215.58.95
Received: from mta1.migadu.com (out-95.mta1.migadu.com [95.215.58.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F25E606A323
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 14:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F25E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vQPIZuwF
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kWUldD8RV4LyMUpmpkte3wA/wrpfSGXXgzZO3gbQ/dM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796222665; v=1; x=1796827465;
 b=vQPIZuwFWlPRNNzkIPfF5IAAyxcorfxHHZ/RoByqRGHy6d/hG4qkKgoB0p/N5CoODecUrkHn
 ahngKJn7BJWOCoVjXiZE5O3mNa/5Gj33PdZHhX7/Qm/oTmirQ5SvZUDSr25xxW4b3dUkFthR5xJ
 pNBN7lx98HTusEncCvR3gQnw=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f62d163682d9834b;
	Wed, 02 Dec 2026 14:44:25 +0000
X-Mizu-Trace-ID: f62d163682d9834b
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: martin@rfdeck.de
Cc: pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	linux-wireless@vger.kernel.org
Subject: Re: wifi: rtw88: usb: no TX on 5 GHz after setting up a monitor interface again on the same frequency
Date: Wed,  2 Dec 2026 15:44:20 +0100
Message-ID: <179622265572.165282.15430457657292015392.rtw88-monitor-reopen@linux.dev>
In-Reply-To: <20261201205613.Horde.pRuXRuI7Dvp2KV59MQlefRO@mail.your-server.de>
References: <20261201205032.Horde.Z7ChCCtVnG0Kme7KFHo6v7B@mail.your-server.de> <20261201205613.Horde.pRuXRuI7Dvp2KV59MQlefRO@mail.your-server.de>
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

Hi Martin,

Thanks for the register dumps. I have one change to try.

On December 1, 2026 8:56:13 PM GMT+01:00, Martin <martin@rfdeck.de> wrote:

[ ... ]
>   0x0cb0, 0x0eb0, 0x18b4  33173317 / 54775477  (RFE pinmux A/B/C)
>   0x1ab4                  77177717 / 54775477  (RFE pinmux D)
[ ... ]

The silent pinmux values match the RTL8814A baseband init table. When
rtw88 powers back up, mac80211 still has the old channel definition.
Reopening on the same channel leaves IEEE80211_CONF_CHANGE_CHANNEL
clear, so rtw88 skips rtw_set_channel().

Could you try adding this at the end of the local->emulate_chanctx block
in ieee80211_hw_conf_init()?

	changed |= IEEE80211_CONF_CHANGE_CHANNEL;

This restored the channel update in mac80211_hwsim. With stock rtw88,
could you check TX on both adapters and beacon RX on the RTL8814AU
after the second setup at 5180 MHz and 80 MHz width, before retuning?
If either still fails, could you include the 5200 MHz detour in the
trace?

Best regards,
Luka Gejak
