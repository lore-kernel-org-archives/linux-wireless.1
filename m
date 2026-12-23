Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033909;
	b=Fy2VukjQg1QkkcExeyTXydt9axjnsAoUOUaQJ3p29WJK98cdO/9F+i5ZjIG6x0+BWe9t
	 CJsYM9RU2hm+yWueM4rNY9Rl9Gmt3IRJIqUkaCTHjHoujJKXf/XNEp3MXg3H3/e2jNLmJ
	 CKlQIIORzqxq+NSC2h7IC6LjoO//W+mrdyJ8d4FXFgXzIDXVpmUW2iPyVnuF4+/RYBkA1
	 fCC62mlzx+RyOYWXhqSl2BdUrZsT8Dqpdqb6H5h40e0cikFZZF/09HSMVB4CZ8XSE0hZ+
	 OFbXtxZX4uDW3UN+SaPPcbPENw4UhD/pwSSgpdUR/75/HLzdVOJD4B0kVSl+NW4bn2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ruVOLHOkPEOiur5x/JNBOaZzzSivW8u9VqmvxtBNw6k=;
	b=NxL33t4V+mkF4qTrrBxx8EmYuhPWDFBJgBAsdxDHi07PC5nMNE8vMfJeW2uZMFslXIy0
	 F+N1cQqXo1L0PgyJhjhN34+6pDuhY34wByMGNqL9nv2V0zp0bb45HrA+jtuUqgOh7JSnK
	 Zb5PLVs8y78qKiJ+Mn49RAkJftGYNlBY1t5fe3AqsuDv/dQQJkJUsh2/mWVhhLgmRNDwL
	 gxLl2eJ0KWesnOpu02MehLbyRTajmyTwA42I4rxXsTYV6Rqs5MsQtHzGp/FLzMsiDm5FF
	 +4vX42tWIKYc9PAG96lCXdsyLUeNTvrVR+iFGUBpPUNwGY89FXCyN499q/yi0mxTJzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChGVZC5m;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95415606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 13:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95415606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChGVZC5m
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55995a9ca3so219314666b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 05:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798033907; x=1798638707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruVOLHOkPEOiur5x/JNBOaZzzSivW8u9VqmvxtBNw6k=;
        b=ChGVZC5mXmQBppcV/mV37mU10ZVr/W0sFGWZLyFU7m5Jj94jqhcRhhPqEsjZBpZS5a
         qEPsA0PbZzQCU9xQE9+mgr+PpmHd07oE9W441eMMVkIvMJcUy8b8XgK81LF6PIokp1Nd
         oRj0pkvcdO7KGeKl6plNTCo1HOlKoCvs66hMwhzBhy84C/s+3IC9/WvnFzNdhzXsUGQR
         NA8gEalqwVkU7qa1D1FZLiDCvOQ2ZnvZBaO+/+yr2ad9IREYtEd3nGCGJPrPRjAgv7EF
         NEZ+3wv+vCDlk0MhwDPIudMZTGwg8WojV/kY+9GBOssMwox+0Qls5ppqN7GHJTGDd3vP
         bVpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033907; x=1798638707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ruVOLHOkPEOiur5x/JNBOaZzzSivW8u9VqmvxtBNw6k=;
        b=YklXpRosyiN1AIMlUnJF7tfFsuPgORF6qHQSxdxpXgqawvHsHlW1jApkIfSOkXpzHF
         5uI7BA/tFjz1/SlYbGK5BE6Ns0F1Jp49QofSIkGDm5vbbWwUyLKp8Ns+KRQnuyWzwyxz
         Xsxh1Rlfik+CxNABvLCowfJ1kW7JtrGLGx8lVZrht6V3hmvBBR6Pkg7jiy8lV5Wd3V8/
         xby7TKARyroUpcZ31vxv365uJazB7zRrZBnI3oWOlT23wSnW/2ejPLvOq8XLTjt8Hfn3
         tBvJZ4DiDH6kPhjgSuMWo+nssWB4hlIs+17bQgoA0FD/TJUfzPFLdbO9KQDIxdG4LzRY
         9NWQ==
X-Forwarded-Encrypted: i=1; AL+hErElRHJ2pcfmW6612DqERwcSUY/G4tDTFF3PMEl7OhfiQSSIECkKBGl1DK1unhhFZxgQ6TSQQ0MRQYCPXHvwIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtu1kSmdiJqT2vxpMJI5nr5lkwdrSZmt1Fz6HCfyAmaXc/5efA
	ahbMj+Kn7in/UjemurTJwrZfKFAQl0Wl6s9K6xfDwoDHpZSpVwBcEnHf
X-Gm-Gg: AZFdTZc/Q/n2bAEpYQNhOmhFCYv88s2sdx3SOP5KrTL6oLk8Zh8GpO0EopE/fqcotzZ
	az9PoB6+ekjG+5yR8N93zRysoJ24eJQnfSZBbNlJujAnZ0OSu8DFOLnqzDds5s3sFKt2DNqre26
	/eXSvlYNY1mWjKvrBnUYr9dBTgb3Sku4P/0btMtE7zF1Ck7MY0twGjQ/DSZmn60VxxRPtMnlAOZ
	TVnDeLbSf0iLZP30QLun+TM7dIGhAasi/qLofSe0TL6oeUoVEMNeWauA0M6blI6Q5zHPbQ7J1LD
	n9JLaW8gJEn0cweVHhBhfPJSlhI5iViXkImZqMNHDOOwVdlvAJMdC70RGa3LkNIMgDTVOvSRUTk
	b3hHG2WAbf5ha+GIGdijR8ZW1J+QOwCNtwOiai5VqTn4I527aGR9KOJNU1PFDICn5KMVtLwlupH
	eUPmHBNLEzC9r+S5cRnE5wX4jEITqAPo89ilJqF79VmTsTM0MzImVwccQV2Y4vzzkYkNGmolQIS
	K2zwCiJotp18kGBkjkGn7ovBzRlsoQDZzus5G5Cc270zctQ3gKxLweLzjHy64vOq9oLbIWPxeeD
	vdAqR9y5Xjv3xB7gTabbrM0/g/LVQ+aHe18N8KPgroPwpdUeJyrDF/mnlq+HBWE8xvYua60T2A1
	Jst7wXHiFScHUJrNSecQjYxkwknSE8OXcfpVunjYNn49AKeftUdzZIS/swfD/sBqRUK/alvNxYM
	tryIz5nlPsG3m0yobybfL+GR0=
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr360879066b.42.1798033906719;
        Wed, 23 Dec 2026 05:51:46 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637566sm329148366b.61.2026.12.23.05.51.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:51:46 -0800 (PST)
Message-ID: <8c6038c7-f6b4-47fd-b932-51b5ea26ec7c@gmail.com>
Date: Wed, 23 Dec 2026 14:51:42 +0100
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
Subject: Re: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bernie Huang <phhuang@realtek.com>, Zong-Zhe Yang
 <kevin_yang@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
 <b259e31df5644450840b49be5ca03fbc@realtek.com>
 <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
 <8c5ba139f3fb46c1a8fa4915186bef88@realtek.com>
 <0dc764cf-92f7-4093-9bf6-b063ab4193e4@gmail.com>
 <7fc4ca28d3244d2aa399262565f4b674@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <7fc4ca28d3244d2aa399262565f4b674@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 03:51:08 +0000, Ping-Ke Shih wrote:
> If you uncheck the "random MAC" in your first step "NetworkManager sets
> a random MAC on wlp2s0 while scanning", is it still collide?

No, with random MAC turned off it does not collide.

I set wifi.scan-rand-mac-address=no in NetworkManager and tested on
v7.4-rc7 with stock mac80211, your core.h patch, and the 3-MAC core.c
change (with e0:xx:xx:xx:xx:ff first, taint=0, power save on).

I tested reloading the driver, restarting wpa_supplicant, toggling
airplane mode, and taking wlp2s0 down and up. In all four cases wlp2s0
kept e0:xx:xx:xx:xx:ff and P2P-device got e6:xx:xx:xx:xx:ff. Hardware
decryption, RX rates, and gateway pings during scans (98-99/100) all
worked normally.

Once NetworkManager goes back to its default random MAC scanning, the
two interfaces collide again on stock mac80211, so default setups still
need a fix in mac80211 or rtw89.

AI disclosure: An AI assistant (Antigravity/Gemini) helped me put the
test script together and draft this reply. I ran the test myself.

/ Fredrik
