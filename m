Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642152;
	b=pK/7ylnb9giu4amawLrX3k6Z14mO27dnj/t3YW361+YJkACg2pQsqd2a76M4b/8x8Pf9
	 VmzxBOaNXE7Knef04MvsKs4GQjCbHOZMx/hbmCDd20g0Twh2Rwc+RKkmyssIzURC7fG0h
	 yK6IgUvNGAQoVsVpCyIB4xPprszwgui+B7cIMXt5zElY7NWgTGqmXDVhr6ECXtQtQssXU
	 vbycmfcJ4aG0qEpngbaGRstxGdHtJJGIEjmsbe1Vx8zHsSX6qqrCv60YKruzlZKlUhOzQ
	 OmTDjUTcYKTcBXIyzT1U1jFLJb/hV21GVzTzvRH0ddAP0z4m7Pqena7a/Oj0XTR8pTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642152;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jFuU6W5TarucaZfxzc+gRKWVYABBYGiEcMiPXcJvG3E=;
	b=x4yDUXC0PyuaosKfTo0S7Dq7KCCFx0GlbvsroE3nKDZcvEMXUKx9Absdf1qRxpN/YPAe
	 OEELhYzS+ZelhEqqVzj8dAYosv5I5+e7u18ujGPn0XeOqtM2P0pUgfh8VldjAliEfjXLi
	 9oU88Ne4dXhhiavXJ9CxjOOkUSSPfUjag1cYQayyNPB/cyI08XnUknigWEsBSOWpdmAwQ
	 yI39KYE75RzF928zomZMZSXeUH6o2B3O9cDpsuCAYCtnEUlsBFufqxqv4uXCOXLG3RwpB
	 mL9SUfg3zovJ9M4ydCji6XOkVRt+tGEsqYnruY+OEdC99giAza/qs4Lsd6oWqfXTWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RBVL5Al3;
	arc=none smtp.remote-ip=91.218.175.143
Received: from out-143.mta0.migadu.com (out-143.mta0.migadu.com [91.218.175.143])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730ED606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 730ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RBVL5Al3
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jFuU6W5TarucaZfxzc+gRKWVYABBYGiEcMiPXcJvG3E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798642147; v=1; x=1799246947;
 b=RBVL5Al3X+bKYjKLp7YnEx3lTFn4jhzOewkWKA7IQrTuhG1tVzl1uUllf4/DS3TJKMcaHtTy
 g5BJ8vL32j9bhf94a5+JVLQ6+OF/ooTPSNlxsQiBfILnwiDlF6EQ3It7eg3FqKWUu07H2KxGyjm
 fe0CCyZfLGqbgDR6V/eULXts=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 47d3883de1f15c07;
	Wed, 30 Dec 2026 14:49:07 +0000
X-Mizu-Trace-ID: 47d3883de1f15c07
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 15:49:05 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: Ping-Ke Shih <pkshih@realtek.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v2=5D_wifi=3A_rtw88=3A_pci=3A?=
 =?US-ASCII?Q?_Disable_ASPM_for_ASUS_VivoBook_15_X540UAR?=
In-Reply-To: <e158a6e7-5778-49bb-9498-8eed8d00540c@gmail.com>
References: <e158a6e7-5778-49bb-9498-8eed8d00540c@gmail.com>
Message-ID: <2E87C254-62AF-457D-87F0-28B7741D12EA@linux.dev>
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

Hi Bitterblue,

On December 30, 2026 2:35:08 PM GMT+01:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:
>A user reports errors which go away when ASPM is disabled:
>
>rtw88_8821ce 0000:02:00.0: PCIe Bus Error: severity=Correctable
>rtw88_8821ce 0000:02:00.0: device [10ec:c821] error
>status/mask=00000001/0000c000
>rtw88_8821ce 0000:02:00.0: [ 0] RxErr | Receiver | Physical Layer
>
>and
>
>firmware failed to ack driver for leaving Deep Power mode
>...
>rtw88_8821ce 0000:02:00.0: failed to read ASPM, ret=-5
>rtw88_8821ce 0000:02:00.0: failed to send h2c command
>rtw88_8821ce 0000:02:00.0: firmware failed to leave lps state
>rtw88_8821ce 0000:02:00.0: failed to send h2c command
>rtw88_8821ce 0000:02:00.0: failed to send h2c command
>rtw88_8821ce 0000:02:00.0: failed to send h2c command
>rtw88_8821ce 0000:02:00.0: failed to send h2c command
>
>Add a quirk to disable ASPM for this laptop.
>
>Link: https://github.com/lwfinger/rtw88/issues/471
>Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
>---
>v2:
> - Remove the timestamps from the log messages.
>---

It seems to me that you have missed my email on v1:
https://lore.kernel.org/all/3C47948C-8AE4-4E9A-8921-98C89303289F@linux.dev/

Best regards,
Luka Gejak
