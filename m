Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900718;
	b=3V+oRSyig2fPifORRUcmNf4ahI6+7bFfXWb6atcSLJTLtcBUecq5ZbywUeBX0dHhcpko
	 DeS1cgBAm80gvRgrHghMXzlicJKjnglWohCPH9IIk4u/QFEvBJnZbS1CO9AaF4iOihll8
	 3eFBb1Gj2vmtEOvDKO4jGGXs12BZ6uAd3SEegHmaJaCTvaK5/BYrzG2kjZ4ihTO7mjohT
	 cMIsjgkPf3nELNqw3wkNBCugseksENRfaZaz6T5xKJsUC2108simveO1Hdk5rzQ0slror
	 WN5IPzWIYYNod1NS7mpMkTJluAP9V0T8ia8uI/Dd2yjQFu06d2F0nLXuMkNOen2tO/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
	b=phIZkzrCrgDLw3X8ri3gioF8kLKQdwZmu/UsmyQ5a+8kDEyNrTjmQVR9ufUFutmey4n7
	 gHbWh2mrxtfmoz4nFBk0AGuRa2EG50NDqP2MugCo8BYhSenX6BSh9czsyEKEEhKMzaUkE
	 0mUOhfaxnpOvCsexJ82SNLb0MJdVLKgY4AVCk1BTmKuE/KZuwnLyb9TGEUks7PFf57So4
	 uTJDhS9zYzRFxZxqBCLOdc8tRbxdPGIKP1kRpy87n07y1BoB2F3MUHfDtM3/OTRiQvulS
	 gwHUK1LTL2Fuuod8x2Q7c6j3KIttNoj4wE0W7gAtkVjnP2ZvItK1iEAPsSnjS/rRL+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9DOFs97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoCOhyzQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AA6606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80AA6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9DOFs97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoCOhyzQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NmJI097734
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=; b=C9DOFs97ggHHkfzo
	mOwZjfbKb5ZmUHDR7p1ngy2nqhKhgsBo3L2etIRBuMID+IEWi5btU12NqXC4Kaik
	8xnHyrYDiNG0f5HovEIBWdo2J1cj7GY/EMXDhL48kPkNXroDuVQPG9fOfnGwumBl
	rKVOdZSWQFtLl7ESY/D8NR0t0mmV1kPaNdnkB0t19Gqnxw5KVq8mG1E0ug8Vg4iV
	3W4gHM0cdTrLwGTtORyK/jY5H4VjSv6CssHXC7qWtLj+nhi5+wqzEcaBjT7bMsKa
	28/1AiieMxdjS5g7NWwJhfG2tyIvEcjNiaKnzS4lb7VW5avcL2Eth5aW9tsjGJAg
	DUF3aQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggv2p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:05:16 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d3747ef323so62914137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900716; x=1797505516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
        b=AoCOhyzQAfKDzGkOGUJ1s1Ze3m+moBKCG1Qq/HLhyGHR9dEWlgh8N/iivWvjenbrd2
         rmTlJvVHQbjNGoWoZOWsRSVpzqUYssHub5dWyA6FNH3Vwc/66kMPced640ENfy7CB5VC
         g3AC8FnrvhS32MPOmmeZ5i9SDlswDGWkcAobTibhNd5bN7z+JalzlROOUAjzbr+ofG70
         cpRQDJ766g2JuT1uL17e68tOwqIzR3K+qUAaOg5lhQmOk9Bat9jkZFlmhgZzqrxvIsdQ
         q60yK+nD2D3AW7Np/Nn0odgdKo6JJNKvmGJTviqyNfomYwiWwacHK817f7uzOgFWZ001
         e76A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900716; x=1797505516;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
        b=X8oFC8v1h53GtmzfiAcwMjPr+cl5/PuLSu8sv+xmBA/cwttNMdPZn2tvG8gSGhkcK9
         pK9fmSIEu+260J1rLakql4Uqx9DAGuy/JwBIpmfw5s3CB6/fEGDUrYMOCK35YAelbij3
         um+G8dQk0IO1S00HF0KwcvFnqvTuCpHJfaD1GI09j+DWdDyaCG6xMwAiFhrVBtFZ73GO
         D6S5C6yaKn3D2OSmFDBxSR7nF4BWz3cFdr42v34JIAAGVygGJ6OyTPSAVJEUxqCw+022
         gxQkYCnRdy+WKv455G6BU8fXj63IKDJ1iaskp6KhhuZ8YVHyhkWzhgzLHjQGXdWHgVPv
         Kk4w==
X-Forwarded-Encrypted: i=1; AL+hErEleIAf09NY1lBwIA4OEMuP1gOG4ejuhQw6ZlvxFICqLHrcA2SQV94RhVV8n5scTpW8YgqcGMZ3PxcFVzEd@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Hhd3aQCTS+6Ct33xLvmmA72OoTexKI/LOQPzhdDVc0xipZNA
	QVdQtfFwigRw3a5ArXQdGFh0mbj6yD1Di4qPFF0Q8dxvSFIh5VUr2dwsZcTce6l2+XXrfTlVAWO
	FT0sbsK8KiNOXo+7CnKR8igzmJ3Rad2acQAxXwOKVll/Dp2c5uhqBhKncP/d7MpvHWJKJ
X-Gm-Gg: AZFdTZeUeKqet5dkqnrLCmmy2WcaHfzKyfqnl8lTr0QgbNfXt2ZZTfpsPtldHw7nmE0
	ec4kDxN4HMOO2jRXx0kLuo2WCL8E2RHHQn7ejMeJwRgbobyXjM6HDuJ7kFl+8ofBYPRefg07Fdf
	Be3JsTAfRonv3nRUbSezdqKj1oI+FPdOzglB9wU9oEQbO3MVV7SeCPtQ5AJS6OHN45sxt5GosxL
	AxopcpJdwMuON0yinc0Z6fsG85xuRcEpPDSOoNee3y54wdznLgeVV8UJFvzfGIH/busORpMKF8e
	eQaBM1H3NTE4wzMsCzbldsF1OEU7M9/lqBL4UQbyBJC7GSG/M/KXumANxckV6fMEgPVRlxEhjZU
	KHvzN4v5hwdGnfd07c+7ufgvsyid+1mRvACifL2wsHwMU/qcOXFalv/a9DU3nD+znHbbazWs=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr2778109137.0.1796900715863;
        Thu, 10 Dec 2026 03:05:15 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr2778073137.0.1796900715371;
        Thu, 10 Dec 2026 03:05:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643be1sm1652292a12.18.2026.12.10.03.05.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:05:14 -0800 (PST)
Message-ID: <9815cf23-313c-439f-b43d-f437d1e843d9@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:05:11 +0100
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
Subject: Re: [PATCH 16/16] arm64: dts: qcom: sdm630: add IPA node
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: yvnh0tn9Oy8gJ3t0RVyBHpke5ZdP8Rna
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX70mhwLnvirap
 NAEtonk8/hMEMlcZEmhlihwP+7KYmDDudV3TAmIKTNgb1AZ3TXV4l1EQmxjlKo0mce1+iRstaGF
 EUhKGRpgQvg0/KXYAvfzcivblTsh0rVG6hYi/VZJOgngiEAR9b0srHVhh7hMpeUFQy0oMFIJZ7U
 OUBMsUzuXVAz9OAUviv66N8eLUai1n9+MTSebqUNGH6H3mPAxI+mNvQgSSNUtbroEIVE6F6rFB/
 k5tN+PF8rHhF+mDqZpVFoh0nywTcOk8Gx68tTiLnQ551tb+ssrq1r2o15iPFnv4Xo469xeG1Vfn
 wA1aBYmjrXvSxHNwXRLUDqhy7H3U4UPVyXBvLiUMn7HBtXlNdFQffi1aXexn2BQLjLmSsMjP82Y
 +JjxDZEc9QrWxgY4sE8iQYDgMmgKvHfvUbtSyOLQjbYn2LbdixmGoPSMLbdb1rvNzP8pM9PtcDk
 /b0F6EtgyAHlIz8WS6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX8YdHxoiA0ZQb
 bGIU1Qy1+/Wtqw9++4JfqBiq0Pwijfw2KSQfdLKOo5HStW9yUhNcrc3ifAu8ZipjHqnUf+dbzM/
 CjOUevZiHD6cZmnfMJS/Z9g0aElgkJw=
X-Proofpoint-GUID: yvnh0tn9Oy8gJ3t0RVyBHpke5ZdP8Rna
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a876c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=OuZLqq7tAAAA:8 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA and BAM interrupts, clocks, interconnects,
> and the four AP BAM pipes.
> 
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  arch/arm64/boot/dts/qcom/sdm630.dtsi | 67 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 67 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> index 327a8049f707..62444d06acba 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> @@ -2324,6 +2324,73 @@ mmss_smmu: iommu@cd00000 {
>  			status = "disabled";
>  		};
>  
> +		ipa: ipa@147c0000 {
> +			compatible = "qcom,msm8953-ipa";	/* v2.6L (SDM630/636/660/632) */
> +								/* or "qcom,msm8996-ipa" for v2.5 */
> +
> +			/*
> +			 * v2.x has no GSI, so only the IPA register and shared-memory
> +			 * regions are needed.  Split of the 0x47000-byte IPA block at
> +			 * 0x14780000 is illustrative -- verify against the SoC memory map.
> +			 */

Please tame your LLM's appetite for comments.

Highlighting such arch differences would be useful in the
individual commit messages, and perhaps in the dt-bindings
patch

Konrad
