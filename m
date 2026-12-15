Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341435;
	b=dkJuMCX17H/5iFc3foHKap86EJGdEVabf6hRRLW2Je5u1YXbGy5H2PjXCDdU7qKd7pNh
	 0NqISJ4i4iocQ8DEUJsBH5fpruQaMX/TtY7jbGBcMll15OEpculXt0Xr51O1hhFymR6rG
	 as70LAVL8+ODykJnMLIvN5LdCVvH37BnTKKqip3TDzzsYIkF42U007bKZ6gbzjlA8RGvq
	 xVwSM3R0xfEWsQhK4BZCHomOkX9hpNu89xjqnlp9aQnyyGJiMOuL5ok7BtISmq13OqP6I
	 WsAm1NHzWunPmKhjKxMIO/XMddTevWv1SBMcFB3IyjFSG8Jx7rgwJ+ynveNggVoveqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZyflJzQzS36RPZOurw73w07qFd/mzz9lIkR0MLXm9Cg=;
	b=GqUoXtPDHj3nC47wRhWJVxIOcpSzRz5gjVo/EQsVtDjyLUKzg3yPKY17tcrn4f1CZD2k
	 xUZHnwdcrTAYeJBb1F6PVKH7XqshH0uv+XNyF3lJr0VPpyZzZ1D6cwTgKg5RAqhcctXyz
	 4i0NHpp9Bmm8qZx/mLDH+e+6YzRYLc/4n1Ms5oBy2q5m7xjESYaIFwLapR/ZlGnxS8C2Y
	 jPZ5h6yaTWlFyDX4YcjEs8o8Jx1O6UJ6eLTrFLkfXydBJeE1Wl49U6FBNZnceknbkt0bb
	 0WSYXonKWmaCT0r/Vzz1bfk6aW9q9D2d1F2FI0bUT/8iw8Tfmyu+++H9z4VsuHkKReA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BejX5o8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzq06pkO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B66A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B66A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BejX5o8p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzq06pkO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1D4c3191778
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:30:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZyflJzQzS36RPZOurw73w07qFd/mzz9lIkR0MLXm9Cg=; b=BejX5o8pR2k74Bc3
	xVSboDNKW6ffUjsWqpQtP+1GqJAbSZrfGToVYf6R/tDB6YcUp2xlU5b9YmTMfZcG
	z0WGgB3di9J+puggvoAokeSV3BOpdLN3KQBz5wM2ieKBLtz876FQbLrqvmc5l074
	ty/m9a0IeavLSrgJLNSw157DxtJIV23kJIpHOlzggq4Q0D56Fdg05YN/ripxpx6t
	KhJtkmcrsDuh/1f02j71p0vW224jWiCp6FqW2qb6jcdfgeGDzKVdJ4cnHohrxMVw
	BAAW4xx0kVJe3yDxb3/ReVEsYJJqiA5eRncwN7sBDhGVTlplbtUwXzevuz2J9Yli
	WU7OZA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1k9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:30:18 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f15942731so20749241.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341417; x=1797946217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZyflJzQzS36RPZOurw73w07qFd/mzz9lIkR0MLXm9Cg=;
        b=Wzq06pkO7NP6UovDrx9QD16WKETEC6nSz49tVozJr4wS0boSEXVJ3A9IA+h3e5wFiJ
         5CLqFFpPRHyN312jkmqj/zEtXdjlmgO2w6d70X6SPrc/eW7UXFXOtBBbtPnFlm/GqHBE
         u7cCGo7zAwN0wCsdVNzX3snETTTWD+EvSbJW1U3KzlIKItV2kq47BcU0oTIsCf1JqEdH
         0QyZvIs62zg1AqQOhzCx0dbrg75sR2UtSnsCYU93rcPX5dfAg3SyX5KMZv6NePAxUxgd
         V5JQe36boAlAYUsEjA+iaxqh23qAMPNRcfjDdj4SZPJosUZ8lyD3tG/+pBom+0MOofTV
         qsxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341417; x=1797946217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZyflJzQzS36RPZOurw73w07qFd/mzz9lIkR0MLXm9Cg=;
        b=ITkLG/4eXEzb9bDrHxEk/9QB/EXwG9fcbFg0O87H1VoC+6tk+A65t8ToA1jZoiJQeM
         eLWDWTLjx6RUrKs56NmT6ECO+Cp8kv0WIM9jO7I3q79J/kxOfQYE1dH9RMUX1JeCGl66
         gq+Jfu1nRb/VvRsql9vTLEK1cQUHBo99hdraciiD5D2op6W+jGm0GeLdWcLr/fUF9o6X
         +YSqTRe7xj79d3YLHM6C2xezyty5EgkWrnxB7u45h9R1BKR9stZ62oJ78RLe0eA8F0he
         0MmFqdSEc8ppps7hR9I6K1BdpaQodcOBinj85VJmQ5QmkAkTbkiS4AUxUZ5QvCDwMVw5
         1HhQ==
X-Forwarded-Encrypted: i=1; AL+hErHR1z2UBo8Qun6rPQsl9x15X798nM8T95xlOvwn5a+XqNqxpgVrAmKv3MtT9MLRng/xW8xRomb+d7qB2hFj@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Zz7trFXmo06R/IzYEzgT0KZXs1z28oY/FuLfnuqmauDEbiqQ
	RFNLr5ux8Aa2ov90LD9Mj1yKZOQVQSGs6727ocF1Kvc7MfIkuJBBQuhbtNojmBFzy9dD9fQKJJ9
	F9UNWgHTtJpdEg88sdRJmKbvhArdk4I9TOKEzaeele0QdPOZd/W1tylUYfLEQjTbei0y3
X-Gm-Gg: AZFdTZfQHd6sNzBIAUUucT6/Okj0hD/LBKTQ7TsZbfgWXBTewqPUK9idAeZRFKd42Qt
	ELskT2VijykEBbdQ/OCukwbiP+vIjWJ3XAcHMYpIeREAenbv+jj/2ChbkdGskLjhImvVJmjXzWi
	/UaFv//IjMPXB4H2eTVA56sGKMQoFXmI3nNe8PLE5LTtqLB8ca7aiXH8E9ikI12DG+Uc7vtSuqG
	QKtzNDc6gEDirkoMNTAOQsc3nsKNnXECJDzK0T9v7v0DAQ32zFhHDE8RTdYRmqmdOIb3Xjv2bmu
	9gZZ+KL6zuwCw9KAF+SaU2gcoR6oo4bycPEVn56d8VxO1YzWrgjsAAP9cDYjLkAvPxTMi7zDXf1
	BLbHuqskNRDk3TqyvZVdqsumOOyNVkJTw2HoI/RBVoLxOuDeuqevT2g0QlWokAsCyzwFhiFg=
X-Received: by 2002:a05:6102:3965:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbbeec72f8mr712704137.0.1797341417334;
        Tue, 15 Dec 2026 05:30:17 -0800 (PST)
X-Received: by 2002:a05:6102:3965:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbbeec72f8mr712695137.0.1797341416939;
        Tue, 15 Dec 2026 05:30:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400a5fsm460066e87.41.2026.12.15.05.30.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:30:16 -0800 (PST)
Message-ID: <39ece6fb-5921-4b2e-8c23-0a74a6c34a1f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:30:13 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: glymur: Add EUD node and route USB
 connector through it
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
 <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+cVJ1QF9vybg
 DOAaKE57FLz8UxAHrA0s/nHnd3pQwzFXTqEXomKsJecKZ/22fmhCyE09J0jEiYRppEPyOIe3iZS
 mASPzr9XXTyG3hj6IYCp6wxeR4/FGU8=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2140ea cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=vJs-ZocqMjvYDXRfZPcA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: FhLNVdbAX9PIuwIHb7HApE6QQOaUNNJo
X-Proofpoint-GUID: FhLNVdbAX9PIuwIHb7HApE6QQOaUNNJo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7H9WRFdSfc+6
 cON8kNPT9T8ChzsaqH2MjFFwgvrsgQYTUj3HSIHlDrnH98t58gBRnxkf7CKjczumdTfTPrBH1Fy
 /U2Sqf59D+5QD67YGZbILxWvD4u3CnnA0zsfCIKFfgsiL3E+VN78NWqVNH20pTMCNDJ/9YAHou7
 KN2Ba6aiIWPFIlpIm94LO0ObPHy6dNH2z9w2ttEICg3GGJ0tHbfgsOuj8vYpjKNchdkvtGxmjt3
 wyKBAXHwAI2dvn+Ei2j5CE0Qy4vXNAKqYnU9arTQlKWzBcRut0FUMlfvkI8kJPul6DngM+Ylm+V
 ExVgRa7hyihiMm1ggr7XAdhlN7W+qC93znla43bi1A+dmSMBEQundYlzoiIWJOA24JBRtb3fE/m
 2vUlXqwVW5rGsyy2osIMgWTOZKQZZlTntZTl/eY3Ihn2vaRgJfR2dFblgtYUeMeIFibi473vqI7
 oio1SLOZr9AIMFX+ypQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

On 12/15/26 2:17 PM, Gopikrishna Garmidi wrote:
> Glymur has an Embedded USB Debugger connected to the primary high-speed
> UTMI path, allowing the SoC to be debugged over USB.
> 
> Add the EUD node with its register regions and PDC interrupt, and
> describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
> role switch.
> 
> Route the Type-C connector of every board that uses usb_0 through the EUD
> connector endpoint instead of the DWC3 high-speed endpoint, so that these
> boards can be debugged over their USB-C port. DWC3 allows a single remote
> endpoint, so all of them have to be switched together: the CRD and the
> laptops based on Glymur and Mahua.
> 
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

[...]


> +		eud: eud@fd0000 {
> +			compatible = "qcom,glymur-eud", "qcom,eud";
> +			reg = <0x0 0x00fd0000 0x0 0x2000>,
> +			      <0x0 0x00fd2000 0x0 0x1000>;
> +			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
> +
> +			#address-cells = <1>;
> +			#size-cells = <0>;
> +
> +			eud0: eud-path@0 {

Nit: unused label

otherwise lgtm

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
