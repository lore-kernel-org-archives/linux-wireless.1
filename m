Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079354;
	b=t4DSJ0toGldkzyUYPX1OD0KoJcg+zTB/F+HVpUPH11Nf/Rx+6gmIwV7+BxJSW1Su/3lo
	 O7e89nml+xws7EmntLlF5x13tnxuPh+mIK3ek4F2dJRB754l4C3ztX+bNaq1FVibNRvq8
	 9ZJgnnw58qzAqevJ+xE5MukJdrjdND8kNTm1XkQbZNw4GOby1TmSIeb/9WoiE1Rzhg0dz
	 wVQ7GdMnVlE9UoSvJJoDDamQOf6U/SmBloQdXlnNlHYVH2Z3rmc0uBgZLuCLvtgZGCZsG
	 KyU+RrQF1M8brHarYICGbRjbO92OVZVvJE9vy390teCfZzVAfYsaRrsnWE+gqVljlig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079354;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sXXYp4QFIKDX1J9iG4OekeJIwispMur6a4G7tNT+i7o=;
	b=oXKaqNUNwlzBbeQr13oEp9r1Fun/r08bHMLQlgE01Dh9ja+Hc/n9mNVjPNzARDh9lBxF
	 mqanCCKQIDiV0TctHCtxpbQ3QMw//9UY04F64Eg5QFs9dOCh0Dj1mku3kd3ZXHe2pdO4l
	 nDc01u4ZUQvn24AqSY6gtFs15c41PwEKODt7lXYF+knic5u4ScZgo6o4d3JDgqxSI12h9
	 22ayFkODNMXua215wljFY4Mqjv003rHzMvAJSN3tmt5MjeP9mnNwKxmpeORmO/J/kua1R
	 IzeIvT1DLCaYbA0SlNu7bfBPOB7RKorMdSV3BL3gfUqAmbXe4J5F5ReZ4Uan1znCAHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1v0q24W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AFB606A320
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 22:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1v0q24W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079353;
	b=n9inJAKvZ2Vd7GP5eMmZx9ykbHcENo1+mR5bnAmzoreRPp4UIYRF/eFdK1hhIHk/c0o7
	 tHNDL90mFrYiOGn7pCXBuayGDp6eK2ZpomTPS85s38emHF3GkzV4N3lGk10LpVF8Tv81v
	 ax3jlP3YToCzjEz4CVNcVNgZQiEEfnfVHBGSnOrd6E3ZTfzbaIeZK0sJRq6WiOk94tT71
	 4mFO/rXrVN/hUvAmL+Uo5rAaoLRkrOKle1oPRTqeBfrIhab5FHSUJHtaZVH0udQdt49bu
	 6LvFxKLv+/K1MTKrquvrSlPApkd8CNSki2mh5SSk2IDK68Oadllxm5O1FGxis107f0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079353;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sXXYp4QFIKDX1J9iG4OekeJIwispMur6a4G7tNT+i7o=;
	b=S313k2kyTulOGb3ls1F3QsrVa7O3F00L8kkpA2F8ivz8YhJFpAYIwv4HK4CjRSIGHAjV
	 WZT99vPOFqsMkw1JTRPE6YLhAAUIyPaojYgyEcDC/14JqCyIstW9oUy71GJX52tnTuzn3
	 PouEI237hCvB7Wx1F2BM8m8tRlU8kpPSm+gvnj59Cc6DmmfV4wVC7dCLkwtN3daWYYQiM
	 3acI2Xb6TjvYQDTg9MZJEjwtnh2KIxwIAhJl00CLH8bp6uCH7O38irFjUZH6ZFTyjV2R/
	 PVr8PVNnQb1qzmesb7WHUvLIZHPUUY8kxE+1haQw8CMhM/uQDuxe3espZ70PbK9yMjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 520FA1F0089B;
	Mon, 30 Nov 2026 22:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079353;
	bh=sXXYp4QFIKDX1J9iG4OekeJIwispMur6a4G7tNT+i7o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=C1v0q24W1EQFn21jSXvnDVFRQnSaN+X1AbJ0bloMb3U92jN0UzXJgP/g4OZW4jgD6
	 T5VtCw/X727IpDFFuUEbXDiwAczNIkGsuYDvBWpvQhTNJumrdR2u4bMgNWffjR9h6V
	 uQ9sdvtIljb4WffIG4HpOOg6xuU91VLc6ROh4CDmATmO35A+DR4dYJgiVve8R5+CT0
	 gVKF2e27qjqV1VWU9ouxGQRH3m2SW1mjtzQgMcSbvg8dzr5fEbSuIQrQfQop/YybiE
	 b3/5m+pthOGpmxvI3Ob6NjPDPExyq3ko2zwE/Of9K2skBKebUTz8Oyzs9zelVx803+
	 YZZ8q/9bPchJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEF1F4EAC2;
	Mon, 30 Nov 2026 22:55:47 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:55:45 +0400
Subject: [PATCH wireless-next] wifi: wlcore: Fix runtime PM put after
 failed resume in sta_statistics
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
Message-Id: <20261201-s2p-c07-v1-1-0f6a0fffa96d@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqCQBBFf0XmuQF3pRX7lejBxmuNyCY7WoL47
 235eDiHs5EhKYwuxUYJbzV9xQzuVJA82/gAa5eZfOmDc75h8xNLWXNVhdoFaVrpzpTrKaHX9X+
 60kcTRphxxDrT7dC23AfI/LvRvn8BYxkEJ3oAAAA=
X-Change-ID: 20261129-s2p-c07-336716c9acd5
To: Minghao Chi <chi.minghao@zte.com.cn>, Kalle Valo <kvalo@kernel.org>
Cc: linux-wireless@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079346; l=1574;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=ePpQn9U7pBuZU/wRxHqQb6ipXeZQm9Abf7qo229mukM=;
 b=9/vqcE7IqD/DMisFSE/ONueK22s4k1fdiJBS+YBxz461OAE6CiJHKojzlaYCCkQlG2vTobgc8
 j31ceXbQdgEDIaH7UzH1uhabTCwH3UuMv1uhUPA3EywHSVHrmd/PjbY
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

When the resume fails, wlcore_op_sta_statistics() jumps to out_sleep,
which calls pm_runtime_put_autosuspend(). The usage count was never
taken, so this drops a count that belongs to someone else.

The bug came with the switch to runtime PM: the error path then called
pm_runtime_put_noidle() and still jumped to out_sleep, so the count was
dropped twice. The later conversion to pm_runtime_resume_and_get()
removed the put_noidle() but kept the jump.

Jump to out instead, like the other callers in this file.

Fixes: fa2648a34e73 ("wlcore: Add support for runtime PM")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/net/wireless/ti/wlcore/main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ti/wlcore/main.c b/drivers/net/wireless/ti/wlcore/main.c
index 26aabf4ea127..94ad11b8d74e 100644
--- a/drivers/net/wireless/ti/wlcore/main.c
+++ b/drivers/net/wireless/ti/wlcore/main.c
@@ -5811,7 +5811,7 @@ static void wlcore_op_sta_statistics(struct ieee80211_hw *hw,
 
 	ret = pm_runtime_resume_and_get(wl->dev);
 	if (ret < 0)
-		goto out_sleep;
+		goto out;
 
 	ret = wlcore_acx_average_rssi(wl, wlvif, &rssi_dbm);
 	if (ret < 0)

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c07-336716c9acd5

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


