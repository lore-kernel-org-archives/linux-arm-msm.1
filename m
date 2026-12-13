Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156801;
	b=B91kd0oIiFh+iGvxMCubrCZUtr9Fx0JxWCheRKbExDsUqpFMxqNNcwpkR9VkawmBR+xV
	 5L5f/hpzxDdEssg9axXhk7wyOtgk1ryzAqo5iiNAXi4MduJr4sX8XEiUqH42I3RLdhldG
	 3imfgzYQtpk1mup92xNp2+X+ApxavK5N+55HEll/fE78anQuPPjHeve/tS7lBmZLMlzj7
	 RKwMufpFmzQBpM3ZMiEvU7j3xIUabry/9ofvGltVTHTtlJxaA/cdIPllFY6R5t0RfB8ec
	 pwiQ0PmknRcg5jkF0ok9xGn4RkklLaNIv+wC4PHraIJwMHwxM9CB5DY0JjrrSUd1X8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
	b=VdcQLR8FWdNLx3XOl/Uy+fH1cwMOBx7TGwK6OA6bfEftG14rqH1NSFp6eZE5YicCRb1K
	 Y6FgWTr2Bt3FE/V2Dk4PscxUzVVhNQZf/yskitGxqMAL/H+fJlCwiFYX0bO0hjaem23tk
	 6yM4ZDwj5QipXaO9P6QUyluGc+RoLqKP3+rs8R/Ur6Hs1A/ftHgw+wbDGel7NSoy6thhm
	 pfvqDDBkUOUaZCT2nsQn+N07Ez1FBD3vC2Qc5VcWVyeQhmTAnHbkSymjX+QVT084QS3Oh
	 Obu2d5TLKCY7QxCY1W6VEYvdYx0uWEgaimQ6T3aq/PXC0TjFBRnHPd02Vg1DskS+nQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXCIm15Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyaDOY9z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27D5606A68F
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27D5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXCIm15Y;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyaDOY9z
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIb9KD4141843
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=; b=AXCIm15Y3OPqIiz0
	IVGHXcaiWyrmtGiiOkU4A+1nGtjcVCZbTiUI1uei9mIbpZdc8r2UmOXQb1NmFGvi
	DSk8rHj3bPEOC/KgIr7AT486IY4iqHfUUszMNglTEGP+BifphWWgJD6LplqVDw08
	NkPjMlGLJHsZYjK8jdTAn8ltXfP3iGnFSpFEV6Sb3DxANfjFciABczQSJ0vqmQab
	E6wPCHKT1U5d/ehpmI9jP+2tCqbeUPxsplCLh9eQKDON+1qQorrfA8qx0YyqH8rY
	taHciV8JfN0wUeNFke/bu6U5IwSNIkKu+Ln910HnhFDRmdKjhCDuDBir0j62oNuS
	bCXOrw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj32ejj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:13:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso1974692a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 02:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797156794; x=1797761594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
        b=KyaDOY9zHmno7gq9KB0RR4Co9eLcyxxFeeIJc+ayf9qKRuOx3obfPSaLqpA21v7H+l
         i+EKhK2cNyJ4ba+QXuiexBxdFwxIKWrQcRgvhBf8W02XFeE+pHHFDuaZEXrKnU/P9B4h
         OZ0BBk66/xaodqroFtmfyBqUQ253F3GOugebqWYT8L+ZbWXKqtB7y2JcttUS9HtYfpIR
         IlE772BwppL5a3A+Gb6jEZVZ4gQosTGkftOKOaRzB+tvds6l5FhoCd9LK1efEbMs03ju
         BonUlYSvsRAiWExWJEf9iA3XOUXrpvTvvb3/4UbhYOC3QYxPdjAwpPv/ikP9RpIDOJ3+
         dT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156794; x=1797761594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
        b=yW5B/yjU+LfA50LsoMHuiPPAfEg5CirFGoY7lB4tcGwWbxwoian5axerraswN/knDJ
         IHKWLOph+i73xgi/2OxapY1RnC9O3VUelgRBnKWMYQ+SohTa+tHeW7RLeGCbabphVRKP
         /iV3sqJ0+yBMI2LfeQjUHkfLlx9rk0MLgL4cs5rApflJFxS8gx1Wsn/CkjfKIjDB5h+Q
         aqia0yuQUFHc6jC3bTP4DvlrY2loOiOiH+ho2uMm4dxYjqtPhwFb2kx4X9Rp53D3mChn
         O+V81dP/nGT7c5WnPHYXUgPkrJQ2WjNRb7ccafpfNI897MEQL4xviPxPQBHMrgBmTuPU
         oXcg==
X-Forwarded-Encrypted: i=1; AL+hErFRxmq4oPEv0Wlt4ksid46wp0B+BnJ/0rvQ8asJ2gW9/jgFMum5Un8J1udqWXLd64ENuqwXTCVeps3RS1p2@vger.kernel.org
X-Gm-Message-State: AB4q+uHyMcBSTVqDNeTgGuWawo9CvRECBZMP3Vt0gO447+GPAshIOxBc
	TAweaesQQYug2CXCV9zAox70ZwZX6QmKPdkhlY4GLT3A+yJBUOmP9tWZGi/H2MXGRpyOqyxYQLR
	WMQpcJULH5+2Bkum9sW7KCz7PsqQScVCc4CFPP/V+v9UEg6XC4sk4TqRYcS36DKGqqvbAdoS39y
	kN
X-Gm-Gg: AZFdTZcmJWR8xIavPV9QRtDFH4ACcYEnsXqtQXXMtao76jW24wG5DQkXIOo+B8fhGhS
	bPkTGqti4aaSkAn0XaWk95ncbVfZn7qWb96fJ/sGp10hLsC1KMrRbR3tcIL39gMurWipTQF2ApX
	PrASosuN4itqyO0+vFm9MSWObGf8iNoRhvFldjhFRUCpS6cdsoEBDjB7k4e0yc89f3IdX/4k9HT
	0mkYlGWI2UZsRy178qBTOZ4pRbmu3ktCk7HH4FthPRs4W+7DwZI6tZTAHyJxChhNftJbxpNce7R
	0gDRUGjxRz1OlHspdTNsyBSxWNAxstzuXdd5CejAqS8xa4my3j0MWEiqgqmxSLYBscGFXaV95gb
	a68OLpcteh6ulHNpAcvl5hNyqaf3fWCQnyivKdB9vpzgUj8pKPeUUq4X52bZqp4LFXQWpyV3uoV
	2kHtxIcWEVz/HrzW0Fqq/9KZpw/qFY1aCNTfnfAw==
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr2935147a91.31.1797156794257;
        Sun, 13 Dec 2026 02:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr2935127a91.31.1797156793761;
        Sun, 13 Dec 2026 02:13:13 -0800 (PST)
Received: from [10.133.33.25] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm7009829a91.1.2026.12.13.02.13.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:13:13 -0800 (PST)
Message-ID: <217fa178-7531-4831-9d73-ce20faaa9bac@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 18:13:07 +0800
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
Subject: Re: [PATCH net-next 2/2] net: mdio: Add AHB MDIO driver for IPQ5210
 SoC
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel
 <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
 <20261211-qcom_ipq5210_ahb_mdio-v1-2-74e61b918ae2@oss.qualcomm.com>
 <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: aOQ8KAiAcUMWIVs0ErWSwKm0vKgki7Ru
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzOSBTYWx0ZWRfX+0ZdhLbcjTKo
 fMX42hNTt01ud/ML4x77yWhD7HGbuEdF8DbKP29WG3CquT4rYP4fFIXLnywuQFCLHWkDTN3UHQM
 a0ppFjVMToYQEN9fYoCuLNvBDRmG9b8g6TDyctAuP+OM7+DaBE3eMtsK4w4D417ECPFLGBFuBDP
 WjKqcpE9minc4doEu5uCcB6pP8rx9rmpUFbhvfQ+V9daAVWRlf0YUmWLDK63NHI3ghyUrwzYaxC
 18AjyxrFzlu6eLmGxguspnkfKY/tSGePySXNN1CKYAQtb+p0valccWfPypmkQcnCO+RWfLfvnnF
 jbN8ZK1emUne6oD3GFfNiqfN0qzzXBdkjqvNJHlqTzs88iqfIaiHKObD9bF6NupzG80PvA2heUz
 JMRMkuge7MKP9S/fgi0MVyH8lIizLOWurTTc2roa+dcv62xM/waPX8Dj0el9tlSaK4wiRqct1Zz
 czfC+unLHUziRbbQbOw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e6fba cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=X6-Py-XEPCrQe9NCFKkA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzOSBTYWx0ZWRfX2GqxjTRzcgeT
 iZgpicadHTx7YIaaG4ynP515SSCWaqSTD9k7whovLt3O5HnBca16+EhuGC8TGVtwaZPA3C33CZx
 cBSLB9DHeV88fE67N16SsIrTv7bLIzc=
X-Proofpoint-ORIG-GUID: aOQ8KAiAcUMWIVs0ErWSwKm0vKgki7Ru
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130039



On 12/12/2026 9:26 AM, Andrew Lunn wrote:
>> +static int ipq5210_ahb_mdio_offset(struct ipq5210_ahb_mdio *priv, int mmd,
>> +				   int reg)
>> +{
>> +	unsigned int offset;
>> +	u32 index;
>> +
>> +	switch (mmd) {
>> +	case MDIO_MMD_PMAPMD:
>> +		index = IPQ5210_AHB_MMD1;
>> +		break;
>> +	case MDIO_MMD_PCS:
>> +		index = IPQ5210_AHB_MMD3;
>> +		break;
>> +	case MDIO_MMD_AN:
>> +		index = IPQ5210_AHB_MMD7;
>> +		break;
>> +	case MDIO_MMD_VEND2:
>> +		index = IPQ5210_AHB_MMD31;
>> +		break;
>> +	default:
>> +		return -EOPNOTSUPP;
>> +	}
>> +
>> +	offset = FIELD_PREP(IPQ5210_AHB_MMD_MASK, index) |
>> +		 FIELD_PREP(IPQ5210_AHB_REG_MASK, reg & 0xffff);
>> +	if (offset + sizeof(u32) > priv->size)
>> +		return -EINVAL;
> 
> Can that happen? Is the window not sized to allow all 65536 addresses
> in MMD31?
> 

It can't once the window is the right size. The offset decode covers
bits [20:0], so the window is 2MB and the largest offset used (MMD31,
register 0xffff) is 0xffffc which is well within it. I will remove this
check in the next version.

>> +static int ipq5210_ahb_mdio_parse_phy_addr(struct device *dev,
>> +					   struct ipq5210_ahb_mdio *priv)
>> +{
>> +	unsigned int count = 0;
>> +	int addr = -ENODEV;
>> +
>> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
>> +		addr = of_mdio_parse_addr(dev, child);
>> +		if (addr < 0)
>> +			return addr;
>> +		count++;
>> +	}
>> +
>> +	if (!count)
>> +		return dev_err_probe(dev, -ENODEV, "no PHY node found\n");
>> +
>> +	if (count > 1)
>> +		return dev_err_probe(dev, -EINVAL,
>> +				     "only one PHY node is supported\n");
>> +
>> +	priv->phy_addr = addr;
> 
> The binding says only 0 is allowed. There should be a check that addr
> is actually 0. And since only 0 is allowed, you don't need to store it
> in priv.
> 

Agreed. I will add a check so that probe fails if the PHY node is not at
address 0, and drop phy_addr from priv.

>> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
>> +{
>> +	struct device *dev = &pdev->dev;
>> +	struct ipq5210_ahb_mdio *priv;
>> +	struct reset_control *rst;
>> +	struct resource *res;
>> +	struct mii_bus *bus;
>> +	struct clk *clk;
>> +	int ret;
>> +
>> +	bus = devm_mdiobus_alloc_size(dev, sizeof(*priv));
>> +	if (!bus)
>> +		return -ENOMEM;
>> +
>> +	priv = bus->priv;
>> +
>> +	priv->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
>> +	if (IS_ERR(priv->base))
>> +		return PTR_ERR(priv->base);
>> +
>> +	priv->size = resource_size(res);
> 
> You know how big the window should be. So validate it here, return
> -EINVAL if it is not the expected size, and then you can simplify read
> and write.
> 
> 	Andrew

I will validate the window size (2MB) in probe and return -EINVAL if it
does not match. That also lets me drop the size field from priv and
simplify the read and write paths.

Thanks for the review.

