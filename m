Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573452;
	b=C+HfsBKtusoZ/MnqwQXZFhYtMY8aCGcSN0tRQuQyCufVmupKYkVVDX1I+mywMWBUkXQa
	 gCvgZznqFjXvRRjMAEBBjxVdIeaD8iooHAUBDuSscJbKMmPefNUingWq1qNrWWZrVdYHC
	 5JBcF7B1/ifb1QH+vrMTalcVxv9XfRjkCIGEu2sMNymiMHJj0tnJRZeQewPQWv20hV2ZJ
	 2XnQQTwbSdHrorQVWdrQbSxDBB4RwYeBWzXfXherBwebcH7CWrnZ3dnRfcmfqpyYTpXYM
	 K2coh046250O65Zd+XO6q4sNLiMO1zUMcU/D69Z0kpFrFtfRxuNtT5tVhMcPlWrVjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
	b=alxu74gAU8nu8OiAWD11V3OigYIH0MrTapg5mwL0r38Te9/0kS9R5KoU2n/iyK2WMjEq
	 YepHKoN8jLdURh+nN8hAa9I+t6iXMXFmTGZfd51LOnI0DOBpPXNrsrzdYVFsMFAnebc66
	 RXM6ffzKRjcw3b/zXoERo8NFQd147tkilepcZIOccgX5r4uDPjBgBxGkE7vzV64x+IkB2
	 25Hdz3hzpTFTPcXkLa15t1SfRVMQQR0F1Vq9thfkQZznZP9/bE5wTGq0TPjgKdn2iCoFb
	 sb7kDtBaE8AuUFD1h/y5nN6q1ZDYaiV3npBeB+d7WJ0DCDzf5BviiOHgSKC8kH6wq/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq21gOQR;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F82606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 05:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq21gOQR
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1671762c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 21:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797573451; x=1798178251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
        b=eq21gOQRDr5hELBPGYTbMTgKauJ9O7jpAML7J+wsXPfcyLfP73cxuW7kA/valrkdCt
         BAkTR4uScbZu+pjGKHYpGcrhkXzRUixqku9XVzczXx2OZcbrzfxN8SjKSfvLRl59ABa/
         V/iOM+jEWusLam9b8jrJ1DC/FixGPsfg2FDpo/b8Nrl1YSfPEk8p+cYbYEcHbCLVkPYW
         DWfVjn/FNCfW9fJKU2KqipWhuD6axNI9N5Rx21u4LYxq/uUU0sUfXsnldxu+7FnsasxX
         QTwzmQCyo+8AMQPWhZxTdEtxVeeqRfcIkIETu2CL2bjDyXG0XxCdpdO/mNDWre+ZlUiz
         ZD8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573451; x=1798178251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
        b=ZZRRkrYcl6z/7klcnmkkr934KbeQDgQzm8mVV8AQEoHpeS3BeUjLhY89196Wb/OSUi
         0l9EAba/Pcw7ajvDigFtJbW5VHdJOH+HGcNLEZJP/3U7FJNHpAQMDHUGswxX+Ay48voX
         bVW37SDTX9UqU5IcOXkiCppCPCbW4qMABkkxulzub+qthL24IUpmcn9gj0ZK6wYkVv49
         erW/LqDrH9MjkDRXMhEnXvxlH/jNGvoPx+Ep7HGZMZg6GeRkFqgVma1SS7D+0k8b85fQ
         T4eSXM62pNzKfsAU81kVJ6GzgdZdBw2YCSG9RJCIkMC2MBg+OSGJmvUHASY8eKnRyaqx
         5ErQ==
X-Gm-Message-State: AB4q+uHMsjc1sKjLVvMM7PyzzfDZ8tMNRYt60q4jjFeiAYcZDvbeQ7Wh
	BorRFnekTBK4oWoHgPVa/Spb3N6WUbY1miPJ6VFu77We5DqtJqdSze2l
X-Gm-Gg: AZFdTZdi9Uac9Wl3tJztiTmHlN1yDoKVwBxZstJmBZyUGKic8UA6hbGeVFpH6gYsiUb
	Gs+va7ln4EvJkRuhKfoPsk4zFDi9zM6UFUcRiaaOWRzzIpv5+Mrpm0DR/YUuUHbfGHMDG0/5sCq
	mVdsrwAnW+c5kDSQutY4lg5lRri2lR43x2cvUr+Fw6SArBMOvQSCLeOzO6b8olJNkdc929AmnxG
	yVe8sgEda4HmbpBdIVauJoDnHW9jNGc+tQo2UfRAQMucFoKgO2xiWXHI+8pqlm9m2xJYDhhwEqg
	0KHYZeQBww8oeq1F5rx1Vbc9x0kRsWeYEM7V+HIeAsr1OAiEC0bxKQvLHBMKvLLGyUKtbJKXMYn
	P+6+5VKTkkKqeR/icngGFaIcN+hrbwlFBRQXxuzey+SoSovV7Z/um2QVQkPWBshZg1d//ugpT3S
	n2lClITQT4Kx6ts8iawd2T05R+LCreVRyEqHcV///6ukSwPpJoro2OLF8ZYzbBm286idc2+T82J
	4bxu7Gl5MRhlF3xdL4wYxZG88nOAFuPS78JBYJ+ZWoImPfiOLkWu1XqwH4eUZzkgtMESJXmYyA6
	deu9leZFqONPAYjEwzZvOQFG1vZk/ZHfBbz1gzocs0Po0YTEhLBHY+W2XRU=
X-Received: by 2002:a05:7300:d4c3:b0:389:a992:beeb with SMTP id 5a478bee46e88-38a725c2023mr5560746eec.14.1797573450956;
        Thu, 17 Dec 2026 21:57:30 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm16516745eec.3.2026.12.17.21.57.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:57:30 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] wifi: cw1200: avoid sleeping cancel_work_sync() under bss_loss_lock
Date: Fri, 18 Dec 2026 13:57:23 +0800
Message-Id: <20261218055723.49611-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

__cw1200_cqm_bssloss_sm() is always called under
spin_lock(&priv->bss_loss_lock) (via cw1200_cqm_bssloss_sm() and
cw1200_tx_confirm_cb()). Calling cancel_work_sync(&priv->bss_params_work)
and cancel_delayed_work_sync(&priv->bss_loss_work) while holding a
spinlock sleeps in atomic context:

  BUG: sleeping function called from invalid context at kernel/workqueue.c:4766
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 104, name: busybox
  preempt_count: 1, expected: 0
  ...
   #2: (&priv->bss_loss_lock){+.+.}-{3:3}, at: cw1200_stop+0xa8/0x260 [cw1200_core]
  Call Trace:
   <TASK>
   __might_resched+0x13f/0x250
   cancel_work_sync+0x53/0x80
   __cw1200_cqm_bssloss_sm+0x30/0x150 [cw1200_core]
   cw1200_stop+0xb6/0x260 [cw1200_core]
   drv_stop+0x6c/0x1f0 [mac80211]

In addition, callers such as cw1200_do_unjoin() and
cw1200_bss_info_changed() hold priv->conf_mutex while calling
cw1200_cqm_bssloss_sm(), whereas cw1200_bss_params_work() acquires
priv->conf_mutex, creating an AB-BA workqueue deadlock when
bss_params_work is active.

Use the non-blocking cancel_work() and cancel_delayed_work() helpers
inside __cw1200_cqm_bssloss_sm(). Interface stop already drains
priv->workqueue via flush_workqueue() in cw1200_stop(), and device
teardown drains it via destroy_workqueue() in cw1200_unregister_common().

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/net/wireless/st/cw1200/sta.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 111111111111..222222222222 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -151,7 +151,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 	int tx = 0;
 
 	priv->delayed_link_loss = 0;
-	cancel_work_sync(&priv->bss_params_work);
+	cancel_work(&priv->bss_params_work);
 
 	pr_debug("[STA] CQM BSSLOSS_SM: state: %d init %d good %d bad: %d txlock: %d uj: %d\n",
 		 priv->bss_loss_state,
@@ -173,7 +173,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 		if (!priv->vif->p2p && !atomic_read(&priv->tx_lock))
 			tx = 1;
 	} else if (good) {
-		cancel_delayed_work_sync(&priv->bss_loss_work);
+		cancel_delayed_work(&priv->bss_loss_work);
 		priv->bss_loss_state = 0;
 		queue_work(priv->workqueue, &priv->bss_params_work);
 	} else if (bad) {
@@ -181,7 +181,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 		if (priv->bss_loss_state < 3)
 			tx = 1;
 	} else {
-		cancel_delayed_work_sync(&priv->bss_loss_work);
+		cancel_delayed_work(&priv->bss_loss_work);
 		priv->bss_loss_state = 0;
 	}
 
-- 
2.34.1

