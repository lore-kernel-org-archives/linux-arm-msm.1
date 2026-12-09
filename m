Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798763;
	b=dGxu4TJx4rRV11icd1oHU/kXY3oJ0H+cZhLtYZzRFpDPDa4No4HeNE7iVnOp/XMSAdI+
	 FxE9wgvGMfRjBg5z0X2om9lRVq4wAqBwQ3WFmnNSBNrsJFQVUk2KRvywBqNJxoaMeAFs9
	 nwC2VFUpwbwm5rArZkp/Zvkd4XtAGDvbNFjrzW8Mn+c/9/A6I3hpFP/dljx3gcC3ATDST
	 phaxwtCOfNpqYT2YzHGDfoUK9SRNyGGnVgzJxzZJ+3YsMghG5GsHA2YkQEfdEBz9qfe/h
	 JixH3p6Crnm9/QAm3OAZ47O3fUPhDHFdqdV8XDr5AZuBWfFjehFcg8sqPnD6rc4izXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+LeLOj30xt9vmpepBmoD5Sbe/gOFvjPMrExxhy3F9M=;
	b=x6hEFuK5WPBuWA5j11OYrnH2dY3coF06oaPMlZuqlh6Ej9yw+zfdtbMXD6fquJVqEoGb
	 /qaP4gLjUoY7y8PlmAeyBUbvrLwAfkPMPZzUoPGsEDyLEA3LiG2QvlH3bipShhcW+aA+7
	 LvnosQAlvIOOUIYKJHYEl5XyUte4aq9ESiFTJccVfq/THBgRsJ5lysJhPbo8ZVZ5aUj2s
	 ip0uy1YCAWRbayvi325rgyQB4hVmJyxxbs6tJnafljl9khiW009pT96QTev8rzDsdnXEh
	 caY7qqbxS5dT9nD/S0muwhP2t0+AYpjbe6NLn2L8fjudv4Bg3xy8i894LPFOdIHVTXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wc1ZJ2E4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZaix6ER;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01D2606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 06:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wc1ZJ2E4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZaix6ER
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94WbmW3868121
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 06:46:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G+LeLOj30xt9vmpepBmoD5Sbe/gOFvjPMrExxhy3F9M=; b=Wc1ZJ2E4IQsNT4yw
	bf55IBP9ugCIbeZP7UAsa2vsmdnrXZkUtu3UB6i8dCa7SbrW6IRae9K8wvOVVxlH
	iNOKSrTog3ak/z44AT42QNuw6cR+/ay6MXcR0K/YzEwXZ35BQkC7rgcdfdx6ae7g
	O5T8GCtHoMj/DKJg4GSZiqfrSVajJQykRU3tFZgnh0DLpwqb5N7VBP7CEb77Ar7/
	BXyw73lNgfkW9B1jPOdJyCF8ILoo7cxSQ+V/mumMMyzyygHYMEGCw9A8BPQ7h2iq
	aHT2NnzLYzLr4T4v0Mc3RVZax3JqkwCN/BvoY7RpcxXcJXvoh82K8wJKXGcfuVb+
	enl45w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1a8v1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:46:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1a5506329so10957735ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 22:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796798760; x=1797403560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+LeLOj30xt9vmpepBmoD5Sbe/gOFvjPMrExxhy3F9M=;
        b=GZaix6ERokI3gIP9a27/1cYmNRsls2uxFi0GxxkHeginTIJmKVdUdbZuDvPtjUwhhf
         scasJKy0Q6Ea854fdXDccLJRVpxF9SFme7oe119z+UUQJag+8DjlnKpVpzVVzhXWISND
         POZ3a0dsELCA0osQY2XiERbbQRsSC8Yju+tl7v2leZ4R6vbXWukKjF5Jr1I/pMP6ZcK9
         qQA09zZIh3IumiazC53lXb4g73P/AQIu7/w0n+Q1noPbU+YHLwVJV1vsjlCPkWQyPr1m
         ncxKX2snsRlXlHbXxKcdu85JcdaqmPqZT02lDEqYJV4cpilT5jYVIbScdghUMFA0sF3m
         aS/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798760; x=1797403560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+LeLOj30xt9vmpepBmoD5Sbe/gOFvjPMrExxhy3F9M=;
        b=2cv5MWhR4RCnZryflplXNhNcubjb9t8eVnBn2jtT9FkOQY4wBtWwrMKhgewvmqoE9v
         EwPLvm5a7mIIXz5CDUSOn8+bthyP4y9Bb0bau0WmaafOruBBe7uLtjiflHEIkibbFbWu
         wIYu+szpXptlzU/vFrKUZ1APzTWRqFEcB921w/rhBIcwsV5ARiYQPfBkXTRP2zx+HVNa
         TN3ia77nZc6sMKL/ajfIu8I9ZVHO3Ib5aTJ7WF3b2b1Fz1XzpA60CBmbX5DPuEXVZ1W4
         g65XawHybideh+SwoyzHc28Kdq+7MwausFhInu2pODcdbcxo3KIX68mHg6TGxbnLr2Xi
         5SBA==
X-Gm-Message-State: AB4q+uFaYUPJWsmL+mpuiEvo1N5/1Y/2p02zkB/+MG3b5PYqUpDRo8Q7
	BQ+q/58rNMjbfQJCEpT5aoUsvrl4JoF15z0YsOdOCf+jud3jx8BuYL5Lh4ps4lK0LOxiUGETYqO
	FGkeU8moA/WGELKUUS9c8gqNaFFvUdIJiuPx//i8ZuPg79MHsD2lkStpzlB7M2XYAHrqs
X-Gm-Gg: AZFdTZeIv2jA/L3PJ/LfR3NeFNHrCJN4qHFvoYqt364LmkYAGPY0ogZKKYEH6DObKUE
	oaVKIwu+AOi7ph/6YA1IGhBXPfMM6XIXOEUaKQoIcM4sCJGAqRyfHcVNBTzaj18Fj/CU/jYlsZM
	iA2hQbWw9vSMKyF2skrjj9lhd+Cp3FG7J6mkJUMjYuP+vuRa6CBD/d6xIrL8PpwxZovvnllpXtU
	44aICsIWRGeCn+jNnluuLGrZhHEAcPtgDWHP0bwXCUt+2nuGILGIhe0WSARWWJMz6nnUDV0S+uB
	1h6t+wSs3yMSJzUmla8e4TNxz+SDobJ+f6lY7YPhCwWRFYYtV+dGkqPXzGvR430/3EnqyAvkxsY
	TPiGS1lS88zIA1NXNTJPYaFjWbtParTXdi+jeTngVt99Ssz9Q6MG2ktOAQ+/PDUO9O28tt6d62e
	k=
X-Received: by 2002:a17:90b:58c8:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b86f39c556mr1474152a91.34.1796798760461;
        Tue, 08 Dec 2026 22:46:00 -0800 (PST)
X-Received: by 2002:a17:90b:58c8:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b86f39c556mr1474137a91.34.1796798759837;
        Tue, 08 Dec 2026 22:45:59 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b88289198fsm749164a91.2.2026.12.08.22.45.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:45:59 -0800 (PST)
Message-ID: <34c67dc0-597a-46ff-a323-f5e3c4399916@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:15:54 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4e3l7omrYRX4DboId1FT2dPw9LcKRa43
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18f929 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=yBsYeF5-h0WwiaJot6EA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfXzrXCBntJyqEu
 JGUZFWLB4E53clHNfhZSTRDXKVIY4bfxWggOTlO7X2tSIHArY064OmxQY2FApqj/6jm+LFgUnf7
 8Wb5YuECLTIbk0ZzCvC+vi5Z5iAET/u5srwwbU84S/qhCflWXasHjKbTR+f98+g7Y7o3lrvX7Ii
 Gj5OCZi+P1sR4q3L1S+0gnAi/hRuUGsX42lF9V9J20G6aXCYduC+xc+q+7BEWeThdh0+n8xxk0/
 QJMqjtfQgs0sq3zUAVexydDpO3o+JUghy7S1wUKw6sz6fs8m97w/5UtD4tUXyDkDw+u5cQnSEv9
 UY3ny6WnQKAR+rnl3IYsXeWYhSsXcVGUCuA1FXI+JRzHDMKPOc6rovTnoV9zWXdMb3qS6/edyUC
 gGYJLrVqEJF1YFUG7H+otUyWbuBP33lnlUmjCNkzo0+6LXaKRIF0XduntmY0ufhXmqWVHAVScgk
 sqbtJ5a8+MhSTxay3PQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX3b60JfrtFY4e
 cfSdHfA2jUuGHICku5X2ScohxiehDYii0SCZAOxDg+Z59ez3q6L/PfVnbXCaY9yU25mM/tICM5S
 lqaVTOfgtzrXKky0jmLSI1UD4gUf9ho=
X-Proofpoint-GUID: 4e3l7omrYRX4DboId1FT2dPw9LcKRa43
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090023



On 09-12-2026 11:22, Wenmeng Liu wrote:
> Add the S5KJN5 image sensor enablement nodes directly to
> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
> and connected to CSIPHY2 in four lane mode.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

I agree. We should have enabled default QuP I2C in the first place instead of overlay.

> The existing kaanapali-mtp-camera-s5kjn5 overlay is kept for the CCI
> configuration. It now disables i2c9, so the sensor is controlled only
> over CCI when the overlay is applied.
> ---
>  .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |  4 ++
>  arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         | 70 ++++++++++++++++++++++
>  2 files changed, 74 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> index d0e39855e0e62ac9a7863bef122d5a595504aed4..6daad8df5b5f3800eaaccc61f9e8319092a8d6a2 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
> @@ -79,3 +79,7 @@ csiphy2_out_ep: endpoint {
>  		remote-endpoint = <&camss_csiphy2_inep>;
>  	};
>  };
> +
> +&i2c9 {
> +	status = "disabled";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> index c70cd39bcb75dbb7a9aa652ee4abdebec2c1991f..b57ef0fce31d51f0a5cac8d0d2e8ac85b23545ef 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> @@ -5,9 +5,12 @@
>  
>  /dts-v1/;
>  
> +#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
> +#include <dt-bindings/clock/qcom,kaanapali-camcc.h>
>  #include <dt-bindings/gpio/gpio.h>
>  #include <dt-bindings/input/linux-event-codes.h>
>  #include <dt-bindings/leds/common.h>
> +#include <dt-bindings/media/video-interfaces.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>  #include "kaanapali.dtsi"
>  
> @@ -908,6 +911,39 @@ vreg_l7n_3p3: ldo7 {
>  	};
>  };
>  
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_inep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy2_out_ep>;
> +	};
> +};
> +
> +&csiphy2 {
> +	vdda-0p9-supply = <&vreg_l3d_0p8>;
> +	vdda-1p2-supply = <&vreg_l1d_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy2_in_port {
> +	csiphy2_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		clock-lanes = <0>;

Here 'clock-lanes' should be dropped?

> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&s5kjn5_out_ep>;
> +	};
> +};
> +
> +&csiphy2_out_port {
> +	csiphy2_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy2_inep>;
> +	};
> +};
> +
>  &gpu {
>  	status = "okay";
>  };
> @@ -916,6 +952,40 @@ &gpu_zap_shader {
>  	firmware-name = "qcom/kaanapali/gen80200_zap.mbn";
>  };
>  
> +&i2c9 {
> +	clock-frequency = <100000>;
> +	power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +	status = "okay";
> +
> +	camera@10 {
> +		compatible = "samsung,s5kjn5";
> +		reg = <0x10>;
> +
> +		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&cam_mclk2_default &cam_reset2_default>;
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates = <19200000>;
> +
> +		vddio-supply = <&vreg_l4n_1p8>;
> +		vddd-supply = <&vreg_l1m_1p0>;
> +		vdda-supply = <&vreg_l4m_2p2>;
> +		vddio1p2-supply = <&vreg_l2n_1p2>;
> +		afvdd-supply = <&vreg_l7m_2p8>;
> +
> +		port {
> +			s5kjn5_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;
> +				link-frequencies = /bits/ 64 <1248000000>;
> +				remote-endpoint = <&csiphy2_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
>  &lpass_vamacro {
>  	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
>  	pinctrl-names = "default";
> 
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-knp-camss-4d6ef8271828
> 
> Best regards,

-- 
Regards,
Nihal Kumar Gupta

