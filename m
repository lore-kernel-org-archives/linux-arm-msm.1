Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930122;
	b=e0IMn9Es+AJXojXevgH2D5JXfu7T22NoX+3BfU83cG28BUv/+re+de7mij8iHj56pKba
	 Yyv9LlnsYjvho64v/E21Zf8yjWNC7EcHruj++Xf9PC1rCY8BBvIpefmYXv8fefc9Gt5jX
	 RZGR4ZWdIILSYIeTNssNGlSIZQH3T1QrDD1TaTCwYiQNEUhckX14UB+7B4QPiUwwX+c+s
	 dOYq7w0XSn8CnY32vEukqPDviJ/14ljVpokEFOZSP8dt9765IofX9O2vqd9dw/IzHdUC6
	 PxRJh3SjMVvsp5IPejEbYq78NIHiN6Kb4TmKqEd/GopdG59jpmclDFlBNLHK3+Eb9ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+0a1yub2+kpPE1mTFG2ek24pVTuYsnp3z0H+5C2u6tI=;
	b=Lydh08Z5gUeNDdG9arnhxZp8o3vpg1VD/9TiQrsEsiU73qULLblqvUNm2TH5H5uM9Dsi
	 j8I8GHYTGf0AtNSGRLVeGKsALeXY2q34gKI6SmUXd7vYQi0gWW8BFUnaMRNJk6HmN0BVl
	 SoyzAaY1h0k6SDU0gd8D3abZSuoXcT+P+tDnbQg762FVENy4s69XFlsJCONVfA10Q9n5+
	 8V71O29N2en5gAqZSgwRqEDZF4uN0MDu+mioj8EuvBYodCBIwlbBi+8Avpw5dNNnKk8W9
	 kUlylb8FAZ/gvc92Fxnx4iENCvVQ/rEJOvGfvTetiLTFEDTAAERkSXMaFDKwm3r8P6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P0fcB/pH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541C3606A324
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541C3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0fcB/pH
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51d158acc6so333503466b.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 21:28:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930121; cv=none;
        d=google.com; s=arc-20260327;
        b=U2iKwUk2fFtoq5RJIUBr9ib2Egn7X59lKhhitYR9lD3HxWWu6piEPU2+4QaYokcRxi
         s13LEqNJ6daX+utZN8bJ0MQaJDiVDdAbeW/EcjWMYwV4/fFf+uXb7d2VcYEWFCxApntv
         wbolgn6xDPDvIutv0jvrfZbuHPbGcutsNZ1Jd8+DyMZdWpD3BnG2GGpKoUS+/xLnCvRC
         h1hQdWl8+Cx9k/GpKp5nMiP+3dUa8+Ec7L7UgIogKXuNckc0lNtsvdaJf6TUPcZqtpxe
         MiswBWKlPgyEv12nLtIC04FcCd1pd19c/Q2MGx1LorGtBKZ6Wu/ROhft30FuiugUOp2e
         jEbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+0a1yub2+kpPE1mTFG2ek24pVTuYsnp3z0H+5C2u6tI=;
        fh=1MGkUfz/99xLgrjZGxVLGlbHX3cx9+vkcyoktO9IBWw=;
        b=f+nzej5Gy3am3hznbtwXbkV4Py5gHpCJFdP0LUBDrHB5Roo0bbZyQkU0MKNUwBIg9i
         FjAcVkIFKNQCKU7fe3JaXQGdppiOhEIo6EdIEul8VY8/H/AM4tIHiSCpiVqqz5iZUs78
         nuchAXlFXN7HaUGokBcCiBP2s+R1DR2lSMeqfhNb7+3Sh+kX0pawQzjJs3FT0MwFMcqi
         yXWcUxYK+tdZFEOrFan+AiUMW9z8AyfT9Em5S1GlRq3wvSPUlazJ/FMPEBj/U7s6NODN
         TdNN4br61DGijWkO+dBrAVVL/MZPakReV8FtBbeb4ZvygHe0NzEBD8x3yXekxzubljxz
         RiHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795930121; x=1796534921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0a1yub2+kpPE1mTFG2ek24pVTuYsnp3z0H+5C2u6tI=;
        b=P0fcB/pHOQDG9q5I5FnoNNYSiOgAyTjq2Z/tt0mJTLpPz4+vZyAgO1hiz2crjLQLDA
         O8Pjha5ZTPruSTo36xiPtZsHx2kkOGD47/+zj9vgaxsuf7N66ohpzQlrJOZV8IsJf6U3
         jDllA/yZfuY2go5MjIi8RdroEAf+77zcNq0ONk7Sxy2BlQ+bf5f2p/1QK5YWrA3sz/nU
         gWUA2FGHuZZtxkKOhirDVT8OUAPt8QKaCt+1JXQbkvJLLFyx9sxMnVmixH5oTm4Q6Zxt
         wYN5dJL14RfYwQqvaTu5ieCUbXZpq0LacCQVeW7WUkT37glg3jvmKpJITIwgF7W9YnyG
         TfOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930121; x=1796534921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+0a1yub2+kpPE1mTFG2ek24pVTuYsnp3z0H+5C2u6tI=;
        b=l9ED7sKGPf6ravJ9CIbpd8HdXbEJudvhwUYl2fKsjRqRK3zQSCWYkyJrA0H1r8l9Kc
         xUsuY93sZaPBRXj9yQXpD3sylhknOlgZSftEbFrjEaqyAePEJTYtX3RB0poNGHH5+ZBf
         huyeXZmfki4bL0cvstuDA7TpGGyQdFI06gJLV1hlhlNzcBawQgE5Q2/2sUQ2jQVqAKpD
         4zeYJO9ERuhVrCWiHvWKlvMbaS6mEBtSc5s8OP52R8adEAU3wbQUrPKCPIxhSD5sAxjN
         5Avpv5ddVyPKr7/hqaHODw/Vshxo/iEQSdBMTBIbqib+Kst8oJBevv0sDtEUrY3tj/7x
         javw==
X-Gm-Message-State: APuU4Z9pfKO4G21i0odWuAhbVXzKTaCgtMZIrr+U4w1DRVQxQcwqbacx
	5LnjPuKxRCvSD25CN3XNsfKsI99FZ9rkrOOgN4Ok6WJmoEeb6nzlh+FKQixNNzAFnxiJO4GYKph
	Mkv2DFBubix6XMbCt8HorNPAzqs2PZDw=
X-Gm-Gg: AZFdTZcKBfchZom0iNi3NU5THAqIvsQx5QVA3mAIiqp2VKk4f3A5rHOkCk21TVXhB5k
	y4V/lbD4BYQulzslRYUqzDJ3+TsJmE9TwI1iQUAY23+Hc3PEGLUgpfvknG8u2+VoMX/qmaKumPM
	uKPU2ffQ6ukijMe6CEmpXXIGHcHmXPtfjXXctSE8BXDkxPb4Jq1pzpJPk4X5nonCEpUoiBTVzjG
	nPtkMcxlEdlJ68Nm/NqN3wZ8FV0iNOIzmr7UaCEiaXQLVcXgOZ5ZDHu+6mODQSg7tWpvwxNluJj
	fLjWL0yQmxNAVk7QFesWg5Mi1BJQicEcZm+auXc4bWmOXAMO5FrhsZvnGfTB5VRTIw+p83l1OyL
	E+2aur1IhO4LJGLOzZJj5r6YTXbcTNTShhlxjUDlmbpVHRqU2AjDZV+o2tEVpqucp4LOiuEaeLk
	/NnGVHPZa1TrHzuvaKSgcoLZ0r3w+0JxroO4u6nYISvPuLIg==
X-Received: by 2002:a17:906:d54d:b0:c51:cbde:cbd7 with SMTP id
 a640c23a62f3a-c51cbded0bbmr812746666b.17.1795930120492; Sat, 28 Nov 2026
 21:28:40 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-sm7250-v15-0-492014ec0a52@gmail.com>
In-Reply-To: <20261126-sm7250-v15-0-492014ec0a52@gmail.com>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 29 Nov 2026 10:58:28 +0530
X-Gm-Features: Aa3M54pF6q18yQUobQnwaUX3n4srkMhXTg5xU4Ly8dj3Ez0n20mPez2oCohWU9M
Message-ID: <CAA-+ukL0g9_ODtW3Ww-nmMAkziCZktxj6W1FCib14Jc1QOPteg@mail.gmail.com>
Subject: Re: [PATCH RESEND v15 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 26 Nov 2026 at 10:28, Sreeshankar K <sreeshankar0910@gmail.com> wrote:
>
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
>
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
>
> This patchset is organized as follows:
> > Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
> RPMh clocks/power domains, GCC and cpufreq hardware).
> > Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
> > Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
> interrupt controllers, clock providers, power domains, and reserved memory.
>
> >-----------------------------------------------------------------------------<
> Merged patches:
> dt-bindings: arm: qcom,ids: Add SoC ID for SM7250
> soc: qcom: socinfo: Add SM7250 SoC ID
> dt-bindings: clock: qcom,rpmhcc: Document RPMHCC compatible
> clk: qcom: rpmh: Add SM7250 rpmh clocks
> dt-bindings: power: qcom,rpmhpd: Document RPMh power domain for SM7250
> pmdomain: qcom: rpmhpd: Add RPMh power domains
> dt-bindings: arm: cpus: Document Kryo 475 CPUs
> dt-bindings: interrupt-controller: qcom,pdc: Document SM7250 PDC
>
> Pending patches:
> dt-bindings: clock: Add SM7250 global clock controller
> clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> dt-bindings: thermal: lmh: Document SM7250 LMh
> thermal/qcom/lmh: Add support for Qualcomm SM7250
> dt-bindings: firmware: qcom,scm: Document SM7250 SCM
> dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
> arm64: dts: qcom: Add SM7250 devicetree file
> >------------------------------------------------------------------------------<
>
> Changelog [v15]:
> [PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> > Update the patch to fix apply conflicts with Linux 7.4-rc3
>
> Link [v14]: https://lore.kernel.org/linux-arm-msm/20261106-sm7250-v14-0-7d167e993f9c@gmail.com/t/#t
> Changelog [v14]:
> Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v13-0-355b65c6f764%40gmail.com
>
> Link [v13]: https://lore.kernel.org/linux-arm-msm/20261104-master-v13-0-355b65c6f764@gmail.com/t/#t
> Changelog [v13]:
> Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v12-0-57fbe9eef978%40gmail.com
> [PATCH v13 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> > Switch to match data mapping instead of hardcoded 4-4 cpu configuration.
> [PATCH v13 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
> > Add 6-2 cpu configuration LMh support for SM7250 SoC.
> [PATCH v13 8/8] arm64: dts: qcom: Add SM7250 devicetree file
> > Place the nodes in acesending order.
>
> Link [v12]: https://lore.kernel.org/linux-arm-msm/20261104-master-v12-0-57fbe9eef978@gmail.com/T/#t
> Changelog [v12]:
> [PATCH v12 1/6] dt-bindings: clock: Add SM7250 global clock controller
> > Move dt-binding definition to qcom,gcc-sm8250.yaml. The device tree
> schema of SM7250 matches with SM8250 for clock-controller node.
> [PATCH v12 5/6] dt-bindings: thermal: lmh: Document SM7250 LMh
> > Add LMh compatible.
> [PATCH v12 6/6] arm64: dts: qcom: Add SM7250 devicetree file
> > Remove cluster wise sorting of cpus.
> > Add LMh node.
>
> Link [RESEND v11]: https://lore.kernel.org/linux-arm-msm/20261029-master-v11-0-2c29e382162c@gmail.com/T/#t
> Link [v11]: https://lore.kernel.org/linux-arm-msm/20261016042432.824-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v11]:
> [PATCH v11 2/5] clk: qcom: Add Global Clock Controller (GCC) driver
> > Drop hw_ctl clock branches
> > Populate default values for GDSCs
>
> Link [v10]: https://lore.kernel.org/linux-arm-msm/20261015051926.13752-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v10]:
> [PATCH v10 2/6] clk: qcom: Add Global Clock Controller (GCC) driver
> > Update .halt_check and .ops are per the review.
>
> Link [v9]: https://lore.kernel.org/linux-arm-msm/20260901092447.3028-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v9]:
> [PATCH v9 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Make all clk_init_data instances const across the driver.
>
> Link [v8]: https://lore.kernel.org/linux-arm-msm/20260901070717.20513-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v8]:
> Same as v7. Resending the full patchset as v8 due to a transmission interruption during v7.
>
> Link [v7]: https://lore.kernel.org/linux-arm-msm/20260901064357.20055-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v7]:
> [PATCH v7 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Fixed missing (struct device *dev) in gcc_sm7250_clk_regs_configure
>
> Link [v6]: https://lore.kernel.org/linux-arm-msm/20260824150156.1310-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v6]:
> [PATCH v6 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Make all clk_init_data instances const across the driver.
>
> Link [v5]: https://lore.kernel.org/linux-arm-msm/20260824130437.2771-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v5]:
> [PATCH v5 13/13]: arm64: dts: qcom: Add SM7250 devicetree file
> > Reformat multi-entry phandle lists (domain-idle-states) to '<&a>, <&b>'.
> > Reformat multi-entry tuples and string lists (qcom,pdc-ranges, qcom,tcs-config, reg-names)
>   to one item per line.
> > Enable QUPv3 wrapper globally by dropping 'status = "disabled"'.
> > Move compatible property to first.
> > Remove clock-frequency property for timer.
>
> Link [v4]: https://lore.kernel.org/linux-arm-msm/20260821154030.2514-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v4]:
> [PATCH v4 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Update .fw_name with .index
> [PATCH v4 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> > Added missing capacity-dmips-mhz and dynamic-power-coefficient for cpu@300
> > Added power-domains for cpus and apps_rsc
>
> Link [v3]: https://lore.kernel.org/linux-arm-msm/20260821081125.4522-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v3]:
> [PATCH v3 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Updated the way of registering critical clocks.
> > Made some more clock critical.
>         GCC_VIDEO_XO_CLK
>         GCC_CAMERA_XO_CLK
>         GCC_DISP_XO_CLK
>         GCC_NPU_CFG_AHB_CLK
>         GCC_CPUSS_AHB_CLK
>         GCC_NPU_BWMON_CFG_AHB_CLK
>   These clocks are flagged as critical in gcc-lito.c
>
> Link [v2]: https://lore.kernel.org/linux-arm-msm/20260819152545.3934-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v2]:
> [PATCH v2 12/13] dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
> [PATCH v2 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> > Added SM7250 cpufreq hardware
>
> Link [v1]: https://lore.kernel.org/linux-arm-msm/20260818080754.4362-1-sreeshankar0910@gmail.com/T/#t
>
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---
Hello everyone, kindly review this patchset. I didn't get any
review for v15 after 2weeks of waiting. This is the RESEND patch of v15.

Regards,
Sreeshankar K
