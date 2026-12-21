Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853124;
	b=NLSfPTzuqlwLd04TrapLk+Obkn83llDxkItiuK7Bn1G54udeQM8zmN6TjGZ9YY3+19oD
	 OC+oOTW4Nmz0UcApOzXWF9J2DghDxQR/U3jKN2djpxZTQDZrUWcpu4oKCyl4qfB8LOoGU
	 zNXM13ZpUFt0xyUsTzP/9vXj4AoUUQ435OQTR1ZK0oGbpX63Krjdnp14cHuCXWIe5T07N
	 PrExV2BlB8NNvVm+NKEg9DfeWDBp7JI0gkfuZXugSlfY+ssjSPDSCpRYo06G8YVQ4UPD4
	 1vMl1ezfzHmjneVv3m46+r36fD3qMytYy8/Py8nHgB6hXTjPJyjvr5Zx0gf2RhFCdXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
	b=uQj6PWNNpPAqaT+o7Zi6ebYxWqOM2VtHx8Cfkz+jpL8Bb/hVXlQaVgo+OljjezuQ6tTh
	 DiJsp5JociTssuBBh7h+X6N4rZFy5MoLf8Cxo/HbR8WRlaZaXGTDFOiQV5XF7dGKkezCr
	 gys1qO9bkftrSpmWLRKHnzieN+4gyBFBE0Q9NRwSYq9vI4nyCCoYoStollHioXWFQsc/1
	 E1MzzUHv7LzQyupUHQQlLpmtjIHnbCQXftT/z7V6da51loQ4EUPIaG8/Fd1nsUJmsqDw1
	 62xhq9aacpWOm/U/323PYy0GcnSeHC+/2I/xDTbZJXLj7Eox2H/V9XnPa9g6I8oA0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PcKKjfNJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqRrPnt6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A217B606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A217B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PcKKjfNJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqRrPnt6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVPFt3295838
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:38:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=; b=PcKKjfNJBATUE4bb
	npJ2HLktIO9R/CE5TdUjFll/M8z6pM0Ion4bYOOeMqs48nOGorMrE+0TSvQdqqQD
	DQ4rAvXjQTsa48PrNs6AAyGCVaRZSnLQKy4yZu60noAG3j1hk9M/LicEem4Bv2HS
	jVs3PRJU+TXFnotoyYJSdjN6vJVcDUZV0pT/a1wkabihd4/480i3ovSNZDuLSrpt
	lWJw/yrU/V9yhOgF3TU6bkPq/1ntZdWhfthP9Xe1rKc18wQm0yboib44B/KBub93
	gbDHCgLsPPpNlYHXimY5gDsRu+HgUW0xZPYXFI90lIFv+818JF2GURw+D893VqsD
	W0K5hw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qs1q5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:38:42 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56075ab7cdbso4380271cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797853122; x=1798457922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
        b=VqRrPnt6Ltxy27fETabb9lANXVdliMwGCHT2E8eJOD7XzgfMpVWTjzliXp+wWk+gBh
         d6eafDC4n43mGY+2cPFnHI2M5BwPRKH/60d8xoGKZn6EFAFUYECAU0c/LC2eVn7jMddv
         iRQcY9WJ+Lo/tOVcoJR2zUWtd3S16APwweN0xkydiE/R5YPKX8Z6yZY0a1d4FULPAagm
         tMfdHnqUkO6gwr0XrcqDodNGnnbDV1aXP1RYWICRclmfxGZIAYKZHMxaLjzinnkfcLaO
         VYLNluiUeupMSe8Is+0wAGDmT/B5y34vcljNhRzn1DL9hcznuPJOA/pot8kP9DqtMJZ1
         yegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853122; x=1798457922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPNJAVrgH225saFcSoOHmYpFoM9rWbMGQ8F8g/89Nek=;
        b=SXhR0iN+y28u5UIBs23Wt9tcQs8DRiqtwIszWIn26lxn7M3tNA8oekEwqM+kw6BnJO
         ROyTNgbJ/w4mFLGLpSwcwujOkh1+4ax+uk93lKnQUwCdmdTvzed4vtfCdEFrrLSj0xNM
         enAJw/KMlcuXkk340OnWJLYJRzUAjmf847gjijirXQOl/Ll8okdEs9rOojgOoCjUtlPT
         50jRVKJlU1qmAS8p9NCdDZWYdCsoyZHqpEj/eFX1E87M/NYQSHxiy4hobcWBnDQNKEt6
         8DcQOlQkaocY0SbeUAvGepY4Y+pHXuKUgQP4UnmrTWZZgzt/WoaLSx3YJTbx42p8G+Js
         hXtA==
X-Gm-Message-State: AB4q+uEgfX7nU0+zsWdgiBl/tS5yOHmZT23XzzYKt8l8V0h2/sQ2n7Oa
	mrP+9eDEIPrP4cqiuucmsMXSNlkC6pIE1SF6eMsOK4b49R8W28NICxYrRD7NXKZlx1xT1qM5bhn
	UYXqKwO1C1vjxwAQYtUXAZ0SpSFROFzuAZFpqCxDrEawf4Fhi7IcpV0W6cvw19UBTRDNC
X-Gm-Gg: AZFdTZf2nxtMIfApP+aPhWFo7dCz/xlYjE5kWeBlwTTj3u3HArmkSqxQ0xpQQISVunZ
	YQwGY6ZvPrYRywf4lbz9ACX4d6OPviYnIRHzw4t6IURONEwGkkjhKpS3J+x2Uld+VrYa3Q+/678
	vmR96owfwkYLwmK2C1UWNnS37N1HMsPMOAr5O7wq8AEYsTMIL83zLKJZmRKaGJa96KyX1y303Og
	foIB6vBX+H4uqYNTU4wgW5P3Cdq9hzhf57gTYAby6/ED1qYp++NwxJr44mvF9dsVlDZuIEXHRDF
	u/T2UDladn/mlCpwiDgJAWgfE/R5TN4Fv0ZQJqrVx5fcCmwzZnfhSDpE3lFVM+okAC8sr4D5NfA
	zqoacfLIDBeiPUDyRgBtJ3IHZfg3FSczoUia67OsPd35apNjAS5GSBKIVKDCWTxBDi1LU/zhtV3
	XOpR4VIA==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr56884861cf.5.1797853121985;
        Mon, 21 Dec 2026 03:38:41 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr56884281cf.5.1797853121293;
        Mon, 21 Dec 2026 03:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm166228866b.35.2026.12.21.03.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:38:40 -0800 (PST)
Message-ID: <7d0776b0-a40d-480a-8df7-d233b7b9e399@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:38:37 +0100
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
Subject: Re: [PATCH v2 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9CtPDI79baODtybhawer5rplOc1GC-2j
X-Proofpoint-ORIG-GUID: 9CtPDI79baODtybhawer5rplOc1GC-2j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX1CcdHs0qpgPE
 7O2bpuIyvwzOLAo2Gz57Uz6beKlrpPCNLYi5i3UwkjJrZFWqKsBhfTpYKKaF+Gij1B5+RHv9p/R
 iQoK/sPEt5VO/DXPODQG8xWa60fc0fE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/GxDQHHk6S55
 /QclZ6VqM6LaJ54+3iyDTUp37Eze0V1u6ABkSo0Cz6Cx3YWsQlgUCyoWzxEGQNC5c029QxCUV+y
 rDUX5TEaN2aRoAq2xRuSvdzhVuKzHg5AOwezU7Dhk2FaGXo7tTcqBfLori3Nf3Ita0sEhELu34n
 KnNGH6CQJG/DGClreMNMYvpstVVVcz4GVq+Ef7x1LG5EGSpLi2cVmAPerV8Cvoj6zICkBuoRsg7
 SvPDUB+xGOXwpzaNTOBNsgY77P5ok06f62OqK04BfS6aHqsD9poJi3RlI1JeXhPTwbpuoDA9Ucu
 mk4udD7wN529WVMsD6zhgovWsRgcJr5VlSxuSTL309UC4h4hh3yS/16lriMUIZYafJD7Dri8H40
 OQe5eow/FOcebxvIYUAmWd3Fxo66EqvZ75Yu/laruycOHefzqRGu0Dm6P7RXriGw213hmrdepLy
 b17mo3SiPuZlpkNjFWg==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b290fc2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/18/26 9:43 AM, Aditya Choudhury wrote:
> Add support for the global clock controller found on Camano (e.g. SM7550)
> based devices.
> 
> The PCIe GDSCs are not verified, as the only Camano device available for
> testing has no PCIe.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
