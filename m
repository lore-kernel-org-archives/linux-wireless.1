Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955712;
	b=tWh8J7Gd5cyDstUgUmeIHNv2Cjb9Hm/D64V1Zr37qi1GYJic6EIPqSkLB6wwMUf1FL/c
	 49bBeQBno19JcqKrQA43lubqSURCpS9ZtBS6Cs1jCV/RWltl1e/+jCzVvPcpIurfMR3ol
	 BxkDKmtvBYP+/cSdQzSvQp/0YxNxqxH3MDEzXSzmxfdIIrv4OP3jbfyj7KdnH4K7gbO6U
	 9QU8ClN6MGLLGcCQy8XeBcKDc1fb/930FIfoPpUFnp00yXSygwTvnUYP7rBg7Icy8ojZ8
	 I3wkBZRo/KYV6GQBH7YYGkIn4jrH+MyneD8+yt8CpgLhwnfikPd+WCjV22MVX+LZcsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
	b=v0aTkoqGOz+vGLhcDQ7/1mCHkyWVrwmqFM2g2tdcPLF7SDZEpeqU8YtS6DR8ReAzD4Hz
	 8f1VCh0Xhg60xKDGjkTU6KfrDAd4o8Nmkfoz8eugrxrmMLqavfT+/6bL5Q1p+UBd0yhnB
	 RT8+ZZ+oh8f4BY+e1rCHbgzYICqjujDKE2xsvmQQLxdmdLLg+jCI5IIfCLNYCBIXYQV0y
	 7TAFjWqfL0Sxw3T08KyZUeF4/iicKmhpCyfUmDr8z/Kz48ziCEMZbbpDz6C+zPdYSdkdE
	 dpD2Rd5ZQQizEEVzrLnvzvVRgGr9uI9syD69z4CN/Kmx1S0EbU4vMKXzrBsBqz5HdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJBIDklG;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7F760A383D
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7F760A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJBIDklG
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1001188a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955710; x=1798560510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
        b=gJBIDklGw6y9LcGyEewQxgh5U0WaF50QAPbIid+Qy43WXSNpnGcBvIDxshaxp/aJQO
         NdvMDIpiCbQM1qvjmrq1moZnQfyr0q1mMB/c7PYvjG9gOi/Cpkf4Z0rmhzBHWmGfvPko
         DOsOOXTV5Hj9+RwoGjVlx5Kpzh9m7VAcI+dQjjwU3q08BTlxYpVl7VfJyls9WiWzXtSY
         i+7uxcdX3bN/YD0MQYet3QxNf49jv3Z+ExNQFdkmN/zSSiWgXSO3W/Qodylr1Exicys5
         IsfupfWcd17PIXsufAM2pYrZ0CaIOUtpYeVq+vMCxwr/lHqdU6ezmHW0GX+Yw8kAZErX
         cdNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955710; x=1798560510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5yXOZ5aq5+Mu/9jUyUUOx6NsSRORNIE5+ScpTLFsVLM=;
        b=yxdIbUoo2NigLM8cFdUyWXSv16JU66+8cdQO/uKGYH3pKEuZlaz+9g4ZWGdIzf+yqQ
         P7yNkFa13M1z45AFD0+t+0w9MDfWsXxmQk3OUI1Txwe2PvqRS3TyX4pXC5++tkx0I7Vl
         DIW1rzU4/vhhfMc2fSGLi7aJNQvzu8ZmNat6HcjcvW9hvQ67m46S4DV80MU6Dj57/QMq
         h/nfDcYOHLYmDXzIIsZXHgDZiL7vt8GSJxgvC4BgHbvd/7cKIJ5BEDZkzX5Omn2Djeq3
         d1+x0dmjSfpHo8OaU1ryRVZn3Tp+s2/NZJziKIUJDIRBrHEQno7f16K+pEW7etrPjkIo
         BKMw==
X-Gm-Message-State: AB4q+uGwapD6R00Hsj3dW7jGtmLi97YFCIEHo/tq8u8C4XAQJj434RTO
	m0f9mu4zJnuiYHxHwJCPWnkC0eYdaf7opcGbnVZQCJ9QPUFgP1rOd9Dcqsg9sDtpLSk=
X-Gm-Gg: AZFdTZdonTU630RlwAzFJIsPvh6efW5C8L/j+e0inzYS97pp9SDrTibfs3SFjYKkhzp
	+Xx2yzeN5WyrSmq6X3tlmKKAlXcmjvvQ69KS4X9OUEYLXHRspsmOAbO+KcMUlPWVqvDzL5BwzUP
	nxNtgwR/3nwwT0IR5ykP/6WycXRuXA8NF4xeiVaSsJTe+Zb6PwB7cz76o0paCpmzHTOIW2qXkZ0
	e/lEvJykMCa/g9rKlCNNYsFBnMoqcV4t6uoP8TeMtcvyBxG6a/kO6U8Ipb7hXJfR6lAKpkHX8zN
	7TMbUHyun/4eQWUi4/HbBK+KzJFyaGgWoNRI1d0e8VVKuSdgq6SxHP6w8ZdKam13QGeha0r83/J
	kxDw36TP250W74nhAJlRtd474AqZoEFcKT/yBk+oYlN4WaR7epNttVfQ0Aj5N4GTNCmg43Kf1WL
	5QV7PYB2Yt/GQDLr3BgbXZmi5zv4OSzE3ATCWNa5/huqWFjg7JaNElQriKPNKTyRCIWH4VYJ/f2
	bRsPkOV3js6aFNYEz1kXIjIKDj5TU2qkj4fowKL/y4kRsD4pEGW31VBkkOI8l4STC0rvp3rJ+Vt
	AyeyTVmisa5DRYfqukS9QmBq4bSt51HfvO7JE2wuo64wyb8PaljVnreWseKP/Tk4dFsgc6FqJzy
	d
X-Received: by 2002:a05:6402:5114:b0:6d2:95aa:b8d with SMTP id 4fb4d7f45d1cf-6d2ff9c7777mr1522809a12.27.1797955710179;
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:29 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 12/13] wifi: brcmfmac: add the version 2 scan parameters of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:15 +0100
Message-ID: <20261222160816.946121-13-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

The BCM43684 firmware reports version 2 of the scan parameters, like
Cypress firmware does, but the layout is not the same. It has the fields of
version 1 first, followed by the version, the length and three new fields.
With the Cypress layout, every scan fails:

  brcmf_run_escan: error (-52)

Add the layout, which is wl_scan_params_v2 in wlioctl.h of Broadcom's DHD
driver (ISC license).

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/bus.h         |  5 ++
 .../broadcom/brcm80211/brcmfmac/fwil_types.h  | 24 ++++++
 .../broadcom/brcm80211/brcmfmac/scan_param.c  | 76 +++++++++++++++++++
 3 files changed, 105 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
index ad37f766a135..4159db562bee 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
@@ -197,6 +197,11 @@ struct brcmf_bus {
 void brcmf_bus_cancel_reset_work(struct brcmf_bus *bus_if);
 void brcmf_bus_allow_reset_work(struct brcmf_bus *bus_if);
 
+static inline bool brcmf_bus_is_ipc(struct brcmf_bus *bus)
+{
+	return bus->proto_type == BRCMF_PROTO_MSGBUF && bus->msgbuf->ipc;
+}
+
 /*
  * callback wrappers
  */
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
index 37d9414546d5..3c98bd30b010 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/fwil_types.h
@@ -461,6 +461,30 @@ struct brcmf_scan_params_v2_le {
 	};
 };
 
+/* Version 2 of the BCM43684 firmware, wl_scan_params_v2 in wlioctl.h of
+ * Broadcom's DHD driver: the fields of version 1, followed by the new ones.
+ */
+struct brcmf_scan_params_ipc_v2_le {
+	struct brcmf_ssid_le ssid_le;
+	u8 bssid[ETH_ALEN];
+	s8 bss_type;
+	u8 scan_type;
+	__le32 nprobes;
+	__le32 active_time;
+	__le32 passive_time;
+	__le32 home_time;
+	__le32 channel_num;
+	__le16 version;
+	__le16 length;		/* of the structure with one channel */
+	__le32 scan_type_2;
+	__le32 ssid_type;
+	__le32 n_short_ssid;
+	union {
+		__le16 padding;
+		DECLARE_FLEX_ARRAY(__le16, channel_list);
+	};
+};
+
 struct brcmf_scan_params_v3_le {
 	__le16 version;
 	__le16 length;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
index 43e0fd16f1ad..2b5372ba9a43 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
@@ -8,6 +8,7 @@
 #include <linux/string.h>
 #include <net/cfg80211.h>
 
+#include "bus.h"
 #include "cfg80211.h"
 #include "core.h"
 #include "debug.h"
@@ -235,6 +236,79 @@ brcmf_scan_param_get_prepped_struct_v2(struct brcmf_cfg80211_info *cfg,
 	return params_le;
 }
 
+static void *
+brcmf_scan_param_get_prepped_struct_ipc(struct brcmf_cfg80211_info *cfg,
+					u32 *struct_size,
+					struct cfg80211_scan_request *request)
+{
+	struct brcmf_scan_params_ipc_v2_le *params_le;
+	u32 params_size;
+	u32 n_channels;
+	u32 n_ssids;
+	u32 length;
+	u8 scan_type = BRCMF_SCANTYPE_ACTIVE;
+
+	length = offsetof(struct brcmf_scan_params_ipc_v2_le, channel_list);
+	params_size = brcmf_scan_param_tail_size(request, length);
+	params_le = kzalloc(params_size, GFP_KERNEL);
+	if (!params_le)
+		return NULL;
+
+	params_le->version = cpu_to_le16(BRCMF_SCAN_PARAMS_VERSION_V2);
+	params_le->length = cpu_to_le16(sizeof(*params_le));
+	brcmf_scan_param_set_defaults(params_le->bssid,
+				      &params_le->bss_type,
+				      &params_le->channel_num,
+				      &params_le->nprobes,
+				      &params_le->active_time,
+				      &params_le->passive_time,
+				      &params_le->home_time);
+
+	if (!request) {
+		length += sizeof(u16);
+		params_le->channel_num = cpu_to_le32(1);
+		params_le->channel_list[0] = cpu_to_le16(-1);
+		goto done;
+	}
+
+	n_ssids = request->n_ssids;
+	n_channels = request->n_channels;
+
+	if (n_channels > 0) {
+		length += roundup(sizeof(u16) * n_channels, sizeof(u32));
+		brcmf_scan_param_copy_chanspecs(cfg, params_le->channel_list,
+						request->channels, n_channels);
+	} else {
+		brcmf_dbg(SCAN, "Scanning all channels\n");
+	}
+
+	if (n_ssids > 0) {
+		char *ptr;
+		u32 offset;
+
+		offset = offsetof(struct brcmf_scan_params_ipc_v2_le,
+				  channel_list) + n_channels * sizeof(u16);
+		offset = roundup(offset, sizeof(u32));
+		length += sizeof(struct brcmf_ssid_le) * n_ssids;
+		ptr = (char *)params_le + offset;
+		brcmf_scan_param_copy_ssids(ptr, request->ssids, n_ssids);
+	} else {
+		brcmf_dbg(SCAN, "Performing passive scan\n");
+		scan_type = BRCMF_SCANTYPE_PASSIVE;
+	}
+
+	if (request->flags & NL80211_SCAN_FLAG_LOW_PRIORITY)
+		scan_type |= BRCMF_SCANFLAGS_LOW_PRIO;
+	params_le->scan_type = scan_type;
+	params_le->channel_num =
+		cpu_to_le32((n_ssids << BRCMF_SCAN_PARAMS_NSSID_SHIFT) |
+			    (n_channels & BRCMF_SCAN_PARAMS_COUNT_MASK));
+
+done:
+	*struct_size = length;
+	return params_le;
+}
+
 static void *
 brcmf_scan_param_get_prepped_struct_v3(struct brcmf_cfg80211_info *cfg,
 				       u32 *struct_size,
@@ -394,6 +468,8 @@ int brcmf_scan_param_setup_for_version(struct brcmf_pub *drvr, u32 version)
 		break;
 	case 2:
 		drvr->scan_param_handler.get_struct_for_request =
+			brcmf_bus_is_ipc(drvr->bus_if) ?
+			brcmf_scan_param_get_prepped_struct_ipc :
 			brcmf_scan_param_get_prepped_struct_v2;
 		break;
 	case 3:
-- 
2.56.1

