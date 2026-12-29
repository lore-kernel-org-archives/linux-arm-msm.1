Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547387;
	b=IEfFJxb8Y8cs+m+/Z+vXIFj1QPhguhNxLApFuZaietHQT5PmjwH4DGHILokcheruqLgD
	 LkZzexnv+eszWxh6QJCAHkS/w+OMQy8sluy+/hkJTDpHPY/jMTsHjDn7SkG+4H6tLiDUW
	 mrQk57oEzTyNUYDSrbZGlyp+nVVnvJhndrRVR9AHpf+U8gxLfhtSIu828oe3C5EWdG+A1
	 nEXhde7KYDc/BM2dnqE2byMwQs1HuuwUQPBIeYcQYTU2JDIoK/nlbiPELYKr7+XQ7F16g
	 hYOrFwj8qKurbOIUnctmjFIf7vvSmpsrGabLqAGuarQGGiKk3IbtYlhx3cqqaCaTyXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
	b=kFAbVSQhGWTe/4/n82YBvMTDUvtmKctrXY3XrFtKTh2ATFSvH01fioRaEMqoRsXTo9g8
	 v50/RCTa5SvSyV+RkhDtf35c6gfIhaVC6krglCGCuy5q9lTwq7RsTvWRHX47MCmzG79Ml
	 8kJ6CexWVxLtafwFIDzsaccDTyYsQJfkm4TdQw35I09e2rFb/7ZomXFz+R1VDSWR8snjh
	 Vi58hHrjCAygMSg/6ikw2lWoe52m30QftRS/M50otIroBNPnsmTk+luOsocuVU/sA+BsH
	 +of+YrgOicaXYQK1X7Wh+Xch7AisOtF2iv72Fjqa4qLdD1WYDDSJ3fOqnpA7TRbRqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GKO7buiI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxB8mEGk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392ED606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392ED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GKO7buiI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxB8mEGk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkTpn1549881
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=; b=GKO7buiIdYGjzFzz
	NfA31D/SvHvj/udL6GeUfc9Se+XNwCZP7XoCYNNnlcHD0vYvlT7K8UnzYDWzHYl5
	R72FxrNWqS74MnHWXlvskM4QH1wTIfT/sqzHRZTuT+JbZW3wYgmcLukZc1wLahM9
	QsBNJFdFmHTng4vjsBOWfGeMm33UFnsd+azD6qtbEcMrdl/pjfq8fhhu+JsYv2+E
	GUbFzjFxBMbQz2LfcJe7wszft91Qze0pAiTsktT77bAQ17FmQ09YCBE2v4TPeSee
	7GAKO/CcY82hfLtNFxxQrixrhBUcBuGTyg3rS0GpA4OR9RgrEb8hqtde9IypgNnW
	miX68w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttj7n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:29:46 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so89509825ad.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798547385; x=1799152185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
        b=SxB8mEGkJ6q9sgQMix3OloVgZ9Tiz34QNHs8UnD+mXB7BK1rgdMKplu1iYgEU4eaEI
         0JZmalMYVuBwRxdOP3eEbnZnS0A2Z2Xt/eCTGNuK8MxYNzvuTrwXxBuNs8Dgv2hl4FCC
         Hl0qAnQ6z7mIwNBKP35yR3WFOx19s4Ymjsu26e/Z6dK5h9FnLbWr96SKCBx2z5etsaH0
         ZvSp3vXSgDM1uregDaxoKRyxXTmr1cPRTXBC01Zp5h245DyLM33f9h9+Ga2R0c97qKb/
         t1mtX6+266or2CXe4sHYjRZWaegFSmPyOYhfs6KOq7pAx/p4xqnT3m/FOoG2nrUC+987
         uoaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547385; x=1799152185;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
        b=oaYqwemaoaEd2WK4zlgpmIP6mp4IhccdNsDM/ZQBVztygqdgSTWkgGWbnZe2H6PazU
         yZbjs5XaAkb3UjCop9lYQVydz8yAwMlF2DczLsOFKFw7GFCAJDssOq6GAg2uuMGkb0WM
         nYU6O/UHbWX7qEQpu2dXig4GMgAAIj+JSydW+vc73c1GNuTeRI84aktClWwut+jCUFUY
         DCQ8Jvlq9QMGwv4et94udU+Ohij/UjME2LeJwD0x3Dm4OhlAYYeQdSZ24mRu2hpUD0VU
         1N5kr7MSwIjV0CwApwgwSI1P0xuJJ+Qs7E+9TTDKbJNchXWYaQmGjLFGm31snAJo0vm7
         BVtQ==
X-Gm-Message-State: AB4q+uE1hhz9sfP8ROXqbRzdl+7vgLSe0jqD90MX8xCwWVO1ingfgMcZ
	H3U+oVVsMfSpTbqt8ynQHMdv5rquQW+Wk7Dy8kPMdc4SXS780Uf3jzK11GybT8WJvoe4IONTdud
	KgnOQB2OirHyrSCzujAeNrG74TZ0VLeCuYqnx46B5UqirqdCGWL7Aw2s+k6GQ0idK6zUh
X-Gm-Gg: AZFdTZfkvLNriirUXUWP75rcQGH7W0k0qdJtwxavWnGIUzsQ6ByNwzkuxpttc+JAXy4
	To446rNf4bMZLWNUS5OIyJs5u5cB8Dfm9xWXa1OE7vdLqd/1oVEMo93cTqWwnmTXeBkCKOHIRiN
	gQm+W6v78tdKboHH3WTQd28w61S33g0tEgp+UvBvPaU39ixjl3N3knT7Mamt5v8l+aJvt+cFUsp
	nFd+wOoT6orQNEorcIh0UaW61NoOmuaNzBA6rinB+iP2V4dWKLJtSKmJtwQ6x+xN7UXE1dqUcv1
	vzS+Kft/C4dwBtt/rwM8glG+rNH0fHGX1U/sXKf6bhxxEUeMJ/1rby7DyiGoU8X3e5nVpnuD4To
	Kd5avbxThxqTWQhIKqQbgA9g5f76U/dsJGuVraO1HAr4yyswqwUh32zJwBia1x8kOWqfX6TE9QF
	cX6PUtzTczboPlHCX0
X-Received: by 2002:a17:903:234e:b0:2f7:41d6:7982 with SMTP id d9443c01a7336-2f772348dd8mr198406985ad.31.1798547385108;
        Tue, 29 Dec 2026 04:29:45 -0800 (PST)
X-Received: by 2002:a17:903:234e:b0:2f7:41d6:7982 with SMTP id d9443c01a7336-2f772348dd8mr198406755ad.31.1798547384583;
        Tue, 29 Dec 2026 04:29:44 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm88277805ad.15.2026.12.29.04.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:29:44 -0800 (PST)
Message-ID: <01d39246-56de-422f-ada0-feb07d7713d1@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 17:59:38 +0530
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
Subject: Re: [PATCH v7 5/5] arm64: dts: qcom: qdu1000: Add sdhc dll-presets
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX+7wtdfbW+rIm
 cl19DKBoXUbfTwP6XAtkj9JmfuQSkTZ7H7Mp8KTMRKOZBOpLWlPIoAfg/7cYn4+Lm9fJbXcPTnM
 85tVHoQkODoAtD4rf3VYoeXEe9W4d+Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX47kyMDiwHxf6
 UI8uFeksQvWl3c/G3CD6HBGSU/jN81pozBGTKVNXdg0VyJzmQlxR3/4j6DentamZhFV+JzVsU7/
 xYyZThWtIWpHJFr0NC6PTDrVGU8JcY0V1yPgB6AE8BDSSo603yuj02VTv0zyXCx4JLoSlF534yp
 66Ri9J9M7D6W7ccWFpB6uaCYD2HyYDfF70yHkK4P77zrXKB88/3xmh4b2FJRNG4sM6dvordWej4
 /Qj8SNRhSz71BvZvJFppuZTNdVNJaunjFnFa3MYL5k3ffZVSM+2MRYp1qp9rGATxxzMyfol3d2l
 O2dA45L9b/R9G+wODI9LDNvVBXQCJy1KZSt4rJbyXiLyi8nmLQfUsctEs6IG++HFG9Fh/FsF3CE
 JJu66XQkkqsDToiSVrRZKlKCjurnwQ3+qjiE1q1ChKqKjGVoX0iC3mrqc29tn84uFs02KpnG5YF
 rL6zRJLTDA87EkdiZCA==
X-Proofpoint-ORIG-GUID: hm7e78DJQySzmq19_-v1ftnej6d6c_cb
X-Proofpoint-GUID: hm7e78DJQySzmq19_-v1ftnej6d6c_cb
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33a7ba cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=e88PcRk9QC2XD5FQAZsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290049



On 27-12-2026 01:08, Monish Chunara wrote:
> From: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> 
> Add sdhc dll-presets for qdu1000 target.
> 
> Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/qdu1000.dtsi | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> index 30a18360ef2a..38c557bd2754 100644
> --- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> +++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> @@ -913,8 +913,8 @@ sdhc: mmc@8804000 {
>  
>  			bus-width = <8>;
>  
> -			qcom,dll-config = <0x0007642c>;
> -			qcom,ddr-config = <0x80040868>;
> +			qcom,dll-presets = <0x000f64ec 0x0 0x01 0x2c010800 0x80040868>,
> +					   <0x0007642c 0x0 0x10 0x2c010800 0x80040868>;
>  
>  			status = "disabled";
>  
> 
Hi Krzysztof,

As discussed before, this DT change was added for reference purpose. 
It would be sent separately after the current driver change is merged.

This one can be NACked or would be dropped from our end in the next version.

Thanks,
Monish
