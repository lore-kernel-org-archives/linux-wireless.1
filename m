Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137394;
	b=HF54XKawolDyqPdjBKzeGQPZ/kwPiTiezvFI2rkjy1slqq27p/V7rGJ6VA05XEkoxz+S
	 si02ElB8riVRmdte5Y7m9nFykwNvrNPa/8S4huj2wOZsBnlfjSbMX8G2N0X5Sd0SqJaZh
	 x3K2A5iDj0wVy8CEKrU6lreLnazLQ3NHKKY3MDAuT+iWUS4HAwo9LAjGPJGvD55nUw/jI
	 lp7Tyi6eAeuXWh53/CaoXcKzaC8hXZ91FC6m4Gvnfs0NDBh7xYtnFX+Q2gTLHK6HfKuLA
	 DjKE070PIF3nVvSOG4ZfKTYdQLSTdjSGPaT2KUHcJFl7VnqL34oO8NhefgmsEg17tMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
	b=nW7oI0Kj3AJ4qpIG+tRbrX0WsuYxffVFfe42vC7T6otI4atFgY5E8xAdLFuHhSXw4+EF
	 +ai9W1rGKj+LvK3+wbciMJVUBBtBGolEOFuTIC+BikCT2hadRd22915w4xZbnVQi9KFr/
	 EzMUAfnhjgVEovTJI5dvRBUkhyD4x2CULv1CQgk90bkGj8ib0k7iJlBpI5iGPy8VKKJ/S
	 nym4478JWIsUWyGzPLi8xg/DeZu/yBDnp3oXXoxC3Chitmc1H0yN0Bt582RR6aiGH42kb
	 qvBgtiGuU1xD21NPJOJ6Avy0N230DtmkEeMv8Z+bpUfUjmhjceJnqrBjIUNp1q4K4XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5h6YKkC;
	arc=none smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0005E606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0005E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5h6YKkC
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2862dbeeso935284eaf.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 10:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137393; x=1798742193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
        b=V5h6YKkC+R4Sh/PHdvs1Aonm6oPkPqnlxJxJ4tNK1o4GUB2nRZxfr0FDzuTWtVepxX
         icyzBxno716vd2UU9lSBzHy8jfttKCgVOfyvTLAYesG2f70o+YizCLEBMSkXBjrCjQeM
         9YZ1gy7ADpMUykSfdOWKpt/Lw06HzTHNLOJ+GiuAbxXmm8sLwURM5rxtoxrbI6wFZSMK
         ENFAIJlurBvRoTdLp8+lxpqPJbIIj/bAC31KtkzE84ZlCJDnmVZufVD/szuVtWEnVW2X
         FHOx6zR18JwkjSL5QYlKVYlfhhE8JpZNKpKz98TJL5TwE0NDC5frIGKzmI/vBUU2GD6I
         op0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137393; x=1798742193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
        b=gjCtXowQaBG1y0Gj3th3ttozsWBZqOzhUoiJL8sId8zbMPrU6yHwuiU3Gnu5YH/4pt
         NQPeNRacHdg8mKXc3ppHe4t8WrJMj2deluuC9LS9yEpORqfo3DEaLLy9/FohuhE6LMB/
         6W2Yhx4ftlrOyLGW/hnLiBk7+WhEVVLv8Ql0TrfR5kCh8noAa+ex8HUXemiXPPmUfac3
         AegOsO7D8aO+1kQmmiCjaLE9a3CU/egm+499E4Fd5DSHX29G7kUAds+UgbwIPI9tyY3A
         lAIXYXStxojo9Xc+FXpTqKsRcPcX0EUsWJaE2lGLFSBs6aS53fhuOFtCPbtme0Ahthbs
         ZFIQ==
X-Forwarded-Encrypted: i=1; AL+hErGllOna6v4+Es9rD4LaOQFhmb9Pwpo01A/fzhOxKk+WioCkC8XY74aTcBtadLQExmkgkVv/kxXG33Lfmj/jaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjSYdd2AlE/ykF8gKvUXK8raI92i/z2Mkkc/S0BwRI8mPOum+X
	Yxb1SGIkmXdkvzGOAlA9FX3uWvofB6JcwIrjy++ikqWzqe9vhAZLXMBS
X-Gm-Gg: AZFdTZeC1pqzeiwsdcbQ5GMlxTKUTTIMP1TjeU1ELUB/CX/DMkf42fvxw5vKz+gNGLe
	O9Wua/Joe9cujNQCV19Q24kSw2cNxGSiR2ygPbP7uFPqk8LOYyA65lsSJmGw44tI40NrcXugSKz
	215w07nzU0184ieNMI5XpQ4tY19gjvRXNs/tBgyYOU8UPNDSH6+JgfksrR4i8d0nSR7OlKpILMV
	uGk9RgJ2DsvIYk2HHPhgZoWGFAiBMVOyInFZNvX4xZirjpFLcZr30JwRQ+R0eTFs4d0LoDafy/k
	wB938eN3ok6yp3wzsVx/E3CAhRNIVV5qcYvoOngdC1/NH7HOARtN4elvaaKqWJkhlvsXAPAxYvN
	O/w4voK7e4vLn0Vp07QMIsEVJfGdiibmxlwNtpgp8DH13ezvt0tPycguLxkCc49vzbp7gbCVDg0
	DTff7DhuxNyPB2AB5yK5nnmxNJhC9g5w/GLfIpmGxV3YM8ZWnls1Bpm+Wjih5n1dYIcAwnZPNqD
	9IuX6FJX6eapV4m2pLmNp6F9eUPQpLVBBpoMifNDEa7fQlubmh3o2VuSiJ1Tq6KCEdkdTAiTEY8
	ZF0nqxXpBb930AS4pKsoUymSI+KTLAXIKbjI/Rogygf/MeHiYbMOtoE8
X-Received: by 2002:a05:6820:c84:b0:72a:b3da:58f0 with SMTP id 006d021491bc7-73ac59045b2mr7350133eaf.32.1798137393074;
        Thu, 24 Dec 2026 10:36:33 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73533a37552sm9624630eaf.0.2026.12.24.10.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:36:32 -0800 (PST)
Message-ID: <871db1ec-8e4f-4ae3-af62-8b4affdcb32b@gmail.com>
Date: Thu, 24 Dec 2026 12:36:30 -0600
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
To: lorenzo@kernel.org
Cc: angelogioacchino.delregno@collabora.com, deren.wu@mediatek.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org,
 matthias.bgg@gmail.com, nbd@nbd.name, ryanbrue.dev@gmail.com,
 ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com,
 wang.zhao@mediatek.com
References: <ayZz9bgASf9vcxqi@lore-desk>
Subject: Re: [PATCH 3/4] wifi: mt76: mt7615: keep the rate and stats works off
 a suspended chip
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <ayZz9bgASf9vcxqi@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lorenzo,

> this can occur just if (!mt7615_dev_running()), right? Please add it in that
> block

Ack. Will do in v2.

> I guess it is enough to check it inside mt7615_mutex_acquire() critical section
> since MT76_STATE_SUSPEND is set holding the mutex.

For the MCU commands, yes. I believe the outer check was there because 
mt7615_mutex_acquire() also wakes the chip up if the firmware owns it, 
and that would undo the suspend. In v2 I'll drop the outer checks and 
set pm.suspended in mt7663s_suspend() instead, as mt7921s does, so that 
mt76_connac_pm_wake() leaves the chip alone.

Thanks,
Ryan Brue
