Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088585;
	b=w4vfrd7UC3jKM8BRK4Ov47NHsYWuRmLw7IVT3gpF1Ll5rM9tAN+KY+YBxQr7iILH9CWp
	 54UW/ONzVsx0FRSoMJeAeqidvFekwA9CqMYcyzj2YUCOtGqkVdpU0N9pqsPrTdbWVQL8A
	 /EuQt5B21/jZCld0DjPw7v6i2RRuDUwoATaiLLhpcyCR37muMoPXmmJQjDIH44qKKUGHS
	 uK5sx27sXRXgIH0adxqqbARJWCyEk0e/RWrqpmkxdD9ATX+Op8TZFJeARY7mb1QazAaGW
	 hyquG7lkTfvEn/qhTN0cKF6Uze5tqKgg7qEMgfZJ4Q0hVbt+ZQysgq7oqPlJQoJckng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y/ShOjW6UrCdb/REceTTSJRag/Ev27Fyp5nFRgpg8v0=;
	b=Z4bIWtfZInqyyZC69psN3rFeO1RVKBGlhMf/qXqqNLljmZA7h+/rqOWkPkr62tDhfkVd
	 VOB2HlHt/Qwl2eiDQNdlj69/RT0jq3mMEOdSkeJB9jAbIiivfDxjW4LOiEZjlxRiY09cA
	 m2WxZPr3h2prZWJAQMH9WDSUaVesEg4fieHJKFsbk6yZ0Vx0mHbiBx45ZS1/b1Y3svI0B
	 HHtdZbgaCZ4jvPc5Xe1U7/z+l69DhWNHByFrGlLgfdcG+Bu1/3dcXxHWUJS0O/2cVZqJr
	 ur7zTYF3QBSZw61JPAF4Ai0muXR63il5AGe+2ZnKagXFaFgJWLHM+cKzOR8kp/Lyjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNftEGc8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rvkmx8+R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ECC606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 01:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6ECC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNftEGc8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rvkmx8+R
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10X9n91007909
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 01:29:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=y/ShOjW6UrCdb/REceTTSJRa
	g/Ev27Fyp5nFRgpg8v0=; b=TNftEGc87JvvSmVARaaJf17DAT+MFDmWoK6qYoBb
	M6yVBpuSClThVQ8/A2G3RG0fE6GoS0ZHSuTlHgintyCKCxVYPrihnwc76UUkoMyU
	dNVJk2JCTh1xqPZmPzraeo9KO0HjiTG5HqvX4yJTCipZ+K5g68i6ZPvNBkPGXzNV
	SeTKSEpbnG7+H2hxNQ5WsKuoK64Qae9ZETTgdHacMPISuayPu5badVwpfqOJX9TV
	ddb+oZ0oKqLkyrLlCbVxwO5D8DwTjsscBmMzEcRvyS2LPVg9IP7DWyr0027dmpj0
	vKvrisjAY+nfxWRyE3ucgxQy7kxOG4ubw+QyjHz8tyk5uw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyk7gx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:29:22 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b588e4bd7fso6721769c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796088562; x=1796693362; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y/ShOjW6UrCdb/REceTTSJRag/Ev27Fyp5nFRgpg8v0=;
        b=Rvkmx8+R7i3xbgQ+yHd5rXdGTZCPRcVPx3zRb018Ye9uIDbt+JAf97qCogvKNcIkSj
         E+r8UDNRf+41TAJbhlMDyqyaOBd9jb+clMPTCpxBbS+rbdqohVcaSeGvACi/GwBOvYRt
         4Eq3azUW2NKPIyaZEvkaTG5sTMFTw+d+NZE6DkQ3SYyEjGr+dRz0HMczBfGeKQFGSrFH
         YuNtlMPrLsC8lBWwJoU9mJHwXoPaoJLweRnoqEZKBgW7eXPJTRNArk4Ehr1RcjIECWxZ
         mmRB8U95pg5GaErHqBhQcAiG+rP7dTzK9uibHbSr0M21taXcvUxe+GsoiBEDK6etqcH7
         TXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088562; x=1796693362;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/ShOjW6UrCdb/REceTTSJRag/Ev27Fyp5nFRgpg8v0=;
        b=ll1Na6pN52RgOtzrk+2LJYwcBC7+qzMO8vTmEJMzia7tc9YQf/bUep5WdAWZDx9OTs
         7SIpX0Eniejesme73aTdcdIom/uN3sQz0eWR03XM3bvkoLxP0JdHby1QNDyT7Ce+PaT0
         upKQp84MhsvzffB1+552rLOMqzFv+Sx7e+k08h4AIuNgmdsj8OjacpezA3oK6u+quNsR
         5yVdxmjvCsTSx4Zui57Oq3eF+k+Ajg3/RtiosEzWTECSQS1XNpIssQDHaUEs6rHgif+k
         qhuM4MyTYjSCDrB8KlXBEzuz4O1FMNU3jVm6MwJaFV/3dRlqgNR6O4aybGVplsMlOaup
         tF/A==
X-Forwarded-Encrypted: i=1; AL+hErFAwsLVsjyyonhiS+fhn95de7uxeglLIc3zU8ibuZt+HuXC39sn/FwgXuDeVX4RK+dcrHhluq4ALAGdMVGF@vger.kernel.org
X-Gm-Message-State: APuU4Z9YUxMw/ykQhA0GYw3PPteT7niuUTRPN7Qx3fjHehuxcEulox50
	1cEZVJ4aIVJCx9o+1sh0hJ0IO+dkkNBb7reGVSh2fumBhrSSe2eSQfC/LFBC0JhOIRXnHdI/ayy
	KqqiTRGKqjTpkBfZbQIuzKQdVYxGS2NR9Fcfttmwq+x+2hjQTLr9Kji+ll/MbYuGi/TNKAZxaB3
	EsAcxiUw==
X-Gm-Gg: AZFdTZfHml8GiMVivfmZMhw3UZ3Afo32rjDESKO7jJO9CcnY5XQ2mB0jSalEM5XkOc7
	xIlznWekgROpyMJCTFW1p2wI0B8cyH8ZUui9UvWu35UcETOEpnzVsaTdMmV/hMgK75LzHeSRiZF
	/5hjEXljzLqvhHMqs619rE6roOliT0/0y8PDZnNcqoiEI8ECDxatG3FFQgLeNVDWbvuaE7eAQGi
	8kChz4Z5mzNPmW+PK0VT8+Jt5n1t1B7SDs1nO4E/DxTe24DIsfWvubUnQ6z9MdABlqIG/+xF97G
	iHX2JTjEgslcii6pds+wTnvHZxnB3ujZ6zAked0zS2VIS8CEsOnc0CULAzLF+Lh0grNyBoq6jS/
	cpejXTcVgy3atGzpqG6BgdnSh26zhVomWgNZ8DH8Q0V8Irnn8N0PtDAbFIGeNwiFju/TEPIc7qX
	pgXe25cOsGGS8jUw==
X-Received: by 2002:a05:701a:cc96:20b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b5826535c1mr20385767c88.17.1796088562018;
        Mon, 30 Nov 2026 17:29:22 -0800 (PST)
X-Received: by 2002:a05:701a:cc96:20b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b5826535c1mr20385744c88.17.1796088561542;
        Mon, 30 Nov 2026 17:29:21 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm95397517c88.6.2026.11.30.17.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:29:21 -0800 (PST)
Date: Tue, 1 Dec 2026 09:29:16 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Navya Malempati <navya.malempati@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: nord: Add RPMh sleep stats
Message-ID: <aw4i7Pjz8PPMvK-R@QCOM-aGQu4IUr3Y>
References: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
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
In-Reply-To: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX54nWUG1x+cpi
 d/CW13orgT3UR6Jzd4lNay77awnvehD9yq43VvyHrK7uahT0qdDtjdDunq1gl7+GlknoApYA4Z/
 VOqTWomlylQHDQm5wl+jVMHXIyIsPjk+q+ptpQSp0NrHYx3Oqwiji4oYLec6lP+P5COqA0wQDIo
 wmHRa8Jx4P8XKv1XMUeQHCzLTjA4y3zo8tX2tEj9q+I39Ge3c0pi59Ft7N6tWgH6PkZ+QijASUs
 cfp1bg4L9WrERuARiA0p+2C8WfZq3i/MB3gByFoNPO59F1e0rqaHpBfkYDkGR7w+VPIGEa+UZfu
 AkvLMOb9d4TV8yMRpBcGB8YOf34/MZyVN2NbPdTvKHZBNr8dp32ZrMWLMsWpJNBsWtIhz0Dz1Dp
 SPeSNDxGFEqIXsLb3kRH2ztwWAU6znjuuFAG/gqiyOz9813s7E/CYzNfjsDq+1+k5RKRIPBa4yu
 2dblDsOSz/sx/8/NCcw==
X-Proofpoint-ORIG-GUID: mOfwcac-TwUcjvOmONvApmlEaDDEaCnJ
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0e22f2 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=ekM0m0mHu-vOeY2naEgA:9
 a=CjuIK1q_8ugA:10 a=Kq8ClHjjuc5pcCNDwlU0:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX6QAwTFjUD6Kf
 tEEf06Ju+qJLWBPwfVxwEWwtQ4OiiJIQu5dKdGVcARucthoqoC592DPH4aghGsFvPIjAFK0L8TE
 kfLubOCQ58N4tueIYQlrf+qFZhktLBc=
X-Proofpoint-GUID: mOfwcac-TwUcjvOmONvApmlEaDDEaCnJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010005

On Mon, Nov 30, 2026 at 10:40:26AM +0530, Navya Malempati wrote:
> Add RPMh stats to read low power statistics for various subsystem
> and SoC sleep modes.
> 
> Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
> ---
> Changes in v2:
> - add the stats node in nord.dtsi as this change is not variant specific.
> - remove the stats node from the nord-embedded.dtsi.
> - Link to v1: https://patch.msgid.link/20261128-nord_stats_node-v1-1-bf12bd1afdb2@oss.qualcomm.com
> 
> To: Bjorn Andersson <andersson@kernel.org>
> To: Konrad Dybcio <konradybcio@kernel.org>
> To: Abel Vesa <abelvesa@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index 56778dd444e4..c4100208bde6 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -2386,6 +2386,11 @@ pdc: interrupt-controller@b220000 {
>  			interrupt-controller;
>  		};
>  
> +		sram@c30f000 {
> +			compatible = "qcom,rpmh-stats";
> +			reg = <0x0 0x0c30f000 0x0 0x400>;
> +		};
> +

The node should be placed in order of unit address.

Shawn

>  		tsens0: thermal-sensor@c22c000 {
>  			compatible = "qcom,nord-tsens",
>  				     "qcom,tsens-v2";
> 
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261127-nord_stats_node-2e73e579b864
> 
> Best regards,
> --  
> Navya Malempati <navya.malempati@oss.qualcomm.com>
> 
> 
