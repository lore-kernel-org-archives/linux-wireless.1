Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682869;
	b=U59wNA76ULtc0jDS0/x7rLO+rjqu4ZWHha74BLHrhOujadV0yzAib59I9dC9c5EMHvqL
	 qwrwocl0UlQ44K3K7/hc0IQUTzyM1TNCRZPJj9Snd0RiBr7zKxyYEMI7ui9mB9Yc60gsR
	 AG7wWN+Vo739G0KnYS6mP3gWnXP6Wbbgo96OUm78cHuMgLIjJ4BYiz7MOWi1eLB84EEvh
	 HU3dgm7C4dgJd4t3fNnUoWlsh/UzfP30OWGCpOYJBTpVB0UTCigsDESmHICi/V2mx+djG
	 RlL4ZJ7pma8SlYblrin7UimpcoYXF2/83vsQDg4TRkHlqrtW/Gq4WBDidm6FAatu3Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FJ7mNqKvauALe50XkHBHqsG5arTiGyUVp63QbwMaBvQ=;
	b=va0sw36h5bBU0mdteTOyYZWiE8oPAQaZFNJKlZGwU0vVox1fli9Ok8aFePGVg1FqmpTd
	 SQqbMpcDuPU9O87QEpO4aEUgXHr//Mx8fWnBWbawdmpcFqdZwmYx1verGdcUo0wsg/eYT
	 QcSabRnqoF+3kAGk7J8gyxqBUmOdqGj9ChoxeT6sbiz3qpic+U+ylnQgSYKF1oGBeiBlJ
	 +5sPUl649i4TShHXF/MuueGdC8VBVAX7eEbMQZojV7yUGx2k/CE44DdxHantGLf14C7tr
	 CKIdNQIo9Flt+VH13X5h2jM6FwBke4C/eMG0retqwtz86H/nvZiiFeTT/RbO8Vzs0eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVyUzN9t;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D030606A32D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 22:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D030606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVyUzN9t
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso22292625e9.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 14:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682867; x=1797287667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJ7mNqKvauALe50XkHBHqsG5arTiGyUVp63QbwMaBvQ=;
        b=RVyUzN9toBquPlbe742poCfRLc8EwLDWxQmjVVY5xqM4UQs5pMsqf10HxIL82ILkp7
         qlaFUGXMk7HEM3y02a44cl96DgZHKTWKp2O8qFL84saZCzGDtWFOOa5O6xxUoKJqwrSU
         LFm7CY8V1YYwFQ8JpuZbXohroRvT3iA9l1kmFHjYi3hbuQxWT2K4dPXic/0qvB8yz/9d
         4txxyqA+UvKPnQnsdnlqpgcy1HTYgyMFreFZuDCleTC6GmETvSC4P/tb7bgHxDEMoZQH
         dyYaqt0Qb1fk9YrXlAbJseO+xaFLdgav3171X5+cKqMBCyQ327WCHecWuBdGfRmCx5LW
         +NtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682867; x=1797287667;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJ7mNqKvauALe50XkHBHqsG5arTiGyUVp63QbwMaBvQ=;
        b=KXqBubCSkWGWbAq+Gw2pONZdc9nlyhmydwQ2bPZzREFM/ahHCYxpjAVI9S5zXDR4dV
         XREiT3EDnMBAToJdkQUXQYmO+s6NZQp/F05vlH+Ae56gVz8Z4zu+tiUKK3O+4ZXxFRax
         j+ND5ewzGfebqG1RODKmmfCLyzmuK/i445bxbZu0/zZJhPGgcswV87qavtakABbtLcE1
         BteTcWlsytSsnbq0kbeisPm6Z1vMloJSIiizi12EN8ZRN1WJj5GLINybQCDMlDQ400hn
         VpRkIm78FC4ZtCTpt7cZWVr+B4vzq8Wv1Brupk0yYvZxOsjRvSaNa54ftHDHb+v4D6jE
         c6WA==
X-Gm-Message-State: APuU4Z97NTtz1vGAmYt+uPJ1ncLsJqYeCJHRXU+quYibLkTVXO+r+FH9
	OGDr+tx6MvbKUo0DHNMIOxHrAAgOEWsbB2KpnBOO+KUaJW6m1tsIfXeq
X-Gm-Gg: AZFdTZcnpX6qQVDbKv4yaeSr+YmrOCq76VhJPOZuIFM08Jih82QutFkEodrm1GYpOaG
	v5ptXBo03s6ALvzXC4AD13xe5swKLBpM7erXujfB+fIWpId7H/XXO7Pa9rs0WPI3G3mmePnZBvW
	jh9snlmByiWpN9ZKsu08vPxv6I5wpkbNDvie25O8lOufxOV4SQZkTKBNbpV6YKPBmSO4mswLAxz
	GPP+B3wysUFkbGEYKHFmLQVR8ESyKQhluOXSClzYmxfrB23HhHgv0AhJg4zNgLI6Ly3rFKMP3Qg
	utwl8ZoQx6BZ3ubtt/zpIAcerEPgRs5Cv5MURy+Bb9h1PG56+VOpZaiJioB0fPQhouSfM6xmAN1
	PartlfSFl8s1e7ps1m98UBPDdj/5EeguiRH9I2wEUQJ0vnxp9d0FRnsx2zdvgzLNw6awOEAz5J6
	oyzEo7ewDzSwAYX9MIAXdeIvsmG4RciCJMLnsj+ctLZ7BD5Gq0+kEd1LC+MmZAzvhq/W6DBAf39
	vzrW1l/FfDw4cAcvAMojzd4XjwMEAw0ZlTtMFvUEDH0+wicNEtLbIKC9ou0NHfig8naKfyMPZB5
	nhsgnzQxNeiCr57fYOK2yakQRVhlUBUnTpB53A==
X-Received: by 2002:a05:600c:3144:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bbeb84ccdbmr245305325e9.8.1796682867482;
        Mon, 07 Dec 2026 14:34:27 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm25377640f8f.46.2026.12.07.14.34.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:34:27 -0800 (PST)
Message-ID: <7eedd874-27d4-4448-9a0f-4fc9938884b1@gmail.com>
Date: Tue, 8 Dec 2026 00:34:25 +0200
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
Subject: Re: [PATCH rtw-next v1 0/8] wifi: rtw88: add SmartChip S9082C SDIO
 support
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, luka.gejak@linux.dev,
 christianshewitt@gmail.com
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 06/12/2026 13:35, Alex Novak wrote:
> This series adds mainline rtw88 support for the SmartChip S9082C SDIO
> 802.11n Wi-Fi chip (also marketed as S9082xs, SDIO ID 02e7:9082),
> commonly found on Amlogic S905X/S905W TV boxes. It uses the standard
> rtlwifi/rtl8188eufw.bin firmware already shipped by linux-firmware with
> on-the-fly nibble swapping during download.
> 
> Changes since RFC:
> - Dropped untested Realtek RTL8189ES (024c:8179) to focus exclusively
>   on hardware-tested SmartChip S9082C (02e7:9082).
> - Switched from unupstreamed rtw88/s9082c_fw.bin to standard
>   rtlwifi/rtl8188eufw.bin (15262 bytes with 32-byte 0x88e1 legacy
>   header) with header validation and on-the-fly nibble-swap (rol8),
>   removing fw_no_hdr.

Nice that it works with the normal firmware.

> - Split RFC Patch 1 into clean, bisectable commits: BT coex guards,
>   bitrev8()/bitrev8x4() MAC register helpers, efuse/FW/TRX/H2C chip
>   hooks, uniform ops->query_rx_desc across all existing chips, and
>   SDIO chip hooks under a dedicated /* for SDIO only */ section.
> - Added S9082C-specific efuse grant/read, 8051 firmware download,
>   RQPN/LLT init with rsvd_drv_pg_num, TX_REPORT1 CCX ACK dispatch, OQT
>   credits, TX port mapping, SDIO TX queue flow control and delayed retry
>   on credit exhaustion, 128-byte RX alignment, matching card-disable
>   power-off sequence, sdio_use_cmd52 quirk for SDIO local / FW window /
>   low-offset MAC registers, 32-bit REG_MACID/REG_BSSID lower dword
>   writes via get_unaligned_le32(), RTW_PWR_CUT_ALL_MSK cut_mask overflow
>   fix for cut_version >= 7, fsleep() in IQK, ACK timeout (64 us), SIFS,
>   retry/BAR/lifetime controls, RF 0x15 PA bias tuning, non-AMPDU BK bit,
>   reg.h register names, single-line copyright headers, and table
>   provenance (GPL-2.0-only, v5.8.9_35085.20190919).
> - Addressed Luka Gejak and Bitterblue Smith's review points:
>   * Used bitrev8x4(), documented "_nd" (non-descrambled) in

So... is it scrambled? Or not scrambled?

Looking at the code (and scratching my head):

	orig = rtw_read32(rtwdev, addr);
	if (!s9082c_is_nd_bbreg(addr))
		orig = bitrev8x4(orig);

"if not is non-descrambled"

It takes me way too long to figure out what this means. Maybe avoid
double negatives and use a simpler name, like "needs_bitrev". Then
you can write code like:

	if (needs_bitrev())
		do_bitrev();

>     s9082c_is_nd_bbreg(), removed unused fix_rf_phy_num and the
>     rtw_load_table() NULL guard, wired an empty s9082c_pwr_track()
>     instead of NULL-guarding phy.c, and kept rtw_coex_supported() so
>     BT-less chips need no stub coex ops or coex register I/O.

Adding the empty functions would be preferable.

>   * Note on register bit-reversal: hardware scrambling cannot be
>     handled purely by address in sdio.c because powered-off REG_CR

Yes, it can.

>     reads raw 0xea, REG_MACID/REG_BSSID lower dwords require unreversed
>     32-bit writes while runtime MAC registers use bitrev8()/bitrev8x4(),

REG_MACID and REG_BSSID don't work with 8 bit writes?

>     SDIO local registers (0x2000..0x2fff) use 4-bit nibble permutation,
>     and "_nd" baseband registers bypass bit reversal.

You can do all that plus the efuse physical map inversion in the register
read/write functions in sdio.c.

>   * The magic register writes (0x4380/0x4384/0x43e0) in
>     s9082c_mac_init_seq come directly from the vendor S9082C init table.
> 
> Hardware testing (Amlogic S905X, Linux 7.4.0-rc3, STA mode):
> - SDIO probe (02e7:9082), rtlwifi/rtl8188eufw.bin load ("Firmware
>   version 28.0.0, H2C version 0"), and factory efuse MAC readout.
> - 2.4 GHz scan and WPA2 association on try 1/3.
> - 30x ping (-I wlan0 -c 30 -i 0.2): 0% packet loss, min/avg/max
>   3.758/11.558/19.986 ms.
> - Isolated wlan0-only 15s TCP iperf3 (verified eth0_tx=0..304 B):
>   * RX: 29.9 Mbits/sec sender (0 retries) / 28.1 Mbits/sec receiver
>     (50.3 MB)
>   * TX: 25.0 Mbits/sec sender (0 retries) / 24.3 Mbits/sec receiver
>     (43.5 MB)
> - Clean ip link down/up and modprobe -r / modprobe reload cycles
>   (0 -EALREADY, 0 SDIO CMD52/CMD53 errors).
> - Only STA mode was tested; AP mode / beaconing has not been tested yet.
> 
> Link: https://lore.kernel.org/linux-wireless/010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com/
> 
> Alex Novak (8):
>   wifi: rtw88: guard BT coexistence paths for chips without coex
>   wifi: rtw88: add bit-reversed MAC register access helpers
>   wifi: rtw88: add chip hooks for efuse, firmware download, TRX init,
>     and H2C
>   wifi: rtw88: allow chip-specific TX/RX descriptors and report handling
>   wifi: rtw88: add SDIO chip hooks and configurable RX alignment
>   wifi: rtw88: add S9082C register tables
>   wifi: rtw88: add S9082C chip core
>   wifi: rtw88: add S9082C SDIO driver
> 
>  drivers/net/wireless/realtek/rtw88/Kconfig    |   17 +
>  drivers/net/wireless/realtek/rtw88/Makefile   |    6 +
>  drivers/net/wireless/realtek/rtw88/coex.c     |   34 +-
>  drivers/net/wireless/realtek/rtw88/coex.h     |    5 +
>  drivers/net/wireless/realtek/rtw88/efuse.c    |    7 +
>  drivers/net/wireless/realtek/rtw88/fw.c       |   38 +-
>  drivers/net/wireless/realtek/rtw88/hci.h      |   98 +
>  drivers/net/wireless/realtek/rtw88/mac.c      |   19 +-
>  drivers/net/wireless/realtek/rtw88/mac80211.c |   31 +-
>  drivers/net/wireless/realtek/rtw88/main.c     |   44 +-
>  drivers/net/wireless/realtek/rtw88/main.h     |   26 +
>  drivers/net/wireless/realtek/rtw88/phy.c      |    3 +-
>  drivers/net/wireless/realtek/rtw88/ps.c       |    5 +-
>  drivers/net/wireless/realtek/rtw88/rtw8703b.c |    1 +
>  drivers/net/wireless/realtek/rtw88/rtw8723b.c |    2 +
>  drivers/net/wireless/realtek/rtw88/rtw8723d.c |    1 +
>  drivers/net/wireless/realtek/rtw88/rtw8812a.c |    2 +
>  drivers/net/wireless/realtek/rtw88/rtw8814a.c |    2 +
>  drivers/net/wireless/realtek/rtw88/rtw8821a.c |    2 +
>  drivers/net/wireless/realtek/rtw88/rtw8821c.c |    1 +
>  drivers/net/wireless/realtek/rtw88/rtw8822b.c |    1 +
>  drivers/net/wireless/realtek/rtw88/rtw8822c.c |    1 +
>  .../net/wireless/realtek/rtw88/rtws9082c.c    | 1740 +++++++++++++++++
>  .../net/wireless/realtek/rtw88/rtws9082c.h    |   17 +
>  .../wireless/realtek/rtw88/rtws9082c_table.c  |  738 +++++++
>  .../wireless/realtek/rtw88/rtws9082c_table.h  |   47 +
>  .../net/wireless/realtek/rtw88/rtws9082cs.c   |   34 +
>  drivers/net/wireless/realtek/rtw88/rx.c       |   33 +-
>  drivers/net/wireless/realtek/rtw88/rx.h       |    2 +
>  drivers/net/wireless/realtek/rtw88/sdio.c     |   69 +-
>  drivers/net/wireless/realtek/rtw88/sec.c      |   16 +-
>  drivers/net/wireless/realtek/rtw88/tx.c       |   38 +-
>  drivers/net/wireless/realtek/rtw88/tx.h       |    1 +
>  33 files changed, 2985 insertions(+), 96 deletions(-)
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c.c
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c.h
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c_table.c
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c_table.h
>  create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082cs.c
> 
> 
> base-commit: f496c65cc2870f2342ff37736dd31d0748588c72

