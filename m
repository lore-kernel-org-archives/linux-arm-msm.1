Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025491;
	b=cvSMrhFXOabsb65sutv0emSp3L2ldyiItkkd251DXeEEVY8WrtmWh8S6f/RYsi0/EXAz
	 jW71RO7TyPtPLl+Illj2FHYXUanB5jtTaR3nkoc7GqGqJHG3U66U4gUB0D6N5nHWNPhW1
	 9hACeCtvZEFJgTnjYMcRhUDh/JVw7kVBEbU9vYLxUfUcibLgeR8VBVq+Xo08XnawxbMig
	 EyZerKsJyn9P57iLEg8ZM3uu3LWlSXSAldFKb/7m/UFM64HICz4WrJI6dsQ2+x5DTC9Ho
	 iKk7oH6OXpxVXj8Ov0iMlhJG2JdbOZbUf0LFyztieNKKq1dTTJs6uBywGdrbzvl4YfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S4Ka3RHgtaSle4W3CpdAQjFjDVR4KUH/Lb9lozwFhDA=;
	b=TnR+mNKe7YX+EbSPSVxBUB0gFLBHbXtvMR8w1sdlnzfBQtttyCCMVJ1EUsuCQjDy+SY9
	 JwNfmkMV/L3HCmZsoSTLw3HMThZez/GpWmY2Q0PYbefbdoQiGsmJ5voEMtiLEH7gAFFD3
	 yr+Y1jKfjfe95DqghYP1DeZoOAYvCyriX8CHaBn5IbNf5tQzGZgv0vIN4k5vl18TdxCDj
	 3OVV8VRUhYuULqttAIjf0Gcwc91jSdKSEX534N2vbxheLEYL5qw4fviqJ4dS1zYc2AxRc
	 9m0h9xxCVJ7+lkPgR/3qB9Ovyq44KC8CH/bRBViGvpkxLkHicpSdg466Kg/s5moRmkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DuLx7raC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD03E606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DuLx7raC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83DB11F000DE;
	Wed, 23 Dec 2026 11:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025491;
	bh=S4Ka3RHgtaSle4W3CpdAQjFjDVR4KUH/Lb9lozwFhDA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DuLx7raCVT/gS9/7+BoWnHnpx+NzAsV/1AB/qbfoGa9Lxn5XpNY1N1091cKj9WW4n
	 gDI0brMcfzpyj3V3utU2kvct4it0rHANHOIfk9tBeuMCl1j5752UTNlncM16YIGmdU
	 kFIQVo5Rr7fHw85T+9LH8EYUFOdSsBf6LI2lwwhx03PgsP0KvHy6V9zw8S/HtYgEGi
	 Awdi74hwD8vi/fSV6yBNPxxoeL/t556SUS2RULN/Rnrt3wT761nIkqwZtSpHSuxgtC
	 60K/5CBBkRl+iZLZGanosJ89buaNbp4CtuCbs/ZuznCJbMuYBb/e9j4l7BdmxPJS96
	 bi342T73yNd9g==
Message-ID: <sashiko-outbox-285990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] bus: mhi: pci_generic: add Rolling Wireless
 RW135R-GL and RW151 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanquan Zhong" <zwq2226404116@163.com>, linux-arm-msm@vger.kernel.org
In-Reply-To: <918b462c50b30e6da968540cd0b076e6bcd0c594.1797938360.git.zwq2226404116@163.com>
References: <cover.1797938360.git.zwq2226404116@163.com>
 <918b462c50b30e6da968540cd0b076e6bcd0c594.1797938360.git.zwq2226404116@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:31:31 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] bus: mhi: pci_generic: Rolling SDX35/SDX75 configs omit
  ready_timeout_ms
- [Low] bus: mhi: pci_generic: duplicate mhi_rolling_rw151_sp_events
  table
- [Low] bus: mhi: pci_generic: duplicate rolling-rw151 name for SP and
  MBIM profiles
- [Low] bus: mhi: pci_generic: hardcodes 0x103c instead of
  PCI_VENDOR_ID_HP
- [Low] PCI: pci_ids.h: single-driver PCI_VENDOR_ID_ROLLING_WIRELESS
  violates policy
- [Low] mhi: pci_generic: wildcard PCI_ANY_ID subdevice match for
  Rolling Wireless
--

commit 9803c9cdfd0389a5951e55fb150d89794b11bd5f
Author: Wanquan Zhong <zwq2226404116@163.com>

bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151 support

This commit adds MHI PCIe configurations and PCI ID table entries for Rolli=
ng
Wireless RW135R-GL (SDX35) and RW151 (SDX75) modems, including MBIM, QMI SP,
and HP OEM variants.  It also adds PCI_VENDOR_ID_ROLLING_WIRELESS to
include/linux/pci_ids.h.

> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index ca9ef4aaa0140..1621a5622e6fe 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -962,6 +962,112 @@ static const struct mhi_pci_dev_info mhi_netprisma_=
fcun69_info =3D {

[ ... ]

> +static const struct mhi_controller_config modem_rolling_generic_config =
=3D {
> +	.max_channels =3D 128,
> +	.timeout_ms =3D 8000,
> +	.num_channels =3D ARRAY_SIZE(mhi_rolling_generic_channels),
> +	.ch_cfg =3D mhi_rolling_generic_channels,
> +	.num_events =3D ARRAY_SIZE(mhi_rolling_generic_events),
> +	.event_cfg =3D mhi_rolling_generic_events,
> +};

[Severity: Medium]
Should modem_rolling_generic_config and modem_rolling_rw151_sp_config set
ready_timeout_ms =3D 50000?

Without ready_timeout_ms, mhi_ready_state_transition() and
mhi_sync_power_up() fall back to timeout_ms (8000 ms).  SDX75 and SDX35
use modem_qcom_v2_mhiv_config with ready_timeout_ms =3D 50000 because both
can take longer than 8 seconds to reach MHI READY during power-up or reset.

[ ... ]

> +/* SP (2099:1502): same as generic today; kept separate so SP-only tuning
> + * does not affect MBIM SKUs sharing mhi_rolling_generic_events.
> + */
> +static struct mhi_event_config mhi_rolling_rw151_sp_events[] =3D {
> +	MHI_EVENT_CONFIG_CTRL(0, 128),
> +	MHI_EVENT_CONFIG_DATA(1, 128),
> +	MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +	MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};

[Severity: Low]
As reported by Loic Poulain on v8 [1], mhi_rolling_rw151_sp_events is
identical to mhi_rolling_generic_events.  Can modem_rolling_rw151_sp_config
reuse mhi_rolling_generic_events directly until an SP-specific difference
exists?

[ ... ]

> +static const struct mhi_pci_dev_info mhi_rolling_rw151_sp_info =3D {
> +	.name =3D "rolling-rw151",
> +	.edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +	.config =3D &modem_rolling_rw151_sp_config,
> +	.bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +	.dma_data_width =3D 32,
> +	.mru_default =3D 32768,
> +	.sideband_wake =3D false,
> +	.edl_trigger =3D true,
> +};

[Severity: Low]
Should mhi_rolling_rw151_sp_info use a distinct name such as
"rolling-rw151-sp"?  Both mhi_rolling_rw151_info and
mhi_rolling_rw151_sp_info set .name =3D "rolling-rw151", which makes probe
logs and mhi_cntrl->name unable to distinguish the QMI and MBIM profiles.

[ ... ]

> @@ -1012,6 +1121,17 @@ static const struct pci_device_id mhi_pci_id_table=
[] =3D {
>  	/* Telit FE990B40 (sdx72) */
>  	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x1c5d, 0x2025),
>  		.driver_data =3D (kernel_ulong_t) &mhi_telit_fe990b40_info },
> +	/* Rolling RW151 (sdx75), SP variant (QMI); before MBIM wildcard */
> +	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_ROLLING_WIRE=
LESS, 0x1502),
> +		.driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_sp_info },
> +	/* Rolling RW151 (sdx75), MBIM SKUs same MHI layout */
> +	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_ROLLING_WIRE=
LESS, PCI_ANY_ID),
> +		.driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info },

[Severity: Low]
As reported by Manivannan Sadhasivam on v9 [2], can explicit tested
sub-device IDs be listed instead of PCI_ANY_ID here and for the 0x011a
RW135R-GL entry?

Rolling Wireless already ships incompatible QMI (0x1502) and MBIM layouts
under QCOM 0x0309, and 0x0309 is shared between SDX72 and SDX75 modems.  A
wildcard match can misbind unlisted or future SKUs to the wrong MHI channel
layout and EDL firmware image.

> +	/* Rolling RW151 (sdx75), HP variant */
> +	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x103c, 0x8fb8),
> +		.driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info },
> +	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x103c, 0x8fb4),
> +		.driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info },

[Severity: Low]
Can these HP entries use PCI_VENDOR_ID_HP from include/linux/pci_ids.h
instead of raw 0x103c?

> diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
> index 030c86dd6d67c..abf9ede859416 100644
> --- a/include/linux/pci_ids.h
> +++ b/include/linux/pci_ids.h
> @@ -2645,6 +2645,8 @@
>  #define PCI_DEVICE_ID_SPACEMIT_K1	0x0001
>  #define PCI_DEVICE_ID_SPACEMIT_K3	0x0002
> =20
> +#define PCI_VENDOR_ID_ROLLING_WIRELESS	0x2099
> +

[Severity: Low]
As reported by Manivannan Sadhasivam on v9 [2], should
PCI_VENDOR_ID_ROLLING_WIRELESS be defined locally in
drivers/bus/mhi/host/pci_generic.c alongside the other single-driver vendor
IDs?  include/linux/pci_ids.h is reserved for IDs shared by multiple driver=
s.

[1] https://lore.kernel.org/r/CAFEp6-0+UXCpzEirgRRVod_W8dn2RsEC79Wb9kNvebTL=
WRvyiw@mail.gmail.com
[2] https://lore.kernel.org/r/179704764848.3231.3739526086539040596.b4-repl=
y@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797938360.gi=
t.zwq2226404116@163.com?part=3D1
