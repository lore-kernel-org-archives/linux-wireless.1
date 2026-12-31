Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748962;
	b=SzRmBmFRkU0c1zIl0qbdzjk9TchDGVVC/STRcWw9GzbBjtAPrns22FfokqGvlRLnwrlR
	 2RZIB9XYQ2BYfr/xr1UTxC5L954uV34W7NlEDkKjlG/ITG8H/94Zr/M+bIujzEUjFU1cf
	 wB9X9X2JjiyNjplDmjjL28gHS51Jo5yE6TzXUPNur08vcBJtvjEKBCfRpOl9iQM4Dk0Pv
	 Gyc3/yKZkIqRBA4QLeS73Z4f6zBm+h6cA1NgcA1LbbzsjXKk2b9yHJRL6Ej4cIG+O+f+h
	 EYL/rHxxMn8QwsMon8P1Pi2PME02PX/WzwgSC7oCiOJagymiiR+9dRu6uGS0xIqvvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=30U8MqiERe7ysaub4qeond02/vUJf/ZBpeCntOzAulo=;
	b=DsbJiA5QOYiQ0z/NqKcWWy5G1HN3AO9Iv/UVltem4cDzChcO5ywbT7TII2hPP6P9ochj
	 yGz1gBghNVJ6sR61l+f9iNcTfKj3TvRhiezMn7X+NsWVO+IMy7Droj/ueyL7L7NtSDpnx
	 MUFDuIC6FLGBnpV3WumWLT0iF2Cf2c7MmT8VeF25g9GLMey3PNYwgx62yWXpkeblWn8h5
	 I6nmbelS09/a/RkrcOBUfXHTAE1a66nKAap+/xMCyj0YpzN4H8kfv/9VgsSFggCiFl4Uq
	 OVU0Wg75F77r+YhtjdF6r9SDp3MmgJoQaPAdk9zKWP/eIC1nzbt+AIOntER4AbBddGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKfLn5Iz;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04CF606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 20:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKfLn5Iz
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1d6231bbce7so5463748c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748961; x=1799353761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=30U8MqiERe7ysaub4qeond02/vUJf/ZBpeCntOzAulo=;
        b=pKfLn5IzTDTBO/5MlySAJBOi8+xZx8LrVxlQ1W6OzR96S5b+yHSVsxk/I8MlcL5SgE
         aJaYqA1WRhKQWKe0YSo8wQmBz7nQVgSQzP88LhrWkk5pvN+lD6KjEN0s3MWmAqovuhsQ
         +qa3+HfBAJCE+cQxlxagvBferHQsW2DzACwUk08e56EgB2gUOFD2PgDcyEa2TC/NAMBQ
         2IlCTB2BRYxayZ9Eph3uf8oF8e9R1JPOeDCe8G/kiwwM5daxVaQ79IC9sgXqbGACClke
         VKJ8vvk4TLNJcig8XcbDRibrhn+oE7wdW8S8t/UX6Vd+e/4eAh67ln6Sy9fgd8k562Ny
         FChQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748961; x=1799353761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30U8MqiERe7ysaub4qeond02/vUJf/ZBpeCntOzAulo=;
        b=MjNqulCItq3tw6z7kbdgguwpQ3SANpTVEzLbCqe4u0J2dO2yv3PUU7Idtj4R0kYdyE
         gLgcbyhdB/N2KFKzEG4hcZdLJ0JxnyG9QMJ/rEbW74RAgixPuFPJI7EgnRyTeybQhka4
         CZ1mi+BrSvkCXbRhuivoZ9k5DY1N5oJdMhD+awgGfOhZJOfokMWg/K2fap0GwSR1m/iB
         qeoCg+jVvnms5qwl4+I5Z2ojNwudfhhy3TwnOXB/cSiLqjXv+2Zv0vZxouo5mt7IgnjP
         0cq3H3msu7XklTWQ7l2SlkylKMpxkFIy2T+qjoacx2f+mwcLRbIZD+OJE3dKRYSa9CMV
         dqvA==
X-Gm-Message-State: AB4q+uFXKXC7rSG/0N7GGllQBe2Hro00jeWqRjfmACBCCAPKv0BKjNZv
	0cdKXtULJ+YSqlxWCsGQVVVF+b/FSZZcnSsr5ZWvKYloZa+ibuDYcKdvbVqDT/h59d0=
X-Gm-Gg: AZFdTZcQ8m4pUwHLPLo6P1SorVpO+u4q+6S4XU2gotWq8nPC2jYyT4kUbdQl1mVc4oB
	WAVHO1K3aJcl20zOwdoPeKBNFV4CbjDTfdCZDuTm1auoebqUDUbL4czeyb8SWdyLSYVof+Pn1YN
	+CAkRG5hB8pcTOgF1uq8Ls3qq/s7DbDSS4Xh8hy8Qsb+6gFOJoGBO7L98wwu2qX5/wScuO05eqJ
	QU6lnVZGcV/DLmkalwZtrj0K8dJ12caoEP7uyntfiGH+vYBg696vq8PPbdJ4YIzyzUEFmYjlbF+
	olCrlInTukdUx+eVoGGX+qMSEiqsmDPpyIPHpGPNmqvHznGaxUy9ba1UkA2HGeB436eQql1Eag0
	BCdcblGsyVLIGRxHsiq6hEpD3G4LszidsFRM5EkAZV5bxNGS0rnndebj7hpDja9/6s1pTWwS8Z7
	NHbhtIXqLkWKWIYeSTzOtpw8YU680taVHeQCWhLA3VtNJ9BgotAjCYMlXmgoSHsT7HyMYQejPtD
	wDu9StMCkOCXEUr/zUlQ9q26PYZNku/9YT1MWaCoW2OdPmU28ASr+Wi0EbvpFrXUD+uqenEUiBn
	mFE50OXxuSmLNkvJHa+0zTEA1dJbqem1I1s=
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id 5a478bee46e88-38b278d04fbmr44993649eec.22.1798748960743;
        Thu, 31 Dec 2026 12:29:20 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm86237988eec.28.2026.12.31.12.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:20 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: cfg80211: cancel regulatory work before teardown
Date: Fri,  1 Jan 2027 04:29:16 +0800
Message-ID: <20261231202916.3225750-1-0xbeac@gmail.com>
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

cfg80211_exit() and regulatory_exit() tear down the module without
cancelling reg_regdb_work, which is scheduled from reg_schedule_apply(),
or cfg80211_disconnect_work.  If module removal races with either work,
the module memory can be freed while the work item is still pending or
running.

Cancel reg_regdb_work before reg_work in regulatory_exit(), so a running
regdb apply cannot requeue reg_work after its cancellation, and cancel
cfg80211_disconnect_work at the start of cfg80211_exit().

Fixes: 007f6c5e6eb4 ("cfg80211: support loading regulatory database as firmware file")
Fixes: 09d989d179d0 ("cfg80211: add regulatory hint disconnect support")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 net/wireless/core.c | 1 +
 net/wireless/reg.c  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index 96cd601..b101753 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -2333,6 +2333,7 @@ fs_initcall(cfg80211_init);
 
 static void __exit cfg80211_exit(void)
 {
+	cancel_work_sync(&cfg80211_disconnect_work);
 	debugfs_remove(ieee80211_debugfs_dir);
 	nl80211_exit();
 	unregister_netdevice_notifier(&cfg80211_netdev_notifier);
diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 090d217..3d9d653 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -4454,6 +4454,7 @@ void regulatory_exit(void)
 	struct reg_beacon *reg_beacon, *btmp;
 	const struct fwdb_header *db;
 
+	cancel_work_sync(&reg_regdb_work);
 	cancel_work_sync(&reg_work);
 	cancel_crda_timeout_sync();
 	cancel_delayed_work_sync(&reg_check_chans);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

