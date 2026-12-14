Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253302;
	b=4xE08MruFymfeIp6Y7cYLKa4HEpjahWofLNjiu2tQe1ANYYpRtRnrVx2ZF3eFjIS3/kn
	 yQHG4G/H2dN4IaEPBr/swVlC8575EEZ2QCsOYFOMU47aLZmGmc5ULTNfLRowz3DgeIHuL
	 8sITkxJmaaM37R/izrbr+o9010/PffCSm5LWlkZJr8ygoO1WdByUG3xQD/q16P6N5oixy
	 j0z9Upmipjjlg6IY/YJkCgSkGAmAyJiRU3mBiVMz3+PjAK/fpW7SVj+IjVgbrOzAvwe+L
	 kMJfabNzjKBVVjImHjjocWg2Tb8h4l8+HE9ksGQfrroJGFZidSZFWjxwABxz5xzfvRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253302;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=k4nZSbsvzN3JcFC5JuFCK2uLUfBHnR+kKMeT+207+iE=;
	b=UlADGyDxwPwdxckSTIia/Nt6iFBbnuTt07WU12NI9rb9PFxi3MAoBpZMthw8AK7jHdsS
	 6yW7GP1/+e6B2nhwzOJTP5IYyganSDb5nLulzSGCmuPfnmW3z8kT+EObiCnE06QgX+pQ0
	 Q+r8t8hoYI8nGcYEWHMRAuty+ghS/YGv/+vD0ePGDS0Yd6882LxZQWme0IAG43S9PNHaj
	 8l4Osrzol8pL1JOWsxTIwyxHadZ4JHOp7Clb/nrjhW3lLqFO6DTdietuXYdrEr7fqR8Cr
	 uJgEVSpXg4s60Ow2FaPWiCDTa7+rjPjjghS1EgH3OoLPjRx0woyrBrD31kskbYmgpTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48646606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 13:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48646606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 7c8cd2f2f7be11f19a56ed5b684f684d-20261214
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:e6f0529b-c006-4af9-96f0-c1110b1c2c79,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:c0eae6400ba55b3961f2f6f1e81b9793,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|850|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
	SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7c8cd2f2f7be11f19a56ed5b684f684d-20261214
X-User: zhangyunfei1@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhangyunfei1@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1955508196; Mon, 14 Dec 2026 21:01:33 +0800
From: Zhang Yunfei <zhangyunfei1@kylinos.cn>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
Date: Mon, 14 Dec 2026 21:01:30 +0800
Message-Id: <20261214130130.608023-1-zhangyunfei1@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207085338.217146-1-dmantipov@yandex.ru>
References: <20261207085338.217146-1-dmantipov@yandex.ru>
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

Hi Dmitry,

I'm afraid this reintroduces the use-after-free that ced21a4c726b
removed. The timeout path is only reachable after
ath9k_wmi_cmd_issue() returned 0, i.e. after hif_usb_send_regout()
submitted the urb with the skb attached (cmd->skb); from there
hif_usb_regout_cb() frees that skb on every urb status -- the kill
statuses directly, and status 0 through ath9k_htc_txcompletion_cb(),
which also frees in its HTC_OP_* early-exit and endpoint_id-out-of-range
branches (the WMI control endpoint's tx callback is ath9k_wmi_ctrl_tx(),
a plain kfree_skb()). Since wmi->cmd_wait is only completed from the RX
path (ath9k_wmi_rsp_callback()), a firmware timeout means the tx urb has
long since completed and the skb is already freed -- so kfree_skb() at
out: on -ETIMEDOUT is a plain double free, not a race. This is the
pattern syzbot reported in 2020, and ced21a4c726b removed it together
with the same frees in htc_config_pipe_credits(), htc_setup_complete()
and htc_connect_service(); that removal looks deliberate.

I also could not find a path here that loses the skb: out: is only
reached when the skb was never submitted (wmi->stopped and an issue
failure), while the submitted case is freed by the urb, or by
usb_kill_anchored_urbs() on disconnect if it never completes. If the
6.12.118 report still reproduces, could you share the full kmemleak
object and backtrace? That would pin down the real owner.

If uniform exits are the goal, only the unlock should be shared, not the
free: the timeout case has to keep returning -ETIMEDOUT on its own, and
kfree_skb() should stay where the skb was never submitted. As posted,
the timeout free is the only functional change, and the ath_dbg() move
makes the wmi->stopped (-EPROTO) exit silent while adding nothing on the
failure path, which already logged the same message. If the leak is
real, a diagnostic (a rate-limited timeout warning, or tracing where the
skb is actually dropped) would be more useful than freeing an skb the
urb owns.
