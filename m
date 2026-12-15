Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321024;
	b=0YVLQRgQ22Lp0urclJ+rbCxiORHG/yClZI80oqde6wEpEFllHJQO+D4xdhC/SyzYOgGy
	 sO9fgWr4cTX68WT9Lw7ZDuXX+x6IIcJh6xhPFTM4JbZU3smWF48QkCviTR8t5xRXPj/73
	 TnC/blHkg/wk3iqVuoQHmoZRufbr/6GRHwkAVfm3m4acmFqE0kpmZcnp0qOIsGUe5T9hm
	 ku2m6ToOV8Ntl0RsKewDr4dBwtUxg2LO/t6T6sYUExXIzUfVQAxbFvGlN1LS3BZeVBJhZ
	 DzOWeoaR0PaAwWdKD6DCJmVtKlcQq2C5hngLUcHPy48tzS/0Ial3qZwqTR78BDuNPgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
	b=nD+S74q9uNyWYV+h9pr+e0nqf57vNN0PI1sI1khpGBfx7H08JXbZRZ3+LLlEbEKsQaMI
	 feN0yS4/z9RSxmhzByLglR20eXvflBMZFKUlvmqICZC74jUpYWY1PH4RZ37KiIjkbDvGn
	 bAyptMtjGq5yuJMUKtKyXwgZshyTQ1ZZDs7+2xMiAFzqVo8Bm/CRIvkoYnfEA8FsjirHG
	 ynVCOh8U/oU5MmXoiS1AI7tPKn2poytXRWr2Z7ITWg1Sj4RVQeJwMlm2PnvTkSOqk21js
	 Sq1SejjsmGOpuGg3V/mwyuWSVC1JNWcg7XvRAWSEBRajJh9e+52kRLTFaFaU3Q46kNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a7zi4cQN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAXqLg6T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95FF606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a7zi4cQN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAXqLg6T
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GQFu3215756
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=; b=a7zi4cQNsExDKN3Y
	yBhVK5hLAoj1YAXy1cyC9uK5IH/ojy+VDvNGAKa3RS7zkBXCoaJDV3lZrFzMZjrn
	nrN0o8P8SW9NYX6av7jTwUWIPgfC37OsT6eWfPqL8246/B6ahdB3XSETzKfeoCND
	XSO90uFquzPqhhmOEYVoloO9H11Nn9PEzEQpscW4LX9ad2ziFBdBIzvvoeTjvxny
	QRhJL89qkXD+PIP9lgOd4WPxwoATon3qfaCSMk7zx7Cc0lsoDgrsVuwAiNCK/noT
	64yJQo53rpxRKelVqmiamsE26sNTC8SHVKCgn4z/CDbaOGeYC7S2xYakER1caIj/
	otI1PA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt0eg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so559052a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321022; x=1797925822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
        b=gAXqLg6TFd4ZHwuBqhyM3uIWGadJ/UngEM1878SHkvseASzHu15wYMdvduDdnqvjrM
         dqL4T5QheLpQUsIu+BPkxA8auyrVNR+gh009aIgEhEXV/gCD7u+t3nfa33PV06L9vXk+
         QnQba2WzUbEdYSPNX8dcFxyEtimLzpPu9BISuNtwrGcVwFA4GK2yGLXTQoUc9PSaZ6n3
         P6l5PIcZLdEQ02l9eYeCgN0ELTm0cmZUBxKIa3uFnm/m+wRVnSTb76z47ccCDBEVGGau
         N5tABVvBaSoYuCumQEl2vSFED8wQXQheaqkwj8fsAK8IiRZyhrkc24O0xd4kOBIhr69q
         ExZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321022; x=1797925822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
        b=ULZRjO+9gPxoo1+zL88wryTpEIxSVu7ACdpqIfaf2SjCTD7HRsJvP3Pu5eFT32QfcI
         MDyTAy7/jRwwfYQ6rMTo80F3l+5W1CjHcbugedhdvJibRFxzDl9DK8AG7LwDBbmldyRj
         gqSuyoz7/mnd7kw+5Xt7qLb5jujKaKIHUSHBIIdx/AbxLCjXCUkbKRkd8KPCr28R1cTh
         0muGS1Bd37RUnpqK6cn7UqLZhDkyITUQ/OsqoNghqj0psiwHZbxa9HrY+nwWyVhcLj79
         c29gnH79pX7jNHpmJUAJrNi5up4XUoFh3dbAhrY1SLzHKrO5LPHBuWBFJHKgx88TbMVO
         Krjg==
X-Forwarded-Encrypted: i=1; AL+hErGZlCfrcqo9D9hJjhxVLrPmZghwNaJgkA3+6y/oXjWdQJBPIqNQCEXyJqaGirpzQblrsTBGZ32owVALFQV/@vger.kernel.org
X-Gm-Message-State: AB4q+uG0Ec+WEKDhgOjOIL0MLyHScq9WYgkli1C06icJKMkkhaFRo+TQ
	/YogocTTuhP5iKTTMpPyHXHK8z4Oy855zr3iJ6ZhbHWh041uhNegyY+Hg60KltSjAJoNRxQTjoK
	zK5Ly9n84B8Y5Se/+ZfHJ7BEa5WHyyBCp2zN7j27DrGMfM+KHa4PJHKMxeEIoKXlw81mA
X-Gm-Gg: AZFdTZfmTERpSdlwBh+Sqt68MIgsrQqIVJJwRLz4pQnP32rHqxBgbIVfKaNS/7OFoVk
	iJRJn5FNO7amHElNsd1FLUChlAoEcOjDDXGd82puPmqfv3pwHlyhOKB7GsY2E/AsVxO9dvgMrRq
	GJb71JbT+O6HC1QXw3LTvVV/Z92JlxtbbYGMCmYKE6vGfxqw5mYwu28m9ufAF1lN4iQPV5v64ow
	EWaA0DWG1J52U99sJNpz3HshTaq29Zzz/pvMUbz9HibMd6VlnRAqufR91e8iJ9Ge2N+Ap1HYM+O
	scIrAQM/vHw0eA+mNH34h4robeJVQb0GLlfj3ttl6t5Fumqby8l1xoNoOkHEneVbbBpYzgdq786
	GYgbuZu4iWoYByjciNceOI/8Z8IFpXELZwMOcn35zWFSoYKCIQyRWUW7NW8D0wykZHbZpQfg2AM
	v67N8pC/XmQC/C
X-Received: by 2002:a17:90a:e70e:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b9314d8de9mr1353439a91.53.1797321022146;
        Mon, 14 Dec 2026 23:50:22 -0800 (PST)
X-Received: by 2002:a17:90a:e70e:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b9314d8de9mr1353426a91.53.1797321021673;
        Mon, 14 Dec 2026 23:50:21 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93074d5e0sm1743849a91.2.2026.12.14.23.50.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:20 -0800 (PST)
Message-ID: <a159bb7c-736a-4860-9635-3e7f5a773288@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:16 +0530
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
Subject: Re: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX8s+UVXhIrJQR
 s5rcIhI5ezTWWnBBrmTgpzTTU0FGdh3aFm9xXnDv6pLj0mOcEB++CvAneAvYOX0Z/J8bJrQGKk+
 jEkvnYoNHoI1IXVlkvZ4KYIf1Pz+NyU=
X-Proofpoint-ORIG-GUID: zOrAqF9hccJxNt134nc7aOFmpPvqMPzE
X-Proofpoint-GUID: zOrAqF9hccJxNt134nc7aOFmpPvqMPzE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX2uhCU2RguFi/
 ma9ydU5pfVwj+8JOjY6MLcfe5hhd1+GXuO8hS8XkDR6raX22DTfQN+/h9agahuHVDnBmPNt9EjB
 1vfx3be6iCxKt/sqHFXoIAIocIvrH765Iqy2ShatSTIiTjuDok2kRusFFyo81uK6yOKvdxJgnIV
 YdR14eeuTVbFk71Rhn/8MzM7J3dC4ehrMNgc7UsTS4qf4bobNjuG7iVqhI3S9NjZioioMY473Xb
 Lk5VN58G9qyEaKBbFOKdI0EUTb4x44J8yPv/bueRqVFm47/6QS9d+xzb8uU94g0rbTiyIvSmez9
 xbrgF1uizCfaQ5bn/naLgAorTNQJMFVdhCcdVZy1MZsEkIGqDE9F0AVAUYY8UaUKG7OmLZWvAPw
 TQubSZDc2aR32UK1jpuCUMnQxcE2KeZRZjZ+7iJJZGQtV7UM3P9ry0X8WHmIrA1WamqCMSPqqCI
 CKFqLjuEc6Z+o/rresQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20f13f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
