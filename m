Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986400;
	b=GwnBpzDJppjlo2SUiPnX/QwYX6o6LRUkkaiTKCykG7TpiQCJG0kpA46NTTAwAM0SZMOM
	 BwPMKAQOEdnCuude50ApicbDg+alK4DRRK5chGCqCX/f35DH5dOqHIuzdpGnpTUdSuFjV
	 R/fEr8bFkRDYOREBt5XI0aYprYpQz/M/b+4uMSsLSRt4BCHkfEQSRgFyzVZ+xeNGNyFjx
	 sKxh9Lrkt+jQvCuc8uTFgWqtImHAzjfU0vYeCxpDFjd9FMHpZ7g8OLDuQD+DXCG5GhyWC
	 r0Waax7KnjQeL+AmHpYAUfotdwOPLp/cQfAX6oELh8vUhjSCQvDobsuYOzNfPzwtuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986400;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=40t/ZzQ2CjXcYGKObT9HCo3qvVb+W+yu6t5rXPHcHRk=;
	b=a9Ipv8uj0YRedZ2KUzWeEqeHOII/J6AulwgUF0Yx8sBc3814GLLuJ9rPKwwkXv2RIlZ5
	 KkjGlZ3GX6d8Z7L3enFvx9H3nSr0ac8kb0fUkY4+MUaQiiDknuDFCMbkuxT+/CfsusY+t
	 hb4BAhJ4i9DZbqw0AblXp7Dirm6hoih/eqmnW7cpBvrHH9tQphFuDe3+ca4X0re4EOhKf
	 2iuSxDr6D+k8g0/WBfX6JbdwspGjLI64dGR+uFpOamoT2T7mTVjj98PqYeGT94CMRhB5r
	 YvqtDbyqSTbhw/bbCi8Jy3O1rgL65hVhAannjNZl22+mF4A8MIxqMyP58XGewPh1o4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eMCUSxsx;
	arc=none smtp.remote-ip=95.215.58.162
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF85606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 10:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eMCUSxsx
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=40t/ZzQ2CjXcYGKObT9HCo3qvVb+W+yu6t5rXPHcHRk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796986392; v=1; x=1797591192;
 b=eMCUSxsx4gKx3WzFbH8EQENi76oWUb/8jZpp4V5i+CKQm6SLRyHKbBHKFXKLfuiHn95VGYDt
 d2FujpujK7f/5Rr3CYvahrfNb6mg/agnzJraqgIeBzh5UYcTEZIp+j3osVVtUnAGx9Ir8Hl+Rll
 zi8eOWmyUa730HTuRA5lhxAc=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a289fa0320f1e094;
	Fri, 11 Dec 2026 10:53:12 +0000
X-Mizu-Trace-ID: a289fa0320f1e094
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:53:10 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <276310066216b4db13d4872d3d26b198e3ef2993@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz
 authentication
To: "=?utf-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?=" <pabloriosmartinez@gmail.com>,
 "Ping-Ke Shih" <pkshih@realtek.com>
Cc: "Kalle Valo" <kvalo@kernel.org>, "Yan-Hsuan Chuang"
 <yhchuang@realtek.com>, linux-wireless@vger.kernel.org,
 stable@vger.kernel.org
In-Reply-To: <CALTviDkHCR6ZP9XfD2prjMPo5uZ1=BRPXY3he83fcVVj5OnDaw@mail.gmail.com>
References: <20261207073351.774514-1-luka.gejak@linux.dev>
 <867332f3-5605-41d0-b9b7-fd2da00357f5@RTKEXHMBS06.realtek.com.tw>
 <CALTviDkHCR6ZP9XfD2prjMPo5uZ1=BRPXY3he83fcVVj5OnDaw@mail.gmail.com>

Hi Pablo,

Thanks for running those tests. The rate does come up beside the router.

On December 9, 2026 7:00:39 PM GMT+01:00, Pablo Mart=C3=ADnez R=C3=ADos
<pabloriosmartinez@gmail.com> wrote:

> I do not know if the TDMA slots upstairs are a cause or just a reaction
> to the low RSSI. If you think it is useful, I can repeat the upstairs
> upload with coex_enable=3D0 (Secure Boot off) on this kernel; just tell
> me. The full log is available if you want it.

With Bluetooth disconnected, the driver turns TDMA off when the signal
is strong and WiFi is busy. That fits what you saw beside the router.
Upstairs, it picked case 7 while busy and case 3 when WiFi looked idle.
Those settings could still affect airtime. Writing 0 to coex_enable
pauses policy updates and can leave the current TDMA case in place.

Would you mind repeating the upstairs upload with Bluetooth as it was,
then blocked with rfkill, then restored? Please leave coexistence enabled
and use the same receiver and upload in all three runs. Could you check
whether coex_info shows "(BT disabled)" and TDMA case 0 during the blocke=
d
run, and send the full log you mentioned?

Best regards,
Luka Gejak
