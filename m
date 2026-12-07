Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635527;
	b=SXg2aT/es4HkD2Tj2lLxuK9KJW5Fv8N5TiGzCPs4hAj/Mh3lyNKAX9f2f2pfq4cAdbFy
	 +S9eEDqytZt3HLusV8p72utHD4k1hD9fFMj9VMSPuBd7LvgZqNpUATMQoglcxsSggjKj0
	 BaVlxit2kqlNVzs034oThY+575CwxbQNYiG3Z6lcdZvDLBi9aCMd18rhh9C6dat605bWb
	 mDDFmN4+Ms5hxlsr6LFFnBScDTvcNdlgWYEhM31mPaOGF0hAsLPeq5MvHtUuMsfjZvFwE
	 ItyfjVr2ox5atjMnEK/SUPSPPj3mOKfkCRLt9Tf5VZugVmuBcliubdenOqHbNrPJ2SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Htlpl/90TqerssLKKxtjSJtFVKgG17LSWk5J0qr1hw=;
	b=pKK0g8SLlYBOXYSXHuhJtzoUToBxuZtNvgtlvGRO3L0n4l4NM+g7Fay6mENpsUlZrXS0
	 1Fuj9aSTIe5jMozMMy/C7GY2wEM/KXvhusKKDOHfGcbT+sdy6b+x1h/uE8RqNEjF35GP8
	 Pd0r7gfYkVSEx3WeZNUe1rujunL2GeaeN3VJehv2tBl0sJoMp/DFa5mXNb1Bfl1iX291+
	 0iqiGL4ToJtDLfpvaqL91IPDXE9z2iwsXSXkG6axQyzu0qIMiAZ+2qblTGad5zp7RAQF1
	 l55EsUHizXNBJWm3lpKe6KH9i3k9eH3IlTkM3UQqqYFt8PWyFWvJFyDOusMrxtCTeJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J05RtgHM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E86606A6A6
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J05RtgHM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635527;
	b=QvS2WK7IbaHqIEGKQvay2/EehNj8nM7zqmQGuC+219mcAcsTHBm5s72tK0rtHqqiMJx4
	 vbym5DT3SgDvE/amCeVM21mPwiMfA0t4cWy5BKZYOrvE/Up3jYGLL5d3xe9Yqa7rscdgV
	 rGv8nxoX8h2mv9rIWekQC0Q1E8oSR5j58kAw5QY9xT8pHYCBk7EDMh3a+Cw6J3WGS9HvD
	 HQGd2Az+xKYncpionJaFCQaT37qMO86HIa9qBPfeJNITmMK15XdxxXUaz4bTJlli5G6Kq
	 ZnBCNg+9FiHQb2pSl0ClmO5kKUOXUOm6ElBKOi2nAMh0ETKDnJBsv9UkXy/cRsLrIAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Htlpl/90TqerssLKKxtjSJtFVKgG17LSWk5J0qr1hw=;
	b=zzm6BagoftAq4JjBt4FDZqUk2DBjSFWbOwkwt2uRomhM8uVaFr2F80gK/L/ToXUf9M5u
	 +InJYGfn7EmSqyai7cMUaw+CNizsQEE3Ap+qFrzdGlkC63Fj0s+KjE9pHSJ9WHEKki59K
	 XNjXoCawogqgZEZhR5n1sQYhpXwVsTCloVjFLS9ntSkeq6BOfo38mfexy62aEZFRjJ3ji
	 RGWuUtQMD0sG7FsXsBg1j1ScjLtfH4zoWGQcVR2ztz623z47X4Ac/AKN/Hot8sBliGDc7
	 zNA0cpxiBx9hUod5sZ0GPfbhyLcXdX+eh0YGMy2Vp1/M3U6CizUTVxHFCBuQ2qKafCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81E961F00A18;
	Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635527;
	bh=2Htlpl/90TqerssLKKxtjSJtFVKgG17LSWk5J0qr1hw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J05RtgHMxQR41XUlIgf5y1Oid8yyV+BopzEqj6KGJxflXhAEDVxqdHbHocqGtlqsg
	 +k4x0TvxrloS9f1hi6rpSisZU7reCPnXU5t4tQS8Vb9JvwoV0aAPRJWYmiQqTIJuce
	 lAqca8OI8X3ngLX7oeJVXvdKCl8YAlINB2eJrvkEcTnmJne4gtICBHxEQ5yHdFkg8b
	 szEEg0GpiZI8Jr3L1sYCAZiW5P8hiLBvHR/Zvx/gVZBgei9kkPbfrxbvXA1tZJ5u8l
	 81lAZEjYr7HgStZc0s751pDOIO+Q9UGRc7lX1Ad3qBt4gRqNP3wmAHFgYNVpI47ivV
	 1zXCJbOtoI2Sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E7E250C08;
	Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:25:28 +0800
Subject: [PATCH wireless 4/4] wifi: nxpwifi: check the vendor TLV length in
 the BSS start event
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nxpwifi-fw-lengths-v1-4-9204d8bafbe5@gmail.com>
References: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
In-Reply-To: <20261207-nxpwifi-fw-lengths-v1-0-9204d8bafbe5@gmail.com>
To: Jeff Chen <jeff.chen_1@nxp.com>
Cc: linux-wireless@vger.kernel.org, 
 Francesco Dolcini <francesco@dolcini.it>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635524; l=1471;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=wByrfbtVjGb5XySpf7HpO7RVRW/NU1q0MpMC3cxM57U=;
 b=ZM54T4ohg1Vnb7HxVjKO6O2YsOS2WpyM0PuCyfjUGnnQjp0oMih5XshgTW2HOFMh9QNcCvDKF
 gWVBczGDwRQBSIjr2d4EiIUZV3DsuhQqvFLpqvqRDe8wUDqTBEBgo3s
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

nxpwifi_check_uap_capabilities() reads every vendor specific TLV of
the BSS start event as a WMM parameter element without checking
tlv_len. For a TLV shorter than 24 bytes,
nxpwifi_wmm_setup_queue_priorities() reads the AC records from the
bytes that follow the TLV, up to 24 bytes past the end of the event.
The TX queue priorities then come from these bytes.

Skip vendor specific TLVs shorter than the 24-byte WMM parameter
element.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/nxp/nxpwifi/uap_event.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/uap_event.c b/drivers/net/wireless/nxp/nxpwifi/uap_event.c
index 20b7b53db236..97dfd21dac11 100644
--- a/drivers/net/wireless/nxp/nxpwifi/uap_event.c
+++ b/drivers/net/wireless/nxp/nxpwifi/uap_event.c
@@ -203,6 +203,9 @@ nxpwifi_check_uap_capabilities(struct nxpwifi_private *priv,
 			break;
 
 		case WLAN_EID_VENDOR_SPECIFIC:
+			if (tlv_len + 2 < sizeof(struct ieee80211_wmm_param_ie))
+				break;
+
 			/*
 			 * Point the regular IEEE element 2 bytes into the NXP element
 			 * and setup the IEEE element type and length byte fields

-- 
2.34.1


