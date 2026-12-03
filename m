Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306526;
	b=VelIge1CSKNJno96dRzEiHOFJ4hcPz/jT0D8pzHe6qeOYnLab78M+8XztKN/xv5q41my
	 tXFZm+sJp2Zq9PzUnFGidqTmmbqhObQ3WR69UINAzhcMXyL5HQeG6j7PFq0VhjHwuY+/F
	 H4icriLdCfVsFUN5kd+8TT7+N2TI2ja2z34RJtYrSTGmODuZbLz/dFZez8GjdQO52TkqS
	 Uge/LpvCmtPnb4pi6bgzJ/c0zYYcPgzGkfgqvEqeAos1ylQ8Qz1R3FKRZITmt8nMHdYLY
	 8cVVQC8TgbM5095LoAbPTT+jYzpsn764aCfkfGXX1yasL4c61H9AXyibkKpd2MgFBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
	b=Pb00jacW9FhFd1I/s3cXHKX9uLWiFyFNZs3dXIJjTPAxxJsHwn26Dd6RSLcbysCzWqwK
	 fpB9chqr02qulwQRwW2Wpduc3agM2fzorZywFMeSifuHDnLs25FIf8H/rwr2N0ShUlAXW
	 pVQRyeoiiny7IxEz691Uq+ClLbwX0q93Wq+lpO49iWDjUbMECUm/A8rYyQ2MdhwilMimr
	 /+FARgTV3bYPk+dA9abW/XkUzzV1l9DeHmTiPhNeU8Qn9q23v6JUkh/xrPnmO1iO3xlxx
	 nUyEVgegmAVKxSVJgz/P7K8el9L6/aeidCTcaANhhi/pLAC8yGDXm2lwSMLILFdTcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKvySVMQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="emUW/N0r";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED15606A332
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED15606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKvySVMQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=emUW/N0r
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmXB92354731
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=; b=UKvySVMQLye1xK/g
	9WRsF/MSV4nqVQzQX1DxxVCGDv6UE8dWXMb73SEOaSCe1ZneDeD75qYIfpA6TDK1
	tcHvLxwQzIajnCJzwMtC55x+zpmbfxFSw6paOClA8jyPSZr8z3VFEMD6Q54b6lBS
	8fY7hjyj4HU0ap+PZpomHwVIXfQ1uxYZwRRT3qMI2BGPfR6RAoWFT7fO9sqKePu6
	nEl1CH2zyaQ2F4+mWaBIpOPFeaf/kek8pv32sQc7TK3VeHKbslVuAEDbdrOqQsL+
	oy8vwPUu6R7r19yETMzZjzlBoy/9VaNcgcK+fYCQK9txnpM9hHz/L/9o7SN4++Ej
	QGRakA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29s8w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:02:04 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-77f133855b9so564287137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306523; x=1796911323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
        b=emUW/N0rQCGs20inTjzK/v9L6jTawb05rE0czn1cZamyrAxPeBREQO+zzxzsUJkCIJ
         Ad1vZygGcbeCcDy1cXQ5hWiCOvdjLL+P5pkROkUhRbvtdFbM9mExw99iMDH5H/9JneUG
         CfKpeqCj6oLlW5JpsrsrTPvsXdr/j4orsPAU7pHQHuMnOivBgcfVCVR9oZ/QDpRwAAJ8
         jBHZx6BjmhJEgysum+BrqPiQwIQ8iW4cCj+b8JoJ10rirTN8ujgL66vRRUhfId3+uSWZ
         P4u5HklArmDLa6sePy0+H8+DrGhabIFTZwNPLtNKOsFTSnWDB/dy+oZncjooSzn2ZUsf
         cmqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306523; x=1796911323;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
        b=yqkNFls5w/aJznvL77VWOy0X0aTI9WOLy4dUXcCFrk++kFaTdsq9wnHY+6JLWzxOnK
         U4+hJR8OtepZpDvSkLES+R8i27CeOfItddIR/3wK6mK10VU8l1VdW3a4OGQ2kZab7Y0l
         Puz3yQ5vnj/WndiBKmxrJWpoUogfzo+zk7qI/UpLpQKiJXq/Zj4mFQrdU3nEmX55Mct2
         6UwXfq4l/BPeUBM0XlK1eTvFygml6UYkayeLZ1+mnV21J2d1SrfimXDCxxKBRtCakU/A
         54FnnkepZUmvP6zcd761idVnlRTjFENUuiYWp5obVLqvRH7LV6o9R5Xw0X/RDY021rO1
         7Ycg==
X-Gm-Message-State: APuU4Z+k7qoLJjROncfTG9Wg+/bQbUSRBTZzwN8b2pBCsffhMNRU2xQo
	aP5NTVj0gzWhsKlLBduZTO95ngGLh/cZdg9Nc8Yzkk3y+oH6PTymgswCAsQKoNFMfOO1YRUloVp
	kMxKcpJWdGeCjLpgxuWLkfHeT9qyDPaeeAU6hnQ1CUiDKKhIxckVlXeMC9xIk50jOyRUr
X-Gm-Gg: AZFdTZc85QYImBkRz00KiTHmXJK+5wxfdE+F/zxc/9xF8f5hHdiHWQtM6jj047Tn284
	qhL8Slz1aVvY/xFTx15Mn8ME0GxdO4sXpjSSVZLftugwW0PueHSJeKqXTH2E9fzTGiMOUy/SZu5
	YUBvpobVZ7LIetKHuTosahUJH+7B+vR/vnGf8NoQh2grD6AcVj+1rfe5IW4jNUgsjoWZZSggzcY
	yruVfgEkH9eX1e1OetUKgb/2XTXTH/JmHQueP2Kn7Mc3oGZ1pIcOJBUPKw26pytjuu94RnV11CA
	e3XjrqkWSCYFpSMOxvhQkwgMYCycFxh6M+iMYS0lVceP9YTSVArsQ8qfRcUWhovS7tzk/PBwOy3
	OjWh+86zKDxnuvJR3f/daiORgJg+YZeJcw6a3zX3FWota5Aba0l5JZDpOUag8PVLJgYZfng==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1393057e0c.4.1796306521820;
        Thu, 03 Dec 2026 06:02:01 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1392959e0c.4.1796306521219;
        Thu, 03 Dec 2026 06:02:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1484616666b.7.2026.12.03.06.01.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:02:00 -0800 (PST)
Message-ID: <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:01:57 +0100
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
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX3TMpwE9KhtcF
 hhy+ZmSnnA+m3DBECN3dSBsdGBedQD4LatH6XxITYL24QAiI4sOA1c4b2qnxVT0TivVV3wVeRHu
 9ghAS0UujsbN8h9vyRmCBlKrbOxqJy/f0wT7NJuQmXvCLo0PaR4bMoZWm8oKXBZ5ATq6lGjbxHo
 8zyH1z8G+BIlCG+TJ69lZFnjL217Sug1L/LvjYexjfLZHFzXgkYT/atBMRV81eefrXIzAsoWoKQ
 o+jcn2cV09rXzFUpc2Sa5+Ig5Ei7Xm7yro2qy0IG0QLZB8cSdACsfI3ZLSGizNuvwA+7Ez0lEFT
 BcmT1Sa9sc5wZc+0u+CJPTKGwx3HY518MeXIG6Yr7goSn7pxEd2w9QAVFjpZug3ZoB9SiVvnUem
 npSXCn32L+ouEuGH3JkkNi2+dqc0sD2Py+dgOANHV8XqoI78+B1jEiwJho1ybCUMb9Ul3XnhnCv
 BeziRJ7AfPuw9Or4z7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX4rdN0pjGPJzG
 rXcjyiP4TrdHlDLAZbukzDLlyUonraKSEyxjwE55mqzzgVDSU2yrqDjYVdWf94Q/yRGL0/Rq5ts
 BKdEUGeDlXAA2Pm7HQAFXhYOXAJv3+8=
X-Proofpoint-ORIG-GUID: vcWxQcAxvcLg962jQKH6rFYJmizPsR4m
X-Proofpoint-GUID: vcWxQcAxvcLg962jQKH6rFYJmizPsR4m
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11765c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=mjI6SPazyOQnTACZClsA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe the SDHCI ICE register region and clock, and enable CQE support
> for the IPQ5210 SDHCI controller.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
>  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
>  2 files changed, 30 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> index 43cdb981a4ba..aa8b37d837ec 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> @@ -22,3 +22,7 @@ &sdhc {
>  
>  	status = "okay";
>  };
> +
> +&sdhc_ice {
> +	status = "okay";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> index f3d688fded80..267255d2980a 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> @@ -164,6 +164,14 @@ opp-1416000000 {
>  		};
>  	};
>  
> +	sdhc_opp_table_300mhz: opp-table-300mhz {

Please put the opp table node inside the ice node, as a child, so
that it's clear where it belongs and doesn't pollute the global
namespace

Konrad
