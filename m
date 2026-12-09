Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812442;
	b=Ea5bsdFf7FTnRVNvccQluAkH4iqAtg1joh0IGrhjcES9/SPwAHwjzokoNUmrMd8N5G2C
	 3QyUyp3ZeH31N1PaIZ900SBAnaevFLQAfX2QEiihKoiilCbS/qICmo83Kq1H0eYU8hlpK
	 5yW4zLmfQozNq1+dIGMkT06yGXkT+a9AWS1DTcwIFoM33jnAewInzKhkuj/9R2bxiFtzz
	 j9C7v7fLldCqrUofGfAW0DYqd1S4ulAfg9Saa+DO28nQ8yYlj88j/vRgYDahnAbBt6tO6
	 UoApMbe8l5bGlQUtZYMOQ9S+miFIC5V5dw9CKfP1f5NuFJ0czSUEL3LB2FLgzW5yxsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
	b=k2473eqQ7n2I7P4Ytrzn/kVBcdKRhViDJT7wEfAQIP+pB0VUauemJgK0UKuBMFV0Vkg8
	 2sO4/Q4vhRywYZRsPz3LkP1rEbbbmbNQwvt51R1RawKd6H4URw0jtCaeX32KGkOsQWwlB
	 vdhL+ClbMMCFxWmWUPlgsLgRp9UxlJ9fwmIYoGN/L2lmxBmIMjoJ+ZPxyNEbfPF7J92L7
	 Xj1AxozPqvNHmW8nj6X77ZWCt0Kk8bNipuTQJ87nIfUPEEqP2w4QUSVBimooGHjWuRiSy
	 O7n3fHPyBRRqngUE8wxrV9tpa75m9lyR0PfbWU8YiTGKkclWc/ECHAJQ5kw5uHuspAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a/rBIFJB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C825g3Ag;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF02606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a/rBIFJB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C825g3Ag
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMj11498664
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:34:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=; b=a/rBIFJBKMqG2EDL
	4M+uuBHq4tu3RZb8DeDqHR38lSqjG56J/WnN809dJyupTOFJKxhwEemHk3WvjvZY
	Y4HHkMF6clzMCStsEpVJMdV+32X4j7sLiV2izaaSubDIljEHb42wf7nCn84uujJx
	5sv28VxkRCAv5ScYPV2udRQ+4BXlt++tqxAPWXwDhU4QQf/9g1yKXgLUAXoJRgL0
	f4O2JWGlY+h2/W5FaeWElAwNNBFTO+eJsuuWWuxsp9Ia/p3WO89fUOBKQOF6OAkD
	jGaE+V105hCH8F1BEbZDCeRpqM0utwh2N/M8Fbbj5/pOyLQ2A0ZcDE8h0Ix2vtyK
	SX+D8g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b4ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:34:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so1308871cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812440; x=1797417240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
        b=C825g3Agsx3ISnNVA9GqHHolA65LIsG9HXXVF/Tnc3w9iANwHI664Uw7/qK8Xpz6lD
         BjSYgyU4lbLpP/Gpu/+/zF8E0+9I7+0RXL4fc3DEUHFrsqRzpvkP46ykIb4tzVR7NzeQ
         HM+AcWvDuLD9MnO6wzdIlwc/ShXTNcDOyrxLsbCQpFAehBt98KVLNI2G7w2rkJTGjPAm
         4kU2DeRkyRmcHU0KZOnEtdKfberm5ARELXSqQbZ6dmB6zWH4I7Azpb0udhKURgsm9Miw
         FoYYQgEd/8IGq/smM+YWxs55kkFIIb18i9eo6PyAF4Cr+p2q2wh9b91aEsk+28fAGBRU
         39UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812440; x=1797417240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
        b=fEPS6Da2XL3Eaamw2kHRT+ufv00tcWJa3txz7GsNloqiKt8/NguJV7aqj1pnqeCvCw
         hhBLFbmad26mvMYWRVyh7H2vSrJO8MND9aAATQbSbFIRCuIljd/OI+cj/fnzK0sdVcPi
         YH+pL0lOHWUHkHwlx0LNa76NrNz412e1+o3m9Id2XdrnflFzRib7XtKPsBFj1Ri3lNLa
         84Hci1W1ERegr6IrNNVGInLfVrc4+zZSwPBii++K5uHzfMkCmZIJxE8w4GpoZjZAfpTh
         ltScToL1YaDGIYggCWRftCmYcYq0ryTNlHVgRhS7tVRpYM2myasRDqmuyrWYkJ0KQUOL
         YK6g==
X-Forwarded-Encrypted: i=1; AL+hErEKGGg/2QeQ9j7dlsPoCOQZzeIEvX6ar0L8E/51j0i9CaokfXrqjrWTBgZJK3e7N9Em9hxSuAW4iznSkSp4@vger.kernel.org
X-Gm-Message-State: APuU4Z9EdIvo/O088DhbSNSaA5LFXwB7nw0ev7nn7mKtI4bmIv2Pkz7Y
	CJXmJ2pyunNPssmqm+jitdgixLYlYcXYrsqpTalcz1sHic0R+x8AnKEsVHs1zzghiCvvUaxpd1V
	fXi48ARj2Li7Pp751QrauuGBEEZ+qJlZ8hmTAVnQaKNBMnU9vPIh6+hxMXbMRU832ZA/+
X-Gm-Gg: AZFdTZcUyHhbpihTwBaNbt8fXsPmTkrXx3hesGiKb+00YGD3W7qRoCZeLBR2Fdz5B0w
	JhafTTsARF/1DCi69KkFumtICFLIikrz7S9hxOdOy7/dpXwxEuwRdvh7FKRGtZvYwL4+6skCmu7
	djlp6l51CugLlxzXUBeGrgrktZkjgnJfg5quTi3233/rhHqOGO+FRyafyIRFvC0OJ0slXQrSoiI
	9jTWLKAMNlB/ZiYCm2pYW8+9ii+JnxNkQTWydcZgtsFOYS0B9yF05CC5mtPf8Ws8xgZtcuwGkvj
	+8A1ech4rPNsFcnihcbKQQRr3BNElcsOe1Oik1VO7U1zPKxP3BOI6QcT/4liQvBW/QqFrdkDPg0
	lA0AwF1w93ZNwf7s7jN5ASeSVYf7wLQlSO10W6aB075lLDed2bPGwgOBMq3WKR7qvnJdB9A==
X-Received: by 2002:a05:622a:e48e:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e8505aa32mr9418671cf.3.1796812440183;
        Wed, 09 Dec 2026 02:34:00 -0800 (PST)
X-Received: by 2002:a05:622a:e48e:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e8505aa32mr9418311cf.3.1796812439617;
        Wed, 09 Dec 2026 02:33:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm67444566b.3.2026.12.09.02.33.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:33:58 -0800 (PST)
Message-ID: <90669b75-4c0c-4d00-9791-36ca8d21d798@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:33:56 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap
 no-map
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: hr3-jeAs5I1Ihh12lsXPYngtxkj_QE1p
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b192e98 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=WgsKx6pSzmChaL6fMIoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX0Eb+9Q0R+EhQ
 OSegY0w0f2dUal24ZyyJOUogbJtK8kzvH8W+RR5gnBKTDJLAXGa5Uu6BSuHs6VrkQbWBohlZyQE
 DiyImx4lLDJWDnC/ztJkz8+cVtkV/wcP/YWisLejBMXLpweP+//qy4Gmc9ncY8HRDPsnadpjvSg
 079n2R6IRCjJbyV2yVAoiNj9dqHyPPEuSZ9NbUgqKjhd5qR3WkbnF7svFKXdLEZ6YML1Kj5KEov
 nRbaZZbpaKLOPgAeNRPIX6NIAnjQUlZtOWhvnYdecyodxYA8J5uuISTaWOFlcfUKsbA2OlPr7FC
 VNNkn2mUqiB1KMT8VS6GMQCYApGGE19XmxHi+c4Y2dPBV2TkYCq9YCutCtLuVim3vVyd9tjrZMc
 vqrgEpNL1fujhcAiZmYAZ//rC+poTbvQvuBysZZYEb94L0Jqp1541y487TKvQ6Icyxen2eKd3py
 T55pr1fcxEhRbIMzpqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX8NjbivLwYSmd
 dDy66CGR9WJhbo3V/1HH74YCYoDtm1Mm4lqiRvOOF+/w9vIP5Nwn5Qt+QzHnxAJFewcl4Qe0ZDF
 25xZz8UYoPrSSW6PIKFYxhVTNI0uOm0=
X-Proofpoint-GUID: hr3-jeAs5I1Ihh12lsXPYngtxkj_QE1p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

On 12/8/26 3:30 PM, Vladislav Poplavskiy wrote:
> The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
> but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
> (qcom,vmids = LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
> probe, without allocating it from the pool first. The CMA pages stay
> available to the page allocator for movable allocations after the
> hypervisor has already revoked HLOS access to them.
> 
> Once memory pressure makes the allocator dip into the pool, the first
> CPU access to such a page (e.g. folio_zero_user() on an anonymous
> fault) stalls the core for good: it stops taking interrupts, including
> pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
> failed to stop secondary CPUs"). Nothing reaches pstore.
> 
> On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
> browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
> stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
> stable. With this change the same load ran for 2+ hours, including a
> stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
> down to ~2 MiB, without a single hang.
> 
> Make the region no-map so it is carved out of the linear map and never
> reaches the page allocator.
> 
> Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Already fixed by

c5e78d1c30a5 ("arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map")

Konrad

