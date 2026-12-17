Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504432;
	b=2Cp3fOiTvKwCogkL0ayIYbw/QNq2SuLVFifg8Xb6PcXTb+dn/Iu905LiUhtCnggwIcAa
	 pD8V7QHx/460BWHqtpJCq1q8en3db2NDCts5pkhKqxZWOY/V4C+Mg5kYmBXKSWwn8M8RD
	 MIaYUmFMyJ7kAINkCByTz7KECW2hgoFHWnTJEpQErQZzV2uxN8REbDko0nMMkWD4P/jSW
	 Tb+X3wTmDt0t7BCluRVFnoG/KXph3L0csYnPy3d2ftmNs9jtWy6i/WqbpYHfmgCVO/ET1
	 Q8a7hWhxSFPThA5RV5n1f8FGff0XTG1XmIO7OFpHbSSpsh2TayuXrlEeWhNlo7SvvRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
	b=GWf+ZhFYiJwiYUTznjuGHsXjmYZZw8cPHo6USoJepq1GBIlxBHp1ZzGaLM74rE0L3zjM
	 4XLaKagOPp8RKXNPzNWDc7pfYl0I8ssJ11uEGg8lQ2BrfSpmfas1sQ6XBGkU/0ZYppu4s
	 vJbQs6EBGwTEi0JkvmF2fa8PDQDvfkqPySVnaG1Ofo7ztwej3ZzJEtHlp36qTpjfkTOyS
	 /5cqx6rmPRExtnW8wndad+AAbhsvLgmukf3qHP4UmNNZWQnWRetg2B1o9M7vzhPDYnP4o
	 TaUSVGbUZ7lvCmENJt33ljHGXPOFfGQRFtOnWRKtwzwDV8qEua4aUaHBtoxrwoU/o8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IxMGPkrk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M766VXK6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0127606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0127606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IxMGPkrk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M766VXK6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AL6v1013169
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=; b=IxMGPkrke9xWA1MB
	b89MZeMzugDuyj0QK4ApQdF7TsoBeswRor1hy3aPsyB5xW2KsyKStXVeAjDLppC9
	nAu0aP5N1EqXqCBGwjEeXRYiTsRfnPGoWF27wssfjerDtIlM5ONeY5cIRwSJEbFk
	+oOHV35MZNoxKdCrHBXoeXqaievD+B39rZrAWXfAKZBFuaiRWhdeF/e3zxT1l1h+
	mFcuv1BwJMNS3eapACv5VHp9xGxNP5kcvwSasGLs7DHpzRjYrVgJN22RyPMdtSx5
	EEu4NcwZ7n/6kfWh3y/pZ/yToNfGdJmY17UBr5RYbaGbznsrZBy/oE8iQeWYNMWZ
	KwGIqg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegbp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:47:11 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1755671cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504430; x=1798109230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
        b=M766VXK6bvYVvjCuNs7k6FOXAAG34+p73lmHoZp9BiFfF5n0SuDJcaJ++pAQWEkJml
         1xfTWyVDjOFmKgC+pLLKUCX1YxVMEiF2qgDNrRIAB3vM/JB3PS7M3UvE4BkTIdigoLQs
         mkPHkoDkDTfWxW/y32BwxSpBzDUelRMjwxRYDGNs6VlkZFv+J9wWH/vhZdru43XgCblC
         JyR8wdKqOc/cEMArDVJo7D8cYcN7sMWobe9TeGUw04/Flh4plDFfQEJwnwB0U/+Qm+FE
         5K6S4RflpzAgp8WfCxDw9CnyNzTDPKorA9hdoVtoF4I4V5cXsDZcgt+wl9t7mALK/kYS
         +hfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504430; x=1798109230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
        b=xOPIm8ZWMmrfrK9qD0OI2mhfvU6EzHDezJzGI6UL+eA+Xr3rDCGGR4KOTPs3V9jHot
         LsWTxhVEI1CvTXAa2r0z5OLvvnz0IA/MeAH70da0uVgBMQvDlB+r2TUoLeveFV1Gwpfx
         AFTaUF8hBJa7HqFYwFQMTkC+d9MoWw1zLAuENN9NKuRSzS80uaN4zGsya5/Xlr2TzRl8
         feaVGLMntyGHfpDs+9SGClaL4iH+RrmpCZSNTMuetKeZ4RuDlnw4qlQw713aHjHezyWN
         St7/ppkywRaWuQF9y9uCwJs8FaJ8wMwqQtWtg9Bo+cORFYJgIS+N0fmldhPAIXmXZSbc
         8hug==
X-Gm-Message-State: AB4q+uF3SwdIq0w1laEEGnzPq5FgbXFimPSc630p8oI5TThcn7WnRtpq
	Bpm1F3u1+U28VlCibyHhnDeX3TYUa9lLhSkaQB6y1CuzA6yRqHaDgnc0Ne/Ki35AAj1W9gsqHsX
	D2rqanb54tX020NgE1OJtMLOiJw2TOKu1j14QRHiwDHzgyUelk1WAqG16R5fClfAOhtfV
X-Gm-Gg: AZFdTZf6oZJHMRWMsxUL1MRGTmIlcurg0H/nSTzXUzpJdvZkoGLUxvMXicIAdgUBqP9
	PEpY7GgnQ57RBaxpjI1f3BsNNEPpUOStrHKkiaVHSQ0HVAqcp7vfQCT9CnpsZvzSlRNjuSsb4VR
	NeFvppRzC5WiErrHQ9dI4H95v2yHN/6Tt+S0wSJ8wcxBkG7ADvTSOrnV9a2Rro8oiZr4DBSBj34
	aNMxdDOPhsTXdhw68INmWKwV/AlcP7I+nA0/isvZ9EyqcKCw8eNTVhAT833Nq9PLjD4BYK3rpXz
	whMfJWB2wPs3SXIy7uml4VQ4GNFD5D7ym3g9Nb3dVm3WPtETc+mO4vZ0AP8ZDbgVMPq4Zvc+UYs
	g1jeOk1EMfYxVsw7vwO+lIq17UEM178uVgwVFF6snBTu9KtsYMqwfXwfTq0anr7ECs+EkbjXS7X
	c2VXaHHA==
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr5224751cf.4.1797504430025;
        Thu, 17 Dec 2026 02:47:10 -0800 (PST)
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr5224411cf.4.1797504429512;
        Thu, 17 Dec 2026 02:47:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dc9sm159885166b.74.2026.12.17.02.47.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:47:08 -0800 (PST)
Message-ID: <e8ea0995-cb77-4094-ae2d-56771e779cdb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:47:06 +0100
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX97taFhsrSI23
 bgMS8m/YXUjZH6NTapSUCImhQ5U1CPTfKPEbVms6TTZFZpZw6PITQTTcubOkxdEMR27Ty2p0bwI
 p/iHq2pW+Hc7xgkePb/qv3wFQKM94nw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXyxNA7xLIrZ9Q
 PMbfE1NKuXPVDGkCfKg5mlBdd/5nmVkEBqeEv9mPVBBXk20CJYudHFeaVKcnsnVfpyR7Fc6tJa9
 PkzmJP3wQTJa7IFpd7M+Eqqa18G56h5vMdyuJtFLyjeGgk1DCsEylhsDTFYbjME2Y3RTGUrBDlV
 CgKs9ktLvZo4eoYcvEH9UrUB3yetn/NMCpiDbk5N5tBhiWzJ9EJYNNBXczfhBFQz9AruPrKvKkr
 Uv7UJ00+J9cZ8Xd7khfECBOH9mphUeO/nHZsD3fN4N8NkVFPO0A7spCYN0ATnAd90pIcB/UzKSc
 l0FQHBgQmsEwMtfzxRRXRqNJDVgOh0kH9Nn32riPDNtvrd8gohlN7cRUd9WjrBL3FqxzXUMjo+f
 0JCxmxB8660TP14rcA5Ex6PSn4aAxM2kks0bB+bZxKpetGvPOGZbVrlndmlHjA6MIHIlUi843fP
 9JqtVGvN3xWV6tsgm/Q==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23bdaf cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-GUID: m9V0surp9EM1cc4CwQw8zqL7QLpu3srQ
X-Proofpoint-ORIG-GUID: m9V0surp9EM1cc4CwQw8zqL7QLpu3srQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]


> +		camss: isp@acb7000 {
> +			compatible = "qcom,x1e80100-camss";
> +
> +			reg = <0 0x0acb7000 0 0x2000>,

All other nodes use '0x0' for the zeroes, please follow that

Konrad
