Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971617;
	b=UKRLwzd1ze4aRHjf3xYLewgX3IXQeHE7cyUbQZyb9J8yDzYSYPaCuyahYjMoGQu3i4Zt
	 LqJ+NwA0jAtvlzdllLwo8ltZFTmj3iFoA8omLRYHB3SnNiVad7qXC3GgHRxgqvT6Pu65D
	 KCp8DwZ7f9bxkOVirC08g9wcnPQWi/02L1ccplGCV66vosh2Y2Kw0T+IYgqYM83c9y6eE
	 1k7TUbJbxN+kMtbm9EC6DjzBrMarvbqIXNrvGWayuj9MG4txiftnXmKAHVZ/7I0xfHjJu
	 zDRboMg3fmUBDELiOcY+1UCZzRuoPKk98KLDN5vBNhUZS+3PBbwFuSNCwSxruwcrE7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ixfwzF+XLgSK6SUPNRawromacKjPbK2rS9lKmmsO1VI=;
	b=uS5Ht6EXU6QwaW/ww6CiSgUIuIf36cSY204YETNJpGFuGZ4O285DnGoZLJqiWFsY/x80
	 SsemW4Zs5JU9zADKDOJ3BSQkhLjyM6Fbsa5t9W7JpDeN1ct9f9KlcFmVmcvFyeER2/z+C
	 t+F7xK+vcVqzNc4JeVNf5fW1diUva///ynJDrbGh8mHxPfEpduBrPhUGiqnwfHtHnwDCv
	 W01GKrv7JwM93o7IeigQmR+A+o3J3eXk72m5IiQpykZCsg/sCZpuoMgYrhWtapzlKmXuI
	 RWlEaYWgbNcbaXWLGdITn+jy1Pr5SqPqF6RA9wNU1ZHfcntKal7IQIemGmhwtcYrHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aw7QJ00L;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AC7606A688
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 20:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AC7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aw7QJ00L
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5690bc00e9so204218866b.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971615; x=1798576415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixfwzF+XLgSK6SUPNRawromacKjPbK2rS9lKmmsO1VI=;
        b=aw7QJ00LlmFpWF98z0pKFC7JRXSXAdp8CwA0xGJyb25xSXmldNIZJLdWp00jNEw6fO
         zE5N9Xr5jrMzM0zNPofS0+1HDmGDsoM+cho+N9rBV/65bSqqCS2HXQM3f8kSi2Au3irw
         m6zn1pJMATfK9XtG7Xo00f/RvkyKFSyhdDjNwgx4BOL9MS//u9jduy/iZ1TJJTQMYIwx
         lJy3bgUrXdv9lXHG5lLVByGrpA9J0Q076V6baqBCjJktZL6vGrJCudXDDgcU72MMGQHl
         VuDXI60SMwPBrdmzYbZE/aNK7RtBuIOYYiGaVj4YaIrYGn9sQy2AZkCUszAI3hZgAFk8
         mQFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971615; x=1798576415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ixfwzF+XLgSK6SUPNRawromacKjPbK2rS9lKmmsO1VI=;
        b=Tjqfx8eI7eg6gxDvcYAUq52HmA97WDaOfrHYt5kcSwhTP5TRkQLaRTkKxRBysVoIfz
         tnmgkuAWbAz64j07f0YOIlNGPd+0ctl7nQ7qPEWJkwBqktivzt5rxS2Q4i1x58saXX4P
         Nn/Gb82CMlctzUCqQhVv/djzZST2nZHomO31s+thLxlKl0+t6cj+JZXi1kIOKEbQ24y1
         WpFdD2Gw02zjgbMVcpKqGjHNuJrm3TBSdq52SSbwaNCX/THafzexOMBi6/vXlqyaBLTV
         Yp+Fb/rCJKQpzlBpRuO7uXe6LrO1N2k2RA1T8mzE7dqKlxPW/EO7+4ybIIGw0ck4opnd
         LMTQ==
X-Gm-Message-State: AB4q+uFcbxXF5MuU3pbT52HU3WgzsdURKGHaSKS6zE9bZhNtik9lMQcH
	NLMi6RkQcyixBH2ZZCk2LxYflqOJutExs8UwnFIQvtg1io+yYNYo9lhYmrdGw8Fn/A==
X-Gm-Gg: AZFdTZejdnVKUw7nWxkNQ/c+f43jWLIdNqFPZTB/4vz5a/3oAlckhGGT6v/BanuApn2
	X5xpsIvWMPVPuoQXUKkFfWmYCPa9qhflDyZG+2DaIlUG/brWjlkZP/BBU75poTLhuKAqsD7YcuP
	mFaR1BodC15FbP8fo3xs2HOvEs5k3br1nN26hF2i0O3OCewF3kqcV6PVVGVI9klFUNWdohr1JIu
	2J13ocHLzqOvPzMoLAkCjbZa+A+2b68s401iyvIxT67Fkbv0i3Mu2TiEh46rmJJHGb5f7r0sl4d
	vVRE+bDEmSWk/lz6f5QPebtB9zphYhbKFb2uVOUMMK8ci5cQntci9zHW/5ioitgrs7r43xVV5VK
	Bjef+DfZ4yckyz2lihqbdAKRvV9P8DWWtO9qjAFhrtaoafQ0fpCJcP4JTMNWUG2geLcnPxMb/wS
	T3bV9FA2ZLPZwekMB5T1wncKZNddcd98hrLz3ZQttjUxATFiuXn0OOjUW4C9qFtXe9VfmnfQ2uA
	UZqzk0/aOcanT0jjYnWHKB4B9eYp4a/2SxFtWa6u7xPOBaZJmERin3UcAJh7KtohwmrxKNNV146
	pycemWoLlX1cciuE3TkrtLbwK+pFzSUuN08Qiryu6J0rRvB19gtOxug8JHjRtSrYar+W6RT6SF9
	dJ1FPjhABV2x5vcM+oifzEoVhc3S0gmdVY1401v9n7xXAETia92Y5NSPDiVtdaVPw5JbkkdNAHk
	vjbuHlAGFwnngYIQFoSimChwwfOp8Pctlp3XWVjcxE2YQ1A9xH7rycZhMxV1Ij6sFroI9vsxMnK
	MFy+FdGeNnNKJ5lvz5GB7n1a5+lW9vbSdIagamUdgkZYCOktSm/SWCUEz0aGfyn8jCBcmZMIqNa
	Jlm4BmFcmc6Z1Rlx0IhXvW1yLe2RN2CPxVgvdQYcnXgDs+dWN5rq
X-Received: by 2002:a17:907:9610:b0:c40:b59:f with SMTP id a640c23a62f3a-c59ea92f4c7mr197286866b.47.1797971615304;
        Tue, 22 Dec 2026 12:33:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 3/3] wifi: ath11k: select the hardware mode by machine compatible
Date: Tue, 22 Dec 2026 21:33:27 +0100
Message-ID: <20261222203328.2715260-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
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

ath11k always uses the highest priority hardware mode the firmware
advertises. On the Zyxel NBG7815 (IPQ8074) the firmware advertises DBS
with phy_id_map 0x3 and DBS+SBS with phy_id_map 0x7, and ath11k takes
DBS+SBS: three radios, with the eight 5 GHz chains split between a low
and a high band radio, neither with a 160 MHz channel width. Zyxel
specifies the board with one 8x8 5 GHz radio and 20/40/80/160 MHz in its
datasheet (Link: below), which is what DBS gives.

What the firmware reports does not tell the two apart: with the board
data OpenWrt ships it advertises both modes, and both run on the board.
The default_dbs_hw_mode_index of the service ready event does not name
it either: it is 0 on the NBG7815 and on a Xiaomi AX3600. Qualcomm's
qcacld-3.0 compares that value with the hw_mode_id of the firmware's MAC
PHY capabilities (wma_get_rx_chainmask()), and as a mode ID 0 is
WMI_HOST_HW_MODE_SINGLE, which neither firmware advertises. Which one
the board uses is the vendor's choice, so list it per board.

Add a table of hardware revision, machine compatible and hardware mode,
like ath11k_core_usecase_firmware_table[], with one entry that selects
DBS for the NBG7815. If the firmware advertises the mode of the matching
entry, use it; otherwise warn with the modes it does advertise and keep
the default. Boards without an entry are not affected. The NBG7815
device tree is in OpenWrt, not in mainline.

On the NBG7815 this gives two radios, the 5 GHz one with all eight
chains and 160 MHz, at the first boot, after a Wi-Fi restart and after a
reboot. A 160 MHz AP linked a 2x2 HE client at HE-MCS 11, and iperf3
from the router to the client gave 1.63 Gbit/s with 4 streams (one 20 s
run).

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Link: https://download.zyxel.com/Armor_G5_(NBG7815)/datasheet/Armor%20G5%20(NBG7815)_4.pdf
Co-developed-by: Semih Baskan <strst.gs@gmail.com>
Signed-off-by: Semih Baskan <strst.gs@gmail.com>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 30 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h |  2 ++
 drivers/net/wireless/ath/ath11k/wmi.c  | 20 ++++++++++++++---
 3 files changed, 49 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..c481aa1e022c3 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -1074,6 +1074,36 @@ const char *ath11k_core_get_usecase_firmware(struct ath11k_base *ab)
 }
 EXPORT_SYMBOL(ath11k_core_get_usecase_firmware);
 
+static const struct __ath11k_core_board_hw_mode_table {
+	u32 hw_rev;
+	const char *compatible;
+	enum wmi_host_hw_mode_config_type hw_mode;
+} ath11k_core_board_hw_mode_table[] = {
+	{ ATH11K_HW_IPQ8074, "zyxel,nbg7815", WMI_HOST_HW_MODE_DBS },
+	{ /* Sentinel */ }
+};
+
+/**
+ * ath11k_core_get_board_hw_mode() - hardware mode the board is built for
+ * @ab: the device
+ *
+ * Return: the hardware mode listed for this device and machine, or
+ * %WMI_HOST_HW_MODE_MAX if none is listed.
+ */
+enum wmi_host_hw_mode_config_type
+ath11k_core_get_board_hw_mode(struct ath11k_base *ab)
+{
+	const struct __ath11k_core_board_hw_mode_table *entry;
+
+	for (entry = ath11k_core_board_hw_mode_table; entry->compatible; entry++) {
+		if (ab->hw_rev == entry->hw_rev &&
+		    of_machine_is_compatible(entry->compatible))
+			return entry->hw_mode;
+	}
+
+	return WMI_HOST_HW_MODE_MAX;
+}
+
 void ath11k_fw_stats_pdevs_free(struct list_head *head)
 {
 	struct ath11k_fw_stats_pdev *i, *tmp;
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..9d8764ea49458 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1293,6 +1293,8 @@ bool ath11k_core_coldboot_cal_support(struct ath11k_base *ab);
 const struct firmware *ath11k_core_firmware_request(struct ath11k_base *ab,
 						    const char *filename);
 const char *ath11k_core_get_usecase_firmware(struct ath11k_base *ab);
+enum wmi_host_hw_mode_config_type
+ath11k_core_get_board_hw_mode(struct ath11k_base *ab);
 
 static inline const char *ath11k_scan_state_str(enum ath11k_scan_state state)
 {
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 8dddba877aff1..3a152c4eddbda 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -4760,9 +4760,9 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 				       u16 len, const void *ptr, void *data)
 {
 	struct wmi_tlv_svc_rdy_ext_parse *svc_rdy_ext = data;
-	struct wmi_hw_mode_capabilities *hw_mode_caps;
-	enum wmi_host_hw_mode_config_type mode, pref;
-	u32 i;
+	struct wmi_hw_mode_capabilities *hw_mode_caps, *board_caps = NULL;
+	enum wmi_host_hw_mode_config_type mode, pref, board_mode;
+	u32 i, modes = 0;
 	int ret;
 
 	svc_rdy_ext->n_hw_mode_caps = 0;
@@ -4776,6 +4776,8 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
+	board_mode = ath11k_core_get_board_hw_mode(soc);
+
 	for (i = 0; i < svc_rdy_ext->n_hw_mode_caps; i++) {
 		hw_mode_caps = &svc_rdy_ext->hw_mode_caps[i];
 		mode = hw_mode_caps->hw_mode_id;
@@ -4783,6 +4785,10 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		if (mode >= WMI_HOST_HW_MODE_MAX)
 			continue;
 
+		modes |= BIT(mode);
+		if (mode == board_mode)
+			board_caps = hw_mode_caps;
+
 		pref = soc->wmi_ab.preferred_hw_mode;
 
 		if (ath11k_hw_mode_pri_map[mode] < ath11k_hw_mode_pri_map[pref]) {
@@ -4791,6 +4797,14 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		}
 	}
 
+	if (board_caps) {
+		svc_rdy_ext->pref_hw_mode_caps = *board_caps;
+		soc->wmi_ab.preferred_hw_mode = board_mode;
+	} else if (board_mode != WMI_HOST_HW_MODE_MAX) {
+		ath11k_warn(soc, "hw mode %d not supported (modes 0x%x), using %d\n",
+			    board_mode, modes, soc->wmi_ab.preferred_hw_mode);
+	}
+
 	ath11k_dbg(soc, ATH11K_DBG_WMI, "preferred_hw_mode:%d\n",
 		   soc->wmi_ab.preferred_hw_mode);
 	if (soc->wmi_ab.preferred_hw_mode == WMI_HOST_HW_MODE_MAX)
-- 
2.53.0

