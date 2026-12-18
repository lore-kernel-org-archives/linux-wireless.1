Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599237;
	b=IRmPyeACMYPBoOn2nMoVt+d9lxymNEpgnU8MjPayZYXqymrCumk9W+dcn3sEZB5Ij6Gu
	 Pbxf44/1D3LHfP6Va6+Gz67NGV4JVqThjLvhpdemFT2uC8TrjqNDav39GWnDFgz8xWfUp
	 vxuDA/X/8jV9LbO3TmlQKRNLAUbIy+vKSMc9W7qcT3HsEzJsg5z2XnFnNCl0IzxUIzIGX
	 6/T7y0uRwn9KpmJyJ7lm0z0oMH8tyvIA2BBJg7oRbCum6x0ICFZmhJ2APwGfDjtf2vdGh
	 ZmpqRNki9PZ2abWByYYdwJvG+EiZMy+VQBVT2OTdwv35nNNN0wPiPXOGBhycNQnTaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599237;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Kk5Q37O1DmZVUa6SWe8JF7uj0BIXwBqsGERMdvmLxng=;
	b=tGr8Co5hQpXNr7W2LQLY4tnNrd3s6XtetRHipB+yqmqfY16JzMZ+wD+qjqrY8UrzBpav
	 /4hGAhEnTH+lfKlBgXMut13ptFylF7pQUDCEedkSQRVhnMOqp8jljk3b8d6gxk1VYoAji
	 wh8W5CT/3YgtNPEXlNY0RLrMeA6FOLkhOZX8D67Cew0tqhjMIy3rQ5lJAP2QR3aWipCDP
	 a8Daa0ORTGNjWg1swFtng5Lq9OEvx99uxp+LP0RrGL7wUOVcaemSMoRF00rvbRswsRfz4
	 CDXCcCd9k5yoM/hYrMoyCIjEriGZ/IU2FJmMxWyCyhDEj7RK9bzpyGsZ1OXrdXtoeFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=Eg5Se0v4;
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD16606A693
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 13:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD16606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=Eg5Se0v4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References
	:To:From:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Kk5Q37O1DmZVUa6SWe8JF7uj0BIXwBqsGERMdvmLxng=; b=Eg5Se0v4Tr74+EPpiEzrLHBtIc
	oM3gALk48Y7OIGtxjl8/cbDS5VZLbN789p3fn1UB5UAF0oozYXt7MEUYjasu4e0c0supmeIr/HEe3
	fsxm9XKKuIUevUA5aSQYPVhZseKbQGiRyjVtfyyDAh8tfF2dEGPktWTXKTFqCzxgWef4=;
Received: from [2a00:23c8:5a9b:301:797e:ab8:afa6:c504]
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xeXg2-000000004oi-11TK;
	Fri, 18 Dec 2026 13:07:14 +0000
Message-ID: <26883929-ca98-43c7-9370-a26aa7305917@tuxtab.com>
Date: Fri, 18 Dec 2026 13:07:08 +0000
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
Subject: Re: [BUG] rtw88: 8723bs: Bluetooth cannot receive if rtw88_8723bs
 probes before the BT firmware is loaded
From: Philip <dieselnutjob@tuxtab.com>
To: Luka Gejak <luka.gejak@linux.dev>, linux-wireless@vger.kernel.org
References: <fac9f565-5549-40a4-94e9-b8df05a995f6@tuxtab.com>
 <20261218054219.238027-1-luka.gejak@linux.dev>
 <c0315a0e-9e50-4fee-b94a-50456c06df96@tuxtab.com>
Content-Language: en-GB
In-Reply-To: <c0315a0e-9e50-4fee-b94a-50456c06df96@tuxtab.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Copy to the list without the attachments.

thanks, Philip

On 18/12/2026 10:20, Philip wrote:
> Hi Luka,
> 
> Thanks for the quick reply. Unfortunately I can no longer reproduce
> the failure, so the dumps below are all from cases where Bluetooth
> works.
> 
> Today, with rtw88_8723bs loaded at boot as usual (no blacklist, no
> late-load unit), Bluetooth works in every order I tried, checked by
> discovering the tablet from a phone and by A2DP streaming while Wi-Fi
> is associated:
> 
>    A: rtw88_8723bs probed at 5.1 s, BT firmware loaded at 6.8 s, wlan0
>       kept down (NetworkManager unmanaged): BT works.
>    B: same boot, then wlan0 brought up and associated at ~89 s: BT
>       works.
>    C: normal boot, rtw88_8723bs probed 5.1 s, BT firmware 6.8 s,
>       interface opened (coex power-on) at 7.0 s: BT works.
>    D: as C but without debug_mask: BT works.
>    E: cold boot (powered off for over 30 s), same timing as C/D,
>       without debug_mask: BT works, phone pairs.
>    F: as E, with the USB 3.0 Ethernet adapter re-plugged so it runs at
>       SuperSpeed (in both failing boots it was on USB 3, in all working
>       boots on USB 2, so I suspected 2.4 GHz noise): BT still works,
>       phone reconnects and A2DP plays.
>    G: reboot on battery (charger unplugged) with the adapter at
>       SuperSpeed from boot, rtw88_8723bs probed 6.1 s, BT firmware
>       6.7 s: BT works, A2DP plays.
> 
> The two failing boots last week had practically the same timing as C
> and D (probe 5.3-5.4 s, BT firmware 6.6-6.9 s, wpa_supplicant opening
> wlan0 at 7.0-7.2 s), and the same rtw88 code; only an unrelated panel
> driver change is in today's kernel. So the probe order alone does not
> seem to trigger it, and I have not found what else differed. Sorry
> for the noise. I'm leaving the tablet without the workaround and will
> capture everything you asked for if it happens again.
> 
> To your questions, from what I have:
> 
> - With the interface kept down after probe, BT works; the MAC is
>    powered off then (registers read 0xea).
> - The third BT info byte has bit 6 set in every report I see, e.g.
>    Bt_info[2], len=7, data=[04 40 00 0a 07 00]
> 
> Registers with Wi-Fi up (B and C identical):
> 
>    0x948 = 0x00000200  0x04c = 0x00828282  0x064 = 0x00  0x067 = 0x20
>    0x06b = 0xb0        0x765 = 0x00        0x76e = 0x0c  0x92c = 0x00000000
>    0x49d = 0x00
> 
> Attached for A, B, C, E, F and G: coex_info and registers before and 
> after a
> 20 s scan, btmon capture of the scan, full dmesg (with
> rtw88_core.debug_mask=0x400c0 set via modprobe.d, so from module
> load, except E, F and G), and the SDIO / power sequence / Bluetooth DTS
> nodes below.
> 
> /* rk3566-higole-f8r.dts: SDIO, power sequence and Bluetooth nodes */
> 
> / {
>          sdio_pwrseq: sdio-pwrseq {
>                  compatible = "mmc-pwrseq-simple";
>                  clocks = <&rk817 1>;
>                  clock-names = "ext_clock";
>                  pinctrl-names = "default";
>                  pinctrl-0 = <&wifi_enable_h>;
>                  post-power-on-delay-ms = <200>;
>                  reset-gpios = <&gpio0 RK_PC0 GPIO_ACTIVE_LOW>;
>          };
> };
> 
> &sdmmc1 {
>          bus-width = <4>;
>          cap-sd-highspeed;
>          cap-sdio-irq;
>          keep-power-in-suspend;
>          max-frequency = <50000000>;
>          mmc-pwrseq = <&sdio_pwrseq>;
>          no-mmc;
>          no-sd;
>          non-removable;
>          pinctrl-names = "default";
>          pinctrl-0 = <&sdmmc1_bus4 &sdmmc1_cmd &sdmmc1_clk>;
>          vmmc-supply = <&vcc_3v3>;
>          vqmmc-supply = <&vcc_3v3>;
>          status = "okay";
> };
> 
> 
> /* RTL8723BS Bluetooth, H5 protocol (needs rtl_bt/rtl8723bs_fw.bin) */
> &uart1 {
>          dma-names = "tx", "rx";
>          pinctrl-names = "default";
>          pinctrl-0 = <&uart1m0_xfer &uart1m0_ctsn &uart1m0_rtsn>;
>          uart-has-rtscts;
>          status = "okay";
> 
>          bluetooth {
>                  compatible = "realtek,rtl8723bs-bt";
>                  device-wake-gpios = <&gpio0 RK_PB6 GPIO_ACTIVE_HIGH>;
>                  enable-gpios = <&gpio0 RK_PC1 GPIO_ACTIVE_HIGH>;
>                  host-wake-gpios = <&gpio0 RK_PB5 GPIO_ACTIVE_HIGH>;
>                  pinctrl-names = "default";
>                  pinctrl-0 = <&bt_enable_h &bt_host_wake &bt_wake>;
>          };
> };
> 
> 
> &pinctrl {
>          bt {
>                  bt_enable_h: bt-enable-h {
>                          rockchip,pins = <0 RK_PC1 RK_FUNC_GPIO 
> &pcfg_pull_none>;
>                  };
> 
>                  bt_host_wake: bt-host-wake {
>                          rockchip,pins = <0 RK_PB5 RK_FUNC_GPIO 
> &pcfg_pull_down>;
>                  };
> 
>                  bt_wake: bt-wake {
>                          rockchip,pins = <0 RK_PB6 RK_FUNC_GPIO 
> &pcfg_pull_none>;
>                  };
>          };
> 
>          sdio-pwrseq {
>                  wifi_enable_h: wifi-enable-h {
>                          rockchip,pins = <0 RK_PC0 RK_FUNC_GPIO 
> &pcfg_pull_none>;
>                  };
>          };
> };
> 
> /* <&rk817 1> is the PMIC's switchable 32.768 kHz output (clkout2) */
> 
> Thanks, Philip
> 
> On 18/12/2026 05:42, Luka Gejak wrote:
>> Hi Philip,
>>
>> Thanks for testing both orders. Two things I'd like to check.
>>
>> On December 17, 2026 9:37:32 PM GMT+00:00, Philip
>> <dieselnutjob@tuxtab.com> wrote:
>>
>>> On an RTL8723BS (SDIO Wi-Fi + UART Bluetooth combo) the Bluetooth half
>>> becomes effectively deaf when rtw88_8723bs initialises the chip before
>>> btrtl has downloaded the Bluetooth firmware.
>>
>> Could you try loading rtw88_8723bs as usual at boot but keep the WiFi
>> interface down until you have tested Bluetooth? Probe powers the MAC on
>> and off to read the efuse, while PHY and coex setup happens when the
>> interface is opened. Could you also share the SDIO, power sequence and
>> Bluetooth nodes from your DTS?
>>
>> [ ... ]
>>
>>> For comparison, the staging r8723bs driver on v7.3 had a mirror-image
>>> problem on the same board: if it probed before the BT firmware load,
>>> Wi-Fi could not associate (ASSOC-REJECT status 1) while Bluetooth
>>> worked. Loading the Wi-Fi driver after hci0 is up fixed that too.
>>
>> The staging driver tries to restore BT RF register 0x3c to 0x15 if bit 6
>> of the third BT info byte is clear. rtw88 does not do this. I wonder if
>> the bit is clear in the failing case, as it is set in your good dump.
>>
>> Could you send full coex_info dumps and dmesg for both orders with
>> rtw88_core.debug_mask=0x400c0 set from boot? Could you also dump the
>> registers you listed in both cases, including 0x6b and 0x49d? A btmon
>> scan capture for both cases would help too.
>>
>> Best regards,
>> Luka Gejak

