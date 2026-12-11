Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010622;
	b=Gtl7EsMATyCZTVzOHj2Z8LO+Z3GnMNXDMRVqqjhDhRbznG9zkvgSrlyB3MrhldackrSB
	 uY54GnLuLqdaAiBunJW9ULUbvHGlUU8A7rdD/cvg86ks3w1ERvj+Msg/HBC36NH2qkoqR
	 gsmiH6sQBucDsjrO8mjwBOFYY/53JRl6Y/mRGqUlJhuPuugzwUrYZrDLL5ybHRa5DaFvH
	 kyU1txK5yguiJfGyxLBlkUUnM1bjpTFhWxMT5fi91Dxd7HouUb2plklEysGrvhKmudLR3
	 IwuoZoCFci3ecVRtyO7W3vNuMid5qsgduOS0hdmw3Z88mBauTc1W/T7+l9GGc/QXFqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jAMtx8tjnlUtsdmpoFTIFdtI47r8iq4Rztc5Z+q5bQc=;
	b=owqlNthgEBUhH9zBwlbWAmpdq3Up+PsoqJGdeFlqXcL+dwraSR/UBgy8v+mqsTl+aPAD
	 PLO7EEUis2jx3lfYOahd72rKTU8qhATYzO4qk4+179IwVMqnIaDmmQHG57HvrWcDBCOrG
	 NJ05lUq3uZaulgn8EDSzeHuOMW483SDLi/t6ZZRxciDfU/jgd9rgChJ7JvkAmUHh90vOb
	 b2V9PXjYmfF+ceJ7Ze3dnSTCwXHuWfXmEgSJBloXIU8pXwC69G82hdBOX6qRiTwOb0Gzs
	 buZzJ+uZd3aTAo++mvhjFtDwQBGtnMutU5qnsYLWnnBlo6D/9v/6DFpFZBRwbE+1Mog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8nJBnJX;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3F7606A327
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 17:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8nJBnJX
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso2165803eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 09:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010621; x=1797615421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jAMtx8tjnlUtsdmpoFTIFdtI47r8iq4Rztc5Z+q5bQc=;
        b=I8nJBnJXP7IvDNYXNlT8kmvcsbCIJ5Asr6jy5vNVg/wZQ3C1TNqOxjSpfnMCm/z46H
         nCrUfSVeUNl6j4ruItDJlEwWsUuoK+epmbM86XJRW1rxuba7XmZdM4tlm3+deu70qYtC
         UYy1Rzu1EwtDeYkXreTlJMeWUC2VZHOpsmLvmmIPJbecfXYw0wkog4Y/UgmJ8E9YvX4r
         DMaYrr0PsN4VSFbW7w9iBi8OaPxQPC04FVxuXojgHlR6v5QIMRB3joe3+2YuF54i6OnJ
         Uq7JAL449jOuD71Ud4YEx9rh5F2zW2L3nrNMgqAz3eh+2860s6sCwEanzfvr/XxcmEY0
         0uEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010621; x=1797615421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAMtx8tjnlUtsdmpoFTIFdtI47r8iq4Rztc5Z+q5bQc=;
        b=ZVTKeBvBPQ2dbUqWmNvxyIv7wdVBN9zFZedLvoP7YUM2P1fXDPT4sNBjRCvQOYRLXN
         TtbWJ58XlIoq5LBjYJSWMmQzH+b9wiCQqr34/IbxIU/dkoYRtwibMs6a2ymukvNjlyvy
         Dt5r95h0wdz5+n8FVWN2ku/HAMcOzVunK5gBlk1mDnL33xwJAI+06Y7cKnIFMmUA/GpF
         f0JkYCZ4FqcR6jVf02FxmWGq/TwIxHZ11pbxQSxBd8fu6HqfSnOIu/HrHH8W8S/urzHH
         ik4a+0gwYeBf2kCzsDbbk4gIQACtNi0JuwABBWngtQDFctpi+v8TAgwtkESWk9suSdRj
         UBJw==
X-Gm-Message-State: AB4q+uGVFjpcaCoIj5Rig5OnAL4b9QX8qK97SBU0Ktx9OHl7Ic1GclbP
	LGNMIXULLJQu4yt3Tq56mPdpLQVkJ+3hcVoU3ECF2GF8/37IDOmGgXPdPBedqNdD
X-Gm-Gg: AZFdTZdXE5VWMPHytpk8BWnJQJEHJbLnO2VvHoTrIT9JKwNPN7HH+uJJuI1FeRIOnvR
	BpFbpGWlANRV24LSioVKaePP+7RCwKCgcnp/7+NGvf/7BVyrsRpOnhyIMwmpEbstPtoBQgxAVGf
	X2jkSnQNrfpstr3GVAyMzzLPyVPujgkl+ZmCLnszs12Uu1rBzbR6pPIsOsEyxmRIE8mMLnZrRFw
	FhHMCs3G5qcSi7bmDi3SbdiFgcTk7pJRoC2XqcuX7sKPUfWPjnLEix5AamajYUfSV4aZ4xLgJdC
	RXsax/dMwYc4V7Mnr88+I0ize1EpyaYv6Hz3Vx+vVOqdDVG5IxBMuWaUR6BQPWNHQZ5ZOmWSPb2
	bWt6iCGRKOX8esWIlOJRJPTDC9qlULJehJi7XMbxHF/hivFjNB90eL+sxt4DKBMZGf3XahpTjM4
	YJPDHW4/dCbfUYQOLufGmCbLju2epuOiqBJ/iyxCWpbIVhXtxFN8/gOGA975h9D7NefMjFB9pA2
	K/1I7CAGB2ejZOD6oo6ZUofkGK8nDSxhwgKSExnU+BBieIIodavjxRZ8TPC9BdOtLuh5HX842fk
	GfooMuKexv/UTeTZxTWX3tjOzs9IEFYkqTBfskiDmsk+hrEdrCiWafGlNoI09M522+Ysn+PoyDF
	mVTy7hbRUQNTsI4YDgz+fErmkNfh+aDY4iTY2OXGANWMce5sHXdMC8Q==
X-Received: by 2002:a05:7300:6d05:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389e36df016mr2936278eec.39.1797010621260;
        Fri, 11 Dec 2026 09:37:01 -0800 (PST)
Received: from victorlisbronzo ([2804:38a:a109:da38:e1ca:9281:6639:88b5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7798d30sm9084458eec.20.2026.12.11.09.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:37:00 -0800 (PST)
From: Victor Lis Bronzo <victorlisbronzo1@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Victor Lis Bronzo <victorlisbronzo1@gmail.com>
Subject: [PATCH rtw-net] wifi: rtw89: pci: disable D3cold on ASUS Vivobook S 14 S3407CA
Date: Fri, 11 Dec 2026 14:36:40 -0300
Message-ID: <20261211173640.9043-1-victorlisbronzo1@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With D3cold, RTL8852BE fails to resume from s2idle on ASUS Vivobook S 14
S3407CA:

  rtw89_8852be 0000:01:00.0: not ready 65535ms after resume; giving up
  rtw89_8852be 0000:01:00.0: failed to write DBI register, addr=0xB48
  rtw89_8852be 0000:01:00.0: failed to write DBI register, addr=0xB48
  rtw89_8852be 0000:01:00.0: failed to read PCI cap, ret=134
  rtw89_8852be 0000:01:00.0: xtal si not ready(W): offset=90 val=10 mask=10
  rtw89_8852be 0000:01:00.0: mac preinit fail, ret: -110

Wi-Fi then stays down until a reboot. With d3cold_allowed set to 0 on
the device and its root port, it resumes normally. Add an entry to
disable D3cold.

Signed-off-by: Victor Lis Bronzo <victorlisbronzo1@gmail.com>
---
Tested on ASUS Vivobook S 14 S3407CA (BIOS S3407CA.309), kernel 7.3.8
(Fedora 45), firmware 0.29.29.18: without the workaround, Wi-Fi was dead
after s2idle resume; with d3cold_allowed=0 on 0000:01:00.0 and its root
port 0000:00:1c.0, it came back after two suspend cycles. The patch itself
was compile-tested only.

This touches the same table as the pending patch for ASUS Vivobook 14
X1404MA, so one of them may need a trivial rebase.

 drivers/net/wireless/realtek/rtw89/pci.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/pci.c b/drivers/net/wireless/realtek/rtw89/pci.c
index ddb27c77..e31d74ef 100644
--- a/drivers/net/wireless/realtek/rtw89/pci.c
+++ b/drivers/net/wireless/realtek/rtw89/pci.c
@@ -4797,6 +4797,13 @@ static void rtw89_pci_d3cold_quirks(struct rtw89_dev *rtwdev, struct pci_dev *pd
 				DMI_MATCH(DMI_BOARD_NAME, "P3606CMA"),
 			},
 		},
+		{
+			.ident = "ASUS Vivobook S 14 S3407CA",
+			.matches = {
+				DMI_MATCH(DMI_BOARD_VENDOR, "ASUS"),
+				DMI_MATCH(DMI_BOARD_NAME, "S3407CA"),
+			},
+		},
 		{},
 	};
 	const struct dmi_system_id *match;

base-commit: 2e57a53c00d87ecfda5bb6ba4e7e62a5ac5052d0
-- 
2.56.1

