Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169255;
	b=b80gTdIXDAakAL1UaBgv5n800AFZIoqeBkp+ZQAr0ZFn72G60Y4uoLHyH1pJuPzkD3JR
	 LZWzgIGyDMhjzZyuoKGdMp4O2jWANkv2Y8gvz+BcBGG6mW246ugz2KtvXMT0lA/lZA7hO
	 /9D1RGOmWE9T3vqcrnY+dLPEVM79DzwPocvXXxYqIQkl9syYl34OiFfJ4/LkbW5EkRc52
	 ObjR9DNiTKl4u4c4JmXBrFa/4mToHHLs1sS8PINFYeR34JijARc+D3Me5kazJk6zuAoXw
	 VZULdLC8iFIivaBqmU4rMkY/5tdJ5kjUjM3fQf+SxI75ie0UJo7NITk9u17rDYHLZ2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=5DXKcF6dT7mvTSH704ZppU3Nm6AcjJ+iexdj7i4pqeo=;
	b=kgEsDyB5WeQrHpVEOP7a6yVRVvdJVObNV4HIVBL4zDexyTttmeUF3thIR0UevpcKbXJf
	 6K0UOqbAMbTw4QiwWf2XQ7v7r+7VXzsE0S3uOSHP8POQ+xxhZhYPVHfEXei6yeomSXFcA
	 hLkd6AAqR8VmX6JbWcmecsjKlCCt78Yr4kOfTYRlMH9eX7Mj0o6CcsLiLDZbAl67GXkDj
	 CDrWYsZNEz+4rh1KPsi0hqHQ2qipkyoXWy1JSP1IPP3tnFmKb4bc5lmVsRwF/l/LAl6Em
	 bb0e6WwUZJQkzvBSzHc+zbvljHCRV+zokSqoglvlag7J/DNQZG7An7jwpWH9n0LGtnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCiVHeb2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719E3606A32F
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 13:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 719E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCiVHeb2
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71b945cc4a6so1650384eaf.2
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 05:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797169254; cv=none;
        d=google.com; s=arc-20260327;
        b=YfSTa51+JI8zcStkCLsIKBg0X/hCtP+cT6Dw2LSGtKz7MtxqRpF32eFFF5R6s29L0Q
         L4aNB1x4dkM5TDKQmFucwd6KDaW5JmMO3mIyc2t06k7pSQNfdkzZfydLHVjbL9rZS3P2
         nA20MAeV+xDBNge2eQqwDgsavo4cihhUSjV9Bp95t2zeXC06t7zwG0pRbzeID7EQ+ZJ+
         1B8c3EapNKNLog+aXpcTc57ThtSmK6Sh7rchBfuaQtE134/Wpvmh5ivfcFDyLM2M/cC7
         cndVYnrP10urP2X+faItuO0nF4hIrT3+pKuI7aAGhdW8F0KtHzSkT5WucSN8d3A/+2ia
         KI9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5DXKcF6dT7mvTSH704ZppU3Nm6AcjJ+iexdj7i4pqeo=;
        fh=zttHPSzu2Y4OnK7Mle2O1SMFBp8hbyHXGDQt+wgZ0I8=;
        b=pfkZKAT4Pa0WKwtQzf9O3apjRgOmGbITkD0aYrHpxX+wVL+CJS2ntW0/V3NDp5Qc7q
         PaIkHN4FJslQa4p+efLoN0v0wMvrac/tc3Dz5sw92ANQ9ye6ZLYOtTBpA1BdDR2VHuN0
         uJknmJUQPwnLXNu7rpKi/Uertgo+biAWO1TWhQy33Np0lSUl09OecIODX3BDLwm974Ki
         rjFP3dOusnt/pJeAkt+uOyvMgwOBMdr6cWzFwI+Vv3SEaSHgwYuaODkofVdRhQo5hNl5
         VzZXpcjKt8OJrAdmkwHrjpmsqc0yNAQMi0couuFwFOWPq0YT4WS51GdJWnhk7h/W13qP
         rhAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797169254; x=1797774054; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DXKcF6dT7mvTSH704ZppU3Nm6AcjJ+iexdj7i4pqeo=;
        b=QCiVHeb2a+lkD8aUrcwA584JIko21viygigNmdM6ylu5KzPLFK7izRlJABREK4lRZU
         25Khk58bo2o6XZ+SCh164G73NXKOa9d2rnFDApZTJXNI+VeUNzGTQ+6aq3SD8trgsu4M
         PIk/QuWkisUDh3u4fie866QzVJyj+PhbZuOOE6mDDpWZwtVTOscz/6I71IV+P3KgMpbl
         Ifiy3b1OmXkA1lr48CKal3Ibyy+gXY2m1OZxnB6N5CcsvDATcVOPoVkHI4e1k+GMvx8z
         MY5PJSwRI0+lf22TaUxauvRDkUTmgaXwVCWCvvoUGWhuRq5d6shsgb3FRZVJ8pJdbsjG
         HSrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169254; x=1797774054;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5DXKcF6dT7mvTSH704ZppU3Nm6AcjJ+iexdj7i4pqeo=;
        b=RcKhgLjZy2OYe60pXpiPoFINIvJ8uzaJKTf7PX78PUoASnZzEPFL6KROdTKUcZCJPu
         lFNo/Lf3E7LdLWiUJ0eHE4e6WQX0JljPpgIcUqIyNXVvRI8r6hFp4qZnTry/Jb9y0Xlz
         oreNSGgSaeElV3GDGOPPPsy245vWzhXJXtG0UlROh7RHrE/uzjOGgUg5Sy45uzccsihU
         EZvTAwOlUF2NwWL4NKF5xloB71uUTIi6xQ2GFkQm+uYwS04IvWBt0eOZ5Ee7O9ui5Opn
         hD5TfBcyB3+ZW98iTMtd98ttDk04jS2XhBHxjlAeowLEZLySgdzdr87EhKaapY5WDELf
         Wruw==
X-Gm-Message-State: APuU4Z8KgWNUt964ma1/FVegQeZv3bsug5Hz/zoz7gH0iXlqSSTBZoJA
	18bYlNm+Y5BK/cmsc0xrRBbTmtVEBsayVbfxEspcfEyi7ESt/ZNBgo9p7Iad2FyOsDfcho0rjrJ
	AJnfbLxqyKD+a85RjPPDxOW1WF75C9omdjLg1HGE=
X-Gm-Gg: AZFdTZc2z2DfW5SSWokuRWoJ981JYNM3KhuHyMUQfWdwF+/fxuSmV9dpizFjSeF/WQC
	V13+rYb+1J5yTMBn0x1dyPegFBGTllHncBctAUc55voJlwc+BUsQT/SIbpuxPiX6dbvS6VnS+M8
	ieGb1lhVhwqyrZNN75i06dFNAYXxo5mlXoew6kJi9c/x7HcT/fbS0Ku8xfv8duZLjg1k/mqCwX2
	N8tZfSvdJYHXhiR1wBDYj4F/yD7VkzcsfvvXU4IVjERY15fKT428uSwwVtDWfmzcA5wDdmQE2Ah
	NDn6Smo/NgJ+iFgCFsQEFguRk7dT8qRnDVFssoSN8ZcBInx9kTUYf3KXEUxqANAU7O5QB2RxJ0S
	XIl0khenG6zLznVVg1TQsEX3/iLNWysYainPQ9y9zh8b9AjcjH9c50Tz4LyuOVPUvaV7lxEBXhZ
	J6dBkfnvzSIdGCYyWemwi+Qr6HgJM7P69botwOfpDjIpd6lJ4rILimWzf5n868eOv4qkbO3aSXe
	NBRmw==
X-Received: by 2002:a05:6820:a09:b0:71a:facc:5a37 with SMTP id
 006d021491bc7-71c5fc97cc2mr4389461eaf.63.1797169254264; Sun, 13 Dec 2026
 05:40:54 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Filips R <frfilips@gmail.com>
Date: Sun, 13 Dec 2026 15:40:43 +0200
X-Gm-Features: Aa3M54qRugzD5q-S52BTSOSNv3eihcBN9a437xJ6XvKtD5HtYKsZxElvh5Re7hg
Message-ID: <CALe-fqjXwDwDmP4aq2WU3wktyOup4bCrj=hiZqDnV9OdmWnddQ@mail.gmail.com>
Subject: [BUG] wifi: mac80211: monitor only receives on stale station channel
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, nbd@nbd.name
Content-Type: text/plain; charset="UTF-8"

Hello,

After an interface has been used as a station, switching it to monitor
mode makes it receive only on the channel it was last associated on.
On every other channel rx_packets stays at 0, even though the driver
delivers frames. A new monitor interface on the same phy receives fine.
Reloading the driver also fixes it because the netdev is recreated.
I don't know if enabling monitor mode on previously STA-mode interface
is the idiomatic way (rather than creating a new iface) to use the API,
but either way I think this is a bug, as the behavior is very confusing.

I first hit this on an RTL8852BE (rtw89) with 6.18.62, but I remember
seeing it on different machines with intel be200 as well. It reproduces
with mac80211_hwsim on 6.18.62 and on current mainline (09a36f3815fa,
7.4-rc6), which already includes 6d8a03e39262 ("wifi: mac80211: keep
the monitor chanreq empty without a channel").

Analysis
--------

ieee80211_rx_monitor() skips a monitor sdata whose
bss_conf.chanreq.oper.chan does not match the frame frequency:

chandef = &sdata->vif.bss_conf.chanreq.oper;
if (chandef->chan &&
   chandef->chan->center_freq != status->freq)
continue;

This filter was added in f92e0cf19ae0 ("wifi: mac80211: filter on
monitor interfaces based on configured channel"). The commit message
assumes that the field is only set on drivers with NO_VIRTUAL_MONITOR.

However, bss_conf.chanreq keeps the station channel when the interface
type changes from managed to monitor. ieee80211_setup_sdata() clears
sdata->u and deflink.u but not bss_conf.chanreq, and releasing the
channel context does not clear it either. On drivers without
NO_VIRTUAL_MONITOR, ieee80211_set_monitor_channel() only updates
local->monitor_sdata and local->monitor_chanreq, so the user's monitor
sdata keeps the stale channel and the filter drops everything else.

On rtw89 I confirmed with a kprobe on ieee80211_rx_list that the driver
passes frames with the correct status->freq while the monitor netdev
counts nothing.

6d8a03e39262 clears chanreq when an ACTIVE or NO_VIRTUAL_MONITOR monitor
is stopped and when set_monitor_channel fails, but not on the managed
to monitor path above.

ieee80211_reconfig_monitors() (884b6cb34648) also acts on monitors with
a set chanreq and no chanctx, so I think it could try to use the stale
channel on resume. I have not tested this.

Possible fixes (untested, only as pointers): clear bss_conf.chanreq on
interface type change, and/or only apply the RX filter when the monitor
sdata actually holds a chanctx. I don't have NO_VIRTUAL_MONITOR hardware
to test either approach, so I'm not sending a patch.

Reproducer
----------

Needs mac80211_hwsim, hostapd and iw; run as root. Radios 0 and 1 run
open APs on channels 1 and 6. Radio 2 monitors, connects as a station
on channel 1, goes back to monitor and is compared to a fresh monitor
interface.

Output on 7.4.0-rc6+ (frames counted over 2 seconds per channel):

  before association:  wlan2 ch1=19 ch6=20
  station: Connected to 02:00:00:00:00:00 (on wlan2) SSID: hwsim-ch1
freq: 2412.0
  after association:   wlan2 ch1=19 ch6=0
  fresh monitor iface: hwsimmon ch1=20 ch6=19
  same radio again:    wlan2 ch6=0

Script:

#!/bin/bash
set -u
WORK=$(mktemp -d)
trap 'pkill -F $WORK/ap0.pid; pkill -F $WORK/ap1.pid; sleep 0.5; rmmod
mac80211_hwsim; rm -rf $WORK' EXIT

modprobe mac80211_hwsim radios=3 || exit 1
sleep 1
ifs=()
for n in /sys/class/net/*; do
    [ "$(basename "$(readlink -f $n/device/driver 2>/dev/null)")" =
mac80211_hwsim ] && ifs+=("$(basename $n)")
done
[ ${#ifs[@]} -eq 3 ] || { echo "expected 3 hwsim interfaces, got:
${ifs[*]}"; exit 1; }
AP0=${ifs[0]} AP1=${ifs[1]} IF=${ifs[2]}
PHY=$(cat /sys/class/net/$IF/phy80211/name)

ap() { # iface ssid channel
    printf 'interface=%s\nssid=%s\nchannel=%s\nhw_mode=g\nbeacon_int=100\n'
$1 $2 $3 > $WORK/$1.conf
    hostapd -B -P $WORK/$4.pid $WORK/$1.conf > $WORK/$4.log || { cat
$WORK/$4.log; exit 1; }
}
ap $AP0 hwsim-ch1 1 ap0
ap $AP1 hwsim-ch6 6 ap1
sleep 2

rx() { cat /sys/class/net/$1/statistics/rx_packets; }
count() { # iface chan
    iw dev $1 set channel $2
    local a; a=$(rx $1); sleep 2; echo $(($(rx $1) - a))
}
mon() {
    ip link set $IF down
    iw dev $IF set type monitor
    ip link set $IF up
}

echo "kernel $(uname -r), test iface $IF ($PHY)"
mon
echo "before association:  $IF ch1=$(count $IF 1) ch6=$(count $IF 6)"

ip link set $IF down
iw dev $IF set type managed
ip link set $IF up
for try in 1 2 3; do
    iw dev $IF connect hwsim-ch1 2412
    for t in $(seq 1 40); do iw dev $IF link | grep -q Connected &&
break 2; sleep 0.25; done
done
echo "station: $(iw dev $IF link | grep -E 'Connected|SSID|freq' | tr
-s '\t\n' ' ')"
iw dev $IF disconnect
mon
echo "after association:   $IF ch1=$(count $IF 1) ch6=$(count $IF 6)"

iw phy $PHY interface add hwsimmon type monitor
ip link set hwsimmon up
echo "fresh monitor iface: hwsimmon ch1=$(count hwsimmon 1)
ch6=$(count hwsimmon 6)"
echo "same radio again:    $IF ch6=$(count $IF 6)"
iw dev hwsimmon del


Workaround: use a separately created monitor interface
(iw phy <phy> interface add mon0 type monitor) instead of changing the
type of an interface that was used as a station.

This is a regression from f92e0cf19ae0 (v6.13). With the reproducer
in qemu, its parent 342afe693ee7 receives ch6=19 after
association, and f92e0cf19ae0 itself gives ch6=0.

#regzbot introduced: f92e0cf19ae0

Best regards,
Filips
