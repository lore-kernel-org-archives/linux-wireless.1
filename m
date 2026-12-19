Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682919;
	b=qjRgvkmARihcxU+H7E2sAXJBV0UpN99MSbvcXcEFt+N8rqPQKO1M2r43LRvRKBP+y4+S
	 bdmQBEC3wPyvHg4vC2WZv2TGEMwkJK8uhujqMFgIDX7t5Ar4CBPVt4ioKfW9Vlq3VUMZR
	 PZ0ZLmlwpcrSF2dVeoAI7NoAIGTGaWr6VIbl7otdrTuFMCi3QOUGeGuHGZ2c/+fqIJyNN
	 5qS3mhqZoTSuzxvGHXEnEbMrnoG16SVuOKHmB4fieY/FlmiE+eyLHd1aSgQLmFGToO69m
	 UwwJEsbnrljAiVGpB+96AYWzHI978QD0TpICvED/PsZ6mFTLJVBr2IZxU4JudL2Bj9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HeO2aR+loekAupxiTc0o9cnijarpsMEwxw8QRJ18GHk=;
	b=Ggz7rn6Ys/QpZ6EmelA/L8lsTRUOwPqq6YKIzQQ/YRS/Wik8N6PUF84pgC+BvYLoIZqJ
	 TEwO5wDnLUIM/4Qfax4rTpiHYKXHNFRQGV2EdNvKjN9SaXdYX/Mi0KYIhTG49ZcIptK+a
	 iWJTCCMCdZGlk+cu6dl97lnGKJ7YYqMWSg2N5JGdXsZgieMLYRoq4HzpfRpcWeNY4OwXJ
	 fJoxr49+6UJ2OGfV9S0YZUlrpr6bLuNYOdUjXe+o6Srbbqv0rDM4yjCjkSpIrKCqzeelm
	 ZErGvmMCuYcgsUI9WZFaltpXFG8oZLxtV+u90rj/PIRMZOFbA688AJqszbszHEzBTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8Ozh2iW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC59606A684
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 12:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC59606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8Ozh2iW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso2258266f8f.2
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 04:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682917; x=1798287717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HeO2aR+loekAupxiTc0o9cnijarpsMEwxw8QRJ18GHk=;
        b=T8Ozh2iWeck3BBRnrQKshDxZthsF05fJqdj2QoujcI0U4+PzMm1HM6SrYVvcbaRmqY
         gsLsnYEW4u1t+LWL6d3lSM1URyiU6SiWTpD3VuFUyeIU2u/pmQ96HB/Pq1IaIM6vbyre
         I2bW9Cbu0O736EyRx6b/yrImXdja1LWTHUNgyrirODm6klXepox+Vv69rGYBzd9UcRML
         arPKPxdy5HnkI72cj1/4iw/HzeO6wlXV3AERFmt7sm6t7c2SJI5WzSFNuKTvpag+2hX7
         K9Cwr50OkrfSUdCyCCqn6/F0+F8WUjg1sr3dSu7OpedKw8MhEkF5P8tjhOYnVFNHrBna
         +ntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682917; x=1798287717;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HeO2aR+loekAupxiTc0o9cnijarpsMEwxw8QRJ18GHk=;
        b=eHZbcEBpyeBC4uk5jXP0hYnYbCMiUcfTjnPPmxjqvxLdcAK4C6sE/MJtzBhKIyI5ER
         S/OT4oDvXK+lVgOBdNRkwEAlmajIdq3Fs+hMwNYqzGA3zoTwacr+oDFjE+TiycCXPPl6
         eBVDtFbPNw3XVRkYk4ZbyQ3GN9Vsiv+2YtE2NKhjzopqiWQKsUshwz48k4vBGcMGrMXt
         2pV9Ia0LRoLMLk1wAYvzV18Q6XfMCD2CYp+6N9FqfVsV7L4XDmVCLaSLULVLgcHbltoV
         aHM+0ksgQam7mFmPbVrs4mfPihsEsO9NlLIp4AAmj09w6OOoGHWDCrsmzrpSn31uemow
         emxA==
X-Gm-Message-State: AB4q+uHad3IKMa8TgC9k6BuqZaOPhGDIEaj6yzDEPYpjykSUeIQeloGd
	FknhNEd9p8eB9f13NE4wcV03o47zfsUy8e1IdV9WnwB6yGZ7G9Drcig=
X-Gm-Gg: AZFdTZcOa1MTTlYIZtWBhN+ejRIBwMqZXX3cem0hOJuRGMsG/qJLWE8Z6GdfN4dFAFA
	9QAFFHvLB9NwiSnYz1LcpFbweMNAgJLvhY/mvYb71RAvTGSbMVCM8m9jaOqF1X7ESn91DvKy7l/
	29HFQoUg+qMnG2jz+3X6OOSjxJpVzpavKECATrQMH8squKOaKDn3H2oSWmyYOSubyK5DEUVrP+z
	buB/GbX6wEyOo23ym0+F2gm7ZaXQ3xw0CD0teb79gLTXeFtVgwzoSTB84RJXYnFsTiUTQwJz4LN
	2HX/sWgxfA3l4vEs8NDlVKsr4F7Zpf8s0BKuLrVv7EB7iLaFjR8umFb11DETMv9VB7Yer2a2Ha3
	zuKFgr4+fKIg+YeA7ziWsGOehfdAsP+6Ak9mhTb336D5sWlR2dzQzraUU/+ZAOA1y1E1UI3F/J9
	8bgv4y+7VRA+slTFLgaVLKtCAXBi13n+EXS3SXtvJU7sq7G4Jv5qwUg2LqjAMlMomgEypRQsgop
	ZnsLZxEpuJ5ncIu9n4fkeqYMYhSJ4uQwmEd5ZAccSTg1c3hKryyovUChGDs0rxA5BqfogbUawCz
	Eg/arM956xrP1Rr26ibwtRKKSVz0EqrIDpr0p5a5DsZWnpH0g+oiqYVIMD9QJba0kh5sEt3jfKV
	TW8u3hgQKvO7gqK4gg6+gC3fJOuO5GjED0pdTtVxWC37ltAmiiKmNcCUUvwatbUXfBQ==
X-Received: by 2002:a05:600c:46ce:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdb31724e0mr20850575e9.4.1797682917032;
        Sat, 19 Dec 2026 04:21:57 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:56 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 2/7] wifi: ath9k_htc: count WMI commands and timeouts in debugfs
Date: Sat, 19 Dec 2026 14:21:40 +0200
Message-ID: <20261219122145.2089392-3-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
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

A WMI command that times out is logged only at debug level, with
CONFIG_ATH_DEBUG and the WMI debug bit set.

Count the commands issued and timed out in struct wmi and show both in
a new "wmi" debugfs file.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 .../net/wireless/ath/ath9k/htc_drv_debug.c    | 25 +++++++++++++++++++
 drivers/net/wireless/ath/ath9k/wmi.c          |  2 ++
 drivers/net/wireless/ath/ath9k/wmi.h          |  2 ++
 3 files changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_debug.c b/drivers/net/wireless/ath/ath9k/htc_drv_debug.c
index 9d354b1d929c..b9c9d2374964 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_debug.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_debug.c
@@ -310,6 +310,29 @@ static const struct file_operations fops_slot = {
 	.llseek = default_llseek,
 };
 
+static ssize_t read_file_wmi(struct file *file, char __user *user_buf,
+			     size_t count, loff_t *ppos)
+{
+	struct ath9k_htc_priv *priv = file->private_data;
+	char buf[128];
+	unsigned int len;
+
+	len = scnprintf(buf, sizeof(buf),
+			"%20s : %10u\n"
+			"%20s : %10u\n",
+			"Issued", priv->wmi->cmds_issued,
+			"Timeouts", priv->wmi->cmds_timed_out);
+
+	return simple_read_from_buffer(user_buf, count, ppos, buf, len);
+}
+
+static const struct file_operations fops_wmi = {
+	.read = read_file_wmi,
+	.open = simple_open,
+	.owner = THIS_MODULE,
+	.llseek = default_llseek,
+};
+
 static ssize_t read_file_queue(struct file *file, char __user *user_buf,
 			       size_t count, loff_t *ppos)
 {
@@ -506,6 +529,8 @@ int ath9k_htc_init_debug(struct ath_hw *ah)
 
 	debugfs_create_file("slot", 0400, priv->debug.debugfs_phy,
 			    priv, &fops_slot);
+	debugfs_create_file("wmi", 0400, priv->debug.debugfs_phy,
+			    priv, &fops_wmi);
 	debugfs_create_file("queue", 0400, priv->debug.debugfs_phy,
 			    priv, &fops_queue);
 	debugfs_create_file("debug", 0600, priv->debug.debugfs_phy,
diff --git a/drivers/net/wireless/ath/ath9k/wmi.c b/drivers/net/wireless/ath/ath9k/wmi.c
index d35dffd3483d..9fede90bc107 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.c
+++ b/drivers/net/wireless/ath/ath9k/wmi.c
@@ -381,8 +381,10 @@ int ath9k_wmi_cmd(struct wmi *wmi, enum wmi_cmd_id cmd_id,
 		goto out;
 	}
 
+	wmi->cmds_issued++;
 	time_left = wait_for_completion_timeout(&wmi->cmd_wait, timeout);
 	if (!time_left) {
+		wmi->cmds_timed_out++;
 		ath_dbg(common, WMI, "Timeout waiting for WMI command: %s\n",
 			wmi_cmd_to_name(cmd_id));
 		spin_lock_irqsave(&wmi->wmi_lock, flags);
diff --git a/drivers/net/wireless/ath/ath9k/wmi.h b/drivers/net/wireless/ath/ath9k/wmi.h
index f9c0fe54a884..2e214df1e0ba 100644
--- a/drivers/net/wireless/ath/ath9k/wmi.h
+++ b/drivers/net/wireless/ath/ath9k/wmi.h
@@ -158,6 +158,8 @@ struct wmi {
 	u8 *cmd_rsp_buf;
 	u32 cmd_rsp_len;
 	bool stopped;
+	u32 cmds_issued;
+	u32 cmds_timed_out;
 
 	struct list_head pending_tx_events;
 	spinlock_t event_lock;
-- 
2.56.1

