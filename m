Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251920;
	b=yHKH5WRMSYu/3uNRQogk4uMeuKWZYY9zggyCd/nFYSBMDRs7521vtMK8qfzu66eQbSMX
	 Qu2rkXbaBPNx1faoFcq3kEy8ODLIXwgR0hPKyGAWDZnD0gA6qrqJTSFaPnXmJDCrf1RSC
	 d1DcswdQWQXpN7AAShhyyU0GD28NLsw0AKUytuhhy0eWqLSkGL0qMwOmd4a6jyBwvqwEN
	 uI00fn10C1q74VsTwsJDgZniCQSiOFp2rcjVHhBG1lo0chTRXran2qDaTF/vyB++a+GBq
	 p7Je4/Y9b+22rP0nLZJf7SMi4ncbET/atNOWsjjNT88kxlG/JzUvEjwZ8JWs9p3GgnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
	b=NAimk0UzTuHeSH8FDpjblWk8maALjfZnpyuZFFp9qZuZdAm6tqYZDy2Jy4pbPxWCygFw
	 lqTdXMXdfcCBxUBujDp7iznuA+F7sXJbYdB+w8heSeyS2Ed4wbaDaVo/OeOwiLiVOe6ox
	 GxLmr2aR7fEnALxenuJy7EapnOMZxNwIaRq8P4/Rnpg388WhyXXzHEIFd5hyQkYU+EJkg
	 GKsTcl3ymy/8JFt38IVRBHvLm1uUdmAVL02NgMZwcr1KsruH71YJTTAhTQfdRNVsQr/x0
	 Ni+T4iTSD+NUudYc3WyHYSOaXQw0XGTICJTmFf4aKHaQWUhWyP++OGqpewCutOy5MIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOp5JdQd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWTyd04Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE346606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE346606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOp5JdQd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWTyd04Y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEBd1586977
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qG4OhIjCcmC5/N5LG2Qbredj
	VOJO+v8oDYG7FEV2p14=; b=XOp5JdQd3sQPOUuDtJI0WLWy8lF5G0F9gpvLNUP/
	BRezGCdGLZbZhk7ujoWS5jZkWbMAXAgRzvumtgFFglIfHZzOo2NLuqVbRJLTcpEq
	3ly+q3akJQgfUXEL/z1VePbdMscay5SuK84rqccozMvZs4Hf5T0KEP8eEHX0xHdt
	tiGHZJ45kncfVizrujNGczP6uewqFa+WMmAG4hKT5YMeqRS2bMvTfXkeT5gqdky3
	V+XniceLSMTm+LIp+zsgK9MHzViuMK7dQid5PN4R7OCdxiDYH2wC8eThFilGz4jC
	M1NJkVkK0bt5f1VPE3ZztIvw7qME5hTrArd5LVZ2TNm9Tw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988j11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so101108131cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251918; x=1797856718; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
        b=bWTyd04YPc5FiNes6x7pRaqMN3mbey/eyaKILzIecVbCVK121wSo2j7I6EVKGV1vFv
         xnQ70r9dmwyR4mpXXq1NeMrPVwKwu1HgPiNrnxpFi1GrcCNQuALBJ4D7i/PYiXz9ru6Z
         rIlKAP+aTfsInRCJ6NRD8I/VKiGSAbF0DxBdo8/z+SMDoVbxvcl1zODfVqfS7g011wIy
         TmZnaGnURS/2ywymWN/+GBz40p16IvnxC3fY4Cp05+MVIs6HQgajPzdDRqg1GneeTI5T
         xhtD0z1eoYldRGgNvOQxabWDJ2uRRLbzifn8WW2eUiKYzJgawrQiPJjsaS9hb9OZ2g45
         d1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251918; x=1797856718;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qG4OhIjCcmC5/N5LG2QbredjVOJO+v8oDYG7FEV2p14=;
        b=2AlcWE4jzGRXpZDgmCZo76qwnQ8BJytZkWXyQZG9Yi11xPb6FPbHBNUv4PFzOGlEJn
         uricWeBGQehESo916kOywy3KZ5w2NIfHUHpYBudpQpXxJJCwfhzBY1gkG31ZUSXPvDUW
         ygYoHR1X8ZbEcT0Z1r6lIo+wjRs7/lj/vkkvP2uKumiEvFPwNCGdCxin/f+mwbKCG3sg
         t9r+KNc9sccmTA25Ey975SnfIETpemqNIzAY/I7quX5nBFvszY6b609U4caKdHUMRZ4T
         h16L7sVS71dtU59BAtRq2N5PPyFvFb3fAei+NmNZsbQzi5UoViLz1oHa7NN1glYU61BO
         G18Q==
X-Forwarded-Encrypted: i=1; AL+hErHnBqp3DhAuldMb2IlyIO2FRKQE6VSnPVNwfDcXQJa2N/cRk1TL9RzfDuBMWq9JPoNCIZsqv1GJd9iTmZFr@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Q5ZBa7E7zQcTOlNqlFDiIAy3YBQQpw2F7E4E+yKzOYtDbwjt
	neLojAy3TqCljlHEJXqHEkCcs2mEvfqJszjlPSj3X4n7fXW7zOZW7ddOCaw31QpEIqDX9WQ5sah
	MBTaje5yrbkcbw57aGgupffEPbmcjLtshK04pNKsrAdbU3XxYLpYC/axGWZRTt2Wghx3x
X-Gm-Gg: AZFdTZfDkKCXu4zyGN8izde6LjurUvPlyViPyXtfzUE+26csISm6v7pFdvQL047JlXj
	SpAgyXHzRvFmfzmCXhDwMLl9adkDVH+xPjTNIwczgronCAko6eKC5c0ccUdrpdxVnacjn0zwzJz
	XefTQ44hRegZqyfp+uyS3HZGOhSYIAWF7Ns1QBSQuKBPr3G6NkyPfLv9O5GwTdbkA20PkgTJp6d
	plLzV1troV8FcutblUmq8KymLzA/Su5w5H3pSqmI1H0kFnST7BqC1bKz0edbmYJdhiOXRUhmJEG
	D58GLeSo9XAPIimNWMWMjskqWRrtZ8cK2v2lHGDAsX5RlSbn6i3/ysRaxu//XZwZ5Qq+raOI9TH
	66CHzfGf9TmGs/6y2yYRPnfyO8MUY/uq2ftlWAMOfoxYLuqwGYXBAFT3zBORWCe+efJ4wZ1/q
X-Received: by 2002:ac8:5716:0:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5601f7b748emr63522141cf.57.1797251917763;
        Mon, 14 Dec 2026 04:38:37 -0800 (PST)
X-Received: by 2002:ac8:5716:0:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5601f7b748emr63521811cf.57.1797251917217;
        Mon, 14 Dec 2026 04:38:37 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b8631sm169385066b.61.2026.12.14.04.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:36 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:34 +0200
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
Subject: Re: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <igwrabmk2np3wf6ev5cc5wiki43q725fpuz7xgoyrzvoy3s45c@tph5kcpolraa>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fe34e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: _ok2uLCuhoJOR3KMAkUM76Lh7U20KY5R
X-Proofpoint-ORIG-GUID: _ok2uLCuhoJOR3KMAkUM76Lh7U20KY5R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX66fAXzBJGz4f
 z/ZY+jwhYipwmm+/BCSAdJMr5i1X6wQEd1zuhONhrHNXPn7cb2zDlHe+1OQMXFblv/QWaFFReRF
 DtPqZ+pKkBufCyevhhHMPTaC9/H3MRWnXit/XUE5HZlQYj4LYzWFzMVIJAZWYOSJbmExQASZIzf
 DktU2Aj9iUv7RcgIPjuVLc6zBblTscYR8caB030z45Bq4uScUz8Di7rN9Dvfd9iL5z+J1sSLOwm
 bv5SZDco//WcZGwylIxJbBWhgNpzaWHephBvnCh03T9vsHDNJkjgsscJzdZ0zemgdfR925HS/WF
 X8zFyu8OTAGJ6GkGmzqn3YdEbXoAbCC2oD8281CsWojxT/MKEtwdMZQ1fHAuGO/XpSU0cen7/X5
 ezPteYR+OzHi7TYeSA5mSyvDir23UWz/Tq+dJDM4jMioQngSol1ewsMlBXwiws2srcfa3XnCeWG
 gGk5sYI85/hdtmXpyvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX9YH3M8ygdwVC
 xM41PGCXSe1CQUv16AWazhIX2y8Vd7Ggh2nhzIGiufMJitO1DACNDOBsLcilPf3bThLY6U0onnZ
 zT4V5YFPTl909u0yA10pJQeVRd0EQnA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:40, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
