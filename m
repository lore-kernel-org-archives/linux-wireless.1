Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796179250;
	b=131EQzFDvSqelb440sjBDeRwBB+YqMfxuqkZo/yo0iWLIGkU5GIjs46+aLU3wrgJNqKm
	 nrhhIIo5yM3KbWUP81H5rolKIwMZX3G2QSYiUoy6Hg8bO1BIEq3Glcqs6bQ30GRdOFDvb
	 jloB8sYxNMMYPmy3EiT7opBeBGT99ui8/0s5v4beODcILUpKvnub2OlWFSUUucw0SC+Hn
	 M0IXMaKDVccWDFlJGJLEXHccKEd5lopEsLbObjWLyxw8Nb6FxAlAecKJjCqVorZLuMBqQ
	 mZ7n7+EAfpfBZadSGHops/P3rPrYR03NbUogEdE0wLuYFp+tl6gLpo3bPNpfvfdIcDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8oxENaqFnbCvNNxGAUxzS8wQyZyOsAkHopvhvdKW1Mk=;
	b=tF+axiMH+Nm71MLIoy3nMjEsqxZvuyMFW5A2DN5AinFl1uJ3iL3ac1tGuDcYoDJFPASY
	 BKjQEdnLZwcbw/N6RnO2jULEQA2+/PUiT15NswXErpyZTGz6lFPm8AewCXJ11S4d1fq0Z
	 NJfe7EPLogoA4Xzny1OSUejeAYOKWb/fNL0rYssg4N/SBtF+M4oP8cTqHaE0Vqmpfm8ta
	 OV7t0xybBE/dI7JskXL61LusrXYRKhOu0mAzTpz52OwMzOCPH2E6TmnfUv3CQk3sOLv2F
	 qXCkUO9E3cyUdf9fl78QmOuQgRgpwXrW0BxiNDjU+dlF+oEIT+c7YHT/lRoFDxd6DaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=ZZBYzm93;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FA5606A336
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77FA5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=ZZBYzm93
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso5789498f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 18:40:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796179249; cv=none;
        d=google.com; s=arc-20260327;
        b=l+R3vYSmCUqOFt2ANT2XVXHC9BnGN6xjUFABI3CvbJRoEqdJTBwMg86eh9QLESCt+x
         VCNiYEAx/m2hMulTuEAUlsYVz6ZArSb8tpnDPHqMdqNurPSNBZgrJCBc8VyYv1uUWt5h
         KKQ4RMkeAkprf8bHHDIFDnCplt5GH8IBDV2OCjx0wBMCp1f+40lphS/rWfnnHMRs071M
         yZMW17beL7LskwrU1oVTbc95zUP87/QjCtxCHvn+dEubTOM9lvHhB9GPn/uRrk7YK826
         vb5n4SCtB75QgxemdIOml1bR1Eqmy3BX+8HNr/bX29XoJ1znZUE7ZyZ/5A8LFQyca9uB
         TrPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8oxENaqFnbCvNNxGAUxzS8wQyZyOsAkHopvhvdKW1Mk=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=ew0yUc+y3SWqOjcoVgUJ84ZqxjMOv8m3oWAoC39FonTC2GvS5/PO/WYJbpI4L3BvAw
         J8CG24JRvQysyp3UFBYRbQiwlNhR2Rgm9n6tkTjG/njLRVymm7t5aUdvNCSI1isv0Tr9
         Ba3FW9ycdCx9iXa80BUArE49atsatsmQfWW0VxBKaDEDARqPIuet9FnJSdM3JVbI3qco
         ViQmGkNHrVE425lIzeGSrTYmr314ehZIxyG3FJSPtMmEXtbY+oigshOGFWpj1aSlyTE9
         PZsWl9+c9XWnvcokzEMhG3JR6ycik/eLkoheBvJXgnc+9lTQXsjFHFThEWbwj5UXyQ7V
         Qi8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796179249; x=1796784049; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8oxENaqFnbCvNNxGAUxzS8wQyZyOsAkHopvhvdKW1Mk=;
        b=ZZBYzm93nxC7CqMPW27qovPNvKr0AjKNAikMcgWR/5xkYlcmh2J9bmDRr/C6MAiD+7
         Qm0qX7BBa8Qk2HRmzrQGpln+CF+xVNXYm5Q3VpS6g6bvivXnYC5Zyw0+TaXhELWOyPbT
         nyyozhaOBtsyPXHgJDUgr6ZyZ+wgyE+yBbGNghN+p18/Pjb84/Jh3sh9eWBcXX+busbS
         W8JXHVZqyXBY7aBXuYeiEG4s2wo4/FfBoIRj3UoeKd1mM8pvELnK7QmmN+vwCPvQt8/P
         7m5/XSmPetDPYZSgLX8q2PZb/ACar2mU3TybNWxaPqm3j2cZAezmO44QypVRSl1gH8Yt
         MrNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179249; x=1796784049;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8oxENaqFnbCvNNxGAUxzS8wQyZyOsAkHopvhvdKW1Mk=;
        b=MbXHA5n20F1vAUY0n8mlmtTt4TwSqYsNgKXVSFznqKc9HjHvwt2AgXEPHyfVjQOpp0
         c+a+9qtBAOSzdka9083iDZWV1wdFVDfeOhskMpmCGSOVWoounLKmt+F4UOIdnezNX+BB
         XCPayQcpKh71g8YpeF33XVjoFo06CmIIVmelkFkMFE0/Wan+whPQeut3MtaSUZgTnlZ+
         BNv3mdEyCYucVYZnHdd2d+6wty4XvHGz1+RcTa5C6nDFj6IKQbdlBNyPRtZmsCnqWI4p
         OPAdRSMnxKdnV3vacDwVIoLFMLav9rbYonQCxOMJP18XeULqJ31nHKNi/rfUGbE7Sv6m
         5v9w==
X-Gm-Message-State: APuU4Z9nhZh4bL8+7ZKOWHyoFjkROm8zNvNUoe+mlw3rxIIEiOgLFMka
	9zeaDqdGAKGtlvrgThON16uV8NEeAedaGVuonBL6C5HvPcYzjuLEQa2VOecTDvfyXR9gYui6utM
	iYRLt/eLB4x02NnznMTeK9obnX8z4NZJ/Kz7Q89vTPg==
X-Gm-Gg: AZFdTZeTDLZrYrfHP3zuRVbZaeWL1oUUFx403b0RRWXMmn6oNLHNJD+bHiE3NkfedAL
	KzwP4Zn+caLumHvQlkXlg+cNhe09IIasclMwdkf7xOqXFt4P1ClR81xp/9nnyRg7qGL7oWzHyEB
	gjGBxlNhcb/l31zPg1TwdT2hElfnbYwI6OOHwDSYeuv3qLuDzYwVmMVX4jdU/Cy+BDq+4GezP4X
	yGiRHZCaDh3UVyrzvyA2+SDQHlcsBX0SIRLKReJyy7+tWTk9SBMOm5X1w+8mmQ9vYf95NRMbDx8
	/j2J7t2Z4BUP4M6uZC6SwIHkGRK0VY45WiamdvNRX+8V6iuoUQCjvvbl6gEys1ZqDXQoNy0PqW1
	z+IchsJt5VJZrp8by44PFkCjK3qqWFinTPbQM1Il9bClQT0D4sKlZR8xoGL03IihmI6NFoEcNvD
	JLavw0eWlEJVyiipqIjxtjnBALmg==
X-Received: by 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id
 ffacd0b85a97d-4aa590a4fd2mr86407181f8f.24.1796179248920; Tue, 01 Dec 2026
 18:40:48 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201202421.32470.11331.01-rtw89-usb-probe-tx-anchor-patch@trailofbits.com>
 <9515171c935b4f3989a9b693e953c328@realtek.com>
In-Reply-To: <9515171c935b4f3989a9b693e953c328@realtek.com>
From: Artem Dinaburg <artem@trailofbits.com>
Date: Tue, 1 Dec 2026 21:40:13 -0500
X-Gm-Features: Aa3M54p8EB1dP2-QoKQXCqOtTGk8kXI9pFMr0-vI6qogGcbK7c-MgYeydawZUZk
Message-ID: <CAP3zxaDMM5Dv0wz33X99Rv26+F_G9KMHiMEMz0CBROp9qJWx2Q@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw89: usb: cancel TX URBs on probe failure
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Ping-Ke Shih wrote:
> At probe path, there is no transmitting data. How could a TX URBs in flight?
> Can you point out which point causes KASAN report?

Hi Ping-Ke,

This was not a physical device. It was an emulated 8852BU that we built
for testing USB drivers, and it did not complete the bulk-OUT
transfers it was sent.

There is no data traffic during probe, but firmware download goes
through the same TX path and anchors its URBs on tx_submitted:

  rtw89_usb_probe()
    rtw89_chip_info_setup()
      rtw89_chip_efuse_info_setup()
        rtw89_mac_partial_init()
          rtw89_fw_download()              /* up to 5 attempts */
            __rtw89_fw_download_hdr()
              rtw89_h2c_tx()               /* RTW89_TXCH_CH12 */
                rtw89_usb_ops_tx_kick_off()
                  rtw89_usb_write_port()   /* usb_anchor_urb(urb,
                                              &rtwusb->tx_submitted) */

Each download attempt timed out with its URB still anchored. After the
five attempts, chip info setup failed and probe went to
err_core_deinit, which frees rtwdev (and rtwusb with it) in
rtw89_free_ieee80211_hw() without killing the anchored URBs. When the
device was then unplugged, usb_hcd_flush_endpoint() gave the pending
URBs back, and __usb_hcd_giveback_urb() called
usb_anchor_suspend_wakeups() on the freed anchor:

  rtw89_8852bu 1-1.2:1.0: failed to setup chip information
  rtw89_8852bu 1-1.2:1.0: probe with driver rtw89_8852bu failed with error -110
  usb 1-1.2: USB disconnect, device number 4
  BUG: KASAN: slab-use-after-free in usb_anchor_suspend_wakeups+0x1b/0x30
  Write of size 4 at addr ffff88812af926d4 by task kworker/3:0/35
  Call Trace:
   <IRQ>
   usb_anchor_suspend_wakeups+0x1b/0x30
   __usb_hcd_giveback_urb+0x1dd/0x3f0
   usb_giveback_urb_bh+0x22d/0x540
   ...
   </IRQ>
   <TASK>
   usb_hcd_flush_endpoint+0xf0/0x250
   usb_disable_endpoint+0x198/0x2b0
   usb_disable_device_endpoints+0x9e/0x190
   usb_disconnect+0x26d/0x940
   hub_event+0x24a8/0x40b0

(The memory had been reused before the access, so the "Allocated by"
and "Freed by" stacks in the report belong to the later user, not to
rtw89.)

A working 8852BU completes those transfers, so this should not happen
with real hardware. I sent the fix because it is one line, matches
what rtw89_usb_disconnect() already does, and keeps a device that only
pretends to be an 8852BU from turning a failed probe into a
use-after-free.

Thanks,
Artem Dinaburg
