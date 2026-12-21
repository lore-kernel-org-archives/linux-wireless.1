Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884586;
	b=1gIEMMPzK2ue8IKQ+pn5iQ2NSfLnmTHCbFAzIMRLO+/UOgk2WNZohimO7MGu3jtaErcB
	 6HoJsJDbmCBz7GLR19eq5KuzPab2qxGZUR4kPB3UAvMov5q7HaX7apPndTU49tQmoCSqY
	 QS2tqnOJt5zSsxS5Ac/pDLju9M4qqOapLT4urWLE/mqeXWEv2pmOMUMQA0vwOk7XO/VTA
	 fwdwfi92Xy1j4MUoIz9ZicoT295BbdbLmnWJBHBAGsSCNci89KkV7sh1t7qlchyC2PEff
	 DtIJeNV1UvlKyiXjUxpIpy4QTLzRz/bD3E68oKk8OGX82//DHljzKSytokunzggBMTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884586;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=1cX1SHoFLrxuNHux5Zo7g15WaYpbpENY7ARixGGzrMY=;
	b=5abSAP5MIAXzw7L9g82FpQntK871lqOAnYLDMHKlYW90OezyQgXBSdm7ayyptvjCRVsb
	 EAPo7GV7YP/XNNwmc1PARClhKeHJp5rAwfulPVWkSf1XYya+NlvbD7q7tpfTv732Tpj5C
	 Yl3pPYnE4lPWNIGeSoBrs/VmS0wBP7QVKC9Hf2vFDOk0pMARKKiGT/FRkEwX89ai5ujgG
	 RkmMzzqaAozJil7pKYJ0s3uTQ9U7VHFIDnHpO5WujVC1ZueklpuTyM5bjCsv+SH7t14W/
	 UmASwoXKosNQe+Lx8JIQaAL3+yil+SQvZEk/pOBI4IBoVoG8wEu8LULLKpiRpKu/Kgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=HNbUtvz2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Pc3MJoDJ;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D572F606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 20:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D572F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=HNbUtvz2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Pc3MJoDJ
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.stl.internal (Postfix) with ESMTP id 561D41D001C4
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 15:23:05 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 15:23:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797884585;
	 x=1797970985; bh=1cX1SHoFLrxuNHux5Zo7g15WaYpbpENY7ARixGGzrMY=; b=
	HNbUtvz2awzzY//E1cxmxBQMU4e8O6oFY2e8bZCkrFKOeccfw/r6BNPG0s14LlCA
	kJPBW4FUX+SHgz9W16/tQi3FBtd7+7Jquubs62cDhe2tOvbNFTgnqb7kUJLLT88r
	Sau/x67XftwT7Am8P3GPmKSw8KmIx4I5kT8XnLbvwJUZvU5Y4LOlk0wdu2lWYOat
	MoOtZ8AR9HkeRFN9S6srSXZOYECSfcARkVW/ENJ5Qn2WDS+2eChoOC6WRV5z4W0d
	1nXiU3yW1NNDVtL3eb7h+si+IFaT3rdz+tX55vAdt89UvLkyyVwFU9r2kf3TElsp
	QDouXYNiTLqw7AQKUkfmMA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797884585; x=
	1797970985; bh=1cX1SHoFLrxuNHux5Zo7g15WaYpbpENY7ARixGGzrMY=; b=P
	c3MJoDJYKwfVuc0ycVV4ZyexMMUshzC36qL/7pP8nvMzD+amP+SEbIuOpingUDss
	6NdwoE4eNcCdnXpTUxERPPGf0nQrLIqU5e89qAn75H4H1ewkhcWrGpWsnIKiLA/i
	3fKC9vXMmZZVzJt8nmoORe225GUTmj6rBKKYn0qL606NdzrQfiMaqUcpyOVNgDPh
	2wvZv6nI1vyJ3EZDd0QcvywH8VAE/7B2/khnnP2lszoTZiwupjpt9Kvx782mZDwr
	l1I0Zga6eM5vbkrcmL9IWxzOaghTt6qsQMRjyDwJEHEOehY/Dq0AThNKJS2eEaFm
	E6mCMovsVH667v+l1Ij5Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797884585; d=squebb.ca;
	mf=PG1wZWFyc29uQHNxdWViYi5jYT4=;
	rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:nLFKNebeYTAbMoAP94Xydv1eSdyQufv7zMqTKR+cMtkz1jV
	0BMZnUWCB/oxOsEIy31jqefHAqB3aG69MEkE+9tKbioPxcpp+14vJvE5T3l5Ys6g
	c2nz/JKHlVKBaSF8yIpBtLD12MKfDqabdPfhS7sDjY219DsFeA4AGpYWrsrEQQdW
	c7RMVOU8K7anXmQVohOVRMQS9mqPiGGOj2lJpIYJYS0Iq9YFcRcPBiTYRhOuXNGy
	ub+zVeIbAFYS1FiOOcJ/ZAvMGQQ0VUlQASxvVJlKJXumiwdPG5asJEK4XhtM0WXh
	iS43TYlwmXSVxTnR4BG30w73AOJTALd9pUJwE2Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:czAO54QA9yg+HiS+lquydHdlZmmBFdXzblXVRULkvig=:7OWjmxE5pzsNc/h96wHkHSLOM48deUPXT8szOmgAT+A=;
X-ME-Sender: <xms:qYopayw8ctYhKWyIjdT0-gnNXU3CeoRSMWNiQz-sXugjjqz2wUpH6w>
    <xme:qYopa5H60WwB4zEcxC-i5A1CKbTFsZNQQ5FTbbCjBIOLU4JbAz--tZvp-i7Jy4AKc
    9g50JvSqXhvgya5H6-0S7JDo9JCeata2sP0puZB_3Dq1wbJjMSotfg>
X-ME-Proxy-Cause: dmFkZTFIIpI8vOgQDZNopkfoiqMwpXBy0Y9yYM5+S0yQpDK98CB6PCrHGF9tDEk4qNTirI
    KTbOEZZ8E6+UewOWDl0iHHznqUiHwmj5zU2sDOhqDpprio0/g+tYHoTkyeTI2Xt/qlPL3C
    n8twWVU+nWyaEG3yWS2ZidhmxoupOD5jO7vWg+nhGod06CjlRSdXw/bFlww/yKbhT+od7n
    VYM/LaPZO0bLxu22BbOb7wNN8w9aZDgj4fmZw78i+kTjsHG3udF0C70IN+hmigNvltcwjT
    9cnhmvamzuJxX1Ltv+5a63KwOdrRyn9XkMoq/fgM6Q1BQS0LNiCwUoWRKXxBtHKTGvPMBH
    JwiUe9it9P41Asv3wm+OCoKs1m9vofnEA1bV6Gp0iEv5Ad34evmLbVABIuqGGDyW5/yIzT
    P1YXoq9tp0at2Jj2AuEQQm46r2pIpt9w0lrx/oJBaMWtPD3RNcD9xxky+OLUMruUtxixs9
    Gp25jfEi0pCQKKQHmwoW4TzRhzX7jTWCvpisZkk2hFcHsfjRRqd8meeG+P4/Q0L8Yd5YpA
    jRUVF9KEyuKjJxa/lS1CbowKQSVu7wm5116QupPDfZDal7bUilj85XNMw71N28/xoY2tZ5
    G1dDt6g276QwEvY2XBTcoNTGtZWUbgjESh6IZxyRDOxH99y+UmP29m5yfvLQ
X-ME-Proxy: <xmx:qYopa2eJ8lUf6MqkuW7fvSGyaIHMvJV-hjeK4OQPaIJJB6NDAcomSw>
    <xmx:qYopa2OCrVX3PxuijSUuQkqbIvPTiSUZTR-dMenB93l3pexGPQ626w>
    <xmx:qYopayXfCf9TrGCsA9cVw8ClkZkt88YghoGv04kICeD2Fp1J6xgMRA>
    <xmx:qYopa2xRPQRU0SuWnfUFEf4Gb-dYtIOxM8QD0kmW0sK7bS9kiTnAFw>
    <xmx:qYopa9E0KLg2L_-pZRae6dVskz-lTCI3xWR3ImxXoNOVmKZT-_JkowRc>
Feedback-ID: ic2b14614:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 041E42C00085; Mon, 21 Dec 2026 15:23:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A4sgOUnWcE67
Date: Mon, 21 Dec 2026 15:22:44 -0500
From: "Mark Pearson" <mpearson@squebb.ca>
To: "JB Tsai" <jb.tsai@mediatek.com>, nbd@nbd.name, lorenzo@kernel.org
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Sean.Wang@mediatek.com, Quan.Zhou@mediatek.com, Ryder.Lee@mediatek.com,
 Shengwei.Lu@mediatek.com, litien.chang@mediatek.com
Message-Id: <096de8eb-27d3-4ba3-98b0-590b560a7d33@app.fastmail.com>
In-Reply-To: <20260804062403.642593-2-jb.tsai@mediatek.com>
References: <20260804062403.642593-1-jb.tsai@mediatek.com>
 <20260804062403.642593-2-jb.tsai@mediatek.com>
Subject: Re: [PATCH 2/2] [PATCH 2/2] wifi: mt76: mt7925: add STA_REC_SUSWM TLV for SU
 beamforming capability for MT7928
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Aug 4, 2026, at 2:24 AM, JB Tsai wrote:
> From: Shengwei Lu <shengwei.lu@mediatek.com>
>
> MT7928 firmware requires a STA_REC_SUSWM TLV to convey SU beamforming
> and spatial stream capabilities when associating with a BSS. Add:
>
>  - sta_rec_su_swm struct with a capability bitmap (tag 0x1A)
>  - STA_REC_SUSWM enum entry in the STA record tag list
>  - mt7928_mcu_sta_suswm_tlv() that resolves the peer link_sta and own
>    sband, then calls mt7928_get_bss_suswm_cap() to obtain the SU BF
>    bfer/bfee/nsts summary and fills the TLV
>  - Call site in mt7925_mcu_sta_cmd() guarded by is_mt7928()
>
> The capability bitmap bit layout passed to firmware:
>   bit 0 - AP is SU beamformer capable
>   bit 1 - local device is SU beamformee capable
>   bit 2 - AP NSTS <= 2 (within supported spatial-stream limit)
>
> Signed-off-by: Shengwei Lu <shengwei.lu@mediatek.com>
> Co-developed-by: Sean Wang <sean.wang@mediatek.com>
> Signed-off-by: Sean Wang <sean.wang@mediatek.com>
> ---
>  .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  1 +
>  .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 67 +++++++++++++++++++
>  .../net/wireless/mediatek/mt76/mt7925/mcu.h   |  8 +++
>  3 files changed, 76 insertions(+)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h 
> b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> index 51380849d24e..b2c79d65525a 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> +++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> @@ -857,6 +857,7 @@ enum {
>  	STA_REC_PHY = 0x15,
>  	STA_REC_HE_6G = 0x17,
>  	STA_REC_HE_V2 = 0x19,
> +	STA_REC_SUSWM = 0x1A,
>  	STA_REC_MLD = 0x20,
>  	STA_REC_EHT_MLD = 0x21,
>  	STA_REC_EHT = 0x22,
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> index 983a9eacd8c7..e94742c8c370 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> @@ -8,6 +8,7 @@
>  #include "mcu.h"
>  #include "mac.h"
>  #include "nan.h"
> +#include "ies.h"
> 
>  #define MT_STA_BFER			BIT(0)
>  #define MT_STA_BFEE			BIT(1)
> @@ -2110,6 +2111,70 @@ mt7925_mcu_sta_mld_tlv(struct sk_buff *skb,
>  	mld->link_num = cnt;
>  }
> 
> +static void
> +mt7928_mcu_sta_suswm_tlv(struct sk_buff *skb,
> +			 struct ieee80211_vif *vif, struct mt76_wcid *wcid)
> +{
> +	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
> +	struct mt792x_phy *phy = mvif->phy;
> +	struct ieee80211_link_sta *link_sta;
> +	struct ieee80211_bss_conf *link_conf;
> +	struct cfg80211_chan_def *chandef;
> +	struct mt792x_bss_conf *mconf;
> +	enum nl80211_band band;
> +	struct ieee80211_sta *sta;
> +	struct ieee80211_supported_band *sband;
> +	const struct cfg80211_bss_ies *ies;
> +	struct cfg80211_bss *bss;
> +	struct mt7928_suswm_cap cap = {};
> +	struct sta_rec_su_swm *su_swm;
> +	struct tlv *tlv;
> +
> +	if (vif->type != NL80211_IFTYPE_STATION || !vif->cfg.assoc)
> +		return;
> +
> +	rcu_read_lock();
> +	sta = ieee80211_find_sta(vif, vif->bss_conf.bssid);
> +
> +	if (!sta)
> +		goto exit;
> +
> +	link_sta = mt792x_sta_to_link_sta(vif, sta, wcid->link_id);
> +
> +	if (!link_sta)
> +		goto exit;
> +
> +	link_conf = mt792x_vif_to_bss_conf(vif, link_sta->link_id);
> +	mconf = mt792x_vif_to_link(mvif, link_sta->link_id);
> +
> +	chandef = mconf->mt76.ctx ? &mconf->mt76.ctx->def :
> +				    &link_conf->chanreq.oper;
> +	band = chandef->chan->band;
> +
> +	sband = phy->mt76->hw->wiphy->bands[band];
> +
> +	bss = link_conf->bss;
> +	if (!bss || !bss->ies)
> +		goto exit;
> +
> +	ies = rcu_dereference(bss->ies);
> +
> +	mt7928_get_bss_suswm_cap(ies, link_sta, sband, vif->type, &cap);
> +
> +	tlv = mt76_connac_mcu_add_tlv(skb, STA_REC_SUSWM, sizeof(*su_swm));
> +	su_swm = (struct sta_rec_su_swm *)tlv;
> +
> +	if (cap.bfer_en)
> +		su_swm->su_swm_cap_map |= MT_SU_SWM_BFER;
> +	if (cap.bfee_en)
> +		su_swm->su_swm_cap_map |= MT_SU_SWM_BFEE;
> +	if (cap.nsts > 0 && cap.nsts <= 2)
> +		su_swm->su_swm_cap_map |= MT_SU_SWM_NSTS_MEET;
> +
> +exit:
> +	rcu_read_unlock();
> +}
> +
>  static void
>  mt7925_mcu_sta_remove_tlv(struct sk_buff *skb)
>  {
> @@ -2179,6 +2244,8 @@ mt7925_mcu_sta_cmd(struct mt76_phy *phy,
>  			mlink = &mvif->sta.deflink;
> 
>  		mt7925_mcu_sta_hdr_trans_tlv(skb, info->vif, mlink);
> +		if (is_mt7928(dev))
> +			mt7928_mcu_sta_suswm_tlv(skb, info->vif, info->wcid);
>  	}
> 
>  	return mt76_mcu_skb_send_msg(dev, skb, info->cmd, true);
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h 
> b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
> index 11f9eac13ffc..f8696ce36413 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
> @@ -493,6 +493,13 @@ struct sta_rec_eht_mld {
>  	u8 __rsv2[3];
>  } __packed;
> 
> +struct sta_rec_su_swm {
> +	__le16 tag;
> +	__le16 len;
> +	u8   su_swm_cap_map;
> +	u8 rsv[3];
> +} __packed;
> +
>  struct bss_ifs_time_tlv {
>  	__le16 tag;
>  	__le16 len;
> @@ -542,6 +549,7 @@ struct bss_rlm_tlv {
>  					 sizeof(struct sta_rec_eht) +		\
>  					 sizeof(struct sta_rec_hdr_trans) +	\
>  					 sizeof(struct sta_rec_mld) +		\
> +					 sizeof(struct sta_rec_su_swm) +		\
>  					 sizeof(struct tlv) * 2 +		\
>  					 sizeof(struct sta_rec_remove))

Confirmed that this is needed to allow the MT9728 Wifi device on my Lenovo Thinkpad T14 AMD G8 to work correctly.

Tested-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark
