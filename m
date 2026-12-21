Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858738;
	b=warHPkN0GWkEV087q9DASjWyQoHGFiJdkNhVTllWvwVwkfGGszGDWDI2srVd0bNND2Ka
	 xrRlIHDvMWT7yLxWT95ZkGyev4zL9TXQcpzB83tX2s2nu1UWMqTSUbjUu3Or9ysbtkqcM
	 l9iF8kh3ElzCMGd20bL3A3ry4oNCzNb4u9c/IfL3VLX+QC1S0sIO2YssvXGUydnvyQM/H
	 F1/rsFqYL+I6YeiJSu4A86Nnz9Hj1u2yk0H58qgAMMgihJ5qwjAliMsS8rPWzrzOWfemG
	 j9JQ1+KeHoyYHhWwSEcZVfUUu4XAcD8XcuL71Wax5ReelqW+LgARLMS4gsOEy2/dbkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
	b=rTWlY1nRYm1IzXNZVRWB7fUunMkLB2IU4k+0jyBBJ/y/gxkn8Wgw43IoODYH0TiaEcOy
	 WqjszjzAXIu7h3J0aKNTmMsF6qcMqAvM7/CGHenNAytLIKOPjqN/Q/DzBw5p9xz6P+Arw
	 UfjpjdDo4wAhi2Je8qCNrteva3O3LoF6fAQysVE6HW8kD25N4yrNjBFPlQHRDOP6B8GGI
	 Z4DkHqce62b/k6a0YHH5jU/GOmy/pjvqJjpBu+vrHDtLBSNfZ1XpDKUGvjtyDf/Pif1/H
	 lK7S5g7gEtHmZjjl0BDVZwCfbjNrzH9gNsBVmMmPj1uDEYc4wmtY+evGAN9Q2TV4seg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S67n9iir;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JCmgFmXh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE282606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE282606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S67n9iir;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JCmgFmXh
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV6cd1886765
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:12:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=; b=S67n9iir13aD7Ss+
	P1U73+a7ZRF8ImW/MG8esxhaUSfU4hrn+/GfHzb6W5LPTt3InMWFWYo8kW6VWpQN
	lcVbOtpOhdCii7gUeZI+wXGPRTYQjUwvdIHncr/vcx8S9XAjUIUp0ERuAWvadYPp
	ocQsajySygR4QutiQEmSHZ2CBLTub0UNvuPZfNWICObaBY98Py4lA+Fz2LtTET/5
	bj/IkLfAxQoEoYiNCL4b4mocWPYWAXJrthYKXgUownVjEw7j9TvYe4aEeoSTW0jU
	gAmygrX1dj+LoOsgMQdmjgHwH23QOk2f3TwKfOGRMMHLn96sE5Sk98NWAsCwuWLF
	VO8xMQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgsae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:12:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9550c070f4cso6433485a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858736; x=1798463536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
        b=JCmgFmXhQuNH17z6XH4TuzrYFgsDvU1TuLeZ5Q+y+I0oLz5nYJu1ahuSBeQIZ4V9lU
         KzmQUF2SloeDhNAacVX/l86MPWEV8M1ur9r+inNrvTkmTIdM1VKCsTwSMS7OOhLCLg+C
         v/jrPm3aJ44g5JvlzZBdufQmZW54x6GN6Ujdbsy2assYpcRcPeERpG46fHy8ZtHgbsZO
         tyUprUWfYpDE8W/KjrclG+pBr1KpbAncRSYLoqVA+8u9kmM3x/Jt0Bm5CvqDfbg4aqYB
         6ID39mvNC0U+qyRe82w/1oLp6YrV8GTSnzj9v3ByzyI2NbAxRrS9EvefBm/dV6UBESSn
         BDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858736; x=1798463536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
        b=e9oPKON4c/zI0oO0Dp14Ing+D9pFwIfkxMO6aR3Ut3yWKV3ORHL1mjsn++Tif5aRqI
         WssrLKbf5e4QlPV8sNKAsYX9TpBkrPRJMOc+sQuqba9ZoL9KoK5odrHnAhCSbXPEEXPF
         5+CjhsmgE/6QD4kHAi3Le6ZGS18QiInvB+M7k4Cv814tt4jW3EFRHbAArPWdah6QkcoW
         ldzWMaXpkKCfnlr+MR6AnEY4o2Myw2R5FkmlvLFF5xmY7X6oA0v8O+w7Bx/eOoij7Qa0
         WUdpzhJfLl+Dagib6TQlWj/1CEG3uvlWfR0YaKOksfmloJjQMWz6fw06IANhYX9h5mZn
         SttA==
X-Gm-Message-State: AB4q+uHoDfbcAEbsNBkawxvRhQt9Px9NBBROLpRTMMCA4XwhaUgSEjwE
	SbLG75rMOWqOyPAkgeVCD3GI3Rpq+YLURMYy0g5wgpRpWUdIeh4UTrpSgioWjLrs6uCD6a+3al8
	1krHQFVDMCiORfVKSfCNYTDRoCAPNgyxnOYssuqNAAaxvQR5jk4dIN9Pg2IgKOP5EMCAD
X-Gm-Gg: AZFdTZfExWdLDkxz8heU3uR+Ht/eNAaDeQdYKDiVglQHpxIcKnFjbo5CKiHTo4TU3BH
	LSVReW8uyfpv4LO6CD1KfwsSQPCnW4L1uZkXL7WQ13xqgfbgxwfY40E3Q7fXdtEvnn3OMpVX1FT
	VIVSzGIbcvUzN/I4zvNxfit2QMOjcrBzt5WgSoJwk2AK4rMsRWRLkKmCNiIfY3o1qaW+DkPB/Mk
	r3CMV+hf5svs0g1jUiGc0g9w7sl7/Anu5kbkEnxaXWMXANynCw90zE/04gkk5RWYX4Xlp9NzYO0
	QbFl7YBneRG4NtfdZ0iNi19sH0hfnXw5lbJbGG3tZQxx09VKF5OMAGJniP2MifmpZifRTE7kT+r
	i6pH/kZczkvVCAe+pQalfZvaGx1VyIrLB65gaZ6RpJr3nCaqW5IRoYppTLadVzChXH/pNh+I0pI
	bb15jjJA==
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr25359185a.5.1797858735873;
        Mon, 21 Dec 2026 05:12:15 -0800 (PST)
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr25353285a.5.1797858735450;
        Mon, 21 Dec 2026 05:12:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cfb284ede9sm1136608a12.6.2026.12.21.05.12.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:12:13 -0800 (PST)
Message-ID: <bbe3d905-ea09-440f-87c0-234b3c2e20bd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:12:11 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: gollusciolorenzo@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-0-c98051420bc8@gmail.com>
 <20261217-arm64-dts-sm8750-oneplus-erhai-v3-2-c98051420bc8@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-2-c98051420bc8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b2925b0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=aND_8AOnDNulRheZ-esA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: oKOaufkzgVw2gTb2zHAoBw0HvdcjPYU1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+Yd6WqIRvyct
 9LQxiBYcGwx0CNbLaL806P5LW7V9x/BBl1iy7GLtG/wzAWVDoBXrJC9i6Yyc45wJoOaYnUvBARo
 FieN9Z8FyIkS6TCty0ozNLJcB6m3sJxABlywkKlxJZ4zKClMJiDWYD5lAgjLboVZKhRD+gepxHu
 M37GzSpD5BIhNC4l5z9PvRsUNeCs+pGS0GAEystsgoA/eMXVJi8ceJqh1fvfVt94T37RthDBMvj
 wbeuBq6GhCLHxLIb0ODr+Pi2tejh52mB3NVk8lqDthKrbnxXouK33GTchLo7gsz1IMR4cBF+vG8
 gKx6oypE/BVZjTp5u0MZ0bN03K5eEDAFMd9ba3X5R2plzw8q6OL/EPI+Y/vlTztHmJ7cpADegx4
 e8pd7rs5F7CfuLivte7rxiNmx21GjzPiN6cBIJ6uMlj05m4hKaS8px9xK0sP/YuCn0oCDhcaxmB
 WcTmbeDmU8vWZxdQRLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX3X1e0MoNiAUc
 wAqrAcIfWLj78Idv0JnosW0aoEI/0QP80VpigLsjCdE9axSIRXAA70scDatkpwplarkDBlf3VvU
 ScdJ7FqyjzsP51WtrkkaOjuWVfahJZQ=
X-Proofpoint-GUID: oKOaufkzgVw2gTb2zHAoBw0HvdcjPYU1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/17/26 12:52 AM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> Add initial Devicetree support for the OnePlus Pad 3 (codename erhai),
> a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
