Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527844;
	b=1njMjegbyV4O+SO3pnGw1i4gJ6CxEgMk3bUhTKDn3juFAaGUbywCNMLsVBtIejCMvSd/
	 GklzGZSw/tQVfhKv47CIFK4APOx2lUM5r1LBu3RdYbEsaObNQIjS4VrxoqJah65VNvOHn
	 AuoJbSKGfyG0vRqjPZ2p4Cv7zo+Z7s1bd3sLAyY8cvGp+yoVAxHYYdM69s+x7fpAmysxZ
	 JNqx844FQYwr35+GbHF2DNjMLK1CfKLV8kvUFcQsAZC8PVVr2/xM679o0+tZtWMCpVGKb
	 GE++f/Zl1SmxXsBA4/WCNAgoagnqAyxMXmondUazoQzSrRgWV9QrzyhIO0ZQ01g6x3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527844;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CTav51JuiWzG3Ec5XSK+IkhZLj1IbyXB9rLAhPl69Bo=;
	b=o9ev3QLQgjrzgHGGcAVD+ifdYZ4OaEx2i/T9JPYI0qEqjP5VkF5VXifw/DIi5YsGHPvr
	 T3jI07wYd7imm2wA5P4Hw79NPXYnF3FLWka7d5vW5GlaONc96qUqwrGfT8NI7EYNzquIC
	 RzhB/Oy9f4PJO8MAuCwmz/rJKvoBN/hyOSsmEXdpflfrkGplEBJRBR7iYpyclP9EvAQKh
	 wMDGGQcz/f1AIJCvFrjKzkTNXE/MpU8gvJkRKgaHAyA4imkWTioa6QGs0L8K4OzeByLVh
	 5vycIi5KNHxqESLxsKLDwajcPnqkOshXXR/KnUtqzBRtrIQ0aQ9jwzRa8ETnsBK+9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=slrD57pR;
	arc=none smtp.remote-ip=91.218.175.64
Received: from out-64.mta0.migadu.com (out-64.mta0.migadu.com [91.218.175.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465E0606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 07:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 465E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=slrD57pR
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CTav51JuiWzG3Ec5XSK+IkhZLj1IbyXB9rLAhPl69Bo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798527840; v=1; x=1799132640;
 b=slrD57pRx909JgToikr1R63o7DU1lsbuMCHsQPK116wXgBvgiyJnmn15+86l4eOAtufcgi1y
 Iy1bQDGXrkkLHgM1CmaUOkV0bloKlL9BArw3qEG7BP4tTiwjflSWiprnozOrsfw58nj7tvacii/
 Kx5C5rrtByCWi8fKCeXTYqj4=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7fafe11f94e697d6;
	Tue, 29 Dec 2026 07:04:00 +0000
X-Mizu-Trace-ID: 7fafe11f94e697d6
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 08:03:58 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ping-Ke Shih <pkshih@realtek.com>
CC: kevin_yang@realtek.com, midimaxicraft@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_882?=
 =?US-ASCII?Q?2c=3A_fix_DAC_calibration_path_selection?=
In-Reply-To: <20261229055033.38349-1-pkshih@realtek.com>
References: <20261229055033.38349-1-pkshih@realtek.com>
Message-ID: <73AAB435-8681-45DF-90C8-4B0A91632877@linux.dev>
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

On December 29, 2026 6:50:33 AM GMT+01:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:
>From: Zong-Zhe Yang <kevin_yang@realtek.com>
>
>The RTL8822C DAC (Digital-to-Analog Converter) calibration should select
>which RF path to measure in registers 0x1c3c and 0x1b00. But with wrong
>settings, path B measured for path A instead of itself. Hence, it failed
>to converge and retried calibration up to max times when rtw_ops_start(),
>and then RTNL is held over 1 second.
>
>Fix the registers' settings by path-select values.
>
>Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
>Reported-by: Марк Петухов <midimaxicraft@gmail.com>
>Closes: https://lore.kernel.org/linux-wireless/CAKRcyWBDs_CZpUUGNzCEuLv4GKQ+k-Bv0CLLuQYK-jMLb=0d4A@mail.gmail.com/
>Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
>Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
