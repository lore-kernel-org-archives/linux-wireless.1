Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202526;
	b=Pld/lSrwTS6skBBjq+h6SBSYwBnzJ5JZl8gMDnaarhJwwvFRddA6Qps+8IU4EAIjwOrd
	 2B61soc1ka5xh6zURvMpxedRhdBax91QzSHPk4tCdxzX7FvrfATLVfK6BEXjkQ5dUyFpF
	 imlzwzG7W056Uf1YFEp47Srp0Lu9UOb6Z8leOypA1TH6fmTiS7Nv+59sVLt6rWLN2dS8u
	 N8x1HKvDIitn0X5ZLKKl8kOAtyG1VyhhKd1PiySyl7y+FjvbAm5LF0TKgI2g7G/AzRxJo
	 j4BsB8EsiaSaYuLblXsyIWXMZ4C/kKXDnqDgYvPAPMQNJaA9ILwxsEaDtrI0pcTN1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202526;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=CF6GoiklbkEW14woOh9q+3YyN6U54m9NtHOskqIR6t4=;
	b=EW04ZDTtymenfun9gIfuMtpHvTX2+zz5eyu2XFxqOzkMdNlf8EFNNrr1rqEVPWHz79cW
	 bEpOgRGcudpLJTpFlI8QR94p4gI18bL6t/BIXF6xdhsB3xwpWKIYuYlpbrKjZS7Rs07DT
	 scXhluYBfKo2n9382jc/Hjt8ABshAV0F5EubB4G7Vh1hfOfan/OOuQDOtd3J27nE6+IxL
	 MzkumMO8X/MD95q7/sIz0f6VGYrNXr4645GVjhdyJD7luFWhEcGOu6V+tlnCpeyNwZJi3
	 9Gq+0mWZI7xJgIPH5OBGr4GLkFZKVroF6UB2y9WOpP4xDgvveWOVRDQCzZAh9t0y0Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=eFO3DMsi;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03CB606A323
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03CB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=eFO3DMsi
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B298fI82833249, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796202521; bh=CF6GoiklbkEW14woOh9q+3YyN6U54m9NtHOskqIR6t4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=eFO3DMsisRCTAzUxD5Eq2i2xP0REntVzxDXxIzJ8FC5BoeTGolU/B6s8MMMmofiyf
	 CGkcl1nnnpLnur27M18QhAL+yrxqbwSs3tcJSGb4ofqbi2nG9EXDQ+/UzXuD9R4BLG
	 xQQTPtQU/kIkswW5axvCfNqYHdfI1WR8pFA6KhYw+zIysLmI6xo/m3Lf0Vgf0bNy27
	 QlBI9c5BJppOblOU9bzfGpQ7+Z76i1vLbnI9d73Ceq2xiOsgNmZWkccYuFKhcVtoyR
	 aMFEkR+ie0/aW0h/TznQD/tuJtTndeOvAL8+f84oCRIFHvbxl1VuUS6GuJ/TWhzc0q
	 t2K8/ITPeAmrw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B298fI82833249
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 17:08:41 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 17:08:41 +0800
Received: from RTKEXHMBS03.realtek.com.tw (10.21.1.53) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 17:08:41 +0800
Received: from RTKEXHMBS03.realtek.com.tw ([fe80::1920:edfe:5bbf:bb01]) by
 RTKEXHMBS03.realtek.com.tw ([fe80::1920:edfe:5bbf:bb01%9]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 17:08:41 +0800
From: Zong-Zhe Yang <kevin_yang@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 2/2] wifi: rtw89: allow AP mode on 6 GHz
Thread-Topic: [PATCH rtw-next 2/2] wifi: rtw89: allow AP mode on 6 GHz
Thread-Index: AQHdf/pDYAcGMbvVd0yehgFIRy1gfbdJcZdw
Date: Wed, 2 Dec 2026 09:08:41 +0000
Message-ID: <ff6c7422b44d4b2eaab4b558c00d5b61@realtek.com>
References: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
 <20261129120744.88178-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261129120744.88178-3-pepe.schlehofer@gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Josef Schlehofer <pepe.schlehofer@gmail.com> wrote:
>=20
> Since commit f6baa1d3d570 ("wifi: rtw89: process regulatory for 6 GHz
> power type") rtw89 refuses to start an AP on 6 GHz. The 6 GHz power
> type follows the AP that a station connects to, and nothing selects one
> for an AP of its own.
>=20
> mac80211 sets no power type for an AP. Read it from the HE operation
> element of the beacon instead, as cfg80211 does for its regulatory
> checks. Allow LPI and VLP when the AP starts, and refuse other power
> types. Recalculate the 6 GHz power type when the AP starts, stops,
> changes its beacon or leaves 6 GHz, and undo it when starting the AP
> fails. If a later beacon has a power type that cannot be used, fall
> back to the default power type.
>=20
> Keep refusing a P2P GO on 6 GHz. rtw89 has no HE capabilities for P2P
> interfaces, and 6 GHz needs HE.
>=20
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---
>  drivers/net/wireless/realtek/rtw89/core.h     |   1 +
>  drivers/net/wireless/realtek/rtw89/mac80211.c | 119 ++++++++++++++++--
>  drivers/net/wireless/realtek/rtw89/regd.c     |  10 +-
>  3 files changed, 120 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/net/wireless/realtek/rtw89/core.h
> b/drivers/net/wireless/realtek/rtw89/core.h
> index 8425bd0b3b8..a46ba36abd9 100644
> --- a/drivers/net/wireless/realtek/rtw89/core.h
> +++ b/drivers/net/wireless/realtek/rtw89/core.h
> @@ -4872,6 +4872,7 @@ struct rtw89_vif_link {
>         enum rtw89_chanctx_idx chanctx_idx;
>         enum rtw89_reg_6ghz_power reg_6ghz_power;
>         struct rtw89_reg_6ghz_tpe reg_6ghz_tpe;
> +       enum ieee80211_ap_reg_power ap_reg_power;

Could you reuse reg_6ghz_power for AP mode ?

>=20
>         u8 mac_id;
>         u8 port;
> diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c
> b/drivers/net/wireless/realtek/rtw89/mac80211.c
> index 98f4b5c98f6..44365cb7bb2 100644
> --- a/drivers/net/wireless/realtek/rtw89/mac80211.c
> +++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
> @@ -150,6 +150,7 @@ static int __rtw89_ops_add_iface_link(struct
> rtw89_dev *rtwdev,
>         rtwvif_link->chanctx_assigned =3D false;
>         rtwvif_link->chanctx_idx =3D RTW89_CHANCTX_0;
>         rtwvif_link->reg_6ghz_power =3D RTW89_REG_6GHZ_POWER_DFLT;
> +       rtwvif_link->ap_reg_power =3D IEEE80211_REG_UNSET_AP;
>         rtwvif_link->rand_tsf_done =3D false;
>         rtwvif_link->detect_bcn_count =3D 0;
>         rtwvif_link->last_sync_bcn_tsf =3D 0;
> @@ -771,6 +772,83 @@ static void rtw89_ops_vif_cfg_changed(struct
> ieee80211_hw *hw,
>         }
>  }
>=20
> +/* mac80211 sets no 6 GHz power type for an AP, read it from the beacon =
*/
> +static enum ieee80211_ap_reg_power
> +rtw89_ap_6ghz_power_type(struct rtw89_dev *rtwdev,
> +                        struct rtw89_vif_link *rtwvif_link)
> +{
> +       const size_t ies_offset =3D offsetof(struct ieee80211_mgmt,
> u.beacon.variable);
> +       enum ieee80211_ap_reg_power power_type =3D
> IEEE80211_REG_UNSET_AP;
> +       struct ieee80211_vif *vif =3D rtwvif_link_to_vif(rtwvif_link);
> +       const struct ieee80211_he_6ghz_oper *he_6ghz_oper;
> +       const struct ieee80211_he_operation *he_oper;
> +       const struct element *elem;
> +       struct sk_buff *skb;
> +
> +       skb =3D ieee80211_beacon_get_template(rtwdev->hw, vif, NULL,
> +                                           rtwvif_link->link_id);
> +       if (!skb)
> +               return IEEE80211_REG_UNSET_AP;
> +
> +       if (skb->len < ies_offset)
> +               goto out;
> +
> +       elem =3D cfg80211_find_ext_elem(WLAN_EID_EXT_HE_OPERATION,
> +                                     skb->data + ies_offset,
> +                                     skb->len - ies_offset);
> +       if (!elem || elem->datalen < sizeof(*he_oper) + 1 ||
> +           elem->datalen < ieee80211_he_oper_size(elem->data + 1))
> +               goto out;
> +
> +       he_oper =3D (const void *)&elem->data[1];
> +       he_6ghz_oper =3D ieee80211_he_6ghz_oper(he_oper);
> +       if (!he_6ghz_oper)
> +               goto out;
> +
> +       power_type =3D cfg80211_6ghz_power_type(he_6ghz_oper->control,
> 0);
> +
> +       /* only LPI and VLP are supported for an AP */
> +       if (power_type !=3D IEEE80211_REG_LPI_AP &&
> +           power_type !=3D IEEE80211_REG_VLP_AP)
> +               power_type =3D IEEE80211_REG_UNSET_AP;
> +
> +out:
> +       dev_kfree_skb_any(skb);
> +       return power_type;
> +}
> +
> +static void rtw89_ap_6ghz_power_update(struct rtw89_dev *rtwdev,
> +                                      struct rtw89_vif_link
> *rtwvif_link)
> +{
> +       struct ieee80211_vif *vif =3D rtwvif_link_to_vif(rtwvif_link);
> +       enum ieee80211_ap_reg_power power_type;
> +       const struct rtw89_chan *chan;
> +
> +       if (vif->type !=3D NL80211_IFTYPE_AP || vif->p2p)
> +               return;
> +
> +       chan =3D rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
> +       if (chan->band_type !=3D RTW89_BAND_6G) {
> +               /* the AP may have left 6 GHz with a channel switch */
> +               if (rtwvif_link->ap_reg_power !=3D
> IEEE80211_REG_UNSET_AP) {
> +                       rtwvif_link->ap_reg_power =3D
> IEEE80211_REG_UNSET_AP;
> +                       rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link,
> false);
> +               }
> +               return;
> +       }
> +
> +       power_type =3D rtw89_ap_6ghz_power_type(rtwdev, rtwvif_link);
> +       if (power_type =3D=3D rtwvif_link->ap_reg_power)
> +               return;
> +
> +       rtwvif_link->ap_reg_power =3D power_type;
> +       if (rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true)) {
> +               /* fall back to the default power type, retry on the next
> beacon */
> +               rtwvif_link->ap_reg_power =3D IEEE80211_REG_UNSET_AP;
> +               rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
> +       }
> +}
> +

Handle the AP mode things in rtw89_reg_6ghz_recalc().
See below.

>  static void rtw89_ops_link_info_changed(struct ieee80211_hw *hw,
>                                         struct ieee80211_vif *vif,
>                                         struct ieee80211_bss_conf
> *conf,
> @@ -799,8 +877,10 @@ static void rtw89_ops_link_info_changed(struct
> ieee80211_hw *hw,
>                 WRITE_ONCE(rtwvif_link->sync_bcn_tsf, 0);
>         }
>=20
> -       if (changed & BSS_CHANGED_BEACON)
> +       if (changed & BSS_CHANGED_BEACON) {
> +               rtw89_ap_6ghz_power_update(rtwdev, rtwvif_link);
>                 rtw89_chip_h2c_update_beacon(rtwdev, rtwvif_link);
> +       }
>=20
>         if (changed & BSS_CHANGED_ERP_SLOT)
>                 rtw89_conf_tx(rtwdev, rtwvif_link);
> @@ -841,43 +921,56 @@ static int rtw89_ops_start_ap(struct ieee80211_hw
> *hw,
>                 return -ENOLINK;
>         }
>=20
> +       rtwvif_link->ap_reg_power =3D IEEE80211_REG_UNSET_AP;
> +
>         chan =3D rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
> -       if (chan->band_type =3D=3D RTW89_BAND_6G)
> -               return -EOPNOTSUPP;
> +       if (chan->band_type =3D=3D RTW89_BAND_6G) {
> +               if (vif->p2p)
> +                       return -EOPNOTSUPP;

Given that our p2p has no he cap, would this case really happen ?

> +
> +               rtwvif_link->ap_reg_power =3D
> rtw89_ap_6ghz_power_type(rtwdev, rtwvif_link);
> +               if (rtwvif_link->ap_reg_power =3D=3D
> IEEE80211_REG_UNSET_AP)
> +                       return -EOPNOTSUPP;
> +       }
>=20
>         if (rtwdev->scanning)
>                 rtw89_hw_scan_abort(rtwdev,
> rtwdev->scan_info.scanning_vif);
>=20
> +       /* must do rtw89_reg_6ghz_recalc() before rfk channel */
> +       ret =3D rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true);
> +       if (ret)
> +               goto err;
> +
>         ether_addr_copy(rtwvif_link->bssid, link_conf->bssid);
>         rtw89_cam_bssid_changed(rtwdev, rtwvif_link);
>         ret =3D rtw89_mac_port_update(rtwdev, rtwvif_link);
>         if (ret) {
>                 rtw89_warn(rtwdev, "failed to update mac port\n");
> -               return ret;
> +               goto err;
>         }
>=20
>         ret =3D rtw89_chip_h2c_assoc_cmac_tbl(rtwdev, rtwvif_link, NULL);
>         if (ret) {
>                 rtw89_warn(rtwdev, "failed to send h2c cmac table\n");
> -               return ret;
> +               goto err;
>         }
>=20
>         ret =3D rtw89_fw_h2c_role_maintain(rtwdev, rtwvif_link, NULL,
> RTW89_ROLE_TYPE_CHANGE);
>         if (ret) {
>                 rtw89_warn(rtwdev, "failed to send h2c role info\n");
> -               return ret;
> +               goto err;
>         }
>=20
>         ret =3D rtw89_fw_h2c_join_info(rtwdev, rtwvif_link, NULL, true);
>         if (ret) {
>                 rtw89_warn(rtwdev, "failed to send h2c join info\n");
> -               return ret;
> +               goto err;
>         }
>=20
>         ret =3D rtw89_fw_h2c_cam(rtwdev, rtwvif_link, NULL, NULL,
> RTW89_ROLE_TYPE_CHANGE);
>         if (ret) {
>                 rtw89_warn(rtwdev, "failed to send h2c cam\n");
> -               return ret;
> +               goto err;
>         }
>=20
>         rtw89_chip_rfk_channel(rtwdev, rtwvif_link);
> @@ -885,12 +978,17 @@ static int rtw89_ops_start_ap(struct ieee80211_hw
> *hw,
>         if (RTW89_CHK_FW_FEATURE(NOTIFY_AP_INFO, &rtwdev->fw)) {
>                 ret =3D rtw89_fw_h2c_ap_info_refcount(rtwdev, true);
>                 if (ret)
> -                       return ret;
> +                       goto err;
>         }
>=20
>         rtw89_queue_chanctx_work(rtwdev);
>=20
>         return 0;
> +
> +err:
> +       rtwvif_link->ap_reg_power =3D IEEE80211_REG_UNSET_AP;
> +       rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
> +       return ret;
>  }
>=20
>  static
> @@ -917,6 +1015,9 @@ void rtw89_ops_stop_ap(struct ieee80211_hw *hw,
> struct ieee80211_vif *vif,
>         rtw89_mac_stop_ap(rtwdev, rtwvif_link);
>         rtw89_chip_h2c_assoc_cmac_tbl(rtwdev, rtwvif_link, NULL);
>         rtw89_fw_h2c_join_info(rtwdev, rtwvif_link, NULL, true);
> +
> +       rtwvif_link->ap_reg_power =3D IEEE80211_REG_UNSET_AP;
> +       rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
>  }
>=20
>  static int rtw89_ops_set_tim(struct ieee80211_hw *hw, struct ieee80211_s=
ta
> *sta,
> diff --git a/drivers/net/wireless/realtek/rtw89/regd.c
> b/drivers/net/wireless/realtek/rtw89/regd.c
> index 017e6a2b4b0..a88e14a031c 100644
> --- a/drivers/net/wireless/realtek/rtw89/regd.c
> +++ b/drivers/net/wireless/realtek/rtw89/regd.c
> @@ -1392,9 +1392,11 @@ static int rtw89_reg_6ghz_power_recalc(struct
> rtw89_dev *rtwdev,
>                                        unsigned int *changed)
>  {
>         struct rtw89_regulatory_info *regulatory =3D &rtwdev->regulatory;
> +       struct ieee80211_vif *vif =3D rtwvif_link_to_vif(rtwvif_link);
>         const struct rtw89_regd *regd =3D regulatory->regd;
>         bool blocked[NUM_OF_RTW89_REG_6GHZ_POWER] =3D {};
>         u8 index =3D rtw89_regd_get_index(rtwdev, regd);
> +       enum ieee80211_ap_reg_power power_type;
>         struct ieee80211_bss_conf *bss_conf;
>         bool dflt =3D false;
>=20
> @@ -1407,7 +1409,13 @@ static int rtw89_reg_6ghz_power_recalc(struct
> rtw89_dev *rtwdev,
>         bss_conf =3D rtw89_vif_rcu_dereference_link(rtwvif_link, true);
>=20
>         if (active) {
> -               switch (bss_conf->power_type) {
> +               /* an AP uses the power type that rtw89 read from its
> beacon */
> +               if (vif->type =3D=3D NL80211_IFTYPE_AP)
> +                       power_type =3D rtwvif_link->ap_reg_power;
> +               else
> +                       power_type =3D bss_conf->power_type;
> +

What I think in mind is:
For AP mode, get power_type from rtw89_ap_6ghz_power_type() here.
And deal with another sub-function in rtw89_reg_6ghz_recalc() for AP mode.
Then, replace rtw89_ap_6ghz_power_update with rtw89_reg_6ghz_recalc().

> +               switch (power_type) {
>                 case IEEE80211_REG_VLP_AP:
>                         rtwvif_link->reg_6ghz_power =3D
> RTW89_REG_6GHZ_POWER_VLP;
>                         break;
> --
> 2.54.0 (Apple Git-157)

