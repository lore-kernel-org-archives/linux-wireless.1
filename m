Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545608;
	b=lTf0o+d/l+6NMhAKLWHgpD5SRLSm5rrKvbnObYh8PBvFILHAiom4dBrSCfBJgA1Z7WZD
	 OIq8vPBzxYEdvsD9wBETrSc2I1iUZfxVVgl0rZGU/nHjZsh9s2spbIvwleN5+rFPXNtcB
	 bXkQV3U5JR+hivx7ApZoku/O0lDeHfUH6uCW5jHwggmikEH4CEqwGTazPoh/V61ujoLla
	 dLn1R5AdLJM6ewYwfL+nHgLdEeM0o6MAmCCOaLm2oBjGHqjUiwnk4BjxJQqnLfvN+0DWc
	 Qn/zOKxvKZb0JWMamVGQxuHK9540rycSiBLI4tnhUjDAr04nCIOQtrOFqnjoc76Ydvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=9LSnM/1QoOkg/UQ+NlaM8AyllpMrd4xgNRQvUicZ4iM=;
	b=bLxkE7fivuLAJGQ5m+M2/fMbjuYpnvcE70SwPJ2whERk4FwPLBbUoYUvmZy7sW3kN8UY
	 mH7MzTJxDn7/5p1EzVIrK8sFs2xvBb1I57+iIoK+yxqQ5a5siwuI+TBadu6WGVh33yMmv
	 cFv7WLTwe4i4I8dRTjiWObjjk+ad3yik72N45fAuS0nqfK9NtcfYX0smdeb/Sju9DMyqi
	 zvdoiLHxW+eWxatXA1n2+Xolo6SxL79ATty3v1Ihm92B7vnTgxreRrzCemHEhpyAie3zY
	 jRbTLGjq0oUh4Do04osTfzLnxWnvjQzV1/H5GN+NhKVvL4fernLpvacthOr9iFg65pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEhFRKkW;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94016606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 08:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94016606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEhFRKkW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso20993915e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 00:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545606; x=1797150406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9LSnM/1QoOkg/UQ+NlaM8AyllpMrd4xgNRQvUicZ4iM=;
        b=gEhFRKkWgDAo5Q7PkgZbqLIT7kNuVupnSWSQFu3pXd2ka8PqoZ3dOHQjaRz1EMItj2
         zNrpB7Ffl55ET5/yyc21h7EOlR3hYmvCUpADCu3flzvnmKo1M2A55/F0pjePhqUhOenm
         hwX0KRZ2ekxpcmNuaQ6+Vwel38czYqk8m6Uq6wbjyKbyn1PMRlrORcL6BzNnaK0HguuK
         6LXtgtITh0IfAnCG917ohqHBV0mQhs6AyFeO87H5m86dztcu0aBEwTrAM5M/Qgfpf0ao
         e+ArE4TrQJxetmh4mdm4xJrV+d/gJN3eUQMZLgshnSjtPuRxobIe78tTM+vEts1vjh4r
         gt2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545606; x=1797150406;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LSnM/1QoOkg/UQ+NlaM8AyllpMrd4xgNRQvUicZ4iM=;
        b=aqVfrA0QDa5cuzphfxYbENmVnic4F3CZBhl8Cy0gOLjGr3bKAH7lGnih/IDqt7gfbN
         VXn0+V6yQdScKZwUK7rmeTa1zuZOn8bg7xpS8L6agySOo+JKn2XVhmXui3luhRv7O3U7
         VZwjVMY63WADJ3DNcy2blMx5RvTmHgQsCOVXPQ94quqZNb6teHDdat5EZ3fkzWlA6JyC
         X5rkJymJvpjYThzPDDAm0DkT32vVxqNazwFVVQJhtZD+VxJ1c3qz+Oi9xvSxiGBZ+T1h
         WxSyCqa1+YCIKWvmI4wBsipQzsWN9Be37OiXsC19pP0sIIgE6KvivjXhEf6vX0coq+gh
         9ZnA==
X-Gm-Message-State: APuU4Z96+Rwa8EhoveTYvW/EuCX97S7ULvCdGgd1tAEGGIvIfKl+PZgN
	j18QbuB1Ks9EgDmQOW+um7CklQFuzC+0mGY6qUeTW3apnvLt1NLhexG90pZtYA==
X-Gm-Gg: AZFdTZd7l6j0BPi2O+xYp/zg3WX7HR+zezO3qva01XnaY85h72sDhW42Gux//RhAEKv
	Dpyr7BMGU66V4zMJrTzlNgHkgyAjaY1MWvzWVeZlms8tGqV+hV6HdhvFGN5JShioiEo8q+ba8+Z
	tCBNOROn0cEohnhgNSRVXt6RvX/n/GeOMG1emQP2DAzJ+caqUj8qrLQ38swdLdCzVMJ8+EJRmhE
	uhK+kCpEJ+nGTWnwJafG4ZqSBn9vtRtQI+QNkLiH4KnoVms4QTPP/hN+Rf/+TKRQ3i8dCs1dvuE
	g2WHwNL6Jzr5uBhzXthIkhLYXhZPZ/WwYYS61TqHDFSB8jvCY0lK5JMRzh3x+cljC/X45V5Mc1e
	GnWGArI6ilif4DJ1yBULQHNbhr5CY1QyZwt7Ix5MVCPM7NOTHHkh+JeVH3ctXqlrmScSdNbMhh9
	Pwo9leElcwzZY3btDeh3QJ3IS3re3gLCQA46g9ZD2urOZQISmFbdFOe22AHQQWKwKYaZigL0BjL
	IPjw5yA91lx40cyXmgEu/x+pObLTTCyyq8wJwYpP9jKvaocz3rL/AAm0XHYDLUkNySYV3oMASeX
	9EtYSlzIEROFFoAz6e7VpzRsCe6mNuJt9VOtDo+pm+FYhxSNmxVUJbgV/G6hxL35NhDzfbVvhVJ
	/24In3POUTA==
X-Received: by 2002:a05:600c:1153:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bbeb8d50c8mr94161645e9.22.1796545605793;
        Sun, 06 Dec 2026 00:26:45 -0800 (PST)
Received: from [192.168.68.76] (93-38-29-24.ip68.fastwebnet.it. [93.38.29.24])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm73363265e9.3.2026.12.06.00.26.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 00:26:45 -0800 (PST)
Message-ID: <3c426714-0aaf-4a63-a6c4-e4615823661b@gmail.com>
Date: Sun, 6 Dec 2026 09:26:43 +0100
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
Content-Language: en-US, it-IT
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
From: Andrea Lodi <andrealodi85@gmail.com>
Subject: [BUG] wifi: rtw89: 8851be: "c2h reg timeout" adds ~14 s to S3 suspend
 and resume when WoWLAN is enabled
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ping-Ke,

On an RTL8851BE (PCIe), enabling WoWLAN (magic packet) makes both system
suspend and resume about 14 seconds slower. During each phase the driver
logs "c2h reg timeout" three times. WoWLAN itself still works: the
machine wakes on a magic packet as expected.

With WoWLAN disabled, the delay and the timeouts go away completely.
Two consecutive S3 cycles on the same boot, a few minutes apart:

   WoWLAN off:  PM: suspend devices took 0.469 seconds
                PM: resume devices took 2.057 seconds
                (no rtw89 messages)

   WoWLAN on:   rtw89_8851be 0000:03:00.0: c2h reg timeout   (x3)
                PM: suspend devices took 13.997 seconds
                rtw89_8851be 0000:03:00.0: Unknown wakeup reason 0
                rtw89_8851be 0000:03:00.0: c2h reg timeout   (x3)
                PM: resume devices took 14.122 seconds

This is 100% reproducible on every suspend/resume cycle with WoWLAN on.
Because the delay exceeds 10 s, the kernel also prints the
suspend_test_finish() warning on each cycle.

Setup:
   - Board: Gigabyte B550M GAMING X WIFI6, BIOS F4 10/28/2025 (AMD, desktop)
   - Device: 03:00.0 Realtek RTL8851BE [10ec:b851], subsystem [10ec:b851]
   - Kernel: 7.3.6-300.fc45.x86_64 (Fedora 45, in-tree rtw89)
   - Firmware: rtw89/rtw8851b_fw-1.bin, version 0.29.41.5 (4bd6ebac)
     (linux-firmware 20261124)
   - Suspend mode: S3 (mem_sleep = deep)
   - WoWLAN: "iw phy phyX wowlan enable magic-packet"
     (set by NetworkManager wake-on-wlan=magic)
   - AP: WPA2-PSK, 5 GHz (ch 40, 80 MHz), HE

Things tried that made no difference:
   - rtw89_pci disable_aspm_l1=Y disable_aspm_l1ss=Y disable_clkreq=Y
   - rtw89_core disable_ps_mode=Y

Steps to reproduce:
   1. Connect to a WPA2-PSK AP.
   2. iw phy phyX wowlan enable magic-packet
   3. systemctl suspend, then wake the machine.
   4. dmesg shows 3x "c2h reg timeout" in suspend and in resume, with
      ~14 s per phase.

The kernel log of both cycles (stack trace of the >10 s warning
trimmed) is attached.

I'm happy to test patches or enable extra debugging if needed.

Thanks,
Andrea


