Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798319240;
	b=3V2k/lajKNaSSPy4iazP45drSxx7Bhog5kToeXUiIPR2GP7dEWw/fMi/2E1h4xZCN1ge
	 5+ZqQn0UyfvOSXfKkaUXff43usUxkMjwLEXVs1BsEOrmQHoQHXIwTyr25n7SboYouN078
	 Dq6B8BnLiAieOvs7HFI4ESYSRF4MlB0QJlNrwwWVXZ5wbpI+OFkX3xbfayzij09iuVHBd
	 go+MuBfkl0aBDjCzlRpCkBo5ELutJHq5FSJuSwlyBmZYzo+B217hiFR7AUWIB9NGOKQtJ
	 Z8ct4QY6peM7c82NeqQG7P8wm6vcL3J2c6vavQSidRJDmRo45I5GRHW+mjxaRrJYoqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
	b=NCyq2sJieZZYwRdDAzQqs5XVxKPsIWB8OfuHr4njdfGFinUyOX7w9Sez/eFKooYtmEvx
	 CB8Ymcc94l0Inx2oU8Ep2HahahyW1oa1RnMkRdsiqpJ7dk5/kDQ12YNmD8pHDfunzgpGt
	 Lu3/qyOIUugU4dA6HXgjmEFk8znQ/hrzjAHZkPu9U6ZIpA21Sm9QZvSkOlEU3VHd+yfQf
	 jtqcdgyDn9rmUWyDWyKh7l2N8m8y6HM/sd/H370VOHutofg9ymboCm5V6MRoZnHziBNGz
	 dIu6EtLt4e2Bkpjoey2MsikImeATW0J02cgGijjigSKUgT3PAmnyBptQhudxA/2/7PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AitpDUmZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6862606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 21:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6862606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AitpDUmZ
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-5848dfa44b7so2321268b6e.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:07:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798319238; cv=none;
        d=google.com; s=arc-20260327;
        b=DL3TgapVmmM+VgnEKt9Qxn3SaC5tMOmGds8bVY3WndUf+zLDyUaOcSq1v6muI0O2x5
         STnCGw8vxd+RDUvak1NFvy9Cqnj/aZsQP44OsTpObQJcXkOPESyoG9eTLDz3adHGprv1
         iXv5p9ahMMohFNeaclalxoe4J8YnY+44d8Y5b/FEuHHFWO3DC57D83CAQwYg6e/m6VS3
         KkFNISWNl86RL4WbB4lGJXKOpOvqbCvnq4RrwkIav9XRUDodTIOy1kRi2XRzJS9V8cjs
         4iNuil2D8I1+Qoi57gQonLYyQxpgJyp3DoBv4mv3oUZ139R2suanzKyKW7cmZ0b9v6++
         lrGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        fh=iWlLxRtAAMnTzIj94Uzisi8PEFYskmEBd7uz6sZFY8c=;
        b=f5HoeDrUIan20pMzaCO8+1CZDp2Vu8lvkmfw1HwNz32LEWtrvoVRfciEuxoij2JN8a
         iDCn4rcoR6kU7eQfzqJ1d4PUewxZUmKHU0Jo1AxfgSJuE19Gkp75Hbj7or2+75cWCmql
         NYmSKj1YP457I24ZhdYi6z8tjTATur1tb+uiTCAnYzanfysjPNn8Dl7yNyzeVPom/G7v
         bfqFoWV59X5Yd5lu4MtAjBPUmZeuhvKPFBCac6FmLUeX9ipdtoiszVMhICto02PuiPbs
         0IFMF6qN4eN1XdHPM3L/8PN87bFdIFcNQhffTSDFOkR8o4YrQ1P8/PYR2NU0IptVKD6Z
         h49w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319238; x=1798924038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        b=AitpDUmZmM33Ky8VVtwqAADCPbspLMD8vuwgHhue41xpGrYVZPltsO+DZsJsVyb17i
         klWs5obpHPzzL4VNBEnXaTZuPAeVht97zd7wycFbxCTQ73ONvIQtOZZO5eOmaQ+1V4D6
         gKBq+Wqvfu1Hd6egBh/AqLUw/H0t8uzAgjvvnwLeABEf15bI5iKHIeSz1ucTX0tZgae5
         i5NYadFGNGnWYF1SLy4i7gHNsuGkffjI/da4HA+8DqZG+PcTNyL4VCIu1LXohUl1rii5
         fsv0hWUBAIEzugUCdRy757snkVqWFywd4722QX9EKMN3B6TUGT3pmrINTo9d/pkCpbTf
         FVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319238; x=1798924038;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PigpHAishVSYNusd+ZiRJ/56IGB+raJBFOwaz2xAIoI=;
        b=QU8QDE2mJAqdgyllY1KkmLot7J1MDnwA1vrO8f2/Y9s/nj9zmNG+tY0/Vnc2g5sLEv
         W999w5ThApVq7zd/NUTvbGMk+c1xop/CnfPfLQWwxFkB23ztgQU8Yq8+PZgdFFiFH6Db
         atHzwVcY6QdEqyZJo2mYpmxmKUlIDVM4jzBK73BSTXW2TuO367ieTBKexmv7VOqvap/6
         IgLBQvAjbH3Ju1FBvpqlSabVtqtS2VyEBbasd6gmksHS9l7AYrxD7dbVqjz4VytmXvec
         WoOD7HhHFwadjiesaf6ua5kiP+HgLQZXl7NXt9YqEmIT77xMelMtMZHsOAZUhCFimPJ4
         Hmng==
X-Forwarded-Encrypted: i=1; AL+hErG8n6kvGyNExvu/Szl519cajPgOCpyBa4w7su27ECXuC7Fsj7Cjr4F0CLaSZAAGeHu9LCz7Cl4eIUdxInvZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHql+82I1Vie5yr5WtCbn+lka+bKQPniZH9+f7e7agR5/X3NkK0
	tuvcnTel4CV2+xtarPtWhlNM0TxT2Mg672If2Siw3xHgOSGjoO195GT4dFjOe7jOJn0c+fC9BAF
	SXQaoaLnUQ8sI/1MVwvtoiQSDONd9yy0=
X-Gm-Gg: AZFdTZeTS68cKtJkNn1bcliaihdtLLcNALvF4DaSxx16nWMWqSwwGXPPGRX8m+TQ1uy
	TGfWjL+YioqMlp9/z8I4Wf82IQEtsgp+sE4NPBkvtsMzDMJNalmqpMZ5dJYfpOMxr9DAJdakWzz
	VeSHuJbFz691bX30qwMFb7eGmsEVJUCE3urDtcZHpONUastff6dbu+XoERv+J8ofdTi3q9AOQZa
	pkIaQkCJKCDprRPqCrWxIfBQxuiSeG09lHCB7HIoy5ETwamwUvLOoQWqCRdRk7BrPxXBeNi27ET
	X5GlIZ78+86X7PV9fon2mjwGJtalcqvve9CTstGUVGdO96danCKv9+yk6yK1yNRE/e+Kl+UAOZA
	6ZuHnvX2tTK8+uBMcygCdlE/DuLUdC0/86dw7sDM7NwGGXQ78hqc4+Oq8sK/agRpXF3bugncwzX
	wBWigHWsHKo9AhhKF+
X-Received: by 2002:a05:6808:10d2:b0:589:6b54:fa9c with SMTP id
 5614622812f47-589a3974c2amr13884023b6e.58.1798319238539; Sat, 26 Dec 2026
 13:07:18 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com> <20261221-sp11-5g-dt-v2-2-88a5dc3ecf74@gmail.com>
In-Reply-To: <20261221-sp11-5g-dt-v2-2-88a5dc3ecf74@gmail.com>
From: Dale Whinham <daleyo@gmail.com>
Date: Sat, 26 Dec 2026 21:06:41 +0000
X-Gm-Features: Aa3M54qDVbk5Q9z-BqJM4ZF_z-CeaKksT_fVJyCaOaXyUOVYkzyRMnywnuRwfCM
Message-ID: <CAFcmK8iynhF3qQFq=Zf_du446G9S4eaR0YVPFH4_HxT-wr_oaA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and OLED)
To: jimmie.lin@gmail.com
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 02:55, Haipeng Lin via B4 Relay
<devnull+jimmie.lin.gmail.com@kernel.org> wrote:
>
> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add devicetrees for the 5G variants of Surface Pro 11 (Snapdragon):
> LCD, X1P-64-100 and OLED, X1E-80-100.
>
> The 5G variants have a Snapdragon X65 Modem (SDX65 17cb:0308) on pcie5.
> UEFI powers up the modem and leaves it running (gpio221 VPH load switch
> and PM8550VE gpio4 power-on high, PERST# released).
> Windows does not power it on from ACPI, only off or power cycles it.
>
> Describe the pcie5 supplies and pins in the common
> x1-microsoft-denali.dtsi and model the VPH switch there as a boot-on
> fixed regulator, to keep modem power and the power-on line as left from
> UEFI (same behavior as X1 CRD, X13s, and SP9 5G). pcie5, its PHY and the
> regulator stay disabled in the common file. The LCD and OLED 5G board
> files include the corresponding non-5G board file and enables these
> nodes, to keep pcie5 or modem rail enablement out of non-5G units.
>
> Also add EL2 variants similar to other X1 boards.
>
> The pins match the Qualcomm reference design and verified against
> Windows ACPI and UEFI state:
>
> - CLKREQ# on gpio150 (pcie5_clk), pull-up, 2 mA, from the PCIe5 D0
>   power-engine entry in the DSDT.
> - PERST# on gpio149, no pull, from the PCIe port helper's per-port
>   reset list.
> - WAKE# on gpio151: ACPI exposes only a virtual interrupt for this port,
>   so this is the reference-design pin.
> - The modem's VPH load switch enable on gpio221, 4 mA, no pull, as
>   left from the UEFI.
>
> Tested on a Surface_Pro_with_5G_11th_Edition_2077 (LCD): the link
> trains at Gen3 x2 as under Windows, the modem boots its own firmware
> into mission mode, and with the matching MHI MBIM channel config it
> registers and passes data over 5G NR.
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>  arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi  | 71 ++++++++++++++++++++++
>  .../dts/qcom/x1e80100-microsoft-denali-oled-5g.dts | 24 ++++++++
>  .../boot/dts/qcom/x1p64100-microsoft-denali-5g.dts | 24 ++++++++
>  4 files changed, 123 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 9072da5c3848..e5ba2478587a 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -570,6 +570,8 @@ x1e80100-medion-sprchrgd-14-s1-el2-dtbs     := x1e80100-medion-sprchrgd-14-s1.dtb x1
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-medion-sprchrgd-14-s1.dtb x1e80100-medion-sprchrgd-14-s1-el2.dtb
>  x1e80100-microsoft-denali-oled-el2-dtbs        := x1e80100-microsoft-denali-oled.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-denali-oled.dtb x1e80100-microsoft-denali-oled-el2.dtb
> +x1e80100-microsoft-denali-oled-5g-el2-dtbs     := x1e80100-microsoft-denali-oled-5g.dtb x1-el2.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-denali-oled-5g.dtb x1e80100-microsoft-denali-oled-5g-el2.dtb
>  x1e80100-microsoft-romulus13-el2-dtbs  := x1e80100-microsoft-romulus13.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1e80100-microsoft-romulus13.dtb x1e80100-microsoft-romulus13-el2.dtb
>  x1e80100-microsoft-romulus15-el2-dtbs  := x1e80100-microsoft-romulus15.dtb x1-el2.dtbo
> @@ -596,5 +598,7 @@ x1p42100-lenovo-thinkbook-16-el2-dtbs       := x1p42100-lenovo-thinkbook-16.dtb x1-el2
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
>  x1p64100-microsoft-denali-el2-dtbs     := x1p64100-microsoft-denali.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
> +x1p64100-microsoft-denali-5g-el2-dtbs  := x1p64100-microsoft-denali-5g.dtb x1-el2.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)        += x1p64100-microsoft-denali-5g.dtb x1p64100-microsoft-denali-5g-el2.dtb
>  x1p42100-microsoft-sp12in-el2-dtbs     := x1p42100-microsoft-sp12in.dtb x1-el2.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)        += x1p42100-microsoft-sp12in.dtb x1p42100-microsoft-sp12in-el2.dtb
> diff --git a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> index cc7cbd46c0d7..a545ee86234d 100644
> --- a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
> @@ -324,6 +324,29 @@ vreg_wcn_1p9: regulator-wcn-1p9 {
>                 vin-supply = <&vreg_wcn_3p3>;
>         };
>
> +       /*
> +        * Switched VPH rail for the SDX65 modem, only populated on 5G SKUs.
> +        * UEFI powers the modem up and leaves it on.
> +        * Leave its power-on line (PM8550VE GPIO 4) untouched.
> +        */
> +       vreg_wwan: regulator-wwan {
> +               compatible = "regulator-fixed";
> +
> +               regulator-name = "SDX_VPH_PWR";
> +               regulator-min-microvolt = <3300000>;
> +               regulator-max-microvolt = <3300000>;
> +
> +               gpio = <&tlmm 221 GPIO_ACTIVE_HIGH>;
> +               enable-active-high;
> +
> +               pinctrl-0 = <&wwan_sw_en>;
> +               pinctrl-names = "default";
> +
> +               regulator-boot-on;
> +
> +               status = "disabled";
> +       };
> +
>         sound {
>                 compatible = "qcom,x1e80100-sndcard";
>                 model = "X1E80100-Microsoft-Surface-Pro-11";
> @@ -1016,6 +1039,24 @@ wifi@0 {
>         };
>  };
>
> +/* SDX65 modem, only populated on 5G SKUs which enable pcie5 and its PHY */
> +&pcie5 {
> +       vddpe-3v3-supply = <&vreg_wwan>;
> +
> +       pinctrl-0 = <&pcie5_default>;
> +       pinctrl-names = "default";
> +};
> +
> +&pcie5_phy {
> +       vdda-phy-supply = <&vreg_l3i_0p8>;
> +       vdda-pll-supply = <&vreg_l3e_1p2>;
> +};
> +
> +&pcie5_port0 {
> +       reset-gpios = <&tlmm 149 GPIO_ACTIVE_LOW>;
> +       wake-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
> +};
> +
>  &pcie6a {
>         vddpe-3v3-supply = <&vreg_nvme>;
>
> @@ -1258,6 +1299,29 @@ wake-n-pins {
>                 };
>         };
>
> +       pcie5_default: pcie5-default-state {
> +               perst-n-pins {
> +                       pins = "gpio149";
> +                       function = "gpio";
> +                       drive-strength = <2>;
> +                       bias-disable;
> +               };
> +
> +               clkreq-n-pins {
> +                       pins = "gpio150";
> +                       function = "pcie5_clk";
> +                       drive-strength = <2>;
> +                       bias-pull-up;
> +               };
> +
> +               wake-n-pins {
> +                       pins = "gpio151";
> +                       function = "gpio";
> +                       drive-strength = <2>;
> +                       bias-pull-up;
> +               };
> +       };
> +
>         pcie6a_default: pcie6a-default-state {
>                 perst-n-pins {
>                         pins = "gpio152";
> @@ -1309,6 +1373,13 @@ wcn_sw_en: wcn-sw-en-state {
>                 bias-disable;
>         };
>
> +       wwan_sw_en: wwan-sw-en-state {
> +               pins = "gpio221";
> +               function = "gpio";
> +               drive-strength = <4>;
> +               bias-disable;
> +       };
> +
>         cam_indicator_en: cam-indicator-en-state {
>                 pins = "gpio225";
>                 function = "gpio";
> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
> new file mode 100644
> index 000000000000..93d6a346e063
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include "x1e80100-microsoft-denali-oled.dts"
> +
> +/ {
> +       model = "Microsoft Surface Pro 11th Edition (OLED, 5G)";
> +       compatible = "microsoft,denali-oled-5g", "microsoft,denali-oled",
> +                    "microsoft,denali", "qcom,x1e80100";
> +};
> +
> +&pcie5 {
> +       status = "okay";
> +};
> +
> +&pcie5_phy {
> +       status = "okay";
> +};
> +
> +&vreg_wwan {
> +       status = "okay";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
> new file mode 100644
> index 000000000000..d62c329f9c10
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
> @@ -0,0 +1,24 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include "x1p64100-microsoft-denali.dts"
> +
> +/ {
> +       model = "Microsoft Surface Pro 11th Edition (LCD, 5G)";
> +       compatible = "microsoft,denali-lcd-5g", "microsoft,denali-lcd",
> +                    "microsoft,denali", "qcom,x1p64100", "qcom,x1e80100";
> +};
> +
> +&pcie5 {
> +       status = "okay";
> +};
> +
> +&pcie5_phy {
> +       status = "okay";
> +};
> +
> +&vreg_wwan {
> +       status = "okay";
> +};
>
> --
> 2.56.1
>
>

Tested on a non-5G Surface Pro 11 (X1E80100, OLED) to check that moving the
modem bits into x1-microsoft-denali.dtsi doesn't affect Wi-Fi-only units:
vreg_wwan, pcie5 and pcie5_phy stay disabled, GPIOs 149-151 and 221 are left
unclaimed, and Wi-Fi (pcie4) and NVMe (pcie6a) come up as before, with no new
warnings in the boot log.

Tested-by: Dale Whinham <daleyo@gmail.com> # Surface Pro 11 OLED (non-5G)

Best regards,
Dale
