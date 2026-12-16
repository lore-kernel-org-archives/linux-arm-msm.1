Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423367;
	b=Ecah/LHte53C1ImflXV9V4Io2Q2+Ydkiu1QEPe4+NFjuCj7Hq6psb98uzuP4GJW3wYxS
	 jq9RcIRyUB/w4FeYvgeFIAP1m1wLV1AR00PEg9DjB8akC67PFdM9C/1DvX8EB+FaGcvjS
	 10zYVqbZ7VIY+DKr28/LfNw3cWaJ54XmcNVVKAQXyGVmyhmG0tns8+F6m5+LI4rSDL9nc
	 50hmKXNQ+DcQc3awkjIoafGb8JZPq/eIKGGjLtoQZ6xlO81kFTztakyzUn3FDGBmcoMOt
	 S7iTMH5M/mJ0jPMqFutJugpxMUqYp7BDK4VltYlVOy31hOx9+PrJG4OjScU7bWvlmbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423367;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
	b=kSaPvdmoyo1aT0JzLl/s2iauPl1s2TsFVqOnS58BGlK+Uh8oy3LfkXvg/p8iAnu+UHFm
	 kS6cod1MSQB4v891SPyJNgN5NvFZoOZH4JP5Mc/JBV2y9DpwgXkS6LlGE1ZfXJ1CXT8AC
	 7JDzLv/3UKHjcH2o+vYbhcVz8FRN0tIc406G+5P1nBzN+jUUhI+AJQFLAgyUwNbFrjHK1
	 EHOJTk594kv3kSo4nWSIasyAlwL5X2Nb/Ov8kMMkhscTGMBcGEbZ23jSBAkgvB3K2fpxi
	 b4TXNgG6nxlKmL9+oBG1MB0DDRxtoRvHkCdNUEYrpNqIEKAhJZhTrQzij5Gy4cCWQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e5/D8ykI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exUbbYLZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD74606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5/D8ykI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exUbbYLZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb0Nm102114
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:16:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hMmISWTymQwQbEoXInxW9Qwa
	Kx6dS2scKys/auEEWuQ=; b=e5/D8ykIlID14cSJOHDu1OeUUWgW7ED0U8h55LYQ
	AxD3DiKnazKYZdihR9mBpsUaVJV9SzBo0RIKpFZx+l9coyTGmj+8wEsjxValA4yY
	IhB+kdwcR8KgrC//yZW+LPLUaXqzcD8gpEiqL6PQG47C5XGli26aCv694i2sknjA
	adm9oeTzBpbtXQ33/FxVxjq9ay6dr3qblQv0SzcY2Bx7nbmVRYIUftEIqfNzMYSt
	PQQeKXJuLMMrcK49eIb+cdl9jiZGhfI7rHvsRXNAPYP9K2AzZpOsc3ju0mbPxFkr
	7i23iBYMkfIXfXGDwBIrcX2kpVzYmH/gWsIyPoChqq0MGw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr9vs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:16:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2638897eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423365; x=1798028165; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
        b=exUbbYLZiXeVQnnsFSBLiNbzDA/i4MNmoShl5uJdPWJwbh/lkjMlRSt7TLWi321MKM
         lOrgttgUvJ8CB26bKsbIY8baQt0s3FNkq5GMUyWzVCzs4td95fnykBkCaCj6qP95Uvq2
         nXDCUhU3kz263bTwjNFF/R/B47QaigV5oy+PGHIwgDC8Wt0V1bgn4oW780AOwwRxkCy9
         MCTCYSd01t0dIISeiXhh0Ce2DzxNueks6PQGnnmrjIYczd+FxzY8mLr4oqiySSh37rKp
         yZJhqHpz5+79wX0kLc4ZhqHfwVl/74PyOqZAFjsxihmiqv7xaFDZyVY55KcavdbaFygw
         6jDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423365; x=1798028165;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
        b=d4QeqH1HT66E6lsOnl/G0dkgBgHegiTMB3+6VU6D84tS0WaRa8PgwYt4Zj3175RMmR
         JpSQ6QI7MI3IrM/2cdsfgphyeo4+kVKNmuMpfI3kAFkzDPUzil4kfepfBnQYKiV+htJg
         RLaq2+BMPo2wASewOpMb40nEBBgbs4t2x3k6V2edek6oy1s8X5DY2GXTgqBs7cEVMEiu
         WrNY4UyW2glTwjdmXxlZZsLhAeHlIRTIBzbPzi64wqXHCF67GkflnmKcQpmQiAIBC/Iy
         oyeucNB7gXZwMf07/yqf3IVXfwURQB8yCHJbdUUHy5j/L+ehijB7GfJlymVx5kvtANe9
         YS2A==
X-Forwarded-Encrypted: i=1; AL+hErE23I/tQMn89lZF2J57E3CTAA7Cs23rq+Z/AXjixm4NZ+d+21WybUTIVD50JRJhLvl7pKcFmhnl/RSOOzZn@vger.kernel.org
X-Gm-Message-State: AB4q+uFJU6Xs4d/PsxmLi4rb6iZoALLUBJSzGkrkrHOcpo/VuX2HWh+5
	GWqRROuFVbMkN6YH9th795uN3Yuwjfi/YDJA4C119WSLAX6t+TsEsNjOiI4pVKoh22tYE4CZ9Qx
	QTmIf9lXu7tF/6Z5PIM/GZabSwtP9OJyVQBOx6cbRC7rxpzvIkT3osi/gVEygsUERKt4R
X-Gm-Gg: AZFdTZcO6n+jFui42g1aayPEYvB6pEcA+QnDNhU/rv5pmjJIfGZbbswz5A6cLPXJLT9
	LgP1CV8oe755RqPUkD6GfkWGZikYzGJ/peoc10Fu+n7SecBTLFSof7dKkAg3vTlBb5Uau4ywKID
	gvuhELGwH+UEkACQBj6BXOpiroYWXduZWR8Mlo04V4w1eof8K4QB8atLMEZDAGjrHRCAwjBM3rT
	N9gBoL9iLrmsSKT+9egQVgo2BbBUtje6ZQbofxlov0YAmnT8dodR25tTf1Mq6HD78ptGLUj30jj
	2ikHykwIK7EWZkXeHoWiHVV6a8Tk12opJq21iFP7uLuTTcQtYo+dj0PsU85gXKo6oSDbF7kywFJ
	3VszqQoMvccCNKL090/R5N0OBC/R0b51ioUQJ6Tj08pQ1xgxq9l2ZgAwRUFXEHGc3hxY8G8E13/
	OMKGmHnbC+QbLDvRhxYA6FX5mLTg==
X-Received: by 2002:a05:693c:a78b:20b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a542e9231mr2640746eec.23.1797423365346;
        Wed, 16 Dec 2026 04:16:05 -0800 (PST)
X-Received: by 2002:a05:693c:a78b:20b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a542e9231mr2640711eec.23.1797423364778;
        Wed, 16 Dec 2026 04:16:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm12678579eec.10.2026.12.16.04.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:16:04 -0800 (PST)
Date: Wed, 16 Dec 2026 20:15:59 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayKA_1-zCMHNL8PP@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
 <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
 <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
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
In-Reply-To: <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b228106 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7WYD7J2WsRJLVHhlOrwA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: j-0-uEXMM8tDL4zwefqz_GOor07y7x4U
X-Proofpoint-ORIG-GUID: j-0-uEXMM8tDL4zwefqz_GOor07y7x4U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX6k9iL0McA6Oo
 hFXrbAZMGXGBbucsmrMqx+jrOgJBRhJD0U2QqQtHwL5AXtch8nHH+pZC78OtsKK/IE4Nd60WhRt
 KDn+/vPzT3IwBsn4vFfeYD9PUoMF4bFotmlP31fDxgldfkmSVvdq74Ql1n4dYscbZg8xpIV6j0g
 w3Zap4ge3ePc0l2sgD4YgQpASfK0WwDK5fn0mprw/3+A3Bh3UAHNAHzlyNHrk/kmpDmu95ICKsX
 TflaOdPIs8AhtaR6I47TwBkP6+GjGY3VvIZnlozmn7bKDQcZ/MBa7FvKbvLX01a8+Ltk4hGYI9s
 yIQP3E3SsTkqOhzIn6c+op6Ui1siw2f8EgObZ/QZmnqSIg9fpWUXLI3+u4weLSu96J2V+oVfU+c
 GSmBiS4c+ENXxtvGUHkiD4gTPjmR+cav+k/EfeAiWA2fY+eFCVi0JKC3SQu28sDVtDOi54ZeZiE
 03ltXqHZAL9TY3v2inA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX9F6lz6geMuDb
 pX1Imi6hDZtnBjZPDlJTbjqQlUIOGa5YHxmWCUukbaovTOy0oh321VHIB76+Pqh00ZCYZoL52RJ
 C+oHAgTFtGyeggccxZKhi++u6kJTPv0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On Wed, Dec 16, 2026 at 11:43:10AM +0100, Krzysztof Kozlowski wrote:
> On 16/12/2026 11:11, Shawn Guo wrote:
> > On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> >> On 11/12/2026 08:43, Shawn Guo wrote:
> >>> +/dts-v1/;
> >>> +/plugin/;
> >>> +
> >>> +&remoteproc_adsp {
> >>> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> >>> +};
> >>> +
> >>> +&remoteproc_cdsp0 {
> >>> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> >>> +};
> >>> +
> >>> +&remoteproc_cdsp1 {
> >>> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> >>> +};
> >>
> >> I don't understand what does this overlay represent.
> > 
> > To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
> > to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
> > we cannot apply this full version overlay but a reduced one with SMMU
> > mapping for remoteprocs present on SKU-AD only.
> > 
> 
> Ah, my bad, I missed the el2 suffix. It's obvious now, but then
> follow-up, why can't we apply existing Nord overlay?

Because the existing overlay has fragments that target device nodes
which have been deleted by SKU-AD DTSI, e.g. cdsp2/3. So fdtoverlay
fails to apply the overlay with FDT_ERR_NOTFOUND.

  Failed to apply 'arch/arm64/boot/dts/qcom/nord-el2.dtbo': FDT_ERR_NOTFOUND

Shawn
