Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984612;
	b=MTtHtbvAFlalbGWsX+TcNwbT19kd/LHHd3fuM1a6cbya0gpG+61VPJokJFG5APFfO0cD
	 DosGM6RLRll+fsWxMvChBTDlBx7gEfLi5USr2XTu1okI7SPwGXoHeBUW005LP/IkESGHX
	 DtaAlafUuydHI8h5quvNOqDGWjrX+jd4pGgEuL1w2phcDZ4kStMSEBpjE0dtAqeYFcRnZ
	 klNw7Lj6Jby6H9xc5HV3l1pGyla64ToDWMOZm5C4/k02KtoilZTlEPTjDo16I6DV0L3+P
	 nNmmn8HHQz2xtr0woLXHDuWY2Ddq9jnlgkDf7TQwI4w8WmhQt9mxVpKisKy9kctcGvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+XPMRNQ+SeltQG6x6yS8PiDE8HD9XhksEde3rGyi/28=;
	b=ee4hoTQereJIIV3rJb1g8cIJmyndufL32YMUNBYbz+bRNV12ZUMFc1b+tZabo5IULFIb
	 n79ZjiWEMg/oBRNjDKmuD3AdNsvabK7YTk8jJ7Pw/cFuesaLt56EzusBF6ZpfNsqAMj74
	 ZPqPrKGZbh8Fyyn3X2itZhLV0YpjSLilHf+3mzfvIshmCKn4TluVgsfOJURE4gTiF8SZG
	 NI6o5VAokYQ+DlaN8oSwYBz4qL8CazRGY6UlcxYX/oH0NGDr5y3Hn3Ue7y6NEKLdbFlq5
	 o82PdhyPRLVGulKu54MVMJq/FOhrF9vN0pI5Z+PmBjfXcBmYef5CP84htH0aHKeCaFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXNhIAcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20547606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 20:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXNhIAcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3431F00896;
	Sun, 29 Nov 2026 20:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795984611;
	bh=+XPMRNQ+SeltQG6x6yS8PiDE8HD9XhksEde3rGyi/28=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HXNhIAcL2SnC4jJtvu/vvw3ntSR26cOhstV+4rdwNBPCTPunubLYM7rir4mAW+u5O
	 M1d4IADa6n8GZY1b5uWT0Mb28ABfN4DCV+OcbZ+EkQrOGmx4jlpBWxqqgI82DGgKM7
	 TUTSTSIONqgqTrq4SNtYXNxNrFksG2x+KN/YFUmHEX+PaT1T4W18C1s54HD6mQ5CwJ
	 bltJOdMHcE76Rftm7o+84lupmm4VB7o3AlWwW6DqvWlaIIVeiSQCKVf2iF8W8puSeK
	 /qqByfwAVVEqZp/2TYYh3NOPg63r/FzujSYz6+VvPyhUPcm4B2extGWF5KnURi5+fN
	 zJAjZPcMW7xjw==
Date: Sun, 29 Nov 2026 21:36:49 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [PATCH mt76-next 04/20] wifi: mt76: mt7996: clean up the DMA
 when the NPU RX queue init fails
Message-ID: <awyM4QLEEvwo7wkg@lore-desk>
References: <20261129193131.3367661-1-nbd@nbd.name>
 <20261129193131.3367661-4-nbd@nbd.name>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="GxOAbpioTei8w7Z5"
Content-Disposition: inline
In-Reply-To: <20261129193131.3367661-4-nbd@nbd.name>

--GxOAbpioTei8w7Z5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt7996_dma_init() returns an error of mt7996_npu_rx_queues_init() after
> mt76_init_queues() enabled the RX NAPIs, and the probe then frees the
> device. The RX NAPIs stay in the global NAPI hash inside the freed
> memory, and their threads, page pools and dummy netdevs leak.
>=20
> On this error, disable the RX NAPIs and clean up the DMA, as the stop of
> the hardware does. Set up the TX NAPI before the NPU RX queues, since
> mt76_dma_cleanup() needs it.
>=20
> Fixes: 377aa17d2aed ("wifi: mt76: mt7996: Add NPU offload support to MT79=
96 driver")
> Signed-off-by: Felix Fietkau <nbd@nbd.name>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  .../net/wireless/mediatek/mt76/mt7996/dma.c   | 21 +++++++++++++++----
>  .../net/wireless/mediatek/mt76/mt7996/init.c  |  7 +------
>  .../wireless/mediatek/mt76/mt7996/mt7996.h    |  1 +
>  3 files changed, 19 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7996/dma.c
> index 4450d35e9439..46d213c196a5 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
> @@ -945,14 +945,17 @@ int mt7996_dma_init(struct mt7996_dev *dev)
>  	if (ret < 0)
>  		return ret;
> =20
> -	ret =3D mt7996_npu_rx_queues_init(dev);
> -	if (ret)
> -		return ret;
> -
>  	netif_napi_add_tx(dev->mt76.tx_napi_dev, &dev->mt76.tx_napi,
>  			  mt7996_poll_tx);
>  	napi_enable(&dev->mt76.tx_napi);
> =20
> +	ret =3D mt7996_npu_rx_queues_init(dev);
> +	if (ret) {
> +		mt7996_dma_rx_napi_disable(dev);
> +		mt7996_dma_cleanup(dev);
> +		return ret;
> +	}
> +
>  	mt7996_dma_enable(dev, false);
> =20
>  	return 0;
> @@ -1072,6 +1075,16 @@ void mt7996_dma_reset(struct mt7996_dev *dev, bool=
 force)
>  	mt7996_dma_enable(dev, !force);
>  }
> =20
> +void mt7996_dma_rx_napi_disable(struct mt7996_dev *dev)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
> +		if (dev->mt76.napi[i].dev)
> +			napi_disable(&dev->mt76.napi[i]);
> +	}
> +}
> +
>  void mt7996_dma_cleanup(struct mt7996_dev *dev)
>  {
>  	mt7996_dma_disable(dev, true);
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/n=
et/wireless/mediatek/mt76/mt7996/init.c
> index 0363476ea708..8962d4dab678 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
> @@ -1272,14 +1272,9 @@ int mt7996_global_wcid_init(struct mt7996_dev *dev)
> =20
>  static void mt7996_stop_hardware(struct mt7996_dev *dev)
>  {
> -	int i;
> -
>  	cancel_work_sync(&dev->dump_work);
>  	cancel_work_sync(&dev->reset_work);
> -	for (i =3D 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
> -		if (dev->mt76.napi[i].dev)
> -			napi_disable(&dev->mt76.napi[i]);
> -	}
> +	mt7996_dma_rx_napi_disable(dev);
>  	mt7996_mcu_exit(dev);
>  	mt7996_tx_token_put(dev);
>  	mt7996_dma_cleanup(dev);
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers=
/net/wireless/mediatek/mt76/mt7996/mt7996.h
> index 86c718d6ec82..fda43d2ae620 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
> @@ -732,6 +732,7 @@ bool mt7996_eeprom_has_background_radar(struct mt7996=
_dev *dev);
>  int mt7996_dma_init(struct mt7996_dev *dev);
>  void mt7996_dma_reset(struct mt7996_dev *dev, bool force);
>  void mt7996_dma_prefetch(struct mt7996_dev *dev);
> +void mt7996_dma_rx_napi_disable(struct mt7996_dev *dev);
>  void mt7996_dma_cleanup(struct mt7996_dev *dev);
>  void mt7996_dma_start(struct mt7996_dev *dev, bool reset, bool wed_reset=
);
>  int mt7996_init_tx_queues(struct mt7996_phy *phy, int idx,
> --=20
> 2.47.3
>=20
>=20

--GxOAbpioTei8w7Z5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCawyM4QAKCRA6cBh0uS2t
rCscAQCH7g/xZ9Qd9kMX636DiEeYhZ/URIgipKNsKvKJ46h1uQD+Nu8QooqWELdJ
LmfYBv9t2bFnpzm+bwFsmAbVzmhB6AA=
=OLUF
-----END PGP SIGNATURE-----

--GxOAbpioTei8w7Z5--
