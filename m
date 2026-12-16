Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419103;
	b=UbrfRKhSLOnZGNhEWzxydSoBpaXKiMzEKLZaj3XuiK4IEYjEESOHEtqZOZKXVwhB1wy5
	 HjeHHt/3HGIuL7p84cd53qQmTdhkSSXXEJ4CCX3mDN2cV6/QjlaCjsCK+2YN0J/QE5AGU
	 gyQb3JE11zDMIAPwBNo/vSwP5lVACwgJf/m0ZpjajAGPSkgYWbEWqPV8eCBfpbsY2G4SQ
	 inqQ/h3JC+fIidR42kEPQPG5wBoFUp0be45m+IJzIPGrtoI/7TGcTSDgZvbhI+Q0RQtbR
	 IYFRBWjntNQYpfJP9bclaaKhRkOwRXs7txMu4OCRnfJ6bdij1g2ztFkTGzeTUQ6GR1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
	b=gRgvjGDELA235A2LepG53Cc4rtQbzrwSvilnz/3g761xTEOkTMhpR+HCOL2X6Azuyp8f
	 WSsFrHkAOK+l7wurIFV0USWlOItBdof5rv+wdu9LVZWjmZGX3fQaYcleWX4GrUoxBNI30
	 4DeMg7rhX4VsLyUgwdudwa33Itl3GuV7A6qA24yk/IlbHZArMXPfuzB03EUE/LbE89K0x
	 pg4zFdojyWXmbS1jp6C9zE4eQM3kLri4PNYJdduIGYzohrgc/zeLIXI9Ys34v20MRCE8I
	 5Hc5GstcWvejTlQvMdxZl99wx2BPg4QtME1RCQMooSrtPXg98o9warea+VMYN44cBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNjfGWeI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10041606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10041606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNjfGWeI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7TP1860067
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=; b=PK5rj4IernxL51pr
	Jw/oVqPg6xJmmaRjCM75bYEug6xdm0Mypn3AwLqNJBbPzwVJ5Iatardeh86mT8bH
	dzU8oKSrlMld3L2PwrFMyppRJiu6nEd5YmVFUX8eier6EDPYvm9uH6rWTB524aWk
	Bvu9TyRcvQSyPI5sgk4+pnDR1vMhNu8qDRxsajQ92Zo+Og0oYmgoi3tgae6KsHvx
	PiJGalWe67IHHQF8woJ+121Now+plcQS9vB7cN4WMbFagkCRWNVEP0dZ+Nzk4rpV
	x1x8jCe28MoU8gz7smfLm4JcMhb7WdXeHwje5TBwtNCsCQoNXG4EDc42IVeTXFZy
	sPtN2A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53e6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:05:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602cdecf95so2798451cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419101; x=1798023901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=TNjfGWeILYPPNLd5yNqvWM8t3zsylTf9wKqaKhioGE0rpW7P/26PtM3Yenr7gqTQM9
         2gDAmh3pEI/qoa/qMK7j/urRn0Wu8Dy01hAkQU/WJBVp9sO3+O4m2+7gC4nyEfGKN/8b
         t1BC4ZR1tlGGl3IUQP49m1roQTi+ERpNYfjmRHWjB42Q7BIaT05Br2BZNHbkohCcvtWT
         xIoxtEJ4XygjdSjYQVUJR1bwoxB9T9Ju1oYNxlSXLLup6tXDTyeTCXzbpjbxDOVf7Alt
         TiX+9FGkKbMavw83QRvSt9MyhYN6BW6IcVxUjtCajNlZ2U9tgJ1y51MJ0ET1ftloVFs+
         F2rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419101; x=1798023901;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=U1FOlHCQLbnRy+jgrWz2vVeuty8/ZKNuHg7MdyfcblTp6xcklkR0Gt3LZV/x6bJ+wo
         csG484fGtRhkB4s9r8uySdaCQEXamLPeR1rnrnohH6gw0UGNZvaXA4GMcOv0dsv5mhs8
         hmQ4/jsCbJRuPwwWuZUm4cRb1zYMmy3VqCtlQQbAp98SYyP1rPP/IFG5ned1r4JAE6PQ
         v26aGCArB6bcr9aoYprGUv8D8K4q3Cz40APGjUrNUN+5OED9v+CamnC0ZQJFUY4P7sE6
         AHiB/9pBWdyz94N9OkLcLAUa8sWSmMSUnfUKgPArb4YNRwapr7bqQzXQkNLp8E1zIx5K
         NGOQ==
X-Forwarded-Encrypted: i=1; AL+hErEZRmmPT7DDNXKEhYLtNT/x/u9BLkX6fYoVMsSwEEvylqUvf2fAmLcRzBXIFe27k8SB2rNz38mUOF/04+Y7@vger.kernel.org
X-Gm-Message-State: AB4q+uEJSR0YbJS0/K5Zsn1MyuiBk/7xIzAu2Z442f1ZvwoOOD7+MBeQ
	TMeZJ/aV0ENThP7LNOz5N6tRzSQRryeEDD3/ohjPZl2dnqEfvcIua9rlLDX+Vr1TNg3ZPNZIpor
	tU8C5te/fcE4AuRmY8/18GcUJ8z2IzOEqvLDPkPUR6/7B3fkwrAqjVDOFhMJtF610p60a
X-Gm-Gg: AZFdTZfrFxw2tRCBXc4Kagd86cZtZDH91F+zuBy/zU8eghnjQRVHpmM4O2I7htXjaQC
	GwvGSgiYwzwHinoy95tnyU5EpZHo0VVo90j8u0sX3PpyugtDjTsa1gd+HNeI24gJKa7qkEuKYGN
	g/3fJ473uKbxfyP87LlE4ZpJ147A8MzEscVP0W8leA9T6oUC+Bc6/uixQBOqlfk09Wjq9EYf0Fn
	ezxh7n91y/GBr+gs3KusEPrVEidwpqx67qF9ldmtGDlhTNy8iVL9NNGCeMcYbEWDBvlHhCnNqCi
	wvNbk98PrlqeY70TPM7uFdb0lURVCAW4WIaMUKkcbd+0etl4OwXdU+sDdJwq1QmSx280xFy1oQw
	hHkD9qsFJhh3O5tXjzUtJ0H/YQZ+ILRMMYZqslKA5P4zltWPBwpgLF8DAMb6R9W4gqztvDEbX1R
	Kb8SEFvw==
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38046331cf.1.1797419101243;
        Wed, 16 Dec 2026 03:05:01 -0800 (PST)
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38045741cf.1.1797419100632;
        Wed, 16 Dec 2026 03:05:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm68025166b.36.2026.12.16.03.04.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:04:59 -0800 (PST)
Message-ID: <d8a8bd3f-2c21-44b0-9387-a4bd91bc2da0@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:04:54 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Luca Weiss <luca.weiss@fairphone.com>
Cc: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
 <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: wQ8RdyIW8fsMXv6GHksWUA0CJqvSf9tv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX3G3iujwAfANK
 +88n7V3jcX/zgeHHmig+HczPqS2Ld1D16Y4E1o6E9DSO5pEYF1ka0svG4Nm7E3/avCp+wd/nIC/
 WjMhAidE7qkVE7HqiklazEeJ+XWhkxY=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b22705e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=mpfPiu8ox980EHx7jnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX1sYryIaNDYN8
 nWp133cPQxmEmxc3AqfuShMd1qA0sN3T3b5OQlXQVq+ZRUC3tsllrmaNF5WThHkc/VGKk6lIF4v
 qwGCSBqyB5lT5hztWok2/dTnMEC8ZW73bjN8qTw1NKbSIdEp74rkt8I9luDxiEB06/HkKpdDAAR
 Fa2dDTmblHH+QZ+WIY4rkx/FlF+Rag96Ex3kQiwBvnlHmBOdz5JXbVQngZ1UpLWQQbhgE3FtOnD
 GizWAAEa75UgeOGrjgs9CJzpsKVkKvqVPRVJjDGgjWg6Q4VxfCFCqLP7qMpgElkh2zNJ+FHXsKK
 1PaSLD8y4jsNBskhf3hpV2GHGTOMAg6Z5ULURgSGQuMrpRTwX1dgTFO2HiaKYNuA7xpBA+G/Xvi
 qTYjFdr5moV1JDxra/MMO+x1XG3HDjbhDm6gKAAEiN5xZova4c7FCdDCliw3jAHDcm7xjLEJhMB
 AFfkmIRL07n+T6C2RPA==
X-Proofpoint-ORIG-GUID: wQ8RdyIW8fsMXv6GHksWUA0CJqvSf9tv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/16/26 11:33 AM, Dmitry Baryshkov wrote:
> On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
>> Hi Konrad,
>>
>> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:

[...]


> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off.

:///

[...]

> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);

regmap_set_bits()

> +	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);

Konrad
