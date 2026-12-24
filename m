Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133088;
	b=UIlcXWhkFd8C5ycgMWg12kxb6J70Phq5q/8Ca4L2VpQvh7qxB0OzskBsHht+/OWOnF1F
	 tWJ1Mj4KYramqC5NloTbNr3lemR4uKM3A8M+3bqWILHWnnci+8HIUiYNIvQLTbvc2L0JY
	 rwi6OQHk9eeB7lCZFzlDZzecj0xlC+rTzvZsQhJk/nljMIZMJ1sR8VssgNVO4khIEYztA
	 4tUOyNeb2A0/98N+Yb7/uPL0+NRTb8CfwhFsakCr4SwVPySJNiG60oe4K3xrk/QnWhgxC
	 8JA5wRNGbE8wF0C+ZB3klvKjGrPU8JWvM3xrB+mRV7Hxb12sPHpdl76ar9kZG/OWYLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133088;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8NuFm4cq45QcFhFcZW5D/sI7/C/viEVX+IRDWKv4OG8=;
	b=oW179OfR+/KTFHUo+vuuC0FWeV/ZJi9YDL0vSkTNy0pI0k6ywwe8TgfUGmmYbdg/wpvX
	 xZhXmPEm/+TTTae8LqcSCUfdjKyWhTRGdeGM4uqzdtjDVdvjLhCf9OZVS0APakynBgaFk
	 CsrB10B0Hl8WT0gr3e3fJRViROUHlDmOAxyh9B8h7ncoojSLqUDv4pwdJYwbQsVimquM4
	 gesGsBDmtOaexJM7n/CPz10uzbU+yR8yJ3ADvl6IGD93/ViO4lwtMW37UhL/HzAEfzKk7
	 joa8dGacIg2X+mepDasktkuu4osa1EqCCVthgN1Q7qxNzGVwxA5fEQdUmDyl1Zg/dLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b4DKC8fb;
	arc=none smtp.remote-ip=91.218.175.124
Received: from out-124.mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA04606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 17:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b4DKC8fb
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nbTr1MGKRiWqtjS32zMbo2iRZCblHMPnUytphck41eg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798133084; v=1; x=1798737884;
 b=b4DKC8fbcbBvXhhH8bD1qbyrw3/AcoILj8UXGJ8zZIHUOnTo6CFLskWP6sRXU+4qDmr2cwRk
 TBF9THaaNFOEA6Hhmi+VCit/jK48AdNPGP4HD39aOHQ/t9dFG6pLWknkrLCGqSwzRhHNIaLD7rx
 RaFw8n2yoESqhlbXlXKqfUZo=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8d898fffd37688f9;
	Thu, 24 Dec 2026 17:24:44 +0000
X-Mizu-Trace-ID: 8d898fffd37688f9
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v6 06/13] wifi: rtw88: sdio: implement flush_queues HCI callback
Date: Thu, 24 Dec 2026 18:24:41 +0100
Message-ID: <179813306907.177327.6678896391992604290@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a298d11909-3a7f11cf-a129-4d9e-b907-ff3e3decd788-000000@email.amazonses.com>
References: <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com> <010001a298d11909-3a7f11cf-a129-4d9e-b907-ff3e3decd788-000000@email.amazonses.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Hi Alex,

Thanks for adding the flush callback. Two comments below.

On December 21, 2026 1:36:09 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +		for (q = 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
> +			if ((sdio_queues & BIT(q)) &&
> +			    !skb_queue_empty(&rtwsdio->tx_queue[q])) {
> +				pending = true;
> +				break;
> +			}
> +		}
> +		if (!pending)
> +			return;

As far as I can see, rtw_sdio_process_tx_queue() removes the skb before
checking credits and writing it. If the worker has taken the last frame,
this can return while that frame is still waiting to reach the hardware.
The MAC flush can then see idle page counters before the worker writes it.

For a software scan, that lets the channel change while the worker still
holds a frame for the operating channel. I think the empty queue check
also needs to wait for the active worker and recheck the queues, including
frames it puts back after a credit shortage.

[ ... ]

> +		flush_delayed_work(&rtwsdio->tx_handler_data->work);
> +
> +		if (time_after_eq(jiffies, deadline)) {
> +			rtw_warn(rtwdev, "failed to flush sdio tx queues\n");
> +			return;
> +		}

What keeps the remaining frames from being sent after this return? On a
page or OQT shortage the worker puts the skb back and schedules a retry.
The timeout leaves both in place, so the caller can switch channels or
clear a key before that retry sends the frame. The following MAC flush
only checks hardware counters and cannot drain the software queues.

Can we handle expiry so that the outstanding work cannot cross the channel
or key change?

Also, flush_delayed_work() itself can wait through the RTL8723BS OQT poll,
which has a one second timeout, so the deadline checked afterwards does
not bound this wait to 100 ms.

Best regards,
Luka Gejak
