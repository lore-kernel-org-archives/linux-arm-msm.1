Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027885;
	b=EIgrFzCU/ShHt7hpn7ffWbeAE/4hI4Y7s7Oon7GDnKJLRdCdUSfFepEGLgBgX12sty+d
	 Sa19Tz/YYXw3zrdwnirmopd4iMkLMp3I/7/ISrmfynXYd7e7EvbQzyKzeK0EUbI3mMFxs
	 DW1/XkEYy0o3b1DZAmlzE5GrTCEEOoj42/phOOdV2cJkiaNp1byM+Mx+gi2i/2jKiSLcc
	 jJO6pDPZlYE6SEOxLYnQ7Y34F74Wlt3/0VnyMM03dofHEv7oS7kHfk6Vd6O9HwDdVOYch
	 7IHVDdF3/h9TlDx3NvLHboxHgcc5Z6f5VHFL6lQgFaaWX0H82Oi2vhSXt3SiXjyNANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qsv2rIgT8QJdEu1Hjbd4T1spjfUWnti1MrrA85MAOsY=;
	b=4yB5aHqqYI/WaBJ5IimiK4e64U/QllKsFHmhPgMOpPao4iCEDlR6+rDhdRbFgzrHUj0b
	 FRTRdpIbj0/XCTpKv67rSvUea1PQ2gBOk8D935kBEymp5J/ZLG7r6gGR7CJgHLSO5g1DT
	 ZUhq5KCFfpHbXs6zzaKI9Li3Bb/qrbqx8Dx1tr0MYqUdJdydmz2rFkY6MGYZboOqVfTDb
	 FvNti8bIiCaNldkeBxH4ohqm/G1DshtnqgDTfyMw9BmNiAVYSYBIu7LjJca4ZAlIzj1qL
	 ial4dWpaRfiNaVwqwJTrwN8weDIeFEA/Y63ReVdRcNvfS96KNOOWlrl/RGcF18FRdyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4eoUWhx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TzsBQixy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290B2606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290B2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4eoUWhx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TzsBQixy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhGB787207
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:38:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qsv2rIgT8QJdEu1Hjbd4T1spjfUWnti1MrrA85MAOsY=; b=i4eoUWhxGXOzceIz
	uKrVT/Kwgds+oDwHY5tkGEYUNhJ+Y36rw4lw8QG9HFaAobQPX+eBfEXcoYL5jKb0
	+fjNX1wTyQ/2MUvli2EedyrixvW+FHzFFabOsA+wQ5pV5pLsFDaaoXUaSVZGwPjM
	jqiOvTbuBlwRR53d+IROAlmubLB7G4f8nzAv3fYpeHiynxPruPa+VU4gKgMHn8Ry
	1fu/KNmRJ+i4t49v4M6gvJTVXrmE0XxBbXUWD+WHlespc8xzKr2el6vRBRYPtx52
	Rz6rsM8GqogezldDf5tFGmIqkhx+qEcXa5wlCDBoIfKcjptc8NV0UDSPng4YkN5w
	9kX+8w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d94a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:38:04 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so15001461cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027883; x=1796632683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qsv2rIgT8QJdEu1Hjbd4T1spjfUWnti1MrrA85MAOsY=;
        b=TzsBQixyHBUlUvLYYRl5nwt6fnbPn5svpt8+Z3wQr+H86Dxp89P0XXzPqA2E12RBKw
         TMXv8Ru3jU8u3rJGKGY/ezERzqVDOjrp5Ghan6DiNm3UHbEcXN6xeJ6mJPpLK/bLZpkX
         LhbSXcx+ZNRPu7oXQ0x6sG9+YK5SWg07/qjOJEL/YHp1tVkDJ3WJsTn1mOmqveCLyi9Y
         IaxUVXuEXgDmnl9xJr/Anr7cQbEsGLXcP9CrsIXoW0L+8NSqreEraMZ6Z7FvTyqMgw+T
         A/OHIOTRTx+J0bo+xTnkN25pvGa0PqpePyh2WbgumtYuYrx805Uj299E2hkTZzf9b8Oy
         ZVeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027883; x=1796632683;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qsv2rIgT8QJdEu1Hjbd4T1spjfUWnti1MrrA85MAOsY=;
        b=QvgAMkljtITJECl9b/FPKCQSov8RGnlgJBhQ7zXO5PHrRGlE8clwpq4HRz2REYwMsC
         Pv6GExXGV1lGGbO+G5OQ5uW+W2jPya+UEgaobmybqOLPXruOwW31PWK1GIRlNONeEIL1
         mprnJ+4cY8l7L5zw3jgK77vNXsegnSpgI6rEvY3BAXSE/VRWNj34lF0te6m6h2FVqtg+
         VTlaoK9LGrsShx86tPWD0wthvErJLNn2nZ9seWwU17OSwjiJ3xCrqTOSncCjgBhkDajH
         0FLAF8QO5WwuN3wxfHc0yGfb6jPIqFaAmYaMmtUDhOQzuTZPCeqprd/tY4dZN38QqiN0
         M56g==
X-Gm-Message-State: APuU4Z8vTUF0aQ22pdoa8pA1zW+AAIKmb81v5aRvDcSe0TuuEn/qfiAi
	WNGbi68vawIvIJebFZDn58UYl3ZxR95kMUgcPTbOYdZ2A6+V0zpvxicuNoyxKYrdPfje2wdHJOO
	ba7+Xb+vVl8vFC+Ibo8AiWSRaY/GTy4s3ZU4tPlJHayzIBvGKs8LErYH8sAPrVPer1eACBUeEtH
	oh
X-Gm-Gg: AZFdTZdqcm/YK0mdrCWzvhcvE+p1i4561CkgiNxdiY7LA96s8vuDuDWrIhwFhdcWkdz
	IA5mHJDqKTwFVLJzQR98GHjySic7aHhOMYwyfXdEIntrlKm1cMejA/t1N4Xbh0oAyrgX7MQieWV
	KH0zyxThS9lwrAe9nDcjRExNS6WfcIy64hhfpPBMM+BbisMq3VLoMf6WL7Ymks41h5530xDi0sk
	j8fQsqlJir72PKw1+SjM5aV4P5euXJYlejvs3fAfjLKLCtjYLOK54/r+YAyAcYmz9pY1NZ7yxA5
	EPs/W/tKtt2WL9QVblbqNFtO/hGI2qHwP56NpjPjm7rjnP8D5gCjSddq1UzrsdC3TxtDoDcp9cz
	kDFC1Uy+eEvrg5NHriabk3JYvo5MVmQg3ZADBR1BMGSR9VqjI6QAeuFrHwlhaJigTdqUZg+I=
X-Received: by 2002:a05:622a:7e4b:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55d76a32b2bmr681569321cf.4.1796027883386;
        Mon, 30 Nov 2026 00:38:03 -0800 (PST)
X-Received: by 2002:a05:622a:7e4b:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55d76a32b2bmr681568911cf.4.1796027882912;
        Mon, 30 Nov 2026 00:38:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm994276866b.66.2026.11.30.00.38.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:02 -0800 (PST)
Message-ID: <2a4dac8a-ab6b-41f7-bfd0-d96f51471727@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:37:59 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: x1-denali: Rename firmware to
 adsp/cdsp_dtbs.elf
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?Q?J=C3=A9r=C3=B4me_de_Bretagne?= <jerome.debretagne@gmail.com>,
        Dale Whinham <daleyo@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261129-denali-firmware-name-v1-1-c4bd6d6ad7ac@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-denali-firmware-name-v1-1-c4bd6d6ad7ac@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5RVlBecSb2XZethjuPq1ERuLvRdAf1Na
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX+dAP23zLJC68
 pnSVOVys3jvPHbRb7LYlGwC/2TxwdwVz3nAhdODCrKkqVbohdPVQc8yGysqCN0RmOcXC4HVF9TO
 haTyhnRNczzm9R4c+ZV7xu32L2Kmlkw=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d35ec cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=beBk2P93olMHs1OQ6Z4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXzCq3oW96dmHp
 MtyNqR6ZwtEhhY8BNueIkxDmCHTweB+OrK/2e6v8hbrmiWwm0qG8OERK5dwMR3W9lPr+55AYSxd
 g+RS+FUc3eoudjlltxvAtUWUAZeWiadJN2506CKiEqas8hK3ufw45G8THPCqJ5capj2DzeugUI5
 AWooxZ+b4wQUlzytIcYwqQLWDV6VDWgNkKuQILxrgNpu1EAXUgZcNRxo42sF8Q3/As/uZ6lkfJn
 HSmDMTeQNQgh74y/7YeLzUGeUmKWwCNWRo2K6bcP12BHX7zy8LnfdsE9nmouE6f1XjiR7ARbJk6
 IMwt8TXlrNwiAPmsilJd2n4MVkV86/P499rmmauQ8UorZmdZfWnq565xRgS1rM88JVhde9Va/La
 rNBljCZKdDIpq9SF0vW5dvVSXr1fcRxUX4V2mpwk5aeSqoFLejhgP1sTHV8YDLy9AOKF+vIpYlP
 ns78OwVXDFl6FXFPF4Q==
X-Proofpoint-GUID: 5RVlBecSb2XZethjuPq1ERuLvRdAf1Na
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300034

On 11/29/26 7:02 PM, Tobias Heider wrote:
> Microsoft Denali currently uses a different remoteproc firmware name than
> all the other Snapdragon X based WoA laptops. Change it to match the
> Windows firmware name as we do for other devices in the tree, see commit
> 983833061d95 ("arm64: dts: qcom: x1e80100-romulus: Update firmware nodes")
> 
> Fixes: 0d72ccaa1e84 ("arm64: dts: qcom: Add support for X1-based Surface Pro 11")
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
