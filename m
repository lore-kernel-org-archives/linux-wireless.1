Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207674;
	b=I1KFvX5r6HF7OGRRK2q9o7B6clPpdYWpTgMU6aNNJuaHpU7ENwp5IpGyeEjr/EI7IPI3
	 J1fK7SicDGqLEIcuPcLPHdSzofGamaxya0qKz8P59HrERtZMTzpQojMt4PFIyCGo67Lg5
	 So58W0V6WQSdBvZaHAlc3R65uvdBjNu5PnyBJfPQdwdElnTfAy+vIDkduftDZpvUzjnPk
	 ve2PvSRLW1xYqkSU8JxyLQnxMT/fjjnRP9pQoNYTiFzFgzOr+xpMKwaf6ZWDkP5GTLJex
	 45nZMUkPJxJvebz5/aBYZJHQgK/7EDs3UkYX0d68kNqXtcZgBsxMske5QnoY9Y+SxWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 To:Cc:Subject:In-Reply-To:References:From:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
	b=bDJ1l33JDQAdQzjjy42DCbUFl04GS0V1hjjWNJBfUmdwlptX+0G3tlgTwg12AXjkTuvs
	 WmMIw7e/lyZbKOJap2JmJjmY4zE1XG7YrK2jNnOXU0xtrQAifXbbUc0NP3mA/FpquHYAf
	 eR44Df9hr7r7OM0aB79lVR+UunISAuELDQjzBU/ZVBj366klxPWCrM/+wdIhTdsEvi5fE
	 3JXSvOtitKjgJK7QRpFANx4X6K0E4T1aNAgBv3tDLX2cu17x2NT5TPIDEHLV2GPTVWCPr
	 N9DqmQc8vJuyx0+xrcvRzLEPo/ej3dpbfiY3fE5OkTKiwUd2YwJBOQh/1KeUS9VV+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+vJKqKf;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C53B606A327
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C53B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+vJKqKf
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso100002505e9.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207673; x=1796812473; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :from:references:in-reply-to:subject:cc:to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
        b=m+vJKqKfvgDZ5HnTuhtyxjfvFlC2nG7OBvpKXBY39eZJxmdOI46kzmUi2tTa6P29k1
         HvVJRf8bnYAh+FHEcr0+PTJGUIo/l2RApTA12emGS/xFM6eLRg4/xPkzka8LpDxwFX60
         LrEZnHbUMNPUlYt14m0bGSNv0zfkAJmR4nsbo29qtE3VpMCqO3PZ2DpL1v3u/N67qas8
         ROrY+BlVekAMF9X3fdYFs7B8gjfR2VgxUc/KqHXrIet4YVQXbhJMCGORHsywXi/yKbp8
         8IP8k7vI2sKDYoB3Mcis7dtKXZaXchX56JgXzctjFnsLTXu2KRAWcCDXOs65O7E1zwR+
         BKaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207673; x=1796812473;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :from:references:in-reply-to:subject:cc:to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
        b=KmwTAvzHniegOXLOj5AB3pv5FMJIEaRQDVteaiQeME7cplS22aEOphjoPsmxyH1U4J
         5aAbnEjA6dkVF5sGtUTDTyws8v0V0fmO5uxX4R2kRtIlXVpVWrg/W3yzKgIch0ahM+d/
         1MIzcljP582Tt6lCYOreP4KLoggAX+YwrIFLAxSGkXLdfc+th3HJiQKsUlhn2k6GF8sh
         O/+FjLCNV+GWzC97FTJe0iSoebHMAtLiR3Y4BqQB/OCMSZYMr/R8yoEDRwBGiBIJbGd/
         gGHHoAeyj42hy2tul9/pzyTbHfGjD6xm/ewvVKoFvzlNYyXldwrPVHVAC2e7+xqpPO24
         6H9A==
X-Forwarded-Encrypted: i=1; AL+hErE1bkyuOvYIh/gzAOpf4amGn2DYhwPGODqc12vr7OwjNPDBdC/P/+esqg9wtzj5t3EZ/KAKWV9Ys+3AeKLeJw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8lsxfx/rwPIVX+QuPOv9bRvyNdG8s+VeW9y8BbZchio74ZcAPZ
	SEHMqdwPBuigEu8b8xbOPm3RoIMe5sPS8NAkpL0ySEXmDF7XJUwKH7dt
X-Gm-Gg: AZFdTZfmYj7AHf7GSGD7GXht0N2f1XQB7OclnBMAFkc54ho0FOGmOaY79KZiNePU/Zo
	/zl9p7FyJrqHSRijTzMTC7Qg5Mkc4fvgegbNA3xNyK9LoDHz74BgRdpxHvZrk4mw5qjyrhVNOYw
	1KLkxyHoKXlnFt20dFJAZJzh00SEBZBX9HKADfOaK/mAv0H1A92gZVUq2KuryP7qu4sUfagZ5S+
	jw0rbeR68bRjJBJs2TeO6oLiaL4qiH2ZBaxuKgXM8rVg6ZfZ75i/eMnYRfhYIooB3FrsRCQ9zKz
	uUZUvezIkmq7D+kRi6Td1IesKJAQ7MOAYm0Ka/QpO3aMbMVG8hfa4LX1+bBHpdlKz7A8FWHOnoY
	mEy8Qf2fGcCQwm9QLoXpTdxwdVhK2mDBvhIsmRCSFanUT8/6oD0U20holhipyzwgA2fOWKPBvuV
	cvqTMyBL3yzBZBS+4PJoFEBcSBZT9ilUF2X1WlkkctAaEs9s0jl1dqR9cm4YQXy4tt2WR1rVtUo
	J2lMA6o3razX26qAQQ2a452ZyJ7BrNv0oL37c+/0sYKgaN6H74F0gPtd4ODDmFpQ+tDw3DltCOS
	GjTc9hOVGnWfbCZqXgBfkVKKyY5fxHLCsy5Ci0ECHnGxskDLz5izSSFdjwZpcjO48hPGQircO7G
	atlGJpgJHTKSpbcdpZw==
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr7156465e9.22.1796207672426;
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
Received: from [192.168.1.86] (93-51-0-189.ip298.fastwebnet.it. [93.51.0.189])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1454688125e9.13.2026.12.02.02.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:31 -0800 (PST)
To: Andreas Haerter <ah@foundata.com>, Gris Ge <cnfourt@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 stable@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
 Devin Wittmayer <lucid_duck@justthetip.ca>,
 Stella Liu <yu-ching.liu@mediatek.com>, Leon Yen <leon.yen@mediatek.com>,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
In-Reply-To: <20261106055710.222567-1-ah@foundata.com>
References: <20261025140123.12056-1-cnfourt@gmail.com>
 <20261106055710.222567-1-ah@foundata.com>
From: Mattia Rombi <mattyro96@gmail.com>
Date: Wed, 02 Dec 2026 11:34:30 +0100
Message-ID: <179620767096.34185.3417221790955648382@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Nov 06, 2026 at 05:57 UTC, Andreas Haerter wrote:
> It has happened once. Two earlier channel switches on this machine
> completed normally, and the log does not show what tore the context
> down.

I hit the same oops in normal use on a ThinkPad with MT7925 (14c3:7925),
running Bazzite's 7.3.5-ogc3.1.fc45 kernel (tainted G S OE; its
mt7925_csa_work() disassembles to the upstream v7.3.5 code):

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  Workqueue: phy0 mt7925_csa_work [mt7925_common]
  RIP: 0010:mt7925_csa_work+0x83/0x160 [mt7925_common]
  RAX: 0000000000000000 RCX: 0000000000000fa0

In my log a disconnect falls in the middle of a channel switch, and a
second switch follows the reconnect:

  10:27:28.49 CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5500 (80 MHz)
  10:27:30.08 CTRL-EVENT-DISCONNECTED reason=3 locally_generated=1
  10:27:32.84 CTRL-EVENT-CONNECTED, same BSS on 5500 MHz
  10:27:34.12 CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5180 (80 MHz)
  10:27:34.24 oops

The aftermath was the same as yours: WiFi never came back, the reboot
hung on services that ignored SIGKILL, and the machine needed a forced
power-off.

I have no reproducer and have not run the patch, so no Tested-by.

Thanks,
Mattia Rombi
