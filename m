Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104972;
	b=z4ZEEbELXkRh4E+VfevE+B+AvBFcJRUY9RcewrXhkrzcq8vir0RvR7SbuQmzt4GTelHm
	 K07siAm8hKszQhroPMmglENhx30h8hyT+xA8h/S46cTBm68jYPVMltDD5KcptTb1NkTu7
	 8VD7s7tWL9D/5+wBGS/r4IW0zxtuy9mK60+NMQdKZ13Yabm/bt5evV25dG0Vj6+PmxNc2
	 OzALW7jdqQObvNo2tib8iFLZTD+FEgf9adYUjNzlfhuqd5BI63QYeXXUlLVlDdT3ql7zZ
	 UgNuDDdsSLu967uCRlSwv7eqxJo3Rt3tHol0mRV2RvhBZRTD5DmCUFwXZBD1Q9/5obw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104972;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GYIrSBFp8uuJLrPKggopFUWP6VJoSYTx4trURMINqxo=;
	b=ZNFFsTAB2elRTaHwx9tJOHdSSbxq5FfcPRb0DsDxP1Wr51V36TQXrhP9h8APkN5WeJ3/
	 g1fGgVCCWzQMBJxUM/mAm4MDdNxGRPg7vxm7DCrX6NO8UlJCiQQYx3ymDBx8WNdfWuqed
	 1YnY0jP2wlDtwJHXP7Y9duPSh0FJS5aw2eFAZ49hUg6e2AYd0laTv782RHJKsKo5yeCvX
	 sllRggYgVMyk8LxucScQxQBSeGGyZfzjTl42SmBsbveD0PRwZTP/YYO6HSaBwkn14I92j
	 vOVvVbMMlZVxHfB2mW23SHpFTKkBVLqDSlTYFWMUfFzIyjdUjOgbC6Ex6DtrGvEOmiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=araI9p3g;
	arc=none smtp.remote-ip=95.215.58.63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD46606A327
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 06:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD46606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=araI9p3g
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sq8SgrsbH/rGQBUT0JqPe4KcsoG9HqSKvf+j7yapZso=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796104969; v=1; x=1796709769;
 b=araI9p3g1Yyc09im/WVdHG3EtNwsj3WgrBC5PqDFrMyXW0btYDaQ+wGwFD412qpRvQ1go+/T
 dQxb7v0j0uun6R5Bb/xmPCm5yxAha8gBYmdLE83m0IluXrms92vOZU9A1L/D3KqfnXDgi0LEY4n
 +2ASrTfTnPVkOICKdUkXRnL8=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2aeb8e1e8c4dab65;
	Tue, 01 Dec 2026 06:02:49 +0000
X-Mizu-Trace-ID: 2aeb8e1e8c4dab65
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Martin <martin@rfdeck.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 1/2] wifi: rtw88: use the rate, bandwidth and GI of injected frames
Date: Tue,  1 Dec 2026 07:02:47 +0100
Message-ID: <179610495595.388673.1196096326230618192.rtw88-v3-reply-1@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-b4-rtw88-inject-v3-1-d79a5bd7f7b5@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-1-d79a5bd7f7b5@proton.me>
Content-Type: text/plain; charset="us-ascii"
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

Hi Ahmet,

Thanks for the update. One comment below.

On November 30, 2026 11:35:57 PM GMT+03:00, Ahmet Zeren
<niko3x@proton.me> wrote:

[ ... ]
> +	if (rate->flags & IEEE80211_TX_RC_80_MHZ_WIDTH)
> +		pkt_info->bw = RTW_CHANNEL_WIDTH_80;
> +	else if (rate->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
> +		pkt_info->bw = RTW_CHANNEL_WIDTH_40;
> +	else
> +		pkt_info->bw = RTW_CHANNEL_WIDTH_20;

As far as I can see, the mac80211 parser already accepts VHT MCS9 at
20 MHz with one stream. It checks the VHT map, which advertises MCS9
without specifying widths. That combination is invalid in 802.11ac.

Before this patch rtw88 ignored the requested rate. It would now
program that combination as a fixed rate. This seems to be a
preexisting issue that is only now made reachable in rtw88, so I think
the parser check belongs in a separate mac80211 patch. I am fine with
whoever sends it.

Best regards,
Luka Gejak
