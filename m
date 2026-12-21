Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848802;
	b=CQYfcBGGcNAPUXXddAIVcwPJe5LwSNSDMIdXDOtYb95svbYzIe7RQn/5To6c5ob9pG2Q
	 9bfWGywFI2KZIA6eg6n7NjIntw48uZJo7pOrGCqU9YcDJQa2wc+sJs5OMFthElKak6nrR
	 VsMKiVgalLoDmlNcd0ZzndHHMFOfv6+MhPdk3Q9Z8ZaQxoxES/+ti4VRjPLnznd0rLnlP
	 IzGKF8fbBEtETq8Ow3dOlSgrQ4a1q/D2l7gXfD1RJT6s9HtnxB4zMVbg7NVLIz5c+DMnK
	 xPErgPrpXGgXQxhuR8ptrUvKOXmdi1N6USOCrGmS7yy8PMoHKRJ8Dx6W4xjUyC9Z0PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
	b=U0urwr49ip2LQsZykGrP7bPTd5ZibF69xJXMjF10gtJlrIWbuhNpKznSZ7/0jY7+wMAx
	 dvJj0t1e1kpa0WnWJPXlZtMVnPdwNBSLV8WtXFcGRN/a0oEMO4NR6z5mM8R63l3TS4hL2
	 m2HuAH1zf/UWu57raQcp9QP8zKcvmqVvCoBLS3b2w4mDr0+gwqByxjnZ6Nqr4KQNT3/98
	 yTsNDX17ShxIY95s/qtKkQ+Z6v6J3a0Q7tfZfwCsmg78PzXZ7ZnE+CNuT1dxX21vk4mWq
	 jwVi2EpWeXElFCxwSyC9Edi8akfUHwUVnQ7y2V6tuDWMXbQOB+vNgDmLim1X6sEhgmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dED6vbwu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsLSZqRM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1FD606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dED6vbwu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsLSZqRM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9oCuG2696864
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=; b=dED6vbwuQysv878o
	26f8dZg97mgaivbw36c0ir5ShgVbuOALlT5mJYoJ3kRqjw62Vgw3MLXu9wjH0bnu
	mXGWScnDvS2uQVYpoyB8MPcHW8IIYauIKPbOccTAotwGGAw9/H6P5kB6PvKyMzYG
	CObR+v5LxRGJjwQ3PICOWvqe1PVDnr60YlAdfbxxc/1xjT6iUoqpWwUHtciJMxa4
	1IOSJYMT/9v8kQOBgsJsp3nhYXbirrCn6MuX9oakzcY9voBkppIlw888WQtCheP3
	pv9G2MgphswS2hrupn5P4CQv4fziiZZennjbAYPzbH+SKTZmMD9BM/A61Fy2pnPP
	OCquDg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrt1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e8dbc494bso122664785a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848801; x=1798453601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
        b=FsLSZqRM7s31kGLnYMKqCfDZbw8b2FvWlDeLjiQhDsd91jcXoE1/cRzXR6otH8mk9C
         SbR0sMWuPtbsYrzcbioiVCqTmj2/pPZ3I5vJRjBNnxVhlL4OO0Mc8uTxLgCVr7N3Qbdv
         AIjEhTJNt+ntq8diZvK7soknNmr+3eZC+LtYxpJwCHPt4jwfKnB8mx33dSoikRFzO8qi
         M9CCiAB1RNeQ+r3TKAOJmw/xSyXutx+XbqaVwU43Ef29G9mIITciXmx2FJE/UuBiAAJ+
         dynta0qh13tyZNuiyrKX5QhdFpyZdvUtMNb7N2754kphq5eEm5AcEa4IzXoHElsoyiR8
         2SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848801; x=1798453601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
        b=E14djZ9tq+ZHV8bLuoJQiZI0YzXe5E3utVXroOXoKs5Ol/FGC50dPOIJozz+9gmqSz
         pZ1Y1n0LF88+qvow9y1oGH3YDGKMjdRjD6TPr7k/1pHEz3lyWU2Z8ORDi4eEubL8NaIp
         PskEAPsqDgoDy9EICiSYIbsmKQU7uZbgKaspksqkLyNogEbn4FCFkXecB2lyPNf98453
         TrnK8XBsM7r3GGINXXB39sl6CY1C/sgIuLjfYTZMKcYoDSEtEt2RG/Q05wbJeEmOaNWc
         P0433jclfTzNECRBPgm63Cyl4bFqAJXQmsDM462uaXWAI1FfzJmR6CDFKMqb5YTcxy8y
         PYuA==
X-Gm-Message-State: AB4q+uGU3w51dAZKkpzU+2XKhsQS51C2WfH/CY2HGWV5GREIusuXgFxJ
	mqsYZmdCqTTp4ott1O76KG+Zee90FUglcG5mcv/t6r9uK0Luy9Nt+OV/ItoISB/uKf8qjeWOI36
	0GmCIW5W9G+Zmb7F4BdgV+xuwO78jkXONpivOod31k4k6wa9HgYInGGIJ5zKPbvJAE66r
X-Gm-Gg: AZFdTZenFk3UrJBMYyLG5s7ep9C4Sc4DljsJ1jkAN4MjYWxqWdam07gPp7wbvPokpzc
	+tak7+BW/CU0WVD+5+ybLdMlCLCBxieL0bYG2MgVtrPdD/uITAJyc1zOr92HH09ck2rfgKPb09Y
	yKS+nUnbJAoZw7cIF3eHhB6OaWbKa2y6x4u3xoqs9imTH1LrD2+cesBcyqZAAcCPMgospK2b5R3
	MfjRV2J7O2YcE4WylKMR04M0RSdfiCk/t2uudOmyEQpDv93hM6i9qkuIliLp36YeVzsx3WwCtDB
	yNT0BTDOF5xVCMKzZ8Nn2FqJ9Vy9MuEZg3IOkLxZvZd9nCsGuHSQRVsDRo+V1a2JMrtgXlJMr6m
	pYXYaknEn98A1lpulrqxYipfwfeODPanH352Ygxy4pe6L0XV5CTeu1ABa3F5WhaNMvx4UU9yG4Q
	UxzsI9tQ==
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr122281641cf.0.1797848800890;
        Mon, 21 Dec 2026 02:26:40 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr122281251cf.0.1797848800370;
        Mon, 21 Dec 2026 02:26:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm200789a12.21.2026.12.21.02.26.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:38 -0800 (PST)
Message-ID: <bd8ff62f-3bf7-4506-9bd5-553f2b9693c5@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:36 +0100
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
Subject: Re: [PATCH DNM v2 9/9] arm64: dts: qcom: msm8996: drop the assigned
 PLL rates
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kaATtgqT0xq9RgJrsrxaafmrNcn1k_KE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX98zO1fm73a3X
 b43PhgP0d//tGxWBvtzEvriL+cwRgJKSKx/rWnHusOhix9JIIF+XhnbNHfG4F78QfjYd45xV6xj
 6EMMekAP0hYwewCOPrhRjRfXqrxvanU=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28fee1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=rWradBSKijr3mg8Xr78A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: kaATtgqT0xq9RgJrsrxaafmrNcn1k_KE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX2MYvgVtI5vZH
 2pfEWus4jPfg0lPcf46nDwxwD4+QfIpNcoyUz/r8pnJW4sdrRGnJ7CzM0dIjEr6IFkdkO3hL5oC
 TMbQjyxtPugo4ktCOYe1tit+tbwqZyucw8MB+wwFlCctSTbp/ULnpVY9edLOzaC4iZ4/y/ZE/3s
 U5bAyfQBhP2MCERrAeE29L6nJdh4w7VZxqQivljYTsRAdvOwYFA6irI82GdvVACeZThbJ8GP95u
 o7a7n66DbwzsecJpRtZsU0lPwCNcGUlZm9w3nzuVWOGpiFuYLu+93imD4u8MTpMPLzzK6OOVvr1
 jU1wLBMuuD15dv3iLypoRy/GMRgHP2RRSsmWYM0dkYbKA3hoVat/OsAp+tsgznrWL3zFpcRcd1v
 3V8ktN2QVrkH+jd1/jd0DNGwzP9eThvK1PsYSrkbpSe9Cg6vYI2mladO+2PkaAEtQ8ggSo4UF69
 HUJXZiS7L+l+zdQMmsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The MMCC driver programs its PLLs at probe now, at the rates the mmcc
> node assigns, and MMPLL1 is set up by the bootloader, so the
> assigned-clock-rates are no longer needed.
> 
> Not to be merged together with this series: the clock patch must land
> first, older kernels still depend on these assignments.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
