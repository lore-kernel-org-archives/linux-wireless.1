Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124821;
	b=CpzfGCWQ9HpytyM/U/kepvoEaaIkv4OlksRwPdIUrKxHkYiPISlsEux9XdR4J8g454hH
	 wLe+GI08gZVEAh4YnxYsVeGzu8dhICoBNBMx8L3nUhsafk/ip03maJ43T0Ftn6k7cEHM+
	 VAgDgq8Z8R82xLB5baN8iNUbGixM1hnBWjxpnK8X6FfoIIMYTiGXcwB+F1GLAv4IYPMdY
	 6cRW2/Q6PGkMLx4eydS0bAeDJ0YbGydLQkDLmXO8dJ9o9W/tMe6RxT8ZfEzKAhF4/LNHx
	 VuqSkBXJCdn9978c0WN5GC3KryjqP4jgNHLaUxDBUWTmlylK7dG9YfPoyfZ7YBNV73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuOdEzqGDMcDfK+y0qM0OI0AER1QTmkQxgQ9ME+JiTY=;
	b=FEgMKahkMl6pPGhA3lRqfxAu20X1Ayw6UBC7GpcnedDL+Szyb8Wp9dch3YgnXpxiiM4b
	 Y4MolVqb4ZE6qnG/q9g+njxeptNm/BPe7ZK5GN+lT0byETJHU9tl3Ve5n40q+ziYW063e
	 CFj2G5fpFjdroGjFQe6TVmbpxJqJHoxszJZA6IGkOtQaDtIhkH0mD9PMVHSzMk/NzBu6b
	 q9jzRSpVXL1WOgUQ7R1f2LDjHJrI1TT6sTK6CtmHsC3sCNbBGGx44ruIUEdmf41Eg0vkr
	 XbjqhgEqn0GYjKyYe9KypQdTF5Ca2UWrBEeKWAkxdP3ixW7UBI4SrT67G/kAGUMPxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU2Jnfsw;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EBD606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 11:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32EBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU2Jnfsw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so86279855e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 03:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124819; x=1796729619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SuOdEzqGDMcDfK+y0qM0OI0AER1QTmkQxgQ9ME+JiTY=;
        b=UU2JnfswfLmZvZfyjJHXuJJhjW4NQmlATeTKr8olfS8A6sVKExyyR/3u9/uhLBtdTq
         lMtiUp3OBapKU+27Oue5AMr3JcGI30IK8KJdUg0btHwCVnEFkHGjt2xV8LRkquRi/xib
         efMXBu7ez1XNIJjTfG7oqDB/ZJ9inT3Xw4UsHehG3aC0S/oBjMGVV8qo8PECeX+eyYbE
         xmDJA5uMZbH8n+8qQO5Qdb6bKlHJuH6krdI8cIPGh7dFZYI3g8DY6cktxndfPcquRNuD
         mTznx4E8d+FapSn/CJK54hflL8LoKDHkgO7qS0NSEjJ0y4cIHyLDOmZ0zfs4jQo0ispO
         vXYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124819; x=1796729619;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SuOdEzqGDMcDfK+y0qM0OI0AER1QTmkQxgQ9ME+JiTY=;
        b=VNXC1QaISDs2oVGuTRLCHeM2ULYHCP7mbX6/4flr6PByMu+fPnLoxfMMNLpYyUE+yu
         O0UOee2pnnGa4mlgWRluXUxBbreOJKMXf0JCfasKdQ+NRPmkWHTWkpO3HkkEz0NxE/tC
         kxC4qeVwAwoNPLCrQPyjp0hXMXFz9hbxRqNLuV9WXFR4Fd6g8a6ZDlMRTbuDYQtiHlmW
         p06H6QchUIjHv/KzTv9CCMjlted9QMBmlo73JiIg8VnCNKZd78MbD8dtY2Ij8YTVgOAq
         RelJ14ZsppZfSZyhCMkY1uY02JwlciNdayoA1n7pjdIbe0tVIHazqK/6+wzEAGCfQbCA
         3YDA==
X-Gm-Message-State: APuU4Z80wKG1ikHXHG7YHhn3WK5S6wmZbwYai44WuxCicVuzFOAOEGNg
	Z8+q3lkhBsMXv/34YM5PdRcKbsgKi77D2nMzSnJn18SVEuJtAoMvKqDvxOvSvA==
X-Gm-Gg: AZFdTZf67o/AnQwjejlbO9fsHKX+N66VqBB63LBOmb6DzV8zlMIpHgSnfRBulabHiSb
	zvzEIeSzZ7DoP+OneDxJ+H8Va1UziX4PJ41KD5+XNcljFT4WkEMSnN4k9pYr9RELpcmk6Tehgop
	2jtRK3SY2w3Ru79ELEkM4f0DJ0EoIRNKmVe+5HUHcIF2sfyzkDzMQ3RaHRvRGd0VatE2kkf7ntT
	eUTX2yFx32c66DaIVlVcpzL30rSUlSJQQ+Zk361ohwRGTJx4xcqGZs2c4qF4G3294kf/LGLDqgn
	eyWsZx0PNLslUcjY4GcleKAaceBBMZLNuY4K5nGwe2OOr3w3nM1qJ1zA1zfeEKpTlWvtsit7aME
	Ng7A+0L9SipA0sSYhaoRptclELObKAvGgvMa7Dc5UMvOY4zAN0393/QMTYKIg0yizG5KcYhEpcE
	nKpkUtE2r6d6yMzc7lkLb2LKJbTOc0HPMIk4eC72vS+9+wvfQH3ynjRhsIpt3femHcDOTSzCQju
	ypd5jFJfUE4GkzccbMftVGFMHD7a664x80f3PWnvrnnhfP7jwS8i4e/Zc14BTuuhGE74BYkkg7Z
	1Uh3oGffrSkQwPylMo+QVae6nbJtzeVy3qtiND98Yu1Q3vREE7HaQBMdF6k1AeyqKFVHM7nfkcl
	D8SLczpKryCeXJET+KzbBNsjGW4GiQFj0YL6xJXsFlD1zCZ46Y0qt8yzvDRV1WZctWiMMDvlzGm
	myAudzDQ2UBID7cxJH7pUC+jz92sWTa9xhaKxVotC8cuMzb/YCnqkknqUkcyJoH/Mi2DbpvW+Bh
	A==
X-Received: by 2002:a05:600c:37c9:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bb887fe7f7mr626878305e9.5.1796124819269;
        Tue, 01 Dec 2026 03:33:39 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-2ccc-be5f-84ca-049e.ipv6.o2.cz. [2a00:1028:8388:a84e:2ccc:be5f:84ca:49e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1001063975e9.2.2026.12.01.03.33.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 03:33:38 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw89: 8922a: redo channel RFK on a bad DPK result
Date: Tue,  1 Dec 2026 12:33:37 +0100
Message-ID: <20261201113337.4073-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <c91c3a9e2f5b44c4a1983f245a350037@realtek.com>
References: <20261123193413.71430-1-pepe.schlehofer@gmail.com> <e743abd631724374b35f7789143c11e7@realtek.com> <20261129091753.6977-1-pepe.schlehofer@gmail.com> <31b6a0c046fc4d6ea53b967c965abca5@realtek.com> <20261130092941.27672-1-pepe.schlehofer@gmail.com> <c91c3a9e2f5b44c4a1983f245a350037@realtek.com>
Content-Type: text/plain; charset="utf-8"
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

Ping-Ke Shih <pkshih@realtek.com> wrote:
> And,
>
>                    ch36              ch149      6GHz-ch5
> station mode       good              good       good
> AP mode            NG                good
>
> How about AP mode on 6GHz?

First a correction of my last mail. In the 6 GHz station run,
2 of the 8 low connections (both at 0x31) were dropped by the
hotspot 4 seconds after association with reason 15
(4WAY_HANDSHAKE_TIMEOUT). They reconnected with a new DPK result,
and my traffic test ran on that second connection. None of the
other 38 connections had this timeout.

I ran AP mode on 6 GHz channel 5 with 160 MHz bandwidth, with my
6 GHz AP series applied. In 79 starts over two boots, path B
TXAGC was 0x38 or 0x39 in 57, 0x34 or 0x36 in 16 and 0x31 or 0x32
in 6. Blocks on channel 36 between the 6 GHz blocks gave 0x32 to
0x34 in 103 of 120 starts and 0x30 or lower in 17.

To see which values matter, I kept single AP starts up and
connected a phone at -49 to -63 dBm. The test build needed commit
154d3668b64 ("wifi: rtw89: set RA init rate level when the
station RSSI is known") for this. Without it the TX rate often
stays at HE-MCS 2 and hides the difference. TX rate to the phone
under load:

  ch 36   path B 0x33    HE-MCS 9, 80 MHz
  ch 36   path B 0x2a    HE-MCS 2, 40 MHz
  6 GHz   path B 0x39    HE-MCS 9 to 11 (2 starts)
  6 GHz   path B 0x35    HE-MCS 0
  6 GHz   path B 0x34    HE-MCS 1
  6 GHz   path B 0x32    HE-MCS 0 to 3
  6 GHz   path B 0x31    HE-MCS 0 to 4

A 1500 packet ping passed without loss in all of them, so only
the rate shows it. An rtw88 client on the 0x2a AP lost half of
its pings. On 6 GHz I tested 0x39 but not 0x38. These are single
starts with one phone.

Starts or connections with path B below the usual value (0x32 to
0x34 on channel 36, 0x38 or 0x39 on channel 149 and on 6 GHz):

                 ch 36        ch 149      6 GHz ch 5
station mode     0 of 40      4 of 40     12 of 40
AP mode          26 of 160    5 of 50     22 of 79

The AP numbers for channel 36 and 149 include my older runs. I
did not test channel 149 with a client. The check in my patch
(TX AGC difference above 5) would miss most of the low 6 GHz
starts, because path A is about 0x37 there.

> Could you share your hostpad configuration and the script to check
> bad DPK? Then I can build the environment quickly.

Both are at the end of this mail. The script restarts hostapd and
prints path A and B TXAGC from the DPK report of every start. It
only needs RTW89_DBG_RFK. Its LOW flag (path B below 0x32) is
meant for channel 36. I ran these two files here and 1 of
30 starts was low (0x2a). The rate changes a lot between runs, so
please give it 40 starts or more.

> I have only RTL8922AE (PCI) on my hand. So I'd want to know if you
> tested RTL8922AE too? If not, I will try to borrow a RTL8922AU from
> other team.

No, only USB. My adapter is a Cudy BE6500 (0bda:8912) in a USB 3
port. The driver prints "chip info CID: 71, CV: 1, AID: 6933,
ACV: 1, RFE: 1" for it.

> By your test results. It looks like station mode work well. I'm
> thinking what they are different?

I do not know. Both modes run the same rtw8922a_rfk_channel().
Station mode calls it from rtw89_core_sta_link_add() before
authentication. AP mode calls it from rtw89_ops_start_ap() after
rtw89_mac_port_update() and the role, join and CAM H2Cs. In both
modes the chip is powered on shortly before, and the DPK report
comes about 0.2 s (station) or 0.35 s (AP) after the last DACK.
On 6 GHz both modes are low about equally often.

I have the kernel log of every start if the RFK team wants them.

---- hostapd.conf ----
interface=wlan0
driver=nl80211
ctrl_interface=/var/run/hostapd
ssid=rtw89-test
country_code=CZ
ieee80211d=1
ieee80211h=1
hw_mode=a
channel=36
beacon_int=100
dtim_period=2
wmm_enabled=1
ieee80211n=1
ht_capab=[HT40+][LDPC][SHORT-GI-20][SHORT-GI-40][TX-STBC][MAX-AMSDU-7935][DSSS_CCK-40][RX-STBC1]
ieee80211ac=1
vht_oper_chwidth=1
vht_oper_centr_freq_seg0_idx=42
vht_capab=[RXLDPC][SHORT-GI-80][TX-STBC-2BY1][SU-BEAMFORMEE][MU-BEAMFORMEE][HTC-VHT][RX-STBC-1][BF-ANTENNA-4][MAX-MPDU-11454][MAX-A-MPDU-LEN-EXP7]
ieee80211ax=1
he_oper_chwidth=1
he_oper_centr_freq_seg0_idx=42
he_su_beamformee=1
wpa=2
wpa_key_mgmt=SAE
wpa_pairwise=CCMP
ieee80211w=2
sae_pwe=2
sae_password=CHANGEME

---- dpkloop.sh ----
#!/bin/sh
# dpkloop.sh IFACE HOSTAPD_CONF [N]
#
# Restart an rtw89 AP N times (default 40) with plain hostapd and print the
# firmware DPK report of every start. Needs root, hostapd, iw and a driver
# built with CONFIG_RTW89_DEBUGMSG. Only RTW89_DBG_RFK (0x2) is switched on.
#
# One line per start:  <n> txagc A=<path A> B=<path B> dpk_ms=<n> [LOW]
# LOW marks a start with path B below 0x32. On 5 GHz channel 36 the normal
# value here is 0x33 or 0x34, the bad starts had 0x29 to 0x30 or 0x00.

IF=$1; CONF=$2; N=${3:-40}
[ -n "$IF" ] && [ -r "$CONF" ] || { echo "usage: $0 IFACE HOSTAPD_CONF [N]"; exit 1; }

MASK=/sys/module/rtw89_core/parameters/debug_mask
KM=/tmp/dpkloop.kmsg
PID=/tmp/dpkloop.pid
[ -w $MASK ] || { echo "$MASK missing, is rtw89 built with debug messages?"; exit 1; }

OLD=$(cat $MASK)
echo 0x2 > $MASK
: > $KM
cat /dev/kmsg >> $KM 2>/dev/null &
CAT=$!
stop_ap() { [ -f $PID ] && kill "$(cat $PID)" 2>/dev/null; rm -f $PID; }
trap 'stop_ap; kill $CAT 2>/dev/null; echo $OLD > $MASK' EXIT
trap 'exit 1' INT TERM
sleep 1

low=0; none=0; i=1
while [ $i -le $N ]; do
	stop_ap
	sleep 1
	ip link set $IF down 2>/dev/null
	sleep 3
	: > $KM
	hostapd -B -P $PID "$CONF" > /tmp/dpkloop.hostapd 2>&1 || { echo "$i hostapd failed, see /tmp/dpkloop.hostapd"; exit 1; }
	j=0
	while [ $j -lt 30 ] && ! grep -aq "DPK txagc:" $KM; do sleep 1; j=$((j + 1)); done
	sleep 2
	TX=$(grep -a "DPK txagc:" $KM | tail -1 | sed 's/.*DPK txagc:\(.. ..\).*/\1/')
	MS=$(grep -a "RF DPK takes" $KM | tail -1 | sed 's/.*takes \([0-9]*\) ms.*/\1/')
	if [ -z "$TX" ]; then
		echo "$i no DPK report within 30 s"
		none=$((none + 1))
	else
		A=${TX% *}; B=${TX#* }; FLAG=""
		[ $((0x$B)) -lt $((0x32)) ] && { FLAG=" LOW"; low=$((low + 1)); cp $KM /tmp/dpkloop-$i.kmsg; }
		echo "$i txagc A=$A B=$B dpk_ms=$MS$FLAG"
	fi
	i=$((i + 1))
done
echo "done: $low of $N starts with low path B, $none without a report, $(iw dev $IF info 2>/dev/null | grep channel | sed 's/^[ \t]*//')"
