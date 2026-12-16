Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431286;
	b=KFcku8agQoSbo0+tjnkFAbNtPqEBXsYnDZEBNHlzXkVc6JtbF3srbVqJ8tULfaNCvgiy
	 JFycaK0KjP/JEmwn3YYxAjoQPmdNHrQA9/1unMP80F+661+bQQwwzlO7iyHVz+I+xlf3k
	 qCEJ/fRvWOVfp+67QU9TmnBUUgJgLF6WWmLj6AxLzq3gUfROlFw92iKQglJfUdASRl/Al
	 YYh6PsD18MANixUisWQAO8In+YDlgoMWEqZyu7j1Vw32jaWLP4Wmx6KcbUmoim1Ik0Z45
	 0bLoUri2276tbeeM12hzW92K2OkA7BGb+PB0nlo7vVYWUABG11D/YhXRoDl1bSqnkxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
	b=IeS0LfuqFguUEgp1G6a0W+npB9eXfXAEHa9oqOSML5cxB6bA5hsa8kbMRZgymU9wR7zt
	 lXPihmzdb1V2osJdVuosdKuSr+sCexUJNrgGp68uUbOAX1zEI5jigpYspdsn6TXeb+ZBL
	 rHekFyh26j/EeYYnuz8F03AGZ6KoWfHakgKditC2mYPgemDhOAvwq4Z3XEI3gditFPQPH
	 MdYvXZrE+IGAJZT0n6mtwTYulAp/qWa6PhtUO37/MVb87d/Qv8TPD4AFNXjeJoNYJ3awC
	 zDnew/PnoLT1YYe2LDZsRQHckX1M1BPnAQPjyocAgUtlPp9qubiSSynORPYon4fUvyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZVbGN+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf2Xh3zh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19575606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19575606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZVbGN+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf2Xh3zh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFbb3909904
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=; b=cZVbGN+nyR5QZceM
	atUrqJg8qsKoTASe/LOnOtkSYLZYHnGan6TvqjAPBOOFQkAJJX7KSCghazzlmqY7
	emYO+nUKgf6Z3oLDtaIFA68y/uXieGLoS5s4FodesfmrL8pyYGCRVuy3r+O6ZYHa
	r5SzKu/3gVmj3/W08kd9UI3NimLJR+G1Oe7ttsdToUfBhvdYPAteGhjvz3AfW35l
	J38X3w8nvu2U7pzbH1mpuPoR3YH8McLlRN9S0qHlUIUu0IfW/WEUxsMbVaBKIOg6
	Meg8C8kRFV5Lwrbb4iQ314AGHU5qVy2sTYdhqREv4Pt5W6XlsYosi2jJAL69FmEk
	Gj5Zew==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh353c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0282786c5so146583e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431284; x=1798036084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
        b=Hf2Xh3zhm5A4R3WdEvsneQGL8iiSg413BKRxe+6kN8lOCTjHEQyY2sNYIZYg+8aHU/
         wtU7968NWdGF7mlX/CMK2eP7BkgqxGnIbSsO1tFgl8bPucgLi8KO52PyAAQVecEMO8Cq
         xSDHsm8Kvz5l+VuJ7tf8LHIwgOtBy9iffPvCOflCFZpYC8ATkx/ZqyPCa+ySCyrGk9QS
         jUIk2QhdhILRvpjrH3H9Py3O+1L6zzzHxrzBszypSApTdRdRdKeXnQOCofZAvxNfV9xy
         LNSm8nHkaxUXHPIe+Xjv2jqs8xJQFXqv/8tbNwn9+JBTRevn00PQwS8R1WibhXtFbOEq
         XQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431284; x=1798036084;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
        b=wo3q/oVTfZVMbA6x7Bz1t3BPaBJpapPmJdZlUSv7vMQhOaPWJuGkukWIVIQ0ADua5f
         oZ/z6OyH5Zl+3+KEos7N2bk/N8vaNC0rMIO1UWFNjWIK+c6MZkWEAkniGcMRQJjAyauk
         W1buXRdAo2hhrrT775HZhoZiJfBuXiRYe7blAG/YamLIBJrOiN+ffJGtikzRil7SZy9G
         hnvMJWC3Vh/1e/0oex0vPCCvya87ClI75pjLa/Od5okyoUgr3/sXuLFNwL0oyaFwhcJ1
         hC4XlXZeWCTA7iw/6ldDPVthTc0Ggj9LDIX4DBtYUedO2ZZQwbmlT1hQ/4BaOdLFwTmF
         R6GQ==
X-Gm-Message-State: AB4q+uH+TUGPkI9C4il3GlMEmSTUu2611PvS8uZ/UrWL11G2/Hb25cq4
	ZvaJIDvq5l6P094FPihD5r1OdxncLmD66bTQLM0JxWeLR0IGLSgHoUKqGYJidMGCB4Rx1HCMzZY
	+GaSjLtlGyJguyYrJpuj+nxBaEOM6u3ZeOB9oRPHq01jnO0vTgbkJxr65EHhHAV89zZhk
X-Gm-Gg: AZFdTZe3J9pN5SY5tpj9mRtou5Dq2xr0mJ0Zb5IoOmY4G0zR9A2iJ92CI7jARKEqLx/
	v5gw5cLyr7LfpYWxfSoJjb/wnPwBbgRgpx3CGRE9u//Y6uGNysDT0uF7gwuiciz5Z7ELA/XmV7W
	p2zEclbVQTyniSTiXXUP8XvU3e98I4to5zxFFENHkWHYjITmY7yUPgQpeapSwON0T7Ia1Sz/kKg
	dZ2TCiY1lq79e09zVbfZdL1OQf/hphdp1O8b5Edx6bCS1b4fidkoFuy1GmIeoh5bulSDEYiG2ff
	wpNFlcLFx4WEzSZtndTv86fzZBnH/NvMPZ/xmfz9CRQmJvnj2OhoeF8imHrRGKMX76bUf8ZdGtW
	SnoOrwnsPM9qaaQIhFJkGDgTOWnXf7of9x3ZWvicO3KsZekAF5OMNSIrpcOSmZiSwACXySMVTfU
	g3Y5CNtA==
X-Received: by 2002:a05:6122:489c:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f1ab3de103mr1947153e0c.1.1797431284329;
        Wed, 16 Dec 2026 06:28:04 -0800 (PST)
X-Received: by 2002:a05:6122:489c:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f1ab3de103mr1947098e0c.1.1797431283838;
        Wed, 16 Dec 2026 06:28:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90714sm84111366b.13.2026.12.16.06.28.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:28:02 -0800 (PST)
Message-ID: <ea2004a7-4c8e-48e6-b967-48f1f36d8ac4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:27:59 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom_wcnss: Request the MX and PX
 regulators on pronto-v1/v2
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Val Packett
 <val@packett.cool>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>, stable@vger.kernel.org
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-1-dff86afc652f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-pronto-v1-send-v1-1-dff86afc652f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5qaPSN-DFNg7OqcD0x2MbG0dB24sWm2m
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229ff5 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Knk3v0qlAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CGHat5Dru42spuiElNQA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: 5qaPSN-DFNg7OqcD0x2MbG0dB24sWm2m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX4y2TarzkZanQ
 yLAqoex5QfH6YHYCT1Ou39BQh2Dhk9BBn+EdEOO7xsNr79Bbx4yOZ7chlcVC4mv5DDB6r431u5S
 5PXMjiXNyrgk/M3GBhaha/TgorfimtU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXyZGVNTLrdBvK
 aSyIUB5j7RMjBj6WxcVHVw0FPj6CcWCXyk8XAbT12stFp9vo0GUe2yi+6fCpaw6XNDwzr4fcyV7
 XUsAUrS5jZGKOBDGiqvxNdbmk+dh5MHSFQ1BdFHchndy1/zpZ9hpXZq2DErQvTKQNJyh1OasGwX
 U+M0yQVsHR3Xo1PY+CCV2/A11Szn+iP5b8M/lWInjJyKIgbyZji5wBEtTPdIK/Ah9UyOzpACj3P
 zy061hxrDftEV8CFjX6IWzkX3UZGnYYyDR1cnSgKc7AIv8w2IFikl781iq9Wu7qTLnkTjLJ/pGf
 p92LgNq9SmikM43Lv1Pma2YCMcfpX4+gqbJLNTMzrwXiv3XdyDP4KmXTi+SdF70PSoqM0S0zVUp
 Fh+LQTQWhN1qEVA3olfmkAcHhMJBThJjIwnKqZ32orj75whgJ/EzpmXRBipY/0qRCkaFuUnnCJl
 l5TBf04lVqqi85njPqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On 12/2/26 2:49 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The pronto-v3 check added by commit 3dbc90b9c22e ("remoteproc:
> qcom_wcnss: Fix handling the lack of PD regulators in v3") compares the
> number of power domain names with num_vregs, which counts only the
> non-PD regulators. On pronto-v1/v2 that is 2 >= 1, so the PD regulators
> are skipped there too: the driver requests only the first entry,
> "vddcx" (a dummy when CX is a power domain), and never votes VDD_MX or
> VDD_PX.
> 
> Only skip when the vregs list has no PD regulators. Reverting that commit
> would bring back the pronto-v3 out-of-bounds read it fixed.
> 
> Fixes: 3dbc90b9c22e ("remoteproc: qcom_wcnss: Fix handling the lack of PD regulators in v3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
