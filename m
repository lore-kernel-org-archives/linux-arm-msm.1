Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892835;
	b=p7pZhotI8VuVRxuSijLKCZ+ZQU37HUXP8s1WqRNbvAqhqgkJB97204WpxiL1t5r8GJml
	 CeIkxGCbzjV2O7jwZqgAWrZRIo6EOzLd5v4j9NqU6seml9ODFwQIGyo3bXNzhEYqNlhSE
	 HqKSZKOWqr6DRdZP1RljTJrtmvTb/ibGhAKtduXMJAJXXnQ+/ki8wtJDfjafoTB2xCCos
	 n19xBMo7UFbsE1r4+o340WwPr0hkfEsqfJb8Z5MlGzCeYeR13Z3zubVj3bU8ztd9OWjQ1
	 qBLKoUm+4Afjgxh1/WnTnD/rPJUT7cLACD5QsvSNGRqV0jWfmrB1uxMrQHIlRvcRRbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2YXw3ZWrSjrBPBwwaJEFaTkvV5JQwVuQA1YLM9CRVNY=;
	b=fVv//v96H8v6sHeRSMqIOe6xHxX2fzzj4DInfhuecRIVe79tBBKz6Q8ygorxjDA3r6Qo
	 zWDYp+6dtgLcbOWuYefVDGX0u50N8FEIej8E3iInPyr08zDxr0cNDa/36xBUHj8lpN7I1
	 9Ms3JfRvCrQU0yhp9swk6PlyEIqY82qgH9iXPhb4VWPO2ZW6bQvyclfois4NkkSkiYcVm
	 WTRqOp9m6635+RGHJv6PgFuhhOuNUviEddGt2VvHtUWZe/ZZdCo4YV+5AOSWoJYGnAxrJ
	 BN+lIkYB+asLAsx2gY0fUMwPI8cbFJdWvCM9MwUL1Y+HrIXLho8jRuCBSQ6DRCiGu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XB37P0//";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h95SXxIM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C088606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C088606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XB37P0//;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h95SXxIM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SDCF3900661
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:53:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2YXw3ZWrSjrBPBwwaJEFaTkvV5JQwVuQA1YLM9CRVNY=; b=XB37P0//Jaw/KG0c
	CVHRMlImvO3T4BTI50vL4rpYier2bmv+evMlu5vtQr7CvGcUewVkXDfQ+I+U2yv8
	bgtZj80BCsorojx6KYgxRXVsRtSlgiJkMFpgqQXIwdOueUdVsudXF5JVGTpJzz2a
	UiUk15fe+nloz+KlhERXPIFP561C4804NH2RHPxmYF7PwzVghL/ONfhW17nHbs3K
	JBDBm2jiNEdCKl3xLTKm8LK+uaLqILGVonZUSRGR2Ho3PvGdzCQbfaMdfxbQdMQR
	P2NmVmo2/Us7r/3wW90VZ5eCc1INNXipkNYBfUrjRRlisxEVSX0uCGALRbrf6/16
	YO7iGg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjga3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:53:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so697897a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892832; x=1797497632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2YXw3ZWrSjrBPBwwaJEFaTkvV5JQwVuQA1YLM9CRVNY=;
        b=h95SXxIMR/FyCiIhzZxfoQMBr96O8Ilh7CEnjdSVTi0XCigSqnf+ZSf3/sEnLb9D7/
         XsRcq/zpyBbJMq0B/EbPldN0MRtNhUOcic1xPV49cLfN/gf7hce9dXyJRPWznXJsEdbh
         QTv1CYMSLBTIf+wAufBuUWsiDxZ+sswwtwR/v0ZYwvdnLvwJ6qRABPgLeTOF9h8c9HBO
         ngW6vsQXlJbpM5k6aZwGrdGIXQ4bicfSYoASK3BGz3XKpOnm+F6cTmR+FsaVPu+InYnw
         oQEdKCkMnkFAeIfSIvlFPhB5+c9Un+ZaLZ5ahpA0Uti6bK2A8o0EspbcqjcE8LQbmfUx
         pMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892832; x=1797497632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YXw3ZWrSjrBPBwwaJEFaTkvV5JQwVuQA1YLM9CRVNY=;
        b=SoljKAEe0LHLxMbXgtrCBBP7S0MMEXCdi5YFiX5cm+8/3GH3scKk3A/LECApldgVPt
         U69sEFNZWsiNYKUynKN6SMWBGBtIuFK/CzL1kBbZRxHM5DX5WSWQU85/dTp23MXE3dEm
         7Fngg+r0ptada802sGxlhhaySQ99aOI1LOj1rKTo2/ZSFhTm1CBGUz5G1QwcHsMggvV4
         hdMAF+BzF8FM3ENveDBCSEA0rmOsxdN3X82kb+9Uh8ewByJ9vKtpmLiXU4HMYKcgVnqa
         fuk28APeOiuWwXKByN6yT7lnZklgx36l0ok55MC5BIqDwOn2DkWlEraZcmhbPXlraarg
         /Kfw==
X-Forwarded-Encrypted: i=1; AL+hErEZM577bfymDw5+oIYZZcedvuI3g2/bbV59ry0m/nDC7cbIMyYhJhP/NHzikkSi4SIjFqJJ9eT7uzaVscwl@vger.kernel.org
X-Gm-Message-State: AB4q+uFwRxQ4NrIn9PTlP5ZgrIUR+vIqey2bMWBcI4/4+HvneorTGFbf
	pvOH4kNVpQ7pBFxzufGZvN5UZhU3dRqszrBhw0EDkdoAV5wSQOZ2ekod+Q4oLnr+PAsWgjxDWBk
	CzydVc8CY8nEIba/dMTiJkitKo7nTRobxa6EFMIcVCwHP+9u0ZIpF5Eea9ntpHulmlev9
X-Gm-Gg: AZFdTZevJWQBjyrK0YfSTJuKKRgS+0XSUNrLcfb9T9GG9Eb5HQMCb14Q0l17YPY9jiU
	HKrnPvZro2VaJCplRv4VZoH/tq7ivX++IXsBWkjgC1d0Z2okK75FJoP+PgN64Qhq4PJ49LxyFFm
	9T6LW/bri+mnD4oKwRFPJnUkuqFl1PAG/j3rFHcISUNik8g/QJ23xMiUyNRQ1GIdsv3fyTmsbMu
	QZn9B1Fuyb3CCh+qq/CzAQN1yxbTJtWNHiZy7Kzktc6NpCLFsxPNCdvjRYlgYHohAkQxkKbqJwz
	a6/OgcDsZG9gogpn9xwM8NKqVF4OCzTlZBCJcrSobt6iT3FKE8zL6t69618qkeXs+xls4E+/Q6Z
	8neSbYSPa5AgtAkcV2TkOUrZxUvQtzRK2DRJdYryGggpd5I+Nqv9bTuMN/6kCZYBFE+mSO02yjh
	7LU1aW7JRt+X5gSeA238LQnM7QzNQe4geIZXsqQP09QQ==
X-Received: by 2002:a17:90b:2d4f:b0:3ad:ce24:acfa with SMTP id 98e67ed59e1d1-3b86f361d9dmr5765309a91.20.1796892832343;
        Thu, 10 Dec 2026 00:53:52 -0800 (PST)
X-Received: by 2002:a17:90b:2d4f:b0:3ad:ce24:acfa with SMTP id 98e67ed59e1d1-3b86f361d9dmr5765294a91.20.1796892831872;
        Thu, 10 Dec 2026 00:53:51 -0800 (PST)
Received: from [10.133.33.133] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d357d62sm3031210a91.5.2026.12.10.00.53.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:53:51 -0800 (PST)
Message-ID: <a549d812-9a44-47ad-9a8f-f414a3a4d1b3@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:53:47 +0800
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
 <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
 <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
 <f00d6dd4-051b-4845-ade4-af32a3adf1bb@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <f00d6dd4-051b-4845-ade4-af32a3adf1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hHkL2-zRkGb4r3BvnVvnyLg5cPTncw1K
X-Proofpoint-ORIG-GUID: hHkL2-zRkGb4r3BvnVvnyLg5cPTncw1K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX1/4xd89Bu/PA
 fX0T6IXX3UyPxg7mb6p1bEhb9AjHNHxduQ+t89c3VvAbc9V0oFhInXCv33swIMwX5fs9+SLG0uW
 xV40sZLjvzqGeKahqtOL3d88AfaecxU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfXyaziAgd2Wh84
 fqmUmAZfkJbiMACkMbfpubyPjDMxIb8uJ/jfUqroL2HaOzRV97A4qJN5UghjdDsqVvbEMZ0ALht
 PQ5lPUfjc9t4XenV3KUwds1XETDEPK1yFP9dxvVzRfl2CJWoXprwHdfIRyn18zETbE8qcy6ivrK
 QNaLKCfCnX4n6dsZMdtRyBOMZ0iWFz2fYY2f7LGwyh4Adhdr2b7bfR5bYBIX/Xg5pQ5H/A29UQO
 UDM04jCW/RIfuC/Bd+93dX87/PiB25l+J+8giNOha02/WwvA6RBuyjHA2p1mnxly7sfygtj43VG
 O9DIIu2yYdP36/pbHv8s3QsKXq+Jl7vm7cySJIkxj8SbVNxLXonuHo7gF2Q0CKjat1cfZ0yct48
 6Ki7Xzj9vL8fvBr5cCWISSBQHw7kxfewCPP/9KrJJh92uD8Ck+GeCujk/LVJBOFB4wjNZoO95Qm
 khKlpdh0Y5ei/W9O50A==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a68a1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=GPnCJ0zwndCE_zAZ45IA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100035



On 12/10/2026 4:42 PM, Konrad Dybcio wrote:
> On 12/10/26 3:57 AM, Yijie Yang wrote:
>>
>>
>> On 12/9/2026 4:03 PM, Konrad Dybcio wrote:
>>> On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
>>>> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>>
>>>> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
>>>>
>>>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>> ---
>>>
>>> But why if this commit has been in -next for a while:
>>>
>>> e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")
>>
>> It has been merged together with the board DTS.
> 
> Correct, so what is the reason for sending this very patch that
> adds a "bare" maili compatible?

It was sent upstream before the DT for pd-mapper to have its binding.

> 
> Konrad

-- 
Best Regards,
Yijie

