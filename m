Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045045;
	b=nEy7T8QXvPj2bmaleIMgAP2csFk/xv5sKCfGDeiyED07KOPKBWlSC6uD/HVCHRFLp9BJ
	 QHXRTLQuhXutpHqoiU1IMZLR7gm4atWsMgNNwsdsiYS/+8as39xPUiyBNH5zdGR84RpnN
	 RwrVHYGKDw8dp3+6xaicCVD6QGqXDWS88mFxN03VVjkaiiXtVmI84wKLFwiqUdSQEnRVQ
	 niThLUs4MvZkkhPFa7VS0bWYaB5rR5pYK+s62ctlKbId/YblR2mrJiPBUP9/kcd4Fqh1g
	 t5+oREs51P4x1PWFLVVcm9BrZnsjEDsEehUyL4LRZcCYBBCb6pW6tCAg86Qgrvk8/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y58sjuRt7MkAoLqVQ2tVTIYSoGDKa2V8Wax0AoAv/4I=;
	b=RXaXYa6oHyw3vOAkG0IlcOyF2zY4idPpUv7ICzVbh5KYuIP092DzK1rAPzrsdrmeDDt4
	 Q0+nzmNwhS5JrroKenxwwSxuWrfMc8bGV2/xxCjsePzEX9ZdRHTQiapv0oGr4xFnItPKW
	 lWp2CUBMRxEnDglWfxEccFCm3G7nDrvYTw5ZC+QqJx1SFuRTDd7Wup7DkVZlzN6fLJmQx
	 rqWUxoP+pVT7p41Qg7GMRy+//nLN9IYjkSMHFSwNtDCyem5pvfr8vB0YVJIqVXMdMvvFd
	 DyNInhJ06B86qMTfqI6Nuye+oNDMf9NvQ6tqxFG38bUvyM6hBUUl22GXDOUw0QkplTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SAVzPPCo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iB5J2KRG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90A4606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90A4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SAVzPPCo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iB5J2KRG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD827G3096661
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:24:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=y58sjuRt7MkAoLqVQ2tVTIYS
	oGDKa2V8Wax0AoAv/4I=; b=SAVzPPCozghjEwKnMGFr2CV1UJ8/5dImRFFvxT0u
	tJnp3G+sudZYxyGdjh2fZ6WxcQqqemzNbSW+aaKYuWB++7XF7FyPIg5EeDkoenhc
	f9Oe7eG8uikOlVLiGWAxz7OmhrMj25oa5+F0e25hh40wEhwWSlk06Kg15miye04M
	ryi5fmu1D+04dPuc5cPKsMv/aUvFRJa6Ko5iRhngp1TTVj04jwA+EeWAtuorYpmZ
	3j0VLTipuN9X0IDIsiI7NKLRKHxP8n42KBOhirrXnnFwRaos299nilJkmZuvDc/r
	sJMeQ6FtfNO/vsZ/A2HDHg3aYKLZD7DWafehD621K+Gxgw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud89b5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:24:03 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so10693803eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045043; x=1796649843; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y58sjuRt7MkAoLqVQ2tVTIYSoGDKa2V8Wax0AoAv/4I=;
        b=iB5J2KRG2G7N8ApkNdGM+TL2k4c+08ALTHQmFRdcagvBLn+O7V/1+2hvxElQ3e/9ZS
         rheytOkGHFZRhTRnoRSARY9zz2jt5r6ND2Hxy9eWWi2Q8qDTQcEclmVvuaJnuWQkev+Z
         tA0eXsLQYGGrtOOTkBuYx58mFYpIYndQeLm/t7jJUjp4OZ98DBaSIJnji28n0bgXSW7o
         7jn4dag5GETsjeIKCCaeE5rZ7NUh1QK+a07/xE0bs5dQijGstkY6IlEViv6NU7b2WeG2
         M1paala7vRViIc4GZcVtD0GiZWs9IiOTzatvlf4UaKG0trff+ghdJ7zMz5ZmWWOvvBEN
         AhZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045043; x=1796649843;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y58sjuRt7MkAoLqVQ2tVTIYSoGDKa2V8Wax0AoAv/4I=;
        b=TDF/mtGgw7IcVcsPO6F76ZM9bLUez62yepvGQT1Labx0AXWAZHveM0cBehOI0rekEe
         UKjkK9EFGhLXiadlA64AWFuPy0AAoUujtFRp+mSOY4NHOriAhwrR4lXzljG7jUN0092W
         KtWELCOacO0x98QM9xY6Mgl7+g+mSKMUm8CzZyH/w2GI/cIXZUi3H12ZEjSctfPIrrwh
         Pc+IQ2sFFTSu9J5RZ4BKsuuPfOtK9+fI8gpU5sdwXz0npB535Hk0P5IVdL90UcSCzso2
         wAD9oMQAV/RncpuNjTFOObsMxpVPcAfw3SjSXw+XLpfehQlbSsJ7Gcp6Pl78aPmmEPdX
         uN3A==
X-Forwarded-Encrypted: i=1; AL+hErGL5SSibWEqyk3GkHE9xVBmfGWAVLpT4BB7dcuJeyZtSEUy6KKmabFv17EQP7NOsTG3IBipCTeN/2w9ieQO@vger.kernel.org
X-Gm-Message-State: APuU4Z/sINflMYnN/x5Es9oyZfbUhvVQEHCz23Vf4uuPJUi+U+HsDwSW
	/ERGOGb84F3AF4U7AGRI7SIVHCrppJpJVnApLzeEzRdofeAtB6Jtpe7Y/BGsZQVRtsxxZJ6by6L
	JqTLV7Ums5ngQzs78eFDAhW0AqzGaCU/ls8Kgas0ZjxZ351mqgF63RA4X/UYZ4SVOMET5
X-Gm-Gg: AZFdTZeO/k1bJpO+KNR5XXcB+StNtKhXcpCstnIRdGz1KNsqjHAGEjpLgApeKwACeOV
	Ka1en7VO5fu0d3b8CGs01qkpR38dTDy0EeJCcCLYveaFd8v8XSD6WnwtzJHpx2dUmDAOwVnonW1
	mx/tIrYRFUg6DZBtAg48jqL0GOy532bSA7kK5hcABtKINujJNKbqfnC1cJ+gEc/gUMbkUXNhxMk
	v+uR4vNtAp2ptqxnEh4e2FzHWnlmTYmUdYOholqx54FzpUkoDCkRXCoEZzCCdKDGvO2ibPkLxNU
	SXs347AD4j76rY5DVi48ee9UBO924eQtCo9iDXgFvLE+AjtCznB61A0VhBGmSRW4J7X9u2VihLS
	c8ZGDXDpS3w4WB5c2pV5m2hlrsB/jzkFEQBgXdpLhQBEA+T6Fa1poBZsqbyTXgvoo3hRqiGtd1o
	zE6fFK3XeXdkjMLSmM
X-Received: by 2002:a05:7301:416:b0:356:7ddb:2e54 with SMTP id 5a478bee46e88-38570f27b33mr33265166eec.29.1796045042996;
        Mon, 30 Nov 2026 05:24:02 -0800 (PST)
X-Received: by 2002:a05:7301:416:b0:356:7ddb:2e54 with SMTP id 5a478bee46e88-38570f27b33mr33265149eec.29.1796045042443;
        Mon, 30 Nov 2026 05:24:02 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm94861967eec.16.2026.11.30.05.23.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:24:02 -0800 (PST)
Date: Mon, 30 Nov 2026 21:23:56 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/3] arm64: dts: qcom: nord: Add iris video node
Message-ID: <aw147PHG--pB6dLh@QCOM-aGQu4IUr3Y>
References: <20261126-nord-iris-dts-v2-0-bb88dc5832ea@oss.qualcomm.com>
 <20261126-nord-iris-dts-v2-1-bb88dc5832ea@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-nord-iris-dts-v2-1-bb88dc5832ea@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX9pAfbsyg9lkD
 Y3nj+hzkeBpXZvvBjJiD1Kkt0K76fWwJGWzgZJG0ovFAA++nZ5uJmK4Bj8CVjJfTQGWY0m2Gf7E
 DNEBHCM2FyN43LyiWrL7paV0pYOrxSQ=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d78f3 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=xAdsvOHdV6rlvjKUGIIA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX2cosID5wRWQI
 yFzIKWmKmfvBB4Ypj+pHCAhcwFQcAISf2dZa5rMzRlfKinHAkZSGLA7x/FpRwFs8507kw4ZiCB1
 SWxppG8LPqWuEkqoNfkhHWIxYfCdbFy9INM4J9tJPoOSwP/HhiciMIUvLafN5W1v93Ra+vRc8T4
 rvq3VlFMSDgMgMdul5c1S2zsrVVMqs+/OTDtAcDd1WHS08YEMe7yzpH2PutYq8BsuJeKbyIfe1n
 56r6jh+OTGuDiUjhAYwvOnDRMvV7IP5BYzcTaqlhfF7usPOg5L31wmBTTXCQlkceJoAJfYhM6N5
 iYQWKYbcexnsQAhwZzIQWcWUOC99UN3/FSlik+cwMdJd2sEj5emqh+oEWpGLTIU47LTIyNmcE+L
 VyMAGOPmdMVMwuI1/7c7bd+aAn19Dz7D5pm+6TQ2pqiGQNQzKMDZ4TEhREv0Lrv3KSB/ia7Xvt9
 bdgWnrL63WLOLC3JDwA==
X-Proofpoint-GUID: eJgXdhLrBp_7BEBZNt0-C4OqFkbt_rMX
X-Proofpoint-ORIG-GUID: eJgXdhLrBp_7BEBZNt0-C4OqFkbt_rMX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Thu, Nov 26, 2026 at 06:54:18PM +0530, Gourav Kumar wrote:
> From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> 
> Add iris video codec to nord SoC, which comes with significantly different
> powering up sequence than previous platforms, thus different clocks and
> resets.

This reads as if it was copied from the Glymur patch. Nord falls back to
qcom,glymur-iris and uses exactly the Glymur clocks, resets and power
sequence, so "significantly different from previous platforms" is
misleading here. Please say that Nord integrates the Glymur iris IP and
reuses its resources, and explain the parts that do differ from Glymur:

 - The OPP table: the rates follow the Nord video_cc PLL0 plan
   (720/1305/1440/1600/1680 MHz)
 - The interconnect: only MASTER_VIDEO_MVP0 gets a vote, although Nord
   also has MASTER_VIDEO_MVP1 (Explain why)
 - The stream IDs (see below)

> 
> Describe the resources common to all nord variants (register space,
> interrupt, IOMMU streams and DMA setup) in nord.dtsi, and the Nord Embedded
> specific ones (clocks, resets, interconnects, power domains and the OPP
> table) in nord-embedded.dtsi.
> 
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 88 +++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/nord.dtsi          | 28 +++++++++
>  2 files changed, 116 insertions(+)

[...]

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index 56778dd444e4e..c73db8cdeafb7 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -2371,6 +2371,34 @@ pcie_smmu: iommu@9980000 {
>  			#iommu-cells = <1>;
>  		};
>  
> +		iris: video-codec@aa00000 {
> +			compatible = "qcom,nord-iris", "qcom,glymur-iris";
> +			reg = <0x0 0x0aa00000 0x0 0xf0000>;
> +
> +			dma-coherent;
> +
> +			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
> +
> +			memory-region = <&video_mem>;
> +
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +			dma-ranges = <0x0 0x0 0x0 0xffe00000>;
> +
> +			status = "disabled";
> +
> +			non-pixel {
> +				iommus = <&apps_smmu_1 0x0940 0x20>,
> +					 <&apps_smmu_1 0x0944 0x0>,
> +					 <&apps_smmu_1 0x0960 0x20>;

With mask 0x20, the first entry already matches both 0x940 and 0x960, and
the third entry matches the same pair again. The two describe the same
SMR. Glymur uses mask 0x0 for all three non-pixel SIDs, and its third one
is 0x19e0 (base | 0xa0) rather than base | 0x20.

So either the third SID is not 0x960, or the 0x20 mask is intended and the
third entry is redundant. Could you double check the Nord SID assignment
and fix whichever one is wrong? If a non-zero mask is really needed on
Nord, please explain why in the commit message.

Shawn

> +				iommu-ranges = <0x25800000 0xda600000>;
> +			};
> +
> +			pixel {
> +				iommus = <&apps_smmu_1 0x0943 0x0>;
> +			};
> +		};
> +
>  		pdc: interrupt-controller@b220000 {
>  			compatible = "qcom,nord-pdc",
>  				     "qcom,pdc";
> 
> -- 
> 2.34.1
> 
