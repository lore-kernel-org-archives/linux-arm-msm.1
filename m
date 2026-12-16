Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423481;
	b=SDTHwKWPzgHe29FfD8ijjoVp5y7vfAkn8JoNUwrlpXiHKlw/Ahckz2DM8ni8ZfyX6iBU
	 fI9JtQjUxSsALeP6YHLxZaVbTWuzLXZS8dfUNXtTvoakxslo7gJmOtI6F3d+4eBwworIO
	 ViLVFPiUI7bxSbvcuRJ27camlnuJJuIo8V/6kOzyNSvwvka2/H3rJsew3QC5Znc0fQF9o
	 R0w8EjQGcXkA57ooA+IzWVm0oOnqsfecZnzgC1xfQhHRtHhaG3cwRBY/sCPVJLSXFtZrx
	 kK0XeGO2LG4iMGeYiNztib/Nyk5x8IjYFOb78ynvQDjoNMQiMCnxPmlOyZ2MuPKjNAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zdlU00saYgIEoJEmMiNqqme5lje22BP8OpzxzQFM/z4=;
	b=k90rmdUErselSJoYKGvqc+sqVLyaQHQoiz449Z/YHh3Q44xSgTAj+74u/ELYirh7yToO
	 NIVs7baEmBpEJVpOQiTn5E1idfsv8Bp7bOWSh5W3iA9hYxXeTnukzdyFu0M3dQOxw0YSE
	 t+XSrYEHO6d3uIvcPywILb+e9PA+R/0glIsu8+bkKQtGPAIG+eZTWAN3LYCosfDoHNj/l
	 9BtqgsxFzDlyOxvDppS4stuI7E0cprifsGrRvHVnasOjKKVi6jtB9EOS6QsTo+qTPM1Nu
	 OiZroOekpyFpqAcEgOuo+LBQtwOFPlX4B1p2gQQThiXgMKh59tAxkZH9KEML9Dua1vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ixj7eRzh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMoDVunS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B9E606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B9E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ixj7eRzh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMoDVunS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgR9900158
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:17:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zdlU00saYgIEoJEmMiNqqme5lje22BP8OpzxzQFM/z4=; b=Ixj7eRzhaOAM2SxQ
	bsNQjmOKvW11ZyhXaUMoK5EcZDBYM3fxrP8Hq1j0NTiYC5EoUsssgFn/OW1P5Mxy
	Lw7Aj24Kn6DSU1gHhmoM/FDbkY3J1FkUP5HQs7jSP+hqwMIlUX3m6NhXUHONuXea
	F3MaT0D1YxA3OBd8zZgwI5yso1tvi4zFrW3NYsZF4QHvq+bIt3mIntt/kAhV0Npn
	cU/q10HymrAWvzToHJ+IoML423KY3Q+JLePn9sg/zRb/TUWtwyo8wDsOnrd2wDGb
	diS6wvZnNuznH6YISw7Zw5ZArjW9Tggo2EaJuJHjTTR+6a3PgZZBRGmXTOETEJ++
	FIBJpw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1srp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:17:59 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f02539bed9so30823e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423479; x=1798028279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdlU00saYgIEoJEmMiNqqme5lje22BP8OpzxzQFM/z4=;
        b=aMoDVunS8rcbak4aCuah3MVLpo1o1gYYz6eUq2uodT3lkdSWyKKCpYrmWKrN2Fw8v1
         9LdyrItYVb/oDP1srY3OPA0eOmjlDzqjLrmDGem8pHQfQ5OQr8/t4EtYEIwSag8vjtuS
         EzHAj0J8dW4TvX2ocUR13EesKFwq5KiU85tTGTC+kkoKOnrXwkBqWsRMOZ9jjBGCQGdy
         HBVm6B8ePBn1FLF3ATS+BqpwCXy5LL5QsaAO6eivM0XctMrunzBMKEVAQ3QbPk8TNDVQ
         mjTEba1hgfNglw/pNtIe2tfT3MFWbDALT0qvRXjmrjCqvkJuIWnXD4mcHozvBtejTTle
         VQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423479; x=1798028279;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdlU00saYgIEoJEmMiNqqme5lje22BP8OpzxzQFM/z4=;
        b=VtSkvEAPvDgYuT3hxcLLy3y1DLZR0jQMFbCW3akxqBzxASepPgwQMTu8QxsZDPeHNe
         NFjCP1ayygjvo5Xa6V7tKqfJUrRUr81ZzeI+R7EYL9PA+wXCOU4ZJzTDJm/ZNYqc+TbH
         rfxejwa8GLtM/2JukMbUNrsR5W41cT1avLOaAEhvBnszuljC+PC/guaB/dx41PERGv9s
         hnq5gmUqwpWqI5x4RXbvcb0qQRprV4M04SRhtF0n+Nov5nHOgkLGbmc9Ng4LJzZ3ktHS
         nUNZbti1KPpAHHVJ3oqfQckN+24fqn5qGuBJI4rmv9Xb/RRVkNNEovVvNudb346GsYrt
         SSVg==
X-Gm-Message-State: AB4q+uHCn8vGhOBLskbCI76M6WRc0bCeRwPtJGYEMWoPhvnSlld0g3s4
	zBQJ/12TEbRgc3s47eHo6069IcnB1Yvg3ENmBJhvOkpKDDiX1qoGTRzLGVBw4scET2ayxWI/wb+
	ognbyWtUz4Ft119c98DACMMzffthxGzvXjc2CIpLHndwWkuh4AHFDB+UcomKncWR+2EEz
X-Gm-Gg: AZFdTZeeZ8pgxi6MMGjfHQVJyIEi7kEj7JmsnRRmWvPTDE082Q8wpFsCaqm0DdPavLa
	d/2diU4n60zzyUM+ZGp2UTxuL4Hu9oMhAS8rNVGmnmoDWUw+k/q3ADT6s7/eZagVsSTttjDt1xo
	NXuV/n9GkhEtO30nh7grran0ErPmN1aeSz6o0XYm8KxsAA6o6lK9iiMHlhckLAmGbEmwauywx+0
	LBh5phlrHiuv/hEdm4ZEatrOhjZeVJ27iTVl3s6hJaGYimQacRhLhnssKk/gL/JJY6YxlWLaYew
	29gc59qwIKwHkJwcVwmoFNNH70oQxcLWDOFZYYT/wuChiL3x0U+35P6f7lZNHtd7s9P36vrA/+f
	hrEafDzHjq4A6AgHpgzgqSrFCn9yrgoFZsAxtMNs5XmsDoXEGcpg1uTsZ4Uv2V9tI0HUk/s7mj2
	siFmCg9w==
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1353929e0c.2.1797423478724;
        Wed, 16 Dec 2026 04:17:58 -0800 (PST)
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1353917e0c.2.1797423478259;
        Wed, 16 Dec 2026 04:17:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cade60sm73878566b.8.2026.12.16.04.17.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:17:57 -0800 (PST)
Message-ID: <ef03ea1c-bec3-4a82-a602-79c701333052@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:17:55 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: ipq9650: add and enable various
 device nodes
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-3-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-3-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXwCVcOuhzw47t
 LH35Nj4wCpxDlvEKYcPZS+gBSY3fWY6mTWKNWfRKz/uea+vGxzz5ZIqhl0VQm+0otG+vNMF13Ug
 xPfHwjEXIavnGwB0MzBqQ9N4y6PzbH7j/wKpH1DVWmHEqkn/BR6uEsuOj1T4N99/0KeNp02AfEs
 YBVuE8uPezEOVJRtxPGYhE3mwjreN4RhcILn0dgcDlc49xjiH9qt3QAqJYQPPPnnoEEnSpi/xjJ
 5bsxmnyfZ4TI5mdFnvL+NnhQLQnZ4DgW6fijWHweSvMG2dy4F65uiHswu/5fn5YmnpkaUP0eyJi
 Z1JfIzQBfHKHQqsOsteyWRj6wM2n655NovmnC43edokqoIdmHhs2BH0XDKsLMHbuo4eFvONXot3
 KkQ98VMaYcMyAEAGRgFPb1WMMi9OdQPSRE7V3EpoUhpiEgJLQGKMvI/Katmbq4wlkRpV+1x9ZO4
 9FosqfTV8i1nhmy38xg==
X-Proofpoint-ORIG-GUID: 7_qUDV2EybDHCdSsh3jnbxCU6O2OqY6j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX/YWJlzLEButM
 KI0oiY2w0hxWxQuPr7msnIskaBalH8m51XH4VTVyhTeT0KleyeTPAp9QGN9xlOrsZm+KzjwX74S
 nlZfeNRNx+630RosJCYZszRO3lqO/Kw=
X-Proofpoint-GUID: 7_qUDV2EybDHCdSsh3jnbxCU6O2OqY6j
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228177 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=f6uFxDuXF3YkIKozV5wA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
>  Add the device tree nodes required to support:
>   - QUPv3 nodes for SPI and I2C
>   - Download mode support
>   - QSPI NAND and BAM
>   - CPU Idle States
>   - USB2 and USB3
>   - DSU PMU
>   - LLCC
>   - SMMU
>   - eMMC ICE

Please break this up a bit, it's too much to digest at once

[...]



> +&qusb_phy_1 {
> +	vdda-pll-supply = <&vreg_misc_0p875>;
> +	vdda18-supply = <&vreg_misc_1p8>;
> +	vdda33-supply = <&vreg_misc_3p3>;
> +
> +	status = "okay";
> +};
> +
> +&i2c2 {
> +	pinctrl-0 = <&qup_i2c2_default_state>;
> +	pinctrl-names = "default";
> +
> +	status = "okay";
>  };

Let's keep the node references sorted by label, alphabetically

[...]


> +&usb2 {
> +	dr_mode = "otg";

This is the default value, you can skip it


> +		usb3: usb@8a00000 {
> +			compatible = "qcom,ipq9650-dwc3", "qcom,snps-dwc3";
> +			reg = <0x0 0x08a00000 0x0 0x200000>;
> +
> +			clocks = <&gcc GCC_SNOC_USB_CLK>,
> +				 <&gcc GCC_USB0_MASTER_CLK>,
> +				 <&gcc GCC_USB0_PHY_CFG_AHB_CLK>,
> +				 <&gcc GCC_USB0_SLEEP_CLK>,
> +				 <&gcc GCC_USB0_MOCK_UTMI_CLK>;
> +
> +			clock-names = "cfg_noc",

Stray \n above

[...]

> +		iommu@15000000 {
> +			compatible = "qcom,ipq9650-smmu-500",
> +				     "qcom,smmu-500",
> +				     "arm,mmu-500";
> +			reg = <0x0 0x15000000 0x0 0x40000>;
> +
> +			interrupts = <GIC_SPI 527 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 530 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 531 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 532 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 533 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 534 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 535 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 536 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 537 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 538 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 539 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 540 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 541 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +			#iommu-cells = <2>;
> +			#global-interrupts = <1>;
> +		};

No dma-coherent?

Konrad
