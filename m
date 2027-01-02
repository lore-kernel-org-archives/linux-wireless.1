Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882033;
	b=0ABgk6+kH4DIJvq07xTbvWoWIA8LD8XFlDemuI11/paDhkh+fEZoxbqu3/tOZ6GSrJTp
	 Rfdp1IakjpuZpBW5egs6HI51leuk2LyvgNxiFbenSf1Nrc9gjJRA03zwSxBGFfiRR9D1M
	 TOtsSBsqaivzgPyWA+kzJMrnIRGzMEfJqbiZ52jr+8NV40eArtZDWhAUGJ/13cUP1UWrM
	 EAz7e8FZC4XXoTIpDHYSZD8dw+FfwXsXRqA7mkDBYuZPt1jKTp2Ih1UWyC0usVDf/zpPc
	 t3t1J93ioLhchl89Hp7RJgcWyoJTq5KmdSty8ebppIidvv8spsBm4Sbd45LE1ct+fng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cfd6H2VmTVqD3zl+bnBJE3qrb10uBBETw5PhZI84qoA=;
	b=ZkN6Z93DDnkC8srxzQnZmZm23H89DRAINqN026W4I5zQL/JRYgZ/l9wCWoL0zB60edtS
	 ksv0mkfWUP+qVjH8fNBMBNPjYDwC9cbdX/dAN0PXwjpqs8JTATATNSew62V1191/0xqwe
	 tLqRtmlNdBB7XMbRh9S3zS7dZZfrctgBiEyFSiw7hGy9WcXaDZBws/xQo9+8sbRcFxPcZ
	 IgbGw/0jLr9FhMR/56OF/6oV2t2nuDBDxv5OTwFbnKmJNQnLcE+iFTmRoiX+OvZXy4okD
	 6mtEfZQiEgMzJ4i0ZRZTSKRbalC+ZpX04AAlzgVBDsUOfaKZhIBtXaLiUI06J97mgVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=hrU6WOI2;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD72C606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 09:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD72C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=hrU6WOI2
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 244D6240101
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 10:27:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798882031;
	bh=Cfd6H2VmTVqD3zl+bnBJE3qrb10uBBETw5PhZI84qoA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=hrU6WOI2mGYZp/9wVcIm7SVymr2m2m8NIp8DZIupbUmfUMw/O8isulYGeECTe/UvL
	 Xna3xHq1AMeCw+xwcy0cn2nQcDHXGO+NnS+bcaWLB7zQwZKhGmnfpR1kexK1qr+p/D
	 RZM8nHvst7QJEVKBHQBh8/lEKdTOswh4l5T5yGjIa1DP1O4PIwWd9QaemrYlFlocjs
	 79qGXPLCgSmRt16ppU+Nu9/RBTHv7qe0wxuH3L5I7hWgSRZj/ZogOZlu6+b8Yq1yGJ
	 Gk74Lg8RbgCajbb+3NUs7muVGdWOF9r9cLRfNqoy2yMECY02lrbElHrSU3DUnnUiUD
	 WN3veDExeZF/Q==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1b173362z6tsb;
	Sat,  2 Jan 2027 10:27:06 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	linux-wireless@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>
Subject: Re: [PATCH wireless] wifi: ath9k: Avoid sleeping ath_cancel_work() in offchannel timer
Date: Sat, 02 Jan 2027 09:27:07 +0000
Message-ID: <20270102092701.2548366-1-nick.hainke@posteo.de>
In-Reply-To: <20261217075013.2042466-1-runyu.xiao@seu.edu.cn>
References: <20261217075013.2042466-1-runyu.xiao@seu.edu.cn>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I ran this on hardware, as the QEMU test did not cover that: an AR9280
as a station with use_chanctx=1, ath-next (6c17058df513), lockdep and
DEBUG_ATOMIC_SLEEP, with and without the patch.

Without the patch every remain-on-channel period that ends on an idle
interface gives, 14 of 14 times:

  BUG: sleeping function called from invalid context at kernel/workqueue.c:4766
   cancel_work_sync+0x54/0x80
   ath_cancel_work+0x19/0x70 [ath9k]
   ath_roc_complete+0xa3/0xf0 [ath9k]
   call_timer_fn+0xa4/0x270

With the patch there is none in 14 periods, and ath_cancel_work() runs
once per period from the chanctx work. Scans between the periods,
three aborted scans and five periods while associated behave as
before, and lockdep reports nothing new.

Not covered: a cancelled period, more than one interface or channel
context, AP mode.

Tested-by: Nick Hainke <nick.hainke@posteo.de>
