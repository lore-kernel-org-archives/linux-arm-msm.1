Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903276;
	b=njpuhpLhUAq7FGDMiVdBEdnXhNycfQL1AldFwQhMk23WLPqYYF23elIuR3+tJ7gy2nId
	 BgmD5pyI4wGYCc+WaxSMPyVlNe2eawF3l8dPWwtp6d/ae/YIArc9Aj9ns1uFZIAIRYt3d
	 I8/2YB9zyQajWj6363Ghg8am9mjkw9zbmSCqdNlegJfAC6F+aOQpM6BARquGVQX3Tn6dm
	 8PRAc3OKizX97uCEWo+CLZQKlDypByG1KMp1c8ZIzmsmYtlHiTO9KPcIOXJmm1kscapuM
	 NslMp1AwL7A4M9GY62e481EBUQaQLC7nLUBLjbVtqoKWxwTdV95qKUsstogOcULfOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
	b=Os/LP7BJKjb5QNc9EW17Wix+5XhLIplOOoEYhrfnkHzmcJ+SF43yvRP47TutuQJuECPf
	 Fe8WxRkecnNg0/uLaHZCfkbqDWVLUutcfmlKuL0lXtlJ4QbnWn3j6Alq4jLrD/mi87vww
	 UvxOVDZXtmLqZRqxBgxWWXhJ/wyZnfpUqRRBYQxzGMtl5Ic5mAvaY0aZgGAGnT9hS4hWG
	 pXCERrsX+OHKSV331OaS9VcE9U3iJkp9plV4S7dx98O9mOZ7Kjm5GSzip49tyVP3ZGaJq
	 svAQFDELHeXFt3CbdWRN/kamVSkNMXtVovNw+PaCZUsa1kRrR3xpqeZJGUzU0XtW68g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IHcNU1hn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQK97xJa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D549606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D549606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IHcNU1hn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQK97xJa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6sWH03135487
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=; b=IHcNU1hnFcjWatGD
	ckFyFTIXizoUrKwnd/zk/09IeQNZY1yjb5vqrhi88zQl/k50QkWsHQJhAVh+JVEl
	ldWhTmyNVB3XKtip+VUSvH9lj4f1PX9lccGScfDBZSlNjnxXNo97Lw1ahjGa/s04
	A5N1iGBZ9iuHIVX7X0y/OAjcMeSAe6HR3nS1jBpX3J1WY1RqYNaJ/AAWiPcMoQqt
	K2/chi4Kk4Cp8ZmYMOLqB+iO3s4uupDQNN0fTi3Q3ne3wYlxLG1tecNX/Avby3/a
	ULuZM6eQNGfcQ/qMzIWs88IxqZ5pJ+J2PNn9JDFMPcsfyalHAKfHUoRdeEnLqqGH
	NGRmyw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523ydk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:47:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso4622771cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796903274; x=1797508074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
        b=ZQK97xJazsNvJB3OtsY3Kc1+KCQeVKCIZgW+4p2gvurOH2UveZGxfz4vEAB4Futvde
         3ZoSLGCtXhSMbny2mUtjqyrTp71jxpx/CV1ePT6SK5eZTp9UYNs2cGPQucnKqgqZGuM3
         hh5fKdMxGfTP1cuSoyrkA6DgMRIX6c3AORAoVThN8vQJ/ZiH1itNKyh1rPEj5EPvWvAH
         k/Wc6rCmvUFtdTxnT3ACRkijfjFWNFah9MzIhyBagslrziHT3gGpY6Qg65MOJ/RYjhI5
         r6uS+8Qwrm+xVlp7hbNtU4DsYKn68KE3SphE2xQ1gtcH1bHyCVC/p8maXZz3OmJ+Kyeq
         NClQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903274; x=1797508074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
        b=BqQllaxL4csVxkktlKJZ+legj3anjyUKdSdoV6sL8ALZQCAV3aDD0ZecbQ7ewHHC+G
         tRJ0dN9NqdNLy5cdUbWHXPk0Nt4/E2FWsXX4wM9h0AIxAs8ig8tx8+iRAV7NZaq8yKln
         Pr4fNaF+GO5eMJ3UClBeUe+nTm3qldzmr3aGXyz+wvTupaXGt57qV9BYSbEH9kKbZ5hn
         1yH5ZmPAaohD7myL0zgTQ81XYJE9NyXJbQjIoHcxV7m76M0/V8VYWVx3Av3xqaGlF73y
         c0Xoe5mqqPSmUORss8T/nb/lZaV350Z57IscDWt3nwyo5ol+ryRbqdfQzyixm7THMhkR
         nyyA==
X-Forwarded-Encrypted: i=1; AL+hErH2xAmWTp12ilsuedDkhEBex1FcoAdz+7mqhmkuhoXmZhfz0Ov7dCs9YU9r7u55CmAq2/a4lSqwkFze9K9S@vger.kernel.org
X-Gm-Message-State: AB4q+uH0ioYwEoZzDqd3ElU5u+Je0kPWxG1R30etdwPm09/GjT8yXp6B
	2EOgdsVW+Hm+uZAcuVsaS7JRO+DfRt1pP+Q2dOEPs3AwXHhlnjpovFHdC/NR2H2Aq6CcLB8DwZQ
	VSK5XYjRj+NqTVgIgZt8HTe6qKc1/OlhhwBNlfF339xiWaZpfGoxmAPjSlM2b8fgoGU1A
X-Gm-Gg: AZFdTZeF5vdzCtHns1DiqGbVa0ayzqMfgW2WKSHckuVMpxugbHOzXcl6C0Y4Fo+ISIY
	R5oegoL+lHVau5vtZGpC49v2UgArMd3EwodlBvl0Z4yH8sz72fYjUhvbhEOWhYcPeMe7BXirIct
	YjyQdkEaEMzTq5WKDvKsaStu5ugBMqJp+jDIBLnMbSGfA8Ef/HQgcCIf950DvKvIYeXQJnPj3uF
	2qP+0LTAfXmGruqO9aIes7CnySAXdKE2WauP/FQqMiXWWLjPAfoQMndvaA33OaLuywy0A5mSgCf
	vay2gUP1nem6HzwsRCQCwjZebElTll/6ECPW1fASVin0npVFFzTwfxiGKGGqhbHt43wcZw7/h6e
	SdDCTvuE+TtQkSgqabTED4SBdAVgAeDCGCOIbsZJuv0yLMIF/fOC82RIV8MCVBKThNGyeAsg=
X-Received: by 2002:a05:6214:48d:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923ca4c993emr89047436d6.5.1796903273835;
        Thu, 10 Dec 2026 03:47:53 -0800 (PST)
X-Received: by 2002:a05:6214:48d:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923ca4c993emr89047146d6.5.1796903273395;
        Thu, 10 Dec 2026 03:47:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm184243766b.34.2026.12.10.03.47.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:47:52 -0800 (PST)
Message-ID: <edc4cb63-976d-4f2e-9473-26ad4d71e892@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:47:50 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2E9frrQUEWTKG_byCz7WAHeDdCh29lUa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfX60cdM2ICZX+f
 7nAqVEnnKUf/2oXqjvdB7vbvzazceneQ5Ujo8IOUBibeSurcWJ6R8IV7I9LeETCEemPFA69zljB
 rUVgvE3mN/89NuiDEIBfxPSTFzQmc+ShKil9DI2LsT9vpMcZZ6y9Y32HC0+2hyMZzFDTQphY3gx
 nsCv5J8d07I9wU+70dlcH7a6aiVvqlijbDQElMJ0AsApQ5nTbX8QtJ9p4nTgG41/RcBrdsKXMWo
 gEtrHqntrONx8OJBdMwtEN9tnMS83mBO3epc6Utb/I5L8uETgaA5dPpJwfhfAb07gcIeenl84kv
 l37zJcJ608zMKgKWvUD9q0GH7LCUFGnRjkwOJt+6ekeQq+sKCJEf2s26+s8xe+/mb8imyWgPomE
 S9BfoOk7AGf0qC0sd7EsEiyamxYxdCz3PvyFyabR5YMtPFLEbUriBTLRe3yBGpcgri0Uylv/o3b
 F4m9tVHr6NBfeyPIFhA==
X-Proofpoint-ORIG-GUID: 2E9frrQUEWTKG_byCz7WAHeDdCh29lUa
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a916a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=OGPjrO4cEc9nJecxL8YA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfX/mOs2hoOd6WJ
 jl+Wum4lLK4bMdg5BALL4dDDixuZsYL+kPVuUoKZb3o3U2zRm2d41Xxp2vWBcGWjCRwwbVZkIB9
 l09WcD3A6Y+1HnayN2tw2w9jSoVfIlc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100046

On 12/10/26 6:14 AM, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
