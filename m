Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334601;
	b=HhBGgoYqSOq4zClsvvU0sK9cIILJdXqaioMaKaf4VEB70uS+dxA6BnbAvzEpj1fZAkNn
	 KSKmdX5mQ5YwFnn6DXXAS+2kugfCsg8x+go0rt3b+p+A2aIQ88Rmr64loVBNdyQ1Fpqgo
	 5ZCeeVRIuG13PEFsu9tpz0PA4AfLVLzN3ofCPb+eQze7FJBRUNURgebEiOt+BPRT3jVKC
	 u51+P64OvyHcJUJk4BfUWUvEjyTKlhWRiBLPXPdtMi4IcnLzpXVVXi71UK5/1VHCnpite
	 C31NTxZQZDk374Q5Ggk0F+PIIxHBGa4LXmjAi24fMgkaajO33Ju13/dwbnUqXpX13vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
	b=IeCVyqPc90u56qyJ3+FU8mit+KggNoe++FwbziZqoTS6aj/TUSJ+N+dH3R+S1rtZeR89
	 Hyx9VaMdm9+WQopjpXR3FLVCUJq/5oG36t+xU8uzb4cHh1B7TzqV7B7MHBhsBFAFtrFGz
	 6nBwoE+F7fXy4Or6JsKIqptirelQSRqWqlWkkJh+4G47YbBnvuWfSDvAOSxQep3x9skXv
	 Yh1aGO05FzPU5b6kfRTAqLwxPrnUINO+3BqEAjMUajpheEA+1xdU2+bx8fOwdB+1pA1vA
	 AHR2/zFoCmZJoEfKOeynVAOErR9rJ9xBTsP16RaA7J2Q6p7QqPOOIOUC1/1I9Nh4oZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TI9/c0+I";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jyeNqdmQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4B2606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA4B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TI9/c0+I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jyeNqdmQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8lgWJ4125806
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:36:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=; b=TI9/c0+IJSXdYFmI
	ZGNl5o35hEm+6Re376PCsMMo6I6wcuPs3N+rQecmoYEelsPWjPW3wz95CUX/eZNg
	BXdkfNNUVQbEJE34oxprkjUlAoPq53e9dAzozj4LUdRMmlQzn4r15mIlYva3lJ4h
	HYdHENtLtWGjQCTe3xLKmJZCChLEHRgFIjwk4kaZirXqWdxK87ZjmBm+qebDkatq
	17iwQB2uu8Ry5/gyHpl9VgQq52yTwNdptKo9wbNkqbVSnerFtU98jhDC1A4FeKo2
	8krB8OcEdUgwka/uswWz37BCYR8nP9YHWIDq/z0sXB61fky0nfJjFzCTZkqTMEAd
	r6qfMQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2h3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:36:40 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so16521821cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334599; x=1797939399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
        b=jyeNqdmQiyX1AwXgNoknotAYaykF1UZpLDc+OwySndfRkdCsu+47BxvKJyFEtuy2Rz
         JpOOjPw8KM5Up9t0fimi/6Hdu+8xt9fMoRTgRYgAnqh9cSsLgxa/GhJF7ks1RfvEdK4w
         Cvs9MvJrNRLw3kO5jAGOZOVnTd59gYJOB2UZksJfmEuTQPUmHLj35H3BAQy8rWvbLlcp
         SQ9TGmEiSl7IUkdJN5EHTSDRH+EhGnSjogD1digeI9LLc4UUwYGnEUcmP1L8DtVCIUav
         w3ZaMD0PogsOMT/RlQ/bVw/ltHFtmtoMX9twl2cJ41YGIn/BktXO6FZP+WjE61CWVTo1
         YKsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334599; x=1797939399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
        b=DBkWsj65hwi3VZ3qWSBj/DKfk7LXIM75lL1XsJhCsq91AFFbiYFNXXnsWM4Guhxawi
         XrE3XPSdhYjVCt37MxjnpR50Obh3JTxkvkdM3QG76dy285XtpMOYosrl96jxjoDzUcr9
         WSjhsxSJqtodMXBoxUYZ34C7+pH3I5vzBloYfTzd1DMDeO27Kdv7XSGGsFs8PjT/Juso
         f2h/x1m9b2psz2SnrJ8Jol02SR2V6B4Uloh9rvIWJgLRRUPz1c3nMbnuCETvWLaWRDAo
         ibmM0UuAfvrswivct8C9j0aBkORdAC7idyClG3vaOb/57kiI0mVhle2lpXi6Jx7Znf+G
         YOKg==
X-Forwarded-Encrypted: i=1; AL+hErHeBhT+ppjJ4V4QAXa5KDh2DXEP9UGhxckTk5djaWAGbqHnTDAheBVKE+lls/mrqoSjc9G1gsIKDKiyeCNU@vger.kernel.org
X-Gm-Message-State: AB4q+uHZnyK88BEq+KuXY8Z3z4eILXvL1W7OXED6TaOXmRk/i73WE2Qp
	fQqHJ1++yDknDwnNcSi3EDV6fSQvuVllnjI7KI3NE2FIa3IbSOI+ZUvKDiFGs265iy2Q5H26ny9
	eHG+3HcOVaTR4lm2iCfHbLsvgLKJXj6rZ9Ugk1uw2xqRNhDP7oarDI87OVc0NxOYg/KLu
X-Gm-Gg: AZFdTZdxGCXChs3nAfpWR/KxBogyTwe1r9LjN9SqROpVodbrnlIkCAn7LHE8QRCT/bz
	QrokyMSsaWc8fO2VCnifs13XD3ruHotiFzUGdr+LRYjln6k19Olm52cjAmet6VLETK8DPT657fq
	GtZGbQnA7sp2Q1NXOyUq7nGzB/JlBkBSLkkwGCOxrAlg3JqCTZt+/SW9YeeJIhBjbBxeAPrGA8J
	Q0c7RO5KHzE+xL6cTHEnw0C/oQuakqiDCD64NnSwaTB0XvRMwzbXoXAVnipm5PdXDg4QF1B6hdh
	DA1UigKfq7T2EV7MLTDeTA0S5XZ9dS5tT6efC5SfDxI4lcbtF7aMWLQxUW4TXJGGy2WOs2DdznQ
	Gt7m6fOUNsEJKnyLb0kE/fPcBS9mIkL0zdY2JuXL9nOHWwc/UxJhpZZkJDBnuK7kYFOEU6S95Gn
	nWnO1MAj4K4kazBw==
X-Received: by 2002:ac8:5d0d:0:b0:536:252a:dbf8 with SMTP id d75a77b69052e-5602fdb81a2mr32246301cf.14.1797334223271;
        Tue, 15 Dec 2026 03:30:23 -0800 (PST)
X-Received: by 2002:ac8:5d0d:0:b0:536:252a:dbf8 with SMTP id d75a77b69052e-5602fdb81a2mr32245701cf.14.1797334222696;
        Tue, 15 Dec 2026 03:30:22 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm562607a12.34.2026.12.15.03.30.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:30:21 -0800 (PST)
Message-ID: <6162175d-97c9-4655-b404-0467daae7fdf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:30:19 +0200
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
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
 <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
 <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
 <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
 <179732818987.2283109.9290228283533765433@mail.ustc.edu.cn>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <179732818987.2283109.9290228283533765433@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b212648 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=s1e1fveLiGm7zTVKWJ0A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: B5FcUG3JLbLoR3dYHkxb0Z4Oy0ZOdGd1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX3uAcNEbquZj4
 Zb56REdl/DVvzkSqRzSiG4hPWWWbbP6PfBnuTFBiwE6eTcOS9bVv1afaQfgQi6e2K78eFvUF89D
 od2+ek/fnumH/AhNBllO3P9cf4R6VwC+s8bVtfP8QWxmpPvHOBI5Ty+zvYD6Lt+7as+NcK8Jcp1
 HXMdrW1Bv5WyEBxiZVD98NNWt+X98mTLzgKt7AwVnSjxnZ3wotJcb5AZHBLJmq8qlbtQMrWR2ZA
 risuz3h59Ltdg3zzfQx2ZlhOI3Owrtcg9GwKQKjxSJPD+l+S6jqhi2BN5r51s4Dv0S7kfbIek/P
 G9urjvjErACQLCpODL6dc3jzt2wMhPYko7SFqffVIeVn1FPsGbxx+Cgh5dnbGLrVXLOa2SLnsx9
 M8GlbTXL9O8xLKq9SyeEGlMlwXgk0nQ2EnaFWkc0izugjFrzhvrc7HlLr01mAIC6PtkBSFt2FvA
 4VyLncf5hSwsYpZu6ng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX80zJzN3K/Fuh
 YMxu5T8YjYS/z/a3V+9/W1z4JT6JRW4uiD7NIUasacEWvTK+MWxQiF9fdNEuqcRhlCmqJrz39vV
 MoUCWUdEdnuKwVEjhc1Ow7aM0Yp8quw=
X-Proofpoint-ORIG-GUID: B5FcUG3JLbLoR3dYHkxb0Z4Oy0ZOdGd1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046



On 12/15/2026 11:49 AM, Qianhui Xu wrote:
>> Stream stream api support address this issue. And i think is proper way to
>> move forward. I plan to remove legacy support and enable stream api in
>> all the targets.
> 
> The 06/12 CSID accounting covers both halves: with RDI0 running, RDI1
> propagates nothing upstream; a stop reaches CSIPHY only when no source
> pad still uses the sink stream.  08/12 and 04/12 undo on next-hop failure.
> 
>> Please check my patchseries, the v3 will be posted soon:
>> https://lore.kernel.org/all/20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com/
> 
> That link is [PATCH RESEND v2 00/12] from 2026-11-25; no v3 on lore as of
> today, and v2 only turns the streams path on for SM8250, SA8775P, SC7280.
> 
>> Concurrent streaming and routing on one CSID with multiple VC was tested and verified.
> 
> How did your test pass v4l2_subdev_enable_streams_api?  It is still a
> static bool, false, in v7.4-rc6 (v4l2-subdev.c:59): S_ROUTING returns
> -ENOIOCTLCMD (1073, 1097), QUERYCAP drops STREAMS (717).  Does v3 set it?

I am really not comfortable discussing with LLMS. So please check your statements.
The v4l2_subdev_enable_streams_api is used only to enable userspace to be able 
to set the stream routing. 
The driver itself can operate with new stream api without this flag set.

~Gjorgji

> 
> Your 09/12 rewrites the same two camss-video.c functions, on the same
> pre-image (0852eb6f1315), as my pending v3 2/2.  I will hold that patch;
> my v3 becomes the csid_set_power() leak alone (parent_dev_ops->get() not
> dropped when pm_runtime_resume_and_get() fails, v7.4-rc6 camss-csid.c:697).
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me.

