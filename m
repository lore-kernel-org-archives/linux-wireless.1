Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869858;
	b=g0DzrIRUCmUKfbfBHJo4gLawA5CWxKyw1kNk05Mo1/mUXOCwP6Mp917HMl/e/Ox3+7+F
	 2m5yBuU8yvFDFSpEk3l2rx9Coye1l7/7egcUUbcPHEQLgtyI/mq5ZlwpHjtG6XyyxFZe4
	 lxBHBHSDt2p+UmkEh74Oh5QpYocIJ+3zngmX9t5pK0U7dQcgnMv+YXSl8iY3Ht54P0wnN
	 biHGK2r8K/sJkbxl9KC1x2bYBlvaBKVaZP+q9ldPjYsdGmNwtLjfZPvkx3IQQebIuytHc
	 PyaT9KHZXcvg1ScyPYLLcYrnCZBkhaCEENyZ8a14k8YfO5cqvhij4aY/2wkUFKL4FKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Ftc2UvjXgTbxaSxpB4oNcwbfHhMrn81NtL525XFXA4=;
	b=nXURIxjvKWvVMDjnoLsUHdaK7UjcwgwtVGnXGQk/yszb8epXexL10I4vvqo+8Pnxa7aK
	 qJWowf4fARWEkJvRRK8CghwDo9AXZru6eBAEsYFlxVnPzXs+9WI74PcEYYWNBxQgx/Ip9
	 QL9uq3dSEbEkomgeXq65SPQeh8LPum0N5vDVD8bDhn1WqvUIxYfPQh3sMO15MDoUS+00r
	 vqqKfkwsuObd/jqVQPDZzuBWjOUNfhetyPL2yay3Lwebw3s0TF9Cg+XjZwsa3h00jT+Jn
	 PCav8VZzGWgCvnts/WqlJcQo0S+z8AEY0Tr97bxSja50j/gA2PYiFAAg4hVL8FuOpNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=optictheory.com;
	spf=pass smtp.mailfrom=optictheory.com;
	dkim=pass header.d=optictheory.com header.i=@optictheory.com header.a=rsa-sha256 header.s=google header.b=OyK3Tclw;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8279606A33E
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 16:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8279606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=optictheory.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=optictheory.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=optictheory.com header.i=@optictheory.com header.a=rsa-sha256 header.s=google header.b=OyK3Tclw
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952643d2dffso264042985a.3
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=optictheory.com; s=google; t=1797869857; x=1798474657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Ftc2UvjXgTbxaSxpB4oNcwbfHhMrn81NtL525XFXA4=;
        b=OyK3TclwePJOsE3qfooEG40+4znmId98OVWNsAaa32VyRXD7992OQUv0iOKPta5Rgh
         xkv305GLeb1Y6OShoIu2rzWoiWarsCEgpfcAWk09Wwf9f2hK18iz+PXl7lQWkTfw3b7k
         PEukoZ9ER5cdBeGIkkBTsuE5TJMeF/Ne5gab2i+VHtEGNLY1o6N6Cv5AQKerkgDp1io4
         gidAxJ8oIfcmAmtt0/uPjTEp9Wbh8A16UStrjkwz/hmhnf5aGxYoSLk32KU2VFLVUAp8
         MzfG29X/8LnROpv5dTlMT4XxD0PgQ0Z2h1ZfUjPUKg2wYXdzJAduM6EgM0YJiiOKg3Zm
         tbRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869857; x=1798474657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Ftc2UvjXgTbxaSxpB4oNcwbfHhMrn81NtL525XFXA4=;
        b=I3cHJWWSg+/E+U6oZYp/c4Rjr76+NV+A0Q2w+28XsiY9LZy+pGnLh1OYJ8fvn/sbWn
         759JIMjhcZ9sjXn2akJWEBkbxbxYKbR73dt8v+VDsWL4hWNmLDs9xQRE4SmX0eTBv4ZW
         rZ6GZ1YKW430j0NB4zKONoijDXh32kDBlStgpKWCCqXXCSIRjrkGH0TcFc2pynVYUEZe
         sFnDr2re+7mK5T/WMeLfNjcCgcmfsCK7euAdRXAKuXvjLcY39GH8nHOi49zK9ETDz6qG
         tt3ChgjQ1hIhLahEgI9qDGRoSprL+lkA5WfxZZoc4RASOD7eUQyJYfI9gnWKF63LmMGk
         EQGg==
X-Gm-Message-State: AB4q+uHGnBahLiuCoA7E9doCcPHZ8TdjzRvYVSxr1Ye9zhQo7qtIk46c
	bKGCDypEzpACGy52i1v706D7oQcVxUkL+xW975H6KttnHDJIYeQR0DYxNoKren4YCA==
X-Gm-Gg: AZFdTZciBPZ0ZMdRJUy3tHeQbRBwdIjurh1lkKAIEvh7GqoVi0BC/x+gvwtk+J3fSJd
	yYY0fZ6EQ3z2v+4U8cMOTLERBtNSJg1LEOMmzCOI2U6BBoIya5QRYsIkwJwaYBJhl5Jr/X/FkQJ
	uQPQ/yaH4YxsX0PoYDjxx2ecSpgBNULMxX2ICLA+5FFsZyEYsJW6WQ842aYzwSILTefCZ202Ibs
	MPyQfu2UV6g6xrMji/Epq/uKPlh4YCRIGH80bFPdxsgTlXob6Xr296wbtkjQkbCv0Q8lEPAxjjk
	lNjRZWq58orzQylJXLdZ6N08Bt/iCmMSo73ra4tXllhWjiJ9ScbZ98CmWcLl8/trZzRwN+FgPYC
	uEKSRIxGe0+PJcsFzJOm4RJANgQNHhlTRtR+av4sm8rHkKINbW+qhGwuOqtto0jUFTlsD7mP+zv
	SqFQ3y0PCa1yhi0gWxCpJCGCrhhFPegev2JeKQstrP+4ZjVXTGuzgE8wPr40j/Z/dBmxCcB2Nnb
	RarXeYuv2kScnW1w9t/UfCJqnTShDYwoJrwjNMJZI1h6D4hn+SXBGJmqgP5Zz0XRv+ZUPlWWbP+
	i6eYZAEXwQrRBAH1VCnP8CvumKsBRoWzdva8uH8znLEilHA0nCRnTb0B8PhLVfcqgmbGcbW7TxS
	FcqtND9piDGohzGKa8p3OKcHkT9UmAdUKoiTLAOXnD7JNhQ==
X-Received: by 2002:a05:620a:f02:b0:949:74d8:4713 with SMTP id af79cd13be357-9520b90f815mr1405977685a.49.1797869856559;
        Mon, 21 Dec 2026 08:17:36 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5e4e:5600:30a1:49f1:d05b:711])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d568sm587684685a.23.2026.12.21.08.17.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:17:36 -0800 (PST)
From: John Beeler <cybom@optictheory.com>
To: toke@toke.dk
Cc: linux-wireless@vger.kernel.org,
	John Beeler <cybom@optictheory.com>,
	stable@vger.kernel.org
Subject: [PATCH ath-current 1/2] wifi: ath9k: guard NULL caldata in per-chain calibration
Date: Mon, 21 Dec 2026 11:17:16 -0500
Message-ID: <20261221161717.86975-2-cybom@optictheory.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221161717.86975-1-cybom@optictheory.com>
References: <20261221161717.86975-1-cybom@optictheory.com>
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

ah->caldata is legitimately NULL: ath9k_htc_set_channel() resets with NULL
for off-channel (fast channel change) resets, and ath9k_htc_start() hands
back whatever the previous reset left there. Every other user of it in the
calibration code checks for that -- ath9k_hw_reset(), ath9k_hw_getnf(),
ar9002_hw_calibrate() itself -- but the two per-chain calibration routines
do not. When a running IQ calibration completes with no caldata, storing
the result oopses:

  Unable to handle kernel NULL pointer dereference at virtual address 0x10
  Workqueue: phy1 ath9k_htc_ani_work [ath9k_htc]
  pc : ar9002_hw_calibrate+0x394/0x5c0 [ath9k_hw]
  Call trace:
   ar9002_hw_calibrate+0x394/0x5c0 [ath9k_hw] (P)
   ath9k_htc_ani_work+0x1a8/0x210 [ath9k_htc]
   process_one_work+0x158/0x3b8

The faulting instruction is the caldata->CalValid |= calType store in the
inlined ar9002_hw_per_calibration(). The kworker dies between
ath9k_htc_ps_wakeup() and ath9k_htc_ps_restore(), so the driver's power
state mutex is never released; every later driver call then blocks on it
under RTNL, and the device cannot be recovered without removing its power.

Seen on an AR9271 (0cf3:9271, firmware 1.3) running hostapd on a
Raspberry Pi 4 (arm64, 6.18 stable-based kernels): stopping and
restarting the AP with a station associated oopsed at restart 7, 19 and
41 in three runs. The same trace was reported in 2013 on x86 with an
AR7010/AR9280 USB adapter during P2P group negotiation, another
off-channel path, and never fixed:

Link: https://lore.kernel.org/linux-wireless/CANq1E4Td-uDE7fR-5PkJEBZkMRQODs+i-jgytt4O2YewxT9yrA@mail.gmail.com/

Do not store a result, and do not kick off a new per-chain calibration,
when there is no caldata to hold it. ath9k_hw_getnf() already behaves this
way. The ar9003 routine has the same pattern and gets the same guard; it
was not exercised, as the AR9271 uses the ar9002 code.

Fixes: 20bd2a0952d0 ("ath9k_hw: clean up per-channel calibration data")
Cc: stable@vger.kernel.org
Signed-off-by: John Beeler <cybom@optictheory.com>
---
 drivers/net/wireless/ath/ath9k/ar9002_calib.c | 6 ++++--
 drivers/net/wireless/ath/ath9k/ar9003_calib.c | 5 +++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/ar9002_calib.c b/drivers/net/wireless/ath/ath9k/ar9002_calib.c
index c8b3f3aaa..93645fff6 100644
--- a/drivers/net/wireless/ath/ath9k/ar9002_calib.c
+++ b/drivers/net/wireless/ath/ath9k/ar9002_calib.c
@@ -100,7 +100,8 @@ static bool ar9002_hw_per_calibration(struct ath_hw *ah,
 				}
 
 				currCal->calData->calPostProc(ah, numChains);
-				caldata->CalValid |= currCal->calData->calType;
+				if (caldata)
+					caldata->CalValid |= currCal->calData->calType;
 				currCal->calState = CAL_DONE;
 				iscaldone = true;
 			} else {
@@ -115,7 +116,8 @@ static bool ar9002_hw_per_calibration(struct ath_hw *ah,
 			currCal->calState = CAL_WAITING;	/* Try later */
 			iscaldone = true;
 		}
-	} else if (!(caldata->CalValid & currCal->calData->calType)) {
+	} else if (caldata &&
+		   !(caldata->CalValid & currCal->calData->calType)) {
 		ath9k_hw_reset_calibration(ah, currCal);
 	}
 
diff --git a/drivers/net/wireless/ath/ath9k/ar9003_calib.c b/drivers/net/wireless/ath/ath9k/ar9003_calib.c
index 5ea18c87e..09df0ae87 100644
--- a/drivers/net/wireless/ath/ath9k/ar9003_calib.c
+++ b/drivers/net/wireless/ath/ath9k/ar9003_calib.c
@@ -102,7 +102,8 @@ static bool ar9003_hw_per_calibration(struct ath_hw *ah,
 			cur_caldata->calPostProc(ah, numChains);
 
 			/* Calibration has finished. */
-			caldata->CalValid |= cur_caldata->calType;
+			if (caldata)
+				caldata->CalValid |= cur_caldata->calType;
 			currCal->calState = CAL_DONE;
 			return true;
 		} else {
@@ -112,7 +113,7 @@ static bool ar9003_hw_per_calibration(struct ath_hw *ah,
 			 */
 			ar9003_hw_setup_calibration(ah, currCal);
 		}
-	} else if (!(caldata->CalValid & cur_caldata->calType)) {
+	} else if (caldata && !(caldata->CalValid & cur_caldata->calType)) {
 		/* If current cal is marked invalid in channel, kick it off */
 		ath9k_hw_reset_calibration(ah, currCal);
 	}
-- 
2.54.0 (Apple Git-157)

