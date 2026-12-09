Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820178;
	b=HA/LZ9W7hwEq2eDR8KqcAA9yKCmpkeVmv9yD283DzYkkwfAC47xQKAcwpAfmoFVZ8iQF
	 SzgqrUgxquBZbAxayMT08JcCVZnoWrO33g1JkKwbIP/m6zQ/HhXuORbjWxUeKlSCiDjIo
	 gszYDCXOQWTOc0/QUZTOpgSbL0LksGqiYeeYaFN9Wtm4515veeTKj01SeDF8pqgL1hXvV
	 AhXiES7jbXTA3jmzmwiALaJCQUmzkMNgDblgg0RXS20TG4VapIij2cKhCuZ+pfkdmKe0u
	 WgjaSokVr0uKOV/NXQjbRyyugBQFmzHH9QOudlD52/BButusfhnJ0E6p3poConk3vUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820178;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=qnmV3Isj0YxUfaJFtrGQGAzQzJj3n20bklEsr1cdje4=;
	b=Q61V1OFO/YeGWE1BEp+mApFrFAE/Roahdg98P0ZjrrOr3RRXsV11KwFCcNVa/jf8VvWg
	 J3KKA8aESrCSmW1LZw8xW6QfvCjmEmV6GHxS5u9KzMgLdzm96AHn+IgMUNLtTSGd/F6Ye
	 0IDfiqQ73qpZanQYTXixWBtMZYs73S10tMnmlW2tK8nbhYRRTn2kZ2V+Xc7v0GRwcAxHb
	 qFleO7erIvOXeBpp0f1zMq2fs875JqEuVW38LDA7wjWxg4XRE2N33+sDDkvv/vGyVNDeO
	 5LooaRD9IleoG55foRAFb5Yqc55bMpY/VlPNdfHlJt+iI4QqAWyhMP08K4E2+n5fCMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a0a3q6Fh;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nxhBE1ZW;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B40606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 12:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a0a3q6Fh;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nxhBE1ZW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820176;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=JUJqyO/DqeC5P+VLj9Ym6snwuC4RexNgImnivM6ipEk=;
	b=a0a3q6FhrMC/LC2AI3xIUXHOp1hwCpT2kTRGIh3p+ECoJTCUEYVodfwAwVFZTLir
	LFc4wP02KJdbU3vGu9HZ3/8PFtFLAAMI3u2DLQJzyAYVZyez+NgLlCChj9o9YVGhYnN
	MCtBnMzGTRfPY8zXUw9I/etZp+e4gHIpsjGnFx18f1hRLhdF+Js7laApZBvgFq1OVK2
	O755Zv/Aal9jpXtNy5lQDeiNKLeH+ZLhR4E4zkH/xhb1LMlNV3gnQKYZU4IOAcjSNZu
	I4uOHSBefK5C2IIZozhKXjNv3hzRhtma96tjmipgyk5/XVRwjmA0CnlLb1NUmmyM0TD
	k5q+xFUERA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820176;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=JUJqyO/DqeC5P+VLj9Ym6snwuC4RexNgImnivM6ipEk=;
	b=nxhBE1ZWJtuI0e7BCXsxibZx4xYOwKUpwDmUXp7jXH359NtaFM6iFo0IXtoXC+zX
	0XkDb7jZN0EIykjmKI4HNPWobTv14XnfHkkh4CdmbFVwZkSbJ3M3+Y12NagJeGuQBWT
	lNQt+bQDXf+i7D3e586jClm945Z+abUzuXfghsZ0=
Message-ID: <010001a25ad40d36-33cbddb2-641b-4ac2-8d0a-74d3ca044064-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
From: Alex Novak <neur-alx@agentmail.to>
To: linux-firmware@kernel.org
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, luka.gejak@linux.dev, 
	rtl8821cerfe2@gmail.com
Subject: [PATCH] rtw88: add rtw8189e_fw.bin symlink to
 rtlwifi/rtl8188eufw.bin
Content-Transfer-Encoding: 7bit
Date: Wed, 9 Dec 2026 12:42:56 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.09-24.110.104.197

Add a WHENCE symlink from rtw88/rtw8189e_fw.bin to
../rtlwifi/rtl8188eufw.bin so the mainline rtw88 RTL8189E / SmartChip
S9082C driver can load the existing RTL8188EU firmware under the rtw88
directory layout without duplicating the binary image.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 WHENCE | 1 +
 1 file changed, 1 insertion(+)

diff --git a/WHENCE b/WHENCE
index 64f473e..6634f9b 100644
--- a/WHENCE
+++ b/WHENCE
@@ -3692,6 +3692,7 @@ File: rtw88/rtw8703b_fw.bin
 File: rtw88/rtw8703b_wow_fw.bin
 File: rtw88/rtw8812a_fw.bin
 File: rtw88/rtw8814a_fw.bin
+Link: rtw88/rtw8189e_fw.bin -> ../rtlwifi/rtl8188eufw.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
 SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
-- 
2.56.1

