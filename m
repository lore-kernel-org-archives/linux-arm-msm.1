Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327520;
	b=XTZ4SteRMJ72Md0xxkAHhx/ve/60xSD74SaPLPLzRo+RIcopkjN1BQyMQpC2dNWEQZPI
	 pHfrijeQpVTthEf3A5MpTU96By4/NVvU6CIEZgl1yfqOjq8PN/S7UNkVFseYwg2DU1IeO
	 pMUaI9vDOAGq13O1Tum9QUYEabo0gFyfT7HvxuaxUz0nMhvIiYBdcwimMtXIuKGNTsGbV
	 Q+2EpsGLwHel3GNliPtxvMVkmWwuYrN1wCy4FfnDQr1TKtXJqqmg+kNz3rcy1un7Ep8xF
	 pBBThabWmX17CUnlhcdKjch9HkrK9VU655O9XwgaXvkIVozlA2iEskeUe/ZwFVMqhtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XQw6BWvS9xnRDv8ajED8/AdZ8QXUAzIxbhG0Y7LhmW8=;
	b=w258t0S/R5oG0yWQEwoOEhn9yX8XxYMHm3U24ZS0S8Lyg+IUcdKYWjj2uxRPcpe/SwMB
	 WCiKAI8ocjXhkcjOmLPviuXG65VY0PkabjGtOqVAPCvWJBGLQdDQzymaLlCmCKoPAvlnm
	 lONYu/XWlB1cdUhkoExfmuy7D1CMQBndaclnnujVeSFfuc/c2+5D5qAE2NkoGMJJEF3is
	 TDZvBhNOpdzwOx3hcGdkb6Y5TTgn9/CD8+nj7ZAQ5O5xXkhffZKhVRbMY63oUBdAMMEKs
	 7fRe2sxEjxLYd0rnF8DLOEpxQzwKIX6ieLYvMZQiMFp8uhfH9NOJ2fI8seJrm0ByC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mGCriuln;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzNjFxpJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D68606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D68606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mGCriuln;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzNjFxpJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tlu31465256
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:38:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XQw6BWvS9xnRDv8ajED8/AdZ8QXUAzIxbhG0Y7LhmW8=; b=mGCriuln9DEs2p2s
	9nhnSBdTYcLBqQib/BwnBo628Mn3sm5TIKKtzk69RS1D5kgQw8aigkQYflyIQdRR
	Wgwl76AjgHL1NdABgBb+IYP2YXUS5D4Ag0GQm6S4yiMfjzV9UkCKqcnkdEwdoWSB
	IYX7wTJ/CHwUwkzX6twEeqDsh9TEOljqzyJpDjmZbgUL60TeE1MpYYIhc1UN1bAs
	Z9RL0dv5NxM91HeYe9FB3gqiB7iL8yY2XGaf6TJab8ct3eYTyhKH4gRkZ1+q3QSK
	F9NNuAjjGRw8rOhQRuBttGdDL7FDc6s6YZ3nyrZyaKuJEWQF4v1s0p0OfNamqUfc
	upc/kw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy413bh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:38:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso598381cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327518; x=1797932318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XQw6BWvS9xnRDv8ajED8/AdZ8QXUAzIxbhG0Y7LhmW8=;
        b=BzNjFxpJ/cWz2Zp3GQVOydRa91jKZZLlKXZe3b7oBFok95d6xVecmkH2GwBgMkEKPA
         gnekfy18qz6JaIBqzBeZv82SRaLA/QqPZqsWYOXC0xNkHGNAqOc4E0E+sCymXySmwS+I
         lPbwVSPbcIaEMHJ9QANMUtiy6MeRcWN4m57vXBfFp94s6o++V0DKs/6Ux/mRDJvR3JNK
         aqCksWRIXoLVBv3Ieo61GUXuOozCWabZZqk5J8D3l4LWjttj+prFqwYtt416ky1pP4/3
         l9yenQxyaZWEHOd/GSqkZp4vOywgijhY5diEzNPgmVE8VD8rb0a73Bf4CXwj2oRf9SpR
         2X6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327518; x=1797932318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQw6BWvS9xnRDv8ajED8/AdZ8QXUAzIxbhG0Y7LhmW8=;
        b=VqFM1PeIc6tVyl9odn8JbT8fbdjmOG+reTHRBE6yfWfc8Ur3ZYmOMy/QnFyShh9sJk
         3/kQW4hSRyNHz6sFUyhJBDmBnpLof9oYJX44fN5IzmjGHOSesgI7OvUJPvx9QupBBmf0
         RgwN+Tt69fGljWBkhM711Arl3gOx6P3a7ueyHqHBVH+Q+ArWnR1PtPyvmT4S+i6XOtxM
         ye9+Ilm/oPQ/QCRwEANOgbb3i4dgT2oKh5MeQiM6ZfapfYpAizw05YNbF9KGq5Vlzi94
         o4lSXuguCgZ00cEx+MXTDmAE7zGxaHXQJ8F26rf2vCdGIXW6A0Igeboo/HlmP3Vi8mCO
         gibg==
X-Gm-Message-State: APuU4Z/vYq3/1vynyhNz/ONFBPkQvACrMI11UPnK6d4/XRoMPbsAayVe
	MQ3oxLbWqotRPeTNsraECpT5yaeNGM3/rZSr9OkjrGixRNRMY8c7bKO9uAi0+nPuDG3fcOodNww
	hqz+igni8w5RzZcjaTvv2cRZnp1OXbYvVL6ZN/DUVCMjItARipbgr/5e81t9fJCSwqkts
X-Gm-Gg: AZFdTZdluj1fVKBOS2M/wZ4KthPb7zqg29nl6plKRkkQqlAnT6cO3fvHqnDgBkdNE9u
	e/gHGemsEE4TKSGi1rvznxDkU4Wic4oCWQFumIDUnP2elU1fHxTEs+lJ/PrfJhPW/Srd12F3bVx
	6nORCweDhdwf6LQbOCGDZYrLYos8PL+YmI0yQcOEnDT8VajFJKadmaAeKegHH2tqQOXhn8taFfS
	rF44suIX1CySSuG0kJ5btGAjRtBLSUPTqgsN3V2IJuo693McY8BAeVxUv49Dvc/8TfdWKoageli
	BY0QRX2YIrS7bp0HXmeYkxlzS9f+mKl4VMhn1aDJjc8TYpjhPPkNfc7LTrgTIBAM92OoBGXX9Ef
	pdmbSUbtY2rGu3tbtkGHMzCbjSJP8pKP1X9tC/reWXz+EMOj/vDd9sZArGq6BjSoegPhMkz4=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr226026071cf.4.1797327517866;
        Tue, 15 Dec 2026 01:38:37 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr226025701cf.4.1797327517307;
        Tue, 15 Dec 2026 01:38:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d47a6sm36852866b.71.2026.12.15.01.38.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:38:36 -0800 (PST)
Message-ID: <83bbb216-8ce4-42d7-a700-e334f2931c8e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:38:34 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8937: add interconnect nodes and
 wire MDP5 bandwidth
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261214-msm8937-interconnect-v1-1-dddef293b601@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-msm8937-interconnect-v1-1-dddef293b601@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b210a9e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=exyHsXJM-7AUxxgE9fIA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Tfd5Is0QlB_FqGSJmSR74dEbl3RoF0bP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX0hDMKNVFkfOb
 /nN/GkokwZIvvDqET/wLZVZeUAeuqlfIm5wc385zXEofku37Q2xkuxUKwuBI6lkt3jIQZaDfF0s
 qmvjwUQ8B9j59YwfI9/WVJ/6Fr7DiJH5BTAlQbLBgL+rTnV8x/iawQ8qahrQ0tFJ1k7jaYKDP1F
 kD+ZQc7ALcFjM618vwlUo7wb3S+O+uM6kCLd2YolCHxtN4ix0lBMbqDaaC4j4aJi2b0qgCM2sem
 PkghFahj2Awak96WwrIadfAV+l3Gp8Upk1ngAW2cjpV3uGocA+KyNIFr9YRDYDOLlBKht1KyAlN
 hg+3Mt6uRSVIL01b+7a5Asw6o3j8ejncwIN/dWGbJgwcp79qYqzoyx+7y3YtVgFyGm9PfretKJ8
 qN/tBhidAJbAyWDmoMyfPS7vKrIFhGAA/7jm3fWhUrKrYwqsoYoNPbqlaUmPAUmOM1qBwXAlRzP
 f5uqO1Ya8RDn0gd+vsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX3hm3/YR70OEP
 +g8/6y3I0C/H/U/NDrhI/8f0yjYwJMcWVucYssmoSz+z52SCcWa537bK+QhZXKxmGM1zEIOAA4S
 fmQYkd8alFt0LsR+vzQuBCFxPaHlMuQ=
X-Proofpoint-GUID: Tfd5Is0QlB_FqGSJmSR74dEbl3RoF0bP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/14/26 6:33 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MSM8937 BIMC, PCNOC, and SNOC (including snoc_mm) interconnect
> provider nodes and wire the MDP5 display controller mdp0-mem
> interconnect path so display bandwidth voting can scale BIMC/SNOC.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

You need to wire up all consumers that you can at once, as
.sync_state will quiesce what Linux can't see

Konrad
