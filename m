Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860183;
	b=K0xXvdZ3v9vbH7v2OP2EMsU9zP7CHONnSala5t4y/zXsrHUUHDK5C8ekWDFBawKOgyVV
	 sICOMbVeb8wHlytYcDyNO5wFYtRib8AeJz56ANkslw717c4oBssNnq0Era0aur/7BJUpQ
	 /iJfI07MCmTNgexsysFxl0X729KIc3ipUvko2ETawUeP/a0Ia+1Z0VM8eRx30pPpW98rE
	 /rfUoAOxlDPu+w7/tGsuI288MhgRfPbEkzBmjtYsnBaj3ATOy92/TZDLHJnCADak6CyRG
	 XscedDNuYr+c4Kzfs5Zuu5BPEjKqr5//5LS1oRdgQ+aKq8B93GpokhG8X8QL43PTUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860183;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=njUERukoPRW3IxWTt1+VZChWgMd2g0YNsWJdSLASRvw=;
	b=2ImXkO8ggmWecVUV7X01KSLHq8vJryGLjhih7iKQPtvi0O4WpFhzefY4gfCPNOSLdgL8
	 ha7lVcNmSf8dY7S/4mi/11xyqXRxpOavTmlFnLTQR2rEz9yndqvw1JII/05+VGCeg26pz
	 /NnWNEG2Nb3KX4PMTHfjb8kbf7CVLKJxChw/58YVVY55lBxAFNOJbVXUiy8UYOmmVhQ2d
	 od/Jp6XyGZ1ROQdCurZAu64C7WHJ52e0PNyweuiQYrE9LOnmWo7luHDXz/PNbVnfGXqkA
	 3v5RL9q53NcSD77FZhNKsnNjTwMzjthd3NtoXyPDbqyZQsMvQZKrNJ4ph7ESehtvRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=ivZp8wVL;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="YV/wMyN2";
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80084606A334
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80084606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=ivZp8wVL;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=YV/wMyN2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860172;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=yrUc0lypuN1lySAk+YZXVp97vthSgnuyke4Yw+Lk0k8=;
	b=ivZp8wVLPbRa1bTLHQq34mFpnoyMPeVxUx/emd0YIdJB5crXSu2//dyqr5/AuLTL
	Dbhf0ULZOEVvWsdKwT03YW8JK5DW5Us+rv4FaeWLlzy7sz34WORAh5bJpVt9XZGkAUP
	9m2AoYuwAFw4lZ2BZZH6BLdQvhnixYeRU7A/OG4rPdug1U4K1p5VOOh/f/2FWS8nvzG
	AAUzi80nzFfL7Rch5ZAITZoLvBftExI3LsKCCeFvJUMJUGePWS3Jxma808puPT4OMHN
	WvDgxs80PeCRWSQ3ThBjEgAgNHuPq1LWPqch6y3YxMEhiikh1L1IJzfokjPq5SbXuzk
	kFQ7O6lSvQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860172;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=yrUc0lypuN1lySAk+YZXVp97vthSgnuyke4Yw+Lk0k8=;
	b=YV/wMyN2O231p2HrMbkpT5w73eiO7cmgRXAanEMGOZDZSG0zWeRMMRPj5Y0oqjRR
	a7cliZb7zOIySTYpSyYn7g1K0sl960Xzq9x2FzmfQP65ESP0WgG6XIOzCZ0dmsfeRGB
	TB+FUvDmDwkJl6MvI8Wqr3ZJ3pyAhqtOrBSwZ7Oo=
Message-ID: <010001a298d12286-3ad3c382-5544-4a15-ac89-35e5dda0f2fb-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
References:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v6 07/13] wifi: rtw88: sdio: abort queue scan on
 8723bs OQT timeout
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 13:36:12 +0000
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

Return -ETIMEDOUT instead of -EBUSY from rtw_sdio_8723bs_wait_tx_oqt()
so rtw_sdio_tx_handler() can abort the outer queue scan immediately and
schedule a delayed retry rather than polling lower queues while OQT is
depleted.

For transient -EBUSY or -ENOMEM errors, break out of the inner =
loop so
lower queues are still attempted before scheduling the delayed =
retry.
Keep rescheduling immediately with delay 0 after RTW_TX_QUEUE_MGMT.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/sdio.c | 59 +++++++++--------------
 1 file changed, 22 insertions(+), 37 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c =
b/drivers/net/wireless/realtek/rtw88/sdio.c
index 910c7b9d1078..=
4e65964d1882 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -796,7 +796,7 @@ static =
int rtw_sdio_8723bs_wait_tx_oqt(struct rtw_dev *rtwdev)
 		usleep_range(1000, 2000);
 	} while (time_before(jiffies, deadline));
=20
-	return -EBUSY;
+	return -ETIMEDOUT;
 }
=20
 static void =
rtw_sdio_8723bs_consume_txpg(struct rtw_dev *rtwdev, u8 queue,
@@ -1883,39 +1883,6 @@ static int rtw_sdio_process_tx_queue(struct rtw_dev =
*rtwdev,
 	return 0;
 }
=20
-/*
- * A page or output queue shortage, and a =
failed skb expansion, are transient
- * and leave the frame queued, so come=
 back for it shortly. That matters once
- * the mac80211 queue can be =
stopped: a stopped queue is handed no further
- * frames, so nothing else =
would kick this work item and the access category
- * would stay stopped =
for good. The remaining errors are logged where they
- * happen and are not retried.
- *
- * After a management frame, restart =
from the highest priority queue so the
- * join sequence is not held up =
behind a data backlog.
- */
-static bool rtw_sdio_8723bs_reschedule_tx(stru=
ct rtw_dev *rtwdev,
-					  struct rtw_sdio_work_data *work_data,
-					  enum rtw_tx_queue_type queue, int ret)
-{
-	struct rtw_sdio =
*rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
-	unsigned long delay;
-
-	if (!rtw_is_8723bs(rtwdev))
-		return false;
-
-	if (ret =3D=3D -EBUSY ||=
 ret =3D=3D -ENOMEM)
-		delay =3D RTW_SDIO_TX_RETRY_DELAY;
-	else if (ret =3D=3D 0 && queue =3D=3D RTW_TX_QUEUE_MGMT)
-		delay =3D 0;
-	else
-		return false;
-
-	queue_delayed_work(rtwsdio->txwq, =
&work_data->work, delay);
-
-	return true;
-}
-
 static void =
rtw_sdio_tx_handler(struct work_struct *work)
 {
 	struct =
rtw_sdio_work_data *work_data =3D
@@ -1924,6 +1891,7 @@ static void =
rtw_sdio_tx_handler(struct work_struct *work)
 	struct rtw_sdio *rtwsdio;
 	struct rtw_dev *rtwdev;
 	int limit, queue, ret;
+	bool retry =3D false;
=20
 	rtwdev =3D work_data->rtwdev;
 	rtwsdio =3D (struct rtw_sdio =
*)rtwdev->priv;
@@ -1942,14 +1910,31 @@ static void =
rtw_sdio_tx_handler(struct work_struct *work)
 			if (ret > 0)
 				break;
=20
-			if (rtw_sdio_8723bs_reschedule_tx(rtwdev, work_data,
-							  queue, ret))
-				return;
+			if (rtw_is_8723bs(rtwdev)) {
+				if (ret =3D=3D -ETIMEDOUT) {
+					retry =3D true;
+					goto out;
+				}
+				if (ret =3D=3D -EBUSY || ret =3D=3D -ENOMEM) {
+					retry =3D true;
+					break;
+				}
+				if (ret =3D=3D 0 && queue =
=3D=3D RTW_TX_QUEUE_MGMT) {
+					queue_delayed_work(rtwsdio->txwq,
+							   &work_data->work, 0);
+					return;
+				}
+			}
=20
 			if (skb_queue_empty(&rtwsdio->tx_queue[queue]))
 				break;
 		}
 	}
+
+out:
+	if (retry)
+		queue_delayed_work(rtwsdio->txwq, &work_data->work,
+				   RTW_SDIO_TX_RETRY_DELAY);
 }
=20
 static void =
rtw_sdio_free_irq(struct rtw_dev *rtwdev,
--=20
2.56.1

