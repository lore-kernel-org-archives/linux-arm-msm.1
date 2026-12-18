Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600062;
	b=petXuO3KQC7LEiCUoa1desU284wcsiP0bnQBFHCGE2ACwunQvawnpKT+vtkUt8PTqvbf
	 PFOf6uhMI83K3GnAMWOSRqhRVO7/BFV48Q6aL7WvsxSb8/D70iUsg5dImhVFLSq1rEI4J
	 dBZW1QDzr92BbKsvzEXhdfMzQFf36y3bR/1RsotuMk4JHWqpg1JHsVGBhTK7weRUXt5Hj
	 xB1M+gC4KdTCETGZoY2OVKl/KPbhHEB9UP8cupjcuS54V+kuEE+Bj0lldXIjZvACYGAmH
	 S5pMwwOkj2N6PFta5lee5+QNXWu7/a1G302/3k3zD3nxjN0ExveUG9AiG/zoid2pxJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
	b=bOPxyIw8dCUd/xiXkIgHB0uhg5PQEauZHkvyf6HKzbRjGyvyh8a6a4ElRwL9sp/w/M61
	 R5I1wMI5FQXIozlNbii72sgLmmCwFN9a4LIt8ypZmyfi5MZ/2HjuLazCNFehEhKPQrzuI
	 ZgStYt1qQ1WX9k/x8pqFPgz1eKBHApGFKOJ7v5nF1vojaE3MZ+dR27aEKBNJXsJjnrJ3k
	 mD2Ml3NUPnevUItKPO77A25Xw6Z+oW7UW7LIFPEsqddISY18TC37Gs1T5e3nY8XoxPvrk
	 f1tgNWA9kfrrMUa11c33jQLMm3D3zWG08Q+DTa73iK59iiB55c0WdcXzcNKtAiJJ1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF03E606A33E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF03E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx6Qv3972076
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang2g0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:21:00 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso84872e0c.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=cARHhT+xblkLHG0slkR+eSkHnHbVND84n7WcLBo+Jcte7GJiCBupmxXek92kYVPCx8
         96/K6T53Y5nxtrNFkfIsPHW/KnX7vGi1f/hrjH6Suo47Wlyt4t5XRf0wrNISEZIDc4SZ
         xwTuUSJoB0bipoBD3gvQHH+F0+v/yAKQfFsVclsRQFyz1yAjJWyop7XNFKHqlel+1qh+
         IcnN89kO0SBbHSMA4EpYdzInCZbnOOa+vxReskLV590J8jTASNOwh599snMW8usLYO+q
         CcKUIu73iJl4O5a1qZlDxUkMGeYlzcVQDedH9Hq0KDFHXZn0rtPjlgqdhFb0lQ+f79L8
         1/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=kRQ3zN+m+8zVxhAsrQz7uSiwcILyZJaQ2aSUL9tGQMSVeHJiqf0nIqMtWs31wdqN+8
         9sUwV4MFDPT1/9lJQ6QEoNlGUathuIt23nO05+vJQGIOhquQzvWkIrx7QCZrJ+3a/4Pj
         f0Q0LE9U03VI2mOlTR0NRMnJ2U0BOmVfwK3OJtVcAgI1cQjdKnP2AE5V8xMHdoG6xdI3
         T9XDhhMPiinc/zFqUWXAqohV8ZnreTamF1byiWyvDOWz2MtVFnMpl6tcOuI7dRLQCQdy
         PUBvPKv2j1SfF1AbLSZ4ZiW1wxu4dpWuEXFYef0dN8CKIV3Xq3/AjtVw8nHBXfe1vJ5J
         sWvg==
X-Gm-Message-State: AB4q+uHf1KXXrrrur/aG4VyjsaHu+Op6f2GHO0YAYe3wllUA0UJEr/KK
	v+oeiI7qYbi/eZiargK65giBalgWoQVWORq9myJh2oTpUtK+Rt1xumttUdPO7RaicgrsHQOyp0h
	Ch/riYdpfs/dZ9Uu3MPVlPt60ChKJ4cYAIZvvcCBAk4JjF9oiDvV/8TbNq/FhhUunJZjg
X-Gm-Gg: AZFdTZcHdrZBDVq5aibxDkkuSTC2lVPgtJuJIv/FX2C51aT1yrBRMoANu6NefxVZTdo
	tqaRa/+4s/qt6MACWyw374PLvoS6P3pHOaoYoHIx+R4uXng5S1JvBbodndPrXmJ9h1ww36wVLUf
	kqGbBaNqDdEFZbsfttcZwCUBVEWHSLLr0PbRCtFOlQmBtAS5QuGmgODItKxXxlJbO/5WxU5zgIq
	8jyeFm5bUbAif2DYZupW03WXrnSmvXVJndgK+cnlKkyty5OGPMWMAlEXC3DFt2NGMpu4/fs5ffH
	GM0e4UP0w0nsHjmK+tgnf6MxVBRtLyEm3om8Qv0LvgCGCRujIkOhKbbMn/6RkQZHzE2Yh/XT02S
	gNEY+nnWDrNiycl0Y56L30CdeizC6u1XAqf8hP2W5vpH9S1URoXOzcXIiMsyP78hn0hhWzdUY6y
	KTGXnczw==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786896e0c.5.1797600060233;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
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
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25333c cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXy4Kvtsrzxftk
 k+D2bHglm3jmdkvZR1LL34j9adaxMT5y1P83trrWdS5chEQ/nJTygWJzXKYyEFHgAgtrYLGwXF6
 4udG11wdIEwzu7S+gWnpjAyoCDoxBRW93+QRC1BAW09hoDzoWqM6UOxsGRuECqovpquwm1NUA3l
 PtCbrHWJDZR6Om+VqdpwJ4k1irvn5iT1u7vPpnCgG9v1ZY4CIMNqy/TV5no2tPkW8H4wDpgZU1b
 59y9XuUbDONAK+IQdPNUPkIxr6l2kuFOEQHLNH81UoYvIjROWE2S3X9uibRz3rfzEtZBeUMgfd+
 PkPnZ6eXeGSamFDxwrS6kVzJtI9V2y+vITelKfCqwDL7dZCZoze14oNTzoCN8AiZBq5hYmS1ENr
 Fvfk0y7l0UC/2+h1Achzp1Epk11qkTUtjvD0Zjog7v0vKGkw8ESBIttjQ5Z+MC1EnPPUz/46zA7
 gfcgDN2OFp/JlQbZ8Iw==
X-Proofpoint-ORIG-GUID: nII_KYBJJx_6d6jJ11Jp0uJ1f_2jOLbR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX9B6Z6E2y3njI
 v0iIQiXWMuu7fvcteqdsBX3wMkJwYZjjHStzEVVuUSfwDGSpO/xhEkuLtRvOO3bOm+D3Y4PeYyx
 MCGnBQsyiVoyWIbFHRL9GiwOo3PmYuw=
X-Proofpoint-GUID: nII_KYBJJx_6d6jJ11Jp0uJ1f_2jOLbR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
