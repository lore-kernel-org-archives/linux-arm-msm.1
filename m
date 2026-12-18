Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597285;
	b=DQkLzs0ZQtQ4pDiqDyOK4bxoU4udJnvOV3wTSau8DOO9CvHTgfUZgkzjkWEUMovP6KxP
	 C6S+5z/qe4Wb/s1NE4j2Hwl2ejDDe+x0wVvfofc8fy/ezysmNg/aXE9zBURsIbW91Ny9U
	 9azeZOh1azynytjdJzeALkCR9VmyzL5NvtwiM+Jl6Grv+sMBhSRiYboRc7ofDzmJnQQUf
	 N16GBqEdyU8j8ALuZzxtPpUqGi+tOP6zCWGnkTAHLH6eH2Yz7wIFFDekTCl4pM4avGdqm
	 ruLos0a0H2ImTMBMHsX0npcKXObPDpw9yJxjQyQO/BYAMVsZAasl8C95DE+sgpG3TsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
	b=sUseq5SU4ZoV9C5fqTBWGeuQ6zlrOZlg1JFX5eCesN8mZyTV3n+AZRek05GDOsLA+Jwb
	 zeaNfVwV2p9dJLpMQoLqq1sdK9M/IMFtBAoJ2tZ2+VxVsUWjpH+eYkSgM89DOrOYNyEPG
	 2yjOfKi38GwGHP09r+btkBSpNIhZVpjkFvqPsXJIy/J8WBMO8vwaV5hT30j1b+lFNeEJK
	 EUII59DKidtohwI7RznposscbkOvs7koyr9zI7vnRkgEbdwPSROJjxZ3Lx1xXwFDjMH8q
	 bm7CnR/3823L2Ucd/YsP03pNXrflYr35vhWXaMRYGrpLxHSLcgEyPZE0zvjR8wB26rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GALno3+p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jYXk4B5w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA69606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA69606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GALno3+p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jYXk4B5w
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg4Nx173459
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=; b=GALno3+pjbMgGPGB
	ARR7qy6yCHIw9iL4Lyu7rEaBZOR5JuTLd5SE2kHjHwmmCZuJcnXMxVU0WQAVN2vl
	5xRJKCY3tCefPw8ElC6opfjQPGPMtG4HQrRU1pAuXFkDvRUMniJbH7Gzi1DnpBN2
	hBgdlBw/XUbyzDvG0VXgghbL3mnoBSjuRX7iwWUv7l8PEndiruhRYbmSSEn1Pjj8
	s7Khj1CdBumj/LDiL5Kv2rqwA7S32XobXUhaog6pKmIFVytaQzh8bF5oo57yd6f/
	aBl5YyWxee+adHU/Y19dr60GQGLX2PWA++uS7DJa7m5Bx2jT+bW4VzwONVyVc0db
	SUcGeA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vspg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921de0e4f44so4963196d6.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597283; x=1798202083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
        b=jYXk4B5wUxi5WrsSnCif2jUEBqs9Izt83rskaR2gosgEVD/E5nKJNeWVkp5grTo2FN
         Ia+9qZV4tfvljrRFYAYiTbAfsEloAqW5AEpVFuvxjG74sSMHVNLY0mxGZlKUm/y437uQ
         LsjGtnJ90pdQsYUVaTr+QCuXFeLxbh+tSF2dyx8ZbcjQV0erCok5oZ1VeI6/mqnbVN5p
         5mBQ1wcrHedVNisRJwvXNpFqbwFYY8ESARPXW+ddUiEQleDDoaVeW7RWOlIvPoeSIAyc
         IL6C6IpO9V5sAMwABWDT7Bk/zsc86p33AC50iWcHG114M+D4VIA6E1L9+nJanyB6a3sL
         oK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597283; x=1798202083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
        b=b0QmB32Np6MvMGjzMWQpUbQ85is4AYWzRUuag98Ef9kRRS9gUajIE3/DF9xsau7L8j
         daCl/gCaAQsVl5yuAZa/2kirVllXbCRW5vDaQFPiwEcQ2ZZrX8tiW4E02pJDA7h+ggb0
         ANxEfIn9aaeC9/7eQa/OLD+WGz9mTMZ2cv5Noi1kE5yeykHPMBATrEDuyyfha/mx1NK+
         FtPbcrbn5iWcargvq5LpDdQIXNf96uSoWT0WmQdVj6FGPTXL/bpMEkTHszZBdFDibX/1
         1pZnpBTJ2DZngRCBEoIXKoZmvQVu7NvCXAmUoVjjW4MCKl4EOyqCfOh2loYZXK3RKxHf
         GJvQ==
X-Gm-Message-State: AB4q+uEtZhIqDOOMJS3L3kMVYFZM7sbyjp/1yI/cy5hetHQX2qts3Bys
	qK8qHLIU+T0Z0h38zc+VAOSmklakK6MAncja5hEYLWJvmBpzgHVeIji8TmevTMVZkpIkz1R90Fx
	p+I31YgfMeX2kPMcojgnt5ZoAXDQxPjhwjcNJdeQDIPpps60OVB5g+EtKcizLGuuRVCvd
X-Gm-Gg: AZFdTZdKdL3zzkgW23akG7JqasYGZeSsi12GLUgBib6rm7nK7L6ecQNmi1DYOoduXtb
	urhKG7EHMmxC3bC7Q79MWemDq1W+UmAzSW2EA0zgFWOC/FPJsSOpKqMki0WHX4GAEFYvg/bpIYd
	gSci4B74IGG6KGxufs/s02T/KsAYuXqJAoSNHzJ0tYF2/RFxIR4BbaG5Neiq7AmJKJG9qGS8qge
	tqyMXD3DRtL+PsgiFvUcZ720J+qk19IsAxaSxPc44/NBw9noBA2G/KQyMizbE667UWUFumxIYoD
	VEfhCuQEMUvtAP9sr50YtnsB7AFaFSE6ygPTb4FsyP4JoI3Mzem6IcYYWfvz0me7getv4pYD1kL
	+1KgzLuIfrNdlN367SzKp3y+Jzfkp5SFkzrc5YZFZ1golfO7bJZh6B+0VXx+f1Nd1xl/MTx8xEr
	FmXXcJ/g==
X-Received: by 2002:a05:620a:aa06:b0:949:aa1b:1243 with SMTP id af79cd13be357-94f12f88cdfmr886127585a.5.1797597283330;
        Fri, 18 Dec 2026 04:34:43 -0800 (PST)
X-Received: by 2002:a05:620a:aa06:b0:949:aa1b:1243 with SMTP id af79cd13be357-94f12f88cdfmr886122185a.5.1797597282752;
        Fri, 18 Dec 2026 04:34:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm253910766b.80.2026.12.18.04.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:34:41 -0800 (PST)
Message-ID: <15569b91-685c-4f6e-a11a-b326890e33e0@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:34:38 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
To: Erikas Bitovtas <xerikasxx@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vitalii Skorkin <nikroksm@mail.ru>
References: <20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com>
 <20261112-sc7180-gpi-dma-v1-2-2a8eceb49563@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-sc7180-gpi-dma-v1-2-2a8eceb49563@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 6KkRRx_vZFw4BoTxvw-1j9Vz9JinvoDG
X-Proofpoint-GUID: 6KkRRx_vZFw4BoTxvw-1j9Vz9JinvoDG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX96FCPKD8OAZG
 128xRfqi7nRHSfWzhDUjg1p5GsGI4LS8blTSLsg/lJQMBl+FqiE+HDATTrlI5gdGh4a3akSYtYm
 RDK81fo4R//tnMdNy3D/oDyarKGHwGA9ZWD5D/GdAq+RvXjWKgy4ETcazG0UrHoBOUM84XMiuQ/
 K16nyxQpbkhSok+Lgke+s42ubELThgZVrZ4aQWdZbrZAjc6Y4XcAz0zIXfg7/UvlYHcbFhvb0Rd
 sC4t9vv2u9L71C0RaM+rUxgCWepjBDV+p5I2/99/+TFdw8MTbcER6YlzY+ERM0xFhScni2ODNDm
 VE6bczlflBw8p2ZY93r7YqMwuE00YO1ptEXYHIBkpSUhjnloNf6w7JSOvLySKlpNE6lu2nvmHaO
 9BZYtY0DPTmllh1Qto73c4pWIxYDkmGGxgFxOTZDtNYZDT7QILl41cV7VP1jF73sTy1rGp4TX31
 VjnDay40FtzXOgP8gLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX7LB58gxo0jN7
 C46KGI/N5xzdr5Afevt3szm3cSkMlVrdeyVuTBeh6EwBFL1RVxvTldVDlyUeSetsRPXy6uoyqxQ
 fzcyr461X5Mzb8XOKyTux9qTf3VVA0o=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b252864 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=mAKMas4A5tUi6cI__mwA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180049

On 11/12/26 1:23 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add support for GPI DMA on SC7180. This SoC uses the same GPI DMA as
> SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

[...]

> +		gpi_dma0: dma-controller@800000  {
> +			compatible = "qcom,sc7180-gpi-dma", "qcom,sm6350-gpi-dma";
> +			reg = <0 0x00800000 0 0x60000>;
> +			interrupts = <GIC_SPI 244 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 245 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 246 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 247 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 248 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 249 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 252 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 253 IRQ_TYPE_LEVEL_HIGH>;

Please align the '<'s


> +			dma-channels = <10>;
> +			dma-channel-mask = <0x1f>;
> +			iommus = <&apps_smmu 0x56 0x0>;
> +			#dma-cells = <3>;
> +			status = "disabled";

You can keep it globally enabled

otherwise looks good

Konrad
