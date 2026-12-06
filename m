Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556949;
	b=JmkxHssSh6qxW77G3qB6RRl6WAnIsIqkcy3YMqOHG45dMGsyCxKZF1LQzd42cWQTdGcF
	 +jIOk9P5hkw2sgsY1bkzpV2ZHMLKGQtbJgVgEQLDHM5X4X8jor1dQ6t7fpxmxK+LXYu7d
	 0J1t57S3fQVQ7p6KLBFfbEO6U58EocKPfRpB4jQ5dRHgd/wlF/RxnuNvR//rgwbFUYZvu
	 AflbqYl5lRBBXiL8a6VYIv4W6+ZJH+9Tw4jKkfjKNgSHFEfCbel8jE7ktzUMM91VtrwNK
	 6ZKIeHwchVrQnKKTX2SD/znN7vI/azDzwidQ80fBOmpffDuqLGiOzSf1EAfrNxZMgaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556949;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=N7or4/NC0mNbCZoxKcHiusSpBYB7oGKt4oRRA30Uuu8=;
	b=K+5W1WdLokJZsussWk/x1ysnFocPEVHmhZHu6OsY0Ohh73Vk/hlbfQu1qTbb0QbUcRIi
	 Xy676uS6jKDEI4Ew56V11AjFn6M47TVQLwZxYHkNSYfGHgV1UsXFm2xLbo5T2jY4U41OH
	 icK8zEAmfHv/+a+vIPOVpxolqSH4vkzd0iLttCDDMVUmvHnsc+e5LSlW+KVMWa3FWwjWt
	 wKs8uxuNc4ue1MDPuqwmLI0d+dZrpzQPNw/L0kJuSa8Vb2H7X40AIiu46OXRB25k7kUWy
	 kq9qmqlIgJ/wh2BIBfHH9BmTYwbcFUYTvhmYFVI7px2eb8Kct+Sax0NphHHyn/+Hwcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=BlYRyYMo;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=sgPUgHKU;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25D5606A33C
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25D5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=BlYRyYMo;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=sgPUgHKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796556948;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=2JJTJEXfWT/TvujUSmyNgPqpr82CsIA6z9IkmWhhYuU=;
	b=BlYRyYMoz6hWlvMap/0D3ZdQvnfKXo1cnZbvIEE6QcqnEqhRvPDGOWde82P5hB+w
	yYk3h+MSHmDirUHlpM5oLSQgHMB9L+c2umYhcsZ0hqQqlCR71oPPujEZ49qC3/JmIQ/
	VnL3GO+FofLr98UhmkJcDqLARrggbtRa4XznNMPZUQprfWZ2d6Jon1gNagd+qI0dOAd
	cw5wKk//hDZy9Bo99R3p4NPqm4njwAoYa/FuuP6In9VGPa8u/HCZqOB5oRem/pRAEkL
	1JE/wT/qym/yApigvMapjDVfqwHof3GaD6o4T6dDFwNuUIJJmN+cJHotn0liaZ/aRww
	9XqIk+SzhA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796556948;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=2JJTJEXfWT/TvujUSmyNgPqpr82CsIA6z9IkmWhhYuU=;
	b=sgPUgHKUYSalmnQqNE0NyYp9RNNNn84T1B7/tjarYsXHG2lxvbbB9ohaiU/J27uu
	+NoaqUNzE259Pax/6tIAi+Ly2w5TwSSRbkwKIB3H8UMVAiTI1C0UP2iK6pjWnaYzJ34
	L1KTri8ALfc8SCqBQ4d7EmdrBle+vLw//m9oy+ac=
Message-ID: <010001a24b238411-80ca213d-2059-4129-933e-7fdd90dd7fcf-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v1 1/8] wifi: rtw88: guard BT coexistence paths
 for chips without coex
Content-Transfer-Encoding: quoted-printable
Date: Sun, 6 Dec 2026 11:35:48 +0000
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
X-SES-Outgoing: 2026.12.06-24.110.104.197

Add rtw_coex_supported() based on chip_ops->coex_set_init and skip coex
hardware programming, notifications, and debugfs readout when a chip has
no BT coexistence support. Also initialize coex->stop_dm for such chips.

Unlike rtw8812a and rtw8814a, which define empty coex_cfg_* stubs and
still perform generic coex register accesses (such as REG_WIFI_BT_INFO
and REG_BT_COEX_TABLE*), gating via rtw_coex_supported() allows BT-less
chips to leave all coex ops NULL and avoid unnecessary coex I/O.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/coex.c | 34 ++++++++++++++++++++---
 drivers/net/wireless/realtek/rtw88/coex.h |  5 ++++
 drivers/net/wireless/realtek/rtw88/main.c |  1 +
 3 files changed, 36 =
insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rt=
w88/coex.c b/drivers/net/wireless/realtek/rtw88/coex.c
index 37c336de..6cc533a9 100644
--- a/drivers/net/wireless/realtek/rtw88/co=
ex.c
+++ b/drivers/net/wireless/realtek/rtw88/coex.c
@@ -643,7 +643,8 @@ void rtw_coex_info_response(struct rtw_dev *rtwdev, =
struct sk_buff *skb)
 	struct rtw_coex *coex =3D &rtwdev->coex;
 	u8 *payload =3D get_payload_from_coex_resp(skb);
=20
-	if (payload[0] !=3D COEX_RESP_ACK_BY_WL_FW) {
+	if (!=
rtw_coex_supported(rtwdev) ||
+	    payload[0] !=3D COEX_RESP_ACK_BY_WL_FW)=
 {
 		dev_kfree_skb_any(skb);
 		return;
 	}
@@ -2555,7 +2556,7 @@ static =
void rtw_coex_run_coex(struct rtw_dev *rtwdev, u8 reason)
=20
 	lockdep_assert_held(&rtwdev->mutex);
=20
-	if (!test_bit(RTW_FLAG_RUNNING=
, rtwdev->flags))
+	if (!rtw_coex_supported(rtwdev) || !=
test_bit(RTW_FLAG_RUNNING, rtwdev->flags))
 		return;
=20
 	coex_dm->reason =3D reason;
@@ -2710,6 +2711,9 @@ static void =
__rtw_coex_init_hw_config(struct rtw_dev *rtwdev, bool wifi_only)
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
index c398be83..431933cb 100644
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
diff --git a/drivers/net/wireless/realtek/rtw88/mai=
n.c b/drivers/net/wireless/realtek/rtw88/main.c
index 19b5c6f5..c69fa740 =
100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -2191,6 +2191,7 @@ int =
rtw_core_init(struct rtw_dev *rtwdev)
 	mutex_init(&rtwdev->hal.=
tx_power_mutex);
=20
 	init_waitqueue_head(&rtwdev->coex.wait);
+	coex->stop_dm =3D !rtw_coex_supported(rtwdev);
 	init_completion(&rtwdev-=
>lps_leave_check);
 	init_completion(&rtwdev->fw_scan_density);
=20
--=20
2.56.1


