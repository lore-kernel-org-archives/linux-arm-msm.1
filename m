Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336073;
	b=iNFnQMRVSKFa7U34J+Nl3UJxRfYZKiOg699c+ICyIEwREEyjLlK+73mlOQj1L66bmm8B
	 RqiBdigOlcyL81yPOa1YkBPsq6vDyLIvKOjXyNglqNSH5MEXTznVdcgJkhu0lGqyM95sm
	 0FICvvUvscc/j5a2DsJUG0MP+Ae49e4lIX31VLHuHd4ICIwOb8muI6vJKiQUnLfeyZYFi
	 vLhAWK/oige+CR9kzUmaiNJ9LqUAU2PclfuntR0E9dNkuA/7pe0m4fE+W25Sl9/N7pRwJ
	 VjukxRudzyyD3RHCZyJyb9RGFV5yHM1glylx6yvPnQxmYQ5tEB85cvIZRhHMLDWE5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
	b=WCjIIjwyt8McfNipRWrqN8HdbBCKCWELJh/NORGFfIjGMoiwjNvNJsz39yjdD9FvtC/R
	 kTh01+Pp1hE5EoIRd5hRlLTLIXwF/ljjBYy5qPoAXz5SPFQWFsUzY1abRcCVEfjU6VnCF
	 8OP1RqAwNvXrRKaP+CUl02xiz/vJi53mvVH3aB2p1m0ipD8pRPWASLO8Aj4yqfU82BFbZ
	 Cedv9apsbEN7pIcYIWFgdjqHdkkafRwODzirg+usJe4BkkEK8sgDlqs4rLNwTCicnAVE8
	 uhZAt7vStmSbVKYKUbDwuLdjUCjpDlJrFarc1OHCL+/Q14+IvVQfX1rLA2d8vaAsjew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AY7oj9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U+Qi68cG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1BF606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1BF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AY7oj9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U+Qi68cG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U81j2434314
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:01:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+k6fQ3EpCbIfQd6gTTK/Zgqv
	wKG2E9Zp4dlQ1x2SrO0=; b=D4AY7oj9p/+jZjN5HBzXZuB0W2t4G4qA0d83MsoM
	kYo+Vb4fdyPPrbMKHARV6FZdoNWFk8hdHGCBKMlP04hBWVVbyu3HglUZ23cUN4An
	lZqsbNolnIVEoEEkmFpy5oZ+mtCq44pDxIbWVUUXzulpJrr/Umpe4Lnz3zMPAv+h
	6PPpxDZouuoc7mFrWqIPlsvDwemaRsa8EajFkG08H4xhxQCkTcauGe1ZmlR8BYLG
	wifQoHEwd40G7WhDX7/UdEZ0juN/gGJq1nvmN80oLCA7n1psb2vN5C1NG72tNfap
	EO8fP6TLkp441GrwhIgn0bZiAvmIxOdKC6wUuJfWlji/CQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e17wm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:01:07 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55bb7f70b06so16056741cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336066; x=1797940866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
        b=U+Qi68cGx7OoNWYWP8kDaI0KNxU0ZPeUpFuDtpJBwAtk9IyCdNNMAWVonN6S/JxyPx
         maTmJtlN5hjoIpAeXrq2KvVZDOndqvkWR4AlNeVLtyOHAa8/epZvRnU98uCwHxgl9A2v
         5YXK6Wj9X3ZnB1cAhqOA9VnjpEJN0D0JZ4jAb9s8uwbn4kEWAIwnI40Dr98cAqUdA0Iu
         sr8pwKsocno1+SaQmOQI4bKSZyatqIS0fAJ3fZNuEP+oul3kHoZ3PCP2ByJeBGwQPlIl
         3qbxU/HYXElQfnilxxlAfp+ibcbTyEmQcOcOrxX3ae4EcKahbgnUB8gu7FkBCgl/SGlI
         mfvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336066; x=1797940866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
        b=IgX7zhqmDo+E3BZIWqydOA6Tsaf7GNqATeKgmJF5S0azG2pJHX+h1nEXyCpYMjlgBP
         L036t1uAO/xNE5CSlDXCr0ET3EgBeySb5uq3bp4nyaeb2epMhahzYxnxaBd3pCVDxTX4
         Ppwcp9JJql7jQOGIYL2awvOIdWR8KNnuORhb+w3Xph2pRErpO4FApWxjJWhvyg2bWnI0
         a6JJucXezSXYP3Z5H/2+7DHgS22NPgkFbtUPYbKRwn3oRSQ/OAcbP8LDMbI2BbmvB5tD
         wWVSHncganIE05Yw9GgHX/PBGpcWMy0onINniiYa0QAgnJ9dHbvy67uhkUJm5A9mYCTY
         AK/w==
X-Forwarded-Encrypted: i=1; AL+hErEs+y+/RpDBdk1g3NdZG9dzHYBh7wL2hq5kSe7tSyIrfJHGz5pKPTL3R0uf9zU3MQh/exUHVBi+nO3331iy@vger.kernel.org
X-Gm-Message-State: AB4q+uFqzuTy2O1KiiPKHDFfXFiszbK+YSJc24lUN9wImQqAngwjt3JN
	Y5olf0eucGMboNcfZIvAYIpptAy8lgMs+bS1qRPBoUtQce5MJpqZweng0TCTj88ftHzRqaIjyUT
	Rq2L0gRLAnUX5z2PCYcYEtWl5STG4QUp2QZLA8d1Vkf7gUKURQMatAl3lspckT4anQk2c
X-Gm-Gg: AZFdTZdLwvTkSOmQ6UPuNRkwVAmlOVl1RbTbYpFdAc5LIh4Uk+3YlhbM/lLsDsc9QHj
	xendVUn7LoXTQtwH9O9xxgCY1eaqvpyr5VMC4yFpCcoiXd/q294BfJ4ZR/YWCC7y2UFAJU2HDw4
	3duq7GUSQ2EkXSCdU7/znrBa+ggXawRF3CNJDQ+jMtsh3XhaCNuxUIYTiFtkP3LBeSB0qz3WVAB
	FUikxm5VSoQB8plfqNOavPwlsid9rtFTkm8sqMP8jQSlKaIKGlUp24C3BMDEi7Q2QuU03+9tiIB
	ENxL/NlK76Th0LPk2mf0nmlbIwdF4J27u2JYclqJyFwnC8HQJ9ecCFiOLuabKelm2GzX3sehQ1U
	Bwzgo+3z7PAxwKgqWGK+UJfenepeFLhVVPJkihN59q6mpYC0WLWc1+DrQaRYMM/VyHyBew+zH
X-Received: by 2002:ac8:5995:0:b0:55c:22b:6b2 with SMTP id d75a77b69052e-5602fff3097mr37200551cf.7.1797336066227;
        Tue, 15 Dec 2026 04:01:06 -0800 (PST)
X-Received: by 2002:ac8:5995:0:b0:55c:22b:6b2 with SMTP id d75a77b69052e-5602fff3097mr37199841cf.7.1797336065558;
        Tue, 15 Dec 2026 04:01:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e9eac2asm2816069f8f.32.2026.12.15.04.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:01:04 -0800 (PST)
Date: Tue, 15 Dec 2026 14:01:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Message-ID: <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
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
In-Reply-To: <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXxOx6elbfKOmm
 /hzqpONVtMLkk+kt82QK51wmwsod6d6THqSHiKVbPQkvYNCEVG/Mp52mc60YPYaohgtNpTdZJXP
 vPQPLb9zrP82iC2yH6ECn+i1DigOkvE=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212c03 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Piwy3_x8gJv8BfUlGC0A:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: GuReUkr4moEKXB_oqN-C31ifTUOy4YsB
X-Proofpoint-GUID: GuReUkr4moEKXB_oqN-C31ifTUOy4YsB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX9y0wgoeLFH60
 o7nejUWjSCIQx0Css0E/Zmbuxjm/sT9fef5AciTIGERYADW5CeVcgCjoh9cW+mgm8hQD2xVOlfi
 Kr7qO4HPTFKA+mObW5WQoPE0mWliR+Cpi06TpaEkPDXYyIJI7coW8s4rOijlEQsfTb8U3r85KFA
 oqfyPbaeorw+sNpy7LbyZrPWCm6tKxegUBfjumi/z3/eNaOcGhrjCduyk1mIPtUBLeqQu8wS8lM
 8U0NmCflTvKThWvxxdivEoNdLH0QabbRtoXG6YT6xbKxpt2SOZoCQJJWU4vxjAHM20zrWhVYVT2
 ilIGyMeuZqoYEBDC4hfcsvX/CZQ2ewgGRwjOcVSy/VYTRAgjIK0QGnhs2Y2jTq5Kt8z36ZiMmY2
 ZF8yAhxnLeK8TyRJr5XqhdpFruL5ajlHre9/W8k8a89CEcz85ZOaIcLHU15VC42Ie1b8BIGLZyn
 NhqKdcDWj6oFMCvIFBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 26-12-14 18:44:58, Neil Armstrong wrote:
> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
> 
> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
> controllers, the HM, audio and AON controllers. With the audio
> and AON keeping their iface clock enabled while in use.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

I'm a bit worried about what Sashiko is saying about the CCF
prepare_lock related ABBA deadlock.

The patch itself looks good to me otherwise, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
