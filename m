Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798633131;
	b=qlmmYkN46UMrsO3aYiMW4Lbntd2dbi7zpkLfwz0z8kLyvkTSPs7pzGp/xIrK+szkGSrl
	 Hnt0BZxo/nnCEJR10YbhMRZWRpEM+kbYDIXic+s2EfRJMsRLCo1GTkEcUoLXrdjDovNOY
	 He7aqgn1WCiHveDLWA2DWKcrzfLa/mUz4V/XEmmVl1bZEg0zfn/ddL1iHgdWInrql0eme
	 M5fTYbSBv4fXpEb/VKfw7GMnib41eMj9wursUi3AGobYcAA31k0XtUkSiKAx7OhKZbcDy
	 sletHNN39G3GbCLpcNl22xq+7wtm7L9zDB54iXo6aH0LphhmiYpVqNZa1yB0QxHHRiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=YR/iZ0zLmG6v39q/2gwET+796mYu+5ms7tJqvHOLC5I=;
	b=U/xebFzqo6RjTBIC0kJocXVOioziqidOP6bkvjYlv9Xdzt1FyLwhfDDjiQ6moo6UrOil
	 RDGD8etP/I6fcICNMxjXi8/dQFVfYwQWlaEXezaKABUHu4JfQiYoQz02Q3caYBzgbqB88
	 yhi74qfs1Fo1FLTCn3Ru/ONpRAi9zy0zD7IbDI4tK6cyMP9p3y5/uyH1ZI9jzyXKlTX2A
	 r0QS8Iu0BLmhzN+pq4FQTS0WlH5YV4uZ3vEHkTzdytulIBGrlQK6Uflq1IF8RozgEa6Wz
	 CRTKDzpj5qmOpVDSA4bEAiIdUmlDzj+NAOEoeNpeiPbuwdQza8Bq5PPHXl+26tbezqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMnicOBR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E2B606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 12:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMnicOBR
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9249317bef0so16156146d6.1
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 04:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798633130; cv=none;
        d=google.com; s=arc-20260327;
        b=U0mep5xLavtssE8A1fVHx6BvKaG4ITBTCdUFub3P+t6dO/X4fdhyQ5kXGy0OB8qOJv
         wLmgeCPpLJT7DrHr0GiRsabJhXNcUwFzPMYKQQiY7IgQ1jGkGNVPG1UZaDepuFflHEmM
         ng1Jgtzv3uHe8kSRWeyEsulHmhMRC9zsgvHgfbeeUMuo0E5MpmVVm4jEijhjTNuyDvyB
         KYp+1UJzRt/p7ajrss8X0pnDC0QqGEq3WAsN2DYUzgrAI5MCuVmvNlqONLi334EJTOHi
         lGZC2Qyr/sF/3PgzdQIvEp0hrMnBhyKKJkJTTAxoVVB+n68Fss71SGVFbw/vN5F/UIRx
         MAyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YR/iZ0zLmG6v39q/2gwET+796mYu+5ms7tJqvHOLC5I=;
        fh=gYa7MctqWn9ny9+0FrX/I/VHj5o2BsykxjQo6w5MEsE=;
        b=qa06yfwK2S6Z9ptAtriKNbHcSwTfsKCF1UoQqCrVc0iLvWwpGSf7080MX/+PNnzYHa
         IVyBKpW0hvYxEV513NtfXlKRLFI2M4uQWWLEkPDSZdSyfAEb5MT31oEKuIa3URHEVoDE
         8zDUFPk0iG+qfMPdAgcnTlA54rFzTdXkVT/zVkEOn5ThfEDmcggsX8Xh0dJzA+YnSj9K
         /43Jx3r23oCuh0dbW2ZTPth0g1g5NI6K77AIeorFYDq+/bs9fXWVwZaSSfzouGK9XZ1i
         I4QoZyESLPSMc1COZz7iogdZX1H+/8O85Poi+wTQffkS9RW+4hv0pZzii9oxEBMxm2MM
         yPZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633130; x=1799237930; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YR/iZ0zLmG6v39q/2gwET+796mYu+5ms7tJqvHOLC5I=;
        b=iMnicOBRiD+xHSZm9JVUIYSdsDLCSoH6DZStk3dqC9xq/n58HWaPGFl/kS5oGTQZQ6
         2ojvOLHkI9SGLdMoXBmtA8oqo755n+j+Wx0ShevKeCjGXjRTpR+W5c5LiWuO/SxHEev5
         AxmGc8jEUIfSRq+QY2HS7Us6QOlV3NjIqTI4vX8WgZuatqz7NZPBvGsJb5JKh7mwHs/k
         gEFQqXII+VGykR5Nh6bvxYRmi1HpNEj/50s4bqEFA4rxhk2YIiiLL3N0Z8oloVPzTfbW
         oZ2SR+cyRiT4rW9qRdvN2dTvQe6wgckLyK1vujLlIshCUPLyKS8C5la6gWwXuPvfU/ql
         CNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633130; x=1799237930;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YR/iZ0zLmG6v39q/2gwET+796mYu+5ms7tJqvHOLC5I=;
        b=MdVE/6J1rGJSG//AidUQk6+7v+Yt2h+zyp2mzYWCIiNnORdwTVz4hvwJLVoXkVbZmb
         Dl/43/chmVvvr+kA1C9+ULN6Vf64Vqwqe2Py0vA2QN6QKYw7jCLi166xmtURV0JppbJg
         ASgfBw8OxUfJwdIQm2A62+UUTOonmBn6b59RP+h4wWYajO6C/k6KD+MPR5vr7qjXPz5N
         XqooJku0XgjPA3bFo5bQDmjSWTqh/++O3pTZ8qHRllTZrxla36hujbZyquCi3lF1hWne
         9akEncAzJMG5AtKkdVgwzY/VQzZCooHGLTHnlx8azVp2cGOYYAJONDZ4WFEnHP1Izg67
         2cWA==
X-Gm-Message-State: AB4q+uH+iy2rTmm4YKmmIF8lMmMCWemfybqKZ36O5yecS9vgSRTT0RI2
	Rv+oQEBz9Sr5xAC8gE4fLxBPirz1uHZ8KkkMKHM28cNvuHq3Vmm9b4Fnmyx8zx7mc94J8POJ0iZ
	Pl62Elp0aO7tZFi6eTEgwMMKi+mlJ6BoDzrk4v5AeBw==
X-Gm-Gg: AZFdTZdnBRiqyFrnxP1Fn8Gn1iHF+qzE8zfiXdXXGUwBwIwvvZqdUPMOnRj7YysGo1+
	6Eh0HxaWueDJjexKN+/QkGZddehucBPmAHkZPonRZG4cUbo+oxkP7e6roqhzIJ1ka9QtVpT3Ubu
	wYrzT82fkVy78Ag3obEuopvFU7uAE8N55BNltRBLJ6hjQkVrncaYgExpMLjbtTSWSr4oMl7asRk
	7PPDEZJfqDrizx3/VzY4F9q9T2Mb2hLEjCeWLNDalREypeVYT+ox/ylPdo9QlmcmjNi+jUwI/Pd
	l6wJ5w9kyPp9zi8aVa2dKtWKfgiKxnZVhgIV8fhSiP/i6Ry0Y0gm1+n2p9iw6hcP5QsPeDIRp2t
	OsHGGAkbhnSYqhTsJRYo4ZoT2Gzpka3WnM69TLiVHYOsNKSoPGtMKjtr75A==
X-Received: by 2002:a05:6214:29ed:b0:924:79a6:adab with SMTP id
 6a1803df08f44-9249fd131f0mr612186846d6.5.1798633129924; Wed, 30 Dec 2026
 04:18:49 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mayank Raut <msingh2127@gmail.com>
Date: Wed, 30 Dec 2026 17:48:39 +0530
X-Gm-Features: Aa3M54pS-6TeShZSBCbIeFZ-Lw7x6Zi3fhklqVVgIk9cIJIeBq-aRsRnIcJBqds
Message-ID: <CAEsGsF=qbJ_28zJnP4Jzex4akEqO-XvsrX785ABUynKyEoLSVQ@mail.gmail.com>
Subject: RTL8822ES Wi-Fi and Bluetooth firmware in linux-firmware?
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke,

I maintain a Linux distribution for a set-top box (Jio JMSC200A,
Amlogic S905X4). Most units have an RTL8822ES (SDIO Wi-Fi, UART
Bluetooth). Units with an RTL8822CS work with the files already in
linux-firmware.

For the RTL8822ES, linux-firmware has no files yet, so for now each
box reuses its own copies from its Android vendor partition:

- Wi-Fi: rtw88/rtw8822e_fw.bin (and rtw8822e_wow_fw.bin for WoWLAN),
  extracted from the firmware arrays in the vendor's 8822es driver
  module.
- Bluetooth: rtl_bt/rtl8822es_fw.bin and rtl8822es_config.bin,
  copied from the vendor partition (firmware version 0x311fe5e7).

Nothing is redistributed. But this only works on boxes where Android
is still intact, and it ties us to whatever version the vendor
shipped.

Does Realtek plan to submit the RTL8822ES Wi-Fi and Bluetooth
firmware to linux-firmware? If so, is there an expected time frame?
If someone else at Realtek handles the Bluetooth firmware, I would be
grateful for a pointer.

Thanks,
Mayank Raut
