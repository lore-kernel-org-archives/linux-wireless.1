Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159462;
	b=mvOTKrPhHK6ddasgHkjZaBzXsxcNKNeGOc5+bBvIuMq4sanqJZFLTeQJHQtW5mmsuwIx
	 YuPeOFX+3F/0FBhFYpe/m5iaHyLXSWuPOzBKltSjDTI9JqGUhC1WeON3WdjaPRl7bgd0N
	 vy/OgZYOiTM404bMKqoyAV+sm0wBzthLJR7+XeitSl+x//oSy72tRk7AtO0fWkYZ7LOqo
	 hGBFWIisTU1tTdEzJgF1xAJ/WEgfTP366HyGMvg+6KKpWr5Bx+BbPkQhY+egJL0fLDh0X
	 5An3JFwjbM+GnXrPfXAnFqUirwIkFMG0IknWdVSsJ+NhjzpLhPTKo4w4K56dRMRWfyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159462;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=Rw64qwjcS5OfLCEdm/leGiJ3DnW6VskPDp1M+JmDK30=;
	b=Y4hjU8QmMwALWR20gr5YQSU0yEmBl0lAb8ZvD1L/SCCxThqqkXWRUZPb8bgL7X+rmuN0
	 8UiLKmNWnEVhdp4XXuTdkEXIYi47uwetatIWAb+U46ipxNHR8syjoTO8tke1K68DvbGD4
	 KVy40Z/lv5AoqMgLM9ZM6VETQn/3kcPBi1WNvwWzqrUIV+GfpxqlmxR8Ui4HSelj7m0QO
	 WAaUgLLSJMb1w2chkTBjCtmO+fK9ANa6mZVWaW94jP7aFEe3L5QVP6E9RisC42r4qYTQf
	 rzzKZCEXG5Ua6txsQK2Jc314QxhCpa/Xel9W+iLXKqLuxyctRFm0+TQShxZ3oyXqNxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2O2tBY1F;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Amzp2VD4;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EBF606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 21:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4EBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=2O2tBY1F;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Amzp2VD4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796159460;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=nNs/1mhUqXwwQrcOq3CEgibyEinGYbbpVEkXMvAnsfY=;
	b=2O2tBY1FgHEY9T2km5CUlqoFtA+CJbjcNPFys5fG4Zn0BcTE6mJD7+H6Hh4PcnML
	COxR2Ykp9pwDPkeiY7Kwsxi7J80otkFU1AzF+LUPq31q9+lzdXHjPMQ/ObPp3jitUni
	q/SWiwSiHFmtH+OQOK3VNzCWgHSSLssQpeTJDWYhIZE8B7ui3+YPLJYAE4Rxxy0epsv
	DTFSYEfe9WS2rJvye6+hldGhH2FtTw6NwZw4NdH+OHgG3tXzQYzt9MaMJ+sP5+i7UEG
	FS2+97fdM28/CqRIEjoQc0Und+rTTVX9VP0hNLO97jqeaZb56+F1XuK6dLU5dxvCxrP
	3/fJO+OgcA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796159460;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=nNs/1mhUqXwwQrcOq3CEgibyEinGYbbpVEkXMvAnsfY=;
	b=Amzp2VD4InPdA9UIF/IxBpoHa4H8AEYBNwdrGSqHn9d6RwIpL4dvZYfZQDgI6sik
	s5oKviNiwKKa2CA4kPqwPzY6Xfrx0yYKEShQZLYcUiLAnjBkemeYzMlFuQjiSNvVPUF
	WH8/2a9GfEAK7g38lXy3s6d2GLl6FhOSwvBgYoP0=
In-Reply-To:
 <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
References:
 <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: [RFC PATCH rtw-next 1/4] wifi: rtw88: extend core hooks for 8189E
 and S9082C
Message-ID: <010001a233725554-31812913-b728-4cd0-ae07-d01339795393-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 21:11:00 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.01-24.110.104.197

Add minimal chip_ops hooks and chip_info flags needed by RTL8189ES and
SmartChip S9082C without adding per-chip quirks to shared paths:

- Add RTW_CHIP_TYPE_8189E, efuse_inverted, and fw_no_hdr in chip_info.
- Add fill_txdesc, query_rx_desc, sdio_to_bus_offset, sdio_fixup_val,
  and sdio_enable_rx_agg hooks in chip_ops, plus NULL guards in
  rtw_load_table() and rtw_phy_pwr_track().
- Add rtw_coex_supported() so =
chips without BT coexistence skip coex
  initialization, C2H handling, and =
periodic polling while keeping
  coex->stop_dm set.
- Export rtw_rx_fill_rx_status() for chip RX descriptor parsers.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/coex.c  | 34 +++++++++++++++++++---
 drivers/net/wireless/realtek/rtw88/coex.h  |  5 ++++
 drivers/net/wireless/realtek/rtw88/efuse.c |  7 +++++
 drivers/net/wireless/realtek/rtw88/mac.c   |  6 ++--
 drivers/net/wireless/realtek/rtw88/main.c  |  3 ++
 drivers/net/wireless/realtek/rtw88/main.h  | 15 ++++++++++
 drivers/net/wireless/realtek/rtw88/phy.c   |  3 +-
 drivers/net/wireless/realtek/rtw88/rx.c    | 13 ++++++---
 drivers/net/wireless/realtek/rtw88/rx.h    |  4 +++
 drivers/net/wireless/realtek/rtw88/sdio.c  | 29 +++++++++++++++---
 drivers/net/wireless/realtek/rtw88/tx.c    |  5 ++++
 11 files changed, 109 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/coex.c =
b/drivers/net/wireless/realtek/rtw88/coex.c
index 37c336d..6cc533a 100644
--- a/drivers/net/wireless/realtek/rtw88/coex.c
+++ =
b/drivers/net/wireless/realtek/rtw88/coex.c
@@ -643,7 +643,8 @@ void =
rtw_coex_info_response(struct rtw_dev *rtwdev, struct sk_buff *skb)
 	struct rtw_coex *coex =3D &rtwdev->coex;
 	u8 *payload =3D =
get_payload_from_coex_resp(skb);
=20
-	if (payload[0] !=3D =
COEX_RESP_ACK_BY_WL_FW) {
+	if (!rtw_coex_supported(rtwdev) ||
+	    payload[0] !=3D COEX_RESP_ACK_BY_WL_FW) {
 		dev_kfree_skb_any(skb);
 		return;
 	}
@@ -2555,7 +2556,7 @@ static void rtw_coex_run_coex(struct =
rtw_dev *rtwdev, u8 reason)
=20
 	lockdep_assert_held(&rtwdev->mutex);
=20
-	if (!test_bit(RTW_FLAG_RUNNING, rtwdev->flags))
+	if (!=
rtw_coex_supported(rtwdev) || !test_bit(RTW_FLAG_RUNNING, rtwdev->flags))
 		return;
=20
 	coex_dm->reason =3D reason;
@@ -2710,6 +2711,9 @@ static =
void __rtw_coex_init_hw_config(struct rtw_dev *rtwdev, bool wifi_only)
 	struct rtw_coex *coex =3D &rtwdev->coex;
 	struct rtw_coex_stat =
*coex_stat =3D &coex->stat;
=20
+	if (!rtw_coex_supported(rtwdev))
+		return;
+
 	rtw_dbg(rtwdev, RTW_DBG_COEX, "[BTCoex], %s()\n", __func__);
=20
 	rtw_coex_init_coex_var(rtwdev);
@@ -2765,6 +2769,9 @@ void =
rtw_coex_power_on_setting(struct rtw_dev *rtwdev)
 	struct rtw_coex *coex =
=3D &rtwdev->coex;
 	u8 table_case =3D 1;
=20
+	if (!=
rtw_coex_supported(rtwdev))
+		return;
+
 	rtw_dbg(rtwdev, RTW_DBG_COEX, =
"[BTCoex], %s()\n", __func__);
=20
 	coex->stop_dm =3D true;
@@ -2789,6 +2796,9 @@ EXPORT_SYMBOL(rtw_coex_power_on_setting);
=20
 void rtw_coex_power_off_setting(struct rtw_dev *rtwdev)
 {
+	if (!rtw_coex_supported(rtwdev))
+		return;
+
 	rtw_write16(rtwdev, =
REG_WIFI_BT_INFO, BIT_BT_INT_EN);
 }
 EXPORT_SYMBOL(rtw_coex_power_off_sett=
ing);
@@ -3032,6 +3042,9 @@ void rtw_coex_bt_info_notify(struct rtw_dev =
*rtwdev, u8 *buf, u8 length)
 	u8 i, rsp_source =3D 0, type;
 	bool inq_page =3D false;
=20
+	if (!rtw_coex_supported(rtwdev))
+		return;
+
 	rsp_source =3D buf[0] & 0xf;
 	if (rsp_source >=3D =
COEX_BTINFO_SRC_MAX)
 		return;
@@ -3304,6 +3317,9 @@ void =
rtw_coex_bt_hid_info_notify(struct rtw_dev *rtwdev, u8 *buf, u8 length)
 	u8 sub_id =3D buf[2], gamehid_cnt =3D 0, handle, i;
 	bool cur_game_hid_exist, complete;
=20
+	if (!rtw_coex_supported(rtwdev))
+		return;
+
 	if (!chip->wl_mimo_ps_support &&
 	    (sub_id =3D=3D =
COEX_BT_HIDINFO_LIST || sub_id =3D=3D COEX_BT_HIDINFO_A))
 		return;
@@ -3392,7 +3408,8 @@ void rtw_coex_query_bt_hid_list(struct rtw_dev =
*rtwdev)
 	u8 i, handle;
 	bool complete;
=20
-	if (!=
chip->wl_mimo_ps_support || coex_stat->wl_under_ips ||
+	if (!rtw_coex_supported(rtwdev) || !chip->wl_mimo_ps_support ||
+	    coex_stat->wl_under_ips ||
 	    (coex_stat->wl_under_lps && !=
coex_stat->wl_force_lps_ctrl))
 		return;
=20
@@ -3425,6 +3442,9 @@ void =
rtw_coex_wl_fwdbginfo_notify(struct rtw_dev *rtwdev, u8 *buf, u8 length)
 	u8 val;
 	int i;
=20
+	if (!rtw_coex_supported(rtwdev))
+		return;
+
 	rtw_dbg(rtwdev, RTW_DBG_COEX,
 		"[BTCoex], WiFi Fw Dbg info =3D %8ph =
(len =3D %d)\n",
 		buf, length);
@@ -3458,7 +3478,8 @@ void =
rtw_coex_wl_status_check(struct rtw_dev *rtwdev)
 {
 	struct rtw_coex_stat *coex_stat =3D &rtwdev->coex.stat;
=20
-	if ((coex_stat->wl_under_lps && !coex_stat->wl_force_lps_ctrl) ||
+	if (!rtw_coex_supported(rtwdev) ||
+	    (coex_stat->wl_under_lps && !=
coex_stat->wl_force_lps_ctrl) ||
 	    coex_stat->wl_under_ips)
 		return;
=20
@@ -3951,6 +3972,11 @@ void rtw_coex_display_coex_info(struct rtw_dev =
*rtwdev, struct seq_file *m)
 	u32 lte_coex =3D 0, bt_coex =3D 0;
 	int i;
=20
+	if (!rtw_coex_supported(rtwdev)) {
+		seq_puts(m, "BT coex not =
supported\n");
+		return;
+	}
+
 	score_board_BW =3D =
rtw_coex_read_scbd(rtwdev);
 	score_board_WB =3D coex_stat->score_board;
 	wl_reg_6c0 =3D rtw_read32(rtwdev, REG_BT_COEX_TABLE0);
diff --git a/drivers/net/wireless/realtek/rtw88/coex.h =
b/drivers/net/wireless/realtek/rtw88/coex.h
index c398be8..431933c 100644
--- a/drivers/net/wireless/realtek/rtw88/coex.h
+++ =
b/drivers/net/wireless/realtek/rtw88/coex.h
@@ -325,6 +325,11 @@ struct =
coex_rf_para {
 	u8 bt_lna_lvl;
 };
=20
+static inline bool =
rtw_coex_supported(struct rtw_dev *rtwdev)
+{
+	return !!=
rtwdev->chip->ops->coex_set_init;
+}
+
 static inline void =
rtw_coex_set_init(struct rtw_dev *rtwdev)
 {
 	const struct rtw_chip_info =
*chip =3D rtwdev->chip;
diff --git a/drivers/net/wireless/realtek/rtw88/efu=
se.c b/drivers/net/wireless/realtek/rtw88/efuse.c
index 15c5720..90a010e =
100644
--- a/drivers/net/wireless/realtek/rtw88/efuse.c
+++ b/drivers/net/wireless/realtek/rtw88/efuse.c
@@ -166,6 +166,13 @@ int =
rtw_parse_efuse_map(struct rtw_dev *rtwdev)
 		goto out_free;
 	}
=20
+	if (chip->efuse_inverted) {
+		u32 i;
+
+		for (i =3D 0; i < phy_size; =
i++)
+			phy_map[i] =3D ~phy_map[i];
+	}
+
 	memset(log_map, 0xff, =
log_size);
 	ret =3D rtw_dump_logical_efuse_map(rtwdev, phy_map, log_map);
 	if (ret) {
diff --git a/drivers/net/wireless/realtek/rtw88/mac.c =
b/drivers/net/wireless/realtek/rtw88/mac.c
index eaa928b..511e0b5 100644
--- a/drivers/net/wireless/realtek/rtw88/mac.c
+++ b/drivers/net/wireless/r=
ealtek/rtw88/mac.c
@@ -896,8 +896,10 @@ download_firmware_legacy(struct =
rtw_dev *rtwdev, const u8 *data, u32 size)
 	u32 total_page;
 	u32 last_page_size;
=20
-	data +=3D sizeof(struct rtw_fw_hdr_legacy);
-	size -=3D sizeof(struct rtw_fw_hdr_legacy);
+	if (!=
rtwdev->chip->fw_no_hdr) {
+		data +=3D sizeof(struct rtw_fw_hdr_legacy);
+		size -=3D sizeof(struct rtw_fw_hdr_legacy);
+	}
=20
 	total_page =3D size >> DLFW_PAGE_SIZE_SHIFT_LEGACY;
 	last_page_size =3D size & (DLFW_PAGE_SIZE_LEGACY - 1);
diff --git a/drivers/net/wireless/realtek/rtw88/main.c =
b/drivers/net/wireless/realtek/rtw88/main.c
index 19b5c6f..5726f98 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ =
b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1793,6 +1793,8 @@ static =
void __update_firmware_info_legacy(struct rtw_dev *rtwdev,
 				(struct rtw_fw_hdr_legacy *)fw->firmware->data;
=20
 	fw->h2c_version =3D 0;
+	if (rtwdev->chip->fw_no_hdr)
+		return;
 	fw->version =3D le16_to_cpu(legacy->version);
 	fw->sub_version =3D =
legacy->subversion1;
 	fw->sub_index =3D legacy->subversion2;
@@ -2191,6 +2193,7 @@ int rtw_core_init(struct rtw_dev *rtwdev)
 	mutex_init(&rtwdev->hal.tx_power_mutex);
=20
 	init_waitqueue_head(&rtwde=
v->coex.wait);
+	coex->stop_dm =3D !rtw_coex_supported(rtwdev);
 	init_completion(&rtwdev->lps_leave_check);
 	init_completion(&rtwdev->fw_=
scan_density);
=20
diff --git a/drivers/net/wireless/realtek/rtw88/main.h =
b/drivers/net/wireless/realtek/rtw88/main.h
index 1401eff..5adeea6 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ =
b/drivers/net/wireless/realtek/rtw88/main.h
@@ -198,6 +198,7 @@ enum =
rtw_chip_type {
 	RTW_CHIP_TYPE_8821A,
 	RTW_CHIP_TYPE_8812A,
 	RTW_CHIP_TYPE_8814A,
+	RTW_CHIP_TYPE_8189E,
 };
=20
 enum rtw_tx_queue_type {
@@ -912,10 +913,19 @@ struct rtw_chip_ops {
 	void (*config_txrx_mode)(struct rtw_dev *rtwdev, u8 tx_path,
 				 u8 rx_path, bool is_tx2_path);
 	void (*led_set)(struct led_classdev =
*led, enum led_brightness brightness);
+	void (*fill_txdesc)(struct rtw_dev=
 *rtwdev,
+			    struct rtw_tx_pkt_info *pkt_info,
+			    struct sk_buff *skb);
+	int (*query_rx_desc)(struct rtw_dev *rtwdev=
, void *rx_desc8,
+			     struct rtw_rx_pkt_stat *pkt_stat,
+			     struct ieee80211_rx_status *rx_status);
 	/* for USB/SDIO only */
 	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
 				     u8 *txdesc);
+	u32 (*sdio_to_bus_offset)(struct rtw_dev *rtwdev, u32 addr);
+	u32 (*sdio_fixup_val)(u32 val);
+	void (*sdio_enable_rx_agg)(struct =
rtw_dev *rtwdev);
=20
 	/* for coex */
 	void (*coex_set_init)(struct =
rtw_dev *rtwdev);
@@ -1110,6 +1120,9 @@ struct rtw_table {
 static inline void rtw_load_table(struct rtw_dev *rtwdev,
 				  const struct rtw_table *tbl)
 {
+	if (!tbl)
+		return;
+
 	(*tbl->parse)(rtwdev, tbl);
 }
=20
@@ -1251,6 +1264,8 @@ struct =
rtw_chip_info {
 	bool path_div_supported;
 	bool ht_supported;
 	bool vht_supported;
+	bool efuse_inverted;
+	bool fw_no_hdr;
 	u8 lps_deep_mode_supported;
=20
 	/* init values */
diff --git a/drivers/net/wireless/realtek/rtw88/phy.c =
b/drivers/net/wireless/realtek/rtw88/phy.c
index e2515a6..8588061 100644
--- a/drivers/net/wireless/realtek/rtw88/phy.c
+++ b/drivers/net/wireless/r=
ealtek/rtw88/phy.c
@@ -852,7 +852,8 @@ EXPORT_SYMBOL(rtw_phy_cck_pd_set);
=20
 static void rtw_phy_pwr_track(struct rtw_dev *rtwdev)
 {
-	rtwdev->chip->ops->pwr_track(rtwdev);
+	if (rtwdev->chip->ops->pwr_track)
+		rtwdev->chip->ops->pwr_track(rtwdev);
 }
=20
 static void =
rtw_phy_ra_track(struct rtw_dev *rtwdev)
diff --git =
a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rt=
w88/rx.c
index fde21c8..75c8503 100644
--- a/drivers/net/wireless/realtek/r=
tw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -194,10 +194,10 @@ void rtw_update_rx_freq_from_ie(struct rtw_dev =
*rtwdev, struct sk_buff *skb,
 }
 EXPORT_SYMBOL(rtw_update_rx_freq_from_ie)=
;
=20
-static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
-				  struct rtw_rx_pkt_stat *pkt_stat,
-				  struct ieee80211_hdr *hdr,
-				  struct ieee80211_rx_status *rx_status)
+void =
rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
+			   struct rtw_rx_pkt_stat=
 *pkt_stat,
+			   struct ieee80211_hdr *hdr,
+			   struct =
ieee80211_rx_status *rx_status)
 {
 	struct ieee80211_hw *hw =3D =
rtwdev->hw;
 	u8 path;
@@ -263,6 +263,7 @@ static void =
rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
 		rtw_dbg(rtwdev, RTW_DBG_RX=
, "zero length packet");
 	}
 }
+EXPORT_SYMBOL(rtw_rx_fill_rx_status);
=20
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 			 struct rtw_rx_pkt_stat *pkt_stat,
@@ -274,6 +275,10 @@ int =
rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 	u32 enc_type, swdec;
 	void *phy_status;
=20
+	if =
(rtwdev->chip->ops->query_rx_desc)
+		return rtwdev->chip->ops->query_rx_de=
sc(rtwdev, rx_desc8,
+							pkt_stat, rx_status);
+
 	memset(pkt_stat, 0, sizeof(*pkt_stat));
=20
 	pkt_stat->pkt_len =3D =
le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_PKT_LEN);
diff --git a/drivers/net/wireless/realtek/rtw88/rx.h =
b/drivers/net/wireless/realtek/rtw88/rx.h
index 74359f6..6633f04 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.h
+++ b/drivers/net/wireless/re=
altek/rtw88/rx.h
@@ -45,6 +45,10 @@ struct rtw_rx_desc {
=20
 void rtw_rx_stats(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 		  struct sk_buff *skb);
+void rtw_rx_fill_rx_status(struct rtw_dev =
*rtwdev,
+			   struct rtw_rx_pkt_stat *pkt_stat,
+			   struct =
ieee80211_hdr *hdr,
+			   struct ieee80211_rx_status *rx_status);
 int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 			 struct rtw_rx_pkt_stat *pkt_stat,
 			 struct ieee80211_rx_status =
*rx_status);
diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c =
b/drivers/net/wireless/realtek/rtw88/sdio.c
index 82d7de4..1324226 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ =
b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -38,8 +38,19 @@ static bool =
rtw_sdio_bus_claim_needed(struct rtw_sdio *rtwsdio)
 	       rtwsdio->irq_thread !=3D current;
 }
=20
+static u32 =
rtw_sdio_fixup_val(struct rtw_dev *rtwdev, u32 val)
+{
+	if (rtwdev->chip->ops->sdio_fixup_val)
+		return rtwdev->chip->ops->sdio_=
fixup_val(val);
+
+	return val;
+}
+
 static u32 rtw_sdio_to_bus_offset(str=
uct rtw_dev *rtwdev, u32 addr)
 {
+	if (rtwdev->chip->ops->sdio_to_bus_offs=
et)
+		return rtwdev->chip->ops->sdio_to_bus_offset(rtwdev, addr);
+
 	switch (addr & RTW_SDIO_BUS_MSK) {
 	case WLAN_IOREG_OFFSET:
 		addr &=3D WLAN_IOREG_REG_MSK;
@@ -700,6 +711,7 @@ static int =
rtw_sdio_check_free_txpg(struct rtw_dev *rtwdev, u8 queue,
 		u32 free_txpg;
=20
 		free_txpg =3D rtw_sdio_read32(rtwdev, =
REG_SDIO_FREE_TXPG);
+		free_txpg =3D rtw_sdio_fixup_val(rtwdev, =
free_txpg);
=20
 		switch (queue) {
 		case RTW_TX_QUEUE_BCN:
@@ -954,7 +966,13 @@ static void rtw_sdio_enable_rx_aggregation(struct =
rtw_dev *rtwdev)
 {
 	u8 size, timeout;
=20
+	if (rtwdev->chip->ops->sdio_e=
nable_rx_agg) {
+		rtwdev->chip->ops->sdio_enable_rx_agg(rtwdev);
+		return;
+	}
+
 	switch (rtwdev->chip->id) {
+	case RTW_CHIP_TYPE_8189E:
 	case RTW_CHIP_TYPE_8723B:
 	case RTW_CHIP_TYPE_8703B:
 	case RTW_CHIP_TYPE_8821A:
@@ -991,7 +1009,8 @@ static void =
rtw_sdio_enable_interrupt(struct rtw_dev *rtwdev)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
=20
-	rtw_write32(rtwdev, REG_SDIO_HIMR, rtwsdio->irq_mask);
+	rtw_write32(rtwdev, REG_SDIO_HIMR,
+		    rtw_sdio_fixup_val(rtwdev, =
rtwsdio->irq_mask));
 }
=20
 static void rtw_sdio_disable_interrupt(struct =
rtw_dev *rtwdev)
@@ -1489,6 +1508,7 @@ static void rtw_sdio_rx_isr_8051(str=
uct rtw_dev *rtwdev)
=20
 	do {
 		rx_len =3D rtw_read16(rtwdev, =
REG_SDIO_RX0_REQ_LEN);
+		rx_len =3D rtw_sdio_fixup_val(rtwdev, rx_len);
 		if (!rx_len)
 			break;
=20
@@ -1508,7 +1528,8 @@ static void =
rtw_sdio_rx_isr_8051(struct rtw_dev *rtwdev)
 		 * rtw_rx_pkt_stat.pkt_len =
is zero or points beyond the
 		 * end of the buffer.
 		 */
-		hisr =3D rtw_read32(rtwdev, REG_SDIO_HISR);
+		hisr =3D =
rtw_sdio_fixup_val(rtwdev,
+					  rtw_read32(rtwdev, REG_SDIO_HISR));
 	} while (total_rx_bytes < SZ_64K && hisr & REG_SDIO_HISR_RX_REQUEST);
 }
=20
@@ -1547,7 +1568,7 @@ static void rtw_sdio_handle_interrupt_8051(struct=
 rtw_dev *rtwdev, u32 hisr)
 	if (rtw_is_8723bs(rtwdev))
 		hisr &=3D RTW_SDIO_HISR_CLEAR_MASK;
=20
-	rtw_write32(rtwdev, =
REG_SDIO_HISR, hisr);
+	rtw_write32(rtwdev, REG_SDIO_HISR, =
rtw_sdio_fixup_val(rtwdev, hisr));
 }
=20
 static void =
rtw_sdio_handle_interrupt_3081(struct rtw_dev *rtwdev, u32 hisr)
@@ -1599,7 +1620,7 @@ static void rtw_sdio_handle_interrupt(struct =
sdio_func *sdio_func)
=20
 	rtwsdio->irq_thread =3D current;
=20
-	hisr =3D rtw_read32(rtwdev, REG_SDIO_HISR);
+	hisr =3D =
rtw_sdio_fixup_val(rtwdev, rtw_read32(rtwdev, REG_SDIO_HISR));
 	if (hisr) {
 		if (rtw_chip_wcpu_8051(rtwdev))
 			=
rtw_sdio_handle_interrupt_8051(rtwdev, hisr);
diff --git =
a/drivers/net/wireless/realtek/rtw88/tx.c b/drivers/net/wireless/realtek/rt=
w88/tx.c
index b2d8005..32fa8d5 100644
--- a/drivers/net/wireless/realtek/r=
tw88/tx.c
+++ b/drivers/net/wireless/realtek/rtw88/tx.c
@@ -40,6 +40,11 @@ void rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
 	struct rtw_tx_desc *tx_desc =3D (struct rtw_tx_desc *)skb->data;
 	bool more_data =3D false;
=20
+	if (rtwdev->chip->ops->fill_txdesc) {
+		rtwdev->chip->ops->fill_txdesc(rtwdev, pkt_info, skb);
+		return;
+	}
+
 	if (pkt_info->qsel =3D=3D TX_DESC_QSEL_HIGH)
 		more_data =3D true;
=20
--=20
2.56.1

