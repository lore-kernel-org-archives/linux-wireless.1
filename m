Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549326;
	b=3oR5ZBZo4oSMkzSxUKlA1m2C2alRHjQBT4HaAQS7PcP3K1EhuzAMg8pXbH42R9UQSeM8
	 vjSG3cKqqd9C5pdSndvUz02Z43due29/eAFyvvSlEWQhkZByvScYnoZhYuUe1W2C+tiwe
	 YtpYcEayY52l+PM2+z/lDJ3hIeXsAmAsfe1BVSIEVHayaIPDf77tSFkhHawksVB6mzu7V
	 uyGQ3ewnW8QEVfQiDLr/sdbOgDg76Hkxj3M2BJZ8/XYyhOeodbplwpGNo6a4Uh7R2YDIq
	 Pvu/Pk9Y9Z5TgoxS5vUOVn9GXU9hlZM1UvyxDDeRlWX/tOeuJ8EpYG/4OpfE44yvHVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549326;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lbnj1k8u9B2UBiWgz4I5bY1CzdCv5798oBGupoNoVPo=;
	b=nN/Ck61UpYkYusRGOgLVnuJDuqk6GHYlTA0yFy9YwYLr2AGROLzED7yH1ok8dNvZKfHd
	 GLJVojwv8qilxLcR02TExdtplW1ha09wAMoF+UvEhjKFbTRvt1rQMdUw24B+ZVQ7Ylkcb
	 uQ3f81J2gkD6bU9fxOE7m4fC7EgeIlhfkibOHUJTWHSR77n1F3AGQr/vd9AdSg2F3UE0r
	 ibz/RYsHpo93oNrGj0JVt2p1NJsHMmtpuIVceNMk8m43+xvNFZtBVGm3onlzgO2u5jmgL
	 RZyTKMlDYp6cgoKnXfmjKkEQ5Y+zE+NVy2yMh6nm8+Ba9ri/bAEvwGXieFt1fV+1YAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dGDYX7Ob;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D7E606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 13:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dGDYX7Ob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798549323; x=1798808523;
	bh=Lbnj1k8u9B2UBiWgz4I5bY1CzdCv5798oBGupoNoVPo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dGDYX7Ob+uaWSR1n07DogQ7/aHsZq1uD7dq5jNw0E+NmFEbbVvmZqoVZ4AOWgZTrB
	 1pxSkSYK34a3JhZI23lLsvLf9GXoz4dXgGC6QS80lyuMf9QRJX3aQpx5uqu10gYbZa
	 4SShMFE3oW3SZVZ+RfNJomlKQnUSsEeynVv49AE4SA7DSWa0JmGnBTPIhFuG3sn5Vg
	 TZh9ZYKRICR0bdn7KbCdLy1KReAwUniD+hqwU/rC/yLr+DyKNkQwNgujlOdTASgjuF
	 LpNM9LAo+XZTTYG6zIE2H7tDHj+hKvnkY5TVW1VJw8VADUXcIAdMKitH1TKqM8fuia
	 5keZo0MLYjWdA==
Date: Tue, 29 Dec 2026 13:01:57 +0000
To: Ping-Ke Shih <pkshih@realtek.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: linux-wireless@vger.kernel.org, kevin_yang@realtek.com, midimaxicraft@gmail.com
Subject: Re: [PATCH rtw-next] wifi: rtw88: 8822c: fix DAC calibration path selection
Message-ID: <1JyFgRjxGWJrUJa9LTeeFerxQ9xGs0Uxr09IrgA9LQ4XkQZZ_BNnIVdwd1EklReGZBLnxd3ObayDhkaprgQuz7lGfz0vXqxidx2RByYVMRM=@protonmail.com>
In-Reply-To: <20261229055033.38349-1-pkshih@realtek.com>
References: <20261229055033.38349-1-pkshih@realtek.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 26818457a6d62310e4d8a5e620ba9aaa182b0d6f
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, 29 Dec 2026 13:50:33 +0800, Ping-Ke Shih wrote:
> The RTL8822C DAC (Digital-to-Analog Converter) calibration should select
> which RF path to measure in registers 0x1c3c and 0x1b00. But with wrong
> settings, path B measured for path A instead of itself. Hence, it failed
> to converge and retried calibration up to max times when rtw_ops_start(),
> and then RTNL is held over 1 second.

I see the same on another laptop with an RTL8822CE (Huawei MateBook 16,
firmware 9.9.15, Fedora kernel 7.3.10).

Time for the first "ip link set wlp1s0 up" after loading the driver, 5
runs each:

  without the patch: 928 - 940 ms, median 928 ms
  with the patch:    324 - 327 ms, median 325 ms

Later starts take about 194 ms with both. 5 GHz Wi-Fi still works normally
with the patch.

Tested-by: Eren =C3=96zen <erenozen@protonmail.com> # RTL8822CE

