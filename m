Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117940;
	b=wwLp/2skTugEtcur7n/PzP2EuKxQRk5Mv/yaS/pe/49Ffav3SjLVLodkDpauJTFIKbEe
	 BUfGa2C1RCsKWjrXbzM/Ce8okdCYMe/fIe+lyMTq2iPCk0rp2u05SSyQxVwvN1nTeet1N
	 D97PtW9bol+l4h9SO1UTD70VciBo8RsJ+xc+zZVjcFllMcdKCIjC8/JHbGSADdy4BdjGL
	 0J2M2SqbLICTTo6OX3o8eUjceF77deUA+rxKKvQks5nFWOHc6g+x7oc3w49YOrI6XKD+c
	 YZIJlfNDxWir89oukShHXgpl5AriS41LTSe/KwbCLElibwMDUpA6ayzqajOSeFxn+IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
	b=nhe9ihMiH/DkM1XypKAuPNO3xCPpPdUtvVhEqHhctr7VEGwzLsrwhUbjkz/Jl589V6Qx
	 U92UZelJqxm+ZiG0LaSvjFTrBLcQ71R9m8GACleP8vEvK6j4YiB4h69cr15zI9yLXSeWw
	 X+wojgWlkeyjpfxUWR6O1yZDqjWWv1N1lmtE1GMdhLoVbm2Je/GajiLx0UZqECvsHt0l1
	 3ymsQlatIuQxgJ8ssXkS70a6gM452FKbq7mFGEB3dH+aY7MAl+o4iEk3bteALjVSqMIfC
	 EGntL7qZvRI7yMVY+CUyM3lky5I+BkCYeuigR93yCQIAeFczB9IBCWSPlP/T9QTxHkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFCNNNtG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=de18n4RP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5A4606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFCNNNtG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=de18n4RP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1881971043581
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:38:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=; b=IFCNNNtG3jbm462Y
	94lLX9ttJ6T2Qh6hP1ZZAEomJKDq02DNUdks1a02YFZ1YfDINnyC91343zdro3I/
	ZHJAnskkT2WaSQS0fLEmcDC2d+CfhC0D4gEawNSgnu8IzEXQG6zSpmiwad9cT4vl
	9lVkxAOsIwRLAuw/PN3mL1Q9BZ4SG32bK8/6IvKAH2AW9L3x2JWy+DpMncBbD0C6
	4SQ2IW+U6g5nh5XjXEhFHtbynlNJVSbmIqkLafp+TdC+mK19A2fjzpzCC2brRQH1
	5DBs6mQF0awqoYcdAFLIxE2fdKb8TXQ/QPn/P4ghT1Gp9ubkfTd83qoJiyvZ5JMq
	Io1GjA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke321b8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:38:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c41fc3cso31221571cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117938; x=1796722738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
        b=de18n4RPXdqvahomR5c50ans23xTkD2+8QmFEFuGzxIZsul3eNSN7I6QSCAjFlHOH7
         NYiwHAwTo9/LVxhUbKj89kIngM1ikCk2B67vfjHuwpnHNeWRPtPvsrAPphQYpzDjfJ8l
         OZo6b9tGiRZIxG9nNmZgSQkuQM7b+tGi0bhzUE0Z9w/cUrbs0Jcqy56DglgLraW0W35n
         NJPjH/RR9ryoE40m+Hp1kWJJ0XdwIb6XLBCk5wlhf+4rO92rAZ511wrl6Sddpjtfaw7I
         Qvz6errSyTK0OEOU9JuABhOfssX0ok405DtSuOtlvfVI99jopodbllUoRmluCC48vtim
         Sntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117938; x=1796722738;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9qiBmnVnlPW06DAUtaEs6AwWIsN0gCEFBBi4FvjRa8=;
        b=tXyoasme572YxBfCpEqcNjykYaTOpehOJVJ2XsslrDjOmBeZLdP5cmc9g0hofdKtSJ
         9NbUPAumkrpCQX1JT8atTmQ8rk0FLaSjt1UnzRPu/MGK6x6omg/hYr9+yJx2tmX+UpvV
         CEbJO7NCQyZICA0Bc8B4kqbHx79BjmAteMDY+Plffg+C1eW59dgF18OivNCxpwkulwro
         YJaW9FL5RIwLiNT3kwvgNAGiR5YDN3xx0ydtPqzJmU0BhQ/fVIeq1AMCV9gVfBXJtQij
         HnR+rpGKM/i9/6GcVlZNOCJBOcGPBy1tllat4VdTgNW7J82CZnEoRGwLCyXWbBnKjCIz
         zShQ==
X-Forwarded-Encrypted: i=1; AL+hErGkb8xh5SG3z5sUzbc26QnuxVJhWmmS2zzgVIU72+NMYNAzLPIc/+bs2BrU3Z7DtPEBAZZ3bFZuOFu5u0HL@vger.kernel.org
X-Gm-Message-State: APuU4Z+dCRj5xUfHk/S7f8Iwnf/Cepo2j452yNLS4Ii/gTEsgP1cGd4D
	01tHhsyT+MWgKWjGce+oHjrm2nr0HdYuemUkoHl1AZA44wWvCPVn1GDAAF+68ZaSbayr4oc7RpK
	0eKxQ0+uszF/tXGEUfjtKuFURqnsSGIH9iZ3Lb6mVl5v6XvZ/OBIXk3yI+BBXwX3jGyTf
X-Gm-Gg: AZFdTZe5tJar3XGyNvGGYJJHNKfpcqMFgCKJ3KP1MQaGvOgx7iaygQaIZ6w8SWRQazQ
	rf07yWlDbnyODmL9kRtS0v1X0DROLGrff16QnzbhvaQHS+ttCWux+USD1SCZ5qS6BXnXS8jjgLN
	/1ygpnYqFxML55R8/biw9V/RNyJNMQdFuE5lDkYRF5rNt17roMFskSFo72XZQURgb6L3YcuLQOd
	P4hV+mfCUGObdhCTTCTLt+qElXP3qLDc/xARYfodcZisfaug675ezTzFyV+mmFdr5P758VVi6YZ
	0ehkMj1KOmNW6acDXf1YJpIPbKjsjmZAAWNOtgzli6Zj0QxCwJB4yLE8TfyQVe7YAL+m6LmwXlh
	UwvUuju0tiJQI39Q2HeEjdvYiM0Qm+H892WjfUkSJ7otec0uHgTprCM0+ElU6Vi7TryOXcw==
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr530157216d6.1.1796117937868;
        Tue, 01 Dec 2026 01:38:57 -0800 (PST)
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr530156756d6.1.1796117937340;
        Tue, 01 Dec 2026 01:38:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6663esm1248381966b.21.2026.12.01.01.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:38:56 -0800 (PST)
Message-ID: <f25c1024-8076-4254-ab52-52bc44fc5572@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:38:54 +0100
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
Subject: Re: [PATCH 06/10] phy: qcom: ipq4019-usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org,
        llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
        Robert Marko <robert.marko@sartura.hr>,
        Luka Perkov
 <luka.perkov@sartura.hr>, John Crispin <john@phrozen.org>,
        linux-arm-msm@vger.kernel.org
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-7-irogers@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130225428.99361-7-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Xic3TPvbs06OtUDvenm2iF3XfbKUIfIA
X-Proofpoint-GUID: Xic3TPvbs06OtUDvenm2iF3XfbKUIfIA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX3d+rnKYKuDqx
 Vsenre9E5JNDCuLdeA9OD2HhESwVhQ0d+xwMhPfK4grHzYWwkmeyHUwG+atGCxJr1Cy4dtGiBVG
 Sx+lYWxBQrTlzBxHgWoxQVXjIJA8AP0MBlmPvD7T1eO7qQ809ZjfavTraW6zL4TVfLkrlUWRXX0
 Dn6Ucqhttv6Yk6rjcGW3p/id2VdgIF2Cu0Vu8jZYkWVKvS9r+ZpxqPGNFPUswwA5RytEL32p1RC
 WvDgL6Vs+ftrLODM5wrMQ1srcUXt5xSJr/HbDeaYaLiI8J6mZ8LrVaRCHZsTFFrCRYJEIyDvN3A
 ZnFD2c1zv6tpugL6H/RyidwKw9JmCcILk1BMAULKyedfB60SuelBpWTWpp0E0Tjou2YaojhWPmu
 ubKaeMnNIG0PaVStE8sDzKAmI+Fdxeb9HDfDJIpLFa2cHW36u3rkV2TyHA/yW3R0s3cN64WCrm9
 CneLYrEd081RN7oJ4zQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX+t+NrZJTj9CG
 hGUaTAt5vLpFxRIouyy2APsmFEFO8QI2kOOXvr67YeO5a5OGk0liJtVYnUUQe7uxFkyWm+/AUQu
 rivqo2oaqZdjSJYXNvS7igOCeL9Wn8E=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e95b2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=DnhyaORGNxVxiDeDvUIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

On 11/30/26 11:54 PM, Ian Rogers wrote:
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
> 
> Set .owner = THIS_MODULE in ipq4019_usb_ss_phy_ops and
> ipq4019_usb_hs_phy_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 3c9d8f6c03a2 ("phy: add driver for Qualcomm IPQ40xx USB PHY")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
