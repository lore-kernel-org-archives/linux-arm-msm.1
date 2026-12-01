Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140418;
	b=bB0aSIVXiIQ3e0DoBOv4Xd0gnYjdYl/rJqBx24QgxFtKIhOYjtUbFn59hfeOdr+mJAqT
	 MkCnwE3UjzXbn3hQJFphw6xJc6QbtFGjuHZIbh9SlYiJqCBUBxcSeVJcc57gVHHAdokyG
	 01gWs+SZxAAt99I17uXF8Tejgn5l5xpOy7I0tljqOAv1lEoIcxPdfT1Q7CAu8A3HjSJ0U
	 mZ0SB9Qj88R74DcnLD2dfV+qrDQbIp5kDwpwAjUGiBZQzs38JkwUOBekoaPa0iGxWnbw0
	 wOvnY11o1Vyb1pH0/cmhLT9i/WdQ1acrHm0z6FJj1PzpMWoWJvUJmHKP/8XPyE2rkVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
	b=k3CbpRg/z5YorWgCVhnvQkGEOVUNeAPqBPKVnf6iBiqduq+xImARVhH5snrsMdbvaxlT
	 SF8yOf3hmfwngiIP+CzayZOLkPBfdjDN7T9vzsDsuBhsx2B/8O46JWto6jYrpMZw61b25
	 E8E+gbhJIMQT0//iLOA9RRW+ITmxy2omtoLmQJK16WjNewIr2O9nRh5mdRVlEMggzzMx3
	 jnVnVsNcVDVxSb3G3sQ3h3E8AQNCmxVbCDKazIFxq1bSmK4mUN6EW6+X0vASjHc7rASX9
	 rgYbfBRhTkiDVaafFF75//u0xi7XtGXMkKo47RB5aRg7O9d2l4ykmag1rVf2u81juYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmjIDqAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2+GwEYP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77754606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77754606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmjIDqAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2+GwEYP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uU92101045
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:53:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=; b=XmjIDqAS6bsBnZad
	i1mRYweeWviAitEXrM11V85Npt8JXJDaOZeBHAiMqj/racxjRcK557avu/QKkA1C
	7FOttUfFUuKr9JTGUdcKdelDXNI0Bjb/2Z5HYmRh2qzMvjZotHvkf/faMAJ2XO/r
	PwL48QDdcaM9mrH4bk1RbNV0xewzeWbUuuHHk8n0NIixdD3lR7883S1Vi9DPhvFB
	4X27mXVhhI2Y7Ldi0oYRjjz12RGWAtchOihEByaCOYCoQADShVsVZaRrMU48vh07
	NY4FmU77E1XUDMJE757mbW00KOYEAWhBFsCVgURS7F+Ey9Jeb4/ziaELU0QkUELC
	zn46iQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tn68-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:53:36 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so710102e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140416; x=1796745216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
        b=b2+GwEYPQD8pJXHgohmC3EgTxTsNRirjzf9aNMnBlVZpRJ9j8TLGl1dv/2CZrxNdJG
         8JfIHjhL7xgMkaP80s6VlBRio7e3JMfY+HSehuQ2rCF7WuVL0IOZVyTaO/HA4LeGLMcD
         5/GecLO0AeF+MfVPR4kffv4DQMWAq9bmjnJnRN0wcU+dS7u/tegwOu9A4mGD6unB23c3
         mTrRMVBvZeAe/XraWsFYDCyx1NcL53XoyMTNKAH3Kj7tMkI3SKY3UEllVAqd33h4L00+
         HmtJgEKY1VpGGgeB7zpjRyZG14lYL0TpPM0VcJs9q1qQOWN8HoPk8JUXSXyY4VTHBMQ2
         ASKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140416; x=1796745216;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
        b=zb6f+E2x/WMMvv7i1k2mj5gmeec9C6bRFeWBDeKZSwFJ45LxmcRNM8dW11oikyh7l6
         4bxzjTE9voDVsvNwLGRjiyj8G1GrACWj17mOKFAEj/3hWvqlH7aq6r5fBCjzsJirl390
         1WCxgWLB9QAT2m16JUzTUqsjlKze2km2rF3vLSz4vfKHB2dNGKYgHUvX09t5QWFI8cp7
         vaxoaZCC6ZsFcA04S6p15UbKeiqHMFBLlY8M58WN/AyTfqrvw8aRNmPg6GP+I5aUfONd
         Et6opeMetSZz0REhKq/HfCqLS/rBDz/kkVUXjHtFE8CsW/hxkhNY8G2c1FVmjbVr6Z32
         Wu2w==
X-Gm-Message-State: APuU4Z+YPpoe1jo/HWZCmWHmw8IjVyxTsUAOr6jEXt75XsCdmCe4XqbT
	6+necK42pTWIy8aNZS8sp2w6cGP6+mWYkctCsp/8qR6HBXspdZ5z25CIGery8FBlwTow9KkVvX4
	kFytDYTBV3M5xbd2nSf+gWwoU/u10ahv076oe9mN0Xecr1gk7U7pPG4P0/fXfCk2lKTkv
X-Gm-Gg: AZFdTZerh6MTl6/pWSlcdJ+VAopgO4siIzzlOKcDSCAcXvnZwaBU8soCxAXQShvysX0
	MuiBQXL3w+PplqJFyCS81T1UEZRZwiV7Pzr6xIAu5fNmNrqgMt59wedSzzJPAKE8O/6W6w/DUJy
	j83DgZFURm57B3pEq6sjXfVsmnSDkj23QNw3sbh33dc6TC8wZ/XEgIP/ZaFgYH3ECK0G2Dgbwnq
	pzRPtOEm22ra7q6CZMSHIlm1+c0hcVWntheQHyPC9ftNTWK97PTfUNWGjhtezhCMYhksbSqc0BZ
	ZYgdu7T/JfUdukVRG1bXNClX/3CAxc2/QWn4t/XHpoOX3B+KGTWXWUzyt58yUSi5Uxbh4Xe5+Mt
	pZN7oW6WkPEyTJB70iFGOiv0u5EVFK0LQ5WpglDHuMKTjzkSDr9AvRUWWw9NCU4AqJ7vuWQ==
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr26969143e0c.4.1796140415757;
        Tue, 01 Dec 2026 07:53:35 -0800 (PST)
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr26969104e0c.4.1796140415338;
        Tue, 01 Dec 2026 07:53:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:34 -0800 (PST)
Message-ID: <1d3e8ef8-a778-43a7-a830-ba8f7c56da30@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:32 +0100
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
Subject: Re: [PATCH 4/7] dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins
 pattern range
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
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-4-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-4-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX79+q9Iihq4OJ
 iI+Q+ouslCBbNXQlZKUr0c5yq6/XOxVfLLlFtlxck4C5CWTtg13IyGVVjvkJ/WwQVRygJLl2WX+
 w9SB8iW0euedw0gT+Hv/ONu0ZAjKBg8eygAE3zRfG6B4gnE8cZL0PUDgtw5Ka9LKDTwx4JqZyVc
 fv1SaOtW7qCYNCd9M6a+hmjV0hzjW1589QeuXuSiz5CIddQqNo6Rbbk3qYKChxQ6WCoYvwavFfI
 0UBcbhvTkLJuWha8NUQGERKyk3NTpyQ8j/0TZO4f/BpOPIW35un41pQD60Ozjed9P8vYlKX9KHa
 HXHK0numHEX+z4WrEQ3q4vT1PVzECVScihYRcVz4YfNiWQogxbOPE9pxxnvcdv5aDzxGZ1rVAAy
 wCAaFLwp1RufVC/3j/fEK92kpOh+ZWAxy7O7VBRy9q0NOkzlZhtkQ+fzK0fp9tNburqgG7sJ5TJ
 +Nkk171UIaJkKUGQMaQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eed80 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=8fLUPrMjOBglEAzZzx0A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXzwRVg0qOHxch
 aEqJkUuVHunVLU3DsEbkK2qaQVE1u2pHRRq40mbFOZvE9dhlCY8vC9OuGEcqQQDxJL1g8gy8tWV
 QUUY42vLPNYgwPzxjrRmUlJUrbQiWFc=
X-Proofpoint-GUID: 3SMAsIZjACizsk3PjfJ6gP9WVwoiaVlM
X-Proofpoint-ORIG-GUID: 3SMAsIZjACizsk3PjfJ6gP9WVwoiaVlM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The MDM9607 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
> to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.
> 
> Make the pattern match gpio0 to gpio79.
> 
> Fixes: 832e6e3e9d49 ("dt-bindings: pinctrl: qcom: Add bindings for MDM9607")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
