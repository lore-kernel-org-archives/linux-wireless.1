Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748967;
	b=rmwjhOmLk0fwj0ODiWlDQHKFW9d5HNJ5Jsu20UA2Pq9a0sb/c0pApRPRejzFYl2jLfY2
	 Sd3Ts/2G7loX5P07PV89YdY9GbDECf+MV2EbODEnw73IqNWZ1UQdHysMF+Lhhm53RvYw0
	 1Jc1E32gYxxVmHpjrGk/xba91+K+dkl1dHjDS4nWeS0KXjosZSaYVvmJo7S3WMuwUhd6O
	 0HTbVS/Mll5DEjT4FQhrh/mk097TJjDcXP/56yH3t4kdw69CDmxH5VR83zX5ouSb7tCUy
	 zHR6M5PIOr+wFf/a/QNXxmKjBHTnmX5fWUiWcRi/cRN5iQe9J3urnaMqay4DH0X+gHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gFuRLJG5Vv06UwkaZVeai5SEiybBXB/U2F77WRImdCg=;
	b=v1K0g5EQce8Kfeb3HNEiXC2REfGkN3I0JBMFfO4YPOiJWr8bt+DRraJov6pmhjXu/JIw
	 2z4g/+hLrxB8NzZQhwYWXlETghHnv3K1c+fp+G/Z2eM/bUt75Bc1yVZGVS7Mnhz8gtBGk
	 NdRbldPU968EmGqcnJ3dNdue+kU70GaZPwc5Q+2r6IFbZhsHogqzbpGgXz4QyXA0Ev4ec
	 /jpziIfKWTlJSEK7WL9O0iNQzEWKJlJ0CxavCIUe5CTeg0unNEQ3fqzYpbSwFL8NEECtG
	 hhDG5e8Y60bKdPbYPiz8w9WPflvzdXotklQgTEx1lnr/tPslEeWPdBKeEKwwG6i/Pmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv9uyrdN;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1615606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 20:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1615606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv9uyrdN
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so14752811eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748966; x=1799353766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gFuRLJG5Vv06UwkaZVeai5SEiybBXB/U2F77WRImdCg=;
        b=Fv9uyrdNtodtAQgr3l8pGXINIhEUqfdHZ2R8uKEjJpvDYRVvHuQGJvob99qhY5naD9
         waBKRQOoX8SmayIe0AKPwgE9+Y1IGeUmZeMQQ5Q078Ke+QvCHiX/3Q1tpTojW4lo729t
         EuQXyIe4AJ3JUUjlWUHhuefL28DQpWh7BWERZCRs3lbJDfPGiNF8QHfpysriU96LfBZX
         iDEfF0nW9Be9yzo34Cc+8mVSuFLEFicq9XkdibNSDGL5tX0PV9jVOdLk+EdFqX9bfIM+
         2p1ljEdyvYEiE8HNLQurzqKh4fqJvgE55W05j5ywBEiW9BGLkmaFYymo8FbGbDqkovws
         GH9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748966; x=1799353766;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFuRLJG5Vv06UwkaZVeai5SEiybBXB/U2F77WRImdCg=;
        b=trrU25atU278Se5bra8IC1hp6eeerTzzNDpjOoYxIjRCXPP7OBBgPKkyMkzPXhUSHK
         DFUmjvJBccZQWWEi3EZui38bTVJSw2luxzbSHzul9D9xlpbSjrItRjW+gEOuSHY8jAFz
         oRMA4XVpKyWknvI+bnP4Y5zAaL2qwb32kxwIpyOggzLQtR6cjeE6J6k55YKi6Ug0rOM3
         s20zhYRCR26g6g9gkqFyiXG3TV/iM2H/sSFhgnyKoVeC9CbheexU9roPhMMO/EHOnBLW
         N1XUtgQZxxhkK3PXkEh93AcfkctDgQ3wVLgOmBGWN89Zt/AIllUj2YiEH0kDGG/mp9pg
         NILA==
X-Gm-Message-State: AB4q+uF5rdL6xiZakWMvy6XkTu48a1sUqmHv/4dcsx8pDNJDM/dTkxjX
	UCpU6ZuBIQwDxcICL1as/HPnjOTgGLQ1H3QDhQtgNytvNrVn2LLyOlga4eZ5ggnVIXc=
X-Gm-Gg: AZFdTZd4HzEaSZWBMiZ8OLvTj7/r8DBB4pBON/w34jlr1f11jjFdg1Iws4CaYl8PNc+
	T77eXNknTc7pLJRThVWkivr8CZsGkFo7/X4Tz7ir7R26OErHV/vUKWRh4aIBOZ7oHXG9DYk/v/3
	3CSEup99MSIx/3iV2JE+6Y8SvRaLxD4IGTQqDldVYNrmaWm0nVRtkMgQ+/o5WWXSQmiD6+8LSx6
	E2xekFtkxnZdFSrNGame7YxdBU+AG9NT6gHaBmH5DkrtjKWpJZrY7Q46detpKaGuR9B/Db6FMnV
	uyXB9kNDJ7dKrYuJzZMCuc6X3JWvV5z3SPbW1cHU97WwBhsTMLQEXuS9Id0H+LV3W8g0ZKeoBaO
	XcxcJ4WT4s4QdfBg5vnjJ1tNfZ0HZLATDUUo6q/yVsUYMSfR5jvoJGhoHf/qeFDqR2V8MEItCwI
	4z7wxudiQemL3qaok5y+IPWnbHpmFLB/E7VIypDc8tyKYqV4xjnqhJkXQ6Vs0hUgDjYiO3vLdZK
	d8oxA++kn0+Gz7A9LH3KkBvaPHcbEsXtGk0T7AwasCzNmu/snY6beXkvCFGn67N/yXyRkPBbNUW
	lBBysr4BNKQyWGgba+CxvOOWu1RJD+zs6z8=
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr12187158eec.1.1798748965666;
        Thu, 31 Dec 2026 12:29:25 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm88782324eec.12.2026.12.31.12.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:25 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: rtw89: fix txq_work teardown race in rtw89_core_stop()
Date: Fri,  1 Jan 2027 04:29:21 +0800
Message-ID: <20261231202921.3225915-1-0xbeac@gmail.com>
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

rtw89_core_stop() cancels txq_reinvoke_work but does not cancel
txq_work.  A running txq_work can rearm txq_reinvoke_work after the
cancellation, and rtw89_core_deinit() then destroys txq_wq while the
delayed work timer is still pending, leading to a use-after-free.

Disable txq_reinvoke_work before cancelling it, cancel txq_work while
the delayed work is disabled, and re-enable txq_reinvoke_work at the end
of the stop path.

Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index a2e6716..af66860 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -6848,7 +6848,8 @@ void rtw89_core_stop(struct rtw89_dev *rtwdev)
 	wiphy_work_cancel(wiphy, &btc->arp_notify_work);
 	wiphy_work_cancel(wiphy, &btc->dhcp_notify_work);
 	wiphy_work_cancel(wiphy, &btc->icmp_notify_work);
-	cancel_delayed_work_sync(&rtwdev->txq_reinvoke_work);
+	disable_delayed_work_sync(&rtwdev->txq_reinvoke_work);
+	cancel_work_sync(&rtwdev->txq_work);
 	wiphy_delayed_work_cancel(wiphy, &rtwdev->tx_wait_work);
 	wiphy_delayed_work_cancel(wiphy, &rtwdev->track_work);
 	wiphy_delayed_work_cancel(wiphy, &rtwdev->track_ps_work);
@@ -6868,6 +6869,7 @@ void rtw89_core_stop(struct rtw89_dev *rtwdev)
 	rtw89_hci_deinit(rtwdev);
 	rtw89_mac_pwr_off(rtwdev);
 	rtw89_hci_reset(rtwdev);
+	enable_delayed_work(&rtwdev->txq_reinvoke_work);
 }
 
 u8 rtw89_acquire_mac_id(struct rtw89_dev *rtwdev)
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

