Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985122;
	b=2oRO9c6rx+7jNUFU/L+br9sEEnScgP0EQKAymAjIheh0+kKECUzzE/tamO7bbgGwss/O
	 11MD6Ctxp8IpP+H+9pBBGMUtphCC3HoJ7DxkZlD3sB/O7pgxDmGUiypjBzXAaw8/yNsPy
	 RAo0uidrGQSzpr9luX6tfDoKtMMy/B2yYwA065mG/vMHTmUW/sNc6FhXSDQpVTIsvRG8r
	 QDrE6kbJm+Nq6efKIdX74weGwOz8C59CKQh8vJje5j7Yp58wOopJdfEuwMbyrtr+6Hvq2
	 t0AhlXfJOnYgtxjGabBdiFwWXx2Mu6lZsO9hIP5B4NEWZiPh51gxHqjwWVw/HRR+nyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OCHZWR/pO7w4PF6BHcicT9RzjcZE/pz4XqkX4CEcql4=;
	b=yOYJR6M9XhlcvQ87mhBFY5u0hAaRhxW8IR9+Iw8bi/xA9YakaDumMeqpoImN+6Nz36y2
	 +WwwGxVt/kznFS2D3b4fJ81hbtT6A14JtmmP3pXHtm4IrYc6Q9hgofiWRHX/LCWDiXwAO
	 1KWnu/Zj9dYLAzGOOU/G7C1uTw9ziVam2nxc1Hhiwhj5dJ/Gct6j/XKGTyd6g6jPVPUNN
	 iTOH2x1fFQoF1ehPAiLKva4anVbnATQ+dT0DUe+f4t8na93QNuGfJeZf/JqtVausQakjY
	 AnlFvnZISvaaBUzeaPlXNO/U7VKVjc2unt8443qF9GhULBJ8zjR/O2wl/rrI/qwHOgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEGl4j8S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E15606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 20:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEGl4j8S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3BFA1F000C1;
	Sun, 29 Nov 2026 20:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985122;
	bh=OCHZWR/pO7w4PF6BHcicT9RzjcZE/pz4XqkX4CEcql4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aEGl4j8SDpb4GzZ806TaYjp6+gxKiku2Jxh/9/caQoou59Qtup6o+lYWiGm/MLMcM
	 lpp+vl5bATt2rtHCTUPAjcBh/t3IhbjQj6Y+HjSMiOtlLfoqd0TyJW3Y4AMRfbKDLY
	 jcypqk6JF3cbnaIQ3MoiPSFQ1Eaailwj7EnXa4NWoPX/95mcpO/dtSK31/yHhGTKTv
	 yAtarwUshWuvKApORYYTkQB3v5ZgEKB4n28pPXl7Jd9g5hmdE/FU4Z4jSbdhAsIgd1
	 3HvVOzwxit6zAGhxqB467iIIk6c65rryItNqTsJXDOnrxHoabI6K1TUcjd2psTZFNB
	 wCjjhBqsZHOEQ==
Date: Sun, 29 Nov 2026 21:45:20 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org
Subject: Re: [PATCH mt76-next 03/20] wifi: mt76: mt7996: stop the hardware
 when the probe fails
Message-ID: <awyO4JSXfAQpoxxF@lore-desk>
References: <20261129193131.3367661-1-nbd@nbd.name>
 <20261129193131.3367661-3-nbd@nbd.name>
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
	protocol="application/pgp-signature"; boundary="d6ouvDu6H+lbOdlU"
Content-Disposition: inline
In-Reply-To: <20261129193131.3367661-3-nbd@nbd.name>

--d6ouvDu6H+lbOdlU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt7996_register_device() returns every error after mt7996_dma_init()
> with no teardown, and the probe then frees the device. A missing
> firmware or default EEPROM file is enough. The RX NAPIs stay enabled
> and thus stay in the global NAPI hash inside the freed memory. Each
> later napi_enable() whose id falls into one of their buckets then reads
> and writes freed memory. The DMA, the firmware and the NAPI threads are
> left running. An error of mt7996_coredump_register() also frees a
> registered hw.
>=20
> Stop the hardware on these errors as the remove path does. Where the hw
> was registered, unregister it first, like mt7915. Clear hw_init_done
> before that, so that no reset or dump work is queued during the
> teardown.
>=20
> Initialise the RRO MSDU page lists before the DMA init, since the
> teardown walks them also after a failed firmware load. Free the RRO
> buffers in the teardown after the DMA stop. With WED or NPU they are
> devres memory of that device, which the release of the PCI device does
> not free.
>=20
> The remove path shares the teardown. It thus frees the RRO buffers
> after the DMA stop, no longer before the NAPI disable. It also cancels
> reset_work and dump_work once more after the hw is unregistered.
>=20
> Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7=
 (802.11be) devices")
> Signed-off-by: Felix Fietkau <nbd@nbd.name>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  .../net/wireless/mediatek/mt76/mt7996/init.c  | 85 ++++++++++++-------
>  1 file changed, 54 insertions(+), 31 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/n=
et/wireless/mediatek/mt76/mt7996/init.c
> index dd7755f3258b..0363476ea708 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
> @@ -878,10 +878,6 @@ void mt7996_rro_hw_init(struct mt7996_dev *dev)
>  	if (!mt7996_has_hwrro(dev))
>  		return;
> =20
> -	INIT_LIST_HEAD(&dev->wed_rro.page_cache);
> -	for (i =3D 0; i < ARRAY_SIZE(dev->wed_rro.page_map); i++)
> -		INIT_LIST_HEAD(&dev->wed_rro.page_map[i]);
> -
>  	if (!is_mt7996(&dev->mt76)) {
>  		reg =3D MT_RRO_MSDU_PG_SEG_ADDR0;
> =20
> @@ -1274,9 +1270,29 @@ int mt7996_global_wcid_init(struct mt7996_dev *dev)
>  	return 0;
>  }
> =20
> +static void mt7996_stop_hardware(struct mt7996_dev *dev)
> +{
> +	int i;
> +
> +	cancel_work_sync(&dev->dump_work);
> +	cancel_work_sync(&dev->reset_work);
> +	for (i =3D 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
> +		if (dev->mt76.napi[i].dev)
> +			napi_disable(&dev->mt76.napi[i]);
> +	}
> +	mt7996_mcu_exit(dev);
> +	mt7996_tx_token_put(dev);
> +	mt7996_dma_cleanup(dev);
> +	if (mt7996_has_hwrro(dev) &&
> +	    !mtk_wed_device_active(&dev->mt76.mmio.wed))
> +		mt7996_rro_msdu_page_map_free(dev);
> +	tasklet_disable(&dev->mt76.irq_tasklet);
> +	mt7996_wed_rro_free(dev);
> +}
> +
>  static int mt7996_init_hardware(struct mt7996_dev *dev)
>  {
> -	int ret;
> +	int i, ret;
> =20
>  	mt76_wr(dev, MT_INT_SOURCE_CSR, ~0);
>  	if (is_mt7992(&dev->mt76)) {
> @@ -1287,6 +1303,9 @@ static int mt7996_init_hardware(struct mt7996_dev *=
dev)
>  	INIT_WORK(&dev->init_work, mt7996_init_work);
>  	INIT_WORK(&dev->wed_rro.work, mt7996_wed_rro_work);
>  	INIT_LIST_HEAD(&dev->wed_rro.poll_list);
> +	INIT_LIST_HEAD(&dev->wed_rro.page_cache);
> +	for (i =3D 0; i < ARRAY_SIZE(dev->wed_rro.page_map); i++)
> +		INIT_LIST_HEAD(&dev->wed_rro.page_map[i]);
>  	spin_lock_init(&dev->wed_rro.lock);
> =20
>  	ret =3D mt7996_variant_type_init(dev);
> @@ -1301,21 +1320,30 @@ static int mt7996_init_hardware(struct mt7996_dev=
 *dev)
> =20
>  	ret =3D mt7996_mcu_init(dev);
>  	if (ret)
> -		return ret;
> +		goto error;
> =20
>  	ret =3D mt7996_wed_rro_init(dev);
>  	if (ret)
> -		return ret;
> +		goto error;
> =20
>  	ret =3D mt7996_variant_fem_init(dev);
>  	if (ret)
> -		return ret;
> +		goto error;
> =20
>  	ret =3D mt7996_eeprom_init(dev);
>  	if (ret < 0)
> -		return ret;
> +		goto error;
> =20
> -	return mt7996_global_wcid_init(dev);
> +	ret =3D mt7996_global_wcid_init(dev);
> +	if (ret)
> +		goto error;
> +
> +	return 0;
> +
> +error:
> +	mt7996_stop_hardware(dev);
> +
> +	return ret;
>  }
> =20
>  void mt7996_set_stream_vht_txbf_caps(struct mt7996_phy *phy)
> @@ -1777,22 +1805,22 @@ int mt7996_register_device(struct mt7996_dev *dev)
> =20
>  	ret =3D mt7996_register_phy(dev, MT_BAND1);
>  	if (ret)
> -		return ret;
> +		goto stop_hw;
> =20
>  	ret =3D mt7996_register_phy(dev, MT_BAND2);
>  	if (ret)
> -		return ret;
> +		goto stop_hw;
> =20
>  	ret =3D mt7996_npu_hw_init(dev);
>  	if (ret)
> -		return ret;
> +		goto stop_hw;
> =20
>  	mt7996_dma_rro_start(dev);
> =20
>  	ret =3D mt76_register_device(&dev->mt76, true, mt76_rates,
>  				   ARRAY_SIZE(mt76_rates));
>  	if (ret)
> -		return ret;
> +		goto stop_hw;
> =20
>  	mt7996_for_each_phy(dev, phy)
>  		mt7996_thermal_init(phy);
> @@ -1803,24 +1831,30 @@ int mt7996_register_device(struct mt7996_dev *dev)
> =20
>  	ret =3D mt7996_init_debugfs(dev);
>  	if (ret)
> -		goto error;
> +		goto unregister;
> =20
>  	ret =3D mt7996_coredump_register(dev);
>  	if (ret)
> -		goto error;
> +		goto unregister;
> =20
>  	return 0;
> =20
> -error:
> +unregister:
> +	mt7996_set_hw_init_done(dev, false);
>  	cancel_work_sync(&dev->init_work);
> +	cancel_work_sync(&dev->dump_work);
> +	cancel_work_sync(&dev->reset_work);
> +	mt7996_for_each_phy(dev, phy)
> +		mt7996_unregister_thermal(phy);
> +	mt76_unregister_device(&dev->mt76);
> +stop_hw:
> +	mt7996_stop_hardware(dev);
> =20
>  	return ret;
>  }
> =20
>  void mt7996_unregister_device(struct mt7996_dev *dev)
>  {
> -	int i;
> -
>  	mt7996_set_hw_init_done(dev, false);
>  	cancel_work_sync(&dev->dump_work);
>  	cancel_work_sync(&dev->wed_rro.work);
> @@ -1831,18 +1865,7 @@ void mt7996_unregister_device(struct mt7996_dev *d=
ev)
>  	mt7996_unregister_thermal(&dev->phy);
>  	mt7996_coredump_unregister(dev);
>  	mt76_unregister_device(&dev->mt76);
> -	mt7996_wed_rro_free(dev);
> -	for (i =3D 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
> -		if (dev->mt76.napi[i].dev)
> -			napi_disable(&dev->mt76.napi[i]);
> -	}
> -	mt7996_mcu_exit(dev);
> -	mt7996_tx_token_put(dev);
> -	mt7996_dma_cleanup(dev);
> -	if (mt7996_has_hwrro(dev) &&
> -	    !mtk_wed_device_active(&dev->mt76.mmio.wed))
> -		mt7996_rro_msdu_page_map_free(dev);
> -	tasklet_disable(&dev->mt76.irq_tasklet);
> +	mt7996_stop_hardware(dev);
> =20
>  	mt76_free_device(&dev->mt76);
>  }
> --=20
> 2.47.3
>=20
>=20

--d6ouvDu6H+lbOdlU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCawyO4AAKCRA6cBh0uS2t
rJWiAQDudi+SYbV4jQ7cmCASBdGJTJQAfibJaRSMu9edN+7IoQD/dsp/q/HusFWO
ezPXw7fsoXefquFAdXMM9UZ4G1QSVgs=
=CA0M
-----END PGP SIGNATURE-----

--d6ouvDu6H+lbOdlU--
