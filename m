Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943025;
	b=2fTE66BVKaimpFMzwQNOLDroi52TMio716sh9jUyHf6TpJaQvrasP7rwmswlN4kI456b
	 ozBe1r76oGWxmL7gLRyYoKkZSEm4VSW6pbb2q7smMH8U07zYwd5bleECZgUfJVOVVSGow
	 90wDyyiOdO+RqRyb31SOFea2/uFXW7rwi+Mp176+JA/IaiHrPwjdzjl4xLhUA9uDswqWv
	 r5EAdfAUTPLwEVyXzdVFQPCu5zoC8tq9TbUW7m6tNxg8hoyYsJmwPMLv7R1C0yvNu+FIr
	 BSo8uVLMtKbAYyytm5L90Zr4nsR6SuuTcnNmFaRLx3Di6nqDvRrU3tPaVl6nYYMwV6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Bra6GOzUHxPEiFoPSuvH32c+taQNHpWwv3qGC2h6ODo=;
	b=TeLvvRjpVW+D9IlPve66g2JxDeS9/IE5AX9cvceOvT5P/HLtxR3Yjy3OzHz+UlqmF2MH
	 yh3qcCAJqOLTUTs88o+mpAYbgpJkMWn+toMerMQtVHkSj2vqgCcsAJVNj4wWC3nI8ck/D
	 igvU0scGa0KFMPsfFZJxaFXi9QFas9bwKlJ1BxgyMUFJWiUFhDpmVKCtd6Y+ZgynP54dG
	 oMEWw4ag+AChkuVUSu0cXhOLpTjoRSp58LqgEc3q181pK2IMU5ieQWTl4NxQrgBtbQqww
	 UWjycol74NoY1QgH7ypts5gGJM8gJ80f7RNFKHHNdysuDPFbcizozx0L7HnRIIgNteA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDKd+A5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A01606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 09:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A01606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDKd+A5b
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92157f2e8c1so84035206d6.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 01:03:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943023; cv=none;
        d=google.com; s=arc-20260327;
        b=pVIvWzlwjXEKaX5rykJBCqLK9/XN58C0+I2FhgpMbFukIV0Cc1WYa2ALRhSQK7OxaI
         A4nFUEBUsisu9Xl5vWSKSyTuh+KQB03sjr3/QQEwYjvAIJYj7Deax/HtL5OQjijZ9Lja
         kne1SzzPaiUaa7xxMRtrIjjWw7jmXgrynfdIm/4mBqfRIN6pu5gM4zazvJbtJezGfyF2
         KYiUu2u7k6Qr6cW39XNh73HdQLlO50LWQU9MlgGTK1woA4QLqwCq4WQE2zg9jonuRDya
         v6iccrkrChAHJN58vfvzH5BU8CkNfBSKbWutcgGroXNr1l8ceYESj5ZvC4czNLcTZtkn
         LVnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Bra6GOzUHxPEiFoPSuvH32c+taQNHpWwv3qGC2h6ODo=;
        fh=257NU1k7yWpMtvADl0QXIxasDlKNfhRrsESSisMuHik=;
        b=Q/qYLkKVEH1dXY2lolRdghAfs0xf98k8pY9pmnaE3z/kMBki+3c9zOWIyppdnBB7eh
         1HGgdvYBy2Fyi9geKa8HdrxkS85gFCya+AxNqbpiMP/fuSNJ9jW0T/8AkJqVsnrQQK7U
         EtZm1kWu8GVvMfybqZe82TAz+it/4v33JCKVwBmyXYtOmsAUIwlJyyqtMQR0bs6p+21j
         k4ukSqGo+As8U6z/mGTAOfMIDAHq9LfUZECURgP6vjiojIhqD4bz5tyJQB9sK5RLwZik
         S/nSlZJH5skxQKgaHdViNtpcISIX5+DN9e0gRjEJu0CPqulnlEP3ZlXSkiKrgQHsKJHl
         U4mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943023; x=1796547823; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bra6GOzUHxPEiFoPSuvH32c+taQNHpWwv3qGC2h6ODo=;
        b=QDKd+A5bD+L7AFDfDQS5fgy4fdgEcABoUMAw1ST6/zykkAHcbk8Hg+zTkd8hSVLSiK
         XdJjL222HAHZR/qJteWfPoqoDBxtAwBNBeqG+xH0ne23fE3PJbd5XMe9kWSNY706RVCV
         gplLDuDd/+0ifvXtvc5rQoAOXbg4gyNVo1RrgAVY0CPv98BWXDAwFE6aigsxvY5VNaWM
         fmqeOJ5QVNUridWppeXLOZkKPoUO+bjf7e0x/f+SvLPRkom4zGV/SyQLhyiFaSezcD5H
         PoqOCJys6CZkVHj6eAcKC0hsYLdohRgi5PJ4qn/rhyuf/dzdyPoB3/h2Y5zN/GSliXs6
         riGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943023; x=1796547823;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bra6GOzUHxPEiFoPSuvH32c+taQNHpWwv3qGC2h6ODo=;
        b=C9sO83aLdCPgiaFrcE7WIxxDH1tLhSGcmaSe7wjFavToXJ7KckagOEG+t5gDQbQ5KP
         WMWK0Ab1RIm6klZqC7LTi/NyGy1W62+n2UkJFqpO1F3BB2c0oGpv/xGRu1S8kIAP17MY
         jj2FCMz/+jHA9XBl+3QzZyzqm63jZAF77dTfuxKizoP179mtHHKq9DGaaAd1LaPEFwJd
         6BUX1UFH/RgZTe7cclyLegmw9KEm8xYzPIyFPjZ4I2EX+2t8j3sHbCCffdq0czL9GpED
         YqdvkiP+oLhGG3JyIYjideHxdlbE0GcdsCC4NM111jNfUKmHoXIf2+uzyaNCTXdQ1viU
         fO4w==
X-Gm-Message-State: APuU4Z+crIi3++QZn6Ml80etih63HCDncKZFlIuju9GTOcG6hrcRQ8+q
	NP+YMKwSnXiz6Bgl+uV/lIvhF/mKfMtcyfSTAwu6v7E8PLgIDOjgnNg60txBH+hvRSaE9PEHPU5
	dPSxAyDZcsmf2VC2COncKbQSNa7l8VhxUh3K/
X-Gm-Gg: AZFdTZfCDKJmhKV7CEVmHAo1kbA0IK82SEvfeJfbP9Vv1eWmxJsp4Si6hLdjPZO6O2b
	zCrK67iy0a7+cM/LV10cJHUz5DqM9PmemQMrhzBEb0BRf6YaQqTS6/9KEzA5zVsmJO1CZt/X4if
	8SF1C2x6NTwXIOdCr0bHF+kTpplVBuYz6FUraNDFSPmVU0502TUr5Fd1SJvIzbdJssWL9Xh1yPl
	gMcGFTLNxMDVnAotC1CVlXr9WfvGsgxsXFuSerf2fQPOWqX6a5J17mSomha57ulp9emhJg1UcRm
	DvPTI/Y59jiyMePpZZMVXwXSms16xniG3BTYIPIwYxqrLxWubotyypHFZv8CQ+cZ1B31ouuH3S5
	Yo18grDGJBTX8WzVNh4X1r0FXvdO0/YbVPA0eRA==
X-Received: by 2002:a05:6214:4f01:b0:91e:9b7a:7f12 with SMTP id
 6a1803df08f44-92134abd48fmr428282056d6.9.1795943023304; Sun, 29 Nov 2026
 01:03:43 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Morgan Wong <pbodq2@gmail.com>
Date: Sun, 29 Nov 2026 17:03:31 +0800
X-Gm-Features: Aa3M54oHc7GfH92LJRkxh7ihbhQra9FVqIVPEgwgzO7cZkYSd5a_7LskNG59wSU
Message-ID: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
Subject: [PATCH 1/1] wifi: ath10k: fix missing unlocks of htt stats buffer
 synchronization handler
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Unbalanced unlocks or repeated locks in the normal path cause kernel
stall in the long run.

Tested-on: Linksys WHW03 v2 with both radios,
IPQ4019 (qca4019 hw1.0 with firmware ver 10.4-3.6-00140)
QCA9886 (qca9888 hw2.0 with firmware ver 10.4-3.9.0.2-00157)
on Openwrt 25.12.6 (kernel 6.18.60 with built-in mac80211 7.2RC backports)

Fixes: cec17c382140 ("ath10k: add per peer htt tx stats support for 10.4")
Link: https://lore.kernel.org/all/1475852332-18217-2-git-send-email-akolli@qti.qualcomm.com
Signed-off-by: Morgan Wong <pbodq2@gmail.com>
---
 drivers/net/wireless/ath/ath10k/htt_rx.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c
b/drivers/net/wireless/ath/ath10k/htt_rx.c
index ab2d373b4750..59b575dd5776 100644
--- a/drivers/net/wireless/ath/ath10k/htt_rx.c
+++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
@@ -3942,7 +3942,7 @@ static void ath10k_htt_fetch_peer_stats(struct ath10k *ar,
  spin_lock_bh(&ar->data_lock);
  peer = ath10k_peer_find_by_id(ar, peer_id);
  if (!peer || !peer->sta) {
- ath10k_warn(ar, "Invalid peer id %d peer stats buffer\n",
+ ath10k_warn(ar, "Invalid peer id %d in peer stats buffer\n",
     peer_id);
  goto out;
  }
@@ -3965,6 +3965,11 @@ static void ath10k_htt_fetch_peer_stats(struct
ath10k *ar,

  ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
  }
+
+ spin_unlock_bh(&ar->data_lock);
+ rcu_read_unlock();
+
+ return;

 out:
  spin_unlock_bh(&ar->data_lock);
@@ -4017,6 +4022,7 @@ static void ath10k_fetch_10_2_tx_stats(struct
ath10k *ar, u8 *data)

  ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
  }
+
  spin_unlock_bh(&ar->data_lock);
  rcu_read_unlock();

-- 
2.56.1
