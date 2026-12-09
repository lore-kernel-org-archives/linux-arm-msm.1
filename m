Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779092;
	b=ZiT4QsW9Xw5g6hKkMGFWFRLFGrtmd5eV20GJkSzLmeg3oahWZ+fNWXzVO63tHd2zo2fK
	 enIQ/YdVSQEJrHyyTk7D2YQTy/VeEWGP6rTunNQvipg2Uy0hSiCVB3Ank2/OWAR55PBRN
	 upYI7cln/b2grts81FagprRKDxGuFAXyc+0HrpzEJrBgqKx++abGU4xqzWNQwoknsOJ0Y
	 p6d6fRFSdWyIy1Ch1TZdT0PjjqNTF4M79IDR0m+wuRLBcTdx75VNSeQ/ZfwWdwHmnKbh7
	 ePdKDR+j9h+zbEmNq625h96Q0THdhIZaRMkplDJWpubda/atnl4RrTi5SwbdN12FwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=;
	b=uovQznnAmP1h/ES9EpP5BDjBeL02U3rvEf35QQ26ay/KRHtcjc2aa/0jmc0DKWLUD93I
	 jagcl9wpGv/wz2MZWZflBrM+VIv587YO9ILr3fv5+6+hig3N7dLyU/hoyMI/0ttoWlDeN
	 Qp609f4KCDMarA9quy32hUoiDo8iYrwnaPKe0MSdnjfZUuOFvWUAhN8L+cUS/dUiLYa+g
	 H6ipM9fCXx87LLDjMN3tq8W+oqH0LhvIZL2qB/CTan3F4wBry1iK42v80eW/thvdB+/dw
	 w+LpfNFsOS4/FkQnFxxEhc842VOvDcz5O5I/onC+BwHZJ578L9HknVku2vtHmlRZTew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPqbLK4f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWtR9B4U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E130606A320
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 01:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E130606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPqbLK4f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWtR9B4U
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kjvk13466467
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 01:18:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=; b=RPqbLK4f+kvj35RG
	1cn+dcO368oD2Szl0bEp36c/vR9R+IPOU5mIncQcmJJYXMpWoPXBtpSa5djPOT80
	ho+X/Qlc2xkTy/zHa0ZoCpyv9nTBeX2MP1mHy6j8sY9Kij+eCOU6w22JGrWTw2Q8
	Hjjp+rEVIsI97pMGKM/9KyyIfSkmwkn09n3bx6Q3ApFpSZoUi0zlekdMWLMIR7yw
	Qje7vDrAcYRRjcvjDz/B00mEzcxGnedn6xLyQbg8DgXizpEpKca8m5gR3A0cf6oN
	zeqXORfX5OVKOmsb//RbZfGBpVS44ehd0wkOPWX2b7a8KI40wH3NbgNsUGAjmCGR
	H/YQtQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh9105g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:18:10 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso154877a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 17:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796779089; x=1797383889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=;
        b=WWtR9B4U6e3hblwiwm8aYPGc1S05V3TkVo9QXIN3qdjgERLN5H+8/wtOSuW48/TpRs
         Y/dhgVEVyKn1ZYx7NS4l4yjtQk9H0MqaGY8jXgEeTfrML30p3UnPJk7W8/DoXoKaBeCN
         d5N1VomxRhh5RELC4js4ZPk8ZdbVwxyNCvuQq1vEOaQUbZCk9fuPiwlOx6mqK6fYK6Y7
         WOPrNQngC+7WRm1RsMxt/1acFfgWp+4mSyRXALTw8GK2h/R3t1I0ryaGO62H+YZUsmpN
         icExearU27jTg9g5BrGT1NGMgdZi7dfcFhlqb+BVODcaGZwAa7pOxHlar+d0pSw+D/jX
         yJ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796779089; x=1797383889;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=;
        b=J7DkMAM6Pd9eOOlzzzDQNfpcXZ0ItMCKtr8eZe1Qr7qsOJGatKv27QJCntBAgWaZMS
         tFZWW4YgCZS1uoryhk0QabRE46/nJqFVOjt5FH7ImiQugQiLGhIV77nwX7TKASN8Crzc
         vxIHM9EC+n3HGzSJ+k6eHW2YL3DKxe7A8DSb31tR1bd7t5fvpF8jFpNBn7mZyLm207Dq
         sQqjuGUIalOdp2d7klv+p8dsMZRO7UxGhVnefk61/I1e5I5AxRAM/8hLqEC1LAMkQli1
         /+DtqvtZh9fnP6mL5jXyMJVkISmy/wSEtHtUgKLQrlEOdgpdCN0N8vs5eUeHWP5y9KJn
         B9WA==
X-Forwarded-Encrypted: i=1; AL+hErF0QETo/y3d4MuW3TNOW0GILrmZlHIzAhbfepApfEcWhaTUzTToFEsyMu0RikLzZ8LoFUNtvCxsj1gsrNTZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/5FYJyJf/XT3kYIjX4ICfZtWvhzcpaTkfKOHjtaRv9BqAUcVCE
	N0bmnlWW5KHh9tMvfk3yRmILtL5XtraWl7fIV5S2jjfiU06aScIJScXRAoysocUyZv/fMbdBIXl
	JIOJO44B7VGR0GXSybxy39KSMXhz9oTYAY4v4t3EdOwBfvhoPSRb04lXkdQwa1aOb19jk
X-Gm-Gg: AZFdTZe3URqqO59OEnebXnJzyzz0s2uHfTqbQOR7cIp9rixwWxtnHBGIh8uC39SW0lq
	fi3TZn7xARSm4ldbh0NoS2nfq0ZgFQVRo5aoP6+Pow/qguFRN4Fej1BFiotDCot39Lc4o5sdFyG
	580n1IiB5cPuS8cwom6WTx6FQJ+kYPUiOXeFYkS6bo15cINFMPncCNgjHYzFfS1+6fDFvDktCGL
	GTu65RsHGHY2RQ8zUcitf4hirdpZJ7kAg325CgYoqqDboAfTKSHcd/+flmjtrSVn0OZeIcJZpX7
	+WTeA3JOc1YoxitvDiteDJt3fbGOnpPT7SHkXWAFllPB8vtxtxm6YUg07PpIzssGLcQQrI4gf5/
	Fe/ZKr9gLEFYjNOXHO5Qkd1jkXtATMe01FB1Hyjpj7jPcYdgNU3QRkICNhyLVgfGmci8f
X-Received: by 2002:a05:6a20:e20f:b0:3eb:aa33:e586 with SMTP id adf61e73a8af0-41c5aff6640mr1199301637.32.1796779089376;
        Tue, 08 Dec 2026 17:18:09 -0800 (PST)
X-Received: by 2002:a05:6a20:e20f:b0:3eb:aa33:e586 with SMTP id adf61e73a8af0-41c5aff6640mr1199257637.32.1796779088914;
        Tue, 08 Dec 2026 17:18:08 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747456c8sm408696a12.23.2026.12.08.17.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:18:08 -0800 (PST)
Message-ID: <c3c364a3-f527-4862-8e45-7b4cb8876f30@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:18:02 +0800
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, coresight@lists.linaro.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com>
 <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
 <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18ac52 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=WNnuawYe37m7yjWuY84A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX0uZ2+VH2dR+c
 U503fn0MKkEn5cTSlqoI4ExcHN12L6LjA1RmkJMqL6Z3Ypv7NNyln4gdAmP7Kvo/+VUS8af9V7u
 Ap8ngw3i75bz+RlNpZM1grzlOBPgQh0Qq1gbp1QctrECsbQnyMbKQ7vQJpNmE60EvvGLHlF1+74
 x8j+zFRL0LRKNqD4OZMJBGemsomo1CdkJdOr2oAkb1GoLPrIn5dPQR6OcqEkk8G8KINwU+WnhXf
 qYEQS6f2KKe6aANLjD3sCz67uAXMhPLm1jIOpF3C4hNb89QR4L0PcEdJFw9dkWgqFzG52KnjjJy
 d/rUku86zaxoCVlUVaIVwCu6r17Q9FePfnZkc+xX3DlYtl/GCwQZOaG433T2odFUjWHXHq4I1B+
 iSJ0S1XyhdDY3ViI1+Trl9FlKzy1vVo11CvX7t9kLLNKh29bRn4oAH/qyd9iz789y/L50hPdJsX
 jrRiA18O+w0zlw69Nlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX01lOJH3Gv7rI
 6qXt4L5s5ZaU0JOQqxdTmt3A/rlQiKhSlDYcQcnNQJL3nytznjUOqxEdl3X2mJbnN0UKdxye3tl
 lzU54VQ7Tp3r4C4mx5Tu0JDWocZ1B9s=
X-Proofpoint-ORIG-GUID: Es-qMMN9jlA4i3C3Ak_34ON6KUvP0L9X
X-Proofpoint-GUID: Es-qMMN9jlA4i3C3Ak_34ON6KUvP0L9X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090004



On 12/8/2026 6:23 PM, Abel Vesa wrote:
> On 26-11-24 18:35:32, Jie Gan wrote:
>> Add DT nodes for the CoreSight debug and trace subsystem on the
>> Qualcomm Eliza SoC.
>>
>> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/eliza.dtsi | 2137 +++++++++++++++++++++++++++++++++++
>>   1 file changed, 2137 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> index 4a125ef386c0..f8774d1e615d 100644
>> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> @@ -33,6 +33,36 @@ / {
>>   	#address-cells = <2>;
>>   	#size-cells = <2>;
>>   
> 
> [...]
> 
>> +
>> +		cti@1098b000 {
>> +			compatible = "arm,coresight-cti", "arm,primecell";
>> +			reg = <0x0 0x1098b000 0x0 0x1000>;
>> +
>> +			clocks = <&aoss_qmp>;
>> +			clock-names = "apb_pclk";
>> +			label = "cti_cdsp_qdsp";
>> +		};
>> +
>> +		tn@109a0000 {
>> +			compatible = "qcom,coresight-tnoc", "arm,primecell";
>> +			reg = <0x0 0x109a0000 0x0 0x3080>;
> 
> I think sm8750 and kaanapali have 0x4200 size here. Is this correct here?

Confirmed with ipcat. 0x3080 is correct.

> 
>> +
>> +			clocks = <&aoss_qmp>;
>> +			clock-names = "apb_pclk";
>> +
>> +			arm,primecell-periphid = <0x000f0c00>;
>> +
> 
> [...]
> 
>> +
>> +	tpdm-modem-rscc {
>> +		compatible = "qcom,coresight-static-tpdm";
>> +		label = "tpdm_modem_rscc";
>> +
>> +		qcom,cmb-element-bits = <32>;
>> +
>> +		out-ports {
>> +			port {
>> +				tpdm_modem_rscc_out: endpoint {
>> +					remote-endpoint = <&tpda_modem_crm_in0>;
>> +				};
>> +			};
>> +		};
>> +	};
>> +
>> +	tpdm-modem-1 {
>> +		compatible = "qcom,coresight-static-tpdm";
>> +		label = "tpdm_modem_1";
>> +
>> +		qcom,cmb-element-bits = <32>;
>> +
>> +		out-ports {
>> +			port {
>> +				tpdm_modem_1_out: endpoint {
>> +					remote-endpoint = <&tpda_modem_in1>;
>> +				};
>> +			};
>> +		};
>> +	};
> 
> Nit: this one goes above tpdm-modem-rscc.

Will send a new version to fix it.

Thanks,
Jie

> 
> The rest looks good, so:
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

