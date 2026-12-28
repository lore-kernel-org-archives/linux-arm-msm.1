Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429836;
	b=ZVevNPdrRfpWbV1ZdyeyijXhLmXVVE2b6ZL/r1QiGGnp1PuMV8yvwKzTKUMnMIJu95ZE
	 suc2ftxI3ey8KmwoCsIKqxDuPhs3P1eO0xPL2cUnvF0lofckjGuYI3x1WCeDMqbBv+WaQ
	 g90w3Jsu29jlJfDfvmZd16HSNlKMjcoz3mNFiqMLCIO1ub5uQ2DWhSd4sFLYpK0x7sLeh
	 8YzzRdGnGOoUc9U4sMq1ugGFsMFRaXFGJOYggb+qBxjevHeXsWUS32whckY0B5DHEnYZr
	 K72TU+LNt+U8xfmRvGzT+QQ2kXaESesKAVBjY9dCDj067noYFtp/2e26UMcXuw7uxMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 Date:Message-ID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
	b=XVI5ZdJ4Si0Gjfxv/7pMwvRMdViDGk/dag8a4lIfQqmadgy08/crKujvF65PD2YJ/xas
	 mIEwiK5chHKEgq1xqCjIk7JDphOV195/0BUrDuZr3vdQqIYGC7OV3sMtdQM7LbAch0XSy
	 vAU4P0YlQ4KBtxGxf+WBGEcWC2ngpSspZ9xqEVzIVfI7Kr+zqj2izbt+XzPAuoruzjQsa
	 LBl4YB/G7VgAmHTwLkDGLSXQUWhsROsYjt3QuLcPynFVsTg/Je4dpHqc+cc29RQHF80fj
	 yRK6pHrIaXL9GbFH9KZlYxEpkR9V5DPu+1f9ntkE4OJDZLnClNagHRdU3/atuePgjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9gdsjmQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfYQtIZJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9AC606A684
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 03:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9AC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9gdsjmQ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfYQtIZJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS0LXbx2262437
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 03:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:references:subject:to; s=qcppdkim1; bh=pxfnh437b5nUG
	kwhcwluT4+X/dv8jFKk9gHpfHOszlE=; b=R9gdsjmQJAt47bfU+i+6OWKecP9K/
	HOR2TrVKj71/9mBl3TQxjEwLXcsnsGYeRcw19IxICdK+jjwk5oJtIBcgwoGAK6NL
	3E/4lhWgjlkb6RQsuBrvt2Z8LaIcZR9QkFrR/pvbqygGOsHD3b1z5oZjkg9OEJ2J
	gAQZ8eYJBzf5qTk6T0hJWD4iIpQ+bIXYqf0KW4vwoRi3LK6fP0DF9FMzOog2qlyr
	lZm9Wl1rRvE+qObvTMmMFBmLZvylPvuIjASU9dBFG38mPC0+McsfMNQFfIc/v2ow
	OxNrDwCb2MCsXgIWDWfU9UGPK4AfDwrwr4St61Rjeo0V4i76yZ5h1Ut/A==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrkw9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 03:50:35 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b8eb69a206so43409677b3.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 19:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798429834; x=1799034634; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
        b=jfYQtIZJ3VX5T9zU4UD39g86vYowrM03KJqSl9MK331RAZcZsjfyb/yd90kaG6CSHi
         fyTolWmSPbU8jcrdd64tc/ttaRvAPHJWX9xzQM6mpfb26FpZ0HTi7g1aBBCCB0XoKCCB
         +kAEHq+8T840wEKHxNQQhlxJY5hjCgvtsZVe+eT2wE4YXu/byRWMGQgVdtqwjFbOqdnc
         TtnmPkKQ5YVFFix00vjqZi1zyoJ++aoZDvgARBX9mxGn2NNNipIKe0wqFuy2hlKDCN4b
         dbdQ0kaL14HF4AbicIgNfDk53MH+3ywwVkdzdshaS/0gRXHbdtK7JED+YpcULPU8kPtQ
         ZIUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429834; x=1799034634;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
        b=EAJ0D+TY8jiKJvPCaPJdWz1UGpKK98+sGPW48KGO69mSHjqGNwdkc+yf9qkizyezk/
         u1jP0SLg7JVO8tWn1v231TNRUzj8EXZbjILqs6rdCX/Pvo8bWIAbvHksDU05aIFNboW3
         MWZSKBKATk/+UODq6zZdRSs8QG83/8Q2xA6cr5SqJNbb6/97fMZlqyzzEmd4SeneCGJ3
         AOR97TwBLIbINZCH3dhPZ1pOUPFWLExXhRDs9Qbzz/YVLfOD3k6HumiTfSe2tyTE0A/G
         igi0AFogRakaqfkbz+m/RBn/8N3VBqcOesn+EO7PKa9cTmisUc+Qvqi4HL777r2tGd5K
         0hYQ==
X-Forwarded-Encrypted: i=1; AL+hErFGAtHXiUFQvoL7GihQoP1G7foCN3lk4QzYUyxejS8fuXCVKNI9xF2WfhjmXxKcpLA9mvD8rSmuq6V063NA@vger.kernel.org
X-Gm-Message-State: AB4q+uGwu5DHGGghQ94l6WbIK97F7GEVHLjK5d0ookh7dGMhlcGoHkZb
	Aa/wcaPUyPkc75Z+XN6pcBGms7lzjQiA9FLawxsXH4dK2TJWnHvBWfbq5jCxjFK5OwkGEkKjJ4y
	NK5xSKHOj5UJtWTQufJxWyI6wFawOea96ogdkWz9v4VI61Bio/i01bOCrQ2dW37bXs/wD
X-Gm-Gg: AZFdTZe7WRNppMeXTq6YUvpGmto3osLSnov8/UfmH8eV69I17LzP17aW6glDnhSrLSb
	IAXXtmb+b9kjnCba4jl3119V+gtoI9LLpnx817VedApUHfhfNY98TmlXZtHTq12V98B8yvH73Tn
	9hLASaXTTpj1Yrr/VmYjyA9uo2/oz8l+pAqBsYZvbUQgHz/B0OhG3PhlCXQvu93tV7+QkdZ6OA+
	McZLZ/rAiVpcCEL83XQI76ehAw2A0giDca6cFzayTgiQIEkX0RsCUjFvNPXKMZCU3EgAkMcJO+9
	QZHaB5rE++gA5bNXie85sLYs64wgGqtZ1n9tOzTAFN/4FzI+TI4xGjxEhSkO4UFpVmh4+z/EZGY
	aMU1KctjkjEQMPHyyShb7baVWx6rxSoExSn1RdaQ+8EoGcDgSoPTsrZV0SRGgpbwDH3c9/Uxb2I
	RSBnvM+DjwJAIDGmVhtla8RmI47/ZvSOhJOcvnSARd2Uqg5mTpUWxmFW0=
X-Received: by 2002:a05:690c:a84f:20b0:8b8:fc74:f988 with SMTP id 00721157ae682-8b9193872d6mr29172757b3.77.1798429834376;
        Sun, 27 Dec 2026 19:50:34 -0800 (PST)
X-Received: by 2002:a05:690c:a84f:20b0:8b8:fc74:f988 with SMTP id 00721157ae682-8b9193872d6mr29172637b3.77.1798429833789;
        Sun, 27 Dec 2026 19:50:33 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm120747117b3.19.2026.12.27.19.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:50:33 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Luke Macken <luke@phorex.org>, srini@kernel.org, vkoul@kernel.org,
        yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, okerixx@gmail.com,
        gopi.kanala@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] soundwire: qcom: wait for the link to stop before gating the clock
In-Reply-To: <20261204195210.3952887-1-luke@phorex.org>
References: <20261204195210.3952887-1-luke@phorex.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Sun, 27 Dec 2026 22:50:31 -0500
Message-ID: <179842983112.9981.590267267747404623@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b31dc8b cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=_dRij9bGa7NbiKAu:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=bgGHnYRKP7qzuTXF1KoA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: XNQL-j-8ACyalfjJsuXAijFgEmOTnGav
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxNCBTYWx0ZWRfX5lDzzroW7zXz
 q2AfcSNhsanHiKbqIQ4BrsSJ0rBPxuwS619bVeOoodDysRu17L+UoXfckmUIZaYxLSw0UoNsuhT
 6jDrhwF4wmI1Hgw0mWyc3c62kfxZ1Pk=
X-Proofpoint-ORIG-GUID: XNQL-j-8ACyalfjJsuXAijFgEmOTnGav
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxNCBTYWx0ZWRfX9muls9jN1UdU
 sECSNMR8hX272GJySN/CsIK641JcGF0dvm/rRyHTIUQaIEJDaQQKOCHqzDn1wDM+btXf+/T5dgT
 kEEGk0+Wz9HIwXsARaT9mNxiksishuUMXALWgmaRbZGX4ZUhtSKMBGgjn4eE+zBqelCnJKp4XeI
 kX8P2mjZZZ3ezfpwwY/HVhaoqDFydshji/YHyiAjdBM0Q+zaTlKgALIrMcvDIPRDPvp38HhFvi7
 QO/Zqjvjde2ZlCSpnM4OOk7kmkxMgZRkaiUkQPVfm//jx/jJgkEublTKIIaCPwJbKfvki9rXf4X
 7amZx5wnx/0Bo/rnzim20Wev+GS5Yc7mE56o2pMCjZ68ZoTdSkQC5QG5qLQSQBTua/L3SDxVzUv
 vHRh1dTPe+p4Kn5n6unH45iPfVfYTWTcBJwr3ZtP1oPGyF4XkMS0nBZn0OBZgjz6mONQYaH6eZc
 wf7tazTDzkktG66ZYoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280014
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Fri, Dec 04, 2026 at 12:52:10PM -0700, Luke Macken wrote:
> [...]
> On this laptop the speakers sometimes stay silent when playback starts
> after a runtime suspend.

I had the same problem on a Zenbook A16. Every now and then two of the
speakers would go quiet after a suspend and stay that way. With this
patch they made it through 442 rounds of play and pause.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
