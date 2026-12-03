Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308448;
	b=ClTqK666ilUOd1gqJ9Kj7b8wUL9ejs+kO39V/OMSbZbuv9I7IAQBlo2N3L8jZuLcDaLn
	 eAmDhsI4pCnwGlUG+vMQlWWcJlYiI0qAtWHyyuzX+aMMicrhKK5btght6Vz7ILtvRteUK
	 zgrvQC8crCtXQLIm1FS8tg6iQj0+TUuysRhdJvgS18xBgo38niisQYUEItqp523uEbOS2
	 8iqHya4cbCLfKlXh9qh7Ej5U6oypzHWiNOlsDBgT8fS6OyM5E4wDnAs6FxbP++S6XITwH
	 yBNHktJgZYT9/sqVjVJ8xY8Bl528aRrsXxaBa7KNJnAVtIfdi7PTJ8Gc+4zY0HZrpug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
	b=tSfiOyg/SbgIu3VZ8CJ+WKNls78c5YCPRzCQCGt/DwaoN23Pzd4EkRDU6v1Fwfgzj5G+
	 hFBIE6e187gbTR45MxJ203XXNAMilKvc67ZCgb7GsQT0B95hL1jbzkyWeIAzuNpXJqQ2t
	 S0gkDrWaBGm43d5nX2NBiXd6As4/pSaFaXLNx7dOmUbyhi5IhlNCcXHYChXBTU/qwrLsV
	 3xoHMPqXb+W1dwUhtEHMeMt8MNB2nJrSMJq6hiMH8vluSUjX3S4xgMZMpP199PXwEWYAe
	 PO2qIO5HYsADXkNIyfg6HvTlpcbHTxqH2HiAanVTyltDDT629iN1JVdLr3k4FrRXL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jglHm0Ut;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5xSGOHg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67421606A330
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67421606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jglHm0Ut;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5xSGOHg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY391783951
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=uepZO9qhq4m7oHBlerZAg+mU
	A6x2kV7LS68XhZhS2pk=; b=jglHm0UtPBr6JP8fAtA3oXKfay9y4aRVq6B3QpdV
	OeM8cQfSUgr0oinq4eDQkXi6HY7Jrmzc1cfoGRQ3QfAmbZ1i9QlHWjo5ym1lqH/r
	12pC/Bq/JShw8a+i98fuJMxBv+jYEkZVPRBpcw52r/m0eaMXVsRGPf+Zv4Qvo7px
	ne6EnnhNp9HiTjxPtCsAR2gYF/5ZtTE9dwmzfPF/rWVLqo/7gVjy+o044OQMxqaf
	E2eqIo8VgiDbDK13Q6J0kGLMexSsyU5JCMcau1g0BP7rTMyXS/lKn/acb7gTY+k/
	5dQNc5ulsJz5vPr6l+hR/B3yGVfwrmrny9Wd2dEwTRF9Ag==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cns2ys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:34:07 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3b74c495dso224558837b3.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308447; x=1796913247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
        b=P5xSGOHgYz3asS2BV5puPrVOBT3xaIgzD+85jizJ0gktx5I2kSvkUZ8Zmo6+2JmXcK
         rHvVpknew35TbPux0aw++DQDVTmAWES07rI/vIsl5ooQHucXN5yRnnPo6rLgQyzbYXMk
         ZVYIzrAtZc1S4XrQqH4+rL7BEaikqoFa/pzmgN2kRT0lWj11P4AzVtl0P81YVY50HQ9g
         s4X5uh0SzeVYO1RDXq88tVBQ3/Y/g+gF9XfX365Ryjg8WxahHJXyYqIdG0yL7BoivawR
         2BwSsFOsTyEH+VgX66E1uaI1gucf3HJfu1oeEHT/Z7+2gvQR/HkWf3YRBOCJqVTq5JCy
         apLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308447; x=1796913247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uepZO9qhq4m7oHBlerZAg+mUA6x2kV7LS68XhZhS2pk=;
        b=kHWMxFw0/a8/EglJVrXRAGSuXc0uvbvU5JyOl86Zz/Czvdmi207xOcw/f3X7PiD/cQ
         PVkUkPCB4GUayOKmg7rbLQCPsmn9IH5/2KP5ZNVlDmxdoUquSEtv4+iHXDUDZlH7cIAd
         5Lq2z3hXJPbjrLhCS2nejaxlDneetYPeY1xusjzjTE38GOxI043LhnvWqSep7NySesCb
         zgWn7tjdlYm9QkcftYrrDr5NDmJjIyslfMxNOvFowVKw1Y/z6ht1QPN2PcjynfyNOduu
         i2weXX4uJLd8wesfBD/xcqjwyBkGe61e7RR1Z85zw3M+77rhN0MUFfxqARsbg8jLlY63
         VnDQ==
X-Forwarded-Encrypted: i=1; AL+hErFZwzT7nd4fmFdA1b887tLKfHaJGmVJ6HZCWd0UUNens1ccPNHjv6RiMj6+aZQY41bMQMoM5WAuWJkEOoA5@vger.kernel.org
X-Gm-Message-State: APuU4Z+DSJIB9NIueMQYQaQqlV16IJvF/X3UxsHZI3ngS/xOiEVRfUHk
	ppCWzuYzLHglSSXCnlyDp9jJyBeeb/oeyUb+rHvNBRKSvQrCjV4Pp0Bx0Sq2zstNZtDUoAchisR
	96Z+ZYZDXeNb1QjvVEdCV6vLqwsjackE3EfgAjsfd51S+XcBcRYx7uwYJfZHrWFQdkDDi
X-Gm-Gg: AZFdTZfed265Xr/X+MvsmNNdeOd4FtReOh3GQO3P/v6RbSxz7jwzaiscgWIBH3A5/5f
	fxmG6nbZiZTbJ/5+czc1MZS4BVAVUygVnqmLE4gFxhllwefZGw5MvMDU6RuDM2UKOgdBZydjnxm
	EnHekkMrl6dHHqkAgiySLXyZItb3zrG5OedOCWPihad0sVs+y2R2KH6N43wlwlesrwJffWJ75ny
	D093KiSvDsqFBFuTvEMBgE2VgGJz+W2PEfZZVg/8FVHvPP8ZX8fL3hbtf8laDs9r/2kis72Ucap
	lyh78m+1U+4sMheZVd6qp9jqPbKmVjYyh/sf71KABTHeoFtWaXE1YRjgL0OSzHfaEZuEMoQaQoC
	rYlcTN771yS1vhyAk1OkpMtTrF2Rq912NX1365+0QqDoh+i+LrGsvaFj6Nyvpp08=
X-Received: by 2002:a05:690c:6e0b:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b5f6bcd7a7mr9626047b3.51.1796308446695;
        Thu, 03 Dec 2026 06:34:06 -0800 (PST)
X-Received: by 2002:a05:690c:6e0b:b0:8b5:f6bc:d6f8 with SMTP id 00721157ae682-8b5f6bcd7a7mr9625817b3.51.1796308446057;
        Thu, 03 Dec 2026 06:34:06 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm90101027f8f.39.2026.12.03.06.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:34:05 -0800 (PST)
Date: Thu, 3 Dec 2026 16:33:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
Message-ID: <tcdn7twf5oyoq6iee7nlra5caucvs3evdeh6hzsrjnmubb2yr7@e6khc4cq52ol>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: O--oMrcvVbe5ZhkuG7roeRV3_68l8d9_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX4jU3CsGp62n+
 u7iPBDswnWr3pZQ8kOzFt1nMtOtHYCBS14vqWfdFJ/8hi1KJ8GYqA5TU69eYIu92N1LLrocPXzW
 c6uhgUv9NQWF/wYUHvSxgmmKJpOaujQ=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b117ddf cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=8J9WDd655L4JG9hY7V4A:9 a=CjuIK1q_8ugA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX9eHt6dTHvNeR
 NmfZauQ9tFc5TDTxQARONqf4aszJdAPa6I+X7Xc5yIESki+1vrT8ONwM2/b93a8/8oTDZL62ziP
 5WWFfs8YMCyIEW7ZmsXUvlnFD2tairPLWbM9EShqW9X7YteIDF28o1Gt3V6yRRlByAYoIOD/qD6
 Btjv+G2i5AEI6yhLNUhcjSqq+iCzYXE4VI1+xeWtfm8xniYN2feEQS3OCFb/8J7CyiYNqgz6pQ9
 6SZjxINq8WKjA9k1QqW4sLNtRhN/YwHml3lGxlPORYL2CfNoIg4Z4Zi6ICoOI3KPa3WsKN3F/z9
 FqpmVu457n0UtEZSt3Rrvp5fX3UTX6uKHqlezdchy6cblaE40c3QhpkR7qzvegw3DoKvozyeOx1
 7JSvVAkD26QefGBdwGNqW52nFUP3GkgzhWaxIn4pYQiwtClzvoXrxZEdYae3JcB4xPGipYeSxnq
 4R25XbgkgZdhmgL/ebg==
X-Proofpoint-GUID: O--oMrcvVbe5ZhkuG7roeRV3_68l8d9_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-27 12:41:35, Bartosz Golaszewski wrote:
> Add the RPMh clocks present on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
