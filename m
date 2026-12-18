Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601361;
	b=5CDL+xAW2gIJs7RMkw7Jb3V3Fy7ydJV2r1I9+UKQDNrR0k+AyWkPlzTGJjTiuZ6XFfTb
	 uOHT4ED3pNCQLZq1w8lntDqpDPTrnKX5HXwo5uigM2v1XIzrjInB7pSq/VhQszwk+q1SM
	 o/L8CAuCDxb+RcGuQ+lGoSMqI5CXzPTEvIJUwOF0PHD1ArJ6j6ykxV7UT1+9VuR1CTfpa
	 U/FDLWYlvVYDiAMZ7St0oE1onoIfZwkZ6QJLdZukVZ9FWwiP3BZHk722CHU2FmDFpfDnH
	 i6XBrMnnZk4NSp/WyVAKXnZZ1bgHUjxeFst6utePOT9oSV+g8XuVsQqdkqQ2lWH/2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/WpAdOPR+V4wElgeALD5Mz6Kru8X+J0BQ2vhB6NdeYQ=;
	b=aNNJttHCtkLMdO45UWJhkNEO+S/R0uPxS35g5Y5nKuBwYL9VFDnsGXN3wF6TLO365vdR
	 IMDDK0mmjAY4mQRpwI7+9WWxPtqMMvjTrssoXHyoV+gxwAFqvsyk8gjGP1XwJsf5g6yVF
	 1iYgqvYdWHwVZYJ9GekIPA20QapcmChAUrQXEpfnHRjVNBTvfh1YYV/Zqk9uj6ZKmYoCP
	 z6ahzq+wrnaBlW5iLVzYa274CHhqlwu/6YXDmOd9LS/RdwWDNCT1u9HNmYKhz31iZcC6s
	 C5Q3BfSzBsrjCP16+hmF/8TL3xLNTfsSSOEPRcV3Fy0dc13X4eLWlHuMGZYRj/x98cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ddoViCgC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gpc3Q69G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD4A606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD4A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ddoViCgC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gpc3Q69G
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdYc471321
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:42:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/WpAdOPR+V4wElgeALD5Mz6Kru8X+J0BQ2vhB6NdeYQ=; b=ddoViCgC6rbUwIlf
	HytoiXvkfgRt/uDNY2qEKCCDzhd0lGPnhOrKQdfk+WkeR4HZ4QLOQvScif35GQZy
	YaHgG5IWBO4ElALJd5RJp36/SI1Nxj1stfKCZKULv6EnEZxMeVqTiipyJU+VIATJ
	4imQazboWQ2MPNSBPwGPV1XSpjAlIynYFrMZ74Cav0bF9zdvSisNpp7x5cVMETz/
	+7SBfzEQocqcL9g54Fa5FN3BOmIoMoToYVv6tTIdGbIWkLSsgsjAoEtRFe0TiwWk
	hHY86OyddNOhFhasUz3v0lWOLZ5JjbXBreKZFdTUaSBbYuM9UM6oomOl2gHSn7zq
	04g/PA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa7aa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:42:33 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94f7c41163fso21730685a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797601353; x=1798206153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WpAdOPR+V4wElgeALD5Mz6Kru8X+J0BQ2vhB6NdeYQ=;
        b=Gpc3Q69GyvxpM7HkSkxYcM+zqmJ+r/BnEv9px3cwR940qBYJY6M29FP3x4WkWfMWXu
         yrESSeBjsFuiiiFqxCkzE3h7WvDJuMuGaAod3hjHoOrtDduicuueDV/sbMN5KORFkf25
         46CQzQqibsZdpXCYpfPyGOe8w6lcPLxE5sDNJhvnpMbiWuHzDkLW8YFfnTLB2jp8d2a8
         wb6b6cv8jGq87mbygI1bRXX0AAYrsZVaBn+KrQS/5kec6zm4tdjQKRYk+xXFL/vl9W65
         fC9ckOni4w9hV/o+bZQ9UOoQaqbW8EQW8Z0ubquZ7KFxYXCuTDKM9zL7b6pW83pYdOWm
         rfrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601353; x=1798206153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WpAdOPR+V4wElgeALD5Mz6Kru8X+J0BQ2vhB6NdeYQ=;
        b=Gjd9kjQWNzephvv9nzMYRZQiftt+pZfJN+cQBIWzLS6H0v3A8J5SQIed2sK8P2PHRU
         Rz0VGeWAf7hcCqiGR8UB4SJWyNzOZH1he9tccRXFi8y5+n24cCPSrXLO2vc+CBB7D3yk
         s0jys1X9ifb9z9hl75Nx0ByXc5VAt2biLMA0s59O4T3X7gi9yCGz46GTCjUePHUtpvKT
         MhCqGyHMQ4d5KPg8sRiCxT/DEJj1/ed2u381S8BNXuA+j0cWOTr4DfGUU5urnOy4yI/1
         6Oi7Z2a4ncz15lz5vIhtjUzmCiATBnn4zO2e7CFP6lobTTYCJCSm7y/emWEty67vlen2
         BYpw==
X-Gm-Message-State: AB4q+uFHKipoMJoNmoI+tYWgdaonJt/OugxotQL54pAhzagOC+GwKkZA
	FkSYiHQjAxXjN8wbpGzdbKdDZdH9xNcik2VBe6D2Yo549WvcYrwNfYvnyhUKy1H9IhNpQ6cym0c
	A0m3E+Ks5drGHVraxWuNm24b67CrRJN3iBzngJeZhgkmGp/CIsLxv+TSM329IdZ336Bt+nFBD9S
	s4
X-Gm-Gg: AZFdTZd2DjLsSc7qjAnOrC/xJqM37X2U8FFIPZ4/EQsgVUFK+g4OoKwl4sdOeCgBgVy
	DR1lDYB/yRMLdyfMhuXQbTgUyWds+LDzBNSMQPZHea2sCtIfLf49i887jJcESiBIVGtSOVcwN6h
	eiKLMGLcjX1VEgoNhVQNkrOUAzLoYxrgEmcf6yk4jbchw1oYqPbSV8qwRDEi8/JnXWPx3Y/cA/s
	zr8qcU5Oio0GgxTvGhQ5+UM9dIUHPwxZki6RRTQW92VTbD42dk/3DkAL1kzFVQI+BkMSR1a1I4H
	5vhhP6vIys+gJw4GKPMx+L8il/cX4Z0OX3HoJOVsAojGeH13oseeUNHShLLHLXeZ64O1jSlGpx6
	wJYLzH0XcMslZcPUlUVqaVXTPQkT7qwN+YsI1hqtg/cKkePMgCAXExbHBLRg/3TC8HJI/Xj6z7H
	ESl+PzQA==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr844782885a.3.1797601352849;
        Fri, 18 Dec 2026 05:42:32 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr844779085a.3.1797601352267;
        Fri, 18 Dec 2026 05:42:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28464sm3934360a12.14.2026.12.18.05.42.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:42:31 -0800 (PST)
Message-ID: <f1873610-9d29-4f12-b97f-34c17ce88df6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:42:28 +0100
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
Subject: Re: [PATCH v2] soc: qcom: rpmh: Preserve the first error from
 flush_batch()
To: Lee Youngjoon <getfeus@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261205-rpmh-flush-batch-v2-7d613ac2dff0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-rpmh-flush-batch-v2-7d613ac2dff0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX0X0Kx+y8GtRf
 K/xkcuu7PENwS6bePRs0f8pkish+lS9dfEoL6/tNR4rK4HGjdL8blf2pm+Lh2ap4MuIitFBDynJ
 XDT9RoiMHcUzzaPHzbkUhpk6BT4TVMQ=
X-Proofpoint-GUID: i69GNg5Uharc6uVp7kFBM8YYf-OZ5oYU
X-Proofpoint-ORIG-GUID: i69GNg5Uharc6uVp7kFBM8YYf-OZ5oYU
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b253849 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Lyd-djPgaPXrKW6U5S8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX57PsgAob52ww
 TNVGm+vYhRlgIo7w2JlK3xtDS4Y5jIuwSNA5xDuMuD2Y6G7C0I35duOyZT7KqL5SbMrO0pSvU+t
 pXBTT1WLeTSqbWKfr9li2DUEcv9u9fug2oiWt+TAun4vGjCxqUvD3Rhxu2oL3QL8fd6kcJpdXWP
 sfcbpb5qSjHU1VYk707iHEUkcvG9bBqtlKyOGKWE84PfAJuHAon4yuSyjjEakJtOtuKTPOZVds0
 qcaCd0XzyWtm6+/D5tsklWbxD0IIY0cCiu3MbdmrrX3ugFEG6G3VV2phP4RNWXbkUBkfvOSjiHU
 sPQANUCwOULfsHuu+HdAlIQLfqC/v2eV564MvwKhftE40jOcaQYKWgG9omg/n/xiES+UInOhGso
 5UvVK4yoCBIbCL0RhkKH4QY9YM8EuK1MDSdlx2Yhg3CIYABuNY6xOom8nnm8+9gKIE1OQSEtebi
 G+inhJU7J4cdSwPyMJg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180054

On 12/5/26 3:42 PM, Lee Youngjoon wrote:
> A failed sleep or wake TCS write skips the rest of its cached batch.
> If a later batch succeeds, flush_batch() can return success. Once the
> individual cached requests also succeed, rpmh_flush() marks the cache
> clean even though some batch commands were never programmed. The next
> flush then skips those commands until the cache changes.
> 
> Keep the first write error and return it after walking the batch list.
> Continue to try subsequent independent batches. A partial flush then
> leaves the cache dirty so the next flush programs the cached requests
> again.
> 
> Fixes: c8790cb6da58 ("drivers: qcom: rpmh: add support for batch RPMH request")
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> ---

I'm not sure this is going to manifest in real life but ok

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
