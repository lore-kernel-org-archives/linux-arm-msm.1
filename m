Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896941;
	b=tHlqew2PBpL+195MLqpGHwytAjBv5ytSssd5rhvEbF/fiMyntOPgyxTuYShLVWzf/7op
	 G0ic+ouegz/tFyvXxMz30k6IoBbBa5GKIl/kOpdW2EemMPkyUCm8qEridgH5baSX8jva0
	 bA/hPPIQItN7as9xKLD4WgL6ysh4q6HMZTkV0P6QQDwrNl/IVblBoyyH/spE8vLJ1ZDz8
	 FVGSv/Tsa9FXeJJxSXeQRy1ZYZh6KN2eX8HB//38sAZEYGBEyHWkQJW3oaa/6Khx31Wkf
	 PfFaoHcqSUiGn50IGz7XVlpkCvrbSG78fYfce9Gyx2B71CncS0Eu5k8m7rXuIJ/4i/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
	b=vsRm3rGZf5iM23NKzeZYAa/TCZpoLV/WKbnN433Czf35SQGdVRC52UIYF+0r9AmFb33G
	 sTyOBxtsVHVL5YprauBifI67sMbicfZzHJ0yhUMYoIEb3VpULZyFNrdmo2NdY+ymwmNhF
	 8ILdNznNe4VOzXBy5UQxgNnwjFGsIYmAt+AFaI1GwJkKMZH77IZTtMHW6EESO8iivkox8
	 DOW83CmlyuCqTBxfh8AVUwEvPQaZMeziHKXWFMUqVkFYCTLzm9oL7wpB1RTWRv387j1UA
	 fqnFiEcZdRpRd3RyoKM0VAzNuwJifuORZHIE47MV50lzfZU+t/K9Mn2+VbKiNHUNz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9hiABbs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWbJHa+4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E89D60A2637
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E89D60A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9hiABbs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWbJHa+4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA692DC4012936
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=; b=X9hiABbsWKLaZVb2
	aRMNV1k5diFJR7r1KaOy2W/QgcsO5lRCMkqYDTkcK9geu+nAsFspevltX4DPXFN3
	RZtM5AIRzCNNo5x2RVZodch7YMewJ4emcfTP2Btb6JKoM5JBIbH6EVTC4OQzOb0Y
	J74mxRVh5PT1ffG8uk4Jdoae5MPbk9YKTuPF91xvtzxA8HIXEBh6CKKps3IkKJgy
	PsVAfYivzGmtikbkkm9Ncmo+yqVKJt63kze+pcN+lwqoAUPu0WSj4DPEcI6d7bVM
	sSftKaWCNuKhXBzPEZv5I4u3vvqpSZKUkxT/zlWtz52nm4jNVAOAALuWFrtxNwGm
	7F/k6g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8up7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:02:13 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso491608a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796896933; x=1797501733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
        b=MWbJHa+42YFbMmRRcnJ3P6Rc8YOiy96yEVHVOUc2ikXjNxRdt2wb8M78VHBo5AHRjs
         /kuJ34WvKZpxXUDuAMEd3lzAgERtv+IiBP+f4dnsR6/fYpZ3JyiYUF6xt3beCVT6by2o
         eY7a8+EHcDD2YqCPccQTZd9012q4Rw6029/4eKDDVuL68mejJbmcYDWrrK4VAxw0KPs/
         mirQKi52BNJSoSBSgtjsdLW+AOS65Q7LrEaofZwm+wzOLYLlkdvQi+m9j9PU9kDG0LB3
         Nzp5FuD4qffgmdg1nd9ewedtxLhVfoFIKM4c6+fBY91cNhT/acgDXvRjIb6t5F7GdCXc
         zwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896933; x=1797501733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szawMOtgPtaVupjJpHUQ11uHahe1f5FhB6c9ftBMzmQ=;
        b=NWPYyX6qWsIRmteP9oeG9EZLb3TpLaXKmcs9R9RNsiY9GEUsmnefl48fsUcgMvyaSa
         5VcbkfUkULSKA6t2d2QpyIMdyaUypmCNnNkuK8+06H40PDKHQfJ8c/9OpoHtLndqPvTk
         bnbsjAER1COBfhrpqriYh7fpgbX1W04bm7DyFQH9kwGCW6pD1YjbYimykSbxfUvludyy
         jKdRwRb2A6OThp6l9/SYJbDj636TzNtfnBmyBOTv4tP52mI4VH8OF1381k8t0nWggd7h
         X3LHPJxKlA8HAUOMIEeW+yMvlr/aWS9VlK0ZkHIEDvjl6cuiO7FnOBjBBBcOi2+d6TtQ
         NYMQ==
X-Forwarded-Encrypted: i=1; AL+hErE0m47pPd+WrhWnJ54pNNmlguPI8YIYylPRSnUd3fCXgWl8/bHoyJMtsRgjlgpDslWPFJIJTTOTUCIDagAS@vger.kernel.org
X-Gm-Message-State: AB4q+uFieUQLMvTUAQg7bEeTRSqtcJNbyiTBwrvS9YqviTqk19glAIkv
	4QHX0ZK+JZKrPV13VhN7X71pDHnBmihheyHEsCmB/iJMyqKadLerSfGTphZ/+OIcVbZbc0f79CB
	TPT7Sfh0ey6aMJ8O8Us+AtdfyB1VA0DvmB1S8RYTa9Cgp7DAU6MlHSpD9ipXzerhg58tS
X-Gm-Gg: AZFdTZdRmj2soYngOqR3oVZVYFtFKZLiFj/4j/7Z0x0UDq2CKCHyRsERtbSTcnQAq77
	rd+UzZGrCVjTxynMvXjuMsHIk4Hm+ZI4QzUrA+m1iKFym0tWxP/aWU3AzimDcshEDoEPg6m1vt7
	44eyRdmSGRMpZs3dFNHrbW0GFLNkbdLOBPEjxpgu6lT8XzUmUUkDyZpBickXE/HBztA3CFRlfFc
	3lgP8Nqy2gFMbHOSrN/j/jcSWUqEcaQ01c7/aiLtMXawS3KFrIhHRgohTcMkZ+BtxBkup3ho4mw
	Mc0ZXb3TxK8gZpM8EYmthyD1k4gufcsvH6VGSkXogLIQH8Ng2ROjfEkUFQaI6sAGmJzwegVK97j
	REBXQpirX8qkOmlCNkUn6/yxBOFC8irTwoc3hyXbQ8/z+lMRNE0sPJ2cCh97B1JIrLUiX0aPbNa
	g=
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr5641583a91.10.1796896932616;
        Thu, 10 Dec 2026 02:02:12 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b86f6ce764mr5641542a91.10.1796896932137;
        Thu, 10 Dec 2026 02:02:12 -0800 (PST)
Received: from [10.217.217.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a8c1017esm684132a91.4.2026.12.10.02.02.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:02:11 -0800 (PST)
Message-ID: <a7508b06-ea31-415d-887a-b4320aee1c3e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:32:04 +0530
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
Subject: Re: [PATCH 1/3] dt-bindings: pwm: qcom: add Shikra PWM controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-pwm_qcom_shikra-v1-0-67ee4553adc5@oss.qualcomm.com>
 <20261116-pwm_qcom_shikra-v1-1-67ee4553adc5@oss.qualcomm.com>
 <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261116-grumpy-pudu-of-reputation-9fb39e@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a78a5 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=hoXzU7p_9dS_LTsaEQkA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: PyIRxE_uhAwRQDEMQ3RvUlDcoIakpGdw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfXxEbHwM6F9pU/
 sybeaOrsvTyUn/z1QugL6yVqtxsXq7FXKzxZZHUINyCbXyahdsskalb6Vpa0u1hXhQHHyU9HsKK
 Q4mkjKgr8L8m53B8sMowZuOPwrTxrjVqBuBgIbAJ7hVfuf0ySrHks6+wdnL4Rvhot5+qmViE/5B
 rPbRSSyT+iXChpWir0Krd5bsYnXHXOu5lxaDKx6zOOj1XzHMNKEbywrIE2YchZF92uhkKR3e9SU
 pRywHTDa01JEU7tlMV+9HDxeKySaMnE4/ycb8miJ5gb3diSR/go35YwzdkrEP6y/nOjLzTkkC3m
 ZH2BU1oALMxcA9Krj1VnTX/UnQAUnhX/r0FsljUEdjPK81+DQv7ZytYzIHS6+3sVXZYCbnIt446
 vwXxlHyL7JtqS6cuudUOQFtUhrCcLaRmOaWsn/Mw6/rlTAxWbqUoRRrJOKUavd9vEvyR0x1CR3S
 Jnb4Jid0SyeWBNz5jzA==
X-Proofpoint-GUID: PyIRxE_uhAwRQDEMQ3RvUlDcoIakpGdw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX+Oj2WGIZZEPS
 ne8F0G9+s8oGh0zl0tzYiIYNRc59tM0zK7x6jx2vDlQCF93gA6btLe8EcfcGoPF6RZexQAFbCUf
 Malw+/clV6vVcGLqWN1G4IpVlMf/39k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100039



On 11/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
> On Mon, Nov 16, 2026 at 12:29:48PM +0530, Taniya Das wrote:
>> +patternProperties:
>> +  "^pwm@[0-9a-f]+$":
>> +    type: object
>> +    description: Per-frame PWM channel sub-node.
> 
> I don't get the need for the children. The the parent has pwm-cells, so
> it should be enough.
> 

The child nodes are intended to support a PWM hardware variant where
each frame has its own independent clock input. This structure provides
forward compatibility with that hardware configuration.

>> +
>> +    properties:
>> +      reg:
>> +        maxItems: 1
>> +        description: This frame's own absolute register range.
>> +
>> +      qcom,frame-index:
>> +        $ref: /schemas/types.yaml#/definitions/uint32
>> +        description:
>> +          Hardware frame index within the PWM block. It is the PWM index
>> +          used in the first cell of a consumer PWM specifier and selects
>> +          the corresponding enable bit in PWM_TOPCTL0.
> 
> And this seems to be duplicating the value passed through phandle/pwm-cells.
yes

-- 
Thanks,
Taniya Das

