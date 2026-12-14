Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265419;
	b=ui0yM5TEj+e0movgOgkxzPTvFjIKdxVIYEjanc9rlxX5DxZo2d+5TTmi2IasVzYaQT0h
	 ipjT495fkh9UwWsVFo/PVnsQQXyGkcTYEGi9U/YaxdSdI3a+xHZ6nLWG3QpUgeT+z1lLK
	 Yas8aWTc6+NtsCPfUyu43mNKWk+wLSLJkNt6S9HKOJP6etxx41GNLoM+x5j6UJBmaOoFU
	 Xl2Lk99HYwIN/Wc8m9HWY4bEYWlo6SPRQsQPY/u+IBB8K0eFQd1RjFiyKj3bZ0qIentNK
	 7UIRgtD2JupePdiIM9oj65EU+9XybMrroeiDIsjMypgWHKEgJSjJFoi+3qVdvvwecAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265419;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/TDSw9FpugQoj6uI79wokDv7+3BcS343UVYKttJtCVw=;
	b=biWro0imhWdsXffradw1lgyppUjenXIP7cF+zKnxNRQFS/7xyVRTdRKl6EZDRZIPeJTj
	 gCqV7V4a8Pt21KmgD3SrleBmWegUgUxAVKEBj7ALZ0ffu4XIoZ90M4va5oqIY2raJE3ir
	 v4IiJppS5Ijr/9wHea10rtdDFEEU1REwGE0eWVtEXQOZzuwU0CnhWyeq0qF3SUbU93aUX
	 xLjGQbCGnuRx1h7h1chZiID2lc2wOd5vG3UxwECgpE4w1jqIFh0pJQX02G2XKnQNj1H2P
	 clGM9nPzxgeHZz9lTzofZW9vk3sTqHnQx2Txsc6NQ4CZetk+Gpw2wnZDi/G6nFr6ZUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=YqNo3JAM;
	arc=none smtp.remote-ip=31.44.14.20
Received: from forward504d.mail.yandex.net (forward504d.mail.yandex.net [31.44.14.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CA8606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 16:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=YqNo3JAM
Received: from mail-nwsmtp-smtp-production-main-39 (mail-nwsmtp-smtp-production-main-39.yp-c.yandex.net)
	by forward504d.mail.yandex.net (postfix) with ESMTPS id 5CE2A1003AE;
	Mon, 14 Dec 2026 19:23:27 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-39 with ESMTPSA id MNasbR6b3Cg0-HKFtnMaZ;
	Mon, 14 Dec 2026 19:23:25 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797265405; bh=/TDSw9FpugQoj6uI79wokDv7+3BcS343UVYKttJtCVw=;
	h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
	b=YqNo3JAM5VF9teclXUyKFGSAsQ8Hd2uXBfpiZE+Ohthheb97dO7KcpFn13K0iIUJI
	 UFvfgpPcP2b/hyJAnApzSeDKF3CGXEAV9qTOpvvHazZ+hr/7snGVDCcWxc25l0Bwzl
	 PQU96NZrEeylKgJTgnWkr6H5d95itUx7J/FrWem8=
Authentication-Results: mail-nwsmtp-smtp-production-main-39; dkim=pass header.i=@yandex.ru
Message-ID: <3c1abfb1-705e-46dc-8034-cc03b6bd214e@yandex.ru>
Date: Mon, 14 Dec 2026 19:23:22 +0300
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
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
 Kalle Valo <kvalo@kernel.org>, Navid Emamdoost <navid.emamdoost@gmail.com>,
 Qiujun Huang <hqjagain@gmail.com>, linux-wireless@vger.kernel.org,
 lvc-project@linuxtesting.org, mehmet.fide@screeningeagle.com,
 Zhang Yunfei <zhangyunfei1@kylinos.cn>
References: <20261207101110.3541448-1-mehmet.fide@gmail.com>
Content-Language: en-US
From: Dmitry Antipov <dmantipov@yandex.ru>
In-Reply-To: <20261207101110.3541448-1-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 1:11 PM, Mehmet Fide wrote:

> Do you have the reproducer? 

Yes. Unfortunately it's syzlang-only so you have to run it with 'syz-execprog -repeat=0 repro-ath9k.syz' or so:

# {Threaded:true Repeat:true RepeatTimes:0 Procs:1 Slowdown:1 Sandbox:none SandboxArg:0 Leak:true NetInjection:true NetDevices:true NetReset:true Cgroups:true BinfmtMisc:true CloseFDs:true KCSAN:false DevlinkPCI:false NicVF:false USB:true VhciInjection:true Wifi:true IEEE802154:true Sysctl:true Swap:true UseTmpDir:true HandleSegv:true Trace:false CallComments:true LegacyOptions:{Collide:false Fault:false FaultCall:0 FaultNth:0}}
r0 = syz_usb_connect_ath9k(0x3, 0x5a, &(0x7f0000009e00)={{0x12, 0x1, 0x200, 0xff, 0xff, 0xff, 0x40, 0xcf3, 0x9271, 0x108, 0x1, 0x2, 0x3, 0x1, [{{0x9, 0x2, 0x48}}]}}, 0x0)
syz_usb_ep_write$ath9k_ep2(r0, 0x83, 0x10, &(0x7f0000009e80)=@ready={0x0, 0x0, 0x8, "6e83f06c", {0x1, 0x400, 0x3, 0x7, 0x7}})
syz_usb_ep_write$ath9k_ep2(r0, 0x83, 0x12, &(0x7f0000009ec0)=@conn_svc_rsp={0x0, 0x0, 0xa, "ac8522ea", {0x3, 0x0, 0x0, 0x7, 0xfff7, 0x7, 0x9}}) (async, rerun: 64)
syz_usb_ep_write$ath9k_ep2(r0, 0x83, 0x12, &(0x7f0000009f80)=@conn_svc_rsp={0x0, 0x0, 0xa, "eeab2799", {0x3, 0x0, 0x0, 0xd, 0x400, 0x2d, 0x7}})

I realize that syzkaller may hit something very weird and unlikely possible on a real hardware, but it would be
helpful to have an explanation why this is not possible (or at least doesn't worth trying to fix) in practice.

Dmitry

