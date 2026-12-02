Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202318;
	b=eIQc/R5YUcn6oZ3YZrsZ19JZ8TH08Hl54Q5Z6fvwpZMQbWv2o7WEyIcbK/xFyra+2ef1
	 GHxkWzNjqjuG+fGQfeVA8OzwFSkM6ZDlCaKTJw+GB8eS2XUGH21X8nZXs/ISi4e+6ZyJp
	 fK6+7pE2CdL9bqhTINP+JrySL0QxUSrpTuBsFqk5/pxyh1veigC3mPS2/woyhmq+8Bhkk
	 02kr4OG4Q5Thbfj/kWMIZVLEifhnBgWAxyEaSlMZjfqRpYixSYY+rGWsMNFXzFcyC/Mwp
	 CPHOPqLTdKgQPwnSzto/S3QThjqUtAL6gch8JpdwnkERGMDfu5NJl+ZJR6ZWiFetimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MWOYTFM5IjREzAO/n+1UfF2e2NqvoBZmQRV8IcE0gps=;
	b=G+C30fW/wysY/Q1/XpPxlYozYSV3akuw8jCXAj1AOtSsPCp1BL79ZKW2awwayKyeVtsL
	 l3XKPhKYxVwNjK418zT992Fueew9iX/pppUpspRyqep8mAHPvLfd0dDH7QyS5d0PNlvb5
	 /A1bNAUDXdg1aXZFKDE3j1yK+HGTqYbbvbPLary6J7iStOgVEdbao9/YUYNy1c/PBepap
	 LLK/oCa1vfMGlgBozf9W8LxQ3Nh3ANgruewWdAShwNgnx0PN0ebiKIkmdmJSQdecaTNER
	 Tgqu+CkS5XYvPDcRx0eoobwuu3tNFD6qugin6nuctB2AcwuSY3WZW1cywr7dNtv2cHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vX0MSK6B;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DF9606A323
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DF9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vX0MSK6B
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so774195eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202317; x=1796807117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MWOYTFM5IjREzAO/n+1UfF2e2NqvoBZmQRV8IcE0gps=;
        b=vX0MSK6BDyaoOUNuGfiM+0/uEs2v/tJe5a3V8V9+uyp5FMeox/crkE5LuNIGQ9QOX9
         z+T3XTFIIvRMT/MBJvj6LqVwr9x7CiS+krZtk4c6/fqzXaLP8zvxu7GHT55yrD3lIjDg
         AJKUVko65ICWRRRHD9l+Qp/vu48TSQ21F8eUjUz5T/rdGFlta9gbNDxXSEjTdWhBkY47
         jOErNh8qiizjg1f90e/JxCXfpsunoj3nG9C+O0Fzcg1ZwVpIb4C3xvBgVu05Fh5zQABl
         HMhts8eHZfX7WlxRa4OvA2okjgdSDjchAVtw/hnpRlZMq6/l4JCtr0GbcV2lpnlEPjjG
         OpOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202317; x=1796807117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MWOYTFM5IjREzAO/n+1UfF2e2NqvoBZmQRV8IcE0gps=;
        b=GQ3984NcShliIQ03wWgM9Nmq0izTFBf8V6nIpWEYR5hCkPYflPdY03zh8ALabaEjhH
         d0Mu173IyqCNsoJg+nfocxNDdAvLA5zT0JT1zWdGKNQNDeoBAgvcEDay8xYLe3FigypE
         /WxEFxPm12CIQhBQ3ytaNYjXbbnlmvD5sYfsXNFeh24FnSg2lsc5NROHPBYxHII/i8XD
         3d+lgMVYY9dHmNpPLGmeXN7OjlZFXM8Alt0o5zXWDzaQ85WAg75XveDodnPE/qvhd9vF
         t3Ua5Dxel0C0YvkhwCRJieyGnCdM+sR2F91W5okB0COwxeB8p3osR5hmPuKhvny4Bz4J
         gGew==
X-Gm-Message-State: APuU4Z9WdkldpuBMTKAIGH1js4LkLu0AlAYpIXhfhXqepxZPEARm/nLo
	FByIy+swsU1mAyfYroPUBvqIjNZI9HpVf0HWEDh6QH27ZmuExm9K5Sk9HOx59Q==
X-Gm-Gg: AZFdTZdK+PoxZSPaOC258HOm/lFD0x/k/iJgpHGwoedTrRmIEhwB2s8lB0NZRqvWCCQ
	XQ4Jsixh+RSt4CPHgmk1aRuZH8wMJQRbAWIqwstyh00UeP2jleMN40rBCv5GXaBidoWOUaKtX5I
	R2bONDuSsP5z+kyvhrv0M+YjgWxAQ6vvfsWTKM6QyX/h1jpKKT62Dz4rTYY+c0LN09QvLkVfvPF
	RkplUpNhm8W/1uSfEMhsTcCFTZ6SZF88iC9l4v4FpykIEIK8VSKxSwBz90FeFJozLNc8YZSqc+5
	F8reonm3Rx1Towv/Tg7TRPGJpEGSIaa2r4Ky+quCuJWuH2nk7FwkrvGrerIrfIldP8uSgLrZPC7
	jKp/GeFM2T0slnA4zhBKljt6jlT8YC+4hOFRAI6cDW4ltSJw4nZayhO15jMDatmS7n66WKVWOgz
	CDYl/ycXCHLdsNlpkGxHl9FzIBEKyQhkfBdRawuKohgAFBBuwVm3IKIeL3qA0EqfujA3vz1Z6sy
	qvJhEVJc2FkUvbiFwlItjpU9lpc5KOTOhaTw2c8ug0cyAbPfU/9w+DlUwi5rCKiASgQatPvE876
	2EFerwYFD7YrkkMcdoOcheZp8ASuvJek2yVN/RsHQPLu+JAfDjPoKynrLa/Gp6ABnuV85hNylyY
	=
X-Received: by 2002:a05:7300:c38f:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-386e4ce7546mr18725666eec.36.1796202317205;
        Wed, 02 Dec 2026 01:05:17 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm116526757eec.23.2026.12.02.01.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:05:16 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2 4/4] wifi: rtw89: phy: check cur_idx of TAS power report
Date: Wed,  2 Dec 2026 17:05:07 +0800
Message-Id: <20261202090507.1613331-5-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
References: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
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

rtw89_phy_c2h_rfk_tas_pwr() averages txpwr_history[i] for i below
cur_idx. cur_idx comes from the firmware report, and nothing checks it
against the 20 entries of txpwr_history[]. A larger value makes the
loop read past the report.

Ignore the report when cur_idx exceeds the size of txpwr_history[].

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
I used an LLM to help write the harness and this patch.

v2: Add Acked-by.

 drivers/net/wireless/realtek/rtw89/phy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wireless/realtek/rtw89/phy.c
index 139f5a9abc32..4cacc5584296 100644
--- a/drivers/net/wireless/realtek/rtw89/phy.c
+++ b/drivers/net/wireless/realtek/rtw89/phy.c
@@ -3541,6 +3541,9 @@ void rtw89_phy_c2h_rfk_tas_pwr(struct rtw89_dev *rtwdev,
 		return;
 
 	cur_idx = le32_to_cpu(content->cur_idx);
+	if (cur_idx > ARRAY_SIZE(content->txpwr_history))
+		return;
+
 	for (i = 0; i < cur_idx; i++) {
 		txpwr = le16_to_cpu(content->txpwr_history[i]);
 		linear += rtw89_db_quarter_to_linear(txpwr);
-- 
2.34.1

