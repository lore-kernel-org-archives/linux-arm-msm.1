Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725391;
	b=MeSXfi/mbUG81XbTW7Jgk8xDE+XooCUWZLz1ll9Z2tfq+pYNc8W8vMmJDZ/dmyMZqux+
	 4lJWxfeLwgz5tsXZz0RMo0hvw+n4v4WnOpTUmw3QdrhUDbO6AUOLlqMpBXaZhyXOQo24z
	 W8Q4r0zv9gzvNgjycPaoJCxS4xZqXBtrpbTyRrnsqXSgiFTTJzgGSTYv4JEB1ELeze4g4
	 3YfXjyA7fMwxC6Wsb76vzCbrZxvgtwsFVQp0NOp5F621fHRl5mDg6vcDkec8nip80Kc+v
	 +HO7uWNTiYsgm+WifHeN4VyPBHI6vcDXeA/Ywzr9pW689i6zaku9hTigoO79EkBVcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=;
	b=mFSgJlGfFkx8K6LuUzo9WyKq33AkISYouIEvuDXIuwwRf+RBVkEwX1OHMvVvf1+y6/rR
	 k9F/+xDjkO3wA6Vnt6KjChhErd1WJFgnGjf5mLr5E04fJP+Pwv27FqOGNwWpzoAsQ1gmE
	 dppGn5puw3r2x11XVUU+r9Q6OSF6LrOl0JtFZp4tsC95Dk35kGk6ZasfABZmfdjcDfNsy
	 h0YjziXf6VoUMgXiwGhkHJgzeQc8Jk6cGWbOOqkwemG3qgOsvbAhcfIEvSf3cUNNqSGAE
	 B+EE4FyGg/RMow1aam8voo8ajsPNnnM0NhkgEiJ3buKeCtFaJGTxl4RF7rd3isMrG4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inHQiUuA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cOkDLHtX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F52606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inHQiUuA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cOkDLHtX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886tFA1745633
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:23:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cAsKw/EuUH6XP5H37aMlhEq0
	CAcyS4+vL8G4rJyPymU=; b=inHQiUuANYyL+kYM3xMVGQ6EVyGKNjwRaRmx6MJH
	joqFKhgFOQyYGB7yrSHTHO7AsnLQhnATLygqit27A+MDcZNGyCLXud4GMgbiOs9B
	RDq+TLoixyUBViXwFOm/snze6DC7BySfTcX0U4lDHE39OGQz2z/bUEDoh6D29sVN
	WHiK7qvULV02a/ZNp7G6PnlEy0HMRTtyR7qgKSFOpjdlZ5wHisvXHVCQqAr+ngKb
	6AKSeYFUIF7P4K+1E6IfGfXTQC5sR1Mwk4+NDb+zPsj+OHcRB0BV6csZtOkoM4TZ
	cuHGaybZ9g+5aauRRxZPFJrIDjhmEuiHTWRDg3PoqSyHrw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erg1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:23:09 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db1419baffso1793708137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725389; x=1797330189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=;
        b=cOkDLHtXxil6ETDGyBBUYXHXB0Ca303xHztJMWtE5cclKSbzzHYT+y+/pvE8RhFL3u
         9IdxRihj9hzVYB6nR0aWntnMZRPKbl0sgo69ioExPjjbmjqv7TJN6WMRi6LuD6adrkNl
         NPlJmlDcSVf2EAf2O+QW38wIipf8Uu6cjmEWoIjQ/7PgggDjtfLc+Fov4QX5mBUIw4N1
         RA9mhHN/F0z10dNUxjOPY/Hn/L1rP21NPc1/cHS39EnVZVrvdJbCoAuVG8AnYDqolA8V
         sNmJFuJUp6j1j5ePyV7ouTzMkxfD8nahgFZTDz6wKcIXzxCkAvGbRf8MWtENTfXEOqeN
         FyCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725389; x=1797330189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAsKw/EuUH6XP5H37aMlhEq0CAcyS4+vL8G4rJyPymU=;
        b=D9hW3DTgpdpWwXWAEXpMKAw2sm9joCycQbB9+s9t0uXdZxXh7fo6e0yGSQBp4LzzE5
         cZZNyK3FdTWHQMcDpuG0otoOVHsHDWXndg7Hh4VBPM6QD0d76fcg4mmnmhhLv077mXTo
         Wb3MwDjEOGH9npC3D7BIIrGH+28SyuyADX1V+LplomyJyDbtMsYXdrwK1+0qeB4By8R/
         7i2kPgeyzoxwzvbfj2S0xjgu2oMyZ8gZ2MQkzFct0X1pWPdVfRN0YPL3mSDABgLq6QZY
         6cALnxryPUKsrmadJLzm9oYS5rFd2h8H1hpxbaHjJs6xNEBhPm21E37Kw2LsVG98TitA
         JC1A==
X-Forwarded-Encrypted: i=1; AL+hErFs3Q7jSygJBP0r1Oj1TroG/HCpPp+jqPIXfTOVQF2tttqC8rxSjXsFIVC7Gg3JXc+yBrMVoK8BfpEfFKel@vger.kernel.org
X-Gm-Message-State: AB4q+uEPLzhHGUquxwN7GMoY/mM99Q5msJhVuL+RVczd8QWDAXm1rckF
	bDRppmET6bmFGMWqeK0wwwrTr6uOGEhQKoeQpNWveF+PJXOAtIGTwftO3/JRj1hM+RJNyzyqfXr
	GzJEduMgQuDL3lXS7A4wgbl4QBDv8d+C00/EhfH5moIrR43ii+zCA3qyC1IYtrlrv1dL6
X-Gm-Gg: AZFdTZfKh7uYz0DXf/hMpE3lP/lQe+WUfylY9fD3R/k+5Snz2XKHBgo2Q3oMJ9SE6ER
	zwSan2U7VQ642Ap6Fd4Jyu9fZPxRcvQ+2Fe+++e71DlTwDmUI7ZBcwunRJ2KKPNWH/1s3sOhygT
	AfvWJCZv6U6Gh9MG5Y2gB2MR2W2cEJLYZUIN0CF1sF4AYKkYlwNMsXBs22VPuPWKNdMg05Zyk+F
	OKxF9j8r5NnEBkrrKpxAIf1/NT9JoOk7fjuEBN4D9zDsbdXq5PDbLoON6ZEOFrDI/v50NpcCRz9
	C0IYT8b2XDQrt27gBpWfxzPPEIrZbJejOtsJyjm/4bO7sDX8shsLOXK3ZnXZNKXrfiPCSbfmQH9
	ahPjOERzIXSbcTGqzFR10Kp0egzL8hdDzlNYylPsJc92lFH+s8qGX8D9k05+rCA==
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr6732317137.37.1796725389040;
        Tue, 08 Dec 2026 02:23:09 -0800 (PST)
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr6732282137.37.1796725388367;
        Tue, 08 Dec 2026 02:23:08 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm30775076f8f.52.2026.12.08.02.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:23:07 -0800 (PST)
Date: Tue, 8 Dec 2026 12:23:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, coresight@lists.linaro.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
Message-ID: <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
References: <20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com>
 <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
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
In-Reply-To: <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
X-Proofpoint-GUID: JUjw_2PfqJyZ0H7ofjR9wp83yixmY0SG
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17da8d cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=A0wLUMQl_4Pqow-QvIMA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX2kfRbN7H+j1d
 2azfbXlvAhRMjWjFz/M0JhEFUuuoWajkPM5HaF9MrP5wRWz+wLG1VgYEC6FkjVMiZV0Qrjq0Cag
 Fe82UFlbW/GyZWVd23+6BOdukSZkIJE=
X-Proofpoint-ORIG-GUID: JUjw_2PfqJyZ0H7ofjR9wp83yixmY0SG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXxhmCsZK7Lr5j
 85nNe/PlRzXFNzTWjz7DEslE9feVfO/OwPi2B4pknenRdOHjhAJSs2ASQL6FKaHo/yzHGtw3zoJ
 es8MwcCe1Wa2tUP6L1g8NLgM1c0WRL48OTgS1JEY/ccYJGp879m8GRKyNqmk9lsmM62AK4EPHwO
 BaTeeZH58E3R53nZnwWJIj7c8OjPsb0J2XnyO3MgUYr4a0rueyeFgniv/o+ahkD3dwSRapBHqfM
 vo2BB6M5f9OUFqhT43GNX5zxP27ZzPu20HAjkGVppuswUW55wpxLMM+e9is9XJNv/JZ28LYsIic
 gJwUbMasRZ548u9N0CKkcECl7S6aaj0auMJcQNvfvgMbJUCOFsRmmnktp3boa75bH9ny20PHXwD
 wtHN+OUJexaruWIaKfJptssDgId3QxBdwHG31m3jsG6inERuhWnAKXs01gMI9RxEIgLWyPDVmtm
 4B7Vgy4vcldc0XBAuBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

On 26-11-24 18:35:32, Jie Gan wrote:
> Add DT nodes for the CoreSight debug and trace subsystem on the
> Qualcomm Eliza SoC.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza.dtsi | 2137 +++++++++++++++++++++++++++++++++++
>  1 file changed, 2137 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 4a125ef386c0..f8774d1e615d 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -33,6 +33,36 @@ / {
>  	#address-cells = <2>;
>  	#size-cells = <2>;
>  

[...]

> +
> +		cti@1098b000 {
> +			compatible = "arm,coresight-cti", "arm,primecell";
> +			reg = <0x0 0x1098b000 0x0 0x1000>;
> +
> +			clocks = <&aoss_qmp>;
> +			clock-names = "apb_pclk";
> +			label = "cti_cdsp_qdsp";
> +		};
> +
> +		tn@109a0000 {
> +			compatible = "qcom,coresight-tnoc", "arm,primecell";
> +			reg = <0x0 0x109a0000 0x0 0x3080>;

I think sm8750 and kaanapali have 0x4200 size here. Is this correct here?

> +
> +			clocks = <&aoss_qmp>;
> +			clock-names = "apb_pclk";
> +
> +			arm,primecell-periphid = <0x000f0c00>;
> +

[...]

> +
> +	tpdm-modem-rscc {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_modem_rscc";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				tpdm_modem_rscc_out: endpoint {
> +					remote-endpoint = <&tpda_modem_crm_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-modem-1 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_modem_1";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				tpdm_modem_1_out: endpoint {
> +					remote-endpoint = <&tpda_modem_in1>;
> +				};
> +			};
> +		};
> +	};

Nit: this one goes above tpdm-modem-rscc.

The rest looks good, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
