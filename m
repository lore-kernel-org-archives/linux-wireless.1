Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242614;
	b=R0t0W9D3HEk17U4dep5WPhNwKjP31c4nvvsDqK3ral6k1rC/Q1vKrYEQOzqzALdy8cG0
	 z6LJEjqVQBixokld9kAhh4uHw48t++wehYL6PEsfHSDXm2vTnqHwGt7UTHV+tG43YFs1Q
	 hzStmeqPwXAMmdujb8rjM/vSmqW/qh4PlRMxNiTe1dxtxm7HAO8y58ergak+xO7otZfE3
	 BHFtsnR49xrtkXg4C+qprRT6f2Ziqwx5RRdP4PnncaLov72gEGr5eJ9Tb2AvUzbiaTCZN
	 p/ZWfS2wmen3H7K+sGCJNTw2ne9y5pHF1DQdJnmSbbUM5OGOxaqO45d1ObPLKz+Z31g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=AFSjOwvGJUUgaLVME5/9mcHZtT+QQM7vjdHtsGWjAjI=;
	b=Vnc8z31TCNWVbivvOJOrmjSs8yg33wRsNiySNjoRJBc6D5vYbE+bLdPPoHigRMs2HIxu
	 rW/zZYQQGb9GjDQzRF+4hsS6n8/X8D+IEiH7q4oI73pJhMqfb4qbcUbuvkD2MKM2KUUT9
	 5Zu9VVwsL9DeyyYdCAG/Hm4iI9V3NF9/8xmUcorf81ROq0Jclw+RRMkozgt9UZoP6Vq93
	 64ICAtvcXS18gZgGJNf02JtCwTF879bTiAJf8qo9XtJr3UR6HsL2aFYKmXgqt+ezDJqcL
	 I6rd5g06yEQiYT9TLsOemyhe1gWCSviEcCxfrAAlKl3wDePaveznBRr4ycBWKkhlt2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=en8X6f4v;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32FA606A32D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 10:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=en8X6f4v
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jnwjn0xyqz9Bt0;
	Mon, 14 Dec 2026 11:03:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797242605;
	bh=vTq6kerd77ykCgmlOKu2WH1yv2k/RqPvvYjOtf6INe8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=en8X6f4vpixUo0I5bW6TbjGg2UUUWPyOl/phw2JXNbKPlSO6GUD/cKyiYXwoU42u7
	 ni8x8r+JrTcT81xh3clMg1euMpxbYggUnTiB9zoXFsZoV4UYom6P6Iwq6ig3NFzD98
	 DNYgPcjxSyC1oVCHm4zCu+pKZjRerigOJrHnmWxcF99MzOuiF85s+yWIKjM2Qb5Cyt
	 E6S4TjnZZR2Myri91KSV6+SthOMA81tGEXguYZZ1FQdSeIRTUMwutvmd0JkKGKKK6S
	 VaYirs+2vRz4NJb/Pt1Wvu8k2ZqyCXAtq6iYXx+IiS+CUY2BNb3S4b72wPU1pSkEcl
	 puDclmIxXu11Q==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jnwjn0Cn7z80k8;
	Mon, 14 Dec 2026 11:03:25 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jnwjk66N1z8v55;
	Mon, 14 Dec 2026 11:03:22 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 30EC65F8B0;
	Mon, 14 Dec 2026 11:02:36 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <221b48cb-813b-4deb-8f37-e4d59f31ac25@leemhuis.info>
Date: Mon, 14 Dec 2026 11:02:26 +0100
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
Subject: Re: [BUG] wifi: mac80211: monitor only receives on stale station
 channel
To: Filips R <frfilips@gmail.com>, johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, nbd@nbd.name
References: 
 <CALe-fqjXwDwDmP4aq2WU3wktyOup4bCrj=hiZqDnV9OdmWnddQ@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CALe-fqjXwDwDmP4aq2WU3wktyOup4bCrj=hiZqDnV9OdmWnddQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179724255645.2639487.2772193783121636563@mxe9fb.netcup.net>
X-NC-CID: r51i8fVAI2QbobQiKJhBEUHqFgit8yR7LrBeGDIf9HvqLvap7TE=

On 12/13/26 14:40, Filips R wrote:
> 
> After an interface has been used as a station, switching it to monitor
> mode makes it receive only on the channel it was last associated on.
> On every other channel rx_packets stays at 0, even though the driver
> delivers frames. A new monitor interface on the same phy receives fine.
> Reloading the driver also fixes it because the netdev is recreated.
> I don't know if enabling monitor mode on previously STA-mode interface
> is the idiomatic way (rather than creating a new iface) to use the API,
> but either way I think this is a bug, as the behavior is very confusing.
> 
> I first hit this on an RTL8852BE (rtw89) with 6.18.62, but I remember
> seeing it on different machines with intel be200 as well. It reproduces
> with mac80211_hwsim on 6.18.62 and on current mainline (09a36f3815fa,
> 7.4-rc6), which already includes 6d8a03e39262 ("wifi: mac80211: keep
> the monitor chanreq empty without a channel").

Not my area of expertise (so take this with a grain of salt, as this
might be misleading), but FWIW; two more fixes that reference the
culprit you mentioned have been submitted recently:
https://lore.kernel.org/all/?q=f92e0cf19*

Have you looked closer at them or even tested those to seem if they
might address your problem?

Ciao, Thorsten

> Analysis
> --------
> 
> ieee80211_rx_monitor() skips a monitor sdata whose
> bss_conf.chanreq.oper.chan does not match the frame frequency:
> 
> chandef = &sdata->vif.bss_conf.chanreq.oper;
> if (chandef->chan &&
>    chandef->chan->center_freq != status->freq)
> continue;
> 
> This filter was added in f92e0cf19ae0 ("wifi: mac80211: filter on
> monitor interfaces based on configured channel"). The commit message
> assumes that the field is only set on drivers with NO_VIRTUAL_MONITOR.
> 
> However, bss_conf.chanreq keeps the station channel when the interface
> type changes from managed to monitor. ieee80211_setup_sdata() clears
> sdata->u and deflink.u but not bss_conf.chanreq, and releasing the
> channel context does not clear it either. On drivers without
> NO_VIRTUAL_MONITOR, ieee80211_set_monitor_channel() only updates
> local->monitor_sdata and local->monitor_chanreq, so the user's monitor
> sdata keeps the stale channel and the filter drops everything else.
> 
> On rtw89 I confirmed with a kprobe on ieee80211_rx_list that the driver
> passes frames with the correct status->freq while the monitor netdev
> counts nothing.
> 
> 6d8a03e39262 clears chanreq when an ACTIVE or NO_VIRTUAL_MONITOR monitor
> is stopped and when set_monitor_channel fails, but not on the managed
> to monitor path above.
> 
> ieee80211_reconfig_monitors() (884b6cb34648) also acts on monitors with
> a set chanreq and no chanctx, so I think it could try to use the stale
> channel on resume. I have not tested this.
> 
> Possible fixes (untested, only as pointers): clear bss_conf.chanreq on
> interface type change, and/or only apply the RX filter when the monitor
> sdata actually holds a chanctx. I don't have NO_VIRTUAL_MONITOR hardware
> to test either approach, so I'm not sending a patch.
> 
> Reproducer
> ----------
> 
> Needs mac80211_hwsim, hostapd and iw; run as root. Radios 0 and 1 run
> open APs on channels 1 and 6. Radio 2 monitors, connects as a station
> on channel 1, goes back to monitor and is compared to a fresh monitor
> interface.
> 
> Output on 7.4.0-rc6+ (frames counted over 2 seconds per channel):
> 
>   before association:  wlan2 ch1=19 ch6=20
>   station: Connected to 02:00:00:00:00:00 (on wlan2) SSID: hwsim-ch1
> freq: 2412.0
>   after association:   wlan2 ch1=19 ch6=0
>   fresh monitor iface: hwsimmon ch1=20 ch6=19
>   same radio again:    wlan2 ch6=0
> 
> Script:
> 
> #!/bin/bash
> set -u
> WORK=$(mktemp -d)
> trap 'pkill -F $WORK/ap0.pid; pkill -F $WORK/ap1.pid; sleep 0.5; rmmod
> mac80211_hwsim; rm -rf $WORK' EXIT
> 
> modprobe mac80211_hwsim radios=3 || exit 1
> sleep 1
> ifs=()
> for n in /sys/class/net/*; do
>     [ "$(basename "$(readlink -f $n/device/driver 2>/dev/null)")" =
> mac80211_hwsim ] && ifs+=("$(basename $n)")
> done
> [ ${#ifs[@]} -eq 3 ] || { echo "expected 3 hwsim interfaces, got:
> ${ifs[*]}"; exit 1; }
> AP0=${ifs[0]} AP1=${ifs[1]} IF=${ifs[2]}
> PHY=$(cat /sys/class/net/$IF/phy80211/name)
> 
> ap() { # iface ssid channel
>     printf 'interface=%s\nssid=%s\nchannel=%s\nhw_mode=g\nbeacon_int=100\n'
> $1 $2 $3 > $WORK/$1.conf
>     hostapd -B -P $WORK/$4.pid $WORK/$1.conf > $WORK/$4.log || { cat
> $WORK/$4.log; exit 1; }
> }
> ap $AP0 hwsim-ch1 1 ap0
> ap $AP1 hwsim-ch6 6 ap1
> sleep 2
> 
> rx() { cat /sys/class/net/$1/statistics/rx_packets; }
> count() { # iface chan
>     iw dev $1 set channel $2
>     local a; a=$(rx $1); sleep 2; echo $(($(rx $1) - a))
> }
> mon() {
>     ip link set $IF down
>     iw dev $IF set type monitor
>     ip link set $IF up
> }
> 
> echo "kernel $(uname -r), test iface $IF ($PHY)"
> mon
> echo "before association:  $IF ch1=$(count $IF 1) ch6=$(count $IF 6)"
> 
> ip link set $IF down
> iw dev $IF set type managed
> ip link set $IF up
> for try in 1 2 3; do
>     iw dev $IF connect hwsim-ch1 2412
>     for t in $(seq 1 40); do iw dev $IF link | grep -q Connected &&
> break 2; sleep 0.25; done
> done
> echo "station: $(iw dev $IF link | grep -E 'Connected|SSID|freq' | tr
> -s '\t\n' ' ')"
> iw dev $IF disconnect
> mon
> echo "after association:   $IF ch1=$(count $IF 1) ch6=$(count $IF 6)"
> 
> iw phy $PHY interface add hwsimmon type monitor
> ip link set hwsimmon up
> echo "fresh monitor iface: hwsimmon ch1=$(count hwsimmon 1)
> ch6=$(count hwsimmon 6)"
> echo "same radio again:    $IF ch6=$(count $IF 6)"
> iw dev hwsimmon del
> 
> 
> Workaround: use a separately created monitor interface
> (iw phy <phy> interface add mon0 type monitor) instead of changing the
> type of an interface that was used as a station.
> 
> This is a regression from f92e0cf19ae0 (v6.13). With the reproducer
> in qemu, its parent 342afe693ee7 receives ch6=19 after
> association, and f92e0cf19ae0 itself gives ch6=0.
> 
> #regzbot introduced: f92e0cf19ae0
> 
> Best regards,
> Filips

