Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666615;
	b=Go3OdAPQcEj/6375vSLFG+tqXEz3T1NE19/KX39t6ObIVKS2377umyc5JAr+K0WhonCT
	 jkvK23QsWMDER7i3xPPSRinHKiHy5p/eh0wmchUFOeNEmAeYFBVuksznvZU9/3u665gUh
	 bWMgjF3/8zoCancFQ47u8jwAL+Hc/58vMNxeCF1sD1/YaQ5okBMeputXk3y0hNWgsY52E
	 Z8+jeDn2dWj8vNMmPe3wqrnIt0TbJqWWKPvTaYY9191vV4yMEUq7tVPL4YabxjHne3kew
	 eRU9PjOLIVS802dYbNyzJFqkpQwpWA6ZQdby3Y8sOqy454SKpSm1354Bx0vmFziD1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=cUiOqg5tQng9hNcvoLNwMlUk5WLPKUYM8OWgb6jawG0=;
	b=SWGyoIhc8BWUa6k6oVhfCF5n6NOJtEgcbc1VndvbjGr9C1H7hcsF0KdjxhKxo4gDOwh0
	 DXa0H4Eh7d4OsChT2Vq53DHYI7qXIOsiZoxnghZSTP9CWurqg5FYnUCtM1voovpTWg0r7
	 UbidyMiIZymuP3m7tlCXs4BYRhqjNEtgYyHPOYZ/JJK9DDf6U3+frbA5QhRHCdZpuK4XH
	 Atv48eMtOvY6wzQ9nxvuZfeEEtH1er3SXya736p9SaEbrE4FYhFEMElvdl50QZlzRg/ON
	 CK3czxLGrTbPbzK0269KaxfcpPVXcp0tbdRtUzMJaYQmjtv1r86vfoQEvWpfpkVh9VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ny+UP1wl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9BC606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 18:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ny+UP1wl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so23716785e9.3
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 10:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796666614; x=1797271414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cUiOqg5tQng9hNcvoLNwMlUk5WLPKUYM8OWgb6jawG0=;
        b=Ny+UP1wlQojSf875Y2dmnz8mQhRSqgptNLttAd3z8QkjCLQy2Cyx9RDwlXsDIjIxcm
         hFRcovHp/Es8Lv9kiBk4V3HY4tzYP3jMlY5VP3ezr/aMpUiikHGK7UITEYpjUKKvBLXx
         1AKYOsPJ5Fd7AyA5uSIk4xTovEtulLHhRKl1zMUqsOBEF69xrfnpfRvr1hRt1sdZSeM9
         ZgVbL7CL80KHYQ0t4TpIfjNcN/Dp3xx7pKQBKSfQdklWlMJqt3BJumsbzZdrCPBpSxdS
         aqqf5AVd6fJaAefCbJjjSQhcldFJf91JxQIT9nBlxbnP7rd99SObs8JPp8gJ/dKMsEfg
         ytJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666614; x=1797271414;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cUiOqg5tQng9hNcvoLNwMlUk5WLPKUYM8OWgb6jawG0=;
        b=wMeJrArnccXbtKSfmn94j0fBX9dL+b+mJygyI3A+5gW+9xpxT1/pf261j9d44+QDrQ
         L/2Kz6O5YQNGrRir28Qcx6i8WVvLaI9AxrBRr6dFPLxgY621xiGy/lIf+JFyIDwD9jJz
         1yEklMUt88juoDBLgsm+akgvu1DBz8uoZv+MshM9QMaFFIahyx9PK/cQG9rqTGt9D5Bf
         8wtRv5ugInoCoKRkfR5EMAlikCe/rO2S6C7cx8mQxglrMRwkFHEr8+XFmlpKPMlPMYh8
         N2CFNCGM2TJ3kdxUT+RbEgaFtmI767wrUKPrTf2QV0KtajqmZXu9sTPjoe+qJshybvC/
         E9Gw==
X-Gm-Message-State: APuU4Z+vi0VAtOeQsjhtBsqJ4WzmOkzYYkvGX0G48MoA6ZizVAv++W1i
	6Ts/+XFd++z0M+UVwXVhBqQS7HMmwZR+mFhHuckcGMyyp6UAHCbqjcA6FV9sPcNk5Pc=
X-Gm-Gg: AZFdTZcMfT+eZ6+JQDFRRk8iddmmqB45lw7IXDVJfXAC3p8qqSL/1uRKSyBiLa/EgF4
	5ywfGXW7rkogJTKkYqRiLZD1D1bQrBJuSiaFJVu0Bim6BVxkQb7YZcJxsHpmVDjAKFKdTqGfk3p
	CKSeib8mu55fzACv0TU8eH7NsIHVxx/yNnOFNrDN/8vHdCVQjYtMQ1VX1dH2pckn2QH9zqu3fwk
	IH7BbIOjay312W1+reHdrRFr+mU1rZcjNXBkzWZv/cmFSdpTn0H/C7A7tXENOxn2YCRclT39ytp
	1ET9Ay+S2ScOvoo8bLAwREY+did1DQj+d27PaSNqGHrjwvJXqcc7pR518LEeypzkt18RwDE3lDP
	+DzJ+dkyB/n9VQjk7uMWFsyK5Zcs2Z9ZDLbRwap4T2DJN9tESKGr2v3GMmVRJavjzCYizahSqml
	4XYwbHdvsM/ZCElixhiJL+e+DpUVaQrMsjZVoZtn7Z+b6SL5yHwG/ZMmV2ZAJvYgTgOEOoGdpam
	miIJZyhKjvQ1DUTJ/gdIH6CmR/7VJsu46aFRu3nvWMrQGYsYhQ/llrZQc6+Aje3eghBPzy7xfxi
	7KhJa6WK5uVAPBcdXFr2obzZncs+flmk1YQIZ61+NnXzKX5APswKlgeRzguKjU0s+L7MZ/Fm4No
	P
X-Received: by 2002:a05:600c:a55:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bbeb91331emr229077565e9.33.1796666613749;
        Mon, 07 Dec 2026 10:03:33 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06bf5256sm6221085e9.12.2026.12.07.10.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:03:33 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 19:03:22 +0100
Message-ID: <20261207180325.1273226-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2244; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=YEU5tDYB6ZPeYr0xtnPHepBflj1B9LJzU9nzyv/IU1A=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFvTuhRU2ddM2IMwFOPuPNBcQnmPidgyPEv3Nv XF3iZrhDcyJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxb07gAKCRCPgPtYfRL+ TsBFCACi+rg7CHjxnAZYsuHEHmch2+HCjsJ/WTN4goNzwNPLgC45VgOIvoR9NJmMtls0AbG3X28 gHCAlvxAmaiVpctKR5714JSoTuyusywh+8OufryGNU5943EfRnkbBYbxHYGTbFi14QS4ah09OEv DAzJo406floS7q8ZzBW9CMyP8kw8Qfze/XXypgZqvw+De/hUf2+Fj9flzlvz28Ep0EOOstnSKPM ay3+F9hOumjApxSfhjerJ6byXuLsbRIsZHMaGu7C1aTeH9dH0wB5VazuJKtbcDE2noK9ybNCO18 E8GWVEbaFm7kILm/m9QD3nHZIPl8jJz2RiXBibeF+Bnb/a96
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

From the various *_device_id struct provided by
<linux/mod_devicetable.h> the files below
drivers/net/wireless/intel/iwlwifi only a small subset is used:

	$ git grep -ohE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" drivers/net/wireless/intel/iwlwifi | sort -u
	dmi_system_id
	mei_cl_device_id
	pci_device_id

The two files using dmi_system_id include <linux/dmi.h> and the single
file using mei_cl_device_id includes <linux/mei_cl_bus.h>. So it's
enough to replace <linux/mod_devicetable.h> by <linux/device-id/pci.h>.

This change brings us one step closer to the goal of removing
<linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/net/wireless/intel/iwlwifi/iwl-config.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-config.h b/drivers/net/wireless/intel/iwlwifi/iwl-config.h
index 3ac7f000ede4..45f9e1f42110 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-config.h
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-config.h
@@ -12,7 +12,7 @@
 #include <linux/ieee80211.h>
 #include <linux/nl80211.h>
 #include <linux/module.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/pci.h>
 #include "iwl-csr.h"
 #include "iwl-drv.h"
 

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.0.rc1

