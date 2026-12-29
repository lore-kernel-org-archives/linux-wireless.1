Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578683;
	b=cde8iwv/LFWXSyxb02lQW8BBxWosmvSJsiAlW2V8amTsGgdW2NqPAx8GHWXpfWfFdWmc
	 47dXsR5gh24bmBIiA8pE+/D9UQs8IEaow6YmcQJccETAoQAmONBvCgn7WjtjfBJrCKdzc
	 VWCJSKvzoMq5Yokt+2u2B0FibE9mnqHD7Ed3xjDz9eZNWAaHwr4QJgOOJF9mA1b9fhGkW
	 csZoKO1YXZjCYNjIAFHVEh4NL39wrwf10pIM7oHrrw9msphXCfzh9YSiA/e8hQEvb4SfW
	 0u/7TkzV4yYwn8TCfFx4jwfkmD1XOGStDwt2txhBoZA714OSK+fHMDCVILRyDZ1nJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=SsW2fmrmljP1Dqy3iSwug+zXFS44YzlghYE6j7bytKM=;
	b=w44J5xGmOaqoj2DPd1I4lgo8BMLOwF/7E8fbV0tSxsaoNwBOXqJtR8gSLs4sOQoeBojJ
	 PVwBDaGQnnoEFa+yhOU3lhW9U0hC711noK7GP8Wc+nQRiwc0lUkBz18vqhyhpfJuE6sEG
	 TFJvTsB5/vfvQJRMHI5szFWCqtjMq5/baMIX1WrhguccRJoldVu2JCKVsUK7vlbZnpxF8
	 sQYv00POL9x7uvRxpj6dB+YxyQua494OwnPKqvAZqj4kHNV7HrfNx1puO/NDc2tuWB7f/
	 dWQslCQdDy8uk3RM50v+gCM8ybhajpHpHMdVcY0kuT2k+tVvytBdE2Ld5XoVSuB9+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1yaIFmC;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E90606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 21:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1yaIFmC
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16819c856so1821716f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 13:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798578682; x=1799183482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SsW2fmrmljP1Dqy3iSwug+zXFS44YzlghYE6j7bytKM=;
        b=G1yaIFmCS43RZgEWZu5y0oUEUxSZimymrs8UAsAB1GyEbBamvJ1O+tsBVCUa95OM9m
         PEfPYOAV/BjO9BuduFSdxBLojjES+kGrb0EZj9DJlDMOjTV8A2SsAG3ZfdQMhuZLsJTu
         Mj/u+RBICASNaVd6oyyqzBzQFQI1lpq8K9trqyjcL1JioB+xX6fr1/72RwKBbXpU6ENT
         rB3BELvqgwYcRgWsHhaeG3No8xx2kvscypWEb9OKPCDkjoIO5yEi8Clot0gIoo1lHfZl
         Zj8DT1r5mWlrmXfFCyubRSfI+9YDOXj6OiYK6vtHq/3Y0y80UYIwbb6Z7I1ruNsdal+C
         J7lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578682; x=1799183482;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SsW2fmrmljP1Dqy3iSwug+zXFS44YzlghYE6j7bytKM=;
        b=JxO1RG+YnuunUi/48sc4xKTS6fv09nDesS5N/ha0SkbNdE0nVEq7Iyvd9ZBDZOoLnl
         TF2mw3LxJdGPrniqDlQETuxaAoPxHYh4Rc5JuTlTykUjVJsRqGpCrnOkDWslxIW6L7tI
         00mJfw5JqjeAa0L9pTQJK3HRlR0uv41IZ9q52rtN8YWElTa+nbsa0Z87g40Mh8sFeOxy
         3wdCpWdCIZog4zryOsg09pogt4FWNnEeHNFn5ISuWzLF5CLnzahA3ow64b3HMAixDH1l
         sMKQnhumXS2Rj75yyrvKobB6RQgLQOep+BQoF/x11S48pBQ0TKNPDiHN55sALea5W3gu
         ksjA==
X-Gm-Message-State: AB4q+uG/UNUQBPJI1DB8ZKt8p85xoNW83nVgFR+b/eBJl6YJfj69/Dyv
	8DPUbM9R2Bne6w5AUB/24RlzlUJZVih610mSKoFhFZn42tCwPmIYgGqABCNfOg==
X-Gm-Gg: AZFdTZev5ZrwdC7pj598eUGTKbPUCgLtBPWHv/EJ3Qd60SGg931F0wENEuS6kt3pf+Q
	FR4sFSbnedNW/xk2hES61tU7c0Zo194+PGNv6o30gDsgPN9XW3YbSUOJplwxff0qRQZLtg8BnMD
	kR/l6R9fDsyedAj7Ce7V/DdM1DReCGMOglOFzOMtnhYmbGgbNhUFHwcTSEsZvEkjmgFHeU+D/94
	UBb5a9b6vkupI8aSz1S1qRD4ekVzHFiinWkWotmUYRcsqGuejjdLXsk5NZoRYYlBlTKvtHNTU1M
	MkVkb1emWcLfALy5Jl1afShKI6/XDQ2gfuczDB0S9dpYJM2FJn+N4pyvx0Jl6TPkPs++TFADzin
	TyeBhMhds4GIT9e9V9J8kwO44D8Ba8OnE+avCValsYS+nVb5G9c1Sez3u6L8I3n0GsGsFKOn/zs
	MEubCx+e2YCRlcxDvtdfDd/S/G5vGMUDqf1+5cCsMJzfLA+txT3vugq7I0RBeo7UKrpJSSvXq9+
	VHiEJTenKlDEFyqjvgPfuyQgAU2jMn1FmqjEuGDI6aQ6WyNuEkC8CjFfjMf44/nUCBpsqJYKkuF
	gGPoEkUTO5PLlTaUeHBGx8RG82nQ1f1Mb+0XnOCC96rrIMeZbhZa9kQ8eEg=
X-Received: by 2002:a05:6000:471b:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4f00dc0af06mr43750252f8f.18.1798578681646;
        Tue, 29 Dec 2026 13:11:21 -0800 (PST)
Received: from [192.168.1.50] ([79.119.240.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm15897796f8f.0.2026.12.29.13.11.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:11:20 -0800 (PST)
Message-ID: <d832464c-e80a-4b68-9f41-fb60242c7a93@gmail.com>
Date: Tue, 29 Dec 2026 23:11:19 +0200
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
Subject: [PATCH rtw-next] wifi: rtw88: pci: Disable ASPM for ASUS VivoBook 15
 X540UAR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A user reports errors which go away when ASPM is disabled:

[ 14.489284] rtw88_8821ce 0000:02:00.0: PCIe Bus Error: severity=Correctable
[ 14.489286] rtw88_8821ce 0000:02:00.0: device [10ec:c821] error status/mask=00000001/0000c000
[ 14.489290] rtw88_8821ce 0000:02:00.0: [ 0] RxErr | Receiver | Physical Layer

and

[   59.194117] firmware failed to ack driver for leaving Deep Power mode
...
[   59.195208] rtw88_8821ce 0000:02:00.0: failed to read ASPM, ret=-5
[   59.198396] rtw88_8821ce 0000:02:00.0: failed to send h2c command
[   59.306182] rtw88_8821ce 0000:02:00.0: firmware failed to leave lps state
[   59.309405] rtw88_8821ce 0000:02:00.0: failed to send h2c command
[   59.912060] rtw88_8821ce 0000:02:00.0: failed to send h2c command
[   59.915265] rtw88_8821ce 0000:02:00.0: failed to send h2c command
[   59.918461] rtw88_8821ce 0000:02:00.0: failed to send h2c command

Add a quirk to disable ASPM for this laptop.

Link: https://github.com/lwfinger/rtw88/issues/471
Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/pci.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index d961e25b45a7..ea8dc32264c2 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1850,6 +1850,15 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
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

