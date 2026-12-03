Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300277;
	b=YeIzOcnMVhY/Y4wyWWuOfIbC65MXGRLKmADEPq1u4zsZZmI+yNEGBiYZkTCs/S/UkwiM
	 DyTDB/SUV+rwSUYL3e06FLbp+27Is1d27K5X9lnrI+AdHPWFk/2PWW8Ut0vCydM6ma6Ut
	 t5glAMU2IKy0mYMiYrD5Ui1optmYTLLnOs2jreKSLwEq9YHAezAGAkAR06FLLuewA2CLX
	 HQvcSgzuo6BGvGU04eyTo6e5aIyDnC9VlHstwPBI2ftVmJCVgEGMF/M6twz54iPV/ctjy
	 Uucku0asirMntDjJHwjNSFYxL7U/GW8blhRMqutqodJgKwqde6Bl+T2BcnQsSlQc1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
	b=C1HkjqMhhAdrlIj3l+urAI7bNvsKLjQpa3wFYGe+XRlmrZf6K4GvvLspjvCI5WX3P67M
	 8xmzJ5MmzaM5KC10hVP4z2N2vHIiwD/My6lz0Gj2bPS/+O+zo7sWML+Ur9pVw5O/W0PPV
	 zQ34XvG3/tqsfOho/lEpqWdy5C4GIURn8LRipsgtqPDYJ+LqdvdylPIsLa8la8fn/IRej
	 kNG27oxqmHFDWv0mNtSsR4FoC/cKwccy7rPjEjwBKXl8qcmSuOXxzmhXR9my1QnU+if7w
	 lgVI7kvfa9a2Iq9t3Fm5AFPwVdxGmGSG+C1Tv6Wn2xCy1PTVWwPWIa5fNrbWaEp7ztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tq0IFeEB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDYX0het;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C5A606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C5A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tq0IFeEB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDYX0het
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGQbH3708044
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=; b=Tq0IFeEBwOgJVQHI
	xnJ7MQeojgfOcdZHtoXgf7IUFxQuctqrIOk6WKjgFo9uKtGlPTbySXRCcGWOzEuJ
	GBlaeoAK9wzxnURyfLxrd1BnNcjYY5p4ZZPjKIjm1NgGwqOfd6dLQZUyjqHe4ody
	r+7YPKcHsTbRRaky7y3u5bWqYpivSrXNumZtx9OVk6dAIggYG9+xfCYZRwb/cdQa
	TuSo/9zdaEVSSLqSr/Qw7bni/Jao8QfT4Blb7kJdNVCpi3ULbIaPSlMpraZUj2P8
	i6q7ylKfQef3165+HFQpeWq2ufjkQXwBeI0bDxyJiR/xnJzb1ww00mJfiQeMBeie
	AOSFdQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rs2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:17:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso132963085a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300275; x=1796905075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
        b=hDYX0hetBSPvx59wR5sMIrFGfY1221nH/xLgNWLnobaifqZwZh/KDAiTZOcoqBMe3Y
         aeaiC+3oUmgDS3SA2/O8YH1FZsfpXSYyHA7QskaG+chkU3m+fWbrAZ+SrFsQaaQHOuMA
         0QUCKHsYaT/q9jLqZ/25gCvQB0bSGI2YSyR2e0LEaTcvsHfYXKbtjwXK9oxXZg78DoM/
         NyqNZR4F3TB+qJZm6YTolS7KUQfj5AcHLw7iSYA1tXQpG46WjL3uT+ULMuQKEr4nvtMc
         qknEEKtoCSvvrhXK0nmO1grclrfBK6NuNdXMp6ehhzzyBt/0t9GkgyBOmHMiwyFQTXEI
         /x3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300275; x=1796905075;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
        b=yvKk3y4tC2ajERMY1qBYMdSRLZJMkoJfUeOpE/wmN9hR4FJllorqffwZm3TxbQmHG3
         U+NY0E1RVzdJxevujKel7s5PvULZPijAdfq/JX8lWE/Ahmh/JcuN/Q9BYaH0TCwlwTaf
         3FrcE2UsX+DnHcuE1aLwCsEfiB5/YbZZMLuN/TuX3im254aD0Mf7NR/99v7HyvcZuwuX
         1c4qEVczGo6k08NA6wg43gxAIQJBRD7MbXaMI6X07zszC6J29oJXk/04csvXWkB7fBGW
         Rn50pXtem4D/NbKAkVBSiTEykwrkyXi7ktXDLqYyI2O1Fv+Zz0NIJ7+xZVszVVmrPaYa
         lYTQ==
X-Gm-Message-State: APuU4Z+JGR+B5soqhavYSy3kgfbZalNRbVJwcd9evm8r7eThqIwtnc6N
	1QgY1tyoCBduDbLNBt1QmYOTERuuo8pw8w7u9Kuvi2QWu8Q70a+EvfPGfxT5c7VBoFR/zM/9fCw
	GNHbUFxC2q/vaHpHcMhdWEOi7RxOxeT9gyECL65JRSl02xT0YZ0fyVsTIep3HS5qMYIbW
X-Gm-Gg: AZFdTZdEV60ygay2+L6H8vHTe0WLce8WvPVgfrOKem+hM2h7zTQXVIJdSYFRW7CCn/w
	AlZ0F/C3FPjvh0xPhH/TUXRGLwTDyn10NlZbDnKiX13g0G/QxoWVS8WgKcGtUGT0VSgsNcvSwtT
	X3Clz5J6NGNcjcO4x5POOxKtdQIaSMbmzQ+hub6oFd5SbI0DMV+JtoeVX/nN5byQaCVys8YRuLW
	mdebwvMuv+fRGzZ+aSFm8c6DUGbvUmeRkmQsj2vtxXAtJNDjP3FomwqJXceozWZMdjerhF23iHy
	dySNikeMU88C4yDALBvh1Y9UpBKcFXn8vPnzC3LSeooE57+vUpSjtOl+ke/MsAo9iHXRwJJkKo8
	ap1t6Y0QvyKweNq8VMoA0ESYf6/AixpVvzBqi4eA9UE8obG3hIMMsBLTc5lHQs0TnS9PPrw==
X-Received: by 2002:a05:620a:1283:b0:94a:55f9:d164 with SMTP id af79cd13be357-94a7484b996mr204498885a.6.1796300274966;
        Thu, 03 Dec 2026 04:17:54 -0800 (PST)
X-Received: by 2002:a05:620a:1283:b0:94a:55f9:d164 with SMTP id af79cd13be357-94a7484b996mr204495985a.6.1796300274515;
        Thu, 03 Dec 2026 04:17:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1b93a8efsm10377890a12.7.2026.12.03.04.17.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:17:53 -0800 (PST)
Message-ID: <3a979cf7-d86f-4d4a-acf0-31cd25ad5dee@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:17:51 +0100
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Uo1kd64t5Rxeh_t2Qs4z72tizCZcN-Bc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXwPTPzyQs2LIV
 cLZ7xo/Zz5c1Pf27hrf+chZmptOWgDl7cL4kGumLh+ttuYh9kFgrFf9cl4egu6mqWXqqlyQEuEn
 QGk2yFAw9eK9TjUz9XHl6aTcvVVV8xUOjcRaKBR8Kp3SdpF3p0zwg9Ugmjw6mMIKKmVuQC0Z1/r
 DDGSNsgUYclfxvLSyEAu74E9rPj4BGxk5JklCgIYuDV74pGz/wgF/UxVrMBMtpE9T2tuuqOgm5E
 5/TGoabKBelpIE2WEIYxrXuALdPg6i4nGlvGg28LAU/mHPgetJYeAwWBDgyzS3oAH7lF8IOMWxt
 XAeT+jrLIlTn6BiCHd6xNatxA6CC7AlNlhWzPUQ6zo75HlGulS/pRlXNxMYTUgPBQ9e2SShw1YL
 vxuHqMfk+8AsAaishwnwSQ8HCWc4iS4TWWoWDJ3BG5SC6OPnMK7IRhHL0SERcFEKJbxMeslvctU
 GuFMurMs7WsyeJCEtgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX95uyF38q0lLg
 57R9a5VtXIM+IgHqmmNkKUkJRO4xSDwzHvWJklQv1+12JC2K2l6quCO983ezZhViV7EFA1hv+R2
 iZ/FaEO9YtGUP3KjkQJyKmL0xyjEn4k=
X-Proofpoint-ORIG-GUID: Uo1kd64t5Rxeh_t2Qs4z72tizCZcN-Bc
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b115df3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=g0wsQrKs602r-7zcE-cA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) SoC node to sc8180x.dtsi with
> its register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states, and
> IMEM sram reference so board devicetrees can enable IPA with their
> board-specific firmware and reserved memory region.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
