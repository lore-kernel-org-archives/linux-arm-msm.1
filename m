Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979206;
	b=sImSrjhLLlvYOSQ7a6elQXd0Xd5/NcYR9K5SF2kiq0jDbPnfgjeyed1YRwM5sDD5uAvv
	 pqqfuolKt0dDv0Tpx0h3pMB3YRT7r8fkOsymAP0FsslNmyX2ySBrOiK15GlX07j/ixovX
	 jJDHeebRdRo1p5RJh7S79ziLEBpJ9xozmXu8KONVb1dzliz7oDLwUZgR7v0/tt74NSc0s
	 1ZUq76ydZwogtb+UZ7CqrB2rkHk+TmXnQBPvBL+cuicgyiIdItM4BUZpdllvX4c6a6DL5
	 YqmmAT1gCe3E3MtAjRcPUkaZH6vnnGr5/OAzg5CYmIp36+3XfOEiyQR6V6TGybQ+SWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
	b=K0m5CL7w9YjhuWcCWegmk97cxTaJRuKPJE6FD2H4o1dc5RFTKm+Oud/0IMpw6rKbbU5p
	 qiURoI0X3cywqjCfPAGFrvMmH1zInwOotfJv/g8JhirZlSFY+Tbt/38vbos0Am3XkvC1X
	 /X+SeOHQiDu7Zo8oas66XxGSfHkD5mr5KxLpKOJl7yjFSXpuFTg7mswWNmtmgaYxxGybI
	 93pn+EgARPYv19ITkPKdp2tmU/KMFYITNzO1oHpUviU38eNnTMcWVJ2GApLuNwgGWJMrz
	 Ckif9hwWiCIhyIPvlhTWXYSa0UKnvaUElEZRvvk8YzxUb91OnHwQog3NDUs6748nTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCTI3UeB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDbFAReu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4320606A691
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4320606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCTI3UeB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDbFAReu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZ4a2956647
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:53:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=; b=nCTI3UeBuQU1Sphu
	Fsyhb41353mgeB+56+3lF87nZ6jVgJUKKo5Z/cb59kZpSflE8sFxzoPutv4/ipDr
	fOccK+do+DoFxZO5RU7k6ep2ItZXmZ5PT6eue2/1rgl1O04fxqQp0MVgVGsy3hDX
	yHOgjLy56pZ6dHMiyHbQKPaeKr8r4kMaimeNRhfg6xT2kJDdeyKE8SsAOIJ6hRJ4
	Fn3EQ5rxL1apJd264hrQnUJP4M2ZGjBnuYscmY9llSh10iydAimloDYDt/rpPHLJ
	/x96Z2BqzdLMY+DGwM5AVvnkajBvaxs5HcjEndX3mP+X9fODMvP3kYTVw9D0OskK
	X5aBIQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw27ju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:53:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so2618811cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796979204; x=1797584004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
        b=fDbFAReubrRSynUqjoA+m+lkcm2Ewdz6jk1iyKs8qM28xzmXh1Js41S/W3s+heXS4L
         NFyBhdni78aUdsy2WikMyaBc5TGYKHdecb0wsIH+XrFb9O/TdbETTd4KIB3uIxIqVlsZ
         rDwswAcCiGWFZ6ZOpaT1o7HfV6EUD3Vg2Wpg63mpjbY/v0NPvEXzs7TQRI+Uqi/yX1Xl
         UIWBP07cZDitgKRct7TFlOeWmnw3rgoO7auGhY0S4noI6HVRDYTrarWJnJAU+nUcL2vp
         dNJ1fgy0O0C0Rm709mUbMBblqEQAPhsYgPDSRWStUL72II+QdKH5PXInxhig5GnLZsaS
         +ITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979204; x=1797584004;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
        b=xEbYv8EkidJ8nbynpk5hncfQfFsS0jWPajfR7YaYPNbT+/he3GmEXt750npEaAo7ER
         rQfUh46I64lSfagZNsLBNjY2y9eDJ+unOOV0Q1XwFgfOPT7RaaxRSLKI4yalpCaRGzIB
         CfGePIRBYiNEkv48tTmQLPcwa6gLleqpbR1NwzG97m0dNkCsiIQpDFWAedZ31RqL5SLy
         dxMGCimN/l7TvNA3KYwfjkq8nCe27s8tpw1sF7ExJFcHrGzsgO+Q+QonPFeS+ShmK0G/
         wJyfk1qCQze3NlBf9LkHVva2lxY3C3hjFBbxex89F2Pn12viQqSzt0MRHwP7yNvFib2P
         Mchw==
X-Forwarded-Encrypted: i=1; AL+hErEa3DfCyarboY/2E4FmJqnNnABNzhbw0n9MjnnLW3zG/rH52Pf1220dmt1YIqcFKHjgPR7a6aeP3mfvLGp0@vger.kernel.org
X-Gm-Message-State: AB4q+uEFIsQ3hoJLe/ndvzYt7HiRBxLxqXcRlwyGVZRhoicj+kQeMXpD
	xfqobj6bH8SceCucRXYIlZIhT0/M7ZSPl6qOX69djB0TkxGUgCviRP2cu39PLl+3C19DEw6o3kn
	7r9Qb9I8/U5UiZUQs7YTuI7M5WUf/1fx2C+mLGIFG9RmXTuUepJfYVCaShmzWe355k2tn
X-Gm-Gg: AZFdTZcvSAfXkuhZ+pPhMrLLNZ/DzHKo1mFDWZf1B940aUqBujrZbZZ/LjbLh2tSHlx
	Qz/W7k7CThomJ0QVUknBAfjN1+Eu//h7fyXRZaRf0sY2knSykbWLY/X9ZTSDxysegUukSCWRx+0
	Nx9fnggLUy/5bSGHHb+r2kkCRJkYn1LbMlo+YAlb+2tJOwFHmWtYGIKgsb9+HXo7S5WEe8ieU3/
	dCXRf9cVRGg70eI+lqugoeuMAoq0W8DIFlkIKmXgH73hT7nrvEIU/bePirWIA4ueaTEedD+KVSi
	VfhcSXMeKDMmnwkKIomFjn0/Os5+kqb142Sx7qnkLSALt+S9pFYbW+UxBPUfSDWvqh6L66nwNS+
	mu48oxLM0k+qOQ2arYxnUl6RQk3oFiz1zKw8QaloAax78NP/AYXD+iDWcuX0fQBLVOIViB9c=
X-Received: by 2002:ad4:5cc7:0:b0:923:d3d1:5869 with SMTP id 6a1803df08f44-923ed037f94mr8137036d6.1.1796979203751;
        Fri, 11 Dec 2026 00:53:23 -0800 (PST)
X-Received: by 2002:ad4:5cc7:0:b0:923:d3d1:5869 with SMTP id 6a1803df08f44-923ed037f94mr8136706d6.1.1796979203188;
        Fri, 11 Dec 2026 00:53:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9desm526110a12.20.2026.12.11.00.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:53:22 -0800 (PST)
Message-ID: <135f86bf-aba5-4b7a-b7fe-294930227af6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:53:20 +0100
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
Subject: Re: [RESEND 1/2] remoteproc: qcom: Clear glink->node on allocation
 failure
To: Lee Jones <lee@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Uday Khare <udaykhare77@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210201321.3595380-1-lee@kernel.org>
 <20261210201321.3595380-2-lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210201321.3595380-2-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX7UasiKHxgbt2
 DU5vqhSiYGyqxtKXNAzMQ/p9mDG1dIndwnB+mBB05CHkCwqNPEoNxN98TMrnRVrvxyT5TcOVhg9
 nHth0OvwLDIRENg7LeDMPbD551dapSxfU61HaZwPGLmQ9OUZNi8dGQHxV6srqg12FOJ89FVDGBb
 hndZwEzi8Hmjzpv3CFW8jFYzF4HKc+lffJ7lzyS0pxhgaaCS+G56g6vFLj72tjZuUqWeL2cAn/R
 BaLOaa5axdFOP2OwA5cQBglhaaO60ebk8IgRe8dNJv1GPylfzIIeztIxYG0ZD1bigF8sjkcAJqy
 CUGlkz/kNDk9JK1B1u0dCTUbkObQ7K+4gMKicI3lCTGGz888GroL+26dPiQB9DGMP0+0D/NoWps
 3DsPETNPMbV9GThV/qv+Jq3mA2x/85qqPj4v5mxAMpe6SbHO0IAN2TIScHREX4TVB5JvG6rqgPr
 jZiDH0xN2tt5N9hoWLg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bba04 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HD5q0vkswUZAd0UbZG8A:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: BE6ZLWq4CP0V6mAWSkTpcZdxs9rw5r_O
X-Proofpoint-GUID: BE6ZLWq4CP0V6mAWSkTpcZdxs9rw5r_O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX+KmbCNM+l6PG
 CgOR26aQfv4vHb/7Qm9cK+09PfY+2iOrk6uNqzwgULRG+2pXsAzV7887Wcsy75J4JHz3eMyaGb0
 OpfjwZMySXmnK6B60vru8n+nj8Irpwk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110035

On 12/10/26 9:13 PM, Lee Jones wrote:
> When kstrdup_const() fails in qcom_add_glink_subdev(), the error path
> drops the device-node reference via of_node_put(glink->node) and returns
> before registering the GLINK subdevice, leaving glink->node non-NULL.
> During subsequent teardown, qcom_remove_glink_subdev() checks
> glink->node, calls rproc_remove_subdev() on an uninitialised list node
> resulting in a NULL pointer dereference, and drops the device-node
> reference a second time.
> 
> Reset glink->node to NULL when releasing the node reference so teardown
> leaves an unregistered subdevice untouched.
> 
> Fixes: 44f4911ab8e6 ("remoteproc: qcom: Fix glink->node reference leak in qcom_add_glink_subdev")
> Closes: https://sashiko.dev/#/bug/linux-eb8cc93d-8136-4bff-a5e7-3698dbe185ae
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
