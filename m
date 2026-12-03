Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282314;
	b=ghNRtp8JWbkWkP+e3+Ojymt2W4xQe3uTy1Q6JUuB504smancx1Xppp7Q+etyZl8GL1M9
	 UpDD+1YtXeN7tsLa3w8+nzq+G+VL3ZelzNXJVk+23IMLkDyvLuTfMZD5B52ybx0NEOmag
	 hj4lN6JdmUEC3PL0j6cZL8efmvR79l9wJVWCNcQEDhCsOCQ6rkP7FbA4h98QryrBfWgvT
	 CbWInFhGQQX2BB9Ys/bY98EpzNe2qU3BQVm3aiE3bMpMeZIXpg3xF4bekqCxXmYipPu2I
	 ftJWZNkPxIdSNbvTaEu1PDuhMFZLCjLtfFN1FOxOzprhaFMUX0hUUGK3FmA69pC1EPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282314;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=CuLW5aOcjCCq7pWH6rBQxge28RYTNn9QiKQ/Dwr+qMY=;
	b=rjIP8Fdl7/JK7hseeWiUy4banGMSbwrjPb3p9GxoJT4Lg6aQ+zcElwPok8MBF5Uy5Z/7
	 5gGiPoFiLz75Cf7TuOV/7Ic7l4ELoYHtSCZV+5nwjBoi3vq5mikoEksWuHdrLIwMK1jvO
	 usf4Qg/3f3qoviAIZI2bbpoHrPgWTA6vik2g5PNroQNXUei4HxvMk7SIWcMfz33BGexgc
	 Uy4Ho/4p3FHHvHgQUqAmLLyccIPulMVgVzm3yKXQU3SIVDjuKEVB4sGVqwMgHb1e1qZ04
	 H9lhGUly/1iq5Iyt6wVILXn12YAfFwG0K7lQwdErT0wSpSo+2pt9Ul2lHb5PtaJdVTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=LMvgOY1+;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B059606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 07:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B059606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=LMvgOY1+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=CuLW5aOcjCCq7pWH6rBQxge28RYTNn9QiKQ/Dwr+qMY=; b=LMvgOY
	1+YczLyDPp8FKxkvILTW2Wma+QWkAqdJ22LhXE3yyrk4gq3cXNPLPwMi6Dq6RZwZM+IDPYgBJGwt6
	hM3zlnCaD0tpmR/HE+NFBI5p0riYkleVFVHOvOz0O2i7GiWMv4bcHgvTHKnBU5yJFK3rZoUaJ9le4
	46oGYRlj0ZvD+T4N32tt25raIljY/eMHrM4z99U33CJoHCPgABRVYyNS4ocwGJvoOegBsveKH9HQ4
	Zm9DEwJuyqhqKUqNlv2ZYWms69Pnaf9zEuB5S8RWx5MQJomTK5air4ocbZVpOcoev5Wmzhpz4WK89
	z7ZcML9A9LqyUwpYCe9aGHdNYo0A==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xZ15M-000Mk3-1R;
	Thu, 03 Dec 2026 08:18:32 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xZ15M-000JAn-0a;
	Thu, 03 Dec 2026 08:18:32 +0100
Date: Thu, 03 Dec 2026 08:18:31 +0100
Message-ID: <20261203081831.Horde.F65-ziX-SUQdZucUPml6WNf@mail.your-server.de>
From: martin@rfdeck.de
To: Luka Gejak <luka.gejak@linux.dev>
Cc: pkshih@realtek.com, rtl8821cerfe2@gmail.com,
 linux-wireless@vger.kernel.org
Subject: Re: wifi: rtw88: usb: no TX on 5 GHz after setting up a monitor
 interface again on the same frequency
References: <20261201205032.Horde.Z7ChCCtVnG0Kme7KFHo6v7B@mail.your-server.de>
 <20261201205613.Horde.pRuXRuI7Dvp2KV59MQlefRO@mail.your-server.de>
 <179622265572.165282.15430457657292015392.rtw88-monitor-reopen@linux.dev>
In-Reply-To: <179622265572.165282.15430457657292015392.rtw88-monitor-reopen@linux.dev>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.7/28199/Wed Dec  2 07:27:10 2026)

Luka Gejak <luka.gejak@linux.dev> wrote:
> Could you try adding this at the end of the local->emulate_chanctx block
> in ieee80211_hw_conf_init()?
>
> 	changed |= IEEE80211_CONF_CHANGE_CHANNEL;
>
> This restored the channel update in mac80211_hwsim. With stock rtw88,
> could you check TX on both adapters and beacon RX on the RTL8814AU
> after the second setup at 5180 MHz and 80 MHz width, before retuning?

Hi Luka,

That works. With your change in mac80211 and stock rtw88 (Ubuntu
7.0.0-43), the first drv_config after the second drv_start now has a
mask of 0xffffffdd instead of 0xffffff9d, so CHANNEL is set. After the
second setup on 5180 MHz at 80 MHz width, before any retuning:
- The RTL8814AU receives 1113 beacons in 30 s (1157 on the first
   setup, 0 without the change).
- The RTL8814AU and the RTL8812AU both inject 50 of 50 frames.
- The RTL8814AU register values match the first setup.

A second setup on 5200 MHz behaves the same. No new messages in dmesg,
and the other wireless drivers on the box (mt7921u, iwlwifi, ath9k_htc
and the other rtw88 chips) work normally with the modified mac80211.

Ping-Ke pointed to the rtw89 fix for non-chanctx devices
(e07c9af7bbc8). The same check in rtw_ops_config() also fixes it with
stock mac80211; details are in the v3 thread. So the fix can go into
either rtw88 or mac80211. I leave it to you and Ping-Ke which one you
prefer.

Martin

