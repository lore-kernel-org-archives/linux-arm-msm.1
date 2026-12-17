Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501980;
	b=y9HmXAStNX2nu1RpfK92sstUpHpu8dewg14O0aHK2eRDPrJifcFVm1f+O12PJeAf7vY6
	 0fYDdlVuiavgvEHoZ+Y0bxoeeL8HlwFaN+EudANFoqupZ66wLGatJOapdXK3C2LBl7RdQ
	 8CtllUyRNUOIuBXatPDgAaMFgiDm8JgNR55jmpAuYUi28BbxjnwNDNMlkRREYnbciCwQE
	 IL2ByBebztRsJAPngEol3aiXr6A9a3LkewvswyljKnWb//gpuVqttiNw+7njDp6qv8trQ
	 yAPYnTrsaL9agGTCF/ui3NIAVKOXJu1VjSKceR5DBwHjDYCbA68biCdkSa6ypXt1KEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
	b=OtVWXqnZECR1uKVXyXCFO19SVFC/X2OnfYpAjol5ErJwlO+UJM2skACyXhiRDIfTdnvo
	 ioyzXTK7ZfvqjUmvnIQaCfrmE/IBvy3P2XJmTavYyMx72B2XIIJiiqxyOMTdMvIyEg6lQ
	 hH4SwA7IQZaLlO0jHwKr/bGBd2E9cT6xyWESebzmp/o9FeRRjVcOT+Fh/ChUzNxybRmvq
	 WHbYTbkGNOQDPF/AWMOjLkCi8LYCEsb3M0T5wbNw0C4896a/RjrHXEu+PpSnML07Xb6C3
	 sccEDz/2orFcQLT9s7fDY3wzI1GKLMDjvmXe7VxupaYXsAy3pSm0DOEdyz1CZxeOxbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izXOfWRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZShdJORA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39F8606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C39F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izXOfWRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZShdJORA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c54h2772892
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:06:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=; b=izXOfWRjjmMm6wCs
	PrUrGza/+3YuUFXN1ChBSsp20+XhGyvehC6RavCzVvKsfrnF2vpv/jyyAH+S13pw
	rx3oonnuBCK+vRaKmmmh27rGoIXZbPJq0JTkJ+TCFcB6C/BcnVAwkcG/GuL/ldVo
	A2fZgU1QBtvyqASqRKaUz5R0UCJOGk29C1BuMhoOlOmCCpDg3gKZZQvhiiP4kdKv
	weOIxwdpssPt9ay5Bt0kXqlfs7DbPuWMVg/JpkBNg8JNIsUb2Fs7YZu9hJ5M93Qn
	Fj/MGq9paWUC27p9OlzBDqlnkZe2tddcnSMyTSAsnvoNucBbHK83GK+Nml78onRz
	I/SHog==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3cd3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:06:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so806215a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501978; x=1798106778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
        b=ZShdJORAlfnP78+33pg53gdaLJYEauSr1GDf6eJxWxQAFgg92NCmKQugMYHNxwzXuG
         UgC6y8Ih06GxwzsqSqL0nMYDft7C/Pt66mb+0uYb4XbRXWjyX9pzbQ8QsK4AHn/XWPkR
         znzg0W/9GF9eg8OMObbm9U9aWZ6HmCk2kUDa5NiwNjIhoZv/4V7SsBAlHDVcdqhQcQen
         tNpecDAezJfVl3mkMtMgED9VpPNBGR8E+whsgUcRvoRj4fUG2RqqdvvDdJXntidsB2CP
         sTYyMczvACjWpRKVQkwYkCBX+6g+mYad7K1E/91zdsWamTFiJjsZy2bRkJaymvqja5gq
         YuFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501978; x=1798106778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
        b=IIh/Gw9UqIogF9lOrh8BKxyb7tebenrXNfrBbvMTqUtQd0m4ZlOOqJuazs1enYAVmy
         GJ4LbosoJ25rJ32zisoCLNzI0a4T7Pk1QQ6JEWaH+y5Om1SsLfcJK5xdMsKHccF3cpMe
         idKhgyHOSSeE0dAfWn7Qpx5zNL3pp0R3DntqVR31mynWlp8IgmQy7UwOfkf5zqwV8jpV
         QfO7ULuP2+Im2AeEzDcHavKz2oV36WhjQiK7pizzpoh2nQrDZ9HJXWTRYAQmU/CG7w7v
         IFyQDxqrwazDmUYnOFWCAIoJ9Un4nzP/5eWm6X5Yb1BWqlAZj2wSXd/OB2TZEgOFW2qJ
         pSoA==
X-Forwarded-Encrypted: i=1; AL+hErFHYUikb+ifKhx8+GBz13oMxKzOO7lvIhWDEt46FTt6kH8kHPtuNiT4zUT0F1zJXaNB9bvuaxS1ZYZi8D9f@vger.kernel.org
X-Gm-Message-State: AB4q+uF598ZnnD5dxu5z0hZToniQtEF+Ar7cRtPEwMirCFiPQD0JoYbB
	tmclPYgbWmlGsI8/UQ6wJr+f3G5OcFEU9UhbAN2w2VKmXFvTcX71KGdKMtgoYxXN8hHAi0TJlTi
	aIZuIy4G2NjerG5pTI9tGpzkIj1wLWgXTEK/G/FjBh62+M4ACG+q0SKq3Vqouv/Jxd0poqmXYqn
	J1i1g=
X-Gm-Gg: AZFdTZcj2tdiDUHG+wdaIplJoG7RMHqqgyzggu29pax3OaAZy5DkPjkCdW9yfop0i9d
	hNXOMzFv2DzeOoKppF9IbfMiWE2JDTjxtxLJjDQ146ay8QTeFaQ4JQcjN5oEhcsMMDDjGSDK3iw
	gssKXqFpvPFNzIKdjsFqvyhRgGLy6bHPILd5w4C1RUtoLhBGhEgHQvXZ4cI2BQsjnoT6KbJ3KxS
	GnwVeRng//krdNXI9PEFEVnmbNf66EPZZTRprs/0rCShMzHbBptjJyJ3nqcE6b/p/gn3I/XxATG
	kwPsnkibT7cXOp2TLK20YCiuZtkdF5WpPGQANKYH5OaawObUieszqeTDxi9rN5qmmFv4y13UPw2
	0dKKNhcFqXZs6rH+mbrBFiy0jP1UsTQdOXB6KijMLHnrK/G7RKB29ZXISqXsNCCvHhFsiTS+Ra0
	beBQ0aD+tQHhkV9q7au3b2zUAc7IUW3Srfkzs=
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1054210a91.18.1797501977612;
        Thu, 17 Dec 2026 02:06:17 -0800 (PST)
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1054181a91.18.1797501977152;
        Thu, 17 Dec 2026 02:06:17 -0800 (PST)
Received: from [10.133.33.87] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm16183525a91.6.2026.12.17.02.06.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:06:16 -0800 (PST)
Message-ID: <fa22e91f-f4a6-4c8c-8276-d3d5af62a35c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:06:11 +0800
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
Subject: Re: [PATCH net-next v2 2/2] net: mdio: Add AHB MDIO driver for
 IPQ5210 SoC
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
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>
 <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b41a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=mqn6YTqNp3iJm31GWRwA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: v-6Pi0QWTIvf18BIyd-i83ix7KWzMXCz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX2l4qAFwiL0Na
 BjQTYTAef3RRsvVs9CvKVlih0ho9p1x7f8STEG+rECtuFqgkh3JcI24cmzg60YPakOavAyvJYKn
 96C7txAsGTro4caiY6WuF+RV3iBrdbc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX1lKKzHjDNyPZ
 ikLQHL//2fcBddxmhvo0EKP5XcIfPHruRGSqxzjBJ9i5dQSszUxq2pYlqKtM1ibwtv8GGd/58ag
 Kk4+YsGYVfUYewXzf94ncTFUG9UyVWoN2vXI81EH6n74HyQw+SrHYbITC0oSiLhuwrGFvF3sP2t
 FnVEc9mNDLLQcBNKMUaxQPv/VfiVbbXQjg9riM0s9JiaxL0vXIKfxARRKZiqaKIxMjP8f02R4pZ
 m3y8zyIi6dveJoutlB9isJzLbNZvTaYBytTSPvyvT6btPjAK/lBOLJi1b0XGP7KTo73piswfFNB
 rj3fnKWEisIOjR+hrWdIg1/4n3joMHAPbLjLx8vSc4dgTffAEhC7SKdGPsaKm4iVKu3jO1tuy9k
 EmO3nn9dNqpaR8FULG9vEMtsom9wzfjqV3pAA2NcYU1wf+HO/B/JcWGwItRm9cpDHIk6NTwRGvP
 xXuEPgCtFk9JJe/9jjw==
X-Proofpoint-ORIG-GUID: v-6Pi0QWTIvf18BIyd-i83ix7KWzMXCz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040



On 12/17/2026 4:25 AM, Andrew Lunn wrote:
>> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
>> +{
>> +	bus->name = "ipq5210_ahb_mdio";
>> +	bus->read_c45 = ipq5210_ahb_mdio_read_c45;
>> +	bus->write_c45 = ipq5210_ahb_mdio_write_c45;
>> +	bus->parent = dev;
>> +	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));
> 
> You can set phy_mask here to limit which addresses will get scanned
> for devices.
> 

Thanks for the review.

I looked at this, but since the bus is registered with
devm_of_mdiobus_register(), __of_mdiobus_register() sets
bus->phy_mask = ~0 before registering the bus, so a value set
here would be overwritten and only the PHY described in DT is
probed. On top of that, probe rejects a DT PHY address other
than 0, and the read/write callbacks return -ENODEV for any
other address.

If you still would like it set to ~BIT(0) for documentation
purposes, I am happy to add it in v3.

> Otherwise this looks good.
> 
> 	  Andrew

