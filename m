Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827811;
	b=0nugxdpI7rdt5hnpTtL6ECpVwrnnCLmRjccVxBumpRCsE+K/3R0Z5aPPnCQFandT0bNg
	 JbIY5Vx8IRZ1ed70H1JdNW/71TdupxNFWhbR0FvUcCCLHez//3BwYx5dhgV5qq2y0N3cl
	 MjErOjKMysof2NpgIirFNksHO0e6ELFw1JL+YfEV8x+gYfriWRfrkKkPCkrOp6lh7IQYs
	 x8JI4VbziuY9OVIc1d4NibZ3sNkoxmVU0qkaFsWru0EfuCE8BDTntfadmcYcxbYfEBimu
	 m2hZybspLN7R9gpIdl2pEOCf1e4+IXjDRC6Rqe02q59JniLRx2e8eZ3JHEawB/7JAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
	b=DRX17J75DDhtVV2ZO+jqrrO/2ZQ4liqv5iUxf4ZC8Bgnk0ask4tdpD0S6CjQg9iLuNGz
	 6+uD1uNMgB854CU7LJKFgAG33TbJ8HaG3hIsJdXvTmyBZafFKgHOZfcOjEGQkAv+LErL0
	 4AEDt6vk8UVXnG0VZODEiIqCD7e6WynjnKGNZzeNH04OvBJcS6Hy8fTpvr7kT8ejgZABK
	 NxKTjOEbQi+MBjDuge1o22MUmOlvxjVbqbKQFITI45RGhVJJY9aQzy8Ci3hzPvz7dBo2A
	 bAiXmO3JPsX2jNa6048TPc90h73L3bw28iWsIFIP0KOMkKdXHDn/+7xXjMA/AFlJpYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXNpUG1t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XiWVBgiC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3327606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3327606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXNpUG1t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XiWVBgiC
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmgB2234455
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:50:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=; b=KXNpUG1tA66FflJu
	zQF3WyX1XalVVSQu3+VS05MxkM5yAaExi8zY2+63RGi0OxV57gy9wr/dS657AzTv
	WEXaecu4gHJXaGtjulxRriglpsUlJxph4Q8m6fw/V/TcUIiPWOAUO6svuLp7MYZj
	wzHWszloNKmeg7AQkqxa/XPwLshm99OHUiypu1EA3JU9P/ZKF9scgqPn9OaCY8QN
	H7RJpMF7YvKgvGGjpfSgy1CYaUVEYbawqBIRVq0RS0CQGjmu5NRTrpmys9LwsZ07
	Cl8RgghXHHXlFRPzKbFsM6F9snFwLh6LMR19YVd3A75xA9/ED3icKc9YY8LmiZJb
	ddFvtw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjutf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:50:09 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e18abec80so7936241.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827809; x=1797432609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
        b=XiWVBgiCJ86gxtzobhXLMO5g0NC0vdXNZGJOkX5p1/fe4/qk4xKA5cRQeyKbYnbDXr
         0ENdipqCDXbd2vdxM5Nqf4+a6UnfYpbuPl1kDKDSjt+YxczwNAh/zGu2SnQzmViSZakM
         4ZXydmL8MXA1wf66/ZDM3u2VXXnxC/QSqmf7TenDKsjYhC3kEoqSgi8r87oieOXCMqMn
         bfru7gk4ZzqfEsCSDVKj7cFK2orrOtcFWHz5l/21VPLGCfvlNon3vJitQ2s19BwRPIdD
         z2IS4oVRSdRwGiKoPi3P5L2w3km7cQDTyU/uEW3DMApN57kdiaOZ5MrAuUv0FB3uc0f/
         RQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827809; x=1797432609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrYkPw0KWnPttUaW+mnrxjUgGhEuVVCtRsq4F7nT1bQ=;
        b=qnIeQtBoDTgdzM8d1F+PTI7xedgoBrk+JC5sgx0PE55x2htMVuw3jKqG2ebtFcpSKA
         eDJ3Agzst3hIVRurOlmbIGtKpZENO7NqLproJnLH5GDo9lTdtof64yXJmwRxJqs+xOjo
         zRmwSFBMlgQlvL+tbW1cwqRp4i1XdL/HnH8jM53AsbhxvwU4KkIfxIgLK7K4usIhKVVl
         MLyhQhaV4WevzjPqhIWdPmO2WXQ2cluAXYHLO3JFJyOyLKvFpHT9EEjx4JrAENaJUUnG
         L8yDBno9+9/EcisBKgtP6qXJAQOtDrd8Thq8itOmBpjput2tbm8dfhrMkuNvbL61u6n+
         izSA==
X-Forwarded-Encrypted: i=1; AL+hErHfk0TU+hUVnF9M17YTrAoOxjufKQYQk/tgvg3yH1WSsU/sdb37As7SGMI69VEA55pgmCVrHEX/OQxEzLTB@vger.kernel.org
X-Gm-Message-State: AB4q+uEKuO9IZaPxVW6KBMDpyTXYtT579LGXEvEW2Mdx5b32hceUgeHM
	qd+YyR8E6VhfJfGkC5F3/UmQbddX4t6EnK88O2bL2GRvqM8FiP/QaBgn8eWNxFuGhE3NBuvuTE2
	JgD7ScTNgcQq7WmRWHCuXEvhZ2H/B+bpNcRDVlKFn7PDCdxCaa1XRT8ApnxlYS93YIH31
X-Gm-Gg: AZFdTZedNWIWeQLilssqgrfAp/sFY1jqp2uXv6j3n8UDjHmg1bHRrDutmn2e5XP5vI4
	NDeyWr9fq1aN0GsRUnk1q5Syh3OjdXUTqKAHo1tooPmq3LLR04330QZ3NKuElGnHIrbEp/dtzCY
	JnDJzf2h3h3GbyO8zvQj6tfH5n7RgrJXHIXSIlK2Y3a6drgjeSFJkjBDKVTaqrOr0D5nKcW9n38
	+C52sllEnk50McxZk2rzP8YQttfOukXzGNOGk8fl1WtKfmTrFV2ksarvY57hrswHVEskaIWsfEn
	mCDCFO+jYoJb/P9YiGfYrAF1mEHZd+Tde0VqXSRM04qqC5G2tdcSW+P9CL44QeiQX38wACBaOLQ
	RNjYqMYQDqappBcHOY3VO/qBOm/J4KtOlzYBYENshrSOq3leWJ886vu1CGNB4blkzQadhvQ==
X-Received: by 2002:a05:6102:a181:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db48f0d71dmr1008527137.2.1796827808695;
        Wed, 09 Dec 2026 06:50:08 -0800 (PST)
X-Received: by 2002:a05:6102:a181:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db48f0d71dmr1008513137.2.1796827808202;
        Wed, 09 Dec 2026 06:50:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm763303a12.16.2026.12.09.06.50.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:50:07 -0800 (PST)
Message-ID: <9af93868-d232-40a6-b5e7-b98cbd53ac25@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:50:05 +0100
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
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add
 sm8250-oneplus-common.dtsi
To: Frieder Hannenheim <git@fhannenheim.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>,
        Casey Connonly <casey.connolly@linaro.org>,
        =?UTF-8?Q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>,
        phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dSSAUkVlrzagPjBEHYcUfa57tLgquFeW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX31q89IbY5Y7f
 3bseoavxMuXCgxJWEj3oQV/HQRT+6bWcuWZq6LhNU1Ds/S3Ux3YwjscJS86l/dQ0m535rK73ziW
 fowrI1q5fyw3wRtFfXuzd8afAacikm8=
X-Proofpoint-GUID: dSSAUkVlrzagPjBEHYcUfa57tLgquFeW
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196aa1 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=WE8o4AYwAAAA:8 a=EUspDBNiAAAA:8
 a=RDJzJV41rLCqGB0F5dMA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
 a=cvBusfyB2V15izCimMoJ:22 a=6aV5INxNnvWGCTbEtcBN:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX971vn7/0Cqn2
 jqomtmRSicKt2m26a9ZXMhXAM4EWZvnTGSKKMMXhke3TPJj1doxX+6SgxRibLgjQDLot9b5Oeb9
 InGaTcSuu8e997d7eT1KfKGtjXYoLzIevYtJ0CTBH6seDHnY4tUjzGWI8XiXqgLHAipD24XMnY6
 E/NBdwulZ1jv7wktLC9kUZemMFOawbJu/9LSpQDyc1EK5MgsRSpr+pQ5X0SET/24YLxcUL06SlX
 3VGIBBjtBt3JvaTZ86jDlzkgSeellmP0eXzedr4XyQ8vAPzaqemz/6uOZW1bq3pxV1RyaFIGo3/
 CZqeOHyEbb0T03qMTCQjITRj6PdioeAUp1jjN6h52UvRF2tqx43OHEa8utTHnl5cRTWGvXil5zh
 Nbslf24sXKLTvCsQCNfSqzo7xgDFkMRYccPgn8bQfVVmLiWxtEqCZO19+o5aQE2Nwzg691Sv5D+
 JStSZQ6oWcJ/cp6yQgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 1:02 PM, Frieder Hannenheim wrote:
> This file contains common properties shared by all OnePlus devices using
> the Qualcomm sm8250 chipset.
> 
> Co-developed-by: Robert Oscilowski <drgitx@gmail.com>
> Signed-off-by: Robert Oscilowski <drgitx@gmail.com>
> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
