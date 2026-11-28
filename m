Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903993;
	b=AbaHTBzPyYxQ5kUxuLD+ACsAc5KsBACso+VhIWbpVfqRDsmHMwGC0W3QyXUhQDbg1C6m
	 vR/GET+OiHQ9sGBiaHRKXyfkiDULz0JfMt1DMcDsJK5oTwQNNw9sgWradBvjPFpjINBKr
	 y4IZfQnq8yHV9l89ZoUfnWYBoWsK0rlZ7cq9/ALwGxO9nZnG4N38R1XqS9JcbPZxU9hQM
	 wCCIScdGTZrO0SVhrOIvNvoiEwQp+19AQ8d/sgDdkvWnp2agYE51DQDwNRwMet63evhNl
	 dPt4kfsH/PYkEz8Z8zcRLLLFXKsnom5tj9k23tmdZ6lsHA66TPZO4gcGxdnyWKscKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903993;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:User-Agent:Content-Type:MIME-Version:
	 Content-Disposition:X-Virus-Scanned;
	bh=hwiYgPMpkBKSOKwE9nRIzVWzKw91Kqof4uHaY7JWj2w=;
	b=JwnGYa1DLFs3oOBMngtbn4TXjUnL0i+gQZ4QaH0T73pg4wwJFny0fX05dElrGbON1AuK
	 f5fzP0+Ymqdc9Cky5HQujR06SD2qtlyCfZBP+IKC/tJ3OVJcg3AbYY+J15fX2jfVjOK4L
	 ktSgTse19Y51Tfzp/he8r93R66t7u+VB3LuYy7XxkPIP4oZ3JwyKYpHVgv5W9/B0sSCu7
	 t4dXNGo07Pxp0BI2ejAGByE0d82E4ZHtqyt4keyQ8//BzjMpa9CNp9vEhEPBMKSrKnD4J
	 f0ZBuBw6ZmbxmTWGoN+7rxCtos6w/COCPKGxNMpMlOeurIbNTZiCwE2nk9HYLeXyQBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=SfY2kboI;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26637606A321
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 22:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26637606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=SfY2kboI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:References;
	bh=hwiYgPMpkBKSOKwE9nRIzVWzKw91Kqof4uHaY7JWj2w=; b=SfY2kboImXh5rXSTzIlFVaMqSP
	hfDOWHbA2FBh7ntDqKeDNZ3MxnLUB4cqSw2+AXkXD35z/sFdbj2HX/mY8NMxzOS2ce1224PXhodtA
	7SJObv+xosFNSm9aD6y9Tts8gze4hQNpgZtjqjIiJh70ZdFO7f4S9FzMminFGfmyvvRctBOdbMoW3
	FGuSNDfV9z/OLjFBoDQ/G1WuLKPoQIVuORM+SpXjAuOKFo2OTsbUGO9ZSXKvjh0pfVYbaHeTmourJ
	jBY5YKWBNyj1hlQ7aKCryVgvj0oeNFnuoaSG58k3m+EuzodlCg+LWxTL26VT5gk9vdduAbqfkFSKo
	adQ/O3jw==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xXQfO-000OjJ-18;
	Sat, 28 Nov 2026 23:13:10 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xXQfO-0003EB-0K;
	Sat, 28 Nov 2026 23:13:10 +0100
Date: Sat, 28 Nov 2026 23:13:09 +0100
Message-ID: <20261128231309.Horde.6X__O6-Q_6BbxNQxiTllp6g@mail.your-server.de>
From: martin@rfdeck.de
To: noliox <noliox@proton.me>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com,
 rtl8821cerfe2@gmail.com
Subject: Re: [REGRESSION?] rtw88_8822bu: severe throughput drops and USB
 errors in USB 3.0, stable in USB 2.0
In-Reply-To: <iZ9bP3cARzuiEkrj1I8naGm8zxeaN7YW3iJJKm2OJxA3zZumoHGPXkO8CQHnI6yQsz_FbZrsDu7dPzz0DML7vmuaGZdPDAOQTRg-Wst1Z80=@proton.me>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.6/28194/Wed Nov 25 07:26:59 2026)

noliox <noliox@proton.me> wrote:

Hi,

one data point that may help separate the messages. We run an
RTL8822BU (also 2357:0138, firmware 27.2.0) with rtw88 on a USB 3 port
with switch_usb_mode=Y, mostly as a monitor-mode receiver.

On every load we get the same two lines:

   rtw88_8822bu 1-10:1.0: write register 0xc4 failed with -71
   rtw88_8822bu 1-10:1.0: rtw_usb_reg_sec: reg 0x4e0, usb write 1  
fail, status: -71

They come right after the firmware version line, while the driver
switches the adapter to USB 3: it then disconnects from the high-speed
port and comes back a second later as a SuperSpeed device. After that
we have seen no -71 and never a -110 in about two weeks of logs.

Do your -71 lines also appear only at that point, or during the
stalls as well? If only at load, they are probably unrelated to the
throughput drops, and the -110 and the missing TX reports under load
would be the interesting part.

We have not run sustained station traffic over USB 3 on this adapter,
so we cannot say whether it shows the drops here.

Martin

