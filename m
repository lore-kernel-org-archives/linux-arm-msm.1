Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506634;
	b=MLIe0qfn/5z//KSRotSh//T/9nxtaQ1sYwcWjJoWyZhrSNdD/gLJXYva+65I+gEpumDK
	 Te2lk7MiXNtOMxgRg+sKNfiy19IYsOxRC1Ic6WSBqGVC0TEBQKSAQf7n5D0Ied3OySCQO
	 69A42wmcaxUcdmSiZpIe5PRobEEPkFhsAgE2h6gVmvyZfXFax9B91OOGHqdJ92NA+UEsT
	 FQ4s2GK4jbJc0H8ODz2Z3p57rG+QRC97ZkLEbPj/Ju1KfSkAT9rQVT5G2u3LkPRP0bl0g
	 gjKVKkuBdHTJxgtGcGueQ+3PAVQF1i2P65kxVDQjhATMIqfXuL282MZ7hVKC9UZ7yFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
	b=hldeugNe9CvKCxINYhgjUPh3OnkLvZZwfMV2hE7Xg8gNs599sYZkTbi1HjriYqXN714F
	 hsBp+LKzt8PJR5jXpJ6FriXuhK0rdTmarUDBEXf7Ty/Nb2opOi+xxs6WjE58tcCO4BoUO
	 DZrRLQu4woPWRxIMuaLbZUYwkvPblHQj8WQnwy3+4Ax/CmJtgk24jIJXVe9JnUkVgyIFJ
	 YtuN7Mb3664NBZyR2pUEdW/Z/QpUxwRtvSaAVSwHlf3l2yGdj6QmpE5KNLVW5U0QbNPpg
	 nbLPFfwHqy31WGJjfsJnbDeEWIhln/ToTIZvBeTUUCqr41E1gYs5z23ks/kHLdlOirg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bl1ruNbd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXrDCn58;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA5F606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA5F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bl1ruNbd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXrDCn58
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBAsRK1285579
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:23:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=; b=Bl1ruNbdG0AnVrRu
	ydKkcl0oguvmedcw5OJ4U5SyBFodXkXfOkQSGut0xf5OKvTL9F6ghHJJ2LTqNnwV
	5Ly19qQzB2Dsg9jnLFp9DRga2uroczA9y1GsAO205sW07zCSY2CWk4SmoGRQLEaw
	nx8/+3X23j69uXBguDzJeAbdbCOYhVl8aZYOUxGXDYpadcQE5Z2N+2gomQD1hweG
	RBDVY2Pg2yDYMV2/OB+nbOn9ZoxHsblnCJZzzGoUttLof1j0rE513BNKUNIB09NQ
	ofX/bwI/O1g/ilrRsojeZXvlsz4x/BMMGjaGXURTI/q/H7NnZq35/dprfFHKzJ+D
	fU5/0A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegfff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:23:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1818041cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506631; x=1798111431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
        b=SXrDCn58tO8pY+1FzBLINgOqA3Svoa0i+/cUHpUUfp1CMIqQ5AyH/pT2P9RnnpwkK2
         M1sauVdrPR38fsEWxCPC/T+/j1Cvn1jv2oqUwwrX7TPQC8KiMBg3EDCAvAK1gIw2ohof
         6V1WubthnFDyhsay9N/RAvluI/+ScScfqd+WsarIjgsIxLVTcFK1AcFO2t5NXalT6z5p
         m5q1Y4uKvJe3NxLFmAz5JW24ygQQ3pSfbDv+YBpSMQOV4Brp5gj4UUHuBQbpw7TZSxTW
         718Qq1bD+0gxNT7S3bKwkdJsRVGsOT7MxMeZJJ058cNrCf9TwfQhZbAcLqnPws29AWzG
         100Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506631; x=1798111431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
        b=u0Bz9PAoikKodt8X6ASbR5wj09CgyErFF1SgOcrhfK0nrJwKhEs2LrwhOUnE5qDnML
         Rldyy6U1fU6Kc1dZ1/atG9Vv4ftpvO82lVRDzaBDFH8d5cHD4J0zcOnqnVkOy+WfR2su
         Wo9YBxpqrfkvDNBvijqq6EpniL5mMuQKtjZKM4xUVWVnG3qi2odgGcuv4ZbME1PIcK8o
         JLAxYJ/KFUPZDmkEGslt4YASeVyfKJlPL4HVbI3mI7Zdd6f9JKuKb0KZomTu96+2wn29
         bF+FrzcapLtjSl1FX3gAQpUmqGScJB6MG2lUgTk31rAQSyNU4OZF9YBbC2in7jQUuOFq
         qJZA==
X-Gm-Message-State: AB4q+uHNQpGnL64NIWLUbg7mLWK3ffa9XHWtHSdTvVVSRmbTM2RInVJC
	Nvu0/0YoQgwRkrZtdWjs4YVQ/QslFBwOz31D0LQXseonkbWOwZlsTGdnUDt7tmIqyh3Lss5cajp
	yalhVUeFbeYGXe+KEUg6SFV3fxadJzuzo9jvlN4nMsrkcWXo0IxPPb/eG/aYECDwbsNAt
X-Gm-Gg: AZFdTZerz+dMYGrhRClIyQvldisPuww1fgPbZDUSMzjAHy0/CDRWFsJr/2he56Cxrhy
	78Nxr6DkElDMYsq/BXViKd9vS8QSl0Y1d7rik/fYiiAgh9ReOtAhoyG1UcEIqK3YQf+bVTVxwvE
	9ZIjgrJLImvKYX0C8nJfm3Fq0S8ZnP28T+lYBHkIOvVfo4e79nyTJZvbWBjO6ljz30klofjm3qZ
	te+5hzrYOYKhRSBIx9NZ/aSlxpWp/xP2HeQv3dPmuWZHc6nYWJy9DiI6e+10G7TGkps16z7YAzg
	UQFgVqyF01rfrOSMx2zUKZnHhPL/saYtrrecycVuQA5JzWiV4CzLHCHU97IitxRgbUqHYOOXigB
	6OFzKNYfc8k1QIeZgtp9+bWZSeurKdO2Lg4HLTnV5vPFkAI2JWpn7O7yURspSAfz04DHsPuZuHR
	c/ZocMcg==
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr23299811cf.2.1797506630703;
        Thu, 17 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr23299571cf.2.1797506630292;
        Thu, 17 Dec 2026 03:23:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm35311966b.58.2026.12.17.03.23.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:23:49 -0800 (PST)
Message-ID: <2a26e789-b26a-499a-9eb2-fa8018e50514@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:23:47 +0100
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
Subject: Re: [PATCH v2 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX9V6KDesaZJlT
 k4BJBEwya9f5tWXL9Zx/8o5LdO4tFHyf1Nh0PN7ZVsxDmwO0lGil66MW6aQGxWXQVgS72777R0Q
 QMaCXarqQ7C6xuJEJWbHdd/qoj7rAoU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX4dsDt5lCUWtu
 2e5vtYOXs09Y8ifFMQQ7ewmXiJDB2qEvlN3wpdXCQR4RMhvQAjrjOUuzm95LVuNzrWAs6GR+7hF
 TjG4E6gNnRZMdlsIUWc4ORe6y4PcLzAl2kc4BktO1GPiBAT0igEvPq3bTh53i1SUhqwcfjjeJUe
 NPd7ZfyaMxLcNFSF6oDUU997OGAz7r7oDGlD0VRtV89svAFBjdM3cpVdJlzeFpel6UyswqiDqDw
 l74QADZ9Tx/kpBfbxLlfNnCz6pumzZHMzrU7SuCgACiQglqBuSo0X9EdEqbXdzIadw0VhQRwHpy
 LkWr+pX721wvzPOdJZL7ie8Q2x69sbLBfXi7AU2TQn5zF1KVtCdbdO3/pJP2fxJwSVK2Z3ievdB
 NXskrNJRbF/K7e3YMsWVJjZLla1gFYkdXGcHoji8Y9KzSsRHblnUR7lk6b/ZxRIu+eh0QNgZ/wC
 Ha9oyPuILhlg/rMCgpA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23c648 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=to9PWu2TfOAR31G0D60A:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: MWVtflkgqlAZeXVzFqneRfogEoKoIgTU
X-Proofpoint-ORIG-GUID: MWVtflkgqlAZeXVzFqneRfogEoKoIgTU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> From: Konrad Dybcio <konrad.dybcio@linaro.org>
> 
> Add the complete MSM8998 SMD RPM interconnect topology, including all NoC
> providers, global graph IDs, local onecell binding IDs, QoS configuration,
> and RPM clock resources.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> [db: add the vendor bandwidth coefficients and the CPU route to PCIe]
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

LLM shows some grumpiness regarding regmap_config.max_register

Konrad
