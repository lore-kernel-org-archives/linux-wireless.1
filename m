Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138427;
	b=PQ/+iOgnx2o3xqS7ZhcScJairVedtvgjCD5q4QwiG5DitMBMsZFwpT2JSflVZLE1diVv
	 qVR9Nmi09DrNy5X7oYYIPZMzE/8EQ5Ktq1VG9LyLe3mMRVQgkLh1Eoux493yY2TWjIm1j
	 U4UaoQF7+Wg225rOQof3MMo5LSGT++J0sLlKl/kis+0j/1+ryddl5NVahHNpMsVBFprrj
	 CsuhZ/mVjCdzZceOoKeeu4Fx2f4ZUx7jCAjRYa5MsXKEctWUFgSwMsnlBzWq3opQRVuxN
	 razZ4hfZQciCI5LDpIrGupb6OMvPtVr4GfpYDHLGvOu+C80DxIh5yTLYT3q2sZNGX7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
	b=OcZqx1MrEMFM/cg98pu+o4X30+S1vy2dQWaM/n97VIcgt8PIg0GCUN1kRJ1kR8uPuikG
	 ZgzD8AqNnnI3lLZuLj+n4TbbDPTckL0XAgf2pSFLfNhWUugTLk9OhUgUKHhENJNPftu2Y
	 hA9F/X3h17dWjh1ABthFucjH1y2v1YruiH/yTddtq1PG7mcI2rzhPVM8HDzedAALhW4qe
	 vO9jj5pISmFgy2xAbhQxqarWhQPfB6n5TYtG22nebwKbqlhX8iE+fITjL2avZy3b0u2fh
	 Id8UzvGt+Xenz8WFJPSlRRwHBEBeoltbZ4iUG1Wf2utiZxYVRcydkPYX+S+9b47sVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs1vSiO6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8985606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 15:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8985606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs1vSiO6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso7660501f8f.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 07:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138425; x=1796743225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
        b=Gs1vSiO6Jhh4Pvi33jHwyot17uyhVIIiGpr3il479LOuT/+UGI8bVOad8qCFqk3vS3
         ieGl06BbpNVx7ctYG5FSm1hTOMPwb8geIxaMA54DMQgWhv2L8MFy3NQcwT860rjmyL3p
         sG89EJcCG4cK3BzBt5NsoiO9rY69jq4fc1z2uXdNNAKjP0y7Y3AM5V5qRyVonPIt2OcX
         DF9NY+Sq8GtYtAvu6zOUF+gJdeq9d05tBad31XsxFq5D7st/OgAcpuXa7jFRl3iLqZq0
         Z5yEtPXUv7M/751kuitzqr/Lc3bkhGxeyJvERBPMlEZIPPB70rZOCfh+1hwtq7lwCEC5
         1vUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138425; x=1796743225;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
        b=t6g4n83Dt9wdC7eAj9DUiiYC7a7OdD2q/nt+O6jjS7NyqnxR4JeGtBFy6XapJLnPEN
         TRZIAJB4kmvk5wH+XbFwfZy990MLQacASgY3Id/CVlWdJ9wgJX1gqnBrL6mkq2H83f48
         JOUT8bINwQRizXFtPzWUJQHlLRNWVlU0Od36ncg6TzuYzufxwz07dW320XCRwLjR1vY6
         QG1n4WUl2YkqOWQKebQQHPewLqujdklrJQoAXgdG/HfHiUHuy26g7PDtuTySgtBMX7co
         pGtpYONjC7ikNNhWtfxQD34X+lJL4AYvEJwQIPQdPL3V8ArBcaIvri3hEVBxJkOJurD8
         Dwpw==
X-Forwarded-Encrypted: i=1; AL+hErHFBf3lZ0wdqsfEf5qi7fAZqrC/Lz/lD+PcDDBNa4BAU/PFYMPfWGO9BlMxc9iFsXCH7vMm2JAhyDWgqNn/gQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/NRiJafct+iPD/PndOgiWZl2EYTbKN2KpCXvLNz06cnONzaMxK
	et78KXDRXW+YptzPD/4qDwP0+ONr/dtdhq9f/DNrh56all167PP8uUw3Gg5Exbje
X-Gm-Gg: AZFdTZelD+wnLUrhObiPKr2heBTVDHiLUOLBF0uvV+zKlNlj9HAqaaOTj9MOhtz/vn6
	xvT+gntwKsSWY4+l3rVlpIPLN/qGCxu1Mnqf9tkxXuPNjt/zrruYs3T2sjeZ0iy8NSCFWw0pH3c
	W5EXKgQa3x1TMnim8C87n4GRbIlfWWhhceJhwZ3AAr+5DJHW9FQR9LmOvyutVKRkCNoFGM0AgRN
	h0Y3epy4Qa3NZj6VQbpfi9Ss5S+1qRzeKamGdZEsIoVwa4bUTRw5lm0PBHvfXoGWaXnQjxRztkO
	Cox5LFf+yZ4mcPxCte9yudoJ3OyGpbZ+acMoh/c+pd/iqggEzuzis/uIlgPMj8CnEqDn7ri/WiW
	Btj4CWU31KwlBaOpQUlG6pn4Ja8oyF76Q0kItgZiVuDC/H1NQCwI+Mw5gVNMBlTZT7/o6hYlGCp
	w+GBv7n2IMKFi7A/cwElEl0q89IGB7iOQ4Ifbe89IQYrrMn0i0HPkzHG6TBGUKbyfzrTcCCxNBs
	nboDSGc2jU4AEok/U8CdQKrGrTN9g9z36s4+3JRDhb4kh9egUvC9Gny1DWmSQtFLuFxDSyTQaU2
	eMf/dlfb/9MNWQvvM7iHW7qBugmjgsKkRcBYxQlp8KxkAfYNz+Nm9i9MQj5m
X-Received: by 2002:a05:6000:460e:b0:4a7:790c:4a34 with SMTP id ffacd0b85a97d-4abb3b42a90mr68944935f8f.20.1796138425029;
        Tue, 01 Dec 2026 07:20:25 -0800 (PST)
Received: from grower.termidesk.ru ([185.32.132.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm69361806f8f.0.2026.12.01.07.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:24 -0800 (PST)
From: Alexander Martyniuk <alexevgmart@gmail.com>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alexander Martyniuk <alexevgmart@gmail.com>,
	lvc-project@linuxtesting.org,
	QCA ath9k Development <ath9k-devel@qca.qualcomm.com>,
	Kalle Valo <kvalo@codeaurora.org>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sujith Manoharan <c_manoha@qca.qualcomm.com>,
	"John W. Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rosen Penev <rosenp@gmail.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 5.10] wifi: ath9k: delete channel-context timers on deinit
Date: Tue,  1 Dec 2026 18:20:18 +0300
Message-ID: <20261201152020.521809-1-alexevgmart@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Rosen Penev <rosenp@gmail.com>

commit 81394dfb9a7905472957628b560ae894eae3a30f upstream.

ath9k_deinit_channel_context() cancels chanctx_work but does not delete
the offchannel and sched timers set up by ath9k_init_channel_context().
If either timer fires after deinit (e.g. during driver unload or
suspend), it accesses sc->sc_ah which may already be freed by
ath9k_hw_deinit(), causing a use-after-free.

Delete both timers with timer_shutdown_sync() before cancelling the work
item.

Assisted-by: LLM
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Cc: stable@vger.kernel.org # v6.2+
Fixes: 705d0bf83dbe ("ath9k: Add a routine for initializing channel contexts")
Link: https://patch.msgid.link/20260911213144.130192-1-rosenp@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
[Alexander: del_timer_sync() used instead of the timer_shutdown_sync()]
Signed-off-by: Alexander Martyniuk <alexevgmart@gmail.com>
---
Backport fix for COMMIT_81394dfb
 drivers/net/wireless/ath/ath9k/channel.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index 31b7921bf34f..d05565ac480d 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -1368,6 +1368,8 @@ void ath9k_init_channel_context(struct ath_softc *sc)
 
 void ath9k_deinit_channel_context(struct ath_softc *sc)
 {
+	del_timer_sync(&sc->sched.timer);
+	del_timer_sync(&sc->offchannel.timer);
 	cancel_work_sync(&sc->chanctx_work);
 }
 
-- 
2.43.0
