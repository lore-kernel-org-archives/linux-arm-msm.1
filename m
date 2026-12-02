Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209314;
	b=WN3v4QBOlNIHpTEJqzCd5BgeEQ+5Ua/9qcO7vw8JF0rhbdqLrqunsWaa1qtqSzdLUwRh
	 04U38KiO0mPsoe4g2IEQBD5Z03h7KBgvkJw650zs36zatbrZbF7JEXh9C577OCmifYyha
	 LB9Yi1Y8QNnqlqgg7lZ0/TarVL0TPHLy11uKv1+lT8ehcU+QOx6Eh3hK97kyQ775oX8J0
	 pskk8maF2wNCpo4cL1hXfHyaTetF8rLuSEsqOJW7JVke1T4lzCxX6Re0IweYrOWGw4t3y
	 tpxSXbV32koIvPjjL9Gs4Hq77qALeOJL4QEZo9yyb8AC1ZD92o+KNCxrKAE1SWo/PyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z3ZP4eLDHU+4x7j5V8UV5psvn0zHzAXuqg7x+zeUB2k=;
	b=1t0PdmHZOiLVYsQLuKmgqsvd7EuA0zXDuqT6R8c4yc8JRcIvSwBKwScqDS+4TZrfwEzd
	 8ycjK5zzUgS6ujaRO6GnYdjPoyjW+6nok6muNw0AFp8eYUjlzK37y2TuRUro/oHIrkcCf
	 rnWauSeVSuKBBgYTUZm0cwvJaWe7LffK5EvzlRJwL2T9STzKJSqq6KrkRO1blCLLEmJAd
	 03ylgm+M8FSQUcnKSNqEcSfae3fJF5axbbUlPnyNwexqroKx57jcGN0QKzVrFXwzyJAFP
	 Cx9XerP4Tk8YnuaLPkYMHxxgljP5a1LXlhgYks/nK0C8dXHkL6qiLE5xYhby60/s/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aYjESN8/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5Le27Ku;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BE0606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BE0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aYjESN8/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5Le27Ku
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4E22201508
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:01:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z3ZP4eLDHU+4x7j5V8UV5psvn0zHzAXuqg7x+zeUB2k=; b=aYjESN8/i10irq3d
	o8G6hx2JMNTEl7z2eopP/JymkrUCLNxF9IR2FqX71LzIxBrRol0dvWrvJMsnvlsl
	jmGG4BfhGm8SbQKs85LbtXxkEdb51L0Ub/hHSMbrJTUB8ZAcTyb4CuF+9KpPm7nx
	f5HLKWMT0xc7wYkZxmVugaImt5/xmIoiIOC4+oqjYSGxVm8HtSQQZc8HBtl/kM7o
	HGBoXBaVP7VT3rv2OjbvWFtx2CffmyCgOi+SXZ1p2qRJRirEMJ2QHoHuYF25+Too
	dytsyFIeBvfzJEdKAut7/4xQH4yaChfORAHBM1SHsHZFE7XjxifxUL/GVfPXPRql
	tnfgNw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jg2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:01:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496156f74fso157414785a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209312; x=1796814112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3ZP4eLDHU+4x7j5V8UV5psvn0zHzAXuqg7x+zeUB2k=;
        b=H5Le27Kuq36Zbwc2yj1KT+e/Ybx/RBMa6WjcivVn9bu1Xo1MkS3DNIaaNG2k6eiLVU
         zc4mcRyCmiFMujVoY6X12U66yf5N3fFVz7Jgf2lOb2SbW4LM89jahPY3ZgZEFJgIsucV
         qaPLN4KM2JeAmnpsZMNOJM5Ktcy92a/WRv3Ujg5LnwJLZmtvnA4N9yY8rRBtx5v1HiLs
         tb4lO/8rlKNYCgcjL6ZZ9t/dABYcXj1IIFrLQiJfa5x9xq1hItykUgc53aWOyFOs3jo3
         mKR4kipxe2ouUXUbsTn+pBTg4Kw0i1+JAsO2aX7KREVE+NHwwubB204sBDNJZb1QlW7V
         LL/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209312; x=1796814112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3ZP4eLDHU+4x7j5V8UV5psvn0zHzAXuqg7x+zeUB2k=;
        b=1/K3cgVZNH0oZurEbDifRsclw2lfay53phvWCw9gSCu1xYlgPyp8HLMTiCh67RRssD
         jZeDrVqwtACTSgVeOENJnB16V3ZLOyzFP8mVj4/ovVO+XZg4fIvvhit0Yb364HPMiGrE
         zKibOD6yRheYv+0b0HiLqXfRXa/6A0Hb+5lpxoFYdx2h5Ri4Gk5BsoKP98hPZbYUj1yA
         MEcxrBSV8DhT6b195Tpk4InhBGMwyoW2N4U59x632Lj9jGWywZA5CNhTHt9JH/ax2nAC
         ngrRyckbfvspl6FIDL4/56CrvGnDwYNSgVuKI1P4/pIqlnOWwzGCz0Zsi4xomKbPd2Ul
         UXtw==
X-Gm-Message-State: APuU4Z/tvmRm0qkPnSdISJvUSl8bUuu/6Fu1LoWmJWGAzbyrythl5lJ4
	irNPYSizl0If0JiXrfwvmd485IAplEvdaK9kNdVpWwO+/86OUa2ZETk7n8x1Uq1f8xdsBcG38qh
	6IB4jBjunbLTi+9q0yklJzpkkzj7pNyWzcfRKIOu9mJl65WYYlSaL6SBjHv6JkLMHcflhdgQzsH
	iA
X-Gm-Gg: AZFdTZdy1dDSExJl1COqlYpdVAO9fBHtGtO7Y9xvJbmBb6rz8hiB2ggx/f/uIyCBjWC
	oXFy2LV1DdCioqc/LdZtmxEuHrH6cbkCYnH8Xj5GZ1PZuK279Zs3eu4KB9haTyplKS9SAq2iCFa
	/EkJXnf69b+hHqqHVjJKH48JyttovWAfZtgsG4ab00o3xHZc28bfkihBrKjf2MkQ0w1yLFpF8M8
	v1eYR1vbOjs0grJLx7khwfvK442VkqdsYVn9Ric0C5cUKwxG0MqablZ4jytENygNa+GBDSMNI+i
	57FxMbMOYeAFppIl+yE8BGirJVL1q3/UZ7DlWlfsbese3smIQb3XrYhlGFCpKU+M00NgvZBIVmm
	t00CuwKSEjWz5kQkBu+t5AH9g5SAZwY2vm7N4kSn018tWlrkRE/RQXXFusS/TY/4TKzgWiA==
X-Received: by 2002:a05:620a:6587:b0:94a:26da:35aa with SMTP id af79cd13be357-94a26da3683mr2603181285a.3.1796209311893;
        Wed, 02 Dec 2026 03:01:51 -0800 (PST)
X-Received: by 2002:a05:620a:6587:b0:94a:26da:35aa with SMTP id af79cd13be357-94a26da3683mr2603176985a.3.1796209311424;
        Wed, 02 Dec 2026 03:01:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm15678379a12.32.2026.12.02.03.01.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:01:50 -0800 (PST)
Message-ID: <ec9a35e4-3751-4583-a9ec-685804a49556@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:01:48 +0100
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
Subject: Re: [PATCH 2/2] soc: qcom: llcc: add configuration for Seca
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-2-c44750b05f34@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-seca-llcc-v1-2-c44750b05f34@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0ffaa0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=7g82fDSlZGDnzrlSLkYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: CbNAvel7Nf9B4oWFJr3g3Upggdattq5L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfXyP0hTT1XK36T
 bSGZvO1cWUQYsX/Qbf294bLniSYGNXCQD08ijFnGjM/axDJPYsjvsVF9ZTST+N31COmyvA/Aqoo
 qAoO8boB1ztqBwOYpsmKF4vy6wH1NGE=
X-Proofpoint-ORIG-GUID: CbNAvel7Nf9B4oWFJr3g3Upggdattq5L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX2Oh9aITnE59D
 QJyyWzweRc4dJmEKvvgXryQUKzx2Fy/PoIFfnByotlOwClEDCA8DpK16ebx79/Z5jd9sRFrvd5k
 HkMDuIHEm7hh0USPTFBmvmEd1/twnbQjHFKxLt02cu5ona6d40lGkUEngtI+mqMb78kHmNdghlk
 y6BCaDrVYP/UEB57ZQ3c2ipHmTt30S9bFnDd09qcBUbzBcJdl1FiQQ4DIx3Fp9IBAnM+QRkS0WN
 Hw4ZSjG7ZkQchsfTg6I7bjApHmKjsZ6+5NWOLcRSuerbXaQqpBv0u2les+VZlBVh91ypbkaHASs
 n4IrAAy0wb9Jar6QxYz/33UGQ8k/YhWAFk7jYGY2wYG9OS4Z3BHKRVS+VgksVzHf111dIYpeaUA
 ntMsbHmNGVfpE6mogEsSGFWnZ+LgZqTacU/MqJ/BfFOltpJz2Z6V0R9qh9cGc1DPENvpf2W3fuh
 x6qvS5NuzNlJn7rOukw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020043

On 11/30/26 4:25 PM, Bartosz Golaszewski wrote:
> The LLCC on Qualcomm Seca is v6.1 with eight banks of twelve ways. Add
> its own slice table as none of the existing ones can be reused.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

[...]

> +static const struct qcom_llcc_config seca_cfg[] = {
> +	{
> +		.sct_data	= seca_data,
> +		.size		= ARRAY_SIZE(seca_data),
> +		.reg_offset	= llcc_v6_reg_offset,
> +		.num_banks	= 8,
> +		.no_edac	= true,

Please make a follow-up patch wiring up the other irq register
which seca needs for error reporting

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
