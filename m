Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213142;
	b=WJH0GRiChiq98F7DGU5QJFDC20CK7J6SF6vkERr462zlwB9Ep0PrPPiOo9BK8AV578Hz
	 Bo14TGCm5OXi7oXpN7RnJeqn6CEt20icwdn/iB27hLJ30PdFls2N2M8rOFbfG0NNzzUbq
	 Jdo2X88taWTHJoGyg/HINMNxT0oMu/bNaVDJ77CRVA+cGOfSenTqTJd4BHZQiu0IdSL6y
	 pdEK3ctKsjL4gQ6tqt7bb2gxjHG/F6FJ8+k34d7+jUHy12lIWIyom75ni81sdlSUyka6q
	 ckz+CfGAF4yW2zisMujpo+LjYPqlifNjasskFN6bXiddcsFzZwdPU21l74FZGOC6K/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=DkfRfvGLdreRY43ngvNYaRoaBoGeyvdswNXsDR+3dHc=;
	b=I4BlhogAO9dCXBp65Okqw+3XT+mOd+GAxvUBuyAw94h7onaGqUjg19ZOjl/eRznM/OOo
	 L0pMSfDHZa3q9e1MkQpLI35rNXpqG+QndqVooKWBGJgJQ/K+QIxFKy5tgAlO8yaAlpQRF
	 6j3q1qAlJleoHqjjI++jXV3h6UJ5HBfHKt55zRLSCMYE1q3C70Zyl5TjvsEf9B+sg1Gu9
	 Xx6AvwB+VhU2+OFysTiQnaRJM048NNXqMkTLI13ioeRRmNGS+IOhPa++I0uAwFZAXNCun
	 dmGfnTI5TYY2tQecIxHp6Kuv+RYhsJsRO5KCmzD1D+jgyfDYuKJWkrZ8YK6DAIh7m1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ctt6f+oq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF38606A333
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 12:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF38606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ctt6f+oq
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae85e3685cso92136991fa.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 04:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796213140; cv=none;
        d=google.com; s=arc-20260327;
        b=D3b6MY3RuP7OMLLARPyc7mCR76aWRkOGcpn85/nxA3yKO3RoGgOjHoGQ/WRxhOBMw5
         d2r1s7FLSncukwRySWjtffJSnBW8WJkYS4Q761lBewVBK/KXBOFKYGps6MYGkFTlQxpX
         5Qysgg8l15GIDB/fCExAjIFMQRQO+aRr55py7EFhz3B8xawe+qGXWrdLOHp4djY7M8iO
         JPECfqMsLZy3qypUrWA6cQVJnh7A2Pqcp42xdTR0bDlBU4QvJ9OS0BrbbXP0ksdLB4qO
         f9rhC7tSOkJRNkWrnZch6dGQflooyJjhYtz7vCffbGESikUhjvoOiSFbMpJH2/1y6KCI
         4MBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DkfRfvGLdreRY43ngvNYaRoaBoGeyvdswNXsDR+3dHc=;
        fh=t8Guo9C1zCazhHcAAKZ88+oUycMrrcaJ+kYFY5FAMSQ=;
        b=pqsBGb517h40fU+y4BOXjq38WC0FnLlsQDafoVU+bteulhQPdvN54N/Ztf5Ngt1PjR
         ZuOp4sDyvHnGz/O03W6rtsPa5ZeyPeei1u1G+FGmFWgIJbvrnLiRNkcXGJlhRm3/vqZ4
         /0Scb5eZ0MiqPIDD3qg5wpr8w9CKciNUEwMaKRVKsOLpgV9wR4OsQDeYUSgRy9z0U7/F
         LE4xik5BQYMv2HRuXJx9TgsyRJTeATAXxcMkL8lXtP58Qeaq2PZhuLj8ZfxlhKMV5GlP
         e2yFYrrYoM16Yvijn7RFL7LS5zgcoGjnhBG9VxRACxoEk5gvoK25wV0reJ61xi6YjdLY
         MBjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213140; x=1796817940; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkfRfvGLdreRY43ngvNYaRoaBoGeyvdswNXsDR+3dHc=;
        b=Ctt6f+oqFNPSIUMMreNSw7ntl3AnOT/vm25rMFCXDerETb6toqPlzS9EQkaXU0x7Hz
         dPgtJu4ihquRPMblBuCN5mJXiy/X+Qai8quK1PVKILM0Kp1he0l4L9cwN5xk1sek1ybX
         CZ56Zrl0fsRY0Sl8daO12RRoDKjLaz5LdxAmMr2Q1TGgqS2JAWAJyeBzwzJCKiPPKUC1
         Y5Bm9A+nnhFWDsDZxbwRgPHSUmsab9gn20Nxs7+TDn6e2krXbOq12Z9iN1byMJpINruU
         8UhTKwKZIHympsGvfOHI1h2UONix9exykR47lXW2UMwhXgtK5ub/q2oTwgEKE4fm14yZ
         kE/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213140; x=1796817940;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DkfRfvGLdreRY43ngvNYaRoaBoGeyvdswNXsDR+3dHc=;
        b=a/xpDhgeINQ2fnCvfN34zeweka7q8UgeDtdjYNjVrVFWgC5aom+7cmkWbanvXo+9QD
         XWhAFK2XnLcvRXb9jE11LpT7CaHncVzhMn95S4YJCPnbIUcYj4dLnKqujc7h+0NKTrzR
         HG0J0qQzslv/3TOFHj+j0anXNyWdVz3BCfcuxLXGimi5Y/5wyj8iMVPwp/oMPvNmXb2T
         7VL6kJTyn/FlRcmN4zVcrhJSNsAPg2RzcVihA1kGuogtExQbsV4vXF5wbgQdHuRRq16p
         214cHoHKX9cGuYPAJcJWuz98Th4huh/NEF6agRLDU+MnQhffcujx3L1uyus8FXiQ/nrO
         twsw==
X-Forwarded-Encrypted: i=1; AL+hErG6hQlnBqe165GYnOp9klx1M5ExIiB1Qk2Nn1+GzsOb3nzI6xYqJzRtSFyePWBRQ0OrR2wMbz/8LfTFriGTLA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+xN0eCAEg7aBOaqNaQBRVIqyyLAuNLvkZCkZTnzombd2wA0grH
	mmy7/TZfFudrzvtlnr3XoltQqO5SzNygvPf9QEM8DPFCUEXiLJORU4Njg0edgVXpEWZIEAUlm35
	mFvmCpGCBDyEbSH4hpvH8W5Bugx62m1o=
X-Gm-Gg: AZFdTZcanJ5PkwCgnPdqsLA5cd8XMpFzt7aGbWBWVUzDccJch4WUUuKpJqtsZp+362c
	WOrk7G2w6l7zEhUgyw+iIhj9ilWjMAYGHPuuK7jJ9h+vDVuJXKCEGSAEuDtcaaTcKlQDdCXrGti
	94vFQnZNnKUtria0wWIK+RdFEnhdKwPh/bJyKUwSlGmBSBr2m4ckImMq8RpT+ACyBvP5Nx7ztVU
	fQAb+4+N7mpbUmwT1WOjVNOxdmJQszhtmLH1OV1+KQGFRJrp+ncpyb6ylNTnAK6dRksA3yS2aRo
	HZpQNb7/aXkJZ0EzIX2fojHe1s8Rin9SBc9ejafA5dbu5fkE1ojrb6qFZLG0qqJhSYyVz+4KetV
	x7Fe/DkUdR14sLgrhYmBYfCbZx9qn4YopQaxN8GNPoq+2A+VreApzywVhc6ix1jDd3HvKi6Mf7r
	eVw+2WygehCabFvaL85cj8y47Nn+Sg8DwzIT/ILXV9jX+6D0WhShonvH2jXChOxGDroE6ZO3UXF
	idrG0NCik8arGdHWLRF1Bs=
X-Received: by 2002:a05:651c:50e:b0:3aa:fd7d:6164 with SMTP id
 38308e7fff4ca-3ae7fa96a1cmr119377411fa.25.1796213139997; Wed, 02 Dec 2026
 04:05:39 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 12:05:38 +0000
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 12:04:38 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 12:05:38 +0000
X-Gm-Features: Aa3M54qwIaHy3F8lYvAsym66spokJDSC8IIYd67W-D-ngCeMaBB7DJpgd_nM8GA
Message-ID: <CALa7h7HH42NPvqrKW_Dn55rGWO7CbG4E+yqVN6AdD=whY8078g@mail.gmail.com>
Subject: [PATCH v2 1/2] wifi: rt2x00: set DEVICE_STATE_FLUSHING in rt2x00queue_flush_queues()
To: stf_xl@wp.pl
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

rt2x00lib_disable_radio() flushes all queues via rt2x00queue_flush_queues()
before teardown and uninitialization, but unlike rt2x00mac_flush() it does
not set DEVICE_STATE_FLUSHING.

Without DEVICE_STATE_FLUSHING, rt2800_entry_txstatus_timeout() uses the
2000 ms timeout while rt2x00usb_flush_queue() only waits 10 * 50 ms
(500 ms).  As a result, any TX entry whose bulk-OUT URB completed without
a TX_STA_FIFO report (or was cancelled by rt2x00usb_flush_entry(), since
rt2800_txstatus_timeout() gates entry into rt2800_txdone_nostatus()) is
not drained during disable_radio(), printing "Queue 0 failed to flush"
and leaving rt2800_txstatus_pending() true when rt2x00usb_uninitialize()
runs.

Set DEVICE_STATE_FLUSHING around the TX queue flush loop in
rt2x00queue_flush_queues() so pending TX entries time out after 50 ms and
are drained before work and timers are cancelled.

Fixes: adf26a356f13 ("rt2x00: use different txstatus timeouts when flushing")
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Per Stanislaw Gruszka's review, fix the original issue by setting
  DEVICE_STATE_FLUSHING in rt2x00queue_flush_queues() so TX queues drain
  before teardown cancels work/timers, and move the separate TX_STA_FIFO
  URB error/teardown handling fix into patch 2/2.

Validation:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
- W=1 KASAN+LOCKDEP build of rt2x00queue.o: 0 warnings, 0 errors
- QEMU KVM (v7.4-rc4, KASAN+LOCKDEP) with dummy_hcd + raw_gadget
  emulating an RT2872 USB device: both sysfs unbind and physical USB
  disconnect drain Queue 0 within ~50 ms (rt2800_txstatus_pending() == 0)
  with 0 "Queue 0 failed to flush" warnings.

 drivers/net/wireless/ralink/rt2x00/rt2x00queue.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
b/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
index 4b84249..3900ef3 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2x00queue.c
@@ -1058,9 +1058,13 @@ void rt2x00queue_flush_queues(struct rt2x00_dev
*rt2x00dev, bool drop)
 {
 	struct data_queue *queue;

+	set_bit(DEVICE_STATE_FLUSHING, &rt2x00dev->flags);
+
 	tx_queue_for_each(rt2x00dev, queue)
 		rt2x00queue_flush_queue(queue, drop);

+	clear_bit(DEVICE_STATE_FLUSHING, &rt2x00dev->flags);
+
 	rt2x00queue_flush_queue(rt2x00dev->rx, drop);
 }
 EXPORT_SYMBOL_GPL(rt2x00queue_flush_queues);
-- 
2.43.0
