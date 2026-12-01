Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154641;
	b=kzgzf95JH+PIyWKr3v0JLyi00CbQuqv3YMbkwEC1nFWtnKg4SkmCuAs5uU36WMWb0hap
	 GfiDwKsgZynMBX3oPU2nEgul9+7hdObxbfpdIG4t+EwbGIv73PmR8hfrT6Z+GSQTPPAEK
	 MbBl8TGrnwqJfpiE+IfVZtCme4ZTqyBEACEZX3VQ73cj+Na9zJXsuGsdBWg6ddrObWxLn
	 PrNOzGA7j4v90C63ouugPZ7zoq4dSpb62OeAmJ42VtCbGHY7QzTZgA1ld/cGN/T2g3Rfg
	 vE4jQmrrmOvJnnD0FbfpFYTjtEPX0bGyfgwDr0WpwGYB5c/N7AMd2Vb6QkUEKcu4IcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154641;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:User-Agent:Content-Type:MIME-Version:
	 Content-Disposition:X-Virus-Scanned;
	bh=bQExoMYMszDmMfSpdcFhmrpeDpVYIxLNDk8jNHfbTtU=;
	b=zMy7r4TZ7JdwUn8PT1jVSy5wukbI874Ca0tqgwSKpV23EpDjeO5KCxrM7nysl92Sq2r+
	 mIJptBNp/nSwNEzRBGoBgIFWTm0I7Be8Hjes3+sQFi0gELmPT2t8x2wBkrG8fsil8HTR8
	 uBYNODkkUyJJalKRuCDddqIyJxaRMR+jgcEFISo4IxCWDSHviE65FsZ7Iu6grBB27Dk1y
	 y5NFfEfKEXemFQrpHvnwg9GClWIwoKMHBIk/HlujA5O3XTFshYTObOIFPtED4JHJpqeRN
	 JXz71zSilA4z9agWcQ9xbU5SkYDFVJsFOuFBoUQnQvVqeVcG0+i01Rknc4qtfwjhhLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=YuK47Jb2;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C873A606A32C
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 19:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C873A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=YuK47Jb2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:Subject:Cc:To:From:Message-ID:Date
	:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References; bh=bQExoMYMszDmMfSpdcFhmrpeDpVYIxLNDk8jNHfbTtU=; b=Yu
	K47Jb2g01fd07Mj1GDmOBoTB2/VjKGCiykrtjGTCwc3FycZ3D5VUXxm/Sc89MHpw/6SHgS9Vj74/G
	oB6RtwbYnYR/4EUkpQfQDisr+XmlwPPhWOQKuZAhP5fJ0WZt5RSSs2tSv4nJ88xTNFPAPrZWkAPud
	vsXXIca1kRxN8fpZogR0ifH36ThLZzWBlkO8HP4666B86m7a6DBwmLpye8gEthTFzhCtbkwXLzAAT
	pNxqo1F/wQ5Y6m5nW3yP4ME3HLxQ1Ke/5xtJaMj2RCVynGolrN3DUGXU5iSaOa6hikgI+jGB4FKam
	ldv24reJ6vPzquLUNK/D+1+sqvu8U5Gw==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xYTs0-0008bg-1u;
	Tue, 01 Dec 2026 20:50:32 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xYTs0-0003CF-14;
	Tue, 01 Dec 2026 20:50:32 +0100
Date: Tue, 01 Dec 2026 20:50:32 +0100
Message-ID: <20261201205032.Horde.Z7ChCCtVnG0Kme7KFHo6v7B@mail.your-server.de>
From: martin@rfdeck.de
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, "Bitterblue Smith
 rtl8821cerfe2"@gmail.com, "Luka Gejak luka.gejak"@linux.dev
Subject: wifi: rtw88: usb: no TX on 5 GHz after setting up a monitor
 interface again on the same frequency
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
X-Virus-Scanned: Clear (ClamAV 1.4.6/28198/Tue Dec  1 07:26:42 2026)


Hi,

On rtw88 USB adapters, a monitor interface that is set up a second
time on the same 5 GHz frequency, without reloading the driver, stops
transmitting. On the RTL8814AU it also stops receiving.

Setup: Ubuntu 7.0.0-43-generic with its stock rtw88 modules,
RTL8814AU (firmware 33.6.0) and RTL8812AU (firmware 52.14.0) on USB 3,
an MT7921AU as receiver. Injected unicast data frames, 50 per run.

Steps:

   ip link set wlan0 down
   iw dev wlan0 set type monitor
   ip link set wlan0 up
   iw dev wlan0 set freq 5180 80 5210
   # inject: arrives (49 tries per frame at 6 Mbit/s)

   ip link set wlan0 down
   iw dev wlan0 set type monitor
   ip link set wlan0 up
   iw dev wlan0 set freq 5180 80 5210
   # inject: nothing arrives

What I see:
- After the second setup no injected frame reaches the receiver, on
   any 20 MHz channel of that block. The RTL8814AU then also receives
   no beacons; the RTL8812AU keeps receiving.
- The same happens at 20 MHz (5180 set up twice).
- A second setup on a different frequency (5200/80/5210, or 2437)
   transmits normally.
- In the silent state, set freq to another channel and back does not
   bring transmission back. On the RTL8814AU, a detour over 5200
   brings reception back, but not transmission.
- With Ahmet's injection v3 patches the TX reports in the silent state
   look like those of frames that went out (status 0x40, the requested
   rate), so the driver does not notice.
- Restarting Kismet with an RTL8814AU on a fixed 5 GHz channel hits
   this: the first run receives, the second gets nothing until the
   driver is reloaded.

Register dumps of the RTL8814AU (debugfs mac_*/bb_*/rf_dump) after
the first setup, the second setup on the same frequency, and a setup
on 5200 differ in about 50 values that are only different in the
silent state. Among them (first and third setup / silent state):

   0x0cb0, 0x0eb0, 0x18b4  33173317 / 54775477  (RFE pinmux A/B/C)
   0x1ab4                  77177717 / 54775477  (RFE pinmux D)
   0x1abc                  73300000 / 77700000
   0x0454                  ...80 / ...05        (BIT_CHECK_CCK_EN gone)
   0x004c                  c0228282 / 04228282

33173317 is what rtw8814a_set_rfe_reg_5g() writes for rfe_option 1,
which this adapter has; 54775477 is the rfe_option 0 value. And the
band bit in REG_CCK_CHECK, which rtw8814a_set_channel() reads to
decide on switch_band(), says 2.4 GHz. So it looks as if the channel
and band setup is not redone after the power-on when the frequency
stays the same. I haven't traced that through mac80211, and the
RTL8812AU shows the same lack of TX with its own code.

Deleting and re-adding the monitor interface doesn't help; reloading
rtw88_8814au alone or a USB unbind/bind does, until the next setup on
the same frequency.

I haven't tried 2.4 GHz twice on the same channel, nor the RTL8822BU
or RTL8821CU. The full register diffs are available, and I can test
patches on both adapters.

Martin

