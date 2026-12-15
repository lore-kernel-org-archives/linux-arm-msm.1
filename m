Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322792;
	b=FP7wWXWqZp6nPyGybStlVHYM5vN/u+gOfL1K0id45Qej0c/azaVbUoSE0z9AwcIyP+wI
	 VLdcBrA0Zq5Knl1/2V+UdRCBEPfGYu/zCv2AumdOnLqjVpo0NiWzHsnKMNy+LjXbcIE9Y
	 upxpwfTAsGjUY+thwUtAG9Spp3RbjAuS5lilEoRf9dENYvQMdjEW7iDeJQrH+cd0r7xBv
	 dB3c0yZhclUPELrQy5uk21rt9h+bDz1naNzicAE9lgrYrHBFxbeciujWw6hhktWa5wsp+
	 kJDUk+8hCgnqLyUjxW2w3X3xMTQmEqcy2uQGdRE2C0Dk4xprvGqrNOhcVCQdJOrMVPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
	b=cxYtyrr4rea4W9lpz4pIBtdZCU+/0p6cIFc11i28RUyunaXnK9RiVW2PH0pmRFRcX5YR
	 FhGqx54c7XY/ux0fca0vohwjv1nb2FLcsA/zMUMvQC8yBhJfJOVuisNwJI+xA/RUm4ZfM
	 VORXZ+R7MAk37gOXOJrZUQmu/o8HcU4Absui2KVs3xewla3Zb7zJHoMXLImlurVNlFVaB
	 zCvDx5l6HrlB0cEVBQn8Li2NUMoZh2B85f1MBJYUv5mhw4W3ovVgX0wyYDthR8Fc7X3h/
	 qLEB5rR7Sn9dibP+HSqNLoxwtS5IHU1Ubbq93MypMiHiouahCxaMojB+i9Qwk5luJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iop4zsPS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTf2wo1F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06E9606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iop4zsPS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTf2wo1F
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckH03917485
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=; b=Iop4zsPSQ0RxUg/u
	zz2awY9+SlyJqH5RPDF66+t/8KVRCCnXr22tqLZTuDl+7wEOPfDiSzVjX0q/pzOF
	+4n2mpfClkx7bHR6QZCZ6JSaoLuz0+EQpyKEYGgvv01hQaaSmZ2iwUmGKG+dYTCF
	LeWlp7i1O5gXFlnxLoy+XD0Q8zgbRT9mWPpSn8q/w64RUhrveXVZKbPeeK4O2eFp
	dO5RNd87xHf6Zi7rwpEnsFcSHKzlaCRFtmi/8m9qF9G2LFqe3UIcRI+0ahpFbgXL
	+55dHumq2afY9oWYOqoJTsLAJMJkhb+CYuNpIx9+XNnmUu7xjv1mlrb6FIp3HTCX
	n5kAyw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgr5hc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:19:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94ca150e6f0so15545785a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322790; x=1797927590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
        b=KTf2wo1FO/LFjnOCttCwd9TdGd1sxpbJHxykugMYXYerqeNANY7B+Ei+EGTW3lsI0f
         tLiLFZC/7sQJcXRkXo5PxCQlb/DQmBmyYqRSWI/nXGxJeCh5DCqY1wSZHveKf7omTt+T
         0HVbMl8v4QelGVb+8zxcH3vD9a/G/vROpUmmLjxQzoh29YufcOJIughdQD0HJssDHykk
         lLIfdTGyrgNy4CrddUplZivWhpDgkL2G4ovxSZ5Fcchnl9CxnTnpuuXAiCVMhigX/+WG
         Y2Lnd+miehntwqLrXdAAVoNIqjZlRsOCgolVR0dpgckR/rnBhHiBsqp5DmSLD/MMEV07
         MH3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322790; x=1797927590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
        b=tJaoRzpJN+YfKBeXv9dUT32k12oaxXFHi+L/PqceNRMpqGLRIyOGMhZN9MumS/a8hU
         8yI6iho5zxC5tFo5+VVJx+w4itFPviTrm9WfXwK4XijJh2NBkX+ychs4j+rod4hK0Sd5
         cDd+VytnLRBuAV/LJ40DiGt2fRvadotvHrE3OuYvzYJIHJ/TVwX70oyrml32qPLfRBZJ
         6Zq081/B6ly+Rqsqa0kfYqhladGbq/TDPr1fG2Xn4UOUpX8bJazTJOIswqG0rwh7FcMU
         cMsmRlUaD5KHTUEKKm554DE6+Ys5BpD3QMFXqgJ6gktyoDbjWsfTD/dnNNHGF4O7XUID
         f4fg==
X-Gm-Message-State: APuU4Z8ZUaBXw/VnSt9bS3+lA4gzsqzBRhrZmFybBijAPdMfIMQuAaR/
	xd+Fszx2oM2inlcj2v+vAaghbo0p4rA+StLKO08BC7nXuTKONPWdApxPkC5e93SjC0i11i3wBhN
	DbsJZOqHUtggypcFkl0cXSfm7KdhcivGbeoUqox0x8MQ70ax882XYQ2vOTvxZCUjNyxOJ
X-Gm-Gg: AZFdTZfajc8AmKchIjG+hTQASxoUAW7r48297yS+zIbHh8dyB4tiVnDFgvxJkAwHZ++
	9jLIARXVRvlqRqZs/xsddSd/b/PrkPrr7fZE+tHuWjrnuBknVDoTJ96e5/AUlNJDQXioj/lcA2K
	PV1a6CtVt3JuqyBxCLpScoz84WeBHsC/x2efCmuF0Z45i6qcaRbvFSUWWtS9aOoiFi505Aawg8U
	KPlrJvXGNHkYhLmf537k4v2zsCQJT2ZK/o7B71m3ujjEO+yhWHNJllI2lXJFnoQ7iL/N9JIalA8
	p75omaKysWYdzEYxD/5VzGtUMbCbf92LIFfOeAxuqU7V3vo3M7l2QBn131OCdDWVcR2O4ZNcon/
	T/dg7N1OKfFEoLlRteKFTZanqWOtn2WA8CNhr806pNd7FLu22D9thtPm9JmsXimjK1b+bUkc=
X-Received: by 2002:a05:620a:5395:10b0:94b:7909:b201 with SMTP id af79cd13be357-94caea5efcfmr214538985a.4.1797322790060;
        Tue, 15 Dec 2026 00:19:50 -0800 (PST)
X-Received: by 2002:a05:620a:5395:10b0:94b:7909:b201 with SMTP id af79cd13be357-94caea5efcfmr214535185a.4.1797322789379;
        Tue, 15 Dec 2026 00:19:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm466333a12.5.2026.12.15.00.19.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:19:48 -0800 (PST)
Message-ID: <c11f48e9-9efc-4641-8735-3ece2cae2ee7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:19:46 +0100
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
Subject: Re: [PATCH v2 2/2] interconnect: qcom: Add Camano interconnect
 provider driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
 <20261214-camano-icc-v2-2-50874871a9c4@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v2-2-50874871a9c4@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: sWPgYMGyhUM1CoJ9lF7xi-6tKrcVgwYX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX4DLg3l9ji8G1
 dbqYw/u+ravN5/gGDdo2vm57jijkLn+MCuxsW+I6Ma+Nhyr3eAuIkMoxxFl12V7ZCtmzrPvavOi
 cuY8FK3A0V0xQX6BmlF6NgP8V3sZ67c=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b20f826 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=fHhi9T83INmymEYXuBwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX86i+DJwcvVsG
 iNGaMQRdoi0fBS/DEBbiwiIamVWwB3VGoZ2/MG7Xj3irz6aqNuvIajtnRfejO/5kQ5eOYxB7nEM
 a/Zntqiq3+CbZriL7KhauJonghTfZ0ZTB37t/DXCNPydSZbgA9ff9iKjT+zomNb1eaeffIsz2E4
 sQ3BRaCLCGfU0OeRBo4pr3z7FjBCTXz0tbPGaXFSUhLcs4duRFnbQpU/N6P6EwK0uhlKzXgSBwV
 Bu4nqPmnZ2r08tsD8fnBy5CkLbK0ixJpNF2rpIAwDfneO5luCbkoV+AKndcq0YOJmzHsl3zjbGE
 S55JEcwmbD6Uk6o31AsOMIEjyrzdCH7l3bs/3JuHUhnhS8oE66TfnFB7tNCyzE861OCrtNxXy3m
 AAAJPXPZpTnEJa7MoiNryrnxFsYlYx10z5gDdPa4Yhuhfj4Z48mCZodEeYYI5tVfgzwwIEkvxE7
 vfXse4y+FNw1pYTNOgQ==
X-Proofpoint-ORIG-GUID: sWPgYMGyhUM1CoJ9lF7xi-6tKrcVgwYX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150032

On 12/14/26 6:36 PM, Aditya Choudhury wrote:
> Add driver for the Qualcomm interconnect buses found in Camano based
> platforms. The topology consists of several NoCs that are controlled by
> a remote processor that collects the aggregated bandwidth for each
> master-slave pairs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
