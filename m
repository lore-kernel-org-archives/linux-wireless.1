Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331837;
	b=a5D+cdn/YyhXdbSDRHFi2CCOIbEE35da6cuOcp2dWI2i/lTw5OoTucgA+nPxsladQHbg
	 oYIhit/6fAw6vQrIQ16R5lVXk6MHYEwOGMirryvnOH3GL2pB2KV1ES94RgAgtooP40ZO5
	 yWgSay0GQmd+zjsON+hUgitOE9k5mcXODqSlrpYZkuR9OlHt8kcKsiqHYOLW3GOAmHM5p
	 9wMuLs7DOzx/FwI/Ky2vKqMo50j8nLWMnTiypC2rSXG9YfXdaf8YAuaBCZjCt0lGbQ/NP
	 mwoPLPMy0GiofyC5oXOVcQCJ92o+DzL9SXqUxtg6fouWMYKVdmHn9MpfuLqYCjgDlmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331837;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VAM/nz+FjXnfkWOgxA/xiWS8tYlgzFVdgh6laAhes5s=;
	b=xXiQAs56K59+tZMgasQzUSB05NCyXUgg0/vRg5mbrAm0HFLQ3iXnCONJ3ZVFTJmCJtkk
	 ahnS9vVp5rm6aXD1U1wjk0t5XuCgo5+g+TnsrTPkFlGvIqw+69c1/Dffsk6Xrq5x8A2I0
	 jc67Tz8FQklW+Si1Jay/5v0SZGDDb9PtY4Ehkh8QQSjlAgHFqXJhYETTA+PeKa/wM6O+I
	 q7/fNCEd1XVbAm2HCFLk9CZpDhtCUsNmG62LpiY0kLQqaIfL/HPDY8zYyOVLWowX/Qdao
	 xkXAGTyEX8hj3sZf26wS9GwEchno0hdCEOkES+bI5Eao2nzdp/yaKqV9XX8faPuf+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="g/m/ajm5";
	arc=none smtp.remote-ip=91.218.175.138
Received: from mta0.migadu.com (out-138.mta0.migadu.com [91.218.175.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EFE606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 21:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EFE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g/m/ajm5
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kZLMficXZALCcSXjjBHEriizAQiZLqAdG61FwT+0YiE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796331834; v=1; x=1796936634;
 b=g/m/ajm5CK1UHfM7OKb6FqiEgoyPjVf+yUOiYiupYbq+pbak7dm/Z9iUA4NXmSBgAtnp2pVV
 XP2O+eRxxn6f2Jn1+OY0BYG5lfZQLGrfjWNJINoOwCf3MECkSXKx6UOFLCnSorwugTVjbj9z8Pn
 P2POA4fOHlzdXdsuo1StYfGc=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0ed417c66f06d74a;
	Thu, 03 Dec 2026 21:03:53 +0000
X-Mizu-Trace-ID: 0ed417c66f06d74a
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Robert Beckett <bob.beckett@collabora.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Po-Hao Huang <phhuang@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	matthew.leach@collabora.com,
	kernel@collabora.com,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next 2/3] wifi: rtw88: drop hardware-decrypted frames with an implausible CCMP PN
Date: Thu,  3 Dec 2026 22:03:48 +0100
Message-ID: <179633181691.103641.17577380604716783416.rtw88-pn-guard-v1-2-reply@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-bob-rtw-next-pn-guard-v1-2-49f5fb2b7473@collabora.com>
References: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com> <20261203-bob-rtw-next-pn-guard-v1-2-49f5fb2b7473@collabora.com>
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

Hi Bob,

Thanks for putting this together. Two comments below.

On December 3, 2026 8:14:09 PM GMT+00:00, Robert Beckett
<bob.beckett@collabora.com> wrote:

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
> index 45ff18fa8c7b..7fbb110ca1ec 100644
> --- a/drivers/net/wireless/realtek/rtw88/rx.c
> +++ b/drivers/net/wireless/realtek/rtw88/rx.c
> @@ -282,6 +284,124 @@ static bool rtw_rx_ccmp_hdr_valid(struct rtw_rx_pkt_stat *pkt_stat,
> +void rtw_rx_pn_guard_set_key(struct rtw_dev *rtwdev, enum set_key_cmd cmd,
> +			     struct ieee80211_vif *vif,
> +			     struct ieee80211_sta *sta,
> +			     struct ieee80211_key_conf *key)
> +{
> +	int idx = key->flags & IEEE80211_KEY_FLAG_PAIRWISE ?
> +		  RTW_RX_PN_PAIRWISE : RTW_RX_PN_GROUP;
> +	struct rtw_rx_pn_seed *seed = &rtwdev->rx_pn_seed[idx];

[ ... ]

> +	if (cmd == SET_KEY) {
> +		seed->pn = pn;
> +		ether_addr_copy(seed->ta, sta ? sta->addr : vif->bss_conf.bssid);
> +	}
> +	seed->valid = cmd == SET_KEY;
> +	atomic_inc(&rtwdev->rx_pn_guard_gen);

I think this ends up tracking only the most recent client on an rtw88
AP. When a second client gets its key, its address goes into the
pairwise slot, so frames from the first client start skipping the
guard even though its key is still in the CAM.

There can also be two GTKs in the CAM during a rekey, and both would
be checked against the same PN. Could we keep the guard state with
each key?

[ ... ]

> +	for (i = 0; i < RTW_RX_PN_KEYS; i++) {
> +		pg->pn[i] = rtwdev->rx_pn_seed[i].pn;
> +		ether_addr_copy(pg->ta[i], rtwdev->rx_pn_seed[i].ta);
> +		pg->valid[i] = rtwdev->rx_pn_seed[i].valid;
> +		pg->run_len[i] = 0;
> +	}

So if I read it right, a GTK rekey during a long download also takes
the PTK guard back to its starting PN. If the unicast PN has already
moved more than 2^24 past that point, the next valid frames look like
jumps, so the guard can drop the first seven even if they all arrive
in order.

Could we reload just the state for the key that changed?

Best regards,
Luka Gejak
