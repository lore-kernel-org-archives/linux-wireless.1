Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762582;
	b=OklA/SGE1cB+6ZDk8X+L5bfa/p9Y7gPmcQAvX5poSR1So/qCuW0Ksls4GbA52ntC2uc+
	 6LwQrXTa63jCbq7o3FmmlAagp+CmZlQuBjgBqzRd6+jWuRp48ftmVzJODcV0vzcijUqgD
	 yncfgsxkPh2kK8kSxxSsUUQKaD7Xd9NIno49l6qnqbXdwGmQ9nljq4F10tOjEygcSKycj
	 CK9NV+dqBHRrJe2dqWNbyzfb2K8gw+YJlwxDmd6T/LiSrRJvQWwmBN6BLKRDrtzSS2MZU
	 cygE77901BuiMpczW0FFysnYP+roCyG5CIxbixI5ZpxgjkE1pjR4q7lgDedEwC+hx7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762582;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=kmGkiGyJsBMMUjldc1DTVWO0moOmVuQUTHiqNgimAPM=;
	b=e4sSxx14NG1mvBvkVQSb401BrXik52K5xPgIUOgN9F/bXtv3kPWOCv+eTLfkbeprYXQA
	 RHTMV+H3AW7H73MfqBdmw9oVRMIW9obXIdevT8um5dOFGNLoZFB/gUEzpg3wJXnT5dVsr
	 pdw8XLTLny19uwYK+tLtbBbyVZHjy+wZq9gQDPhln5hembR6k26z9GQJb/qC88WyxuilT
	 8hnKgxG65ld/JbvmLfUo8MDqPuT/4V9CdNLSSUzO1jz9DeA+UnYv0EBqLi6q6shdMKmcc
	 av3OE9HnY9fix+GyNQRpf436YYrad4v+I/x7NfIW177iIq3P/Lz9A2gx5rubGuKrrZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2Lyxnfwn;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=C7fQQALo;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0370606A683
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 10:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0370606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2Lyxnfwn;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=C7fQQALo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762581;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=WnPjpEGYtrTyh6oDCgYG0iBaU3RbjIufT+rcU2Yumac=;
	b=2LyxnfwnMwjPzQu4Pt8ixqk3yYZXBwk587qCXV8C0JpR7hlh2e05ritpzE720uve
	lwRp089wqHAx12gTO3k4Y8s337DTlJ4cekvfBPAQUdx9n4CurcIXCawz0Rl2/vSEvl/
	l8Wa6zFdHRdYvpm3Qxe2+5fjkUHPApQU9ucRlyk2tJqMBip0/AQwZjyh2cRXlR/hTL8
	gwz2V3QAmC8mXkKdkvnZb/opPFS1+b0H9xEZFfHAfR9wzAcGjGVI3py9T5jzuh8SRvF
	3dSVrXLQOoGsZGXXau+ABaLKUOjaWxXeZ+7nV1N5SpjCdEfqqTm43OAm+fiEm8nG4BO
	NfxmK2MSeQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762581;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=WnPjpEGYtrTyh6oDCgYG0iBaU3RbjIufT+rcU2Yumac=;
	b=C7fQQALojBX/bwC4+Pa38OBYIdKSNlo7uAzSg90964SXqkF5JHNcw7mY8Im6yvPT
	wGpv+ZL5WuZmtav3h1Qost857mtadNUTAixaSmZsk1zlxCR9e3UdCpxrRIUIVlCILC/
	/BWbdbVBrO84PUQo6/RVlHTClHPdhtId6W7SkRBc=
Message-ID: <010001a293000486-a309c470-10f4-4ad0-9dc4-69547998eff9-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
References:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v5 01/11] wifi: rtw88: match RTW_PWR_CUT_ALL_MSK
 in rtw_sub_pwr_seq_parser
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 10:29:41 +0000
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
X-SES-Outgoing: 2026.12.20-24.110.104.197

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

