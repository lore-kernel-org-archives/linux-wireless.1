Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709844;
	b=o4HlTgSo0mS0uXRRE+WDfEM5Ie6wYiMyvS6Bb24jdEizr8Vz2cLPiYpRalRCoL29BEW9
	 35OBd7o3uBw7eRP0e1VoNRAolbxBtWtJKLt5eDVR0TsNtXwkMH7/yNocRvaMRh7HS22uc
	 Cf7JZjJDgthQ2W5I9JdcSqWIMx1IV5I5J1NTJkEtUAx2aEL8XJq9MKVTcinqcA5+jH+Qv
	 sDAavjYvVnfRhB9bYEZPY/QVEVtP1CyiWnZ7s/9nmN1zqdhaGm3JnFvNUXHEWBKyP7z7U
	 x+cdziWaD1/b8GDeJ665SGSq0gcFjapzFf49JR1WsGd7WJ+xfFE/lW4vS0QFi5i5Avg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SJFX+E2byzlbj1/GSB5N6ZGDSV/dz2aDlXtLrZSy4mM=;
	b=NwlfNit8AyCYRX+nsIQyR32QVXJMqtaMV4QBb5ZC3Vnnag+cJt5KjTJT1UzWTtnwKLKv
	 QEa4cbA/jL9JDVyapwlRdVYgcMnl7mzBe7FC3FnPkM7k3CwQzRRpJtCClqiVi7w6R0jOa
	 v4TaogMc2TDIQVLDEDAlggYuCB71v/odrJfXTVekAF2l3mPdFKWbstdzqwnpInfgEBLmu
	 RGnWysq96WtiEn2oOADki91SHdK7MTy1bDI7YNJUOpH/JFu+LdLAUA9V/zi2a4YaFZqM7
	 g+YatJ6GKsbl0u7RvWYJ6L8fKNp9OYBYMgS31ck8j4jv3lxmWMU/LJLU80sEriL8FWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPlR4ZX7;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042F2606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042F2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPlR4ZX7
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so56871645e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709842; x=1799314642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJFX+E2byzlbj1/GSB5N6ZGDSV/dz2aDlXtLrZSy4mM=;
        b=wPlR4ZX7Lu414d8i1bKnfJvx0fF5ErDYedio0RjhY43jHe3i1OuClSzA/+igSe1KDT
         OARaD+Bn/c8KEH6HCtoAPUQfVM0pLWPDycr2pM+6j1F8I6TzOd0cx3z5blq1gLrfYMxX
         Jt7Lw00Ml6BaX0rV2zg9dBI20NYLKbl/AOqhK/gcwpQ3KP0qCouVd90KTLrtMWmQ/ZTW
         x1qC9DERVQrhLdK83dOS5at+0rIiUbhAF0faRLXLBuBKyiT0bQvd0iW4FWZ1WRUYWs2d
         1GXWigx8vzIkga0/EoUUb48ZXrS6f5qee7OnvsPzO8Ix7tFpWQbvlFMyJLWWNii+CmLn
         J1YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709842; x=1799314642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJFX+E2byzlbj1/GSB5N6ZGDSV/dz2aDlXtLrZSy4mM=;
        b=KrdvygPaI5pAazipKMTz++SH2dgAMI2r23/ZoUjK7MlVEKubHmPRcVDaWSHFemYUwn
         tUEiNjELoCwiRm1WKpAAAXDKjY0V8enBipoFBTIMeyo7CFx+YrG/uxucI5H8/+5EXLx7
         MixeVAJ/tsIwSz5hm0W9ukDYnlIaSlFPb+evT04T4bqjEtsd4YJgSUyVV+gj5NOfgLZw
         zN55tYQJFr9sGp5wEEOQYlCjmSfjGBWbA4tLeUMfmRuFqltCQQX8P3A3pdKbRmQOYtjl
         4sHsbRuww9cfRLHwLQ+KDde2/m+Wmcj657mq9XnTkx+yJlM50Zot+ynLi6anvp3A6il6
         940Q==
X-Gm-Message-State: AB4q+uF8SJnApc7WeksoQoW4KOyiiAapPkzk4qLsMHGKNlRxoOTbLEey
	wCBuCKzakzmWB7eQxZcUV2o1v58GuvUQxAq12Soepls0RW1G89jgxHi8
X-Gm-Gg: AZFdTZcy9jPymiT3I6S1e3oz9q4u4MmJZetXrt2eG4m7AR4z7QOdyb0Sn7E4RroQUE8
	iBEzTytgvkGEIiZMGgtU1MGFHfb5voYruMiE8FQaLE6Q/oIokX+0NraT+Gj60iGzJ9foMHq2K8x
	+odRwb+9Ylp0/UJ+dxh9zRGa+fLruykRCHmNVUEXXEF5F3pT3sVhJQ/MFWBbheUBXtHt6ewYRbX
	Vn7xcAAzNXUZ/rxYbBpBxY5gUTWJXqpMtSKqukcwNpKITs8YB9pdb5w1qhc+v4InPZ7oiR5fYHN
	67hECAVDPZdhu6QuoI/DQr+2s7Pi40uuAvubjLTH7s70UBpItRRfqmJJ8XIzOZD/5qlUdIyYK+2
	gtB3TchaJ1q73of6XHGKeDqe0ZM3sCEy0cw62TESw4l2Uz0daxA2g9VP3+gsjxS3lnhwrbww3D9
	UabPSS6q+DBL06H3HQsJbhEp3NQuPXQ/hRODgUppIIEDznk55W+lStK48XEEiBoPeqSnudXU7ez
	GgIwuyAGKZEMHuTpnmG4SQl4LUJkBCHHF+52VZceqXxU0zWRjf6pXpwQmTkN07CQwJyFSDq55qP
	aOEk3GVQfk5uxVqG/4MLhj2UIrYK+Bz44twrR0Iek6ZU1kTh4iw/RKpopDBWAdK/i+DckljZufC
	cehb2Awq0W3C8/mJGb1E9aQ==
X-Received: by 2002:a05:600c:3501:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bdccf635a4mr535651885e9.15.1798709842352;
        Thu, 31 Dec 2026 01:37:22 -0800 (PST)
Received: from ?IPV6:2a00:6020:4693:df00:49f3:259:c12c:30f0? ([2a00:6020:4693:df00:49f3:259:c12c:30f0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1718a4862sm14991047f8f.46.2026.12.31.01.37.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 01:37:21 -0800 (PST)
Message-ID: <b39f9085-2b25-4d8d-91f4-c28288de6800@gmail.com>
Date: Thu, 31 Dec 2026 10:37:20 +0100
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
Subject: Re: [PATCH rtw-next] wifi: rtlwifi: usb: keep register buffers in
 separate cache lines
To: Ping-Ke Shih <pkshih@realtek.com>, Alexander Mergel <alexion4@gmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261231084216.26653-1-alexion4@gmail.com>
 <9a3a1ddbc03a4045bf5b00c8be6796cd@realtek.com>
Content-Language: en-US
From: Alexander Mergel <alexion4@gmail.com>
In-Reply-To: <9a3a1ddbc03a4045bf5b00c8be6796cd@realtek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


 > I have discussion [1] using __aligned(ARCH_DMA_MINALIGN). I'm still
 > consider which one is better or sensible. Any input from your 
perspective?

Thanks for the pointer, I had not seen that thread.

Handling it at compile time sounds sensible to me and you are the expert 
here.

If you agree, I will test that variant on my Raspberry Pi and send a v2,
with credit to Benhua for the report and the experimental diff.

Alexander
