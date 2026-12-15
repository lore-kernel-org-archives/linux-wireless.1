Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367969;
	b=mMRFG27YCaD4+IuVN5k6RYjgyDwDkurA3AEp6IGceR1hEjhyGKV+J4qF3+7aAtL+pHaS
	 uppWpfgmmdsECXQriRzemfj/rF19XPjllrmi2GQhn3nnspuSgSno/LUKh2wAg7TBK7WeX
	 Qzv59kGLAoCnaXiU/iUre0tZhInuRj+WO4VTLK2I+Q1m3ohyqKQ2htkMPu7R0SkZzpbIp
	 BL8LpWdvNqfz8DRXJtU5MUY3T2dynNrsooownkArvjRaakGwyUKbPsIF8iHUtMu8LDATJ
	 e/j9FMa0YUOVCT4XMmlvEFnmLGPLcumMJ04KnLsvoWJtivdOT1J8rrjB+pIiMl5YI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
	b=lBB3tbiJms1JWfOdUer4NFx07CBUkV69PVU3SDiwBoA4AEYOJ5bqNy8laKqHxYTl7FbV
	 XoFFDPH95d+6Aqy/yQb7rVhM4zgFaHIuyBoQIGszjjy023dVUV+xFDn6u1J300b8V6/bQ
	 DRdyuv77dFk7kh4Ia/N7JjEr3CSGZ1yjLRT5d0NIDEvJiUX2dTCyGGwfErVGd6H9IrpQv
	 /M8/VZxfPjvg1IDs7OviH4GYzI8QVkF+4HlKT3FPx7SSQCqNcrODoueqQBAxWDU0VMTvr
	 87/wUa9IGHoKDMa3H9K23h8P55PZFPS6QX9kU1maaKyf2uY1QXbqbG6y1XaEQSP+adQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwK0Algh;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF2A606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 20:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwK0Algh
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so698835a91.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367969; x=1797972769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
        b=FwK0AlghpQjCzjkmSJ31RJnQ3dnKDXR1rpAyN1m45Oncpm1NqZ7Tuz8Zc6aZdIangM
         9801aNnOeAFm3IMAxnlJV87J2IYTlXS9yQnYgiQOrY5EtJv6iKFkkCFwfs9TMmpVeu5k
         MA6wOq7oPbVS5iHsxoHNOnf15h5XszzGVHtlTLVoT7OZpaWjyLrOj8KDzxYqodMw2aRl
         6fH1b9kybT6Rr1sYD7V6GNKEC9EEMhxP0SO6PXzCCG+GETpjpSytnaR68f/3N4JtD2PV
         +W5BdB6Xn1zexqTKd3EiCjlVCndezVQaF5fY8ffQNpbhxAZ/3Op45lYTxO0dzbEusq6d
         e0Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367969; x=1797972769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
        b=aGVpIdGmLFufs9GTr0tB0ngiGRKtON5nn8lDz1lVKWSNz6P5q19t1Pa0Vk2JbXXY7c
         dLYU+W38L3c6Lzwf9pvprqThkUsrel9X1t8pATMcrS4at1Gsi0re6khqoLmA8aR7dPiN
         BaRdhJHDMyWfmsy9oSq3kK0F6vl0j0BJzRAA5CQroRn7DY0bsMltQt9A6sticFGM0hkm
         2O+BNWPUjE+S93+kHJ+MlLbTQGW4c6CGTBtT36gVSw6gZ6f553h8/MlH3xR34zqWCrMZ
         y2eXnpkJey16EWubF5SjZRMHvenMFfmCeMK+2mG55iNNxaV28+SlwPhYY+4q5kUHXkj2
         J1GQ==
X-Forwarded-Encrypted: i=1; AL+hErFL73naXle1AWiCIZj8FnzH+A5jxQlknT/cSik6xTra1TLkJoRaY6w2dHfHz67z4LLIzWUBLJgKyCgKhHvEyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfvL57zKktqZ+j1iGq1B0zkAOHASPNP6IZnrCcY5KFCCPX6ha7
	hI0Fxl0KMwFjn4z8kTqgFnlGGoEyxrUMIlnZ7LtCDxZmZyZWy2nUemRS
X-Gm-Gg: AZFdTZed10bBUWjwaYn2C1onJWuC498icyGh0YjGZ66ouvTtiPVeKuO4O1e2CjfdN3x
	JNoj82VGAHgaq0qBl9ZhU9ng5YZg3/frlR+p4CHrQisXd7tcs0XLvQsCARnETxqDy5y2s1LAQ/q
	4MTOJq/NLoklwWpCyTjcr02ctJjofe7Gq2bjNzC84MmPQ5O4bZq7Mms7H2puGnqnoVHMYI8R/ie
	EVSfrhh4ra93Ux4noiudU0FpbjoDiZBOs+YtYI1RKR+F+oB1pecqK3ERT4lfd/utihPCU5H1wfu
	BzAfQaYTCdemFOpHA1lkKc1uD0miZ4SejpbF4QHw7h53cJLPIRoUvXeqhIHunsf3PtNjfnwc+KB
	cojEeItOBiCnpt9lllCOWCj5NNdnbpebcxh8J8jegTLshvATdwmugxeQkitfpCFf7759/DAJpq4
	PdlnJ34i6tCBl9VcQ1o1qza4GHu6fFyqrj2r/+USFGI16qbu+bbZNALZ569EeUbDjtjDwAHjLCh
	nvmYVQlQ4BTBT372AVy2icSkqNzxIV6M8wrT+OfoUNK4krbBhSXPOV1WIHpv2j9i9kScj7nj9V5
	gOFAHXVjc+Owm3bHSEBx1oxwUoug0lfuPz9iHykcMauAusuBo/8FlHoRLFd3CWPyOwex
X-Received: by 2002:a17:90a:1681:b0:3b9:47d2:d160 with SMTP id 98e67ed59e1d1-3b947d2d1famr359054a91.9.1797367968690;
        Tue, 15 Dec 2026 12:52:48 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm5938262a91.10.2026.12.15.12.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:52:48 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: snakepilot10@gmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	lovekeshsolanki00@gmail.com,
	pkshih@realtek.com
Subject: Re: [BUG] rtw88_8723de: Wi-Fi and Bluetooth fail after warm reboot
Date: Wed, 16 Dec 2026 02:22:32 +0530
Message-ID: <20261215205232.25377-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+fxq6gUYJf4L2r5ENQAp-g9TUvQ=2XSj5w985nqdwSxC2Z1gQ@gmail.com>
References: <CA+fxq6gUYJf4L2r5ENQAp-g9TUvQ=2XSj5w985nqdwSxC2Z1gQ@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Snake and Lovekesh,

Solved & Fixed.

I've already worked on this issue and tested my fix on both Omarchy and Fedora.

I've submitted v6 upstream and am currently waiting for review and a potential merge.

Warm-reboot fix (btusb):
https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch

Wi-Fi/Bluetooth coexistence fix (rtw88):
https://github.com/sudo-WearTherinG/rtw88-8723de-coex-fix

Upstream v6 submission:
https://lkml.iu.edu/2612.1/15501.html

Feel free to give them a try!
And tell me if it doesn't work on Debian, I haven't tested it there yet and will add support if needed.

Regards,
Swapnil
