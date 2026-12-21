Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860177;
	b=ZP2oX+ul1hY8MR02f6MRHZLy9KAopiGgiPsOg/7MuNXHhP4vkfo7CDhnt2RegpGyG5Jd
	 xuBnFh5fCqvzCecNKSDf52TzSn1rY+xgypynttEzBJis3YYFnuNqFupCULwB0vNhx3ORk
	 qClwC5pXz46Cc2XjS/WjVeNOEcbqBXa2iBGYPee5/cVi3utKutEdYWUCr7QaU8BG8nTj2
	 vdfb/OZtIg/DEF4A13cZgtoLae6enqr7YtU8DXK65p+ZIFexc7XJs3vQVwE+3kBw6fGbB
	 ll/WKAiSM3zX8vbVBM8egyIcovVlHTIC2HzXcbNzr0Y8WLV1sS+P/TD3Sa3LfkZYV/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860177;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=sTiGpgyf9682/X8eXuZ31bz6lVTPTuvCktqbCU5q59E=;
	b=O1i5BLmApO5VZXliFNBnPviskEup3wkZfAOK30wjm6Suu1NFcXTz4nK+Uwjqbe3MIBz3
	 gv8z1NBay6aNxHOzB9KZALCBnvr9jsRh56IEqzlwRLTn8QRtzcZSa4o+RcZs6GIDgEsd7
	 YHgqLyFXaZoFw73XhPzdEqNhD5M8+tJF8GMxsNOPYbYFAwAO+B6RP+qQg3r927zz9lxD4
	 77Dia89dP0icDrXC+a2TpQg6qO3t8yVXdP9IJ2CKiNxKesJl1dwvrvlY7VWkAIyluRW//
	 fYt+DEUi9sKbcQ+5JSj/3mladGtAATe1z3ZyCsGOrBKytH/jqQM5TIziGsBy9GCMv4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=YljlAKnJ;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Ct9nsm29;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56588606A333
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56588606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=YljlAKnJ;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Ct9nsm29
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860170;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=66Shhp4EPyezJ/GRfPa5LKBelJZvSO/svn/ZAK/DHms=;
	b=YljlAKnJSOX7cVpC0JDrT50r9f5DESelrKqzTNDbuHOBu3v1ydRKLIh2IGporh5c
	OsqHlv0jhPX9TMtLa3780ugFEoo4vO+tPFLP+ta9VfVera31wDstg9jjCZb18Zm7KDF
	uHZ3G2d5ofUkXpym9AKGq+cSrdeLuOzgmc6IBuFzaDdyI0INIy8cZDODlCExTLvJUL5
	vWxuKUaCZT37gXDiYW+b2gwcgHCp0Y1i5icyo7WqITxQi6yGagMGm4xHX9JRJDnPXGS
	DQcon8Pvilc56dFIfGYOu6AHLn0NSRHRHIrrUVzGrH+8rkB8iQ3J21RIivlzK7wKHxz
	WsLscbPBTg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860170;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=66Shhp4EPyezJ/GRfPa5LKBelJZvSO/svn/ZAK/DHms=;
	b=Ct9nsm29xoJnYr9oL+k29ak4XxipGf7rUkOx+weaBl+2aSAdGzYyQl+jr95qDNef
	Rbpe4DQqogMysbBA+MohO6mCzM1t1cOdMvhb6BsA5GqSi5IFxzlQBXSbLHry9nMge65
	8OitL1FPIQG85XUm0iucS6ZE1lGG/aoHv8I+5TqI=
Message-ID: <010001a298d11909-3a7f11cf-a129-4d9e-b907-ff3e3decd788-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
References:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v6 06/13] wifi: rtw88: sdio: implement
 flush_queues HCI callback
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 13:36:09 +0000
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
X-SES-Outgoing: 2026.12.21-24.110.104.197

Implement .flush_queues in rtw_sdio_ops so mac80211 flush requests
properly drop or drain queued SDIO TX frames instead of returning early.

When dropping, cancel tx_handler_data->work, free SKBs on the selected
TX queues, wake any stopped mac80211 AC queues, and reschedule the TX
worker if non-dropped queues still have pending frames. When draining,
flush the TX worker with a 100 ms timeout and warn on expiry.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/sdio.c | 101 ++++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/drivers/net/wireless/realt=
ek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 3742afcebaa5..910c7b9d1078 100644
--- a/drivers/net/wireless/realtek/=
rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1712,9 +1712,110 @@ static void rtw_sdio_declaim(struct rtw_dev *rtwdev=
,
 	sdio_release_host(sdio_func);
 }
=20
+static void =
rtw_sdio_flush_queues(struct rtw_dev *rtwdev, u32 queues, bool drop)
+{
+	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
+	unsigned long deadline;
+	u32 sdio_queues =3D 0;
+	struct sk_buff *skb;
+	bool running;
+	int q, i;
+
+	if (queues =3D=3D BIT(rtwdev->hw->queues) -=
 1) {
+		for (i =3D 0; i < RTK_MAX_TX_QUEUE_NUM; i++) {
+			if (i =3D=3D RTW_TX_QUEUE_BCN || i =3D=3D RTW_TX_QUEUE_H2C ||
+			    i =3D=3D RTW_TX_QUEUE_HI0)
+				continue;
+			sdio_queues |=3D =
BIT(i);
+		}
+	} else {
+		for (i =3D 0; i < IEEE80211_NUM_ACS; i++) {
+			if (queues & BIT(i))
+				sdio_queues |=3D BIT(rtw_tx_ac_to_hwq(i));
+		}
+	}
+
+	if (drop) {
+		bool pending =3D false;
+
+		cancel_delayed_work_sync(&rtwsdio->tx_handler_data->work);
+
+		for (q =3D 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
+			if (!(sdio_queues & =
BIT(q)))
+				continue;
+			while ((skb =3D skb_dequeue(&rtwsdio->tx_queue[=
q])))
+				ieee80211_free_txskb(rtwdev->hw, skb);
+		}
+
+		for (i =3D 0; i < IEEE80211_NUM_ACS; i++) {
+			if (!(queues & BIT(i)))
+				continue;
+			q =3D rtw_tx_ac_to_hwq(i);
+			scoped_guard(spinlock_irq=
save,
+				     &rtwsdio->tx_queue[q].lock) {
+				if =
(rtwsdio->tx_queue_stopped[q]) {
+					rtwsdio->tx_queue_stopped[q] =3D =
false;
+					ieee80211_wake_queue(rtwdev->hw, i);
+				}
+			}
+		}
+
+		for (q =3D 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
+			if (!(sdio_queues & =
BIT(q)) &&
+			    !skb_queue_empty(&rtwsdio->tx_queue[q])) {
+				pending =3D true;
+				break;
+			}
+		}
+
+		scoped_guard(mutex, =
&rtwsdio->irq_lock) {
+			running =3D rtwsdio->running;
+		}
+
+		if (pending && running)
+			queue_delayed_work(rtwsdio->txwq,
+					   &rtwsdio->tx_handler_data->work, 0);
+		return;
+	}
+
+	deadline =3D jiffies + msecs_to_jiffies(100);
+	while (true) {
+		bool pending =3D false;
+
+		scoped_guard(mutex, &rtwsdio->irq_lock) {
+			running =3D rtwsdio->running;
+		}
+		if (!running)
+			return;
+
+		for (q =3D 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
+			if ((sdio_queues & =
BIT(q)) &&
+			    !skb_queue_empty(&rtwsdio->tx_queue[q])) {
+				pending =3D true;
+				break;
+			}
+		}
+		if (!pending)
+			return;
+
+		if (!delayed_work_pending(&rtwsdio->tx_handler_data->work))
+			queue_delayed_work(rtwsdio->txwq,
+					   &rtwsdio->tx_handler_data->w=
ork, 0);
+		flush_delayed_work(&rtwsdio->tx_handler_data->work);
+
+		if (time_after_eq(jiffies, deadline)) {
+			rtw_warn(rtwdev, "failed to =
flush sdio tx queues\n");
+			return;
+		}
+
+		usleep_range(1000, 2000);
+	}
+}
+
 static const struct rtw_hci_ops rtw_sdio_ops =3D {
 	.tx_write =3D rtw_sdio_tx_write,
 	.tx_kick_off =3D rtw_sdio_tx_kick_off,
+	.flush_queues =3D rtw_sdio_flush_queues,
 	.setup =3D rtw_sdio_setup,
 	.start =3D rtw_sdio_start,
 	.stop =3D rtw_sdio_stop,
--=20
2.56.1

