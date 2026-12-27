Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411535;
	b=iwkVDro1fmDsfMb79npwgy7qRbm2jycuH6DTO6Tvs+IOrY98vJAKn4U+dJgcBKAL/Fof
	 jpJC83+zOMf6ypdDO95tW3Vq21dOH1ihZrEHut8AEzmDSraAdkB4iOyJ0m//S9PyorWSR
	 10knr5P3GvAUxvmw16QzELBhabec8oifYi4GroBMBhlKs6gbTEhrYDHmFrFvzPNChzxeZ
	 xPgLJ7awKwBN5nOgw8kZpUBA7hqLSESXi0SBDDU+OnaEUDofASfQkSLrs2RGPq4UoHaFW
	 T0IvFB8zuYxZyDjz3q8wpPxkcfB0zNBPLXiCI9PSeXNa1E+DZoXIPYGxid1NFaettsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sy8vPp3dQZAfbTgXU7lRPgxzyy9uglciNtQx7D4+N+0=;
	b=im/ij13Izd5jJsHLDIzQdkn7cVQZ74DiR540KsOivSBWSWWGLtQVnKZHaoeuMDkNzUlJ
	 ZCWvEsJUEo54PJEzyFce015KNSxSD5r/cFwb5S8lgPnPDwGe3GLkwQR1erI2jVIw5Qa2j
	 DeQQz0QRm8ZTR9KGOfVznSfUDMHmO9CzSJ74snvTY4x7OIS/3ytUxP4oy950q2f+zuVLD
	 tgaSBKnF5GuJF99JNJtbAmD79zzjsfvKzlaieYiEsHJrjOhX1W2ki3h7zHaOyXlNk1Lee
	 z8BKP256U8A0NgtlcIMB1tD3zkd9d6pOh9nDjfVsrcibcqH2zWNsTv0Myylq/MgQdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFIPxSXE;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0B8606A336
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 22:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFIPxSXE
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3013236f8f.0
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 14:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411533; x=1799016333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sy8vPp3dQZAfbTgXU7lRPgxzyy9uglciNtQx7D4+N+0=;
        b=jFIPxSXEmnZsCERWkD/OKu6zoqXsni1UC+mYaY5Fwkk7ipagDMWI9N9QASfvWM/TKF
         m+VGJVLAfKTdQpzsZ43XoX/oia70KkofJ1HkQ88AtOfG8izbVSo5G62g+8PRuGSc5DUj
         E50pgFNqGLeuZeAqn4T2O79T2cxeoZ/fa9dsSQaEbhXkp7/Uu6jJbaFd/qPQXvYct8Wv
         Hw2zjCyJyRAs1+Ld4Wyg6WvgB4t0FF23meIhKnTZ79zYgO4yW4lsXseaF+ZLG593lNKX
         kNs2n75gPYow0RUlz5I7hd/XgIjqScBSCDK4nqvlkQU7ixcBDUBPbRrlEC8mmXTMIXSj
         qokw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411533; x=1799016333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sy8vPp3dQZAfbTgXU7lRPgxzyy9uglciNtQx7D4+N+0=;
        b=hhZbaORGUN7hVWEpZeTey3nLROp0vIN5+BU9pAwy9xBaeqTceHqtlbK8n8Hb3XYwC4
         JVWi+ON2Be91dAF4+MU9S2lWkOS5jePT9D4RkoZlJ4UaB1IBvAfxIBC1IbYFQgFrvIig
         x2IhyLOOwPnRkksMnmBZsbFj4ZFGqoqweWSfPxUUstCtyKPBcmcHbqJY/YbF3j4XkqW9
         6pChjBXhfpAROmZRkw0osXTToRmyJaGdyOwS+UDJm6UOESKilwbdkJbRmLFbxuSZqIf1
         O3Pd4B4AMPW/8Y7sSrp1SIC8D7fkIduW7P3G61hkBrU7EO2dV+7t6Fhzfe9+cRdZ03+L
         XCEg==
X-Gm-Message-State: AB4q+uFdaDagohYtN5HfhiLMFl4+/1MpuX7y4lQJRD5SXQX2wk1XkQKn
	DxNaYz7M2YTh0VBPNX/qjBKty0j8u6I1mKlH4CflpWiANEpPKf5UsRmuXQJiwe1XHvo=
X-Gm-Gg: AZFdTZdbJ3qFZp13+6jcEPjbkM4Cj3L27T9sNaTcYzhKXnNujGV/jcPSIB0udiQJ0vG
	C9wLLl6SFJOUv4C+b0JJxzqJXA3cPOGvdGOgurJCMvM9c7njNq2Gn9hkb/yb4S95yLo9wgZeZX8
	mByBTUunP1vawgeru06hg2K6jcTFG8SByKfLZ8SR4PPypLdvd0eM73lI/uXveVx9ss/s2nyx7e9
	A65z0mIsNwtaCayQMkDSXHIeoB10gsSZhpOXgSuUlfmOsVT2s2y3zICxqfWOkm6en3BfAh81GFs
	s6GgMOe27jGdiByP/uHY9+NnMnPXQKJbS8GTkuBU3I6hl+5ErjcGL/CDgBlAkDgSnTUlhilNXfU
	S2cf1cJe59aTRS3X+fCDDz8tg1oxx/0BtSENQCzYiEF5kG3Zaf7Zd1CaHxhK615jBgeOBMSRvxR
	euH/KDikWL/OxYtPRcTDh+ntFlSutzpUiLUlkr0PgkA0ve/DqjM8PsbNWofatGEbz6R0L3urGyh
	MSDD+8xV3lcnO4+CcKOG1fuqN4tIYTuua9z9fXIAGlvn7ijnAZf9XLtRwcLyJEa9T/cFrI/bzGx
	JOE8c/ATpJ49vYG5XI4gp80E0ft75qAl3U2vXEOPUeT2CM0CaLwt5z9urxaQsdcq+lXqcdOdHWg
	xB/UgvJSMGd68sSbCDpYYfwRHEZXEOnrwOTQfcdy4ff1KOCJqJR9ONm4KDPvNB8tYHcZZ9pb8yD
	bVbAyVW6S9iIBwIoe8L+02vhC79DK8jw/6ghpjY0PMqxunw9mOlFrQuGQ6e7ZtAvM6YjG6M70a7
	ZfJMN2+Qsk=
X-Received: by 2002:a05:6000:1862:b0:4f1:5e63:1cdf with SMTP id ffacd0b85a97d-4f15e6320e3mr10458871f8f.19.1798411533429;
        Sun, 27 Dec 2026 14:45:33 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm24246861f8f.5.2026.12.27.14.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:45:33 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: miriam.rachel.korenblit@intel.com,
	johannes@sipsolutions.net
Subject: [PATCH 4/6] wifi: iwlwifi: mvm: validate DTS temperature response length
Date: Sun, 27 Dec 2026 23:45:21 +0100
Message-ID: <20261227224523.63753-5-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224523.63753-1-divittorioluis@gmail.com>
References: <20261227224523.63753-1-divittorioluis@gmail.com>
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

iwl_mvm_send_temp_cmd() reads resp->temp from cmd.resp_pkt->data when
the firmware command version returns a response, without checking that
the response payload has room for struct iwl_dts_measurement_resp. A
short response produces an out-of-bounds read.

Validate the payload length and free the response before returning
-EINVAL.

The issue was found and this fix was developed with AI coding assistant
assistance.

Fixes: 762c523f95b8 ("iwlwifi: thermal: support new temperature measurement API")
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/tt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/tt.c b/drivers/net/wireless/intel/iwlwifi/mvm/tt.c
index 53bab21..156badb 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/tt.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/tt.c
@@ -224,6 +224,13 @@ static int iwl_mvm_send_temp_cmd(struct iwl_mvm *mvm, bool response, s32 *temp)
 	}
 
 	if (response) {
+		if (iwl_rx_packet_payload_len(cmd.resp_pkt) < sizeof(*resp)) {
+			IWL_ERR(mvm,
+				"Invalid temperature measurement response length %u\n",
+				iwl_rx_packet_payload_len(cmd.resp_pkt));
+			iwl_free_resp(&cmd);
+			return -EINVAL;
+		}
 		resp = (void *)cmd.resp_pkt->data;
 		*temp = le32_to_cpu(resp->temp);
 		IWL_DEBUG_TEMP(mvm,
-- 
2.56.1

