Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451401;
	b=IUwlhC197ZyzCJLs+hX9CY2Qx8aq9WR1u6TQq+Et6O5yiKJ/NcHLP9CTPniRYH55TUNc
	 f0ObxJHbJ3YTkI7d6WsBwgov9PImDKqQjyy72uxvDcSz4xWa2oHGZEosKl0pMUe86hv0t
	 TrLL93M03vVXlp1y58VZm8Ce4ZmhK2cniZyuc4FGBF2IJAxxEt/JxOhHh0VtK5/hYHne1
	 ux+JuEQvBWSEmdwhsv8M5nAgL2625d5lJr21Zl4iTisiGy0tUrxiNXbIVm2IRxO4ZPxp3
	 JX0at6qZE1LamfkxobFxHRRh/dEgEOLwGsXfYiPcximmBcFafd77Z/P1aiZWkn0fndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451401;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JbHc5xAe/UVexwrRa44JqWBsNaCxu1gNprAErrO0Tfw=;
	b=DFCf0LJrxBZsb3fhGbdpwv1x/H5K+9+0j3zbrzMIHfTyrI1ljiwjRws+UjcTusgBx2Cp
	 nWc2+Be+MbyrrNjZMq94B0Fw4FRxwaE4DF2T+WqFsYqfHp4tYY5x+BMj/EYUcV9+BLTMg
	 SMTF1unZf3AsIqMlPilhdT8I/Bp4IWjoAnVlLa2EfqDuW3P2GJz9b2CZcYHFZOgrw6tVy
	 Cx5ousfdoM1uUFoNSqfQMiYb9iVsW7bRk9psWBl3Zq/eoTI4HpjrqqC4/mWH04dFwB1vW
	 +qeG73xgYC6TStN8lZnPo4Od4OhbZRq8DtS+OdMcqpLfQuRoh0kk9yH1FbUxsa5gYfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LfVjWvgu;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7C8606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 09:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LfVjWvgu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798451396; bh=JbHc5xAe/UVexwrRa44JqWBsNaCxu1gNprAErrO0Tfw=;
	h=From:To:Cc:Subject:Date;
	b=LfVjWvguyOoqVvRvC2gizfSGh67B8ODDZDtdXVfaDpQP3PkG8I3masOFSqXf0Bd9B
	 Ob4vPNj4lBps/0gXPm4f1vloJTJYyhT/ngSEBYfOFNHvZkrnALBwH4D5S2Y4b5PuQw
	 Wl45vDDOaWTZ+6S+9PvZMTUDfg8gt0BWjhDRvQHc=
Received: from martis ([110.178.11.233])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C6D2666E; Mon, 28 Dec 2026 17:49:45 +0800
X-QQ-mid: xmsmtpt1798451385tas0732lr
Message-ID: <tencent_7707F3F2AFC576B2B42DFE283974D1DD2305@qq.com>
X-QQ-XMAILINFO: Nx5J06Esz7r7mVYI1yzXZww80iElwEM41a6lrrH7it+LzGl1CSZpoZrvkytf1f
	 A/xoasvz/x5O+G6tnkVBOAHcXDMKrejhFC4YX3iLKb4gfQU9N5UKkjx4WLmvFN4TXgsvWFui0v28
	 fB66009/UaRV0jxr/J/m9Sqm5SqrnAtdOFPVN0WpXpPxXgOvJStTvHFvqdp/jwR0F0lGPH/gEGMl
	 RQk+nPk8igXBCJG84RMsR4OLwKIeHepKe0r1zaWxSC0R28M4EPjTdGqlkX7Cdu146HhoqkyrjWJD
	 fKqAoIWog9OBw/4p8cJ0UjuOZ0CBsrFbjccapKmINeimKOPIaBZdtzLoqroOndp+blvUrwZmTT9n
	 ZiRpNo2+weeWrGzOgtI4YGs1tCOire8OOtK0tkLuScN68rTp4xDZThowVGrVrLSDDyoVWCivZ2VC
	 51+UuJrgswL9WBIpOugwxtVirTuEK9y46eHB15x8lGplNBsfRlBPDVLWSXMeNB5X6KDaJSz9qvA7
	 Y/5Vl7SLM49BmvgPPis7ImtaWN9zm522LmyLxeHs035NN48A5lu6NzOitchRvL8RpgNdz4pQy8Pi
	 ++/f7WTf6drsMbxUdhz1heuiFcEJIXk0dhUB+hrqxzbEbt6Np0s2psP5WGs+thmlFnfH/yF1aSUn
	 o8QAbvqXb4O6uBcRXjOvSdhfO1i8L4VEKEWKZVm6gMPHYfvvf4RMPWrinu6GWp1DMY+637fkEoXk
	 DYWvbN+KLF8yL+pBxwEW+aH5vy/I0Q5k4+sLKe3dbRTentrSN842CEC4e5u2gjv6vzPavkTmJDNn
	 UiITMRSMe9cz9GNgW9cdYEF19RHj5z6iVlCgLSvx7725AGMPOqp1bFF9iSas3b632NdK38L6byFl
	 sIRlzjXRRhPwl38RpIbmAAH8k01ItNM41/26fisxtK3k6r0kgtvHl/2MKHhmXRXg0Vq4E9NWtWNB
	 Knyz4UzKWJSgPYovx22BatzQVsbZGAhE0iahEo/DapLqIDCc8VJinHWq9zew00trNvrD/w/H2HJ4
	 dIawjvNwEH33uZJNZj6cB1FFMjnOowgtmXCC1ogaU57M4EwN32P0BPRIKEUdI=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Haoxiang Lin <1328216639@qq.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2] wifi: rtw89: don't return an error after reporting scan completion
Date: Mon, 28 Dec 2026 04:49:41 -0500
X-OQ-MSGID: <20261228094941.152791-1-1328216639@qq.com>
X-Mailer: git-send-email 2.56.1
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

When rtw89_hw_scan_offload() fails to start a scan, rtw89_ops_hw_scan()
calls rtw89_hw_scan_abort(), which reports ieee80211_scan_completed(),
and then also returns the error. mac80211 drops local->scan_req on any
non-zero return value, so the queued completion later finds no scan
request and triggers:

  rtw89_8852ce 0000:04:00.0: rtw89_hw_scan_offload failed ret 1
  rtw89_8852ce 0000:04:00.0: HW scan failed with status: 1
  WARNING: net/mac80211/scan.c:468 at __ieee80211_scan_completed+0x2f8/0x360 [mac80211]
  Workqueue: events_unbound cfg80211_wiphy_work [cfg80211]
  Call Trace:
   ieee80211_scan_work+0x152/0x680 [mac80211]
   cfg80211_wiphy_work+0xce/0x1c0 [cfg80211]

This happens when a scan is requested while SER is in progress. In that
case rtw89_h2c_tx_and_wait() returns 1, which mac80211 also interprets
as a request to fall back to software scan.

The scan has already been reported as aborted at this point, so return 0.

Tested on RTL8852CE by requesting scans in a loop while the firmware kept
restarting. In both runs 15 scans failed to start: the unpatched driver
triggered the warning 11 times, the patched one never did.

The issue was located and the fix prepared with the help of an AI tool.
I reviewed the change and ran the tests above.

Fixes: 895907779752 ("rtw89: 8852a: add ieee80211_ops::hw_scan")
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---

Notes:
    v2:
     - use my real name in From and Signed-off-by
     - start the block comment with an empty line
     - keep rtw89_hw_scan_abort() in its original place
     - collect Acked-by from Ping-Ke
    v1: https://lore.kernel.org/linux-wireless/tencent_FC6D014AD7E21F922716693D743059FE2809@qq.com/

 drivers/net/wireless/realtek/rtw89/mac80211.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index aea0627..e4cad96 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -1354,11 +1354,15 @@ static int rtw89_ops_hw_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 
 	ret = rtw89_hw_scan_offload(rtwdev, rtwvif_link, true);
 	if (ret) {
+		/*
+		 * This reports ieee80211_scan_completed(), so don't return
+		 * an error for the same scan request.
+		 */
 		rtw89_hw_scan_abort(rtwdev, rtwvif_link);
 		rtw89_err(rtwdev, "HW scan failed with status: %d\n", ret);
 	}
 
-	return ret;
+	return 0;
 }
 
 static void rtw89_ops_cancel_hw_scan(struct ieee80211_hw *hw,
-- 
2.56.1

