Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251807;
	b=F9/RjBBE+KcNHPN2is7GfPi7VlW00aUso8kxanO53Za89cr2PkSN9P1SYravzYKa5/2V
	 CN6PU1pEnoh6yiDp+JDRVXFSrbdxnrJhakUlO4LAd2OB0alqJOsWZmnvVpy5V+OiUtoDO
	 /A724DsmbqI2HEu9m8yHVtDsApV33WFzWk6BEUyz4y+Ql/zUcYRP3IAK4FOuDHvW4CTWj
	 uZZtjFFnQju3sSaBbiXb9O6CzCIHbFQ4VZazKExInV52owOIxP5VRn+HK9l0UqzuGiWQS
	 2LTMQlF9lg0+2+HGeA2dLrr74JK12nlK989Q0SmutBhETlBI3UslZCb0bUfIarOpBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
	b=I6U79iATOLai85k+Tf2+qH7nhjhWzyTRU8yN1N3cm3y+nide+lFkY93wgwO+ZljNZWE+
	 MxWBaXwXZZv1DR0wbeKphQwXWyqu4ontw+dkuM1fULLokiqErEArMqtsdK2jhZS9mOHB+
	 q4VRmQg+JoNB2mXaN4OyemwQkBkarafc2TNJi9nSIwCS/ntWz4IrRw//9nBnhfWXSuitO
	 TBQ8YGuonLOXLjv/l0oP+Q1/5hb3+/rMnf0U5Jjl16G4tf67MwrZ0May0bcXNfoPs8e9L
	 jMQlelXbmcxTZStYjohoS4WsCuFMNiIqp73yTOPcGo9ujZHNHcFYXvRZiF7sl2+sobg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=amWY00JN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEgLtyvJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D68606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D68606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=amWY00JN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEgLtyvJ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHGZF1994965
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpVgEGmV+hQ1jXpagzienlHG
	bys8ohagNIpp0WRSdFs=; b=amWY00JN23+zWMZswYHYW42k6Mi8o7d8ZDP5c9zU
	yeZlu5vPJIGGGsMMc2plmUXocAdT0bVUwS807gH5R9cCJ+SP6tZeLxdGsEOAYPlj
	QSl2ijZ5D/UKa/9vQtcRds7ZwruGV3wUFpuhCJ2lgct0HvCbone7PyONcJ0q5Oj7
	P7Pw6hClJb51USOAS6VLHRqTbmIf/EEW6e8n2JvLCw2B4y0TolvWgG+3iyHp1J1E
	It1KSdzBBGV+3qFUXU4B1pXOiZlPz5trdxSMX/2ZCbYA3ADgwmnKBCfyFV4piVju
	n/LoYp6Ylm/KIm1YmXs18VTZWKrX7m05/MKaZPgK0IqCHg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw10b2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:36:46 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc48fbca26so410387137.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251806; x=1797856606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
        b=kEgLtyvJFjlxME/7FyPUPWUEttyTRBTwXsAmyehlKWhBLOEwKfMADl/2mYFH8MhfsJ
         1p+6VhG5fse06xDvoVdihDA8kSRR/+p2REB9GZx9f7hPq8gLmQcVKSdYlfzxa/LTgaNr
         G4kcgoMBafZOXHfeJLItHsbVL/pwiCRrkOhUAAuu0H2U93dcpmZBiWstMCVdDhZtKRtS
         zIQOgxtIQsxsKX261T+ZI/RHWrBG16xMqkdfK3xlVZupeKIFiWFcHGEE/UteA5KI83zk
         KwHqKz/1/aevUAc+GigNE8nKktgpd+nzUcK7RT34Q7GVuvCC+Kv8XYJI8cdlCT8265Oe
         jYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251806; x=1797856606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
        b=Hlg/Z/Z+kUh8em1EYDC5Qr1nYZimj/Fe4yX3ghBqOZNUZHTZWirvboTaMi35tLmbI6
         5f3gpU8CVuvSM+SXYErnzzfxt+HNwueinoww5O8uwGKPZyOTrNmeExEtC+vHa6Po4sjo
         GvzjyhabpShwJLIm2mfoPAfFxM78OcFE8Hssqg3ffRUoobLjD/jsD9i3EAiIqmqhoYb0
         72xLFGZ/ecEMTNDWYu5FN6ca0BOZjxuV4T6Lx1S4yOlAyTDCjgqNt3mfNar1LRitCRWa
         5//HdTpnlatxELOSC1UU7s2DP/ZCim0PGyAZQJcylTp0q4YY6QtHLMXQTTAlYdQgHdGt
         dakw==
X-Forwarded-Encrypted: i=1; AL+hErHnJqbTRfj0qV041e12Bq8GwE7kF81qTjqsbYxPE0zPXJR7FrgsCL7utAOqhK4oVLP/avKBX7DF/nLH0DIE@vger.kernel.org
X-Gm-Message-State: AB4q+uEsnhfOjhVLrf52q5JnZkAPd16/WN38riElZpWAfEN87LM+sWbE
	JS2Gb6PlJWaTkeK6OR077qf3TRJu9GfEM8EwFKaVdEZfqqxpb6Ya/U5x0DxOJTOgzJmfHFHYgKt
	hvP60na8aUYoIQvN9Wlbzv9CGNMQW2r+y5O9ZY75+5eNSYux6MfbnIgxvyeXVpFG+uSsw
X-Gm-Gg: AZFdTZcJ5GpJ/MAEiDZCOVfzmx9JLwzsUGvpJdUM260K5O0eaiMw4qFxWAq0O8Mq1Id
	/j0vj6cOe31ybOKpKjAieLMEaG3sUH1aeXPH4r/BmOZvTsB+nhxK896K/YId6H63GzxgImGF6zm
	+JDUHEbD8bYcmZM8V1xbb1avdVJG9ncMbhpWSkiEXbjcdAOV83/tegdKsg7zYiqsjJuDjPExyUT
	gGBP43URyaYPcC0f6MN4jJi3VWsWDypHUeXC8xaCl8CeSoeGDOr6i5xg1twr4NIHuMV67TfcXbb
	alpOB1MzAWfs6wuoopM9y0adIh23CoD8HDQtU6JK0fG/SZVBRw9PTLLKEMU0vPA266j93E3e0kC
	gLdx1cID3pw9MUz/jDUDP8yfrdD9edKcj0b93aNaKN/80zJs+9Ey4qeKPu4l+7PRr+pUMyyA1
X-Received: by 2002:a05:6102:8091:b0:7c3:a6f0:99cb with SMTP id ada2fe7eead31-7db8e1e224amr2809152137.33.1797251805484;
        Mon, 14 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a05:6102:8091:b0:7c3:a6f0:99cb with SMTP id ada2fe7eead31-7db8e1e224amr2809141137.33.1797251804808;
        Mon, 14 Dec 2026 04:36:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d263df2sm10198603f8f.53.2026.12.14.04.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:43 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <pfrrc4lrikkfdhgsigpa3sm6m3c5dhgkwuqdl5thyw4wf2ob3w@pdwr46vh42z6>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: dSlEdxOP0W0qTgiGAW1Hv51w_6RzQogC
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fe2de cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: dSlEdxOP0W0qTgiGAW1Hv51w_6RzQogC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXz0yLQA00LlR4
 ShyzfkaaIvhVgl1JAKcJ6E4Xc8t2uT+i0t+4qRKu3jv95Lm2+xQ8n3GTDUZRY/hik8mplb78h52
 1IA+HXC5GIg8z3ihMEXDkXjLTg+snMs/oRhG4Q5TYFQK14jkcZn7ESE1QuNZKP83OkEz8FRe9J7
 QcM38yJH2KBmoqn4h1e42lJwbF4Gi8eP6efGQ/Y14Yzex+f2N3NpEn7I8GFIrJyw6QuBm0R3Bs9
 ITL2wUZvnLM9c0aKzexiiSFJ3R3DTYhWo3WaXg/m9HWlRIlOnWb38jphZ84hXQyDRg1hwdNW1zn
 gCAsvlBPhmYK2aBVSR0oCQtxxZJBPNIj9RGuuOeMwqezD3Rd4y83qKxjEXi68wfkPTD8JK0LQEg
 3iValhyn4YWtv983Kmiu0/OAgeK7ZBreZ60VBNEXhvhdyiUp6ZSjxRnr6EQGLHBTvtALaaALmeQ
 h4zu73KcycW0bOt2prQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXwSkygkoZeH7C
 rsanQwIcG22+mZqxv7/mJ3811HrO5XiokJrPrIE9Xig1uil0CxcNELn3UZGbS+rookzTCaZYrUH
 HEfQUJD8TzhppgT6Lyy37G1hnju3wSw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:33, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
