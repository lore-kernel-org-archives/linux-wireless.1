Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316538;
	b=s2bVmmMABYLX7Q7H8fxyXB4q5nebSEI7jc29XZMVWK77d7sJd5rwS6Y6SHEEiipdn/qZ
	 oW+FxUgp7GQBHKltFm2VUcqTigv0BYniOP+IZG/oiRTBAu6R9P+IocYRCYernQUOQCbDb
	 RFu0ppTlXcvnN//pSFhIlIh8CiT0oDUcL+ibG3I69fCL1avlG465C+MxW5+k6z91IQkop
	 2kkqiGtPW6WpQKK9+Fc0v/UhvxRPZusfQsJGLaFFgD7RbQvWtid9Nde7c8lD5Kjl+yaFs
	 m7bmvG64O0L2u4sZjiS6CMj/UJcVz2rt5+qsDcax51TJMEHmMCY7fuJmMNGGMlS4zvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316538;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jzON3uRKi4CeYXMAJs8mDK6q8d8VUVYUrV7HAhiZmPo=;
	b=2d29Nxx50Iw7F83lL3PcHuFLk694zinJ32TlQmAq6gm3ooKoQFaymPct4KGkGaLqhGeB
	 sORpRpNNTHMdy604KYWWv0wDpIASQp30h5mH3+qfHTc3xkaP/u0I9wZzsHI8xYaZZRw3P
	 nqwcOED99m2wtPW/dHm6GRgB5/L0/qIoJ9VoEkWAsZEzLEILNjs4PVAC6rZXwX4nF9nqk
	 aOnD9L88TmUVoFI9RkuQ9aokpG3fDSOTVGmLz1LFFpCfL4PbDSurwEda+BYWwXvp7/fQJ
	 QiPFR3U4zkp6fxc/82O4piEpG0LCwd2oFQYwNCEc5lBQfyX5yeYuYKd3wSx8caEREPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jbd9qXVV;
	arc=none smtp.remote-ip=95.215.58.60
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544A4606A68C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 16:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544A4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jbd9qXVV
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jzON3uRKi4CeYXMAJs8mDK6q8d8VUVYUrV7HAhiZmPo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316535; v=1; x=1796921335;
 b=jbd9qXVVySCB66W7X7RJm0BVX0ECrftSDUoTXfSXdpoJF4CzD3RiwKcHXej5Nh5vP8ttczao
 WN9A+qgmpvrm9xgEbcV+SV8e31XsA2U7D/8bvMBOo2VnZZc2Td3QSc9/9aKJi8ztFl6pbp9o6iu
 EVNleEAtxc+8ttvHr0wdsT9g=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 66c7f9e1a604e007;
	Thu, 03 Dec 2026 16:48:55 +0000
X-Mizu-Trace-ID: 66c7f9e1a604e007
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Jie Feng <hjf3108@gmail.com>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH RFT] wifi: rtw88: usb: use a threaded NAPI and GRO for RX
Date: Thu,  3 Dec 2026 17:48:54 +0100
Message-ID: <20261203164854.133149-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSWYc5Qx3w8Urzn16OCe0E0QioY31t0Z0FizU6j2aoNj+A@mail.gmail.com>
References: <CABOQOSWYc5Qx3w8Urzn16OCe0E0QioY31t0Z0FizU6j2aoNj+A@mail.gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jie Feng,

Thanks for explaining. One thought on the shared queue below.

On December 3, 2026 11:56:11 PM GMT+08:00, Jie Feng
<hjf3108@gmail.com> wrote:

[ ... ]

> That would be a bigger change, possibly to move both TX and RX status
> handling into the napi thread and put both in a queue.

The power save poll response gets its status through
rtw_tx_report_tx_status() when the firmware report comes in. Could we
feed the shared queue from there as well as from USB TX completion?
The C2H handler takes rtwdev->mutex, so I'd keep it on the workqueue
and pass just the finished TX status to NAPI.

Best regards,
Luka Gejak
