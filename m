Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249510;
	b=C6w3bmePu9nOShcs8eHOP43+8U2CfD/k/sfJs/hhRRabLkL1kFXjpLakOrclrblLakwL
	 SvBr+xl/6V4IsV8B8IQ/yrHjONwJIVZH46nzDlyzF2mbnQ6vjQyUp4s/So+KkAVEf94rJ
	 iRRq2xdi1FqkwKvI0nMYIBwQ6KmrTGvrismZDwJvWKUVUMOn7jiNwVSN8fZWspp5rq2f/
	 7KVdRegE0tAtyAQjzAmGhaml1biKCngHXNnkK8rvn9WsZdB2CTlZzepLfSVGCmkujY4Z0
	 C5vX1sbHOPGE9tG3pNAMorgu+rYV9Pq0yRkz2RlVhKQtvQCZTjfYoVWdlQydl3qbc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
	b=gRVryjUhH6Kb8IIWGm3b1Bie0XL7lvPzoHX+K5Gw8fnbT18ZniZE4cENCxp7ufGu0CV0
	 9CYt4yfTVmUhoGq+cxgXfD2wiZFv4KRl3n+E/IxbT4L+8iIz0OwN04c1Th/pwaqn3eOqK
	 2xP/P+BxI9BU7UWwQ+RxfsTCKkVYrLNbhIsyNz/7w8XdoYgGMrdla7wGPlX1uJiP0Zzd+
	 MG7KoKm7uSfkDfEV09fIYk6NtcZcfGmpfSC7HIak3fA1xcTt2xfZcpY/GLMWA1dwbwbrD
	 M/4pJPk/NWVcUj80uDstOT/igbKHNx+8miNkqm3FSSCKlECrDGx6hhOsQhMCghFOKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pR8CLasY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7ETcwe3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9D3606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D9D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pR8CLasY;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7ETcwe3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHGLw1994961
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=; b=pR8CLasY05eaX7CA
	n7zFhsPcZbpuTkfyTT8NQd3UbswohXBwy6bmyCK2H2NXVSo6jL7XxsoSXYqmXlF9
	IXHGSjD3+tAXXJ9WoanbjcSQdoExfu6LaYJtBoCII9UT2/ztU8PIuezk/+u8+3Rd
	ZGHmZaC1CcCg/3rXXF83eqrnXMs+Cwv6IXFOTwFppbk6wGr8vXl/4LZF1ZvZMcYw
	TjGkGtLvZuV/r43zwOkobvbigUhrx1vva1pUy7ouuVJC2FM6sLU9XPFrNaTEUS2J
	xosmN4WJWab17Bp69mb2qRwXcWJKmTsOiel4dJmVhmKW3H6ncvRcSQJnf44982AK
	pR9V1g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0v2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:58:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso5191991cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249508; x=1797854308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
        b=E7ETcwe3T/zGAige/KrrWTzGENQ3jsxsOgUNZ4x+/TjxTRsgns2kfORZewtDDPsgwq
         9TseFQXys3pA5OQYFnGlpqA/Gvqx9RPbcvRoQba6DCjWCKaMOYtDBCvnsTeUyOtvgGZ+
         HPvljT0P0enPh5GrUF1eOPFZUfykeJxdiMDB6RWDzOMYnvo0oa+moTTAd/71Y4qpw8Hk
         X5hAws6vsZEPFj6QX60r3DcQ2xO5rfHZwayuq5V1b/TAC3v2JKdCFUE6bWVL26uF8Ib+
         IqJUROjDGlDMjbO6YF3h0iqX6OLbWxm1Jxkz0pqavLzqAai36rABtwCY2PZpCVAqppsz
         yD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249508; x=1797854308;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
        b=jE7YJbgjOr9vWLBwcRteJfgDJlQzyjLTBsk5uNtr4yXUezS/X7NYWuGe7c/9A3ThgA
         lSla2qwxnUt2K6WIJzK/ELXujnBfvb6sNlZHDDboAVMF8mFT/QD/7fcknh6tGNEqkmaj
         GpdtMXTHMlZE2/UyMfF6Zet1sk3UFU2zFUa+8WPzb3GUuJ8E3sZUFiNCwnMq5mt/qCgv
         wpQSNCP8jFieEC3f38FkLz5tCOYc0KZshqScw8IENLmvw7B2pTiHCirw2JjEVvPZqNyO
         hhgHynT+Gf++ktnZH+zAuN/cHONsqy3ULmdOKAm0Hpu/PaMR21ZxXFnnlWDPzE1GEKfG
         iDdA==
X-Gm-Message-State: APuU4Z+Xi3hFW+A8P76VxZm4/sXyBFPFn9+8xvfS/qDAl0yNhEgP/VVx
	3lcIwPb7hmtkbfHaYuleytKfg+8SVOZ5QKng+9JyPonwvqmIZ3vJXm8tHc914VaOOGkfijWuASS
	Xkzq0UiScd3DiFZUPPGFNgEp0dtrBKKkKMAUaqPy+5TRhtWRDE6nNNFiNaTMijipFFEOe
X-Gm-Gg: AZFdTZeEgf5aml2iPjsEV8e350cvHN4ophKnFra64x7/FP2Mfh6/y3shPfQuTyi5grd
	CQCszS1N0r5PGnnaxHeutoO40N4nLoGN2kkQBLjRWkjf4dbxH2u5vz3rFxCEVsUHfXqQNWpGZNc
	KcmQ6xjolJWTa+uD0k/xkXa8SSo0yHBm8yUiZOjponHmnIkUD8DRpGEeKrHtKOjAqb8+56LEeh+
	hKy96EkeOd8Hft/t5WtEsVOVpWknGywdaHbHM3xq84thgpcZAWYW479wc1YHTw64ik6qvB8UymR
	vroftbP9xybiqgafR9MVANv4rPeX73hcUNPBAZHNhy6dHzkG4S9HVeXwFVbdwlQhSnq/Yctk1B/
	OVM2bYSCpZYZjS9UhrC7TeI4iU4p2EuviwQk8t69lxgmGlPoupa0BfiCv+glHk9/1nS3qX3A=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr201165731cf.0.1797249508110;
        Mon, 14 Dec 2026 03:58:28 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr201165301cf.0.1797249507622;
        Mon, 14 Dec 2026 03:58:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf37sm168898466b.69.2026.12.14.03.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:58:26 -0800 (PST)
Message-ID: <b70d4ff8-e36f-4d3f-b046-4f0ab5ddb727@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:58:24 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sm8350: Add the GPU speed bins
To: me@fromdisposition.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
 <20261105-b4-sm8350-gpu-v1-5-a7175cdd6512@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-b4-sm8350-gpu-v1-5-a7175cdd6512@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: W03sGmE_59CQzdlVjNj8nWaW1I7M2ld2
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd9e5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=pS0r9Tm17MFKybt1PrgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: W03sGmE_59CQzdlVjNj8nWaW1I7M2ld2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXzC0tGKXUdP8R
 bijDokRJRxflD4VyH8zMpRsDyptWT8Qua68Y90YXFeKHuCjNJWYSAWM5K8eb2mkaP+oPBh641Ym
 6PwHy0dEABQSkNZ9PdKVsXi75xbXjJsZlOg33dZ3KsSkBcEmo/qDetJ9eB2CLhYCQYYa+AUt01f
 JU1pZw5CjfZJHzh+GY1isYx9yaMJsrAqiHclh665AjdT+J9Tws6tga6svEtbjuCOvQfJi/v6ROj
 TJlP1EvQPiWUF35FNCenddIy1vPX4MHXzsW0fuNWvqPLsS9sFhG1KjbYWAFkAoPaBFQqi8ZXeBs
 l5G5D7w0zmTiNFOg3ktRDD+Cm6qr2PoAHGrWYhhkF2WyuwZgfDH48lBdPGZ9px37qqgPGsL6y8l
 DEG2Zi2SiUEMycLV1h1HHfFKJVCpOvFZToDlx4YAoXHMsPv00wLZKnlo7QrA+yre+QiL7knU0og
 F8SX4IKf+RpYebU+o0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXy9/iOiWneDe8
 LVjt6xT3uM7e8wt9MhIcpeCnac+ff+8bqxSt7aKrjP343frNjNBl+Y/HLTldsxsiItdzSbHJkb+
 my4UGJ6oiUx+MaOKRplnc12p4pUhCHE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140047

On 11/5/26 2:30 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> Today every SM8350 runs its GPU up to 840 MHz, including the parts that
> are validated only up to 738 MHz, and no part gets the 900 MHz level the
> best bin supports.
> 
> Describe the QFPROM with the GPU speed bin cell, as sm8250.dtsi does,
> let the GPU read it and mark each OPP with the bins that support it:
> 
>   900 MHz            bin 1 (new OPP, same bandwidth as 840 MHz)
>   840, 778 MHz       bins 0 and 1
>   738 MHz and below  all bins
> 
> Drop the note about downstream binning above the OPP table, which this
> replaces.
> 
> Reading the whole nvmem file needs the SM8350 keepout regions in the
> qfprom driver; without them it resets the SoC.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
