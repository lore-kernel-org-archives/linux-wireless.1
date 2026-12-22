Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942883;
	b=Ozj75cG0Wjr0h2X7lnhyYv9WmhYxQrvakj25h/Km8yIWFzykYh63kM5GMoxl+IQxLgYg
	 MmJNJ3rk9UgTVmWPxSzbLiKBs13PZLl+kaiMBD5RvNnA7oTf4tVhlOS1rusR4cBK1kWiZ
	 JJUcZKVXjHYCiAOvCDQ8Bn9PDSXDIsGZHz3EEy5Ckq4AoQlHvptYvCfjR7xRLykd2Mc2w
	 Zn8tdCow7odXEj08QCKtk9eTkZinncH465AtuE3cnbkSBRzbP+JdZ3fZ9Xl/gbeM0XoGP
	 kjcX8YziCK9i+Ao8XAkOyIk3eJ9HSNcq7ERCYWrypgCGyeOBl6WIn9LucI7AIleuYtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942883;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C1wiI+lM7RiQQqEsAvfkq/Bb3GWbgiWJ4CnVjZffWAg=;
	b=b0QmlfBM0lt6CH9NAAz4i1w0iRjtFNchtwCYo2PvhE4aaFhlNQ9BVj4nG4BZDWdO6RrA
	 Da6u33r8ISy+x3xqW9Y7jCIs38VMlI2vUl6OVwVp4eZEq+8N8l2Ko1DDNh3hpQWX2Lhag
	 nnmOLTdIqoRotmBWVErAhGkL0RO+1lVCAwZnsMC8bHmYwUTFA42gciIL4j18gV7zEFLOD
	 nBjMJHYcc/hOaszQF7c+WQUe8WIcqkFEB68GeJ3uC4khjcchvzzdjFsp+KhbkbAUavlWK
	 2foxwj28Lh//BaAJOI3WwqpxTwmhWUdVpWWF8w7Tpcvzn99GAVoKuzPg8mC+7/qC6KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wJe1Gxku;
	arc=none smtp.remote-ip=91.218.175.28
Received: from mta0.migadu.com (out-28.mta0.migadu.com [91.218.175.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF694606A333
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF694606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wJe1Gxku
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C1wiI+lM7RiQQqEsAvfkq/Bb3GWbgiWJ4CnVjZffWAg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797942880; v=1; x=1798547680;
 b=wJe1GxkuSTNcgmUAnFhS6Iz6Bo/D+gBVd1dDXFR1ENRwvaCW4iZsGimW0hkzpDmERvV6yAr/
 GcONws1jPsWDBcwXwZX8S5sLfY6Z/vNugXKzB6ckpwzCm+05Sh9Ae/jYr+5MjXZDnBIzzQp2P7w
 Q2FhUS3CPomM7o5LJFH1GGeg=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e92abb1a5dd55136;
	Tue, 22 Dec 2026 12:34:39 +0000
X-Mizu-Trace-ID: e92abb1a5dd55136
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 13:34:33 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: niko3x@proton.me,
 Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 Martin <martin@rfdeck.de>, linux-kernel@vger.kernel.org,
 Ahmet Zeren <niko3x@proton.me>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v4_1/2=5D_wifi=3A_rtw88=3A_use_?=
 =?US-ASCII?Q?the_rate=2C_bandwidth_and_GI_of_injected_frames?=
In-Reply-To: <20261222-b4-rtw88-inject-v4-1-c9bf511b7e30@proton.me>
References: <20261222-b4-rtw88-inject-v4-0-c9bf511b7e30@proton.me> <20261222-b4-rtw88-inject-v4-1-c9bf511b7e30@proton.me>
Message-ID: <F336DBB0-B788-4A24-8405-F84320739E85@linux.dev>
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

On December 21, 2026 10:37:10 PM GMT+01:00, Ahmet Zeren via B4 Relay
<devnull+niko3x.proton.me@kernel.org> wrote:
>From: Ahmet Zeren <niko3x@proton.me>
>
>Injected frames ignore the rate, bandwidth and guard interval requested
>in their radiotap header. Data frames have no station, so USE_RATE is not
>set and the firmware rate adaptation picks the rate. Management frames
>are sent at the lowest basic rate.
>
>Use the injected rate, bandwidth and guard interval and disable rate
>fallback, like rtw89 does since commit e96abe4fd7cd ("wifi: rtw89:
>consider data rate/bandwidth/GI for injected packets"). Injected frames
>without a radiotap rate are unchanged.
>
>Injected VHT frames also get the VHT rate ID that a station would get.
>With the default legacy rate ID, injected VHT MCS8 frames never went
>out on an RTL8812AU, while station frames fixed to VHT MCS8 did. Make
>get_rate_id() non-static and rename it to rtw_get_rate_id() for this.
>
>Tested-by: Martin <martin@rfdeck.de>
>Signed-off-by: Ahmet Zeren <niko3x@proton.me>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
