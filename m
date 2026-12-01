Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129558;
	b=5bIKiQEhflWOPUN73ixz2NJQbgpWId7NSvULXPqXoekjtQYZWAW4KNUsugZkujlnR+jL
	 SidiQjxcJq9fS3m8JdLflEtWggXOclY6IQbjXufiyn5GPhjHOC7qKwa0hZJM7jrRtEL56
	 mdwVPOpqR8p9aV7xFWJPlR/b1vxEw4ObxLC3uRN3RNNV/iLhDLJ5IQVFhiBLb8EiMaIj9
	 bXvGFptWnAgMSdPxd9KTuQjpLy498sq7ZeKXNeWKHsvAJZ7vKXcEZMtjjaxoaR4NOo1LB
	 Iwrv/Ccx8kdXsLIsEyMdn/yeeEviuvwW+4y+xN+eIaueKye3hGg6AxSyHrCzyWghvDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
	b=fQKd/voLBFurOodO1BS38pSRDJED3V2n+F2kcKSs3jKOBBAErAy0dsHRKtEf+fPzo2S4
	 a0BBu/sV+2kXL/fb0V37usAq0dlz695+h2fPydhXh6bTFoZBzzp8ZuhinignjdW01461l
	 FcjmaolnsVUYNUcjkKVdb2/9gLQR1SkpiYO6IKS6n2I0ngCIcn4+oNQYGdA51YojHY3yQ
	 ZcrdqhXrBIEhv2tmx4jcrwG1mSkfChJAY8qf+101U96mlvGFKS5VjS2fryeerJT7XEAae
	 ZCL2T6ZngCQKktCefSvQN9G1GgMpik462DRRMR/PYG+Yx5NtN1V8zETY7A8Wn/+L0tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2BuEgkQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE00606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE00606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2BuEgkQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQBNg3857020
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=; b=mzlcraqPhhrH/Wzw
	bhtkxVXUjnKvQLCt0TmLuB3huDdYhXftKy3KqnYc4N62K1rU5PmQthRsKqnZPuEl
	Qp+2i4Y4W4dlK7TXaY+76rqN4y+celRxLLKMs4AEHvfz5ZT26MFukbnv1ge0r7CV
	NAYg7yLaIppLU63eZsOSxgACGX0UbZOyXrhogx7SsSQcvFw9r+UchToNqTkGxOfO
	wDogWBeXBEOkAN+jmXzRGiRUPKEJHoscrX8HZxKkg8f6USuetqJZXCjGcze/F6Ua
	fFJsrSr2/qULYfuc1U/w134bYecTdCIxy6/moYfmi/SIFamZsFS/OsnBZKxFqVy1
	zalbZg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1560-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:52:37 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2cabc2086so394649137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129556; x=1796734356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=W2BuEgkQv0hALDxQZ2hz666710Y7F9InAmo2vOBkDpW1cXPVM7hBzoSo8vLZAfSZST
         T9GPttN6IBLI6SNyqXVoCaqWsJnH8tVFaA7qz3m/7JmmvtUoyUWIrviF8O9TbU4X/e68
         JBtMCW6gktVTJms3iypVESWAdCHThpN2Anb7ZfOu1K0yB/4+2BQ8TjGVAuyqcYFLC1xg
         Bj+je/V8bVKBcpHwFi9d5aTsqJ2QVGQqEqnsl58hqDPhD6SC37g+qpZj47SxwV0j10F6
         D72yEYkIoqI8TV8j5nupWFA5j13elyOA6tEhDdZ4iw/2Pbt9IY/Z174cpQQbNoBMhCOR
         Agrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129556; x=1796734356;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=hWh5EYs6AmpvDa2kQUoH2Hg6zcPsiJOxL00DrAY2U7i0SZocBgUtPzlBd4i13NNnQ+
         7mdmwv/Vj70P6lANu6e4sZ8q1d/SgnsjpsCa33pyVoVLRCqlHlrCjYJJiCjasUSowLPG
         XqGx3bdgbNXZOI9rVXhvJKHSMFUCVO5/25aFDIEzG52Tli6yLBydRQKuUwhinpl35YhJ
         yBgEhHL+K7lIfPmeCwhNZSg1ke/rfzM4afc1rqyNhyiOiqLq22RPhApGk8kdUG48fzFj
         1zctCYUfsa3DsuVPu5juVkgUothFczhjX+XMMN7sbGvTYuI5gIX9QliLzrt2hnufyrZU
         FpVA==
X-Gm-Message-State: APuU4Z/bwppRzoKwNX4jmb27linNqRBjp8M1zOmaWt9e4OA3cIregkLz
	Ub1bl2rpAJjc4TDmJ8FPaI6kg+muZ5+apI6QSTyvFUoglO+L8UmZvJIyShxPaW6o6FP6kTRxef9
	ybSueWzXFaDH9T+SijQVUZjY0szVOknSkehNCZ6XkYpsT2pNEnqNyrHNKN7uXeQ1eR20x
X-Gm-Gg: AZFdTZd48wDSEjQVGzMMBB6cnpmTC4WIIEI82exchj+GPZ8U7qEgL5pbxzY1Sd5IOPA
	Q4IlAf7pCo98eUzZjDmdglpb5/K8NBpOZqEVatw6pQRnec/wsUtbxZZhzTMv8o9UZM7Yl7eo3Hi
	qC68UJO+dpIh823c8JKBf0foYMylgNsnhIsSZxaGh+YI/7VrIeGe2fidMcOd/Uwe1AR4l0gjF86
	Rt/jvVGLOaB3CgOFh566TeIWg4uQ50SwKtd9KvCY5JPT+PDH/KTr0TYqDF1FKjYv8bSd6T7NS3L
	QQvh+rr/43T//z//LD5+oXoHrjg1atx5qZmfDasz/KJE26lMQp5EQOr279gEj7okeC+QjQ6gITr
	pvjUKe16ngzT4fh/d8Rkah3RtsRC/DjU1xGPZ4Q3gJIBYOgtkvSVvIOt6hSGceuxregnrzA==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr35109502e0c.2.1796129556520;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr35109486e0c.2.1796129556029;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea31e4sm1264669766b.39.2026.12.01.04.52.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:35 -0800 (PST)
Message-ID: <5a9f6516-fcfa-4dd0-a810-5bd0d31a20a5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:33 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add
 DisplayPort audio DAI links
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: lypyfcNfxddfAUaBQV3j4ukWaADYCWtK
X-Proofpoint-GUID: lypyfcNfxddfAUaBQV3j4ukWaADYCWtK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX2+Z+N6L4ajUN
 vd8j8DrceNmGlGhQW8+S5hjdcOgCWdiTdChtIQ8/xy+t6wXUuqI24ce5N5KwJFLRJONe8XosFhV
 bkKycfg8cFCM68tiN4wDtmP6Z8pUsDLCF7feyhmp7iT4m0tKw2FuvW49hshWYCw0OwFFBkVQBEV
 v+fyN8/knwdHPru7Jk9ottdav7rzAZ89X+fnFoM5QKgNKdcyErys1stnX1muguxRP2GjRGJaSfo
 oVKOKXch1gpGqgZPkRzUeodo8+NeKpPBh8LyFWeufCrREjFaAXUzGfic5MhYtDebpTj6t1vD4F3
 2Gb4FbCMYSAHrwwmYGTDRl+Vx9EXfdU/e40yrL6Tp6KUMKH3o40LlNjtVEDmkhJPgk40dzC71we
 lt9EVhNmDe9I9IS7MJU5M2xk1qhr+Xi/bi9O3Ia0HRhv2lUdJZXqDesmuT0Pnrjm+f4BSOuZBVJ
 wugz6GoSwRJDUv5kGPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXzD6t9cqkO4Hu
 dl8eIk8oOmdd2LEtiMDY4TDQ+vh0s2BPkoVSnnmjr9h/U1/FPQ8DVu7LrNmEQIScQYfMx4smwzg
 kFV7OvWO1iRDC/pZuD++qizFr26ZYzU=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec315 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=aKY4WPG4Hn56_u6L_AsA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable DisplayPort0/1/2 playback DAIs on the ASUS Zenbook A16.  All
> three DP controllers are already enabled on this board.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> index ca035f10dc6c..70efda9ba2b2 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> @@ -343,6 +343,54 @@ platform {
>  				sound-dai = <&q6apm>;
>  			};
>  		};
> +
> +		displayport-0-dai-link {

Please keep the entries sorted

Konrad
