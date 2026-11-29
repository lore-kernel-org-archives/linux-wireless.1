Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990312;
	b=i3SNudMoOER4ADcyG2BcxI6VDaS78yJ7DEZSft7WwfV8WttPnmldo8WvQqlSgz2nuiQV
	 VvGmEHJid3nWngjHAhxYxxP8htzZkR+a5Z2ftjZv9QEnP/Aie9oB6vrPc49lf2VP9sPSv
	 /bdVjLaQn6IITQpsDJ9kJSq/C/u58HPgY/8FL4d636KpT35x4nxFZaEz4JeGP2KFVGV1e
	 3vGgoExUio+jp8G2nvH9kH1g94jkidrByRgpgFxLrN6k0pl58n0WVaD2CilgE1AY+g4fw
	 KRI6S0hevFAic+peQlOm86Ryw816557uEu5wa1BOsgXyYmwxfg4eKVtAEqEBnkTmQ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BmaPrYtAfoPCPqir6Cw2CMTTXwHqKeFnk38s+lptxMc=;
	b=qhaYRpF+Ul3l2QR355Pvfv5WASKjm7SH4EexCf9SWbU/zDOTeGYjL+JSYYo2ploCF0vt
	 sZiSoW6TE7Pwfju6S9hOICA+gZgfqM7NvazefAsPBqdfgp0IKgM2YKpm0T+97BQv5ylAz
	 nZyEjS5symuYLqwgZ7TBp7lGX1VaXWOdtHPR1MhUdIBftULjhKd0wf27RQvUC3sT0yrcg
	 wvERHKl3w0riObyyfKHlzoLTC1Fw6Dgx8YzWTSfcWr+6pXrchExXL86tCba4PzpcKKILD
	 /0bH/dNn8owyZ6MSaMCE7Bpe+itMZFhixEsp3TZuy383sB2cPq0PZwPUGETh9/kfdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSICdfE+;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB37D606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 22:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB37D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSICdfE+
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so8904939f8f.1
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990310; x=1796595110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:to:subject:from:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BmaPrYtAfoPCPqir6Cw2CMTTXwHqKeFnk38s+lptxMc=;
        b=JSICdfE+ReQBmf8Mi1H7kf5nWpe3HQT5aLaas9F2yJ81GIzvlpRiT70d1vH99gDvVc
         M7LjTQWhVoL2vYspQ4eSK4nnQXoYQiNiej6MTXMjQYFI3bviF7TPAFclxugb5KIV4qCg
         ykdSeyeIz7x7XDoQS8TKz4DQUOw+IqgngGvmnkJ0xaQSqGB8IMDWpbdttt0gZhEJqwTn
         TR1goOK1F67mHuk+4zQn+vI7GRMhQhKS61s+CF8InIJeQZHscZcXHv7b4eKvXlfc6u7Q
         18+ukesi8k5y8C/9KGGxfBRM+o1KtiyN3LdZpIoXrRnORv6vIa7QoCrBIRh9p19k0cu6
         GTFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990310; x=1796595110;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:to:subject:from:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BmaPrYtAfoPCPqir6Cw2CMTTXwHqKeFnk38s+lptxMc=;
        b=2Y11tSNQ2VGzp3kMqMI1Cv1jYj6AqBG8qD4n9mzjC8caQSbSFirR5Dw6NxZuL3e/0u
         0+0j7tjTuEGsbNZ+k+hY+bz3BWlbe8FApKiIIyFE8BUm6YCup6zSlvxzfdNJUQiO7u5G
         /zO2b6yduz6CPuZsE1KH9ANB7dUekvyZkOInsTHf0TOcc4zrOF1Ny3eUZAFN3wTP4bR7
         Ai+D3csIJIe5AfTZigrACGx/K2Dog1kwGLxczw9cXlzuY5YRawDyngUjroCE+K6cYl8R
         JbavVZa75wDiqc5p85G3oSXlm7TGzmfQzdOEtAk2amQG7g/b4bNoOxgYm+nLVAxaxuRf
         MPbQ==
X-Forwarded-Encrypted: i=1; AL+hErGLlCt5aKDoUqPMq1wXdgxlaX1Zjt/Tp0ueNp0U3duFngkeymfTrOwVFvwbSclRCb1RYzZTmvUQ8T8eJydKSQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z80TXZm7yoxYvZDudLLyABOgxxs88L/ethc1Q3Pi6KwL8+Jxxjk
	aCCP8vea1bfH29/7CJwwDMpa8qGWbLUpmuvtbATmhBcooR9qiH7SyWlD
X-Gm-Gg: AZFdTZcGLB1tK9ZNM7vdX44vjDRnMNlF7T+PdkIUTcSISUnvmFa0KdYbjuLWzIb2w6i
	geL2hXlWL3Kt2Zi9E9K6t7lAKbBNoni5JBto9pkwgomwvd4DKFCzbnR5jb71aBJ1V3NtNs80ss6
	XF2Vz0F5yn0Ze8rnI0T49gvOZ89IS/zCvL0Gl3QEdXYnlMvHbw0idMmnvh0kVrupENnL4QfYdmo
	+2eUWgaKzjOWqHuXWf0Ye32E16EIuAIwWhDcJK4G6saJ13ETqqrcIvsejPB+MgRbJcUN8GtP1o9
	uuXtDdIk77lwoJsxdjuOUudDP4MMxID5jEFpek066TA9rkDJg07qJ++CKfDotCvc9od32UqQts7
	5c1ynbd1noePgMKvLo8gC7DyEEKwkGwCLOm3xl/1HKdv5gaOJBgHtGkRRTqu+S9h5AzUhBSznBL
	UjkGCyweUpZ4vme3DZmVOhM5VJ25H/VaGwQRp82Tkz0a7lRozc7qbvWyQfzUnr7/ky3Hb6idOLX
	Vv2DfhcX5ageVz38FnVGxFvLJAr1g7AC37gCz5hqmlBONFm3h9jowWE0h+zlaGOVJroX0OqelHK
	HkE5fa5frifyA4NmWTbK2Na+L+ZKxdJ/RD4R
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr355901335e9.9.1795990309983;
        Sun, 29 Nov 2026 14:11:49 -0800 (PST)
Received: from [192.168.1.6] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm806018595e9.1.2026.11.29.14.11.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:11:49 -0800 (PST)
Message-ID: <1de30408-2512-4df0-b5fb-2e04b732aad2@gmail.com>
Date: Mon, 30 Nov 2026 00:11:47 +0200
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
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next 4/5] wifi: rtw88: pci: Add functions to support
 older chips
To: Ping-Ke Shih <pkshih@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
References: <2033f1b1-fb12-4a04-aef4-923590e64463@gmail.com>
 <35e9d20a-4f0c-42c3-9d06-358a5620251c@gmail.com>
 <f7a9c585-3c3b-4818-a262-6c9f8103387a@gmail.com>
 <fd5ab121d9214a299f8ff72a18a83fe2@realtek.com>
Content-Language: en-US
In-Reply-To: <fd5ab121d9214a299f8ff72a18a83fe2@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 25/11/2026 03:52, Ping-Ke Shih wrote:
> Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>> On 24/10/2026 02:02, Bitterblue Smith wrote:
>>> Add pci_old.{c,h} to support older chips, like RTL8821AE and RTL8812AE.
>>> They handle the PCI communications differently.
>>>
>>> Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
>>> ---
>>>  drivers/net/wireless/realtek/rtw88/Makefile  |   2 +-
>>>  drivers/net/wireless/realtek/rtw88/pci.c     |   9 +-
>>>  drivers/net/wireless/realtek/rtw88/pci.h     |   6 +
>>>  drivers/net/wireless/realtek/rtw88/pci_old.c | 522 +++++++++++++++++++
>>>  drivers/net/wireless/realtek/rtw88/pci_old.h |  39 ++
>>>  drivers/net/wireless/realtek/rtw88/reg.h     |   3 +
>>>  drivers/net/wireless/realtek/rtw88/rx.h      |   4 +
>>>  drivers/net/wireless/realtek/rtw88/tx.h      |   5 +
>>>  8 files changed, 584 insertions(+), 6 deletions(-)
>>>  create mode 100644 drivers/net/wireless/realtek/rtw88/pci_old.c
>>>  create mode 100644 drivers/net/wireless/realtek/rtw88/pci_old.h
>>>
>>> diff --git a/drivers/net/wireless/realtek/rtw88/Makefile
>> b/drivers/net/wireless/realtek/rtw88/Makefile
>>> index 6889b3796449..d4007ca2b2ca 100644
>>> --- a/drivers/net/wireless/realtek/rtw88/Makefile
>>> +++ b/drivers/net/wireless/realtek/rtw88/Makefile
>>> @@ -110,7 +110,7 @@ obj-$(CONFIG_RTW88_8814AU)        += rtw88_8814au.o
>>>  rtw88_8814au-objs            := rtw8814au.o
>>>
>>>  obj-$(CONFIG_RTW88_PCI)              += rtw88_pci.o
>>> -rtw88_pci-objs                       := pci.o
>>> +rtw88_pci-objs                       := pci.o pci_old.o
>>>
>>>  obj-$(CONFIG_RTW88_SDIO)     += rtw88_sdio.o
>>>  rtw88_sdio-objs                      := sdio.o
>>> diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
>>> index c51ad15cfba7..35f45e3ede81 100644
>>> --- a/drivers/net/wireless/realtek/rtw88/pci.c
>>> +++ b/drivers/net/wireless/realtek/rtw88/pci.c
>>> @@ -16,7 +16,7 @@
>>>  #include "mac.h"
>>>
>>>  static bool rtw_disable_msi;
>>> -static bool rtw_pci_disable_aspm;
>>> +bool rtw_pci_disable_aspm;
>>>  module_param_named(disable_msi, rtw_disable_msi, bool, 0644);
>>>  module_param_named(disable_aspm, rtw_pci_disable_aspm, bool, 0644);
>>>  MODULE_PARM_DESC(disable_msi, "Set Y to disable MSI interrupt support");
>>> @@ -32,8 +32,7 @@ static const u32 rtw_pci_tx_queue_idx_addr[] = {
>>>       [RTW_TX_QUEUE_H2C]      = RTK_PCI_TXBD_IDX_H2CQ,
>>>  };
>>>
>>> -static u8 rtw_pci_get_tx_qsel(struct sk_buff *skb,
>>> -                           enum rtw_tx_queue_type queue)
>>> +u8 rtw_pci_get_tx_qsel(struct sk_buff *skb, enum rtw_tx_queue_type queue)
>>>  {
>>>       switch (queue) {
>>>       case RTW_TX_QUEUE_BCN:
>>> @@ -675,8 +674,8 @@ static void rtw_pci_deep_ps(struct rtw_dev *rtwdev, bool enter)
>>>       spin_unlock_bh(&rtwpci->irq_lock);
>>>  }
>>>
>>> -static void rtw_pci_release_rsvd_page(struct rtw_pci *rtwpci,
>>> -                                   struct rtw_pci_tx_ring *ring)
>>> +void rtw_pci_release_rsvd_page(struct rtw_pci *rtwpci,
>>> +                            struct rtw_pci_tx_ring *ring)
>>>  {
>>>       struct sk_buff *prev = skb_dequeue(&ring->queue);
>>>       struct rtw_pci_tx_data *tx_data;
>>> diff --git a/drivers/net/wireless/realtek/rtw88/pci.h b/drivers/net/wireless/realtek/rtw88/pci.h
>>> index 5ab78ba3255d..92532f842ebc 100644
>>> --- a/drivers/net/wireless/realtek/rtw88/pci.h
>>> +++ b/drivers/net/wireless/realtek/rtw88/pci.h
>>> @@ -144,6 +144,8 @@
>>>  /* IMR 3 */
>>>  #define IMR_H2CDOK           BIT(16)
>>>
>>> +extern bool rtw_pci_disable_aspm;
>>> +
>>>  enum rtw_pci_flags {
>>>       RTW_PCI_FLAG_NAPI_RUNNING,
>>>
>>> @@ -268,6 +270,10 @@ extern const struct dev_pm_ops rtw_pm_ops;
>>>  extern const struct pci_error_handlers rtw_pci_err_handler;
>>>  extern const struct rtw_pci_gen rtw_pci_gen_new;
>>>
>>> +u8 rtw_pci_get_tx_qsel(struct sk_buff *skb, enum rtw_tx_queue_type queue);
>>> +void rtw_pci_release_rsvd_page(struct rtw_pci *rtwpci,
>>> +                            struct rtw_pci_tx_ring *ring);
>>> +
>>>  int rtw_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id);
>>>  void rtw_pci_remove(struct pci_dev *pdev);
>>>  void rtw_pci_shutdown(struct pci_dev *pdev);
>>> diff --git a/drivers/net/wireless/realtek/rtw88/pci_old.c
>> b/drivers/net/wireless/realtek/rtw88/pci_old.c
>>> new file mode 100644
>>> index 000000000000..464b57d8a629
>>> --- /dev/null
>>> +++ b/drivers/net/wireless/realtek/rtw88/pci_old.c
>>> @@ -0,0 +1,522 @@
>>
>> [...]
>>
>>> +
>>> +static void rtw_pci_old_clkreq_set(struct rtw_dev *rtwdev, bool enable)
>>> +{
>>> +}
>>> +
>>> +static void rtw_pci_old_aspm_set(struct rtw_dev *rtwdev, bool enable)
>>> +{
>>> +     struct rtw_pci *rtwpci = (struct rtw_pci *)rtwdev->priv;
>>> +     struct pci_dev *pdev = rtwpci->pdev;
>>> +
>>> +     if (rtw_pci_disable_aspm)
>>> +             return;
>>> +
>>> +     if (enable) {
>>> +             pcie_capability_set_word(pdev, PCI_EXP_LNKCTL,
>>> +                     PCI_EXP_LNKCTL_CCC | PCI_EXP_LNKCTL_ASPMC);
>>> +
>>> +             pcie_capability_set_word(pdev, PCI_EXP_LNKCTL,
>>> +                                      PCI_EXP_LNKCTL_CLKREQ_EN);
>>> +     } else {
>>> +             pcie_capability_clear_word(pdev, PCI_EXP_LNKCTL,
>>> +                                        PCI_EXP_LNKCTL_CLKREQ_EN);
>>> +
>>> +             pcie_capability_clear_and_set_word(pdev, PCI_EXP_LNKCTL,
>>> +                     PCI_EXP_LNKCTL_CCC | PCI_EXP_LNKCTL_ASPMC,
>>> +                     PCI_EXP_LNKCTL_CCC);
>>> +     }
>>
>> Is this the right way? rtw88 (pci.c) never writes PCI_EXP_LNKCTL,
>> only reads it. Instead it uses DBI writes to RTK_PCIE_LINK_CFG to
>> enable or disable BIT_L1_SW_EN and BIT_CLKREQ_SW_EN.
> 
> The rtw88 should not change the PCI standard capability normally,
> because it should be PnP, BIOS or OS assign the values.
> 
> The RTK_PCIE_LINK_CFG is Realtek proprietary settings. rtw88 should
> control this only.
> 
> About the DBI is an interface to access PCI configuration via 
> register space. Mostly, it can be replaced by pcie_capability_set_word()
> (and its friends). 
> 
>>
>> rtlwifi writes PCI_EXP_LNKCTL as above, and additionally always
>> writes RTK_PCIE_LINK_CFG to enable BIT_L1_SW_EN and BIT_CLKREQ_SW_EN
>> in _rtl8821ae_enable_aspm_back_door().
>>
>> rtlwifi writes PCI_EXP_LNKCTL only when the device is probed, whereas
>> rtw_pci_old_aspm_set() runs when LPS is enabled/disabled.
> 
> I have no idea about old design. What current rtw88 and rtw89 do is
> suggested by hardware designers. 
> 
>>
>> Does the comment in rtw_pci_link_cfg() apply to this older design?
> 
> Yes.
> 
>>
>>         /* Though there is standard PCIE configuration space to set the
>>          * link control register, but by Realtek's design, driver should
>>          * check if host supports CLKREQ/ASPM to enable the HW module.
>>          *
>>          * These functions are implemented by two HW modules associated,
>>          * one is responsible to access PCIE configuration space to
>>          * follow the host settings, and another is in charge of doing
>>          * CLKREQ/ASPM mechanisms, it is default disabled. Because sometimes
>>          * the host does not support it, and due to some reasons or wrong
>>          * settings (ex. CLKREQ# not Bi-Direction), it could lead to device
>>          * loss if HW misbehaves on the link.
>>          *
>>          * Hence it's designed that driver should first check the PCIE
>>          * configuration space is sync'ed and enabled, then driver can turn
>>          * on the other module that is actually working on the mechanism.
>>          */
>>
>> (I'm looking at this again because BIT_CLKREQ_SW_EN is required
>> for Wowlan. The card can't wake the laptop unless this bit is set.)
> 
> I'll check this bit internally and get back to you if any input. 

Then I guess I will delete rtw_pci_old_aspm_set() and rtw_pci_old_clkreq_set().
Instead I will add dbi_read8 and dbi_write8 members to struct rtw_pci_gen and
make use of the existing rtw_pci_aspm_set() and rtw_pci_clkreq_set().
