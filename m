Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511516;
	b=0nCfzMZHNGqxg8pkFIPcZJN/r4G+kGNKGxTHau27KPRG2gID1GCZ9KAHp1dKSGlX6LYf
	 IeM/5LJuxMr0ALthnnR5tTRdewmjeqSJLgjf1UulJ46vhZUAdsROemUoCGa8xqrwUpc6Q
	 3T8UG9NaUAj6HU/5kidNEOFCrQC0i1Kcr7MgUHhUkJvt7tqxWUriMVTkB4TJPHptj6pgR
	 RrEErWjgKvHYeBxIUF5r4XFY/eEY6GLHzOuT0Vv4px5kQJIMwlusJc9XoJcJEzyR7uvbJ
	 b8YsfUiSi+TFichvrvTagmRqWh/rVh2Dxb4SGunALymXRDfHykQXX1ueE4skwAAQOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r1Piy/qPuf6a0jmf7BclWPTBh7u9shbjqMeuRYhRKlI=;
	b=yub4hoBgwqQoIPQPJCOpbVhvP3yCcpPBmcNVnngQti7eMIc2DsI1g+OyHHdJ6NltHTgy
	 a1ImyXdHbob6szK/XpiIz3Cby6rZrtaF/nmedxqA8vROMTlzuwJJypLJLt3oUbBrmjumF
	 mI2NfCKz8TXrFaxeMEA2C5CZrXOvQhS1KUZ09pk+Df3szkiemdcoFU3bY05cqyornmdfN
	 yC5YKOgHFWqYUWdQ6DbC7nqnEMmeGRlVZ0omIFqWspMH7bpMbQP0bAbwYegp8d6JF538X
	 zQt8+skGV2GLjK9py+yXSoEczKeU7jc7Yxgb8S/CZYe3NaogrGx2lvDuBUtK2/R2yrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpmoP+sq;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C409F606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C409F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpmoP+sq
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so774562a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511514; x=1798116314; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r1Piy/qPuf6a0jmf7BclWPTBh7u9shbjqMeuRYhRKlI=;
        b=jpmoP+sqoGYuiZ4zZiHFXm1DlT/rJvulTKMdasgZGRLEpYCRJ3wkfYkdNlfePY64bo
         oDzLs+d0nQ0NBAvkpc4tAMBz5YHT4Eo4DzlmucdSEqozOq3phr279izdXMFLil7q5O5u
         5jeewlksL5Xz7K8POb6Yi1BkbgXDxNqJjufT29fqsye7pnCOuye6jCYQVC1JyfkywcGv
         nQHyAg7zsfEI7HFDY2+FB5NTMyuTviKLQci1/mZnP/Vkw7LZEwJCkGG18ytwiGohi4Tr
         5TrogVbpjxaYruEIBd9+HKMFNHedD648fpeBTa/V15eEYr8J4sywkAMANtN7mqmZ5plT
         zJiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511514; x=1798116314;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1Piy/qPuf6a0jmf7BclWPTBh7u9shbjqMeuRYhRKlI=;
        b=Vl6JoJqsiTG13+0g5gjDo4E49h6PdLc0BCcPgQibJXQOWpN/MmElcy0wLDeVuyFk40
         4dyxkxHpdogtKPYFpQKpcUa/vCnwGUbhVBG2HyRrbPsEgVf6jd4bA/rSCl8z80L1ojvc
         1JSihx0qcHr7ONEkR2cJvFN56Y6n6snEf2TmVkqcZfd+6IcBkDvYy2XLHL3n65jDCB9c
         xb0dHnI7CpIhNLURq67q5eKasmIKJmtKD5BEL21D4qvUQolFgNYxZ4yN+PaZHcyG2B0u
         xMECZYv5Ev2Ju84FPN6q/DtfDnm1uUYz/RzAQLEyKTixV7SVkUDQg96z4X0tlccKTvPr
         otNw==
X-Forwarded-Encrypted: i=1; AL+hErH+voY19fcMxW3O1RuVr2TUfwXR8v37epo9rNH6bMBduJRKJ7nOQxTlPQz+0ignUghpXLMq1oBpYrD7fYQ+@vger.kernel.org
X-Gm-Message-State: AB4q+uEgl7sgthEAKydGqhA4M1e8Al1c7PfGrKTXltM9zG3+/3mK0T2Z
	G7DFH/yjN4MV9B3UgAftkgDAKq4Q0zQbGL3D6cWelH98pkmhMTdjdHn7
X-Gm-Gg: AZFdTZeGpkufxUKLpgdwRV7a1D5qz+VumvQO0tQprEi63OQHd+9n93akgWRiCnUtANY
	C+de49WkmfGVP6m4Jm8cvhxT3Tm6W7q4F+CO+NBZaG8i8UpuTDiukqZ6zyrRtDyGlAexVr/2gnq
	+19RW12o1gsbYCDbnSjgZdKyWGfmh+krBJGpova5C57pCBKUJFPiDqxBtCYyXllDsWVsnhoVtKy
	2MWUmsWpBzMRd4YBY4l+I4AHId9LMfdvE3VGaqLSxFqlqh5UeJs2lm0ztULnZQarN/+E89W5+cy
	+uNFUBZbmYjXpCgOnmQlcV3qVpmB55/Y0u3Nyar/v/Y5S0yZZpCt+RBZneSt6CJhHhpUxxfKi56
	zNhsjr1SsMQ58BWm4XDnY0iojm7XSe0jor97lJnDQABXfXeXHiHJINcAj4xY329QGzyGVfiqUD9
	fhr+c18lP+qbrwLeqZ/d1fEIyWtve6fYVj/ra80cMzfIEG75AKnOVrF0n98FhW/s5F36KPcX/Uj
	vdhjCyYp6JoxedClH0Bed17RbX7rKo+6xifQQ6RvR5FaMgUhHbKgdULrb2D18Usa11r7V3mh29x
	5TdTztK61Ufc/LJkjpO0uRa6W3H4gZvrmfRYpRE84PvJIrdFIgAWnkRuDOvyAWscn6H1plw=
X-Received: by 2002:a05:6402:50d1:b0:6c8:b9e5:51e8 with SMTP id 4fb4d7f45d1cf-6cb35294f5amr1055400a12.21.1797511513895;
        Thu, 17 Dec 2026 04:45:13 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm3064010a12.3.2026.12.17.04.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:45:13 -0800 (PST)
Date: Thu, 17 Dec 2026 13:45:12 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Souradeep Chowdhury <quic_schowdhu@quicinc.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Elson Serrao <elson.serrao@oss.qualcomm.com>, Pankaj Patil <pankaj.patil@oss.qualcomm.com>, 
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
Message-ID: <ayPUnHC5uhZCPZ8w@hekasnap.home.hekalab.eu>
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 23:07:47 -0800, Gopikrishna Garmidi wrote:
> Glymur has an Embedded USB Debugger connected to the primary high-speed
> UTMI path, allowing the SoC to be debugged over USB.
> 
> Add the EUD node with its register regions and PDC interrupt, and
> describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
> role switch. Keep the node disabled by default, because the driver fails
> to probe when the usb_0 controller is disabled, as on the QCBs.
> 
> Route the Type-C connector of every board that uses usb_0 through the EUD
> connector endpoint instead of the DWC3 high-speed endpoint, and enable
> the EUD on these boards, so that they can be debugged over their USB-C
> port. DWC3 allows a single remote endpoint, so all of them have to be
> switched together: the CRD and the laptops based on Glymur and Mahua.
> 
> Note that the connector now gets its USB role switch from the EUD, so
> these boards need the qcom_eud driver (CONFIG_USB_QCOM_EUD, built as a
> module in the arm64 defconfig) for the UCSI connectors to come up.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
>  .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      | 14 +++++---
>  .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  | 14 +++++---
>  .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  | 14 +++++---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 14 +++++---
>  .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 14 +++++---
>  .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 14 +++++---
>  .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    | 14 +++++---
>  arch/arm64/boot/dts/qcom/glymur.dtsi               | 38 ++++++++++++++++++++++
>  .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 14 +++++---
>  9 files changed, 110 insertions(+), 40 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts b/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
> index d2989f65dfe8..e833be842d57 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
> @@ -98,7 +98,7 @@ port@0 {
>  					reg = <0>;
>  
>  					pmic_glink_hs_in: endpoint {
> -						remote-endpoint = <&usb_0_dwc3_hs>;
> +						remote-endpoint = <&eud_con>;
>  					};
>  				};
>  
> @@ -227,6 +227,14 @@ m2_e_uart_ep: endpoint@0 {
>  	};
>  };
>  
> +&eud {
> +	status = "okay";
> +};
> +
> +&eud_con {
> +	remote-endpoint = <&pmic_glink_hs_in>;
> +};
> +
>  &gmu {
>  	status = "okay";
>  };
> @@ -577,10 +585,6 @@ &usb_0 {
>  	status = "okay";
>  };
>  
> -&usb_0_dwc3_hs {
> -	remote-endpoint = <&pmic_glink_hs_in>;
> -};
> -
>  &usb_0_hsphy {
>  	phys = <&smb2370_j_e2_eusb2_repeater>;
>  
> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
> index d8cc291c00b0..112aa6965279 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
> @@ -147,7 +147,7 @@ port@0 {
>  					reg = <0>;
>  
>  					pmic_glink_hs_in: endpoint {
> -						remote-endpoint = <&usb_0_dwc3_hs>;
> +						remote-endpoint = <&eud_con>;
>  					};
>  				};
>  
> @@ -339,6 +339,14 @@ m2_e_uart_ep: endpoint@0 {
>  	};
>  };
>  
> +&eud {
> +	status = "okay";
> +};
> +
> +&eud_con {
> +	remote-endpoint = <&pmic_glink_hs_in>;
> +};
> +
>  &rpmh_vregs_b_e0 {
>  	vreg_l8b0: ldo8 {
>  		regulator-name = "vreg_l8b0";
> @@ -843,10 +851,6 @@ &usb_0 {
>  	status = "okay";
>  };
>  
> -&usb_0_dwc3_hs {
> -	remote-endpoint = <&pmic_glink_hs_in>;
> -};
> -
>  &usb_0_hsphy {
>  	phys = <&smb2370_j_e2_eusb2_repeater>;
>  
> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> index 39d6706276b2..48293f3d2fc2 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> @@ -154,7 +154,7 @@ port@0 {
>  					reg = <0>;
>  
>  					pmic_glink_hs_in: endpoint {
> -						remote-endpoint = <&usb_0_dwc3_hs>;
> +						remote-endpoint = <&eud_con>;
>  					};
>  				};
>  
> @@ -500,6 +500,14 @@ vreg_s8f0: smps8 {
>  	};
>  };
>  
> +&eud {
> +	status = "okay";
> +};
> +
> +&eud_con {
> +	remote-endpoint = <&pmic_glink_hs_in>;
> +};
> +
>  &gpu {
>  	status = "okay";
>  };
> @@ -1090,10 +1098,6 @@ &usb_0 {
>  	status = "okay";
>  };
>  
> -&usb_0_dwc3_hs {
> -	remote-endpoint = <&pmic_glink_hs_in>;
> -};
> -
>  &usb_0_hsphy {
>  	phys = <&smb2370_j_e2_eusb2_repeater>;
>  
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 5960980a67dc..09d398c365ad 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -83,7 +83,7 @@ port@0 {
>  					reg = <0>;
>  
>  					pmic_glink_hs_in: endpoint {
> -						remote-endpoint = <&usb_0_dwc3_hs>;
> +						remote-endpoint = <&eud_con>;
>  					};
>  				};
>  
> @@ -453,6 +453,14 @@ vreg_s7f1: smps7 {
>  	};
>  };
>  
> +&eud {
> +	status = "okay";
> +};
> +
> +&eud_con {
> +	remote-endpoint = <&pmic_glink_hs_in>;
> +};
> +
>  &i2c9 {
>  	clock-frequency = <400000>;
>  
> @@ -1065,10 +1073,6 @@ &usb_0 {
>  	status = "okay";
>  };
>  
> -&usb_0_dwc3_hs {
> -	remote-endpoint = <&pmic_glink_hs_in>;
> -};
> -
>  &usb_0_hsphy {
>  	phys = <&smb2370_j_e2_eusb2_repeater>;


Have you confirmed it working on either of those platforms?

I'm asking because I get -EINVAL (-22) when attempting to enable
EUD on the ASUS Zenbook A16 (UX3607OA, BIOS 312).

Kernel messages:
[  898.047207] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
[  898.047234] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
[  898.047376] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
[  898.047384] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2

I tested with both a USB-C (A16 side) to USB type A as well as a USB-C to USB-C kabel.

--
Regards,
Troels
