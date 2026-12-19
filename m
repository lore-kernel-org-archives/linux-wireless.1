Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691274;
	b=0Hp5tyUgPr9KgkE2M4DETpPWsCOIH1sdYWFq3dfi4wvShTbeyOz20ywYDmr2msfihO6g
	 xtqJCvrbKO9UxYy0r/0CNw2TcUR2x1JSeBS7H8CdS/UY6dWnPjTe+IpmE/yHI28GeAAgD
	 GYdpl3p3EmeSE3yhWgZU0YyXMAuT3H6CgCOIbCPzElnRAPI7h3wJo6zDE7OSngvhG31ep
	 hCCFmIYmpHY4apVfvm7etVyymfWk0m2n25hrTNgxaa9xxbJRe5bzhwrFardjKfRCW56Kh
	 KgN6l8Ast0rwYCH9pEzjxQu+6hbBoJVMpiE1ofUWms/Bbr5MF33krLE4IXvl2fJ7ORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lvqrNOvrrWDRt4GnuqGQZLoQo01A2y4rL1s2CCdsT9c=;
	b=YWF7Rq9rhD0ZO3I1QSo7kGj6CKzFN4diCKX6qG147YIY8Z+5idVe3vmS4hjRxx53caty
	 gdcSvjYW5+LUGarydsqCkhy4ratPBbC9Tmb5Jr8Hrfg4gPeIAYqJd3XMCiMLQ8lbU8kH1
	 GG8J7kMvk1RST85+SJdXrcG+3z+IfHZorrB3Ywol5rhf13179iD9mjC9ofPn+et/Rkr96
	 mB763TIf6NN7E+AW1pLeCyR7d97lSEluQFP0oFCl64PyPg4rp1is0Ou+HLjQGfxHx9z1Y
	 ay9zg/2VH+NbJxYXnxWfvMs39WLlcNfMeWSUjDy7CFpUFDy+wF0AxPs7w4uS7NKSYaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWPg2BBe;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F91606A32F
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 14:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F91606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWPg2BBe
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0213202fdso15397445ad.3
        for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691274; x=1798296074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lvqrNOvrrWDRt4GnuqGQZLoQo01A2y4rL1s2CCdsT9c=;
        b=SWPg2BBe2ZcrYw06KixzRmb8wRzd0ck/GhDJqaiVV8GY6FZdnDkVrMZBpUhSjAQsU9
         KTbYsqQep5zq+CnCI1Jv/R4QDlCBx2lswncV3eA4yLUObTSmqNv3FtvNJq8ljpGU/9Q4
         yccv1b7BLm1XrEJDkMK3PKJAo/PgGv27Ve5xt3mxGQG78eiiHujOysCcDR2TaZXwU74R
         cwuQ0hUPaTfOz7lIokuA1to7DvEdQgqaH6oZW7nDKyHgcpErFISbH4i8Q//QWruqHKHR
         3rUkQ+oKUCDxP8SSBbRqD8YLl3vCd6e5kmOQdpemks3I4ypD+WfcmXgTUprdD+QrEFJ5
         vk3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691274; x=1798296074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lvqrNOvrrWDRt4GnuqGQZLoQo01A2y4rL1s2CCdsT9c=;
        b=Hx+YTy7uwOzROcyZERz60gDNRm64g30Y4RUpnH8bPgWYcUNJs+sFDYmf+B/9KdIqGo
         gBvkgrAadvW1eGytl1TOSNmwXeKNKlJb08fu+DTMcKMb3bniCMnMXdiiTASrkFvenPGa
         TXkjt4PaOCuXLJg2B+s9VcxmiRwCslAXQVX3Mv703sHyJw66efuiawhjWy3wsii80sZv
         tUa+rfALs717CmgHhX17ncoQrJABAYEYNp1vjoy10TolMPeZ75b2aBcOWJ4VdYJNwWe/
         uRNcfH9v4Dyc0G9qVn9MGemixJaEoBot+oSh6lW4QsTbTUoSc/CyIhty2BvAsg58vxnj
         dzDQ==
X-Gm-Message-State: AB4q+uH96QDhQVGlIZacUPjNAhkGYik4RM0F2pMmTfxb4OktQCDzC5fn
	wmK0M8rttedtvL8NffqFy/36GLIBt5k7Pr0A3dltjYab7INEOSaAf72G
X-Gm-Gg: AZFdTZfsFCcZzKrxmkmCGgZFL5wYLJs/dUWIW6t6Fv+sLZ1quWGUGTR4GRaeo3+QvX9
	afpkDOpv/HP+9H1/3GAW9vwbDDt85qW3qc4LI+gYp5ezQdpR7mRprtkux9FIwKd+8nSNq3MEdgj
	xsyxHlOIZyzxv7IpjJxg2eaPQooLo9Q3/M8kKcF1nIukyAvlpuwPi1Mvy21NiHtU1PsDdoPmhZN
	pR6VkAbyKigLrQy3gvgc1dG8xxWdbo7w+J9xVTrtBhFXZ+MY0UDAOy/IrX3y4c6OQhHTrnalsLt
	lu7wxuSoKm28rqsDKlEhC8hCxREoz1VITXELjuXsrif88jQElbn/WxS8yX4S/HMI0ZlNP50yAzj
	U6O+mCZcx+3DQvLK88SdgVEfO3/7s3xXxa0SgEgMNlh0zx0MR3OxRH4fn8Zf2BPt+5vg4FLLDeD
	olV3qd7GCcrG8zDGxnoxFjNnHORMNaY2fYB6/Z77wSckFCxLORf9JAq7K1LG1jsIVIYdzEtFRDu
	OzQedBIf3lQkjxKm72gZkCkXs0DLmuXertEKSm4ANAYu3rHDypS6GOrH9uLdYcxH3u/n0Zv3ZwV
	1STIwu72bn5y4lzU/7m1UEpj1PAamG0E5xhvz3a2Iiwu/YkaMHmooHfQWMR1jOAEEa1qgYDn30c
	=
X-Received: by 2002:a17:902:dad0:b0:2ef:e59b:f562 with SMTP id d9443c01a7336-2f591055598mr14847125ad.58.1797691273569;
        Sat, 19 Dec 2026 06:41:13 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm12512245ad.42.2026.12.19.06.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:41:13 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH wireless] wifi: mac80211: don't warn on CSA in wide-width IBSS
Date: Sat, 19 Dec 2026 22:41:09 +0800
Message-ID: <20261219144109.3996659-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

nl80211_join_ibss() and ieee80211_sta_join_ibss() allow 80, 80+80, and
160 MHz IBSS joins on drivers that advertise
NL80211_EXT_FEATURE_VHT_IBSS, storing that width in
sdata->u.ibss.chandef.  ieee80211_ibss_process_chanswitch(), however,
only handles 20_NOHT, 20, and 40 MHz and falls into default: WARN_ON(1)
under a stale comment claiming conn_flags prevents VHT modes.

When an IBSS is joined at a VHT width on a driver with
WIPHY_FLAG_HAS_CHANNEL_SWITCH, any peer on the channel can trigger a
kernel WARNING by sending a beacon or spectrum management action frame
carrying a CSA element for the IBSS's BSSID.

Found with AI-assisted code review and reproduced against an unpatched
v7.4-rc5+ (d14d00a5fea1, KASAN) on mac80211_hwsim by joining an 80 MHz
IBSS at 5180 MHz and injecting one beacon with a CSA element:

  WARNING: net/mac80211/ibss.c:808 at ieee80211_ibss_process_chanswitch.isra.0+0x449/0x11b0, CPU#0: kworker/u9:3/62
  RIP: 0010:ieee80211_ibss_process_chanswitch.isra.0+0x449/0x11b0
  Call Trace:
   ieee80211_ibss_rx_queued_mgmt+0x1765/0x1f20
   ieee80211_iface_work+0xa75/0x1080
   cfg80211_wiphy_work+0x30c/0x6c0

Handle NL80211_CHAN_WIDTH_80, NL80211_CHAN_WIDTH_80P80, and
NL80211_CHAN_WIDTH_160 explicitly by logging with sdata_info() and
disconnecting, matching ieee80211_channel_switch() which does not
support CSA on wide-width IBSS, and drop the stale comment on default.

Compile-tested on wireless/main (7da4f133091d) with KASAN and -Werror;
the fix itself was not runtime-tested.

An AI assistant was used to help draft this patch and changelog.

Fixes: abcff6ef01f9 ("mac80211: add VHT support for IBSS")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/mac80211/ibss.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/ibss.c b/net/mac80211/ibss.c
index 69c462c71e92..fc8830d8340f 100644
--- a/net/mac80211/ibss.c
+++ b/net/mac80211/ibss.c
@@ -803,8 +803,14 @@ ieee80211_ibss_process_chanswitch(struct ieee80211_sub_if_data *sdata,
 		cfg80211_chandef_create(&params.chandef, params.chandef.chan,
 					ch_type);
 		break;
+	case NL80211_CHAN_WIDTH_80:
+	case NL80211_CHAN_WIDTH_80P80:
+	case NL80211_CHAN_WIDTH_160:
+		sdata_info(sdata,
+			   "IBSS %pM channel switch not supported for width %d, disconnecting\n",
+			   ifibss->bssid, ifibss->chandef.width);
+		goto disconnect;
 	default:
-		/* should not happen, conn_flags should prevent VHT modes. */
 		WARN_ON(1);
 		goto disconnect;
 	}

base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
-- 
2.49.0

