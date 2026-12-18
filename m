Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626910;
	b=tKGUhE5O/2xk9f3kszetFTkdELYJYfTtMxQkEvOAbtd/8Ue/G13abFoXQ8Xld9ZT1ivq
	 alJPj2yepCrvIg8Kbr+xYnYD8Iqv82WFX+ha8Bs1fDELVeWP/xGtxYqqGWcYvQLzU75bk
	 VkMbrXrKBfr4Tv50OuyRGM3zKC+slyg9sY07Hj2ETOeM0BMyHLKHaMTDp/zw2sxK8OubV
	 Q1EVTmguF+/62OQbeeyV76T/i3OHLPm6+1Kz8D0pnnlIhszIdsF6A/h0Cr+1K/46eSyz9
	 p0/rC0ZIxo/PgoloiJAky0s1Q6frJcfS6vdXmK6X4JqI+Q5RAFBFxJF6nRT4h0llWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626910;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AmFLYAvfaPD5djpgnNT9TpSlUlAMzH72b+QWmO3yJK0=;
	b=3CIr/Y3bUlUhvrdEvNiM8uBlyOC+Eiu8f9bap+7V2MWoIOGO0IYZplsXnE6LasOJRWsd
	 FAr1UtfxcGLbZrAdRPyFjMha5f4sGq1djW17ZfIn2mPKhJiDA2e/u23fBeLrAVauCcLzN
	 ZtlpVD0eKcwFQhhxwN/OktKyV/CIW0QpdO5vjWKDR86slKVsdSzfHuGH0j0zhZZFt4krz
	 cgpsmozhQibbEGoYkcsYhyAK0UY/1d6LT6nOXjKYdab1FuOiLlxyILubqhsj96UVvGCfy
	 2esdsOoOUryd/rT+Cg5X8dnMa1YEnUh3UqmcuSV+8/dzy+pU1in0QANB4zEzCC5mzDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kAod6Cbs;
	arc=none smtp.remote-ip=95.215.58.103
Received: from mta1.migadu.com (out-103.mta1.migadu.com [95.215.58.103])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B04606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kAod6Cbs
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O9yKAWadG5oosix1DfZgC7KCFhTOOq2pTI4T4WlsYFc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797626907; v=1; x=1798231707;
 b=kAod6Cbs2KMbE0eii3g9Y0kGM1Pig9uljsgPpdxc5GGAL9yosL4Dyv0RHlJfSKQff/BTfS0P
 2rPzhHq5J4KSX2O1PiobssLMH2syFb89ID5BJDORhorNYZeJLqrjPWG/2z/mL+wzyiECHVhlMmv
 kB2wiTjLRPkLpx6S9xrARQFI=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0113d979db85a67d;
	Fri, 18 Dec 2026 20:48:27 +0000
X-Mizu-Trace-ID: 0113d979db85a67d
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>
Subject: Re: [PATCH rtw-next v2 4/5] wifi: rtw88: 8821a: Add Wowlan stub and related settings
Date: Fri, 18 Dec 2026 21:48:22 +0100
Message-ID: <20261218204822.462326-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <8858da9a-5b37-416f-9ca4-21748cb334d5@gmail.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com> <01566e07-0658-48c2-994a-de4e181b4f86@gmail.com> <20261217144435.56521-2-luka.gejak@linux.dev> <8858da9a-5b37-416f-9ca4-21748cb334d5@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hi Bitterblue,

On December 18, 2026 9:38:41 PM GMT+02:00, Bitterblue Smith
<rtl8821cerfe2@gmail.com> wrote:

> Can the Wowlan firmware be missing when the normal firmware is present?
> No one complained about that with RTL8822C.

Yes. For example, I have the following firmware package on Arch:

	$ pacman -Q linux-firmware-realtek
	linux-firmware-realtek 20261124-1

It contains rtw8812a_fw.bin.zst and rtw8821a_fw.bin.zst. Both of the
new WoWLAN images are missing from the package:

https://archlinux.org/packages/core/any/linux-firmware-realtek/files/

If a user updates just the kernel with the series, the missing image
will make rtw_wait_firmware_completion() return -EINVAL before the
normal firmware is downloaded. This affects the existing USB devices
with CONFIG_PM enabled, even though WoWLAN is disabled on USB.

There were reports with RTL8822CE as well. In Ubuntu bug 1888647, the
log shows the normal firmware version, a failure to load the WoWLAN
image with -ENOENT and repeated failures waiting for firmware. Several
users confirmed that updating the firmware package restored WiFi.

https://bugs.launchpad.net/bugs/1888647

I think it makes sense to keep normal WiFi working with the firmware
people already have.

Best regards,
Luka Gejak
