Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130195;
	b=hvtaw19W8Z6TMp/SfkeBm1LHDrDgXtt1lDp2CKEy6EkfHs+91v9RAkwaUcptijZyjxCs
	 aRtUMXzBHswJ5nB42CTGEbMAsj1GTVorrm37e+CKh9PUrfAtZTzpARcFGjV2edOBAqiAW
	 GgGGDVX3NQLY9/FoAsVAN8Y7NaHIAn2S111uVosxS8UhJL4ygRVN1QkP9wmgLRcIG5IJn
	 04qlBDk5BsPKKhKFepjVRZr7k2lQAWOwZ+vLosn94l4COVflD90pQgM4BkARDvje0RgNt
	 P9Pyyjm9i0dA1ZzKIqdV3p1wikQRyPQH8cS1oI7lF7OP7gzCqAWwHBimx1wZh3m4G0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
	b=SZGwnO/mo+CP6ArKEtM+TLDU8dm5t+XI108n20HEacKNy9bcrmv/JKuMii8RMFeVvzCI
	 4KTtLNIdjd1C4J957ujfkipiMyBkstDIfT9069qPMgcBBogSAhlPDhbm44iTstIYH9tjc
	 xndz8VolcvSCZydVRIe60ipXemBVT1K6B3pVUdtly/nG+dus3I6x1Q6OCa/DaRTgg/gcw
	 ZUGzYKoly1B0u/qbLuWmoPUCEYDfkI12MbFgVwxswXgI71fygxxAxBPrhZ03J+FDtbBJA
	 V8uwp1Aiit7kp+zlDrFWE76v5LzktuWo0FSfnYOfapknKX3/fsRX8XLZL3nQw54s10A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y11nGEXS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC4F606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC4F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y11nGEXS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1bOH1172519
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:03:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=; b=eOcBs8jAGw4M2pzb
	TOm9LxjUqzlHfohDztxvPnYYTRrEIVgjeTA1xFdLrF+P/CiQXIig89+UqCysS+Yb
	ZUWJ05iS8g5CQGldj9Q87o+2I3JEUDKOsc7LaMBVB55B5Xe7ml9d8+ILxgf9Wfc9
	E0pbMwoyQerHHhNgLkAkjnkYM++P7B++LNgobJhNrgG3p1+WBNv9M13zAb78MZvx
	23fjSjmQSOwjhBFx1aMDX+z0hPLwNJJE3SugTcD37qgtPeS7MOB02Tcu1VethZsq
	D/ghTUIc23oZcFwiOq6n4GKIxY3pVBevXmRwi8i8uPdmEmpmWxDiU+YTdrXWNvLz
	drbVbA==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts24dc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:03:14 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad802f058so322649eaf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796130193; x=1796734993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=Y11nGEXS3i5WbhjwAKgkIDGuKClgS4EA6mQFruQsf1IGHqvBY729pWDoicthcvfUtW
         hThV0Z3Psdg5i9AYbuf9XW0DJTcrHpAtyHpP9MDsO97qsPKOdlp7MOv0mZj9vAerw50p
         dux9X+QzD1nRdT5U3gHL6bcjmANtOH9aJcmYd75KwT+QSZd1FSOEXja4tmYQO7Q/aoTE
         YNcvOIYlHu6ZRGPPMWYe/edkza8RXiDUh6jEbbKIyVgZDFo/sfdwr5eg6Bxu8NFyqHA8
         jjziOWcLjP+ti/qh1+/VEBPA9vSaVaRR/M8GHFF0jcrpdYKfAFx/9CPbtJew8TPu5xbs
         dIXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130193; x=1796734993;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=RZ+/wHhPRHCeb2Py9uZ7MjXXgqPrVHuEds44qsyQujrHY+TWfQbuOPaiSYIv0kTldM
         K+Lud52id9yygX3iZsLihXd1+/yO1SH0SYY2EkPSr/23z3n9xTb4qfDZeJo7s1/IM6na
         TbleoYfI7UMQFTRILrRNpGttuQ5nT5B5AJEIiW8aVvcDVk3HD5XzxM3ZxYKKV9vGGWjM
         6VtO+//MSHI0FVAeZlok+/5mg2jK9P0++WzQ/d/kijU3hVkcPnwwmh8dfrMTM7wPZ7jb
         Qe8/1nwQ3dNUvu9YoKwrEG7/pu/Pel4JIkRll7hjjtbSIksJFa2Ar7BOSlLftuylIWyC
         /kQQ==
X-Gm-Message-State: APuU4Z9RZYohBQ6xF5CMi76By6kmgQBSyzRB6C/9j/qPbYdErE8fqFkN
	7cPV9mWVDgPxqXsSzRePX1X/R52CNiATCfCZdzuJr2Yk1xE1SG9ePpQ4ONZMEgWwa0NrZ3xA1VZ
	MYfQfNCJVUzjg6lsMu0NCBsCFlxSeTIjpm1LKSK+cjcE2yhSywTpq+jYQ4CzkHqG/RYZy
X-Gm-Gg: AZFdTZcNSivdx4iCnmnKxcNkuKXJi/W3oGFgss49w/U/jn/5dclFaMKmk3vs/iwnK9K
	YD0fkrHKgD9WQl6CaHzYH4wshuqGbactUYoUJkK73srutqbU83JiC0XXxkbXffgI13IBuyARNhT
	f8ex8OXJQ2aumrTacx/9Miklm1B4TdezkdecShuq+yLGvoLrQyxA33J6wGi1lJhqT68ExG4EPSS
	QXifrP8lQkuyjJxBnKdM5Lh1U1AigfW+//0JaUaJaum+2HSGvq9B9l5PEZh2pxVcX6gzdZxXjo3
	jUTp+o1I6Rhb26/m39DWW4RusBE6p4KfMYFsnsfmVhqrAuRMGz5LnGyBVU0j9YlsRdPiJJRut7+
	ZgxsV/jCaR4F0rB1jQKLcgamvN14wwEiIoilfR2nbr2sz9jQObqcN0SaUgQV7yACf6/WSeg==
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71b39379408mr36809221eaf.2.1796130193407;
        Tue, 01 Dec 2026 05:03:13 -0800 (PST)
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71b39379408mr36809151eaf.2.1796130192761;
        Tue, 01 Dec 2026 05:03:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm14780595a12.3.2026.12.01.05.03.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:03:11 -0800 (PST)
Message-ID: <6e93821d-b095-4f1c-ab0e-b9d1f66c64e6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:03:09 +0100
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
Subject: Re: [PATCH 1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX
 SoundWire
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX8j1UUWJEXNVQ
 kS3gJF0ILyvn0UdB3H3/jXBsTIO/xxAGh6eGL8kx+vls133sUn6vUA4LzKjOl4zPNdsDEgzNJmc
 ivsoCv/f6t95bdDIQC10+LF9ZcdcAespC4i18b+MRqNGlX3aHdk3zzaDrAaoFeUJkuXqsvJn6Ve
 vW2/HI90NXL2VUl3gA4q7LgeYdgqcWxVm96ZTCq4l6NEgaOczHYFo7ZU5TwjUuJDv/Xhqid8eD1
 T1pv0HlmF2qupK2IJ0K80mQRrTMkQ2q17nVivPXPdRt34iiAnwEm2heJ1NCEZwG8zkYuqmJmg/7
 9FGL+j7Q/xKXPhFtWlfa5Jt04VpTErxVoMfPo0YC3+5d4Dm7VHaZgSv6CoRm9OPbuYCP3nkEv/i
 ZbxK5roNDEXo4/VmjrOybdxcaccbbg+nO2kZDVFYMaJxaGLUSet/h/qghglvqJ6g6TLZKzDghhV
 msb43UcJyo4f5ox+JoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXx5a0jtOgRNsu
 nH4Pz3QrP888y2QEoyBgYwlVM9XzFRIegd1HJVI1pKNxBdLQS01Z7eVNQBrRUDNL0c/alMEVUmo
 fTxBX92VhcNHooei19sv2d7ZchsE3as=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec592 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=yTDt9wlbDo4IZDgJe-EA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-ORIG-GUID: Qgykrj8Ld7YpgM_NgLKFYulN0bNPL3wf
X-Proofpoint-GUID: Qgykrj8Ld7YpgM_NgLKFYulN0bNPL3wf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Add the LPASS pieces needed to bring up analog audio on Glymur:
> lpass_rxmacro and lpass_txmacro codec nodes, lpass_audiocc and
> lpasscc clock controllers for the SoundWire RX/TX CGCR resets, and
> the swr1 (RX) and swr2 (TX) SoundWire controllers (disabled by
> default).  The swr2 port-shaping arrays describe the WCD9378 slave
> topology shared by all Glymur-based laptops.  Boards enable swr1/swr2
> and wire the WCD9378 codec on top.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 100 +++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 165dfa11f17f..e3bba14bf36c 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -9,6 +9,7 @@
>  #include <dt-bindings/clock/qcom,glymur-gcc.h>
>  #include <dt-bindings/clock/qcom,glymur-gpucc.h>
>  #include <dt-bindings/clock/qcom,glymur-tcsr.h>
> +#include <dt-bindings/clock/qcom,glymur-lpasscc.h>
>  #include <dt-bindings/clock/qcom,glymur-videocc.h>
>  #include <dt-bindings/clock/qcom,kaanapali-gxclkctl.h>
>  #include <dt-bindings/clock/qcom,rpmh.h>
> @@ -4669,6 +4670,73 @@ q6prmcc: clock-controller {
>  			};
>  		};
>  
> +		lpass_rxmacro: codec@6a70000 {
> +			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
> +			reg = <0 0x06a70000 0 0x1000>;

Please match the style of other nodes - 0x0 for zeroes in reg,
one compatible a line

[...]

> +		swr2: soundwire@7630000 {
> +			compatible = "qcom,soundwire-v3.1.0";
> +			reg = <0 0x07630000 0 0x10000>;
> +			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;

My robot claims this should be <&pdc 16 IRQ_TYPE_LEVEL_HIGH> in case
we need to wake up the system

Konrad
