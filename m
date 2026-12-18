Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583811;
	b=MA8JspUjZr3up8LF4KXkIVLcJoumgyA/7ZeUPyDZw5NkOC834Y/+TIZxRscVOSbgfd7i
	 9sHOR0kuEDZXfM9a43a3i/oveJiGf3jkuXMPwXJ8yCsPIykZZgAajmzczUDcws47HV9IE
	 yiD9FmkyR3NjUMdDCwRui8cve6T7DWwIdRfJf9jxPIPi9LJVndFW4f1Pp6HfjQcG7CD4m
	 1xlL7dPun1azuVjZzPLsEmVhe83Vels7ffg9RtluZL7//1zqwdfrECK7OT8uQkpvMWM0x
	 G6nVulSYw3ocGKYNOj93hxJEGtBJGXgxvfdKYOExzcMit2JtpZjVt2cHj0IMWm8G57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HDL3SIsfgUaK/MK011VJBUSTevNXXVx4OpQpeWahcj0=;
	b=dJtW6DI2PVrfYF2zWlFu2h/l/jzx+AU0HslAiNtp0YS0JXeXNUGTmlFfekczi9Jky3Ps
	 12ukQ+zUKibe3I7/kdW+wP0Lgln3gXi8SBvntxFVcE7W71tbgXhQYE/dUXBFMe9DI0sWe
	 DnZdFEYNFhkZWCALp+WMlTO2s5pG/O6/AgEZHDvboco4LVnUTbI3yUH6L5L8zL8NsIK58
	 bryBvb5Eji6SFWuksWVfyU0geaPKr2+81NtwRVFF0Cnlb1H84dtXFh3tI9VWPI7pgNy7+
	 5GKrfOEI/PmgILWMqByOMQmjMg+KJAP9nb/ok9hCURs2rcy8CoIzcNM5/TAaSe4/WJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHvfQX+5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhxe3g9v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AF9606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AF9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHvfQX+5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhxe3g9v
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QMqS482421
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HDL3SIsfgUaK/MK011VJBUST
	evNXXVx4OpQpeWahcj0=; b=hHvfQX+5G03B2n7gm6cMaTE40mb4atMsWiXuqiD7
	fzYdo1Hl3TVixYD+Ail/onnk3m9pOVDcCx8UIotCQy+j83wQ4GP827BDzGJ5uMbo
	8+n5GRNt2tp5IGTk915ObzX6lDR1czByMoVLw4eXxIwAYgD+EVoECOF/Ran/pezL
	bJ+J3RO8P73ilP4WMeaIsL2yNrtcMOg9TzbqI1UKdEWtXM54mJwC5HmHOucKAgmT
	a6pu03Xy8uNEcmJkiprHf23EqxtbTogzKboM5UwgdV4xI1JvLCQe/VB4mBR6J0+u
	pJtAul45mc/Q3iDtyd1KJgwZ6vQ8VXieHuuHqORgHGPZ6Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hatgs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:50:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b0b5cdadfso140665485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583809; x=1798188609; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HDL3SIsfgUaK/MK011VJBUSTevNXXVx4OpQpeWahcj0=;
        b=bhxe3g9vmnMNuJeoO7BfVFY3lEH/3l7oXIQatTN6V5X25xqIzj3XqZf2n11xxULAje
         C2y2UZF9yUox0qdPKvsxI9OdnlYGydjWOLaUi3fT8dcvNXgZ2OIPLWu0j291LOVnJY7K
         /VadOgOcy4YGPJh9cwB52fssxknRk9NMa9S3zLGwwcwLo0AtapqRiGUCGkcD7z53ycYz
         ntf9wACOhByOiGMx4ihiX0zXIDzbQniwuKbIeqVE3OvvsqTvOHqcm/ssvv0kmPzKIpx4
         biw2eY0IW61KF97I5YhY+/ci5rYUiPrTIO3nTAAb5OpcwEcXhk7hFulTlgWk638opKl4
         SFIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583809; x=1798188609;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDL3SIsfgUaK/MK011VJBUSTevNXXVx4OpQpeWahcj0=;
        b=Y37yxzkFEGyHyok9CX1bpxNcP7RExZeH4XyzYr3L5CIsIjqKek1vy7xcUK+AZ41HG1
         y52xzjwsd1he82cAVMpDE51g0Msblhc6bsS/XYOq93czb16zM5hFnn2eaJXTBEvN42N1
         vHBz5UNhK5U0zoqKy+JtyMBVS/4GNP+/6Xc6du7w/LACVktVkRaotKCw0D88o/3u4aix
         XyCwaYYTZ4f6NPPhO/b8hi5+fuiCbOMWLfUS+H63AGGRXEw6xAp7GJgXvqsGojMLSFjs
         jI1mGilwGxiRK3SEKdVgvwc5ydIbC51q7e+yuSKuusiIYA9JmOfWUbGzdK4Xq4tihLF2
         p/KA==
X-Forwarded-Encrypted: i=1; AL+hErG/GFolWTRvXD93yd7JQuABOLh/Wc+dlcUDclZjSxIGVTMi7NkMwVTnzvMB0sSnHJjr1oQCnzxCdLywDfGl@vger.kernel.org
X-Gm-Message-State: AB4q+uGqBeM9s343IEhh3kZlUgiHc06xBA3DTJteIavHbVq3Pgk7rerx
	jNKgntZfC8K7EnJsywKdZ7If9E3kRH7SDQruLFy8BRglRqPPCQNrK1ZLWQTcklokLsC8luKBRj5
	NsNuEkMQLS3q0cB4JTjdWeD4BwCBWbo5QooxBe9wrl+Sbb/D6iZuKz9TFp9GiKZaxytz08Ltof1
	8w
X-Gm-Gg: AZFdTZfm6aHMrMSNKcx20m8mAqODs62SWEv2wTHoRRJIJZKP/stZecIADWr8zNpUNNo
	Fi0464JHa/++XxjVVw8QzTUMJ3xJqYSMV2MsNF5Y5RKvWgxZUBMX0hJt2huCyz/nXP6771bZUj6
	0yD6rt0f16Mpnr4eV/mNisOMDaWj2aM2s/XBAq2IkMUPPWUzIxYcQzq4UUfkytCnbLMfLJmxPjB
	SMGdGIzln2NvOdn9hzeD8HJPyCkUvREyMNG8pPm+rggIiZTNeGtYXL0pdgSMpSitSHRjrPJ45wV
	bqAOT3YQNTkk7+8yD1mwHEVyXXTXmadglY9t4BMx7CHLPCcpjI+qdc/98c29lD+UOjozTHzEET6
	OgS0QOIlDKUuwFaiWDK18drO3GLkqSSDBuOiBhaqyFItBYdmKdkwQivvQHhzSaNp3Y+ZgF167fo
	Q=
X-Received: by 2002:a05:620a:1322:b0:94d:7be:e76 with SMTP id af79cd13be357-94e6a76041dmr1089929785a.2.1797583809159;
        Fri, 18 Dec 2026 00:50:09 -0800 (PST)
X-Received: by 2002:a05:620a:1322:b0:94d:7be:e76 with SMTP id af79cd13be357-94e6a76041dmr1089926985a.2.1797583808608;
        Fri, 18 Dec 2026 00:50:08 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm223744455e9.7.2026.12.18.00.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:50:07 -0800 (PST)
Date: Fri, 18 Dec 2026 10:50:06 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: rpmh-rsc: trace the data returned by read
 requests
Message-ID: <4v6tiz5jl6y2nxnfrctf7s7qkanqafwmquocoxwrijxlusb72d@drknjwa5gzpm>
References: <20261217-fix-rpmh-trace-v1-1-b112676fdf08@oss.qualcomm.com>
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
In-Reply-To: <20261217-fix-rpmh-trace-v1-1-b112676fdf08@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX1MQhBNvFJLMw
 Q9yphnSdS4jBZp5AV8Cv1FCAZuRoeDSg3joV9L8t4Iaw0CdNd43cOrxLVXm0vMi7+j3fzb3DGPo
 4fVm/JDoeJFMOovEM8WW+kLCes8ylOtaNlWLUcKvsfUybXcItmvJoNZITRaXqBAWn5U/N45Q/Xc
 0bNkC3YORUsVTCw4mysoP3a/BDpd8vpsP37p/XtCBKmlvH1jz+kJBZRK6kf7dPIQ7vSb0kB3PEX
 fHvvZZbP+324yz551Ge/b87TkCBjwUQq6ptKCz/EDY5vd4xLS/exKVAZ1uGdfBdOs3eb+uU7fPi
 Gbn4V0npCxbRyrQdBunInq0Ip3ccTBqs1mL6eWaV7uLRbeU22mCfrA6OGT0owsOUIxiy/qoQxDO
 uiJgpILcDxTWMrpcDGNCnwLeOqvJ3byqwjJM+kt0pGkqMH7jRcqt5f08Knel1XH2ybZklFiisxh
 7LRQli0LZF4PCURTREw==
X-Proofpoint-ORIG-GUID: BMf1f6IY9g_Fn-rrLql19p5fwx1O570k
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f3c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=4VzG22RUlnnFqr8P_aQA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX+yIybVR79Iyz
 ypAMhyZOZskgKk9mPn+/PFUJ5+wHhuPuKxf27z83oERfYm+kDvEFBGS5/bR2xy1QXNZm68tlsvr
 tn9A/TvS0jLgu8jIEBH38GOzqat9xbg=
X-Proofpoint-GUID: BMf1f6IY9g_Fn-rrLql19p5fwx1O570k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034

On 26-12-17 05:23:12, Dmitry Baryshkov wrote:
> The rpmh_tx_done event is emitted before the response is copied from
> the TCS. For a read request it reports the data field of the request,
> which is always zero, rather than the value returned by the hardware.
> 
> Read the response before emitting the event.
> 
> Fixes: edbafe65eef2 ("soc: qcom: rpmh: Add support to read back resource settings")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
