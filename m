Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860158;
	b=lkhO+bbi5FjFEat8lcvhO07o/PPpbrZ7M/x1oc4IFyFRPmPu46PPyy5Wd8+w0WsbeC1m
	 Yp8R+9/y2on29tyqku7P7wjkEDGTh00Y4XlkTsv7ID7DXbS+ZxltcYnUz9IjFCKQ0risq
	 pCJmvJhmzByMmuhrk4p6vZ9b3GWR7RJR+2RyH9Zh5p+D+0SElRyuN9dnvCOg8x4NFJOt8
	 8HlzrZBVRxnWEq5KhpSYbWgQWhFkIGRyf9a3675N06I4YA5UiwUZpwPxUidSQYPRTdBto
	 6uwYdsPONKRXq8v3muUNpaaT+oBEYeiaqvuHTtMt9s7qUjGYPYwSTMTKKq4EjoUoMaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860158;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=kmGkiGyJsBMMUjldc1DTVWO0moOmVuQUTHiqNgimAPM=;
	b=4R6oCEGx2t/i9mDo3BAnkOsqcI+Gy7OtbvfxBrpjA6NLxFX2jxlnRprLGxrb7iohhF3L
	 7TOIKCs5wdAr/FYwngACHX/vIWks14k7frK61XDNyK85rJJnbQOqVHY8PI2deryMQHUrh
	 cyCDn0qzRuPleHHA8AqA982uWexzuoPk0Nh0irzZyIR+IJJJgr3YV0nannjv81B8SfyWv
	 cHUuvoHUEbmErUWsczSdF4JxqNQpGayIh5qiwLvKWZ3J9zLfpXDfZ7nufTNTT2f8Jb4ak
	 ppFjVG1FS/JaYAo74tnMziwgxBj4Ypx8IG+iJY57dRo+x8yr6fYZk/8W5GUNKAAktgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a77KMKNI;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Xuqo9OX3;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79219606A33B
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 13:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79219606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a77KMKNI;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Xuqo9OX3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860157;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=WnPjpEGYtrTyh6oDCgYG0iBaU3RbjIufT+rcU2Yumac=;
	b=a77KMKNIynmDQZyZU3hy0O9Asn9kaz8dSa9WZF/r2TXLvdw844WBaqL34EchbKg8
	WxfcSOpSTgGf5wer+RLijiI/giNHKt5/CmpsmLLBBT9Dhwd/1cVS9A7SSe9PbeOBm7p
	3u/ps2phm/WlW0uAL3qtZLJ5ZIOcv+cfBkeQIwxok4RG9qsRk8l0SVAilR1QNCrXqx0
	5pc1871nF99p1JDtJZhF1FdrGGaNxQ8F5ApECZrmzLyBrVzGuqAxUzHsCD9a220xCtn
	FX4vRvmRzMhEK5zuaf87wSLESf6qnCqO10sVRpUM2f4vd08ubFEo9ENlP8H9hnN+Ybg
	1E0JVck8ww==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860157;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=WnPjpEGYtrTyh6oDCgYG0iBaU3RbjIufT+rcU2Yumac=;
	b=Xuqo9OX32wtrxIXXZ017EUkUrQ18pf7sAtCH52jXm87DJyizd+Xr/UFAOaN+sk/1
	cmgFVQ3EA3AFHJ6vptra/x6GUtPpE1158DuQRXHcszP8bQXRXEPKjSno0Ws6lCHRKSl
	nx5mIlX3EwT0JQQ5tX0D0s/9TmvjunmVkyuST7f0=
Message-ID: <010001a298d0e69c-856f2769-5d80-4631-8bcf-93a37f32bf1e-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
References:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v6 01/13] wifi: rtw88: match RTW_PWR_CUT_ALL_MSK
 in rtw_sub_pwr_seq_parser
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 13:35:57 +0000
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

Chips with cut_version >=3D 7 shift cut_version_to_mask() past u8 and yield
cut_mask =3D=3D 0, causing !(cur_cmd->cut_mask & cut_mask) to skip all
power-sequence entries including RTW_PWR_CUT_ALL_MSK (0xff).

Match RTW_PWR_CUT_ALL_MSK explicitly so power sequences run cleanly on
chips with higher cut versions.

Signed-off-by: Alex Novak =
<neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/mac.c | 3 =
++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac.c =
b/drivers/net/wireless/realtek/rtw88/mac.c
index eaa928bab240..13814a53fc3b=
 100644
--- a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/realtek/rtw88/mac.c
@@ -192,7 +192,8 @@ static =
int rtw_sub_pwr_seq_parser(struct rtw_dev *rtwdev, u8 intf_mask,
=20
 	for (cur_cmd =3D cmd; cur_cmd->cmd !=3D RTW_PWR_CMD_END; cur_cmd++) {
 		if (!(cur_cmd->intf_mask & intf_mask) ||
-		    !(cur_cmd->cut_mask & =
cut_mask))
+		    (cur_cmd->cut_mask !=3D RTW_PWR_CUT_ALL_MSK &&
+		     !(cur_cmd->cut_mask & cut_mask)))
 			continue;
=20
 		switch (cur_cmd->cmd) {
--=20
2.56.1

