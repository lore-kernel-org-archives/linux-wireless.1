Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798469114;
	b=CUREhTjlCpuudYqN5g9yACiCuuBeaUEhTo+WUPtwjeooxwqAtipoXLn0JjQH54EYyb5E
	 +RsrXdADX7bN8b1d292c5NGxCMWT8HYZf3SmxR0mRCeg5SccxjlE/xdbjhrUXF1xyKnLD
	 KlcAYNTD5yUU/m8pTvSDGwkBK3jeP2rzf+koYapDuvgp38xmZI+qqe/4TyshsmS1WnYrs
	 4eRYtnSbaNClhZDVZeQ1IudqMhIewnFOmeoqnRS6ouj1lXiJFkviIIIVrvuKHLeQ8Ydbp
	 lS/ektBlbIG/urlIOhYjyJjjag6p/3C1+PVzZk5DM3gArwwsI+ZdgZ+F0gZGK24RSBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=50FAXKOrvqFmhKhnJTzIjn2rUXXlTnfq5U7QO/Kdyis=;
	b=elhSZcSJWCkig6as7XnkOeAWJVzZCu1MngrpP3EpETYulBkXKON1FX6d0tRNSimNzDX9
	 yDhlSrMCpjfdhneDA39haMLG1OtECuxOpaei6Y3/tWpvuCBoxcVxbjNRfotMEMhuneoJa
	 p1lx4OHDRkWrXv7oVcwB01tfii7dM3XeuFSvJWNmrHdWHks6iVXsleu02XVXvU/YIN6sJ
	 jzAQrgQFSDhOP+/VgO/qmsWTDq4Yo+YfJXPczcqcyHoUyK5COhhAZxuRQXimu5hkpgCmY
	 cPALuXD/SMYZ+vfGmAcbORulWsCgbAzs8/l7IhheLVLOaOuH0rjkDtfnpl0O1+dz8zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXgksVyP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD487606A685
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 14:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD487606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXgksVyP
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so39492095e9.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 06:45:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798469112; cv=none;
        d=google.com; s=arc-20260327;
        b=rTYl/XRxiNjYMQNf5PmZxq5E6xD9YMuSrrQ0WkTcnUQx48F2v/npRYT36NVYOPIH/P
         /oqZF+/ymh6IsLvs1mhMRMDram3iaAXsmDIPg5ZrI7c3u6c9Ovxn6/UgSyQjtcvvW7MW
         VmNkeAWtDICt4eN+gRkCZKsLguOKyi3j3FvFAIGEQ6PevRf6PtAZBGd2aqELk2Yy6X4R
         VRDcoumL+UZOKT6sTy7I8FO06/O/+PiiIyhE79DKemc0NMR+q1OJAT8U+lcwvYBvrRxe
         Hj/QK6KXN0FhNyDtSqXh8u0MuZkwmiMFs/sFFD9P7T1pynCkPq9yj5RkeOim915x3EVM
         zqug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=50FAXKOrvqFmhKhnJTzIjn2rUXXlTnfq5U7QO/Kdyis=;
        fh=qW0phhq3fb3oiohK/Mu9j1KY1zyRNiiioKFc5anvatM=;
        b=VJAq6fcvUJpJ5VF/JvZ7klBnN+RegWn8Px+nhq92UT4e93K0YkLAyUosE3YMhoGt8J
         wUmEu6mS9keg7yq8HeWEQ5JKeSS4Mj3Sg2mJePY2+Gymc7xxjm3mWxQJ4lvfhr/LVfe8
         JopqyBLNgbpTiXEXdxo1BzF+OBmpOo0LEV7mqMDfQAT00gx3tNJOD+Co9YW3DKvLl6yp
         Hg3j847y28dyXYZDzHpJzptrFvmslpuiBzqdvSTk1R3914nLaUQVfst9kuKD+k6dP1Yk
         yVLbs4fZvdg7PUG+ZKWS8QFSAxUzzJ4g2pszltVnfoTWjSJz3nuVn21zYgUBcKrY3i1G
         rcyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469112; x=1799073912; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=50FAXKOrvqFmhKhnJTzIjn2rUXXlTnfq5U7QO/Kdyis=;
        b=KXgksVyPROQeynAeaSAkhFFj7h98/suttsOqTVVxPGPo0tZ/LKZaFWU9cd1kI+/7E1
         RoVFTIDnI8Q3BMQAj/4uz9gKjKt5NOaX53kgulUIpXpqtz00GfVLr+Jl7/aP54/eFkkm
         rQ9LG+6xprtugt8OS8TAyH58DeDin/Rs2BiGgjU8kQxoBLT4yZzinyYGD5cMT1/rd4ED
         rEGbQOrrr7VLVy6/Lf0yo1LEH3mSsdg0qnSER1AW39XsE8mUpAbJX36BRfvSt/J+yELh
         MIvqaVgNPP/t9gpcMb2V9YEYeCJojKbSBj7/jBdwrMMdRZsElibTt/xe1vJVRArpBbH+
         Ai/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469112; x=1799073912;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50FAXKOrvqFmhKhnJTzIjn2rUXXlTnfq5U7QO/Kdyis=;
        b=hAh72o1KDr7Da85X/wEKlZG48jtaW5EvnTj4cVKK3IE+YIuHrQsScYpFsqaJJSFMvx
         CoRy5D7JoTnyRpBG0icEHXzuKahjF4x5w65B50SuWx+1/zAIvFBR98IwC1HfWDh0SmBf
         vHnJaObmT6notHDuh005g37xfz2s7DenhJyg8POZdc8iicdLPZwazzHu9ktt9//XxjQC
         S1NxYy7vqbujN7x5XGuQOp6dw1LIZWibcMiWAnYUISHowlUSH4qc5oLQDmgOLv2gUY9A
         ZpeJxW7I/d7W9gxZJW8JRaWib7jUGYf+aV4p6X8NywnYZHoBS6ByIwyIyEcZWhBLWn3Y
         hBqQ==
X-Gm-Message-State: AB4q+uGJG6/rWQNyiJFYW9LOaMQVNchHad//dXDlc8qSYxqIJ5Sj/2tS
	4m0sZ9/WF7OIQOkvUrkOv9f4ZYTDHUKYcSJB8Qri1+TbOm7tHco30IF/zTt0Qtw+IwFY+tLT3CC
	+vNEmwwGoGxi8HyZzW4MUJIDIsxGHvyYsaeuP5yc3mg==
X-Gm-Gg: AZFdTZfLF0dv9emj0pY+kN7ybDdTtUA+qO7A4JS7j+PTVw1FfwITuvWfnU5QrH9WZbd
	cO4Tr+J+zeXeAYcpJgnpBL/vEnBQ+9eCN6UVA6P4YT0IEJN6j0Cq7w85fVplXxokJNijG1WQtPc
	W5Mh2cqdQHftKxbDaNVjv4fQF6N3OGvQCNHIWwl1epUNOW7gu0v+VAtfDgLGudv7Lw1HVilT/JD
	KnuMJvb8OBVbsqvln75vbj+IWIvwWzKBCzZDq2tG/Vqjxvcel0h5IiLuDlD5aLWXEMEfaZ4wIhd
	mzytRCXdbuAKg0vL7Bu8HEpqGiM5IPWmvvTontC2dZAfvLe0gLNThXZQOM5P240ajsJpMWJ1ZDB
	c3kDtpqdayQPzKiPQU4fQ8nExZiAJvXRRNNeYxLqgfSVPuIjIs6XkUgF2lXg=
X-Received: by 2002:a05:600c:4e87:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bdcf8bffccmr325331335e9.33.1798469111920; Mon, 28 Dec 2026
 06:45:11 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Abdulghani Jasri <abdulghanijasri@gmail.com>
Date: Mon, 28 Dec 2026 17:45:00 +0300
X-Gm-Features: Aa3M54ri3JPmYdX8gJIiHH-P434lmBthyFUZpeopINP6-U8W4kpti_7vReXbiAI
Message-ID: <CAM-eWRj0Zj=XmSbP34qHSDGxagerhq=vg=gQ+OJpC7k-y=mnHA@mail.gmail.com>
Subject: Re: [REGRESSION?] rtw88_8822bu: severe throughput drops and USB
 errors in USB 3.0, stable in USB 2.0
To: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I would like to share another independent observation of this issue
on the same USB device ID.

Hardware and software:

- TP-Link Archer T3U Plus (2357:0138)
- Realtek RTL8822BU
- Kernel 7.3.6-17-omarchy
- In-tree rtw88_8822bu driver
- Firmware 30.20.0 (H2C version 14)
- Intel xHCI controller (8086:a36d)
- NetworkManager 1.58.1
- wpa_supplicant 2.12

During normal use on 5 GHz, I experienced repeated warnings:

  failed to get tx report from firmware

These were followed by beacon loss and a disconnect. Subsequent
association attempts succeeded on both 2.4 GHz and 5 GHz, but the
four-way handshake repeatedly failed with reason 15.

Toggling Wi-Fi off and on did not restore connectivity. Rebooting
restored it.

Wi-Fi power saving and USB autosuspend were already disabled.

On December 15, I applied the following module parameters:

  options rtw88_core disable_lps_deep=y
  options rtw88_usb switch_usb_mode=N

I reviewed the system journal on December 27, comparing periods
running the same kernel and firmware versions.

Before the workaround:

- 8 boots
- 46.5 hours of active Wi-Fi usage
- 130 TX report warnings
- 4 four-way handshake timeouts during one incident

After the workaround:

- 12 boots
- 80.5 hours of active Wi-Fi usage
- 0 TX report warnings
- 0 four-way handshake timeouts
- 0 unexpected disconnections recorded

The first reboot remained in USB 3.0 mode for 9.5 hours without
warnings. The subsequent 11 boots operated in USB 2.0 mode for
approximately 71 hours.

Beacon loss events still occurred, but the original connectivity
failure has not recurred.

Since both parameters were changed simultaneously, I cannot yet
isolate which parameter is responsible for the improvement.

I hope these observations help with the ongoing investigation.

Best regards,
Gani
