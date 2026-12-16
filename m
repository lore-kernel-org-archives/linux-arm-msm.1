Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430948;
	b=VTpxMQ+3VPf2NJXLvfP/hn1+j+bQf2E69KW8KkRabDf1jtKqPs1Ms6le00ygKuxwjH2f
	 HufqfQUnI/5zxWwgthgMMwACiUl93vgv6lYcmbNnEWW5jYBIWwcRbCpU1SFzqUJ5puvex
	 MB3yGYvNCKlVnmpcWHCqsnrktKeCf8bUm1oXc/jTBC3dp7NaCBOyw1aqn0XffulhgzJ8C
	 i/B678BSyWuxDYCjFN/CYipq1nx3BVBTWsWzThTv11RJtfZ2uKIcYBcngMGrRBf0rfEQM
	 OQG94wg574op6KuEz0x5DF4L76A/2AJVyPaU7rLW0zT0TGuNJTyW6ezqBztwz9aa+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
	b=5Rl5IS1kkTEcFOcAMnVNE+dwk0yJC88AcvF07PTwORWTQcexYHeLLo9FmzlhnkgbgmQG
	 WzZrIua5fbZffeMsc1hiALx9QGUd/MsySCl5gcc49A5yBRUH5dCJyW8v+sY7OcUdYKXrD
	 kfyciwVmxzG+9E5/0Xzyjx7quFBvNtyA9L41UOTnetbgVbD9miakzvltA4894aa+fyFU/
	 KtWhVwdYb/+KMNKrH06+T7MC97cp+2a8QJrb2SMe2nUw+cJoQDC2/fpaXhLeUpV3yoJWU
	 VuvFxglFYATWD38RDagM3/nCI5IFieY3cFIgWvRBgshPkyb1lq8n34AzcAfZuQnOycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ALMmgZ6g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd0nKk3E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0C0606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ALMmgZ6g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd0nKk3E
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbe4X259670
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:22:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=; b=ALMmgZ6g1tJjBI4s
	U1I7bO+YJ5odaaUwhT57SEjomm+kQ7WpSymGiuWJ/rkQGcNoeYP8BenMrc4D0dUC
	Nuu8YUKXQJ9dR7vsuISfzXDnPKrT/CEZqW9RsJlt/csf1OCpasME6l4UFNqrC8MB
	TxQ+7fJEwA3hhhuU4TF8kwK3RY9xYuR4Rg645aSHGrwNOoft+/knLwSrVVVJVvMg
	clfQzac4vqYDhbIxUtfiIWMib69nvpTTmpfLjMc6qI5vfcgsAyloxefy9yGxPJMt
	PDujzJoW2JNsuVadbwZnp/Jxk8in7L7UbTcIPDEm7ve4WYxWQ1ii9hsBtN9GVYj+
	8EHIKw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h5dq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:22:26 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01662579cso136817e0c.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430946; x=1798035746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
        b=gd0nKk3E7j3dZe5p5Cs8hsyPLWEoEhwGuSkpGpVsIo6j16fRYSLpgJgAggjT+hQ31n
         Vum/89RDqZthFsuqHa0DpkpPtBr00Ws4Ys73VF/RjUyXF/FMAB7WVYJ7oXZdNugoK+zA
         3/XBf9PFUJSAFfic9UzPDTWOTUPek4ifRLB9iktrY6pHjDF1HT35amDYEWJ/Z7KLaIGw
         EQUdbza2tXETd96JyxOgZQDaQPWcp+5flhtIle+KJTg04PwOfF/9CjWLBdj+FEgGb7SZ
         HbS733zMFO+o9plNXc70CvSbwGNqurSYUHAzV+v0onpY2JQy+KvJQjUgLHwBLXxWKqji
         8XzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430946; x=1798035746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
        b=ZHbf+3Bt5M8fj6pjPw+AJ5GbZ3x9/CTDGbUTro2TbTCSMNYlKsPE4AwVyDcnQTyhAs
         DDWMXhiz8CHN8Rq7xJre+OTZOC82O+yHba6p0fPoqA98mdbPztKtA/FUF3hUw/1BZdiR
         vctf+D1B+9ftkPbxWjjDlO6LsKJjpB2ZY2NWKxgl74pWH5hzXifRsp1cX480UG9AKxI6
         2o60F/J02XYyceF+KIP/1e2MgMmpbd+7vuTHQRfxXfG9ir9PDO663DnRUd/51XS1XySS
         tzUeTyNFu1lhIcjbiRSzI2SbZi9f21+tfvMhMi6V7gAnSrAxAj/PdIaCQOdDuyddLt80
         MqCw==
X-Gm-Message-State: AB4q+uE/QmJB4JH/XiF7FcZRj4+m2LIQYnfcpXqaX1sXU7BNg1fe2hY6
	vcODw9vJ6mnIihe87eN+R15RWIVONPnLGyWUGcRGG8f3xJpXY5MQXDUhFqkU71RhYKXDrotiu1X
	MejhPk0gwA0icKnv/y5ZDzjQDEWwbfCwX5iKkHRc03btuwmNaDwNsAAeqH4/U44K1Bp8f
X-Gm-Gg: AZFdTZcK3BtBgtD+rz9bNisJDUa1ZDXqrbdk5DlH+P4FRYxhUcFY2hH9EkC6qpHTPzk
	7/wOLK79YgUlnN/dm1aNcd6nAThSrH1ZQCnm7I3jOmCgLqJw+XXCuzbg/THEAddab+yUa1oB5cQ
	PQ52ZmMSD6FUpNs//CIcPUztL61uomXXiWR5hfYVvmf/BAHqu1Knfu3hkeGqnEu5+DXVR3hshoL
	W/MkgSXjuVo7IuioKfW8fWpBAJesyHJgXbtzC7L6Ct2MUDd+tHRV/iKCGuLClc4Bxm9EQUIaAxt
	tO6kjCRymG8S6Oi7b3geOhz8tWhpFA8bMdAInrNRVZ57Bzf5Bo1SnQQRthvHBpiAMklwH57RXTJ
	B6VsrHoBGG+gCwkjn1FVAZfrRknBqd1QRrNpJvW3HYfx3TB9Mzuqp0YGiuqf/HoAnK9tBrAHB8f
	Y8BdyuIw==
X-Received: by 2002:a05:6122:8705:b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1ab2f84d2mr1671834e0c.0.1797430945879;
        Wed, 16 Dec 2026 06:22:25 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1ab2f84d2mr1671780e0c.0.1797430945388;
        Wed, 16 Dec 2026 06:22:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1201sm82701266b.31.2026.12.16.06.22.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:22:24 -0800 (PST)
Message-ID: <5e00601c-6075-4e48-ad31-0bb0d7ef66f2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:22:20 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: sm8350: Add SoundWire and LPASS
To: me@fromdisposition.org, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org
References: <20261104-b4-sm8350-sound-v1-0-4c872df294fa@fromdisposition.org>
 <20261104-b4-sm8350-sound-v1-6-4c872df294fa@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261104-b4-sm8350-sound-v1-6-4c872df294fa@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: qQadBiQFGWg2UaAK_sH9xVkcuzP0oIpW
X-Proofpoint-GUID: qQadBiQFGWg2UaAK_sH9xVkcuzP0oIpW
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b229ea2 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Tt5JBQAfAAAA:8 a=WrP8Flc5p2rWmA_N4ncA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX0Tw/GW4WKbsT
 onIjNZkPxvxvk41ptlxjgOy4+qxTwsit7I6DEid9px/FZLOKNNbLoQxGE3aE9MjnNjCG7TRUuNa
 lwa3Z5I/pYalYpLzhBub8J5q+Y5zJb4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX2+Oo/xBp38Ez
 Y795AahsZr2iNQAhylUm7+czw7Y7C80+yGi3NF9aFuGky81RO9pnXh1Rd4yaiKlGnAEKK0EZ9OY
 4yd/cjV41GEVMICMqejn7cEq+CcTXtEtSXtS/6zitPirCW2uslAh3peA1eLfKf3F4aqIXORj+fe
 5IAyzRiqZ7CDn07OIxvxhdJRkUYbl9TGPxj4e4+vQD0SHvHvUma4Ypq8K8vzfAFC3XgBcbTeqxv
 sNVfXjeMinY4NREcI4RaU3i1UEw7R8nVjd98OD3/T0jV3m9rstX4JFxzqgB7GybZtm97UsH0aki
 mXotkkaHwciq/FHtfFsv+zDIVNfa/GC2324F4yeSaAf2Ztna9vWT3lW4dtUXZTXqqCHcJhVRg0z
 euHjNvAmbLwINf/+D+4s89R/7rQ1gSrAOs0QQVSDtpDG/K91SgPjQuFkihstQ27XN0eBHqpxPRf
 u0vEjhNRCMWmokAOqrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On 11/4/26 7:07 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> Add the LPASS RX, TX and VA macros, the RX and TX SoundWire controllers
> with their audio CSR resets, and the LPI pin states for SoundWire and
> the DMICs.

[...]


> +		rxmacro: codec@3200000 {
> +			compatible = "qcom,sm8350-lpass-rx-macro",
> +				     "qcom,sm8250-lpass-rx-macro";
> +			reg = <0 0x03200000 0 0x1000>;
> +
> +			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&vamacro>;
> +			clock-names = "mclk", "npl", "macro", "dcodec", "fsgen";

Please keep 1 a line

For the sashiko concern, it smells like both pin 70 and 130 can
be muxed to the same GPIO.. downstream chooses 130 so perhaps
we should do the same.

I think it looks good in general otherwise.

Konrad
