Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527075;
	b=RgLR364pHID2Y1sdjlb2tm9VCQXlqgu1P0+nimJINs9Qb3X4AWdwl1t+5Ny66K7rslMi
	 U8oplNXjQShgCk0WF7TZX8HfOvvkG+ThBRZt4Gzb6lUW/gzemLKPTRlqTv1D8b9jWwrPN
	 1yxQqerQ0wnN8xCOMDDz9vOYQ3UKhenl1Nxh2S8htPqyEtrVsiJMy9Y4/ICMkhTbbH+lm
	 uJERO6m4wgAhdR0++tQRUlauy94ffFWLiKDoxjQ0hOHaYpbTlCMDLra7X/6hf6oePLYoX
	 p8UdRBE3sOzX6Li++boHjcL+2TQ1uLqrXHYZ8MJB4OQDIkhRzJ+bUwkgYAymC5HgMMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527075;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4RXKxdof/AAKMPe9V2WYMEtt33DacTZLVkwxx2Ca7ms=;
	b=XsvuV0eTpVA8Chn9IyQCIInKALMosbFrMTGAwFnsg+X/j/Mo3mRXHtemBi02oA8iLkpK
	 lRXgI0RSp9qU3sQj/nJhD+o325+uQquR+NA9KiECB9bk1W7Anbg8e+J+PUXKaiCudFwYY
	 k3LlHpgi9hubkz6/gAhcdKEj/27Lt1u9UgvgOkhy1mEV4+t2I8h8L1AGT3t4l+XZbFKu8
	 TwAi3ChTvSrGJ8ZNWUZD+WtlZuydlk5jziHWHXfPCWOw6tbD+HTd3Ka9tTnimcvH0d9AO
	 fVcpX0IsIPALlhy5ZNrOJ1f8Mtb/+Gnc/nfdfGoknrfRwg8aDo6WKWoE7uQySxViO5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nR2Y2V7X;
	arc=none smtp.remote-ip=95.215.58.107
Received: from out-107.mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D01606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 06:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nR2Y2V7X
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ltqr76eFkWXvvrKymNElE4MyW/6xqBmUR7c+aRALm+8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798527071; v=1; x=1799131871;
 b=nR2Y2V7XPB9i4eEIEQ4UKpRx65yJzcZV0Mw1JJG1q7VwYXZGEWkxZA8LfqNqDrojXLQZuvTM
 q4MIAgm3wBaB0WLA3PUnujgT+M/J+zcC01wR2H9HUHZLQ7Th3sukhRP86xxr5AWdBKLmsvsGMJc
 unmk5z5VKAKzgzTN8XGfdvKI=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 75cded384687b192;
	Tue, 29 Dec 2026 06:51:11 +0000
X-Mizu-Trace-ID: 75cded384687b192
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 07:51:08 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ziyu Zhang <ziyuzhang201@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: Yan-Hsuan Chuang <yhchuang@realtek.com>, Kalle Valo <kvalo@kernel.org>,
 Chin-Yen Lee <timlee@realtek.com>, linux-kernel@vger.kernel.org,
 baijiaju1990@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_wifi=3A_rtw88=3A_Fix_deadlock_b?=
 =?US-ASCII?Q?etween_WoWLAN_suspend_and_watchdog_work?=
In-Reply-To: <20261229043156.30866-1-ziyuzhang201@gmail.com>
References: <20261229043156.30866-1-ziyuzhang201@gmail.com>
Message-ID: <0A77795E-8196-4E19-9F24-86134F13EBB6@linux.dev>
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

On December 29, 2026 5:31:56 AM GMT+01:00, Ziyu Zhang
<ziyuzhang201@gmail.com> wrote:
>rtw_ops_suspend() holds rtwdev->mutex across rtw_wow_suspend() ->
>rtw_wow_leave_ps() -> rtw_wow_leave_linked_ps(), which calls
>cancel_delayed_work_sync(&rtwdev->watch_dog_work). Because
>rtw_watch_dog_work() acquires rtwdev->mutex, an AB-BA deadlock occurs if
>the watchdog timer fires concurrently with suspend:
>
>  rtw_ops_suspend()                    rtw_watch_dog_work()
>  -----------------                    --------------------
>  mutex_lock(&rtwdev->mutex)
>  rtw_wow_leave_linked_ps()
>    cancel_delayed_work_sync(wd)       mutex_lock(&rtwdev->mutex)
>
>Cancel rtwdev->watch_dog_work before acquiring rtwdev->mutex in
>rtw_ops_suspend() and remove the cancellation from
>rtw_wow_leave_linked_ps(). Outside of self-rearming (which
>cancel_delayed_work_sync() stops), watch_dog_work is only queued from
>rtw_core_start() and rtw_wow_resume_trx(), both serialized with suspend by
>mac80211. If WoWLAN suspend fails, mac80211 falls back to drv_stop() and
>later restarts the device on resume.
>
>Fixes: 44bc17f7f5b3 ("rtw88: support wowlan feature for 8822c")

Cc: stable@vger.kernel.org

>Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
