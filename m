Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643956;
	b=3SuR8NFuxywLDgDGd7MKHmXRs2KsBrcMkIW09Q6ck9u2Ifq/b4tQnyK0O+qsBeGdEecN
	 dkFTKdts9Jc+PTl9J/yWoeSZrDES5/Uwmduzw1EpaA827EPqzDRWgUPo6lQ2tCGjtls2f
	 QZ5HxWGemd/ho6v52CvCAe3LojMj0rjgTvh+V3xvcwW3qmRpRDkjZil9pd17WBlmDIbeE
	 zeSc8IEYVaHsJSmwOfmrdK/ZCcebffsZ292CRl+9yixrE9F5t/vJ3sIa0Y03qSuj9GIAN
	 iiLrh7GgI2i+RmDEoq2rn/OiVK/KHwt5c3coWLrDE0HSkb9Z0hrohTF2C2oDMNjTUOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
	b=NVIHxRevpXbodmFjub67xWp/0FmYQETuMQ8CK4+pIrzNaqA+QXQdDitmb5woiJvkMjpr
	 YJ578Y0Q6GVx/zIJ9eKVhjyEujnALRf824MphlnvF4/9wxDA4K3dsfeDP3AGbAc9un0f2
	 ZrQQndE99KNkJIgZ2Sg8i5xTVHw73+xX9UPVhL3j5ukFml272biMYEq3fVK/w1OGGbJz+
	 mokDF/UpCxNl1LVpjmLL7ZCKo1cbuDgVmb4KQk8d9Ahgtrp4sPWeyu3DvD8RrMDqmMvya
	 dCQUwflweNa5UY3fAp6z6W5fGx72LbG9YCMhFCHiA0Wn7tj/TgWWzBk9V3VrrkcarTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agunZ8AP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZ5uXIfQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE30606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 11:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agunZ8AP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZ5uXIfQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQB2k4162340
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 11:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=; b=agunZ8APlWQEEKAE
	CXxO6ub/tzNlfHbih8+QnUlKxNgOMZFWPq185VuA69vW4EDMr2IWiQ2Spx2Tl3f/
	20NLQfe3DzUk+ywR26ab/MWaNTZtnJdI7XQcnPUKqiJs/9i/Rvc8U3rRbAE8ZzAq
	N2ID/0RxsoD+c1CADfvDaBDv7QobIgeAgXXwPltG27g/cKbMPqJ4K/Gt+9ZlPiZ3
	DagBKBdGkw3O+xYp1syDj+yfpxdCFZ6aQ07SwFu2meLwmccdiqyBDpiIqbPyRMJ4
	7as2yJQuBlxj7mJTMZiGYl9Z0COuRCtfJdFjEQLPiBbExcpix0Rb4hwpgv98UImK
	TUCGzA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0ce8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:45:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so5266351cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643954; x=1797248754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
        b=PZ5uXIfQRVZpFT6vew+9tQe7k6xkY8TFttA8Bx6tjzDwg3/rVt57EPioPzmTidEbb0
         INmnW3pk5U1gkFHD9EN+0ZLz94vGm54Chymxc/uDrXuRNSpDvuRykcg+wKyxMxcS59rk
         RVln8AYftHMThl4mPyVwn3q9izM7ceGpCQJKhlmN8wbz6wq5lLOhbZ50M+Elaj7G1Pqq
         vfVvoWkzxDMx/ZyECd6TNELdbjsANUZrPDivocFPYf/k0WznBNz96HkubFacELpuTwKy
         Dvy5Eq8u8vwL+mkkFOhrgMD569IZ3olxSWBo8Wmb189JhHCbZPj2E5RbKLVTzCQwIRrS
         gKsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643954; x=1797248754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ma/Lu/oSAlHHEi1IDG61bflZP8Gyatf9b1HwLdWKi1c=;
        b=fQMYQbHMml1Ww4vuJ+aNLIrtqx33SH2ZHBdrFLUKdFGE5UiGXhXpYll+DV37rKoyOX
         PirXc8+fUny6HccjIu35nBHCFgyjrKe9RAihIT31lKqxxIxy/Wjx69EHgtbdUYzSGmPO
         uAxsioRgtaK1lNO0sSn3WLMF3nVxQST3w7qthXHp9ZuASjG9OwYhsthtI3H2pdKSaDGB
         5ZKIZMPt1kCLMUm71wJzYtXC4PVgnRqXgRAFJjqEE22o7m22z0ZTuR25zLX1Au2Mfljt
         MehvEE034fupHaIBEAfqq4S4QcuMimzYJHpkxfriM5ke7JEPM7T9mO93UTAyqWsY5mIq
         jZqg==
X-Gm-Message-State: APuU4Z9eM+jpQkWFSc0ibT4j37aS/aHoNDnrI5gmibaBUa2EolsSsp3F
	2xTBvJwK/DwnkssQiVVtPRcHwdnFh7x8NGmZcegaV56hj1ml+YkWJHGnTHxVq7KWNsIfXsiNK/T
	4oRepjF5ldXomtdZPax+hHXqxUtQhY5WqZ1xUwr6yh+P3CiQErIZKClbLy/G6r9QX+xq/
X-Gm-Gg: AZFdTZeNMoLPldhaS/IMaJwdrmglBxwN/2niPLLHAvoBfIxTnX+wX9EbE40lDf+0Yr0
	t98prZUzFclNmQU7hxhyNZdzJeDakP7hL2NeJWdYVILC5BbqHd+mXptBbXfxOX66H7TOSz2jI3H
	2pUg/50OpPR/7bH08p4F/RFbg8u5WSx5Fde/wbd4FXBnThqnclYWUN5EGFdBojrbT1mesUw4j7c
	aI6TNfDxQGJDLm8wkjENLn3DN6aJDtSny4nlmAkCYWnKfrjiXdtneH5Y+7zFd0YTVRtCuvigW1M
	WK9RMdK+SEkVAl0/d62/jQgb2+KbPIJlqY5+DTqDqJLrHe80edyNWQlToSrXa8V0+TAkZDvw5lE
	kRwXXRvmrJGIIXgzpeouAimtxUEbN7o1yQ4/CDgN1dcByUrAgM0RgWYQkZv7f6DygY7ESFQ==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115266371cf.3.1796643953840;
        Mon, 07 Dec 2026 03:45:53 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115266091cf.3.1796643953372;
        Mon, 07 Dec 2026 03:45:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe0dsm415297366b.51.2026.12.07.03.45.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:45:52 -0800 (PST)
Message-ID: <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:45:50 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXwiRjzfspG/VK
 qLTpvmU6qugInf+7xjkDPB2nIRl4qELgoLTkNGBJd2MDGShaUeCytJiHlTKhnBBo7vjn8s2dilL
 03w9twuodtnjoCArlJzhYzvUaaKnuX4=
X-Proofpoint-GUID: ilz9-FF-C-3fmVxbGqG-yYf1puEnGC4M
X-Proofpoint-ORIG-GUID: ilz9-FF-C-3fmVxbGqG-yYf1puEnGC4M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXxlnJgp9wmQJY
 EdcdHu2/8HC/pY8oCoP3FcAfDSrVMiSXuXTeFbHPxaMR4eokbO9IvGKTXmbSAiMbykpW2HZkRsB
 96Mm467FkwDKq8KV7Vm26pKPXaVrhQ185g+u7CzJlAs0ztME5k1EkYA4mdzIzirxcKucRV8zkrK
 kFVKPoi3Psp1ECJOdYnej30empgKh+iifbGbdEq8YKjoMmd06Ciu05Ir0ahjXuTR8/N8+W1Cvuo
 cZHv/Y14vNpcS9arBioxLI68+JPlp3JWG2slCDF6PZFC9nYnDhhgZFfBSjN/6AxbRQaJqbhijhW
 WpYLRNz58U1+IBN1NovIUozI3N3rU80tAryy9mGYKeE1VmjstcuK3ZY6h61FsChKyEdu3Dnq6Eb
 UWWzrHiTXwRPxf9cN2cRDH9C1A7XazkzErvQE+N1S6vizvP/tRG0f2c5/3AkeI8PMF7EFoLzjwv
 IwTXFiTlgjoP8TnOrig==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b169c72 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=MCS1H97H-hn3gISNR_sA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036

On 12/7/26 9:27 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
> companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
> to sc8180x.dtsi, disabled by default for board-level opt-in.
> 
> On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
> the WCD934x audio codec (and downstream SoundWire WSA881x speaker
> amplifiers) to the ADSP.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..aa991b026f08 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -3730,6 +3730,31 @@ apps_smmu: iommu@15000000 {
>  			dma-coherent;
>  		};
>  
> +		slimbam: dma-controller@17184000 {
> +			compatible = "qcom,bam-v1.7.4", "qcom,bam-v1.7.0";
> +			reg = <0x0 0x17184000 0x0 0x2c000>;
> +			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
> +			#dma-cells = <1>;
> +			qcom,controlled-remotely;
> +			num-channels = <31>;

Please read back base+0x1008 at runtime (BAM_NUM_PIPES)

If it reads back as nonzero, we can drop this property I think

Konrad
