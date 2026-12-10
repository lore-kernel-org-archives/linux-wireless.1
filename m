Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874784;
	b=nz7sE1qARH0ctaVDKUdm/4J/REkk+rtrr2XDKL+gh4JIixdjpK23B5T0wL0lTIa3uVR4
	 BIBN2CtPuNt3ylfiRbse+RGQ1wJZJdLslBtkFIlTUhiwHhRlpFXC+6tiWoZI/TM6EzUOO
	 bjp1WLUx1u9JTSrd/OqqJWkc5HwqWjTQkKPW+TuFSY/2dujTbu7RsEzn9JbfIgRRkfW5I
	 TuEAkVC2Hn0T8EqPJQq5oq6qKBmUlIgv9dUF6uetKZ4kUAffu9RSIZnZGWWPME5iGIVJc
	 zLpUZvsNfTM2+fyXhzMnqMXKrY4L8yDSwOOmo+62h0Lavh3D3T+HI2wSade87GUgYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874784;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4YOwmJZ3r4lAhvuW9qKNEqWFJ6aaATYe/yiqb8a07Tc=;
	b=26+E5Hwo34pIVYuAm0e/F+NuJr/rPUntkg2kEuU8rl+cDl5/KeiVoteFSA3c4yOouXCw
	 eevlVjMILDpSmg01PryPWOBdYFwkvXg01bRVvm2m+1v7j1LaEOWbir9qz4yuVck2V5ZJQ
	 ywfHkFL55RG/bK1KlkCOoMGQ3UVlIAVtLbmOQjq/z9HWShuVVCHbdSXOcgoi0L8PejVlo
	 isGJGMoaFofHcSBx85lcnnvIBnQhP+dWc5GEe/ZGLKJkZFxMQ6bAb8ev6Quauj++Si8J2
	 wqh/yBmf2HBkRn0igPvI8sKJ/D1F6jSHetCyre+N8PWDrnic+JbWVIO88i/8Tz2eU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qpkjtTnQ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA62E606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 03:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA62E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qpkjtTnQ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA3qxmvF3298200, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796874779; bh=4YOwmJZ3r4lAhvuW9qKNEqWFJ6aaATYe/yiqb8a07Tc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=qpkjtTnQB++aO4MInvlawvoOlSUOP2J30EbebVmI1xOGZ4ss1ERNQYyC65ptnBDL3
	 pn+dIDsgzqVpWMdqMa3I3Hns11wJlqotvY83rr5CE07/hFptiT0CUGNBrwJI3kn3wX
	 p/0MIwG+IA/9F7286oMCDAbZEiOc1obRnvItbDZWXvkcKjsvNKXJ+UopT5quacgtyS
	 yRGUNucilaLxWKzRc1MEQ+3alXYobROkRdhzK+AL/gVqNqLzMP+vJYiaaKgp4YMHlf
	 SKiO/oOWvRwqRa61lRVN/8/SDd3lXUXhpqO2mXJHZf+UAqUIR7g3H68ECRTPjMvu6d
	 Rw9bdJPGkwSVw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA3qxmvF3298200
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 11:52:59 +0800
Received: from RTKEXHMBS03.realtek.com.tw (10.21.1.53) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 11:52:55 +0800
Received: from RTKEXHMBS03.realtek.com.tw ([fe80::1920:edfe:5bbf:bb01]) by
 RTKEXHMBS03.realtek.com.tw ([fe80::1920:edfe:5bbf:bb01%9]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 11:52:55 +0800
From: Zong-Zhe Yang <kevin_yang@realtek.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next v4 3/3] wifi: rtw89: allow AP mode on 6 GHz
Thread-Topic: [PATCH rtw-next v4 3/3] wifi: rtw89: allow AP mode on 6 GHz
Thread-Index: AQHdh/Hx39ixawqcGUuvpYB2LQKlBLdVo8vQ
Date: Thu, 10 Dec 2026 03:52:53 +0000
Message-ID: <e1f2fc85132e4d94b86b88993ca94e40@realtek.com>
References: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
 <20261209152812.61713-4-pepe.schlehofer@gmail.com>
In-Reply-To: <20261209152812.61713-4-pepe.schlehofer@gmail.com>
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
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---
> v4:
> - store the result of the recalc at BSS_CHANGED_BEACON in ret
>=20
> v3:
> - do the 6 GHz recalc in start_ap right before rfk channel. A failed
>   recalc and the errors before it return directly.
> - fall back to the default power type at BSS_CHANGED_BEACON, which
>   drops rtw89_reg_6ghz_recalc_ap() and the __rtw89_reg_6ghz_recalc()
>   split
>=20
> v2:
> - reuse reg_6ghz_power, drop ap_reg_power
> - read the AP power type in rtw89_reg_6ghz_power_recalc() and handle
>   the AP in a sub-function of rtw89_reg_6ghz_recalc(), so mac80211.c
>   only calls rtw89_reg_6ghz_recalc()
> - return an error from the beacon parser when there is no usable power
>   type. reg_6ghz_power cannot mark that case, because
>   RTW89_REG_6GHZ_POWER_DFLT equals VLP
> - drop the P2P GO check, patch 2 gives a GO its HE capabilities
>=20
>  drivers/net/wireless/realtek/rtw89/mac80211.c | 27 ++++++--
>  drivers/net/wireless/realtek/rtw89/regd.c     | 68 ++++++++++++++++++-
>  2 files changed, 87 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c
> b/drivers/net/wireless/realtek/rtw89/mac80211.c
> index 801ed6be8d5..aea06272b10 100644
> --- a/drivers/net/wireless/realtek/rtw89/mac80211.c
> +++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
> @@ -779,6 +779,7 @@ static void rtw89_ops_link_info_changed(struct
> ieee80211_hw *hw,
>         struct rtw89_dev *rtwdev =3D hw->priv;
>         struct rtw89_vif *rtwvif =3D vif_to_rtwvif(vif);
>         struct rtw89_vif_link *rtwvif_link;
> +       int ret;
>=20
>         lockdep_assert_wiphy(hw->wiphy);
>=20
> @@ -799,8 +800,14 @@ static void rtw89_ops_link_info_changed(struct
> ieee80211_hw *hw,
>                 WRITE_ONCE(rtwvif_link->sync_bcn_tsf, 0);
>         }
>=20
> -       if (changed & BSS_CHANGED_BEACON)
> +       if (changed & BSS_CHANGED_BEACON) {
> +               /* a beacon update cannot be refused, fall back to the
> default power type */
> +               ret =3D rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true);
> +               if (ret)
> +                       rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link,
> false);
> +
>                 rtw89_chip_h2c_update_beacon(rtwdev, rtwvif_link);
> +       }
>=20
>         if (changed & BSS_CHANGED_ERP_SLOT)
>                 rtw89_conf_tx(rtwdev, rtwvif_link);
> @@ -828,7 +835,6 @@ static int rtw89_ops_start_ap(struct ieee80211_hw
> *hw,
>         struct rtw89_dev *rtwdev =3D hw->priv;
>         struct rtw89_vif *rtwvif =3D vif_to_rtwvif(vif);
>         struct rtw89_vif_link *rtwvif_link;
> -       const struct rtw89_chan *chan;
>         int ret =3D 0;
>=20
>         lockdep_assert_wiphy(hw->wiphy);
> @@ -841,10 +847,6 @@ static int rtw89_ops_start_ap(struct ieee80211_hw
> *hw,
>                 return -ENOLINK;
>         }
>=20
> -       chan =3D rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
> -       if (chan->band_type =3D=3D RTW89_BAND_6G)
> -               return -EOPNOTSUPP;
> -
>         if (rtwdev->scanning)
>                 rtw89_hw_scan_abort(rtwdev,
> rtwdev->scan_info.scanning_vif);
>=20
> @@ -880,17 +882,26 @@ static int rtw89_ops_start_ap(struct ieee80211_hw
> *hw,
>                 return ret;
>         }
>=20
> +       /* must do rtw89_reg_6ghz_recalc() before rfk channel */
> +       ret =3D rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, true);
> +       if (ret)
> +               return ret;
> +
>         rtw89_chip_rfk_channel(rtwdev, rtwvif_link);
>=20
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
> +       rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
> +       return ret;
>  }
>=20
>  static
> @@ -917,6 +928,8 @@ void rtw89_ops_stop_ap(struct ieee80211_hw *hw,
> struct ieee80211_vif *vif,
>         rtw89_mac_stop_ap(rtwdev, rtwvif_link);
>         rtw89_chip_h2c_assoc_cmac_tbl(rtwdev, rtwvif_link, NULL);
>         rtw89_fw_h2c_join_info(rtwdev, rtwvif_link, NULL, true);
> +
> +       rtw89_reg_6ghz_recalc(rtwdev, rtwvif_link, false);
>  }
>=20
>  static int rtw89_ops_set_tim(struct ieee80211_hw *hw, struct ieee80211_s=
ta
> *sta,
> diff --git a/drivers/net/wireless/realtek/rtw89/regd.c
> b/drivers/net/wireless/realtek/rtw89/regd.c
> index 82cf78cfc64..dfc827f9802 100644
> --- a/drivers/net/wireless/realtek/rtw89/regd.c
> +++ b/drivers/net/wireless/realtek/rtw89/regd.c
> @@ -1381,16 +1381,73 @@ static bool
> __rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev)
>         return true;
>  }
>=20
> +/* mac80211 sets no 6 GHz power type for an AP, read it from the beacon =
*/
> +static int rtw89_reg_6ghz_ap_power_type(struct rtw89_dev *rtwdev,
> +                                       struct rtw89_vif_link
> *rtwvif_link,
> +                                       enum
> ieee80211_ap_reg_power *power_type)
> +{
> +       const size_t ies_offset =3D offsetof(struct ieee80211_mgmt,
> u.beacon.variable);
> +       struct ieee80211_vif *vif =3D rtwvif_link_to_vif(rtwvif_link);
> +       const struct ieee80211_he_6ghz_oper *he_6ghz_oper;
> +       const struct ieee80211_he_operation *he_oper;
> +       enum ieee80211_ap_reg_power type;
> +       const struct rtw89_chan *chan;
> +       const struct element *elem;
> +       struct sk_buff *skb;
> +       int ret =3D -EOPNOTSUPP;
> +
> +       *power_type =3D IEEE80211_REG_UNSET_AP;
> +
> +       chan =3D rtw89_chan_get(rtwdev, rtwvif_link->chanctx_idx);
> +       if (chan->band_type !=3D RTW89_BAND_6G)
> +               return 0;
> +
> +       skb =3D ieee80211_beacon_get_template(rtwdev->hw, vif, NULL,
> +                                           rtwvif_link->link_id);
> +       if (!skb)
> +               return ret;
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
> +       type =3D cfg80211_6ghz_power_type(he_6ghz_oper->control, 0);
> +
> +       /* only LPI and VLP are supported for an AP */
> +       if (type =3D=3D IEEE80211_REG_LPI_AP || type =3D=3D
> IEEE80211_REG_VLP_AP) {
> +               *power_type =3D type;
> +               ret =3D 0;
> +       }
> +
> +out:
> +       dev_kfree_skb_any(skb);
> +       return ret;
> +}
> +
>  static int rtw89_reg_6ghz_power_recalc(struct rtw89_dev *rtwdev,
>                                        struct rtw89_vif_link
> *rtwvif_link, bool active,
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
> +       int ret =3D 0;
>=20
>         if (index =3D=3D RTW89_REGD_MAX_COUNTRY_NUM ||
>             test_bit(index, regulatory->block_6ghz_vlp))
> @@ -1401,7 +1458,13 @@ static int rtw89_reg_6ghz_power_recalc(struct
> rtw89_dev *rtwdev,
>         bss_conf =3D rtw89_vif_rcu_dereference_link(rtwvif_link, true);
>=20
>         if (active) {
> -               switch (bss_conf->power_type) {
> +               if (vif->type =3D=3D NL80211_IFTYPE_AP)
> +                       ret =3D rtw89_reg_6ghz_ap_power_type(rtwdev,
> rtwvif_link,
> +
> &power_type);
> +               else
> +                       power_type =3D bss_conf->power_type;
> +
> +               switch (power_type) {
>                 case IEEE80211_REG_VLP_AP:
>                         rtwvif_link->reg_6ghz_power =3D
> RTW89_REG_6GHZ_POWER_VLP;
>                         break;
> @@ -1423,6 +1486,9 @@ static int rtw89_reg_6ghz_power_recalc(struct
> rtw89_dev *rtwdev,
>=20
>         rcu_read_unlock();
>=20
> +       if (ret)
> +               return ret;
> +
>         if (!dflt && blocked[rtwvif_link->reg_6ghz_power]) {
>                 rtw89_debug(rtwdev, RTW89_DBG_REGD,
>                             "%c%c 6 GHz power type-%u is blocked by
> policy\n",
> --
> 2.54.0 (Apple Git-157)

Looks good to me.
