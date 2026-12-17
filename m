Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545844;
	b=x12PQ5N/LMsM6xz24psCpkQhJx+RUeXKLvrsLopnTz2BSkuNs1M4m29SmTjWc5afowJI
	 teNvKUCzY1p3FUn6KS3Pidwzk3hOKgF7IZxHsBPkDDR1asGIvwCp9lRLLS7RveDcsdaS1
	 w8v9YwyoO5Et0GfWvAkHPySQGXdZa+LlYOwdhaTrjv0KBRcmmGJVrS8Pv6UDJjcVXG6x1
	 c4i9wuwOf5yM8NUrKNYNaU5zCqS4rnC5Ht2keRlRIK9RxA7qzDY8crQbJiEF4UA4eMbeG
	 SZ66Z1h6F9fuiv+TeA3x5jPSs5NwA2rDYxzQYGKK7oJc3kw/g0YYliGNGgAuHqZJSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=pLhrqaui50KkWdFtoshwLXd3TF25m8nTjBQZoTnVaP8=;
	b=OOx0NE/Hie0rzYI8Pl8LV6y/2PewrFB9nkbYwdZRvaP8PAqdT2gQ9vaVNUKU4u77ew88
	 rWWJGiIBgd13e73LlIymG2SL50TPq0+z8jyMYxg2qIwlnM4lSTCkTNBuspnmAHZ08gR/G
	 Xrb3KU/IR0spHMapUvELFhRU1UUvbv6mIKjtVQ7WUfxyjkjDkxOb3yZrKt32FORwJu4iK
	 wGxYj9hctnmZc74KIZwvEM9Rylg2at16vbWs8+1YsnTDRncjFgREGLxmUisqDyNj52rRv
	 ooeJZ7I5kM7hJvi3HJ3OFKkdOlI+zIL56NQxLHG/utDs3ATobnqVnrIuiWLIoY3ZCaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOr8H0ze;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B33F606A323
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B33F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOr8H0ze
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so996110e87.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 14:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545842; x=1798150642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pLhrqaui50KkWdFtoshwLXd3TF25m8nTjBQZoTnVaP8=;
        b=YOr8H0zerz14MsN9TMVj3hJ+J7CckRo+AXluhlWWljCM2WPfG07d1mP6f1OaH6NWr1
         0RKxcwXEzwl+wA0Z2a8j5+3IZzd0c9LfDCNnBe5VaKCoKN/Xs95WIM8UDC0lk2hHM9ye
         +WLH28QAc4wcFh1+lcRuO5sK3ZOsrbBJioD67anCDzXbNDRWYCtdGhIumJnjvoLQXj5a
         sAmADEj1y+cA3GGz/wYZGD8DXDVGLAp1IFINU6qmzId5rjGVwA3Kpq8HPA7hRaiysjKB
         OEfG0UylxwtZiPqwWavAbLqUkdcd/+Og2yE91ule/qZ+4xlCxE3X2mjJ7RgvauIHFxdw
         ZNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545842; x=1798150642;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLhrqaui50KkWdFtoshwLXd3TF25m8nTjBQZoTnVaP8=;
        b=WQtuol6q5jQJKtYHKPLSXEHUjL3u9PXtrNJdeYokv3zQokFQp4oMHXirulYz9/M5W/
         B9475Ihojs9PX6oapsvKpiAXJvIEKhc7VSLqGgrOlcnA+Vz2tolh5VTzyHSCUo+ryg9L
         mMiep/OORuOfddufRPVtq1+Y4EJe5F3MnR8l6YfthAJEa0aGlA+8AxTXvpjjKOsKTh0y
         b2au7WqEGFkzhrrk2UffNRvKyCb1sp0L6h53bY15dKkfXpKINXbRJKmUyi5enV4G8mwi
         kvs98sN4JXLIO+nRQ/6KFZ8DPBR3qHTt/AdjesG9J5gdlKE7hTMNhRrQXzRWeIdZm5KC
         Z8Uw==
X-Forwarded-Encrypted: i=1; AL+hErGDlWUwpzzUm5QNxkLrd3DDlQtQAKzgiIA2Yk2f2rM/WZK5NRBtCguno8NPzC27b7zQq+nR7J/5StNb4xIXzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5l48slaPk95mdZhz4ZilNP4QrOkGtzTPJQ6Al/i58N+VZIFDp
	10rk4uKSJrNooRLvdKP697/41dBsMxnUjo+qtGZ+fX7/HlANK+0yYxyh7B2FZyuIc9Y=
X-Gm-Gg: AZFdTZdUPFyBbeKb345xADFceEVoTZysLeW/dWR+rD+k8RlyDzWxdUCICIe8FUdbTfC
	KFgLLbXq/BABwne4o6gDk8+LzspBrbiP1tkDRUwZ9gTUSFEYcGjSIpmGzwOoNpI0KADM9C5ZPdo
	Yj30bbJEkwuUcrgoIdFG6OqQx8KQLz+1SxYKxkaXyHAXYJzaCIqrIMwc5FjnOvTxXfOr08kkbir
	q1D2lsjCKKSB63FKUSd1qhz0WiAdl3ZvsR6LUnGY4mXw1YQD9raP5OZA2JNOhhH7seQrtyXCwd5
	WggCb/wVQ3TB9hQFbUSpIhZSwuhXhWi+5AH5Tz4z6iFcTFiJCeD++PuCvoWMpGsZwdEdOWSc1nt
	+5m00F0bpW1CChyE2rdCTOnsurb8DmJR4YUL2sfc+IzIEXpdO+j83/yR61CMY1duKAhm0Ij8EMM
	OCTrJJc9Fs9PDiYEVOxxClrCz0uM+QX9yrBNEs3NKjPuDRARveXYONDmzZzNfdBFfLACRG43iIc
	i3aAOtFqzEzxrqghSRSSoJhL6JcZQ+0eTvnkE5vKcxVRjJpshi9z2W+Oj5yY3RStmcy3m0LdKWC
	N3iOmOrhgpb1nHw0IKBiqqepq2Ov2HZBdV63a07ItEZ+eS+7sDRlzUba90XNpuaYqyc2mjoUAQr
	dFnVMctzwUxvF/bFvS5WecLRiKi1RQqm8ohLDSvW+q03IkiXEgtDTtOskatGbTti5MyKp5FIzDI
	EhbMz3HcQcIqjqP9cQW7J5Tak=
X-Received: by 2002:a05:6512:a88:b0:5c5:9b4:b485 with SMTP id 2adb3069b0e04-5c55ac75919mr881536e87.1.1797545842248;
        Thu, 17 Dec 2026 14:17:22 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56af7c7b2sm107695e87.12.2026.12.17.14.17.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:17:21 -0800 (PST)
Message-ID: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
Date: Thu, 17 Dec 2026 23:17:20 +0100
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
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
Subject: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Po-Hao Huang <phhuang@realtek.com>, Zong-Zhe Yang
 <kevin_yang@realtek.com>, linux-wireless@vger.kernel.org,
 regressions@lists.linux.dev
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping-Ke, Po-Hao, and Zong-Zhe,

Wi-Fi on my Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0, Realtek RTL8852AE)
works fine on Arch Linux v7.3.8 (7.3.8-arch1-1), but regressed on
untouched vanilla v7.4-rc7 (not tainted) using the same firmware and
userspace. Besides a separate 5 GHz scan frequency bug [1], I tracked
this second regression via git log and confirmed by reverting commit
69628cef92cf ("wifi: rtw89: add p2p device declaration").

In short, wpa_supplicant now creates a P2P-device interface sharing the
same MAC address as wlp2s0. Under NetworkManager, P2P-device takes
ADDR_CAM slot 0 ahead of wlp2s0 in slot 1 on connect, and this ordering
persists across wpa_supplicant restarts or wlp2s0 down/up. Incoming
unicast frames match the P2P-device entry first: since it has no
encryption keys, hardware decryption is bypassed (falling back to
software decryption on the CPU), and RX rate reporting for wlp2s0 stays
at 0.

Environment:
- Card: RTL8852AE [10ec:8852] (CV: 1, RFE: 1), fw 0.13.36.2
  (linux-firmware-realtek 20261124-1, identical on v7.3.8 and v7.4-rc7)
- Userspace: Arch Linux x86_64, wpa_supplicant 2.12,
  NetworkManager 1.58.1
- Network: 5 GHz WPA3 (80 MHz, ch 52)

Observed on vanilla v7.4-rc7 (reproduces automatically on connect under
NetworkManager):
- iw dev (excerpted, MAC masked identically on both interfaces):
    Unnamed/non-netdev interface
            wdev 0x900000002
            addr xx:xx:xx:xx:xx:ff
            type P2P-device
    Interface wlp2s0
            wdev 0x900000001
            addr xx:xx:xx:xx:xx:ff
            type managed
- /sys/kernel/debug/ieee80211/phy*/rtw89/stations (excerpted, verbatim
  fields, MAC masked):
    VIF xx:xx:xx:xx:xx:ff
        [0] xx:xx:xx:xx:xx:ff
            bssid_cam_idx=1
            addr_cam_idx=1
            sec_cam_bitmap=25 00 00 00 00 00 00 00
    VIF xx:xx:xx:xx:xx:ff
        [1] xx:xx:xx:xx:xx:ff
            bssid_cam_idx=0
            addr_cam_idx=0
            sec_cam_bitmap=00 00 00 00 00 00 00 00
- ftrace during a 25-ping test: 31/40 calls to
  ieee80211_crypto_ccmp_decrypt invoked software aead_decrypt.
- rtw89/phy_info: RX rate [0, 0]: Legacy 0 BW:20 (hw_rate=0x0)
- rtw89/btc_info: [port_0] rx[rate:0/busy_level:0/drop:0]

Deleting P2P-device live on vanilla v7.4-rc7 ("iw wdev 0x900000002
del", without reconnecting) immediately fixes all three metrics
(software decryption fallback, phy_info, and btc_info), even with wlp2s0
staying in addr_cam_idx=1:
- ftrace during a 25-ping test: 0/27 calls to
  ieee80211_crypto_ccmp_decrypt invoked software aead_decrypt.
- rtw89/phy_info: RX rate [0, 0]: HE 1SS MCS-11 GI:0.8 BW:80
  (hw_rate=0x18b)
- rtw89/btc_info: [port_0] rx[rate:395/busy_level:0/drop:0]

Reverting 69628cef92cf also resolves the issue. As a diagnostic test
(not proposed as a fix), keeping P2P-device enabled on the same MAC and
allocating NL80211_IFTYPE_P2P_DEVICE from the end of ADDR_CAM so wlp2s0
precedes P2P-device (slot 0 vs slot 127 on RTL8852AE) also restored
hardware decryption and RX rates across wpa_supplicant restarts,
disconnect/idle, and a ~2-hour suspend.

Note on [1]: Bug [1] only drops frames during scans, so the untouched
vanilla v7.4-rc7 reproducer and "iw wdev del" A/B test above were run
with zero patches. The revert and slot-127 tests were run alongside a
fix for [1] so multi-hour and scan testing could run cleanly.

I only have RTL8852AE hardware and did not test Wi-Fi Direct peer
traffic or Wi-Fi 7 MLO. Happy to test any patch or suggestion on this
laptop.

/ Fredrik

[1] https://lore.kernel.org/linux-wireless/06dc9634-b170-4355-a1ac-dd1ddf711fec@gmail.com/

AI disclosure: An AI assistant (Antigravity/Gemini) helped analyze logs
and draft this report. I ran all builds and hardware tests myself.

#regzbot introduced: 69628cef92cf
