Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140453;
	b=kBtCr6uVQlHe1nvGVXh0ZWv8CfHWHcdwshUpZ3KEh72HaXpvQtESJu1Jw6eOMBtN8j+u
	 jI5fOLOcaO71qUVfd2h/m6+moqMdZTWex9YjQJ5PaZmKlk7qTkCvKmAvj3eVBLhISHLmU
	 OQnmKSgv5Wwc/mQzsQbaslXhXxmtX0lfl+RsyXHb6EhCuWbIt7fSnd6ameRXpBGBQZYiA
	 YihLB43qgTDTGtrCoYtYjZfqPh4mLv0DrnprkLochL6gukR1ejzUEi2n2pTPFaX5+AiZ1
	 qStrgmKHRFHSY9SdF7jHS7RZl3MvW6kYy6+H+Nou5PE5VNqNlPNm8Wtx8Dufnkaa/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
	b=0BBgAHQa9WmZEQV3Y8tzBleY7a0Vtkl2UUM93CvH0X7dUClXkDKOTIU8OFvmnSS8MyaG
	 YT3tlKxX9s3A1t2+hk1za3a79l7QAB6Pjk8ks1LH2BVi7BuqXgS6G3drBeSBjO8QxSooX
	 ul3s+hLFeSrx9KVDCLXAYnTMGOj3sA6CrobEg0zK7GTW9ywqULVZa4Pfi/yrSO541HW99
	 2XJCZGQqyQ+2sbjw5REm349LdNp1S8zRz9JTBsJcBJV6hiyszQQ+Jfvwm5XVIXZKBKuUb
	 xgExH7tRPh/V/FDCpK4xL90q3k/u8M53St+58ObENIrmpdpXL++9h5zF2CyPh/y2Iog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxVnhV5X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWwnkRJG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB962606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB962606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxVnhV5X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWwnkRJG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Fbh2931598
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=; b=HxVnhV5XHoS8NlA1
	FU/zn5sEIt/hrizF55uC3WE7TMdzA4IyNy7h8KJiMwqmIecQUVpUA0clLzsLfM0N
	fNlWswhpHzi0FD+TCnfq3L7xCaXreuB5rzz2Y9bK5TD7sS3BTggFkkKghdo0uklh
	hyaDwTfqf8uh/INejPwTCWuMO6rBRkQy5eCIfeuPfasDLmm6mPPlH/87dlrIlz9Q
	NqCcc7QoExEiced2biUf6A26DcEsviy3UIA6p0IW14noFmASae+IeoTBrITceiEq
	iql5qezXkTQhL0+knfHjqRVQSPjpvB0xBP5kRxSKpHz6HcVo8qkvQYtri6H+Ni/N
	FeKLyQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb634qe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:54:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949d87937d8so62638085a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140450; x=1796745250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
        b=VWwnkRJGdY1kjv6MpXrXOP+LQXUis1eQF0LaVqaO4HpgZbfT+g7mJsFpHmnBSUm5vt
         OyC72zzIuKujS6v5Xfoanv8gJO5/N1JR126pruwihk6j9oDtFdV3LP09L/cIThncJxZ6
         eMWku/5zs3PNFXVOuPLnFpx6KZ0hY129+3gr/zGMVxu7hRWAV1DnocuNkncfrKTi2nA2
         Lhl6iHpYeA7+yRj1Ah9eu89UTrBuadapaW9YjAeiEnkE4Iw+taWiviGMVbeqWHioVnLy
         mHIpx0XNeRgRGOZ4XgrsKhcIlugaBB/4kk5Hf7yV+SqEYHV1eBZoIWQkSU1BaQzneycH
         glMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140450; x=1796745250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
        b=vd9nbkTwKaArXrWIlzMS7Xep79/JOvS9zaHbH/m2Zl5+s6+x0y0bF3EQ00/3y8XT/k
         F1EplAgLUIFwGyALOjStrHcbhvFV664uXhVXWVVd138VdEGPYFHNQfrI7eUUOn2IKaB0
         mO3qNrLNasDuMkg+kehp/vzJJo5l5ZSZlvkJTmqRactyKALY69HLLMA1Ywo9981sKpPZ
         h+QWOcMoGhFQMpBWKGe9qcDCMXepqkPjz0KgiD8HNCPMDqr0qSfGokSinVvnTuVW1/uA
         k30f86zhl8AlXUO8sl2RWIlbEoNjovka6AZJDNl+0TvJRRYsjWqX7hTVI4lXyKL3nVEo
         aQuA==
X-Gm-Message-State: APuU4Z/6Epb6dZ9oPdHKiwCQORE2Yx4jjWHGAs2QL8M9ot3kteMN0OfZ
	/MLbK9NpQF6lZu1i7FvBr3ucf+hofJZ6Vm3eImg/yIvGF0URwW71AcAI6IPXF2Krq9I3wmj1N20
	emDyak+29TeT2HjtY8ruqTr71f1pQF+3NiE1wa9T7vdHtCrHzcFXwHP+JWGUjSoPED+/h
X-Gm-Gg: AZFdTZeD8UdwzyXZpnTkkUjosHOigpT1Fun+wINWmDat/8xCmzPS3KK3kF9KKXhoKa4
	0s1htve+o7LLq2sGhmYeRpi0Sf2fwNxVYzj1NyVDJpnFHGEwTsM1FupG0hxmFQz3PDhYLs2T0PT
	1ap8Y+pZa1YuToUuSDop3DOSdJrmSb62/KWr0+ZzvVOD2n+bWQHXqW+PVHBebBCprMOmWttnrFW
	iFJlcYOReE/U7SY8tbaYpOmdjVRtspZRycN2ND21mt+FFZIhubFCLWZbVs7Pe09zqovY2WpA10Q
	sSv0wDLDFVHB1AMSf5DAJQS2U/bMzc8Xa01p7oNUnR0B4eO8yQ2ZzXznXiZ+qzqm/Xm1KmAX+ly
	YqQXzueJJhCnbGQN/D6VLT5pPQPXOMJp2/1LK4T+qK8eq0wOf/ciqBIXiaJVr/+U3MO516w==
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1994415785a.3.1796140449938;
        Tue, 01 Dec 2026 07:54:09 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1994405985a.3.1796140449098;
        Tue, 01 Dec 2026 07:54:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm2044990a12.12.2026.12.01.07.54.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:07 -0800 (PST)
Message-ID: <9e24709f-6b54-487e-83e1-3357c740aa5c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:04 +0100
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
Subject: Re: [PATCH 5/7] dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing
 parentheses to pins pattern
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-5-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-5-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX0GnZbA8kyUJy
 S2Ly4DDm/lGpVr1xDtllDmQgjEb/5EUStju9ZAXPnma53bYixz7LOIlKJZW0/TCLzVQA4O6OT/y
 trYjE/pzRv1O8HmHUKOASnRtsjN3Qas=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX46GrNqb4P0sA
 vQM0FCogkjzIyi8M1SXEYB5dI4jFKUJ2cIsthcYNa8syJwjRzrjLmV+vsaKpdpEg8yJJt3x8dux
 3TUdmsdgqcILRG5PnsCyeBJvJ0oCRBYxkwWif51rmHXPPEVtY2LJKgn9AE/przXAhaFMgzdpRWJ
 OpE5a6jPUfs7Bpp0utVYW/iBjSOKdTbsRu6h00bJoc3egkD7P6W/A2T4dVR5C8Ebg19jL38K2tg
 Bi0avnx/eTbAmjLTjPS9rtyxuxBgFsplC9Dz+B8lUb5IKmxJff4xAb9e0Rz30kZOL8qdS1eG5fG
 uxhvYE7X5prWAkK0rhsymXsm5CQvC1mZ6YGErbqTJnxXnuchHM68+TBwV/SYdZFjzwUHUauTcVS
 AQE6JK73IvyQ7vQLXNG6NuxCiXSitMtio5+ifJMVFBDm14Iu0FMwD6vmE6se1d+doP1waj+UTXo
 AcK1j8GBR114WBaGCxA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0eeda4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=MmodTd11rOpLhp3wafMA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: baZ99oNfZrARvcsoBefxxhJkyo7FfHBE
X-Proofpoint-GUID: baZ99oNfZrARvcsoBefxxhJkyo7FfHBE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The alternatives in the pins pattern are not grouped, so the anchors
> only apply to the first and last branch and strings like gpio9999 or
> gpio1x are accepted.

I can imagine gpio9999 in 10 years!

> 
> Wrap the alternatives in parentheses.
> 
> Fixes: d3decc70d079 ("dt-bindings: pinctrl: qcom: sm6125: Document SM6125 pinctrl driver")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
