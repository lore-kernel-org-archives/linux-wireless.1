Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230468;
	b=ySL1JnPUpazuFlXzGHhx+Kj6WjhFAfSOF+Or+6tJgnf1MLD//XIiMLdUzAdxajFPujKT
	 xw95q2aISFcG0zwSUQSxRKwiFkR33CFR/SmKdv7jDQWVm1sF+DarXyNIrknNjGs8IBOIi
	 MELff8DYu2e4EKIQYMWuYU3sgbbPn0v97r3AKwtNnF6IsXOn5piYGaVtV91XeKUUXolUD
	 w6nAZg9GtC0o95Ne6P8BgzalIZiZ1/7FXHSu1+eK3ELykksckTIPYRbg9nazcvmEP9Q+K
	 w0WMW+92WuilSsjGVpx0X1rme6yR69c1KpxTcwnotpjWFy7fyN2c9vmtwaZCd5zqTBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BTJf0cmHAn6vSI48lwGXNhZO7tHrtVg3ECxgvV11g1s=;
	b=0gXmZtSDSN4Q5P+ayYBfcz92picPnbXRoOHNasE9ku+b04y/aVLVZ5tVOdSPeb/L43Cj
	 C/u8a/dJcduKX2cUzd3oOhJi5i6L54d73LWROGHyzyxu1zcKDVSFJORAi3ZIU+U/+KCBM
	 NQ4zNCHCy4XOVLTLtsJ6knDeUTwVnftiTq3pxrapKob7Qcvb0OZsCwaRHqwuDTym0DS5K
	 S6ugiyMJB+IoNgeE30cFCmG+uNmAiSPzk2BPGyUPZpGHcMc2+vFL9qVwsZbfJuK5h2Mlc
	 LGQw63hfKb6DR2REKumPQATToVvLS1w6gqrZdZTNcMa/FkrvCAbJpYAXKD7/5oFE6hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUYfis0N;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4515D606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 20:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4515D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUYfis0N
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so4399540c88.0
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 12:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230467; x=1798835267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BTJf0cmHAn6vSI48lwGXNhZO7tHrtVg3ECxgvV11g1s=;
        b=jUYfis0NVKP7TSc6JhuxlwHRT2qanFUPSsT62fSRPvkarhVwEMSG2f54+MsnzQiiyP
         2LK5PY7VKKL5RURxFThrt1FUpMbG2337Nxqov2Z9DN27f3XOWGOJkt9Jq6dJR37RLky2
         js1jm0EB/Lx74oI3XMRYUaTj29KTf9yNMEKAGW1Quhoc84/3ehmeWAaSFI/W1syvXP+G
         4usi0L+nMqqi7CXZXHTBKRzjeVIwc0yno2mMLAdUa3j3Df49nlYBCMDRrgrK42XBjgqV
         Zo+EMkNdZL2IxRrWvwUC+vbBfj2q5xAse6h2pfuekGrmmEtYR5gwzS1KlpRvXGAJfX87
         bEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230467; x=1798835267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BTJf0cmHAn6vSI48lwGXNhZO7tHrtVg3ECxgvV11g1s=;
        b=dEaO5YDum5YPPgJdMqob98NtyddIjKLZdoHPQ9SB9Jlbcu+DP94VGnWdSi9C/kLu3F
         hBSmXLUPahnRbMa09EkTfaoiorsWCXAbucu9UhAlvPutkCzg4iSOx3GPijXJMsiioeJo
         NW0h/aVYz58PVkLJSwJwr8FcN3vLuz2onoUYK6VVAeRKQsXAIrwQDe7CLhJFBnqBhCFg
         HaeJ9A6eM0B9MNVnFBjFVgvIhCOQMGyinemwvHjJxY3qnrikLHKvGzJUQ3A3N8o2AQWR
         5y76vL5Io4pesAZxgYcRdIx0oWFXLNZix2i72S4Hwzq227qGMhnkqbjYlwulypwyCmo+
         AHTA==
X-Gm-Message-State: AB4q+uHzVnRyWMy3c1c2Jsr2LFuh1qHeytSA7IQa6crSptkLuXvuYJxj
	XVaSWTScIkFxqZM5+RwdnfALofvEC+LdH/oKDvHdkrQhW31fTEhECgZA
X-Gm-Gg: AZFdTZe1tYHMbOU3AGoctagtvtJZSzY+S/0xk3KL1B+NXrweytJl6p0DEoovh+zeKdC
	NDp+n8k7aj2wbXtbfLnldA5rVGSMF04XM6amkPNL/LJ0JA97BzQphrBSJAw1HvgkhgKjx1Nf8AZ
	qI2HezZrFPxFUcOxahEIpaWx1rhA+Uc7A3rq4PwEsQu/sTycaHVgllVXRs3NB4Db4R42P7gTla5
	ht/yTEub2Wvm9V/fAVoVpoSdvdiEaWFCJ4QzRDPWAtIG3Q9MkfKxCpXPWmnEkPRDNRLIVgK/RNB
	vyZZ7HMNKQJCAr97X9Bc86OKvvCmjOxnV3S8VsOOb1mOswW0mX9Z8WtJDNqjjP6PkWd2SCUT5Up
	Wt9pbN8YWf5crCSGW8hifPUXJaqxv4xRpGIKPrv0/XtkHgVYXvGYAolz6TiiopZqx1YWtVanqSl
	kwm8vtXbaFKY+rMiIAMd1Y+GFqf/MpA7Ex560TWwxXPQYDrbjCqbT48sS55Ce2P3RRGaxVQv+Y6
	/ZxfIxhfWbY9N7vToSrX5BqQs2f12qhXoslU22BZrx+WXv8s/zcYts63oAdl7NSSssCVQ/yeztM
	oOsSKFXjhj0FRPins5x+g93CDqWw1XZmf6ud39oy1hPHYwEcaGI=
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr13724439eec.22.1798230467148;
        Fri, 25 Dec 2026 12:27:47 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15385283eec.11.2026.12.25.12.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:27:46 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Orel Fichman <orelmz@gmail.com>,
	Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org
Subject: Re: [PATCH] wifi: ath10k: reset TXBF before taking the vdev down on disassoc
Date: Fri, 25 Dec 2026 17:27:37 -0300
Message-ID: <20261225202741.2303215-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
References: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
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

Hi Orel, Jeff, Loic,

This patch fixes the crash on disconnect here too, on a Motorola Moto X4
(SDM630, WCN3990, firmware WLAN.HL.1.0.1.c2-00498), but it is a partial
fix: the TxBF write can crash the firmware in more than one place, and
this only covers one of them.

I sent a patch on 11 October that removes the write instead of moving
it, which covers all the cases I found:

https://lore.kernel.org/ath10k/20261011-ath10k-disassoc-txbf-v1-1-51e09115042e@gmail.com/

I tested both on a 7.3 based kernel:

                             this patch    October patch
  disconnect                 ok            ok
  resume, without WoWLAN     crash         ok
  hw-restart from debugfs    crash         ok

In the last two, mac80211 replays the disassociated state on a new vdev
that was never up. The write crashes the firmware there even when it is
sent before the vdev down. From the hw-restart run:

  [   53.211228] wmi tlv vdev 0 set param 45 value 0x0
  [   53.213037] wmi tlv vdev down
  [   53.459600] fatal error received: err_qdi.c:459:EX:wlan_process:1:
                 WLAN RT:307c:PC=b00c8334

The same write sent alone, with no vdev down after it, also crashes it.
The replay happens again when the driver recovers from the crash, so the
firmware keeps crashing.

The write is not needed, since ath10k_bss_assoc() sets TxBF again before
the vdev comes up. I will send a v2 of my patch on top of this one.

Orel, could you check whether your Nokia also crashes there? With wlan0
up, not connected, and CONFIG_ATH10K_DEBUGFS enabled:

  echo hw-restart > /sys/kernel/debug/ieee80211/phy0/ath10k/simulate_fw_crash

Or, if suspend works on your device, suspend it while connected to
Wi-Fi, without WoWLAN, and check dmesg after it resumes.

Thanks,
Fabricio
