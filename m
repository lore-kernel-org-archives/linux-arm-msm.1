Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801975;
	b=a0Nqx8NsuqWotlkKUI/QHhgZ1zuN27qdKP/qOmaTBCl6l6bCPnyzEoL8zmb0vbPbjYe8
	 qMKcVLZd6aI5U8wgmuWGJoY9VPZOPGWjpn43CKs7jSMHuLMPEyTd48KAZDSUf7hi3uaei
	 uTnCapI34n0ZvxxQbygVxfREtRJF55FG/noXD4gGdkXxXKbgdkdc9LwRkwSlRL/iKMOGh
	 pL6CRaZfuUCVLGtRkOW3tPhN7Rvs6m1bRVAOMZqVJj+4SqO7aF0sUkHsL87n1YPIPV6Ue
	 +RFqU/EVy7YuOwNs9NRS4YF64xwRwNpjifYRVd8betmnGIa44hOqux/PLlqBMiqk3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F7038K5A83UsjgyTsvKJlFUjOCIuYAdCIZ7rsmda36I=;
	b=Bf2VCf/+QV6YUcEU9kRYdwu0oFUFlVgavziOBdMduJQ+qTO1KvxPS8CtZuNjPCZbe2Dm
	 8224V6H18jFXtwUNmJDpBnel+BnXEv2dOnvEaym8KDyLnml93Luvz8RD8SMsfux6X8rrF
	 wgHBxnRRSEdCN/71G2CPnA+suQk+JHM9wbfTQNViPAnJ06P/s0IeYR56qJ3dmLi1Odmxu
	 Vbj2v84buJ/jHQPhREUiuiaiV9UpLl5Y8mYBelzNC/i4OkD//oH6t+8qiO/G1E0jk9BVn
	 m1Y8nrgULoEPjnieoCtoAdeHzqcAeBDFG7PEuqSq6C2suPQyBaD3VjATcupGt1ykgaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dr84/hCL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMbtUatm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69068606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69068606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dr84/hCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMbtUatm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSkX3334547
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:39:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F7038K5A83UsjgyTsvKJlFUjOCIuYAdCIZ7rsmda36I=; b=dr84/hCLchb3uPCt
	Ski2M0V8QLHIQWyi8tZR2TMM/0x2t7CRviN0WA1JJHf3djIr+7L0/zIg2AKWJGXQ
	HM4zeGLJd5AbBZ/4EasZ+Rqsyio5xQProQdeuaiF9abvqhrQxGrh7YtTVTO0F0zV
	OzHIECpqR0GPXc2Ltzt68efHuMKqGw2xyDMvC38t5o6mP/2mGw3pOrirCVdccEq+
	D7Q7190rdf2YdeDOoshsUQ6d+/noC9Lywo8YPRQ7Fu9CM2ddjF+ocxEog80xyRWB
	p7+AS5fIa7vqtmG3UJjwN2q+BUmpdf/9P7Lgg2rfqCzYSJ7NX8KNu94c6922KCpn
	D6HBgQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22812-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:39:34 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso404149b3a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796801974; x=1797406774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7038K5A83UsjgyTsvKJlFUjOCIuYAdCIZ7rsmda36I=;
        b=GMbtUatmi3I88SoT4XFb6ymfThzS6u6oEMKZSgMW6IJFOMX3IkP+o2WqH8H+UXE3CI
         +JougXr3rrAobLVnEXPmyuG4V7xRaQEMT3udeScI9f+tBxvQZnVUyMczJ/ppeCg9FX7m
         9aDCM5lm4ija2A0UBa+oB8kt2fiT3jUiheQTsHtP/fW+OEDvzxAkMTIrMCOunB+dfStF
         R+VElBPNC7L0RjGUtaRzOp2WN2nYLTkM1fl0HAUm2J2kGNvboDiOQG1QNOqqhAmwxD7s
         f5PFolZ6qCj32byaYtIf6wb3Q/+U1OsiuiIXxRU+tnCfDP3DQT46rEiSaxir/FBahomN
         Ykww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801974; x=1797406774;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7038K5A83UsjgyTsvKJlFUjOCIuYAdCIZ7rsmda36I=;
        b=Lgj9r2vPp77T/X+4u4OJpE8hJ0nttpNEWXMsfdgALyUGSZChJzGjCyrQxjtdSqOpnL
         LjoAQOOyL8IAUEB99S2kBlenmq6HCIR09hMBgp17tkDGATlw4vDLEOzNXGgfpsj4XExJ
         6FxdkeKUni/mztvn7L6gmINI184C2qk2mkYrgEQoBPt9sD9D3ImVI2/vumCmz4eukayj
         DqZK/jsX1Mp5l49u2N8Vp/F+DuHCdKk/GXtaE1IZRNhrI8ZW4sH965Hu/Ayvv31YYDar
         cCTNpa05Eoag6I0TNLupLFU0+QotKAs+4RMDRJTPgD78iLUEzGlRP5w+qAOhC72f7axT
         fBSQ==
X-Gm-Message-State: AB4q+uGiNA9/wdYHu+U2icoPqHsYJB0vcCJiQDtamMpqR3pG1byRT+4F
	FkbsUue7gSaYIz3ljZXcpyG7qgUiiEKOcRFQzFxKKKm2kTNrge0O9IkwwCHTZGO9dDHWbENKWS6
	bzSYxJSCr23LvwDLTJ9uFyzWJcPIUs0kisy2j7rO9dU58D2VbSPl7RrEexjjcK8BqoIqJ
X-Gm-Gg: AZFdTZfzbrGu4uflRboBDdICWEfA/sRBMxEhVfMHCpOV2d/O/1gJtuMyKvFxnuGG0UK
	JcPk7I4dktmDy4b5Dbxvfd+I7J990y7VmFo+syOl7PZAfMNnV0tnNVMG8pQPzOmjFEKMAoLGEn2
	T2Zpr5xFlgqFhRqGo6qhQClKLJHpX5Uuwe/wiyyEVLYU10ds/TBn6rENSoCRt5LnSqHIKq174ik
	8a6aUkWq68KdP3C/My+OCTio2b8BfcsNBTZuMMofWOvzWnk/e0eS9ZioBKCumi37LbFXdH3WnUt
	0rEHUqBdLb8LUjJXpG1oYBxMXAwydXurWfXk2hbfbZnQ06vxFMIikQeoHvGdnRzA05AVrH0RK3E
	sJLmkoS6JQp4qOL546PglYWgsSyOdYBlp4kctDoPzeHyClg3XA6fPNENnmP5o5tfHKLhbmoaLvq
	83Ud4j5QreLI/Ni6Hzoev1Qh0ynmVY/aUI
X-Received: by 2002:a05:6a00:94e2:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8e4fffab33emr2156161b3a.34.1796801973921;
        Tue, 08 Dec 2026 23:39:33 -0800 (PST)
X-Received: by 2002:a05:6a00:94e2:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8e4fffab33emr2156141b3a.34.1796801973429;
        Tue, 08 Dec 2026 23:39:33 -0800 (PST)
Received: from [10.239.96.119] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc76a176sm1132025b3a.49.2026.12.08.23.39.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:39:33 -0800 (PST)
Message-ID: <1ccb4a63-2f6b-4061-920f-5a487a1204a9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:39:27 +0800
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
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
 <34c67dc0-597a-46ff-a323-f5e3c4399916@oss.qualcomm.com>
 <5cdc8f7c-47b4-491e-ac4c-937619588e0d@oss.qualcomm.com>
Content-Language: en-US
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
In-Reply-To: <5cdc8f7c-47b4-491e-ac4c-937619588e0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rmy1BRN75FnEVVcADk275ofs2YmUMHdp
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1905b6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=v59FS0nZ_S2VxIqxEeMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: rmy1BRN75FnEVVcADk275ofs2YmUMHdp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX/VaHMXOWcpZE
 OABIF+3HOp2kgWsTT/pDCBJFw9gYDguYLqgPzHV4lfSJiwjs+8Lx1i9ZQdbazkpTlQQhAZemqpf
 hw3VYV3U39hGZ0X1SDNmmmtvjJ0dFZAr0upXyL0lPQiPDysxfNGLii6r+0born7V/uoQ3tmsfrm
 VxuJdAC1NxdB5vVLsKbYugJpKhyp++gDKk0po0RGp5ALJU14LdhYi7TqFyECMuA+6965Anybm5L
 PQ9suSAxcqAg5I+i+OHJ+aCgAeC5TLtsl6Y7s+bOnMz9TM9Qq3v2JNrG4CPDNx01Gqej6YZOWtP
 jCR6h1Rna7FXOMddB7irp6nXUIMX9+zmUGfChPZbcVlY0GZQCUrAeQUwVOy/gt9P6hOZFolU3hr
 uMTQ7QHGqz4hIovGf/2kNM97QU0Lg5911s+QF9X6FllPbCMx6CwPYvgZ/0dLgTOqOP/7lTmz+4E
 U9hh6gu21LKelz8kv+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX7iPGeXjaPGss
 R2QAmMy6C3LOKL1LN1hMdbmDrwqYiyZE/KAi9zPt+QF0p/VQLkE9Rgg+dL/Yu9YP8V+nU6bUMo6
 FnbCZ6FK6AWQ7osZTQc034yAebGWvyQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090027

On 12/9/2026 3:08 PM, Nihal Kumar Gupta wrote:
> 
> 
> On 09-12-2026 12:15, Nihal Kumar Gupta wrote:
>> On 09-12-2026 11:22, Wenmeng Liu wrote:
>>> Add the S5KJN5 image sensor enablement nodes directly to
>>> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
>>> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
>>> and connected to CSIPHY2 in four lane mode.
>>>
>>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>>> ---
>> I agree. We should have enabled default QuP I2C in the first place instead of overlay.
>>
> 
> If JN5 must be enabled in the base MTP DTS over QUP I2C, should the
> CCI overlay be removed instead? Why would users rework the board for
> CCI when the sensor already works over the default QUP I2C wiring?
>Hi Nihal,

I'd prefer to keep the CCI overlay as it is. The two setups don't 
conflict. The overlay doesn't affect JN5 over QUP I2C in the base DTS, 
and we still need it to validate the CCI bus. We also plan to add more 
CCI-specific features that QUP I2C can't support. Vijay is working on 
that now and he can clarify this for you.

Camera daughter cards also vary a lot. The overlay gives users another 
way to match their hardware, and that's part of what this series is 
meant to do.

---
Best regards,
Hangxiang
