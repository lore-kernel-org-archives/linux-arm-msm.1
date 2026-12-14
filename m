Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251984;
	b=TXIuFMLr0Wszo42LyBlFdlyVk7CRxMRO5g/RgZmxB37mspAItYeTEbk5ZiA22l71nhGV
	 /diQuJ+r+AvVpFO6L71ywqA+wZIX63zTV4iEQRHa4G+O4n3iQ1HvMKW1rUjAt5dEXh4yg
	 naTOFYR8FCyJAPjxDruOxAnXqlwgnlvTaj0JaseQ0nIT1aCFTFJkyXF5Vzjyx4KqivcWW
	 RO1PCwq0a2jwme7HyWUvRQOYByChaSmSbR7l4WBIIGj0+ipgfPrtNcsji6SHoelwNDwz1
	 zE2xkZry4GjpexrNz3+f3k6C9SQ38j9/qtJxdmHePqEQyJaTU9w7nRsQHWFL0MNsdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
	b=KoB6QMFniRorJDWE5R1bQFGQfQungaHz+hpLxFq9T5WRhsQ5IhpN2mQXsBFyQDYM5SfN
	 31kvShUyHPqM2bfy1IcNEb/PAy37hUYLAednDiSOWN8ULASj+SXkbPFtyONpS9bM8nARt
	 34qw7NXq9uGoAXgeA2zwmLNV296PF5163xo73dWSGqhajCNClnPC+hXC/3sATUHZRt1Ho
	 x5RlUQj8pXisMwehgT9K+ZpcvIPXQ3hFbvdlfMHr9bcKNgznaDlho6MrnK999PehvnQ1J
	 2o4ssqyZcP8iHtLqdiLOx7NNCK/H3OZkkKi/wjuKVye2kDgGZ8UZT8RGLhcvLhse8ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLYcUUEp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWWQ1Mwm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BBC606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BBC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLYcUUEp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWWQ1Mwm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHlq92785407
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HQ8hVYykgaga8ZXXlU9wDkkY
	m60qRKw2aqMqikglfRQ=; b=dLYcUUEpEEdeZTJYrvfZ6FR5THAWGox/fpNJBCmP
	dm+s83VTNHX/P02tEGOVMdhf3gZ4bVzRKoPKRLgFAb1oS+kYEkmIQ4JkW2WZd4i5
	wieunJ/H/X4byNXOjXDj99LGCtQMH+cjLdWlFIubIAGd/LjTlV8HSC6R83uQrDSt
	I6g03z6kUjUxHxasmGKhLQRjjjhn0jso7pb2zNxVcjFhE9tUH1hzlf6QhUkJUpNL
	FyVny6jSkGQ7+aeOU7WLwUnE5/DnNckD4A5pMoVlPIOoLi872heCLnKZaiVE5WDE
	aCVmxej0togXXYOyFlmD43vwWfCOw0rom39Ic37evERTtw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gsheh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:39:43 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9907de400a6so445903241.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251983; x=1797856783; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
        b=aWWQ1MwmegpOzfnEnDPRUHLgAAUBk1YuD+FS77cihhgQqhLHLposgtzcnrxxfMF2Dr
         nED4nTcH5Jsl4APqaOjQ2X6wW59bMjHDAfmU8JxN09SvNDHwoAghME2O2d8een6Cz5zT
         xcDQzI+6rYfSl9YUxJ8epoh7GhDtKybGkA7SyYBxq2WF7ibbxJ9XxsrelmNqBBnd4230
         7XyCx4UVvtsj6RHOLOkdnttS/NvIuJjVS1D5V7K4Y9eSenq00a13AkT/GU1XlMd5UASX
         rcPrI6ghmITR7HOcSi2o9d06ObX+0tROQMJOaE7oVbhFjUEQ6XEKwnYaVD+4+YWo+8Fr
         1Vzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251983; x=1797856783;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
        b=XX4N5Tp2j4tuiF5rsUkkH2AF2709HTp06yTmg/QRP1LxH/rGHErCEFLkSkR7KPs59o
         jy1uSDnTrhWndPG7e3Nrqpzp8+iAFKOTYSmgpoBsZpq8+3t2RRd4NGfXau2rTUxo5DwQ
         B4RhIshy5JvSmG2OsJhUFB0VDdcxlvOGaMNvDA64mewEZJtM3Zx/sU+DRepdo+lFbau+
         N9W2HtqynCPRhFxto/bYxjqeD8khp2QHuFNxYHrym9xppsBWhDbNVFkzj1fl3jzfUCXi
         z9Q1nNeJTTHb7NsrNGzQS3TKRb31O3lKIc9T7xTwBYHvfQRLmEzCcTSnZABhywq/OlVV
         Rkjg==
X-Forwarded-Encrypted: i=1; AL+hErF06NKN7UO+0C4e7kekIARsOPhSDUj8R2cRZtTdbdcDE/DYvOLiRENUGb1K/Od1Nwj9pcpDyytkoDqBVk+U@vger.kernel.org
X-Gm-Message-State: AB4q+uHMoaiooJEfEsaSiHWg+hq50kcKnYnbgfrxNLe8khLQ0R7GCMU5
	j5X6YqWY7Q+6GtZmxx6RXbaw/3SZCVl4qk1z/GrAkguCRurzF9DQ8XCuYJ5ENxsZplwGKbFgZYa
	LbM/JqF20KXNNKuZ3Ocex9eLN4gIQZXkiml9IGFWjb6pOfjBm2LYIW56ocslN3xBPlIco
X-Gm-Gg: AZFdTZdwUNPk+UBbmoGARNpaI/G4nw9/DX1I5SWkBjp8Dbd+vHIJV04qj5Sz5P+rTAz
	TUd+xtlmyAtEcW+wpvx4HQbuUZcg7a8PiJGG7jsoYQV5WxI54O8LxGRyOkGVHb8ZZYc6S8Ousjv
	pIfwKTknyB9eM6W+BMrX315/2vn3h1Tep5MN6xsGq1H5V/vzKdc5lP2INo0MzuXE3wyx3L6nZ6E
	9XabXTU5vTQZyUCM0fmROdfAYqmcE4hvoVhrPqADCBINHGYWPi6Q2naixTm1dpZ75WB6JIhL0gM
	MKHbBTUlO7778+pwcF0djsQWm0wxvDqFElxcZQx4tHxnD2654LusXGFyTcL/XE+LkdLpLaNRgV4
	+sIKC8kpOCcAIZc93D/2awyGFOFCtju3n/V2w3Q2tv7iBqAorZzA1wir0ptWKAsPSoAQbs+a2
X-Received: by 2002:a05:6102:5cc6:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7db88d90359mr3419532137.35.1797251982413;
        Mon, 14 Dec 2026 04:39:42 -0800 (PST)
X-Received: by 2002:a05:6102:5cc6:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7db88d90359mr3419516137.35.1797251981656;
        Mon, 14 Dec 2026 04:39:41 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261695sm9967638f8f.48.2026.12.14.04.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:39:40 -0800 (PST)
Date: Mon, 14 Dec 2026 14:39:39 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Enlarge CDSP memory
 region to 9 MiB
Message-ID: <o7iilvg5zy5bqvzps6cuv5qlx4mhoyfzas2bw2vdgs6svdpwsd@xdtew35rrq6k>
References: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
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
In-Reply-To: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX5RXtOihBQChD
 2VW70ve/XgmWrx/oan9dWsuaqMq2vtucaf0RFZs2ARJJREA0qhmph7YXv12RDpkKAm8/TM6Yuof
 6IW08B7gqVdDNLQLrRDqoXupULCpw5eV25D8MtLgLj0bw3Q0zAEbwqXOROQS6h4ztyunV1+k9F0
 JcukGTQ7KKxqHB46Kz+n89LlKCoI6cIdU5mnlhfshAHdT6FJ7bTKuWs3C2co7iN/3XbcmTYKauO
 gMIUFkkvzbxZSwgpwiJ8S1+tcn52fHMxbj4hXuJFHt/OsoW62o4VUftp33WZFK4xio56oIa76NP
 4VYVydLucZH22R9eQWGVR39g4ltDri4IYX+c3VA983e0/yu2mAEJwSi1iatczgsetDbsDJvIGGX
 gLy2i431TSoCdkr/xCV7SWPpToBkLAu4MuiSyQqfVg6Y7/pjsvkjAMFVddVGLaaj03xOAQhjHoj
 eRLx5J2NcLl9zryGuPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX0kO+bcgQ3uMf
 9kLGhFj03XCQl9UxsKLCL37xn6c0Lszz5JPi5ft4PXha/Y29hlEkZFVyA3pSFIe0LuVWJdM11E+
 6dMvBqff44K+Cgws0LHR6kqjRq7Wtd8=
X-Proofpoint-ORIG-GUID: dtIVj6W1hBvXwnqLYk4a7Ja2BV7Wis-r
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fe38f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2i8-H42JEvHh9WZyvNoA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: dtIVj6W1hBvXwnqLYk4a7Ja2BV7Wis-r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 21:36:52, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The OnePlus 6/6T CDSP firmware (cdsp.mbn) has LOAD segments spanning
> 0x95d00000..0x96600000 (9 MiB), which exceeds the 8 MiB cdsp_mem region
> inherited from sdm845.dtsi and causes CDSP boot to fail with:
> 
>   qcom_q6v5_pas remoteproc-cdsp: segment outside memory range
>   remoteproc remoteproc1: can't start rproc cdsp: -22
> 
> Override cdsp_mem to 9 MiB (0x95d00000..0x96600000) and shift the
> following mba_region (0x96600000), slpi_mem (0x96800000), and spss_mem
> (0x97c00000) regions by 1 MiB to match the downstream OnePlus 6/6T
> reserved-memory layout.
> 
> Fixes: 288ef8a42612 ("arm64: dts: sdm845: add oneplus6/6t devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
