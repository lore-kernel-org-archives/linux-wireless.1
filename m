Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238919;
	b=OuJauEP0hv3QXCUKjKUKAzTq2N+P0J9ErtoBITaVsavsISKtypdhfzWMkXVc02US/Mwx
	 zsNd6LxpwIlXOvGeUqm8/U4rtXeQ0Oz037+7nXq1O2OAbLtX81ejwOXjCPTi8uEHMoTRW
	 K9cxfPxGrrqS+tTo4oMOqVuiF+5PydFBR3/OdACiZ05TNqwV5P7cLU131NXjepSzhrsMz
	 qYjW8lgPEbResDijGqr1QKFJAJUQJQDLa7BgAYKdBYKTMaIU6bCoW4YdfX//m2fvvnTf2
	 IkRaX4PaExzmQDEGEpI0DuEGeoW1bQYDc1xnAtosAgfn3i5ix7aDnY+lNEH9zdYC9Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hQC9Kbye8S3O3A24P3qVMsBoHZK0TJ1iQ6uJA/RCcBY=;
	b=VQ5+uIYcapaS03asoPuXJ/A37FNILd6B8pU6EdMkIvDg1sVT3WK0tyrG7BivPQyDUXMN
	 OPHTP1fghw4ixz3QumNAT/PDkyjLWYpD64cNp/ZiySlkPdgW2CLNf4ToKamFQNb598NPx
	 OjIfwYVS6yUSx1Pl3limAnLyZAgmvtLAnzKjinZrFJIYRhW6WydGZYFqTjfqkRsfdJDgv
	 gQOko7s7QboekPpsoqhaLwBHX++xjEpMRDGdH+vPOxt4yyVHi66SUDm+mBRemKbZo6jM3
	 VVWAapLWBN31XFrVEno9u24/2HqPByeQyicqMPCjDKf+/DY7wpKqB4RDTYo1BkPR03Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jykutple;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66ED606A32C
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 19:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jykutple
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so11455881f8f.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 11:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238917; x=1796843717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQC9Kbye8S3O3A24P3qVMsBoHZK0TJ1iQ6uJA/RCcBY=;
        b=JykutpleAINJ1QeElc1kp7aFuBKhk9mpRT5o0YmAXy7zMbn4YoAW3zGE2MQleHdSuf
         p4t06XNiBisSxGcDd/oadZT1zPUJfs8Q+g+GjwuOr5Yzo7mNVHz6k6Rcl9ToqAm3KwAq
         KGNr+FmKkDZeileWE/LGowY2uX7dj+R8eAXwhsE3JUdKQOlfQV6byNK3CPvH98ipKfFq
         /jlrVTO+4pgs6Q6qfnbGgdDVp1HILPL7F27ScqHE0XSFCTyXzRSWRVF1NcNc0SvXhCc+
         YxPAyuVp5UTDC8CELvLfqKgfS8yqV91PAMrlBNIfCrCA8zrt6bT4iHWw8/g0WLz8LMI4
         MhjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238917; x=1796843717;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQC9Kbye8S3O3A24P3qVMsBoHZK0TJ1iQ6uJA/RCcBY=;
        b=aXCj1NFJ9rL3pfmbRdrOR/jLMOwlQG589FBw2wTLQZav3bYgKd0GGgzQ+wqwQGPM01
         yhlCNgmNZl5CeTjEy7BGmTOpLv9LiKH0L51BmPy+FwOGXgd2uJohF7LDcdC7vu4nHTtQ
         CW7SRRAdnHW17QwUXu1ef223QmkP+v2aPLrtOusnNRFOix3D+TTqmNIZ87340cOfO2kQ
         WC5ZoUm6Kh2VXTxhTAKSGVWd+wzWKpkn981yr6/OiXN812R6FhVLSQSAcfk7pNLT2MDI
         HVkc0MFEKG7AApwJkmPupUB6uO2BTdZDv8bxriDpMAG4/iP/E2GWwyqeOekdzMnfMAo9
         I/GQ==
X-Gm-Message-State: APuU4Z+yzOOQkeMfvieYLEaS6clXlFgrPhy85JBKp2KyEH4PkXLhuE/L
	fiaDlptzWhYcgYelc5rQij8Go14p62OO/1KCu6D6DpMaxhmIKE0Vt7rbYSsRzA==
X-Gm-Gg: AZFdTZcDwDBrximBaZor2vgUO/eEfT6GLuOF96IIkgsT8Lp7eNI1krc6rUcwJaRABVD
	6Te1fRNSMtXK6Qmfe4vs6ki3DiQiS0F51fXKJELWp3O3LppA2ZGwv48V6reytfQ3YqNXsCKmzPZ
	Wh7R2tzZoTkbSGB1PEUPjxL4tLhQnGAJVhmATMLmr6eG/HUrt+AX4Cv1smVprj99lBC6YrXGTPR
	OVPZYc1xONAsuN+TLtkrB2KMTkUKATfs3PEuz7MMbnKpQRN0Q9tLfX7IR8s8FdW6JO9N8+xhGLo
	SdotzvtxuLO/dKVXKmNlT2wEtmt64gGlx5Uz1TnQnMTlFj2Bk/4iKIxJ0Q43k+W6t/kSWafUC7x
	LKDUSNo847FWEGK/p1UySgKGb1cjmnsCrZofs1KpF1EZODVfPHasuCUmDCGKe9BT9boE7PLvF24
	aA4q/RxRv39C24pE4X8q/hNrAszV9ApXnCaWkn7PCJLL+B5gzU45m5XFaE5HEcgME1pEc1Om7s9
	NCTQECDDpRlKdh8lag8pdqu405z3OeJT7722Np5yyq8iT/AuEpJhm7FXUP1jWM1y4uRNwzb8bSc
	26XnT2hg/H13o6ySiabyxfXloRE6KYkxzsO/aPE=
X-Received: by 2002:a05:6000:2085:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4abb0c5d69cmr80006898f8f.19.1796238917099;
        Wed, 02 Dec 2026 11:15:17 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm11001933f8f.32.2026.12.02.11.15.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:15:15 -0800 (PST)
Message-ID: <d7c3fe85-c6b7-4501-ac41-c17a24f0c779@gmail.com>
Date: Wed, 2 Dec 2026 21:15:14 +0200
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
Subject: Re: [RFC PATCH rtw-next 1/4] wifi: rtw88: extend core hooks for 8189E
 and S9082C
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com>
 <010001a233725554-31812913-b728-4cd0-ae07-d01339795393-000000@email.amazonses.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <010001a233725554-31812913-b728-4cd0-ae07-d01339795393-000000@email.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01/12/2026 23:11, Alex Novak wrote:
> Add minimal chip_ops hooks and chip_info flags needed by RTL8189ES and
> SmartChip S9082C without adding per-chip quirks to shared paths:
> 
> - Add RTW_CHIP_TYPE_8189E, efuse_inverted, and fw_no_hdr in chip_info.

Are you sure the S9082C firmware has no header? Have you checked the
vendor blob?

> - Add fill_txdesc, query_rx_desc, sdio_to_bus_offset, sdio_fixup_val,
>   and sdio_enable_rx_agg hooks in chip_ops, plus NULL guards in
>   rtw_load_table() and rtw_phy_pwr_track().

What are the NULL guards for? rtw_phy_load_tables() shouldn't hit any NULL
pointers. For rtw_phy_pwr_track() just add an empty function in rtw8188e.c.

> - Add rtw_coex_supported() so chips without BT coexistence skip coex

I'm not sure you need to do that. Other chips without Bluetooth already
work. Did it cause a problem for you?

>   initialization, C2H handling, and periodic polling while keeping
>   coex->stop_dm set.
> - Export rtw_rx_fill_rx_status() for chip RX descriptor parsers.
> 
> Signed-off-by: Alex Novak <neur-alx@agentmail.to>
> ---
>  drivers/net/wireless/realtek/rtw88/coex.c  | 34 +++++++++++++++++++---
>  drivers/net/wireless/realtek/rtw88/coex.h  |  5 ++++
>  drivers/net/wireless/realtek/rtw88/efuse.c |  7 +++++
>  drivers/net/wireless/realtek/rtw88/mac.c   |  6 ++--
>  drivers/net/wireless/realtek/rtw88/main.c  |  3 ++
>  drivers/net/wireless/realtek/rtw88/main.h  | 15 ++++++++++
>  drivers/net/wireless/realtek/rtw88/phy.c   |  3 +-
>  drivers/net/wireless/realtek/rtw88/rx.c    | 13 ++++++---
>  drivers/net/wireless/realtek/rtw88/rx.h    |  4 +++
>  drivers/net/wireless/realtek/rtw88/sdio.c  | 29 +++++++++++++++---
>  drivers/net/wireless/realtek/rtw88/tx.c    |  5 ++++
>  11 files changed, 109 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/net/wireless/realtek/rtw88/coex.c b/drivers/net/wireless/realtek/rtw88/coex.c
> index 37c336d..6cc533a 100644
> --- a/drivers/net/wireless/realtek/rtw88/coex.c
> +++ b/drivers/net/wireless/realtek/rtw88/coex.c
> @@ -643,7 +643,8 @@ void rtw_coex_info_response(struct rtw_dev *rtwdev, struct sk_buff *skb)
>  	struct rtw_coex *coex = &rtwdev->coex;
>  	u8 *payload = get_payload_from_coex_resp(skb);
>  
> -	if (payload[0] != COEX_RESP_ACK_BY_WL_FW) {
> +	if (!rtw_coex_supported(rtwdev) ||
> +	    payload[0] != COEX_RESP_ACK_BY_WL_FW) {
>  		dev_kfree_skb_any(skb);
>  		return;
>  	}
> @@ -2555,7 +2556,7 @@ static void rtw_coex_run_coex(struct rtw_dev *rtwdev, u8 reason)
>  
>  	lockdep_assert_held(&rtwdev->mutex);
>  
> -	if (!test_bit(RTW_FLAG_RUNNING, rtwdev->flags))
> +	if (!rtw_coex_supported(rtwdev) || !test_bit(RTW_FLAG_RUNNING, rtwdev->flags))
>  		return;
>  
>  	coex_dm->reason = reason;
> @@ -2710,6 +2711,9 @@ static void __rtw_coex_init_hw_config(struct rtw_dev *rtwdev, bool wifi_only)
>  	struct rtw_coex *coex = &rtwdev->coex;
>  	struct rtw_coex_stat *coex_stat = &coex->stat;
>  
> +	if (!rtw_coex_supported(rtwdev))
> +		return;
> +
>  	rtw_dbg(rtwdev, RTW_DBG_COEX, "[BTCoex], %s()\n", __func__);
>  
>  	rtw_coex_init_coex_var(rtwdev);
> @@ -2765,6 +2769,9 @@ void rtw_coex_power_on_setting(struct rtw_dev *rtwdev)
>  	struct rtw_coex *coex = &rtwdev->coex;
>  	u8 table_case = 1;
>  
> +	if (!rtw_coex_supported(rtwdev))
> +		return;
> +
>  	rtw_dbg(rtwdev, RTW_DBG_COEX, "[BTCoex], %s()\n", __func__);
>  
>  	coex->stop_dm = true;
> @@ -2789,6 +2796,9 @@ EXPORT_SYMBOL(rtw_coex_power_on_setting);
>  
>  void rtw_coex_power_off_setting(struct rtw_dev *rtwdev)
>  {
> +	if (!rtw_coex_supported(rtwdev))
> +		return;
> +
>  	rtw_write16(rtwdev, REG_WIFI_BT_INFO, BIT_BT_INT_EN);
>  }
>  EXPORT_SYMBOL(rtw_coex_power_off_setting);
> @@ -3032,6 +3042,9 @@ void rtw_coex_bt_info_notify(struct rtw_dev *rtwdev, u8 *buf, u8 length)
>  	u8 i, rsp_source = 0, type;
>  	bool inq_page = false;
>  
> +	if (!rtw_coex_supported(rtwdev))
> +		return;
> +
>  	rsp_source = buf[0] & 0xf;
>  	if (rsp_source >= COEX_BTINFO_SRC_MAX)
>  		return;
> @@ -3304,6 +3317,9 @@ void rtw_coex_bt_hid_info_notify(struct rtw_dev *rtwdev, u8 *buf, u8 length)
>  	u8 sub_id = buf[2], gamehid_cnt = 0, handle, i;
>  	bool cur_game_hid_exist, complete;
>  
> +	if (!rtw_coex_supported(rtwdev))
> +		return;
> +
>  	if (!chip->wl_mimo_ps_support &&
>  	    (sub_id == COEX_BT_HIDINFO_LIST || sub_id == COEX_BT_HIDINFO_A))
>  		return;
> @@ -3392,7 +3408,8 @@ void rtw_coex_query_bt_hid_list(struct rtw_dev *rtwdev)
>  	u8 i, handle;
>  	bool complete;
>  
> -	if (!chip->wl_mimo_ps_support || coex_stat->wl_under_ips ||
> +	if (!rtw_coex_supported(rtwdev) || !chip->wl_mimo_ps_support ||
> +	    coex_stat->wl_under_ips ||
>  	    (coex_stat->wl_under_lps && !coex_stat->wl_force_lps_ctrl))
>  		return;
>  
> @@ -3425,6 +3442,9 @@ void rtw_coex_wl_fwdbginfo_notify(struct rtw_dev *rtwdev, u8 *buf, u8 length)
>  	u8 val;
>  	int i;
>  
> +	if (!rtw_coex_supported(rtwdev))
> +		return;
> +
>  	rtw_dbg(rtwdev, RTW_DBG_COEX,
>  		"[BTCoex], WiFi Fw Dbg info = %8ph (len = %d)\n",
>  		buf, length);
> @@ -3458,7 +3478,8 @@ void rtw_coex_wl_status_check(struct rtw_dev *rtwdev)
>  {
>  	struct rtw_coex_stat *coex_stat = &rtwdev->coex.stat;
>  
> -	if ((coex_stat->wl_under_lps && !coex_stat->wl_force_lps_ctrl) ||
> +	if (!rtw_coex_supported(rtwdev) ||
> +	    (coex_stat->wl_under_lps && !coex_stat->wl_force_lps_ctrl) ||
>  	    coex_stat->wl_under_ips)
>  		return;
>  
> @@ -3951,6 +3972,11 @@ void rtw_coex_display_coex_info(struct rtw_dev *rtwdev, struct seq_file *m)
>  	u32 lte_coex = 0, bt_coex = 0;
>  	int i;
>  
> +	if (!rtw_coex_supported(rtwdev)) {
> +		seq_puts(m, "BT coex not supported\n");
> +		return;
> +	}
> +
>  	score_board_BW = rtw_coex_read_scbd(rtwdev);
>  	score_board_WB = coex_stat->score_board;
>  	wl_reg_6c0 = rtw_read32(rtwdev, REG_BT_COEX_TABLE0);
> diff --git a/drivers/net/wireless/realtek/rtw88/coex.h b/drivers/net/wireless/realtek/rtw88/coex.h
> index c398be8..431933c 100644
> --- a/drivers/net/wireless/realtek/rtw88/coex.h
> +++ b/drivers/net/wireless/realtek/rtw88/coex.h
> @@ -325,6 +325,11 @@ struct coex_rf_para {
>  	u8 bt_lna_lvl;
>  };
>  
> +static inline bool rtw_coex_supported(struct rtw_dev *rtwdev)
> +{
> +	return !!rtwdev->chip->ops->coex_set_init;
> +}
> +
>  static inline void rtw_coex_set_init(struct rtw_dev *rtwdev)
>  {
>  	const struct rtw_chip_info *chip = rtwdev->chip;
> diff --git a/drivers/net/wireless/realtek/rtw88/efuse.c b/drivers/net/wireless/realtek/rtw88/efuse.c
> index 15c5720..90a010e 100644
> --- a/drivers/net/wireless/realtek/rtw88/efuse.c
> +++ b/drivers/net/wireless/realtek/rtw88/efuse.c
> @@ -166,6 +166,13 @@ int rtw_parse_efuse_map(struct rtw_dev *rtwdev)
>  		goto out_free;
>  	}
>  
> +	if (chip->efuse_inverted) {
> +		u32 i;
> +
> +		for (i = 0; i < phy_size; i++)
> +			phy_map[i] = ~phy_map[i];
> +	}
> +
>  	memset(log_map, 0xff, log_size);
>  	ret = rtw_dump_logical_efuse_map(rtwdev, phy_map, log_map);
>  	if (ret) {
> diff --git a/drivers/net/wireless/realtek/rtw88/mac.c b/drivers/net/wireless/realtek/rtw88/mac.c
> index eaa928b..511e0b5 100644
> --- a/drivers/net/wireless/realtek/rtw88/mac.c
> +++ b/drivers/net/wireless/realtek/rtw88/mac.c
> @@ -896,8 +896,10 @@ download_firmware_legacy(struct rtw_dev *rtwdev, const u8 *data, u32 size)
>  	u32 total_page;
>  	u32 last_page_size;
>  
> -	data += sizeof(struct rtw_fw_hdr_legacy);
> -	size -= sizeof(struct rtw_fw_hdr_legacy);
> +	if (!rtwdev->chip->fw_no_hdr) {
> +		data += sizeof(struct rtw_fw_hdr_legacy);
> +		size -= sizeof(struct rtw_fw_hdr_legacy);
> +	}
>  
>  	total_page = size >> DLFW_PAGE_SIZE_SHIFT_LEGACY;
>  	last_page_size = size & (DLFW_PAGE_SIZE_LEGACY - 1);
> diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
> index 19b5c6f..5726f98 100644
> --- a/drivers/net/wireless/realtek/rtw88/main.c
> +++ b/drivers/net/wireless/realtek/rtw88/main.c
> @@ -1793,6 +1793,8 @@ static void __update_firmware_info_legacy(struct rtw_dev *rtwdev,
>  				(struct rtw_fw_hdr_legacy *)fw->firmware->data;
>  
>  	fw->h2c_version = 0;
> +	if (rtwdev->chip->fw_no_hdr)
> +		return;
>  	fw->version = le16_to_cpu(legacy->version);
>  	fw->sub_version = legacy->subversion1;
>  	fw->sub_index = legacy->subversion2;
> @@ -2191,6 +2193,7 @@ int rtw_core_init(struct rtw_dev *rtwdev)
>  	mutex_init(&rtwdev->hal.tx_power_mutex);
>  
>  	init_waitqueue_head(&rtwdev->coex.wait);
> +	coex->stop_dm = !rtw_coex_supported(rtwdev);
>  	init_completion(&rtwdev->lps_leave_check);
>  	init_completion(&rtwdev->fw_scan_density);
>  
> diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
> index 1401eff..5adeea6 100644
> --- a/drivers/net/wireless/realtek/rtw88/main.h
> +++ b/drivers/net/wireless/realtek/rtw88/main.h
> @@ -198,6 +198,7 @@ enum rtw_chip_type {
>  	RTW_CHIP_TYPE_8821A,
>  	RTW_CHIP_TYPE_8812A,
>  	RTW_CHIP_TYPE_8814A,
> +	RTW_CHIP_TYPE_8189E,
>  };
>  
>  enum rtw_tx_queue_type {
> @@ -912,10 +913,19 @@ struct rtw_chip_ops {
>  	void (*config_txrx_mode)(struct rtw_dev *rtwdev, u8 tx_path,
>  				 u8 rx_path, bool is_tx2_path);
>  	void (*led_set)(struct led_classdev *led, enum led_brightness brightness);
> +	void (*fill_txdesc)(struct rtw_dev *rtwdev,
> +			    struct rtw_tx_pkt_info *pkt_info,
> +			    struct sk_buff *skb);
> +	int (*query_rx_desc)(struct rtw_dev *rtwdev, void *rx_desc8,
> +			     struct rtw_rx_pkt_stat *pkt_stat,
> +			     struct ieee80211_rx_status *rx_status);
>  	/* for USB/SDIO only */
>  	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
>  				     struct rtw_tx_pkt_info *pkt_info,
>  				     u8 *txdesc);
> +	u32 (*sdio_to_bus_offset)(struct rtw_dev *rtwdev, u32 addr);
> +	u32 (*sdio_fixup_val)(u32 val);
> +	void (*sdio_enable_rx_agg)(struct rtw_dev *rtwdev);
>  
>  	/* for coex */
>  	void (*coex_set_init)(struct rtw_dev *rtwdev);
> @@ -1110,6 +1120,9 @@ struct rtw_table {
>  static inline void rtw_load_table(struct rtw_dev *rtwdev,
>  				  const struct rtw_table *tbl)
>  {
> +	if (!tbl)
> +		return;
> +
>  	(*tbl->parse)(rtwdev, tbl);
>  }
>  
> @@ -1251,6 +1264,8 @@ struct rtw_chip_info {
>  	bool path_div_supported;
>  	bool ht_supported;
>  	bool vht_supported;
> +	bool efuse_inverted;
> +	bool fw_no_hdr;
>  	u8 lps_deep_mode_supported;
>  
>  	/* init values */
> diff --git a/drivers/net/wireless/realtek/rtw88/phy.c b/drivers/net/wireless/realtek/rtw88/phy.c
> index e2515a6..8588061 100644
> --- a/drivers/net/wireless/realtek/rtw88/phy.c
> +++ b/drivers/net/wireless/realtek/rtw88/phy.c
> @@ -852,7 +852,8 @@ EXPORT_SYMBOL(rtw_phy_cck_pd_set);
>  
>  static void rtw_phy_pwr_track(struct rtw_dev *rtwdev)
>  {
> -	rtwdev->chip->ops->pwr_track(rtwdev);
> +	if (rtwdev->chip->ops->pwr_track)
> +		rtwdev->chip->ops->pwr_track(rtwdev);
>  }
>  
>  static void rtw_phy_ra_track(struct rtw_dev *rtwdev)
> diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
> index fde21c8..75c8503 100644
> --- a/drivers/net/wireless/realtek/rtw88/rx.c
> +++ b/drivers/net/wireless/realtek/rtw88/rx.c
> @@ -194,10 +194,10 @@ void rtw_update_rx_freq_from_ie(struct rtw_dev *rtwdev, struct sk_buff *skb,
>  }
>  EXPORT_SYMBOL(rtw_update_rx_freq_from_ie);
>  
> -static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
> -				  struct rtw_rx_pkt_stat *pkt_stat,
> -				  struct ieee80211_hdr *hdr,
> -				  struct ieee80211_rx_status *rx_status)
> +void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
> +			   struct rtw_rx_pkt_stat *pkt_stat,
> +			   struct ieee80211_hdr *hdr,
> +			   struct ieee80211_rx_status *rx_status)
>  {
>  	struct ieee80211_hw *hw = rtwdev->hw;
>  	u8 path;
> @@ -263,6 +263,7 @@ static void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
>  		rtw_dbg(rtwdev, RTW_DBG_RX, "zero length packet");
>  	}
>  }
> +EXPORT_SYMBOL(rtw_rx_fill_rx_status);
>  
>  int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
>  			 struct rtw_rx_pkt_stat *pkt_stat,
> @@ -274,6 +275,10 @@ int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
>  	u32 enc_type, swdec;
>  	void *phy_status;
>  
> +	if (rtwdev->chip->ops->query_rx_desc)
> +		return rtwdev->chip->ops->query_rx_desc(rtwdev, rx_desc8,
> +							pkt_stat, rx_status);
> +

Just initialise rtwdev->chip->ops->query_rx_desc for all the chips
instead of adding this if.

You have the same pattern in some other places too.

>  	memset(pkt_stat, 0, sizeof(*pkt_stat));
>  
>  	pkt_stat->pkt_len = le32_get_bits(rx_desc->w0, RTW_RX_DESC_W0_PKT_LEN);
> diff --git a/drivers/net/wireless/realtek/rtw88/rx.h b/drivers/net/wireless/realtek/rtw88/rx.h
> index 74359f6..6633f04 100644
> --- a/drivers/net/wireless/realtek/rtw88/rx.h
> +++ b/drivers/net/wireless/realtek/rtw88/rx.h
> @@ -45,6 +45,10 @@ struct rtw_rx_desc {
>  
>  void rtw_rx_stats(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
>  		  struct sk_buff *skb);
> +void rtw_rx_fill_rx_status(struct rtw_dev *rtwdev,
> +			   struct rtw_rx_pkt_stat *pkt_stat,
> +			   struct ieee80211_hdr *hdr,
> +			   struct ieee80211_rx_status *rx_status);
>  int rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
>  			 struct rtw_rx_pkt_stat *pkt_stat,
>  			 struct ieee80211_rx_status *rx_status);
> diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
> index 82d7de4..1324226 100644
> --- a/drivers/net/wireless/realtek/rtw88/sdio.c
> +++ b/drivers/net/wireless/realtek/rtw88/sdio.c
> @@ -38,8 +38,19 @@ static bool rtw_sdio_bus_claim_needed(struct rtw_sdio *rtwsdio)
>  	       rtwsdio->irq_thread != current;
>  }
>  
> +static u32 rtw_sdio_fixup_val(struct rtw_dev *rtwdev, u32 val)
> +{
> +	if (rtwdev->chip->ops->sdio_fixup_val)
> +		return rtwdev->chip->ops->sdio_fixup_val(val);
> +
> +	return val;
> +}
> +
>  static u32 rtw_sdio_to_bus_offset(struct rtw_dev *rtwdev, u32 addr)
>  {
> +	if (rtwdev->chip->ops->sdio_to_bus_offset)
> +		return rtwdev->chip->ops->sdio_to_bus_offset(rtwdev, addr);
> +
>  	switch (addr & RTW_SDIO_BUS_MSK) {
>  	case WLAN_IOREG_OFFSET:
>  		addr &= WLAN_IOREG_REG_MSK;
> @@ -700,6 +711,7 @@ static int rtw_sdio_check_free_txpg(struct rtw_dev *rtwdev, u8 queue,
>  		u32 free_txpg;
>  
>  		free_txpg = rtw_sdio_read32(rtwdev, REG_SDIO_FREE_TXPG);
> +		free_txpg = rtw_sdio_fixup_val(rtwdev, free_txpg);
>  
>  		switch (queue) {
>  		case RTW_TX_QUEUE_BCN:
> @@ -954,7 +966,13 @@ static void rtw_sdio_enable_rx_aggregation(struct rtw_dev *rtwdev)
>  {
>  	u8 size, timeout;
>  
> +	if (rtwdev->chip->ops->sdio_enable_rx_agg) {
> +		rtwdev->chip->ops->sdio_enable_rx_agg(rtwdev);
> +		return;
> +	}
> +
>  	switch (rtwdev->chip->id) {
> +	case RTW_CHIP_TYPE_8189E:
>  	case RTW_CHIP_TYPE_8723B:
>  	case RTW_CHIP_TYPE_8703B:
>  	case RTW_CHIP_TYPE_8821A:
> @@ -991,7 +1009,8 @@ static void rtw_sdio_enable_interrupt(struct rtw_dev *rtwdev)
>  {
>  	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
>  
> -	rtw_write32(rtwdev, REG_SDIO_HIMR, rtwsdio->irq_mask);
> +	rtw_write32(rtwdev, REG_SDIO_HIMR,
> +		    rtw_sdio_fixup_val(rtwdev, rtwsdio->irq_mask));
>  }
>  
>  static void rtw_sdio_disable_interrupt(struct rtw_dev *rtwdev)
> @@ -1489,6 +1508,7 @@ static void rtw_sdio_rx_isr_8051(struct rtw_dev *rtwdev)
>  
>  	do {
>  		rx_len = rtw_read16(rtwdev, REG_SDIO_RX0_REQ_LEN);
> +		rx_len = rtw_sdio_fixup_val(rtwdev, rx_len);
>  		if (!rx_len)
>  			break;
>  
> @@ -1508,7 +1528,8 @@ static void rtw_sdio_rx_isr_8051(struct rtw_dev *rtwdev)
>  		 * rtw_rx_pkt_stat.pkt_len is zero or points beyond the
>  		 * end of the buffer.
>  		 */
> -		hisr = rtw_read32(rtwdev, REG_SDIO_HISR);
> +		hisr = rtw_sdio_fixup_val(rtwdev,
> +					  rtw_read32(rtwdev, REG_SDIO_HISR));
>  	} while (total_rx_bytes < SZ_64K && hisr & REG_SDIO_HISR_RX_REQUEST);
>  }
>  
> @@ -1547,7 +1568,7 @@ static void rtw_sdio_handle_interrupt_8051(struct rtw_dev *rtwdev, u32 hisr)
>  	if (rtw_is_8723bs(rtwdev))
>  		hisr &= RTW_SDIO_HISR_CLEAR_MASK;
>  
> -	rtw_write32(rtwdev, REG_SDIO_HISR, hisr);
> +	rtw_write32(rtwdev, REG_SDIO_HISR, rtw_sdio_fixup_val(rtwdev, hisr));
>  }
>  
>  static void rtw_sdio_handle_interrupt_3081(struct rtw_dev *rtwdev, u32 hisr)
> @@ -1599,7 +1620,7 @@ static void rtw_sdio_handle_interrupt(struct sdio_func *sdio_func)
>  
>  	rtwsdio->irq_thread = current;
>  
> -	hisr = rtw_read32(rtwdev, REG_SDIO_HISR);
> +	hisr = rtw_sdio_fixup_val(rtwdev, rtw_read32(rtwdev, REG_SDIO_HISR));
>  	if (hisr) {
>  		if (rtw_chip_wcpu_8051(rtwdev))
>  			rtw_sdio_handle_interrupt_8051(rtwdev, hisr);
> diff --git a/drivers/net/wireless/realtek/rtw88/tx.c b/drivers/net/wireless/realtek/rtw88/tx.c
> index b2d8005..32fa8d5 100644
> --- a/drivers/net/wireless/realtek/rtw88/tx.c
> +++ b/drivers/net/wireless/realtek/rtw88/tx.c
> @@ -40,6 +40,11 @@ void rtw_tx_fill_tx_desc(struct rtw_dev *rtwdev,
>  	struct rtw_tx_desc *tx_desc = (struct rtw_tx_desc *)skb->data;
>  	bool more_data = false;
>  
> +	if (rtwdev->chip->ops->fill_txdesc) {
> +		rtwdev->chip->ops->fill_txdesc(rtwdev, pkt_info, skb);
> +		return;
> +	}
> +
>  	if (pkt_info->qsel == TX_DESC_QSEL_HIGH)
>  		more_data = true;
>  

