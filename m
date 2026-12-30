Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637712;
	b=FNcouuJZe/FMlVFc1AdfwFONgcVXticFm43X1+tsyF/ycaoujcx87CY2/86plghLFYHg
	 /J//msHQQInwJT5ksKdmbpsG3KAVx8eBVy2LZWlQl9T409jiewWnj/me+yvo4P4JjwUKt
	 GjAAoOl1zbLpPHEQe/RkdPomua0BlDn5nLXvFQEUhMyxenkEbHsXhhTu3jP7VBDs2ygxY
	 0txGv43yYRj7p2RVohIwfz3mKroA6T+1CMxLO+gIsAjFCURThp/ynJlcNYWdG3uGpCNJG
	 S4q7O7iIsm/4igJoaBYHvg7eue/TLDgY44BwMV7QF3ScqrNH1IHTF+i5Q/PCIXfXAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=2oK/o9HcJ2dj23Ye7KUwRalI8xj6kuiWOVYIbKSVWjg=;
	b=hOUApKBhSg0vVFPO47jmC5v/piWGSbb2I0maaT5GJ8x1Y7qEM9rrIJQ6ZX3TPZi3/pbs
	 uIh83SDQkDnxxEKvu04CZ0HEyUdCF/iKJiXkrc9NRNp/2wrNc9Ab0P9S62YVmn/776fxc
	 f9h6uNaypon9e24tTJABToNIpZZdZL4jDpzY8Ljr25F64pREjq3eHzqYajXcxwMbOJDgF
	 w6RXMgCUAt5n0HzEzRZ9kouHc4HboNOjcs1D3pcoBR7SYNw39oK8r9xDQgjU0CDKLdpIy
	 HjeMUdw8su7mh2KCpBb0NWOyJQ1u+6VWwG0td59H7G4x5Nm7aFKz477a/bThIuRfSPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i46qa5zV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4577C606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 13:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4577C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i46qa5zV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efdb556955so3825431f8f.3
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 05:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798637710; x=1799242510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2oK/o9HcJ2dj23Ye7KUwRalI8xj6kuiWOVYIbKSVWjg=;
        b=i46qa5zVojRIUWtT1ulVzGIqOL5JHZEp4GKILmi+OrL/tSdqeSEpytXR0js6Ka3iSu
         nODuwYcT5nXY88RZifeGQF9obOkwamLDFee7ntMLY1Je6Ku/OBsHTb0FWPLp+So8LigO
         qHKvkZo27mCFl3/EvEgoh6eUIvb58EOEjb8YnGKMR2nST5YIQYsxsowVA/1abeYSnlGt
         VMV/FA6ydFT2UmTP3lTUxz3nSvbqaGq9AzYdJfhFh5C6SQP9E1iOogTM/1RlNpGA+Ngk
         EIeDnuZtw++yRwYVtHe035HFBNJ7Hakws8sq4bptnBnb/HHuHEpdLiYLgH8Dg8YnnNCH
         XDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637710; x=1799242510;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2oK/o9HcJ2dj23Ye7KUwRalI8xj6kuiWOVYIbKSVWjg=;
        b=nFwLi7l8x2jqnQbboW7yXFjsAsyZV/xnVSFb6UJ/bAG3Q9WnV75kG10kg4bIWEvonw
         5ji6scEosP0ahVFrxSvPxF+TYexNAWyqnKtCkyg9JwADudz99lUmnn/+LM4MbpYbEzdF
         e18NZnKX/a4zLS9uXtny92ewxrdtlHdF7W1Y5nopj/P6aEItKtVn+fX802t4D2AiDmBn
         epxfhkodmkzUjOB5eSlsKUXqi2yyL1LRliEkoiTiPuQcLAz0YZOW4oPZX+vG11PjwT5p
         pC3f3U8SFXrnCu8BtweL5lDa+JMgJtjNPMp+PTW1itXcmgGtdTfpkDJg0/oOxsQmwmrB
         ONfw==
X-Gm-Message-State: AB4q+uEXUnAy541tv15jvqVL6hhVePIpbIHlCwJAGPdcIl/Cm1LQeGft
	GJMEitwQO6FmJKwAMzpAbu8WuzxB0nUIaobYT/dq+Qe70AEzPpYtWJENujsSjA==
X-Gm-Gg: AZFdTZdtu7+sRQpJ6EpF904KaHUmJebzi2OlMrrRaAY+RlQx7cdIKJXo/5O0r2c81Tk
	eT3Yyenp5QZoMmE2R4SoKHcnoYbr1gk6WG+c14BhednyrPOaBYU9/+7md0ZrmtpZqCn5dCjkbFe
	HFOyYP1N9VzRaiJE8PKo4EBHBrct7z3XTbk+B9t0QvF7vjqRd+vke01DP0SpKIA1Xk8rUwa4olq
	nCiDChx2gaSX6+XCC2JBfmO1pcVATGB07foWq0U8HXNXqE4co8pZ7z82j2UnTp80TASgNc3NM/d
	SC9b3v4A21NWP0vOZxwjlTuWZjktGxfN3qzFGH1cxhEFjobiP8BD3snkKgJ7PnESf4D6t6Kiuiy
	I7T8bKyDF5EY0Jo+TySPFFhqkf/3WIHeZBS16+fw84TxpgM4MYnJ6lT1hlAQTZTaPbJkElf7pYn
	bwhsCMU0LKYrDawwFw/gjqhw/vNCRs9JSOc5l2MVLDBjxIeL5pfR4EBUVjcx9e9SZgu0kzLTVr8
	WN5IecL6EAyL+bAM6ieeJqI8NjlqEZ2cx+KbPc9nBHH2/Pd/8uQRSx2PvO0r3ahWntgxYx0w/WX
	2qgs2EwZThXnUNeDPUsqwH7k9qTPwJXSNnJMSdP3q8BbnL1kHQqtEEu+ZUs=
X-Received: by 2002:a5d:6f0d:0:b0:4ef:4e21:5dc with SMTP id ffacd0b85a97d-4effb7a6d66mr40656099f8f.3.1798637710270;
        Wed, 30 Dec 2026 05:35:10 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm54681798f8f.48.2026.12.30.05.35.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 05:35:09 -0800 (PST)
Message-ID: <e158a6e7-5778-49bb-9498-8eed8d00540c@gmail.com>
Date: Wed, 30 Dec 2026 15:35:08 +0200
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
Content-Language: en-US
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: [PATCH rtw-next v2] wifi: rtw88: pci: Disable ASPM for ASUS VivoBook
 15 X540UAR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A user reports errors which go away when ASPM is disabled:

rtw88_8821ce 0000:02:00.0: PCIe Bus Error: severity=Correctable
rtw88_8821ce 0000:02:00.0: device [10ec:c821] error status/mask=00000001/0000c000
rtw88_8821ce 0000:02:00.0: [ 0] RxErr | Receiver | Physical Layer

and

firmware failed to ack driver for leaving Deep Power mode
...
rtw88_8821ce 0000:02:00.0: failed to read ASPM, ret=-5
rtw88_8821ce 0000:02:00.0: failed to send h2c command
rtw88_8821ce 0000:02:00.0: firmware failed to leave lps state
rtw88_8821ce 0000:02:00.0: failed to send h2c command
rtw88_8821ce 0000:02:00.0: failed to send h2c command
rtw88_8821ce 0000:02:00.0: failed to send h2c command
rtw88_8821ce 0000:02:00.0: failed to send h2c command

Add a quirk to disable ASPM for this laptop.

Link: https://github.com/lwfinger/rtw88/issues/471
Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - Remove the timestamps from the log messages.
---
 drivers/net/wireless/realtek/rtw88/pci.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 6e715f67c464..69f1a0d19632 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1860,6 +1860,15 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
 		},
 		.driver_data = (void *)BIT(QUIRK_DIS_CAP_PCI_ASPM),
 	},
+	{
+		.callback = rtw_pci_disable_caps,
+		.ident = "ASUS VivoBook 15_ASUS Laptop X540UAR",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "VivoBook 15_ASUS Laptop X540UAR"),
+		},
+		.driver_data = (void *)BIT(QUIRK_DIS_CAP_PCI_ASPM),
+	},
 	{}
 };
 
-- 
2.56.1

