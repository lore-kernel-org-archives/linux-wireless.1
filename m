Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748957;
	b=mkf0mP5SQ2SSQXxLuDYm3HtVH9yD+SM201/NcSmGZk9EkjhDr6Nh9JHtJ37Na2hDfk5l
	 EMMpJGFsGfu9nJ7jERtGZxUeumCKxNOH3b5YVEEdaRfMye3oxRMj5IH1MJgcKsuNVhOoJ
	 1uYE5HXX+A0FdeDO6NLrkAOFR91kT1l5EW019Own0LaryiYswBZS/SqXzCU7vstIvWLgQ
	 VW/72ypbafaP/1doh/2K9cnzqzVjplrgh9ZKSO2SZaxwE8kVGjvR1GpFV1Uewns7lz8YS
	 3168C/kr6CsgdiOrjAtiGceZz89NOsFZIQk/KlAffbkWLwa8AMpBOApk4cRuT4776Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rrDMssS6+ZUI2DJ8HEvaIrCvwJKPd8P/35suFQ4ZLoM=;
	b=YiLNDmSyvEgHjrI8tI8qFm8EHiBJuY/+UJhA94FADtNmj3EHjDjUY2rh9LXSeIE3s6DP
	 IKJTvCQ/u2qLzoQs00cErPhZFBNZ39NuG6S+btrpNmjQ+FCMgA04Uu27lmN2RIa7ALiog
	 iBw62+vfoF3yneqckNxahuKFFmtRyK4XOzOEadIdWmyypd/dacrY7ixYZKZLzIkA18LcN
	 WJmgmuCv0AFwmAysn3oxbjJ8SJ7877XY8BCoL7Nc4z0g/WqKHNl+uI3Nmz8POfM+ZSTEu
	 oVl5ez4nfQJnnLKv3ewBVlZAmhnt1z/8vmwPW5etve/Q4aUW3dmInWN5U1YTWn+1x7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKHjiUAo;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1046606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 20:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1046606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKHjiUAo
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so11129822eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748956; x=1799353756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrDMssS6+ZUI2DJ8HEvaIrCvwJKPd8P/35suFQ4ZLoM=;
        b=vKHjiUAoZB6AGSjamU/ZbEdgqi8KntLvr6kIwtdhhuT84rPTn3Jt98w4O9/Tf0WE8Y
         sm0gduhP4C/pwNzAGATOYvGVaPF5M54AP/0O+obHg+0x4JMJRsxYBOwy5GRwMnbLCgjT
         +WX2sPZKzrSqN8l0IueiKtymuTo97c25PH0qj4SpMdkgLLqDrRQZ1i8yyMgdXQyzZccf
         e8u/q9dBHuKY+An43FmKe4WGRM2XbimOlz9ZVWRPyeGwi5+BCeacKSPN8B0J00/ybRMB
         acCGOMo+tEZuDHaX79b/mwrl8/nw87/Qr/VK/+tWVJwhVxyMwtudUn4LSBZav2PLa6a0
         HMXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748956; x=1799353756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrDMssS6+ZUI2DJ8HEvaIrCvwJKPd8P/35suFQ4ZLoM=;
        b=oJrBPmXgaIAUmZ0iNHrwHSVQjNYYdTUumLzn09RB1l7dWgMZdml/XQU7muB++cl3pR
         8m9Q8xVZdFEVM/GXyuoyILf/1lIR5Z3wnQnQMOrERlDz9SAmx+qGPgY8Ew4BcUVKaP82
         ywr3PS8shDL5/1UdZ1BOzN8p7ugMYppoPCExSuo8GmYL3epzVqXMtQGOcApV3KK1mMuW
         9QSsDMJJM+2D2kIMzMn9w3HdP0gCUIpAR4SFnOkxU0+qzgErUPr5aTmiVHNmqoH0Jih4
         mAarohyaFyWBH50AGljVM1omO+3EoGRAM7cShZm17uhsZMm2zxSS6ozEbdRbURt1q0xB
         W3QA==
X-Gm-Message-State: AB4q+uEoe7WG2e5wu74wPuVKECqwyfDQTAN3M50cK6s4p+B8Vbw1Iya9
	56m06bsxdWtrLvQVwdIub/JDbJRJChQsloagzS0XUr2CNB0x99Py5glr
X-Gm-Gg: AZFdTZclCDMnLCa/g8fPeZUd5WXx42pDlu7/GtA4iMKJ7RnQ9F11R+hOa5RnTDxMPc2
	/8WjnI8KbBBVDuksQpVH6RYmfArspsRUspFN6KYvWgHw2zmijBoU07aoSqt0Ji9R5tJZL5aInKt
	lKmHqoc0ohjwcG0/Rx88IstxEKG592K6qeXqM4BVVjpw/yqtuaRFzwZO+0jM9ehyWFsW5Atpijo
	jIin9le8KJQGZi4KtudlcvxZ3VTIjMqlZGERgfGjxCXigOUTcJ/U9fHrSRBlW9h/8HlERfmZyfZ
	Vk7DWkO5I76si+34lDLoGgyaF0x55WeSR5ZLd3ewGLVH/nl81KJCzKrm6CtKFFHzN3dF8LhuALe
	SRNkodNmPWMcCBu45CO7i6MLSmGoqn+yHULM925pfXwajBA38u84hxaTPYBsoFNnQVXR5QPOo/Y
	LjrYQ1qSCrEVFI9eKJ/Dvs9aJzRz0H7JnVU1JUXo3TCuMEUmgw0qTXZDsNmgpxFzwEAsK2EUSQh
	9UKJFAdPHe2YqWT9phG7JXAhBf2bg8hUmux3z5PpPEoerepl2+K2gEzmOT50yIn2rMWt9aCe3b2
	bDc/t9rEV4RNq+gkZvwcnrPitdnE+QZLMJE=
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr46069473eec.17.1798748955603;
        Thu, 31 Dec 2026 12:29:15 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm139852716eec.24.2026.12.31.12.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:15 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] net: rfkill: clear registered before cancelling work
Date: Fri,  1 Jan 2027 04:29:11 +0800
Message-ID: <20261231202911.3225622-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

rfkill_unregister() cancels uevent_work and sync_work before clearing
rfkill->registered.  A concurrent /dev/rfkill or sysfs write takes
rfkill_global_mutex, calls ops->query(), and rfkill_set_{hw,sw}_state()
still sees registered == true, so it queues uevent_work after
cancel_work_sync() returned.  rfkill_destroy() then frees the rfkill
object while uevent_work is pending.

Clear registered and unlink the rfkill from rfkill_list under
rfkill_global_mutex before cancelling the work items.  Since the
userspace write paths hold that mutex, this serializes them with the
unlink and flag update, so no new uevent_work can be queued after the
cancellations.

Fixes: 19d337dff95c ("rfkill: rewrite")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 net/rfkill/core.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/net/rfkill/core.c b/net/rfkill/core.c
index 9e143c4..4f1d33e 100644
--- a/net/rfkill/core.c
+++ b/net/rfkill/core.c
@@ -1148,19 +1148,27 @@ void rfkill_unregister(struct rfkill *rfkill)
 {
 	BUG_ON(!rfkill);
 
+	/* Serialize against /dev/rfkill and sysfs writes, which hold
+	 * rfkill_global_mutex while running ops->query() and scheduling
+	 * uevent_work.  Clearing registered and unlinking before cancelling
+	 * the work items ensures no new uevent_work can be queued after the
+	 * cancellations complete.
+	 */
+	mutex_lock(&rfkill_global_mutex);
+	rfkill->registered = false;
+	list_del_init(&rfkill->node);
+	mutex_unlock(&rfkill_global_mutex);
+
 	if (rfkill->ops->poll)
 		cancel_delayed_work_sync(&rfkill->poll_work);
 
 	cancel_work_sync(&rfkill->uevent_work);
 	cancel_work_sync(&rfkill->sync_work);
 
-	rfkill->registered = false;
-
 	device_del(&rfkill->dev);
 
 	mutex_lock(&rfkill_global_mutex);
 	rfkill_send_events(rfkill, RFKILL_OP_DEL);
-	list_del_init(&rfkill->node);
 	rfkill_global_led_trigger_event();
 	mutex_unlock(&rfkill_global_mutex);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

