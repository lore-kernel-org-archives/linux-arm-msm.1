Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654671;
	b=p6RdIOk8B+9jrs/ugBqDUV5EzzgYuAdmtaQwEaMlvl9qI50I6HiyHd2SIypE94NE9gYb
	 8BmRgZQihidEvsKsaIZufy+XbQ8WHHry07anFjvKW1WKr1nacvwGWL2jQWt/kmW4tJFwy
	 84rOc1/vFejfevlOjAWoIeHF8SxSLY0fg3uxqbF5iZLImQaXgAkwdN0XRokZ8M2deRei+
	 CSJWcJ7Tc7KO6MDTmaPNsVot5/NpcTN86Kd3I2n2fhKGPaltek2NJ1caYdmt7Qzk/W9mS
	 l88Zw+8iDsRO+SHnG/+h/qBm3VsR0iDx0E+ch4Q7wLXU2mBDkw05h6a2gCdKFX3Q9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vuC5hOB/54rRB15JIE2xcX/zUeLYt2eccugdlt3nN7c=;
	b=eh9pVlkFB5SCIijyBJvbe6PcOPBesVgpRogyO15X2iop/rnJA+niTylKzFY0pT6lugos
	 zw+QTods0++Yc1pPq04m8qVDmFIt6HPMihXsYkDTl0BkFnuBGCZiUFk85zozIfuIlZFHQ
	 1eblJgzuRUrP9iEtgIlw3ZKC/fZ667yGt0fbHR71bfCw3FpCNb0DQFW4vY2ECEZhaXu4s
	 0e3M+mgxGoBK6jwpfQFk50RTjXZPpzTfgc10rgo4Y+o9r3NDnBthZq4Se8U+Krk3WA1tV
	 V+MbBvByUfhhc/Ftawp5U3tKegi3z0/1dVXESN/WX1gtLf4KgSeuXBH8vYCJlH0jLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzjUgSLM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3GpJCTb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B6A606A332
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 14:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B6A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzjUgSLM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3GpJCTb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQEbO2404955
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 14:44:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vuC5hOB/54rRB15JIE2xcX/zUeLYt2eccugdlt3nN7c=; b=nzjUgSLMonFGqh/3
	1FS5uDU8D4KZJY2Lrb/DtXYptlZBg6VE+00FoTtf9v67BJetYtYDHXAZoPqgYFpP
	iFmR80Iqjt+rMBW/RGcJw7ta2j/oxhoESt5HRDcfKXBeAXQ9CyzlEuJu8fX8jH2m
	uymkDoAQ7urt4CAT+sIfcjxiRsIggqkQGM4mWGKWovFIHcml1Mrycb0wuUG5eNVF
	dQfaUdY0g8gbKMHHhTZ7lfEGUxL4ybtZFTv6iL352SYcCzloXlqVGfXOB1whFkDX
	B2yqMYbmQY2550f3B49mtkqzjCICZ1liNjksFk4mVhkneDjR3hcxOZ5OLllp9zbk
	5TlCpQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0t6wh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 14:44:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639e1so553295685a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 06:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654670; x=1797259470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vuC5hOB/54rRB15JIE2xcX/zUeLYt2eccugdlt3nN7c=;
        b=U3GpJCTbDUffn2osKwpB77uIke3EemMrpNP4yfjWx9WJAZrmIrfkF737mur+aajRKd
         4uNUVWfMAGM9C2KktfwFw5SvmBOCDCi9QvN7OAc89kDAEo8JkzKL2XgAjZLUlhkKhwR8
         DzALLxT5XJOE5OVqzHZM55U2R5VUVzD4dFKaBgRd29fxRWQ+gPfXqRbECbV9fIRivD00
         PH8HpLKEPO1QHYjVXpGaUPCzNGskzOpLoRB8CHtFF7EPMFFNRM9JP4B/7t6EiukMYs/H
         XXpeXvV69Hg5lPfSg03ihjl79vU3M5eJl2KV6K5/fiG6eKhSTfr3ZIByieIAGkMDnXqP
         eNMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654670; x=1797259470;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vuC5hOB/54rRB15JIE2xcX/zUeLYt2eccugdlt3nN7c=;
        b=k3tPMa9Mu3XxR+6zTQcykWVOwVEGsMuENJzZJbNLK4Yxe3gmfkthxNr2VKnr7Kq8uv
         8oE6xvzpw5Qd2jJJAho/Zmd3fYOrwK8ziP0uP2KKERftUa2n8GvgYZ2Sn/uuzUC6zIW3
         3Ja6UmUAY9Mipk1x0OdKtlngAfj57Ole30PZTKv87+mlaBywRM7B7jxSW3IZYkOeHLRD
         y9rgVzK3IxndE0gmja+aoAI36dsZYNkSTXUVx/CwO3/ycJG5rZxQj6ugvvcBsc/xXSxu
         yFIRlsc3lF7LxgLQC7As3L4qrOC4Z3qj4vXQa0WHiS0OP3up3WxsMw+3LIka22Lf6V30
         WIXQ==
X-Gm-Message-State: APuU4Z/qepCqpu/M46uTPaJQTFJyCnW2wLeh+WLE8o7gC/eXwn+MAZI3
	uOeZa/7fmqCS8pJtGhYYHL1/a7sI2qw/Tw4wCNUSoTN83ez+YNYKoNa0LsGkUWWiWoXsxOB57fe
	nVIFZqm2iuBqHzkwTKZxhXpLAyot05t7k0HY1H362eDxakyIpLnmjV/A+08Wd7eelZl7M
X-Gm-Gg: AZFdTZcPpd3JEjxZXkrdfj2k/LhOqIuluqvL5CLU46LTNOjhA4WscxnZzVFtEgIakqU
	XpZoIXr/FUs/P4LvyhW2o7K6xd6q3nagIoTB0R91+QzC8yRQzY68Mmb5n2OBOudhYauDVwFc2BU
	VAvOQd4VRl9Mx3gkDMatAOehgp+WMt2X1dxn4eOizuwsafnP1TGYM6GXs/9u4leO90DC+uvmf72
	wxw0L2sPlq0spjS1pTsGr2RMo+alqyxhE4iBGJbgRex7o9snEtJDHm7z0zHQEQ2vJSSV9KsZlg7
	6mKFScWJQlb9rWOA0zrq2GPM7zTEiWGVNlqlddGocfQAbP9XmtA5QhqUObxn3s5QKV2ZClDbpKn
	53YZHfgh0fZqBW9tgPyFijgpZv5KiY0jTvyXR/LrSC4dqzO9vrwYTLrBOnXWDKe105ZA=
X-Received: by 2002:a05:620a:84c7:b0:93e:c12c:f121 with SMTP id af79cd13be357-94a82f2f375mr1494003785a.77.1796654669668;
        Mon, 07 Dec 2026 06:44:29 -0800 (PST)
X-Received: by 2002:a05:620a:84c7:b0:93e:c12c:f121 with SMTP id af79cd13be357-94a82f2f375mr1493998785a.77.1796654669100;
        Mon, 07 Dec 2026 06:44:29 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b4013a8sm431419266b.56.2026.12.07.06.44.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:44:28 -0800 (PST)
Message-ID: <86807d80-fcaa-4a16-a9fb-51b3becdab83@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:44:26 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX9aPow8/4Rs+G
 vUZ26HT7mNWUI/bG2LtLuB68z6RyaUJJ2ulZENze8vbxpo667UAj1pkBhNeqW8jhFfZ9nmY4D6Z
 Ye9EFPQFLQ46bkAKyt7hTj4zSNR33C5SRPlWRADu8iwx/Dluudpn4Yu+MQAwsseNPNn2EvUXvtl
 lTZFYh1we8cq/Mm9ifdQphs/rsKyhoXChiKwvd0eCwIR0vlhcpJIRxzgJ3kFvR+VDTkf0mkYufE
 7LkFnO3UYXiJsNcDduivNZwn3sZxk5jmXVtlWGfdD0AUL285bXZ2D0Q9PvaIpRweCQJgEQkIwK/
 +Zx1usq081vEFrNwzaKazlk/HcTqT4QLag1+LyqHgAKlua7jPFhAZT2uiCPNl727QELKmB05muO
 e/dM0qy3ntGL61kpI6NgSMHiKnhwBQRG1LTfGO6AvFtIOtof96+CwoNwgjdv6Q6Pc5y/8mVhO5d
 mS/S0E0gHpiV/3PUhbQ==
X-Proofpoint-ORIG-GUID: fQIaExOhsQW2bs8gxknFIlWFGl9kIgRC
X-Proofpoint-GUID: fQIaExOhsQW2bs8gxknFIlWFGl9kIgRC
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16c64e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=IrzyfR4IBER3I4Q8Kc0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX5+pPhCl+zUDC
 YT92QHeGtT58JRtt3B5Bbrrg6onIRxeSNZ9OHMwof8ERTOPxRPfta7WBMQqQnCJ8/+iKJoCIfZQ
 XI6BF7zKvnGWoKsT3l1g3YvijPXk4Cs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070048

Hi,

On 7-Dec-26 15:38, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> This platform has the PCIe M.2 Mechanical Key M connector to connect the
> SSDs over the PCIe interface. Hence, describe the connector node and link
> it with the PCIe 6 Root Port node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Thanks, patch looks good to me:

Tested-by: Hans de Goede <johannes.goede@oss.qualcomm.com> # Lenovo ThinkPad T14s gen6
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 32 ++++++++++++++++++++--
>  1 file changed, 30 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 9964b377f7e3..00b69124f35b 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -503,6 +503,28 @@ platform {
>  		};
>  	};
>  
> +	nvme-connector {
> +		compatible = "pcie-m2-m-connector";
> +		vpcie3v3-supply = <&vreg_nvme>;
> +
> +		ports {
> +			#address-cells = <1>;
> +			#size-cells = <0>;
> +
> +			port@0 {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				reg = <0>;
> +
> +				m2_pcie_ep: endpoint@0 {
> +					reg = <0>;
> +					remote-endpoint = <&pcie6a_port0_ep>;
> +				};
> +			};
> +		};
> +	};
> +
>  	thermal-zones {
>  		/* Sensor in the charger area. */
>  		charger-thermal {
> @@ -1283,8 +1305,6 @@ &pcie5_port0 {
>  };
>  
>  &pcie6a {
> -	vddpe-3v3-supply = <&vreg_nvme>;
> -
>  	pinctrl-0 = <&pcie6a_default>;
>  	pinctrl-names = "default";
>  
> @@ -1299,8 +1319,16 @@ &pcie6a_phy {
>  };
>  
>  &pcie6a_port0 {
> +	compatible = "pciclass,0604";
> +
>  	reset-gpios = <&tlmm 152 GPIO_ACTIVE_LOW>;
>  	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
> +
> +	port {
> +		pcie6a_port0_ep: endpoint {
> +			remote-endpoint = <&m2_pcie_ep>;
> +		};
> +	};
>  };
>  
>  &pm8550_gpios {
> 

