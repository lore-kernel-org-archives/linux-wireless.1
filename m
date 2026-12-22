Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966110;
	b=1BE6j7QYNMzHcfhJJ6td0Vu214yIeUaPseICrCDhj+nmzd0uYWXQfasxFQkJmn4IZ4Sk
	 gcqty71+PcMnkf2xPIdEh9wMo/wBDyIR7NHiiSKRRLMbyvV6I+PmIMAnxhMGfgxQQ+gqL
	 L4gyF5lvDRFRYYUGnUQ3SQ60UAjK3CQT70wU/STeo74e2grg6OZC9R8cFWdaXxmAYC7yM
	 P/F6oWagQK0dlErifPAM3sKNv5GMVGVmwcuH+7/zT6iVP+RxPNqOhHvd2CmnjlKzXZtLB
	 RJZuFA4JPbQiLpzv7czG3bLO2I2lsZSQEd/ZQYvURysk1NyID+Et5isU92Bz5WjxxeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xVJ4XUjr/AH+M5aStdLcr8zUflRc3qfU82uEUHYixms=;
	b=xgqHgvAvWFpJl+SQx1ibOohjh3kjyv3JCwLKnf8btfHol2HgsZ2ty+tF6GZjTJqbBcDy
	 lDgydf2nkvHD5FSvcjWv9syI1md8fVjiV/ydAQkNjZdPgBqMHm4uxESqDDuA7iPsr15YV
	 X4nvgstKP38EmY0SjqPAPPa9qCLKIKAd+yiWcQloqXPqTLCnbwZZITWmwVUSXZOQdK1Qu
	 80CVGmU20FSD3dV1A30sYdTMQtNUgK0QyV2bf0q0Q8L25c+wa0a1XNEgHHFA/msHrrGTp
	 9vSdU0u/L4PYEX+b2LDzzq7P3GMyqBsaQzthusu6bGSB738WOcRl66lHD/DuFvnhACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz3H+8uV;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB76606A336
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB76606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz3H+8uV
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so636855e9.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 11:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966108; x=1798570908; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVJ4XUjr/AH+M5aStdLcr8zUflRc3qfU82uEUHYixms=;
        b=lz3H+8uVSMztxwd7x3Fz6J2vHqNOPEkYfyd0VuCekLTMjWLyq8GddeiZ5F2WurE2EQ
         q3foAgJsMVjPWEQlwc9MmBsO3Yp8Pt8klzH9TJ4I8JIzaOBHbp8UshS6LzRWTyUot6Az
         Fv+Vd7kxocfcd6tDTJCVMt76CB0ZO8kzU4zL8UOa2fnQmVTFb72U1ZbP+YGXVTRJbK4K
         rPWXRz1QFS4FeGa9CTE1NmwdeAJAFS2o/b9aLtNvbpFb448VNK+RRPANDJurrl1ZQTwA
         qaww3QCXwjrm9rrx0ib+wHMJYHgc1+hEnnNuXuMXqROBOlfBS7VeRzgMOyEICeBFOpnt
         vrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966108; x=1798570908;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xVJ4XUjr/AH+M5aStdLcr8zUflRc3qfU82uEUHYixms=;
        b=RF2gARiZzANtGZ1iCAblOx/BF1PIxeDt4blkUPP50StvKKxhqntdlMtSLwT4aZ8lOO
         DhDs70saLmCRkMb0o78LssZYdX4hV0WHsgUuEUXVVy3er+KjpR5g3tFRQXtCfyR2BiPz
         FJIOJoiKkiWL/lnZBwefuL85ZMwdrs/ikpeabwszIqw85gAugnABzCjKv6ZVrunLYl6k
         7G2vHTcoAo6G5tKwvpehhkTdz/cHsZWD1D6iT9j29ETw/fenolzrZe4bWa0kumN8+X2d
         FwUgPRkZG6py7HT4BR0XrIypmTLWrVjDRiQoKCyJ+zC26FX3t/FKajEGmbghzMeNd4Un
         qXbQ==
X-Gm-Message-State: AB4q+uFZRxGOvdSyeUNnWccVDZGgecOHV/U3KYjwx6kImJp/VY5CDMoS
	MAUlPf3VLv4gglmX3SleTSvAe8lt6ipoCNfPlTsGWRR0q3ZUtPdAUxLQ
X-Gm-Gg: AZFdTZePjQLuJefnfRxm7U27H+CTOz0QvW9jEgAeEA918lXNl+D0zdPIlYNh53tAdgk
	aIyVuhMHG970qtiNyv+uhvGiX7EWy1Hs+hb3j2r87iHzKI2qDUHc/3oF8sFNE7oyhbEZyA5z34c
	f13K/UPG/q83Dk5Cp6WfO7woKRyukkEwOBK74sCFONP4ECvP02zKTaTVwZrsK1XD3H2/6ZzB1CZ
	hAJnhO0GhxIMCO6uTCrsSOHgDnXG5PvVJEwv3izFwqHqE/7hLkJ6VfBOyKxhWgybuGmUzZd/DDh
	I5NGPE0UBEEfCei51poM1/VAvvtSfECRj+GQaWubFKACfb8T2hG2uSNrWk1Ufj//wKVsmVLKAf5
	gfuYj1cpn0rXvlC2nfBbgTlBdSWxvRS2lBinv1eDS2MdC4wy09/2md+eH5spBGbPQxwdu80OdPp
	xhrt8mzUzrttOQKNhREGjVnRAAwmNQAZ/ZMOh3i4cAiqgXW8stDoHYr9I3kkEH2RYN/kv/4N7/b
	bOhJAcKqdk4snyYtRuzjKqKizar6FiV6RcISnSsl6aumi7qUF8zrtWR3C1PzgeqrPISKlyciSmv
	2Nnx8ykLVWKYdauPhih7m/Kzm2Eh3zeS+waU6R+QXl/mlralZ97x6bvUmRExG/OtgaZHJhYplse
	yfIJ+OSUik+2cvVcfHAPI/mH3Drygk5x8jj2wsuUQPzw5Pg9TqkKlIF/6
X-Received: by 2002:a05:6000:290d:b0:4f1:3c9d:5b9 with SMTP id ffacd0b85a97d-4f13c9d084amr1615725f8f.3.1797966108194;
        Tue, 22 Dec 2026 11:01:48 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm23877244f8f.22.2026.12.22.11.01.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:01:47 -0800 (PST)
Message-ID: <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
Date: Tue, 22 Dec 2026 21:01:46 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
To: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
 Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I tried this on a Motorola Edge 50 Pro (SM7550, WCN6750 hw1.0) and
resume fails here. The base is v7.4-rc5 plus SM7550 support that is not
upstream yet, so the wifi node and its "wlan-smp2p-out" smem state come
from my own board file and may be part of the problem.

Firmware is WLAN.MSL.3.0-00417-QCAMSLSWPLZ-1.55783.10.

Without the patch, s2idle (rtcwake -m freeze -s 25) suspends and
resumes, and the station reassociates afterwards.

With the patch, associated to an AP, two runs out of two:

  ath11k 17110040.wifi: PM: dpm_run_callback(): platform_pm_resume returns -110
  ath11k 17110040.wifi: PM: failed to resume: error -110
  qcom_q6v5_pas 8a00000.remoteproc: fatal error received: cmnos_assert.c:400:Asserted in htc.c:_HTC_PipeSendMsg:1544
  remoteproc remoteproc2: crash detected in wpss: type fatal error
  ath11k 17110040.wifi: failed to enable dynamic bw: -11
  ieee80211 phy1: PM: dpm_run_callback(): wiphy_resume [cfg80211] returns -11
  ath11k 17110040.wifi: failed to send htt version request message: -110
  ath11k 17110040.wifi: failed to start core: -110
  qcom_q6v5_pas 8a00000.remoteproc: fatal error received: ceosal.c:684:Error Fatal called
  ath11k 17110040.wifi: failed to reconfigure driver on crash recovery
  Unable to handle kernel paging request at virtual address ffffffc0831c5090
  Workqueue: ath11k_wq ath11k_core_restart [ath11k]
  pc : ath11k_hal_srng_access_begin+0x8/0x48 [ath11k]
  lr : ath11k_ce_tx_process_cb+0x74/0x1d0 [ath11k]
  Call trace:
   ath11k_hal_srng_access_begin+0x8/0x48 [ath11k] (P)
   ath11k_ce_cleanup_pipes+0xec/0x118 [ath11k]
   ath11k_core_restart+0x64/0x174 [ath11k]

With ath11k debug on, the suspend side is fine: WoW is enabled and the
last message before sleep is "ahb device suspended". On resume the
power save exit is sent and nothing comes back:

  ath11k 17110040.wifi: timed out while waiting for wow wakeup completion
  ath11k 17110040.wifi: failed to resume hif during resume: -110

and the firmware asserts 0.2 s after that.

I think the difference is in the SMP2P entries. The vendor device tree
for this SoC (crow-cnss.dtsi) gives icnss2 three outbound entries on
the WPSS edge, not one: "wlan", "wlan_soc_wake" (with an inbound entry
for the ack) and "wlan_ep_power_save". My board file only has "wlan",
like sc7280. In an earlier experiment on this phone, with the other two
entries added to the DT and only supports_suspend set, the same WoW
suspend and resume worked and WPSS power collapsed for the whole
suspend. But with those entries present, data traffic stalled on most
boots, I assume because the firmware then expects the host to vote on
the EP link state (the ICNSS_PCI_EP_POWER_SAVE_ENTER/EXIT messages)
around register writes, which ath11k does not do.

So on WLAN.MSL.3.0 this seems to need more than the "wlan" entry. Is
that expected, and is the EP power save handshake something ath11k
should implement for this firmware? I can test patches or collect
other logs.

The oops after the failed recovery is probably a separate, existing
problem.
