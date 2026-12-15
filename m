Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322812;
	b=hB/jK3rttbomZddLjFx+HOKr4Tw0wi9ZBrbP6fmSShVawNALYpY18ljCdWKGJCNi8Udq
	 jDIR72D3P8hXS8XnpLsU3w/5V8Zurz5jh6LavhP3uzY8A9jZQHe7YPWhQeqhxAaIcm5gN
	 c1kyfGOtniA2lp+UVzS9Ovq/4LkrLNXiylrjgntBvNyu9qZS565b3JG96fRDQXQ9SEEDy
	 g11WPdoBln/dijodUQRfYKu/reKePEW3cchu/JAlh5luQ5lisShHLMdLRajcc8M8t6bU0
	 vxfwhTTMvUHyNZ6Rjq76pSg3mPpXejxQfBZiA5AfObqHGP8ltug0QgONsnj5wHrgNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=JVus5mRZ0Rejz6iactsNqZVA+uj2crADdOwS0SBbCCE=;
	b=G6VOvVq63OD71NXp5hmL1MNJZrjQSOJVfudpuREatKDSy/ULtWnliBsPmiHLnFH+y7Hr
	 snPpk03v+554W1maQT8YJvRLFVL/23SMAsIPb2pqskjVKmZke0LDviDlwG2MAtMYVRjGa
	 srOFXrUA6BmTwsjkERPTJP2vAjs2oxG7UQw442HLoAJvgqz8iq2q58FstbVGqiNFLPMm9
	 ateV0UZHFm8H86vGcpVrIf+V5yvb30haFMTHe20mG5ydBGxnPC93JxmC6v/TBnydOjTBv
	 VrjeujBy7+yCm/2zmtqSHpFrGfLA+VaFlIHqjhzGrx5wyrSCYtfq+nTUlvJjYMSfOZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XYfNcIkQ;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B513606A33A
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 08:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B513606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XYfNcIkQ
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso262632a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 00:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797322811; x=1797927611; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVus5mRZ0Rejz6iactsNqZVA+uj2crADdOwS0SBbCCE=;
        b=XYfNcIkQYZkmhD259sErSc4WpyEh+zCwd1ubgfOkwb7zBPkn3aCDiv+f71tNXUcXjw
         0IS/PybJ18y92wYRsCw7qvvwpUIEEMhD8e435EEI0R11rSfAPoyYX4iO3iuzkoc8LNUp
         Zct7Ou+yX0duY/YmydBo2/oh0/2QGeSAumXv9lSeseqXqFUmDcNFRLWjAl8E8js5ImfR
         xTy749UJV6ajCwAM06o/9f++1MZE+2SzOxYzEiGQlUmuQIcSLtAxAG4liIcx9M1de/uF
         eFvEAxkFkQjAbgwpLAhx6kTNWa1E785/EvW5QyhOiNim7yhRvKHLIAeidkU7NMlcRGEG
         tSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322811; x=1797927611;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVus5mRZ0Rejz6iactsNqZVA+uj2crADdOwS0SBbCCE=;
        b=ThoPE8TxdIRfsmzPNGNVFbNWIZfjRl+lYT3Te/2il38yZZmhZ9Y5IaFpGdCJiru8OD
         zde3KzqYinE9Ejsj3BMFWPCbCoSKJ+40zWDYoRJsHnVQ/nSD+CQebICsnejpEr2UO/dw
         vZW8VW1HfqwO+AWnT1lM3sztJ2x1cz40OdK4Vd38LMtTAbuIM9FhzagyZzueT/xWmA4e
         rsfUxbf8SSIAE1kquV76IVNmQnczLzgjirgbyXZzhfh/D4u1cmzWqXruhwwzIE54JiOo
         N8zRmHPb917hKsQangBf6D08eWEqnTOfxVSiGtEEz2vetmGYKGZFyYb83s6cbCbYZUje
         lU7Q==
X-Forwarded-Encrypted: i=1; AL+hErEkrbKV2AfTxsXOLtvlC6SrlGSKIYIDqtIQvacQvjKAcWPUKorVYpgdvPXLTJZglq+pkVlj15M9Q96gnq85nQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8d/cKo+RMeuIg0o/hySfetfQmNnWbbOh48qib6uRUpliNHa69T
	1odPJvCdDnal3i8C/n3aRbKkkaGcI6fGy98gkgNbxZYX8R0AyZkexZ3OQOaKYDKOP2U=
X-Gm-Gg: AZFdTZfbLKtL1ofu+wB50qPoWEdmI4WG45pm9K7wdxZlwp8BZ3A6hs+Kl96ZGOJ33ka
	6AzFMlgq1zloiICAuReNEA6Gxn4AT5jbuPSc8v9KK29pJZM6mZiRQw198f7IDPcEpUaxUYnQgmd
	9aCoIzlGmMK1ingYEgq5cgSK6FpqU2saNClULCICml9BLRX48UiK30XmoBbZ1TtIU+QFyCauJ4z
	tFB3KpyPjrsk4nqnCZ6oGLHyczdVHq7NO8IyT6CDFdkNbo45/zFnrhD4Z0l21nkGAF/E8ToqnxL
	bSt8t+dKWMHwvqplY9CFhra8397pLYiCG9Jpl4+AdtbSZ4S20zYJ+jj0xuF4//x57TgLltTDNBH
	ufmPwF7dE+8cKa1pZ5nD8nkRQeONmd/NIret+EEQXQQpqPJ8KDaqdbYo3K9aLIGahVFrdtWqiLF
	fe1Dr/k/4PvXtqUg1gRSrn65zDrSyOKNW1VqfeKVUqHnA2paUsZDWaMTPcIa6k84oYIZN1KwI2j
	E2El9GfCe82QHvrfuNWMtAmaOiYFLY5ajfC/ecglwD0LM62VRhBiywTF5SE38F83T54er6vk97z
	wcTLsuYsPmlulMj58ROCWo6KNhX5Mw0WX4vOwrO39wXvpCHGLuCLg1xWkiYttaWtXB61
X-Received: by 2002:a05:6a20:7f85:b0:3e0:eae8:7525 with SMTP id adf61e73a8af0-42342409affmr8486313637.64.1797322810674;
        Tue, 15 Dec 2026 00:20:10 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462b79sm891165a12.24.2026.12.15.00.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:20:10 -0800 (PST)
Date: Tue, 15 Dec 2026 19:20:06 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: johannes@sipsolutions.net
Cc: dan.callaghan@morsemicro.com, arien.judge@morsemicro.com, 
	linux-wireless@vger.kernel.org
Subject: pull-request: mm81x-next-2026-12-15
Message-ID: <3dgi5nkkay3w4mmejkwk35hntrzwxhlrsrddevxlxi6kkodcv7@sjuvt73h6rzd>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi,

2nd PR for 7.5, just a single fix to for a build error under a certain
config option. Few more patches in my queue but they will need to wait
til next year as its holidays and I dont have time to review them.

Please pull and let me know if any issues.

Thanks and happy holidays!

lachlan

The following changes since commit cf8d283d5db69d013f68d308a08494e48075f6a6:

  Merge tag 'wireless-next-2026-12-03' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next (2026-12-10 11:36:37 +0100)

are available in the Git repository at:

  https://github.com/MorseMicro/linux-wireless.git tags/mm81x-next-2026-12-15

for you to fetch changes up to 76e59dfa8591861030fdb6c6eeb2e778fce51f0d:

  wifi: mm81x: zero initialise mmrc rate tables (2026-12-15 17:22:13 +1100)

----------------------------------------------------------------
mm81x 7.5 PR #2:
- Fix for builds with CONFIG_INIT_STACK_ALL_PATTERN enabled

----------------------------------------------------------------
Lachlan Hodges (1):
      wifi: mm81x: zero initialise mmrc rate tables

 drivers/net/wireless/morsemicro/mm81x/rc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
