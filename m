Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771764;
	b=XevzjOpZvGP7KIDlmr6XuC5IX5z42FP2ruTzXZs9JSj2HGPtZwVgml9ME3TF6BVWYmhX
	 /okoTYIpFvHgI0H+0qcppmO6mo6lFUfuITxlBLhd7K9PfWPVqVoFE5742AQnyCWDeK8PT
	 n3foJ2FFlkIw4gjc1ImXhNa2dzLQk1oppIcSSX3JGHcN9vG5OYMCJtOwJEcPz5U1JT0v8
	 lNvhO3kFJgPC+lGEL56VGJnj+tky9H5fjdCsumgH3t6UTRQOzrBzmzLeeh0gP+IwiIxnz
	 xfjD/eT4ZdsPwNhLPKk/n9zGtAW/IURkS/7ulejAqmqXU/bBNKlJfZSBKQ0gWRAkfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
	b=nKvWQAYGMPCN2ykwIRZNOnI2qUKGcKhsSb7AbxH7QcbD5EKw5C7qiWeIyObaJ/27tvm2
	 GNvIUqhw3Q4vQY9Ylq6cbx5SHfRc2na5kWySwrweNIiYkXT4dKp4Y4+XZbtBtZp5ulpLY
	 zbKRaUTD5gMYtxtHqLfNsVetG+09to9SH16d03y19E/dGNpFT9y284dNjzmKbtUcZklt7
	 RYMRaqm+GIeqB2jks6yWgO4vM7HlwjAHQJs7uLNXEK5CTdQP+NfyxshRpyt2gjIVYy5HT
	 oe7lz9Ujm9WZ4hnENdPcoOhqJrQ5e3ZDBIVnvfWGWHRoQlCPxV4t2vStJ/gYdWjf+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KGPGZh9x;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01504606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 23:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01504606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KGPGZh9x
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b033c5a4bbso354141fa.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 15:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796771762; x=1797376562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
        b=KGPGZh9x3h1cnQp/B+/w6vfXUcZu1b5yfCEHsp/keifM4XxBKlqdgoJYmUdL3IWSRu
         CCXRsEbfsP8utURdA1+Yj40L9FtLpUcxMX2iht+Qo2rZ2kgZznaGAUOkNlAiwrzAOcAi
         ARWAy1OnbWAXC7rmtl3qPlgaa7eTvDwzMMO30o2BHx3lWj3l1Gpb4HFGmksUaiwPSElJ
         3iPbRiL/IXX5JHhD38/vIAHuIhvQoplouhKwBj1dBkQtRnvvVBsjmXqFlumJQAxiHkoe
         In89PsQbvVGatX2CLh4QH4emCSGBamOT/WSzhNBrwT9uBNdWuH7gW73hvQGlhbTVMTBT
         PBcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771762; x=1797376562;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4/M5o5aiKZ2A+JUUwD40reUsqocl+zKuNspSiDfbmM=;
        b=zKLHFn17aLg7ycwpmWVq02Pjl+VxZWc+QMKDwOjfsH9ir0PjwhvE48j1Q85bfIPyyp
         3DSJKVBzXW123ap6xL3vvPaWdYudDgSHfMzZejXb2O7wMKDqfnyLmFenjSdyjL2qOONh
         GNVxjFQLO9+zxqQLlPz7Tp7qcr7vk8IPzDMsnaidVuC2CB121qU1/hAn/FnHgIGFZ6qB
         Ys6xGMQ/ddyWws8pN9/GWqVlUj1oBuKFqNLYe4WlmHh+E7AE3zkENjP98T/oWR/jjw7V
         irPaVmkmjuyFW0zNWMckKUuPxmBfv7/BoJod5xc4j/ApuUm3kVh9wK4iAE54zh6M7ncy
         HKRQ==
X-Gm-Message-State: AB4q+uGlFd0BHD3+rkHnEDKc+Vgonl1hhZ+Mr/tKm4KYi+cnHTHOa+/h
	Cs7QigQtqLTNqXTQUdMK3Rhmj7hr3hGI8ye9nOXVafQDXxSrdYiV/cLvluHQaAvEXAc=
X-Gm-Gg: AZFdTZe2RkP5GTkQTXV7yW/c/nsAkrjOy7w+m8WvhcA1YCRmwb1AkxWcpscHzrZtSL+
	r/ESgG9Tb5SFxTumthvS6Igpl49YpcuXK91hjoh3KIkdg6ZCJg4q5RgirwNJRXMUUNBwIKQHdDb
	oCLNW9DBAW/6RNzwl7ETiYllA4rNaF7DtjWsM2AWO/iQ0cKAsJ3QzKF0b/jmTCQpRuBTXwhew6d
	jiYU9FMsOo9pCuf1KX8zxfv/PoQDOEQNpGBthemV/xdoEf1dGYf8mFOS/hJFmomk0AdvhoMichB
	76bBulTSsktSAEx1ZoO7EaraoosxrMuDlqdZtm6yX/1IijQsWsJOOM34YUyb14zx2V3+BsxlmkT
	K6svveUKVhat2smCthcqHQnf8syAarsuGINdDoLk5QCvEqaNBw/9nPZYNN+QRPyl+IiILk3ONVj
	WA8pijEjY0r3fis4gsLgwGijleGvPfIwlGuN7I943JdF+l1bHA42z80JIYHGikMAEnguX8gB/oA
	i5v6RUDqX4eJJsYZEoFjGQh8Cv5/P07xc5BX61WwNw3YmrnmVqPfiI92iiFHpj0uLS3R05VO36x
	5j7oQgm1GyoeyyzqqI3wY0pJx57sWDJaa2xtlDZIDWnw8q9nkqa2bo8Fyl7h2XPXCxnV+Eh0EiX
	YNm3Ubw==
X-Received: by 2002:a05:6512:b9b:b0:5c1:7a17:6f69 with SMTP id 2adb3069b0e04-5c3b4bec044mr251136e87.6.1796771762029;
        Tue, 08 Dec 2026 15:16:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm204140e87.29.2026.12.08.15.16.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:16:01 -0800 (PST)
Message-ID: <063dcfe3-3dd6-427c-8754-78c7aece3e8a@linaro.org>
Date: Wed, 9 Dec 2026 01:16:01 +0200
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4

CSIPHYs 0-5 clocks are found in the camcc-x1p42100.c driver,
please confirm that there is just two CSIPHYs on the Purwa SoC.

However X1E80100 CAMCC also provides 6 CSIPHY clocks...

> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 103 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
> index 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
> @@ -9,6 +9,9 @@
>   #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
>   
>   /delete-node/ &bwmon_cluster0;
> +/delete-node/ &camss_csiphy1_in_port;
> +/delete-node/ &camss_csiphy2_in_port;
> +/delete-node/ &camss_csiphy4_in_port;
>   /delete-node/ &cluster_pd2;
>   /delete-node/ &cpu_map_cluster2;
>   /delete-node/ &cpu8;
> @@ -19,6 +22,8 @@
>   /delete-node/ &cpu_pd9;
>   /delete-node/ &cpu_pd10;
>   /delete-node/ &cpu_pd11;
> +/delete-node/ &csiphy1;
> +/delete-node/ &csiphy2;
>   /delete-node/ &gpu_opp_table;
>   /delete-node/ &gpu_speed_bin;
>   /delete-node/ &iris_opp_table;
> @@ -39,6 +44,104 @@
>   /delete-node/ &thermal_gpuss_6;
>   /delete-node/ &thermal_gpuss_7;
>   
> +&camss {

There is no good reason to keep the Hamoa CAMSS device tree node and
then completely rewrite it.

Basically the single inherited property is status = "disabled";

Please delete &camss node and write the new one for Purwa, also it
will give much better description of camss_csiphyX_in_port nodes.

> +	compatible = "qcom,x1p42100-camss";
> +
> +	reg = <0 0x0acb7000 0 0x2000>,
> +	      <0 0x0acb9000 0 0x2000>,
> +	      <0 0x0acbb000 0 0x2000>,
> +	      <0 0x0acc6000 0 0x1000>,
> +	      <0 0x0acca000 0 0x1000>,
> +	      <0 0x0acb6000 0 0x1000>,
> +	      <0 0x0acf6000 0 0x1000>,
> +	      <0 0x0acf7000 0 0x1000>,
> +	      <0 0x0acf8000 0 0x1000>,
> +	      <0 0x0ac62000 0 0xf000>,
> +	      <0 0x0acc7000 0 0x1000>,
> +	      <0 0x0accb000 0 0x1000>;
> +	reg-names = "csid0",
> +		    "csid1",
> +		    "csid2",
> +		    "csid_lite0",
> +		    "csid_lite1",
> +		    "csid_wrapper",
> +		    "csitpg0",
> +		    "csitpg1",
> +		    "csitpg2",
> +		    "vfe0",

One IFE, but 3 CSID I/O regions, that's odd...

Does it make sense to remove the unused (and never tested?) CSIDs
from the scheme?

> +		    "vfe_lite0",
> +		    "vfe_lite1";
> +
> +	interrupts = <GIC_SPI 464 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 466 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 468 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 465 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 469 IRQ_TYPE_EDGE_RISING>,
> +		     <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>;
> +	interrupt-names = "csid0",
> +			  "csid1",
> +			  "csid2",

Same comment as above.

> +			  "csid_lite0",
> +			  "csid_lite1",
> +			  "vfe0",
> +			  "vfe_lite0",
> +			  "vfe_lite1";
> +
> +	clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +		 <&camcc CAM_CC_CPAS_AHB_CLK>,
> +		 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
> +		 <&camcc CAM_CC_CPAS_IFE_0_CLK>,
> +		 <&camcc CAM_CC_CPAS_IFE_LITE_CLK>,
> +		 <&camcc CAM_CC_CSID_CLK>,
> +		 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
> +		 <&gcc GCC_CAMERA_HF_AXI_CLK>,
> +		 <&camcc CAM_CC_IFE_0_CLK>,
> +		 <&camcc CAM_CC_IFE_0_FAST_AHB_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
> +		 <&camcc CAM_CC_IFE_LITE_CSID_CLK>;
> +	clock-names = "camnoc_rt_axi",
> +		      "cpas_ahb",
> +		      "cpas_fast_ahb",
> +		      "cpas_vfe0",
> +		      "cpas_vfe_lite",
> +		      "csid",
> +		      "csid_csiphy_rx",
> +		      "gcc_axi_hf",
> +		      "vfe0",
> +		      "vfe0_fast_ahb",
> +		      "vfe_lite",
> +		      "vfe_lite_ahb",
> +		      "vfe_lite_cphy_rx",
> +		      "vfe_lite_csid";
> +
> +	interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
> +			 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
> +			<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "ahb",
> +			     "hf_mnoc";
> +
> +	iommus = <&apps_smmu 0x800 0x60>,
> +		 <&apps_smmu 0x820 0x60>;
> +
> +	power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
> +			<&camcc CAM_CC_TITAN_TOP_GDSC>;
> +	power-domain-names = "ife0",
> +			     "top";
> +
> +	status = "disabled";
> +
> +	ports {
> +		camss_csiphy4_in_port: port@1 {
> +			reg = <1>;
> +		};
> +	};
> +};
> +
>   &camcc {
>   	compatible = "qcom,x1p42100-camcc";
>   };
> 

-- 
Best wishes,
Vladimir
