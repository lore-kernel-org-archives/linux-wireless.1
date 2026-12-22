Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942089;
	b=H7GyXyKH11Yp+pXoSr6I71ZfRIMeyHnq3gd3h+43xlOLnaWLGAxQNEXaqkK5ylxfXO/v
	 UNwRrIAnojdyeVqTbfmcHK90UdnIFqDxYbrKkqvIq9a1qQWESJ4Zh7sPzTtQvNdLQubOr
	 ZSItD15gEOO7jmwE+e4CCiZwthJI48EBZLsnKFZnhfuIVzt3uL/4/cM8XCOB9ssROWqbd
	 +OC+6fci+x5/b+pzOuVV8AdCyMQGuokx/kNVeK10IZIGg4HNXVuv9ZmO7cjSSk1Ij7J+i
	 IZp0+kRi3Gslqeoqgq+/5YTmxtKZfN5QartaA7qzge7UlsT99zfmFesLB9Mksq1CFjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ui1F//mhs7cNcpAM+4DG1lffFLqEHK4uAxh9sNJZuL0=;
	b=sxwP5/jnhuS+eqovgMG7WPJx2S308nl92R6ASS48AjbU0RT1b8Tpec3TOY5bAMzXWY2j
	 ztLScEeYCyIm8gx2ex85Z/wEwl/GwfiY/YFy6dSWLItUh+oxf9kEX5Jk7xABmGwzBSuaF
	 CAQzGsamcu16oyOuj+8692vlJw0k95VJYAHRaWvD4OfBlurpfI3+l7j1wHwwplJAhrAyt
	 kyzwb6gZw2KZi3Dlm+dGaN3LiFUG2xJ7dRpzyd074P/W+KDoR6CV00kSIZJJe1wawxybc
	 21dLHiJ1zImziCkaOqayN9DBiFaEn8MhbTmZgl/o0N1n5vlGmgArZklOZ3SYCCp8Gow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ACi/FUsB";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89910606A333
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89910606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACi/FUsB
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6792285e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 04:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942088; x=1798546888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ui1F//mhs7cNcpAM+4DG1lffFLqEHK4uAxh9sNJZuL0=;
        b=ACi/FUsB2H6gHpkKCRQNihB5AzH9XeA7Mj2aPIgq2GW90TMMxle6uJp43t/wGw3UzB
         u2ErRpzM4Cd0bGAh7du/v2qVWXZlL9z3yCq/d1ZjL1ijPRoMazMAHUXbFd9DAfA08KPX
         7mTEwlcKgQKLqp0kJ0F9M744fEvnub0PhANCWlZSEzpIlOCPnzI/RfTcYTPV0IMbrdbV
         kBeV88qHVGbv1qQVtrQAL3Cs7z1lr3l0svvNcUIq2llYthgrETD6eqTmI+Hq9SdfmdvL
         /jM71pZbSJ0XtmWPyN2YUZIkmxJPFyaZBmLY47MM8USIM1Dz4S/7wkRv609FlRG5yrBh
         w7yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942088; x=1798546888;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ui1F//mhs7cNcpAM+4DG1lffFLqEHK4uAxh9sNJZuL0=;
        b=h08U1ssYKgbmYEZaVes6SC2TIwR0uctyBZR1XatV37MhbAULGOsh9MaFtOoCI6Ltfe
         zYfq2kZCZQkYC/vDljOqurKmDG+XbSuqgtRoYXO1rIj7YXrv27GZgtHiRuCrxe0CyLNs
         ogD+elflpLDBorzp5DAy7UQMp9Utk1OTgJClHFJZ3pjdIYDNjqAJmnX+N255lkhhMfkA
         IWUVG7wTqiUlM62j2U1AmupwuEiISzbY2WIJd32ZgaHmg27k9sCsurlrav+S6EjY8V4y
         6tnmJBq1vVgP8L3trz8ntrc9siRV28qNcVxpYN0T1ah0vMk3zY2eCyq+DjmToh7uA88q
         sdHg==
X-Gm-Message-State: AB4q+uEV/P6vhZgnuNhplDby/w8aqmRW9ZL3E9Wu3U9TPMRZZidnHt6a
	fASllO5+r4CXVaY/bFNwsMGysLDlyj6MXetXu7JyyIXudmxB6H48WQ9j
X-Gm-Gg: AZFdTZdi6MnAzKO1bkvesbH8XKibhxsQA5xlshsyBIYCNQ5zKaEwB9/eVlq2B+idKra
	r3NO0x8IaDHMMi1qKbIuKFlLcXwmmlRO39HoyKfwADsKOOeJaMtBdlXk21gOUQ1VSGkoCmDCG5K
	wnmGstZBOU7cCTM/UwugY3+2B/X0TUPnivoCexZKGeoNbghZOlPAwrBWnavsiEpB7FAdSDSdd1V
	RimcUBK1BXvGhEdYUHSjWVI531ApYLJ13YY898PipCtIhliPkJpLTzXw5fcPgx9biys4A2A5eFx
	ZXzBF8pu0th8umZ/6S+axwSvBuWDaC2IJbZanrkQ2quOEqTzRLUNRZpwjvql+eRA+gtHp6fo/fq
	u7O+VYe794V5JOx7Evivn2ZZ5S/sCHozurTS5HYyL6wjYnyUUA2E8ihdaOW+LPbn/x0a/zh5qbZ
	QfJ7MwPTslhrPK9WWjal/HXNpSsdEA3m95in4jrsYCkGUa5I/sTHd51Kx+rzbOPGgNpB7u7vFet
	gQJ3foisqaj4FB1j6u1AErUaHlCv++4ri7X9MeaesjbYP16TLUCB5+vFQlzIsO6G1kPlEJSyXrS
	pLCoNftWPhZ8T52sN0S1uVp7gCwjbXEuJUDpQ+Ru8UqiAzVXpl6Tht1ec2I=
X-Received: by 2002:a05:600c:a11a:b0:4bd:7f96:5eff with SMTP id 5b1f17b1804b1-4bdcf8914f9mr28300785e9.10.1797942087960;
        Tue, 22 Dec 2026 04:21:27 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm232669165e9.1.2026.12.22.04.21.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:21:27 -0800 (PST)
Message-ID: <4b275bd5-8a44-42c6-9388-ff1e7feb0cb9@gmail.com>
Date: Tue, 22 Dec 2026 14:21:26 +0200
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
Subject: Re: rtw89: 8851bu as AP on 2.4 GHz stalls, station RSSI stays 0
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
References: <20261221171525.98755-1-pepe.schlehofer@gmail.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <20261221171525.98755-1-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/12/2026 19:15, Josef Schlehofer wrote:
> Hi Ping-Ke,
> 
> I use a BrosTrend AX900 (RTL8851BU, 0bda:b851) as an AP on a Turris
> Omnia with OpenWrt main (kernel 6.18.64, backports 7.2 plus a few rtw89
> USB patches from 7.4, firmware 0.29.41.5). On 2.4 GHz channel 1 the
> client connects, but pings take seconds or get lost, the client reports
> beacon loss and the driver logs "timed out to flush queues" when the
> client leaves. The same adapter works fine as a station on 2.4 GHz and
> as an AP on 5 GHz.
> 
> In AP mode the driver never gets an RSSI for the station. phy_info
> shows "RSSI: -110 dBm (raw=0)" on both bands. With rssi_min at 0,
> rtw89_phy_edcca_get_thre_by_rssi() falls back to EDCCA_TH_L2H_LB and
> the driver logs "EDCCA_th = 66", which I read as -62 dBm. The EDCCA
> report on channel 1 here is around -60 to -66 dBm with the FB and p20
> flags set, so the AP hardly transmits. I don't know where this energy
> comes from. The client is an RTL8922AU on USB 3 on the same board.

USB 3 is a well known source of 2.4 GHz interference.

> 5 GHz is probably just quieter here. When I disconnect the client, set
> bit 0 (RTW89_DM_DYNAMIC_EDCCA) in disable_dm and connect again, the
> threshold should stay at EDCCA_MAX, and I get 20 of 20 pings and about
> 100 Mbit/s both ways. With disable_dm back at 0 the threshold goes back
> to 66 and the delays return.
> 
> The RSSI stays 0 because the PPDU status packets from this chip come
> with the short RX descriptor (long_rxdesc 0), and
> rtw89_core_query_rxdesc() returns before it reads the mac_id. A debug
> print shows mac_id 0 for these packets, while the station has
> mac_id 1, so rtw89_core_rx_process_phy_ppdu_iter() never matches. In
> station mode the AP has mac_id 0, which is why it works there.
> rtw89_core_rx_process_mac_ppdu() takes the mac_id from rxinfo_user
> only for RTL8922A and RTL8922D. The RTL8922AU works as an AP on
> channel 1 in the same box, which would fit. As a test I did the same
> for AX chips:
> 
> --- a/drivers/net/wireless/realtek/rtw89/core.c
> +++ b/drivers/net/wireless/realtek/rtw89/core.c
> @@ -1989,7 +1989,7 @@ static int rtw89_core_rx_process_mac_ppdu(struct rtw89_dev *rtwdev,
>  		/* For WiFi 7 chips, RXWD.mac_id of PPDU status is not set
>  		 * by hardware, so update mac_id by rxinfo_user[].mac_id.
>  		 */
> -		if (chip->chip_id == RTL8922A)
> +		if (chip->chip_id == RTL8922A || chip->chip_gen == RTW89_CHIP_AX)
>  			phy_ppdu->mac_id =
>  				le32_get_bits(user->w0, RTW89_RXINFO_USER_MACID);
>  		else if (chip->chip_id == RTL8922D)
> 
> With this, channel 1 with the normal dynamic EDCCA gives 20 of 20 pings
> (avg 3.8 ms), 102 Mbit/s up and 109 Mbit/s down, and phy_info shows
> -30 dBm. It was one run with one station, and I only have this USB
> adapter, no AX PCIe card. The code looks the same in v7.4-rc3.
> 
> Is the mac_id in rxinfo_user valid on AX chips, or should the short
> descriptor case be handled in another way? If this is the right
> direction, I can send a proper patch.
> 
> Thanks,
> Josef

