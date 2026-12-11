Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951120;
	b=dT7Pdj4IFKdHnhKt1N1DYWzr7fn46IfDUS+w9yW5wOW9SAiK0hKtn6YxEp6lftjJHqa2
	 IwTwhDqnevFWxW9Cr88xXIYU5/9CuXZlCYokM4IqiVpogZjaYwz2Zja3Xw52hLe3od/L9
	 /lIZt8mvwK20H79Kse9iYlHmW7Xrc15E8WjrvOWgIYwLOqlohWXWKrgynyOAtz9goxcYk
	 F13cpP6XcSTnegxKfNURWgzCtmsW/lOjimpoQTJDUeNS6cSTqHyWY4RWeq6r2ljwH0dAq
	 HFbZ3oIqLyx5L1C/owDlArGOz9CQxqWs6pGIfYnF0YJhwGiKsK5gQWiCOOvCJQ/+W4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
	b=diOihPRgZ2FaHOF0UU0RD0v5w+6+R8IJ83a1csRN4aWcBnoIvPkMJihZlEkUWzesEXgj
	 vcc7mvv0tSwkRJRZeaVE4HA1BceojcKeTHrc09ikFXtZ9GaY/JPdlDKdkPpgQcJWHbRT7
	 1FDTtGP0CtPUiAUA2NekIpAejW9r9fwVYemhPnD8k58I6p4IzPYcPUEvy6fiGlBmpzQ/Z
	 N/Wg0+ZJE7S/zUoY8oxVrE6/sB3a/rO3muaXaH87ay/NDrI63O89v84a5can0liVGITGC
	 J1nhykfG3hR6xNbhPPgNPq3MUyzylY7BVa+cmuZ5ZU9YTLgSHpKFthVrAHtzWzPRDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bzl7MrMD;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6C3606A33F
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6C3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bzl7MrMD
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso131142b3a.3
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951119; x=1797555919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
        b=Bzl7MrMDfrIgQhxEZUtjSWRMzghJfPphPV7iUxHEqr0YZreUqdaGK03RFn1d8HQASq
         BWsXdM5fdYl/qFRZtMFE7z6zY9JEP+3Pb+RLbHE2HkLfewj5NXa//owO5nWhESlyXhpD
         fFkaA80pDS+6B9o0B8jrQoDUSfA/Ut7Uwj7hAFvLyHnMLaa5hXEjyhTQWZF53ZNqipKM
         6pM2R3ubiEhmHl3ePBLcR5gYzVnZgidWxIobvrfoAoCT35X8TTzPVnUiR/tfpXERfSW6
         1zB1kn6Ttg/MeIpPcg9LKx+IgazXAcVOJnnOcScs0TNRIfFmU3keXxbDFQ6dzjkSK94M
         gKkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951119; x=1797555919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
        b=1jAQcWCmOsq1YEYOQGzpuImunDQvU12s6fuEFAXnscBytppb/+GWJceR1ytfSP2GZp
         89HXzW1yGI3bZdaco6I44a58AkCWtn35z7L7K40KmJJQ4/zutzAu7zG7fa390fb9JhNn
         +8z/fFvcaZaVq9oUWLYdlpYxuMduY0c9H3dFX8oG1T9KzSOYb3uSM5xovSaM0Bz8UaBR
         NlfO8g4+QdXzth9ZG8JhrsG7qVkTuyFvv1LJWbcmj4DPLHcYsZnxiRgJjVKKHGafB0iz
         LYnJzGSE4vWYI1aEe/M4Liuvjd1B3jMsAulukFkDMeksgcyyLswc7pbEY/lA/l+c+jeI
         xDYA==
X-Forwarded-Encrypted: i=1; AL+hErFw5b6vTD6acmk0+ZW2XFagRuzA44x1KB7HwJS8Dq/a/I9OCaPP0gd3+Ula2lNEWd0uHNSsULJCUJc1Dx6NIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNlNA+kgth8P8jMwB0P/sZfzcFkiDykMgqDRluNPSNI7PtT9s6
	bllSK4zJc3sJPeFwJpgHViPidIK+L9SzzPAq65ta3cAIYsd8h14mW9fb
X-Gm-Gg: AZFdTZcNuw4kz5WsuKRfbHms/yat/k/Ab46KM0bHgs0DnVhKHOYDbMEfAzhGlxt+GBB
	sfIliUzR1agJs3H+DGXi5k0d0JZ38fMITg+zdEkqI8WPvDWh+QO+hX0kdJvH23K8odEW8OVidA2
	MkUBDtFi1jcVlecClDE55nwhleiePp7LIWwL1TO6i0l6xb3/W71/KGmWvTxvt4mOeWQD/RmKiN3
	cOkJexqDnpDqrZo0l5stf8eRXQTj5iKwFoQziQzMR9vGOdaVjSM+tgXjeU1rBARJNwVRrG07usn
	3fDNS7l2ZK7uOQjgGeimtEmsIFmQR1dXV5NHxQYC8hTbz6W2xVZ8aekO5cbKkSfj3XljxcAEnAp
	6jVyqLQJUVDtTd+DeC89U74UgmNJR+tTbC2MY38D7HS8QQ5lpUO1gOJkrQZ0E4MifmxhE7YENu3
	hebYHbgRYyAUgj9blpDeFnhnCEQp0O3UUWsPu09nor+gR8d1Wqi+Io7ct4bYUdDoI/ri0MCRyJI
	HZw1O2i9q5kdjChRi4+z/LGUmiLn0nJFIaKRATwTd6rpVz6LrtQlLlUv6oTW6l63yhhBKl4V/iz
	AI3UhVci94RmIww0i6TIMm6flYjmmFfjaDtJlBKVkPAjYJWZkrLBCkHkJ9ZLS1J+eX8QjcrT9FT
	3G0z+tf3danvgtAF1mkifHRuTWvS05e4ajaEsJQviJOl9FDlhT6x3sz50RcMIc1KaqxmdP8gqEw
	j3Iq4V91hzDEfQhfW+5W9wYV7Gse/AgQ9IlacWCVQuMIgwX5A4G/9HVlvS/Rw=
X-Received: by 2002:a17:90b:568d:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b8ba1c7245mr651896a91.6.1796951119306;
        Thu, 10 Dec 2026 17:05:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 6/8] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Thu, 10 Dec 2026 17:05:03 -0800
Message-ID: <20261211010505.625785-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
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

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it. mt76x2u_set_channel() used to cancel the
work on every channel change, until commit f4fdd7716290 ("wifi: mt76:
partially move channel change code to core") moved the channel change
to the core.

Skip the calibration work while scanning, and don't queue it again
then: mt76x02_sw_scan_complete() queues it to run at once when the scan
is done, which does nothing while the work is still pending.

With this, a single-channel off-channel scan takes 0.77 s, and the
calibration work runs right after mt76x02_sw_scan_complete() (traced on
an MT7612U).

Fixes: f4fdd7716290 ("wifi: mt76: partially move channel change code to core")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..0ff44d8020e2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -45,6 +45,14 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	dev = container_of(work, struct mt76x02_dev, cal_work.work);
 
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * Don't queue the work again either, or the immediate run that
+	 * mt76x02_sw_scan_complete() queues would wait for it.
+	 */
+	if (test_bit(MT76_SCANNING, &dev->mphy.state))
+		return;
+
 	mutex_lock(&dev->mt76.mutex);
 
 	mt76x2u_phy_channel_calibrate(dev, false);
-- 
2.56.1

