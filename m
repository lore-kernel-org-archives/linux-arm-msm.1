Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506906;
	b=Ao0pXmTyOSmsWYeYVTtS31S9kLzKIsQHlNPURTBSqphyfVB3lvJn6ZfbT2JWQfT4nEf2
	 YNC5hyfwciXtBmjVJkczfB3v5S9fjmyf3PNzPw8ASmFf75ruhw1/0VT98MtWaoVtTpd/G
	 ryWO2wfA9cBFqS0GqRjoPmeBIlw8ap2CC1wXTjBlv9SAOyFdgvFd5ODm/9ome+mLx7Ejy
	 OBjfDLyOvOibRwXItZBzUrfHLu9MA4pjhjJ9rAwknMhpVMHeowGunclIggtFb9EgMBihs
	 dLIc6w0eibjPjhTorh2QjS7u0JztdL/YVU950h/bNyAVzDK1rQkz2KTn0aTUyHCu4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
	b=47ie5XfxDb3Tn3rVHE3qZfVACrG2Dl2dDd+i9F/eo00rDgXmIHH3fZcr1OvBIF50Luxg
	 fieeGKPAGE0L54bO8v8BlQx8xHHcU+5qyLxDZfTKBRXLSyFkYs3zcVHiuIOPGE45J4mio
	 7UUDKXEBJCmkE0qzfjA/YvnuiiZFKDLqfD6XUqaaS7WGEf0n32UrRJiXCs2KtbdYR/D+e
	 VbHwdYeLBdYeyI3dhBF8RPycgPCt7uK7uASV3O7pRiOkEjeYrJPjjRtwXS1j8ObS0kp5Y
	 J9BENNCZvm4cRTccaX3abMbqgKH171mWNjcvACJzukQeiukHLbez5KjFDWfF4EDbAKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNkNcczF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGmrprPS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A8D606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A8D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNkNcczF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGmrprPS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQQpQ3289295
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=; b=nNkNcczFpKTFoXUr
	iRcu8kz/rvHY4dJ+ODUaoC7rNd7JDQ+TJH+zZTuko4aX7WsQFFcC/Sdp/xEj7kGz
	mQPBoBRIC/Q11jsX8PV/VL2BRVnL/5O1Y4bwmQyi0bKmQgRkbKFnLao0InT1lxVi
	qvdtcZIutoAsg6siYF9UVGgKe3qIh+kD6AlytK+ZTktoqnzj4oyaS0nKJjzpRgL5
	tMKUWW/mT3zvFPY1Hr9QbE4RDSAjB8KS4XQG4IN9DW2hAQCZXl1wOf/QW1T6oXXB
	Gu+fUEe7HiZuOMoTaePAvepYHCEYG0GH3VJZXuGaguN6tog4LQnjN2o03sKxU0PS
	QNe6cw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygy4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-943fffbc5dbso15675185a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506904; x=1798111704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
        b=PGmrprPS2wc0lIXSyniU1fOOdBCRKaMmh32SKAANBgt0GqUZXJ8QR/B1M64sC0Ld8V
         iDBi3AQUTKCy95VElK1s/LknZ/0Yb5ZvdWBgDzLuB0FvM6yP2gPXLcSTi52hJ8MSfSTA
         35cGQk1kF6rcLF3kwjniOWxbUYmJU/MOjqb2CrqdYm/mTGEZGGbAajTToOZcFWer8O8f
         ts6tesn9H2/16jr9FQYiBRVUb7RtZKSuttHp2dlP77OFBv54eOaHsnjhm7292NbdYitT
         Z84Ccn5E56gafVggbExLsZRs4bmCBvTZIftQ4nIhjJH7HUQpdqxgrGInQLzQZQSZ7igl
         ZCvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506904; x=1798111704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
        b=hXHOYvfoww071pIAFeDEcTJ/sCp1+BgfQFu/owVrC2k3FiDDGOaNIg6xHm9rBr2ZAY
         nULkJdkb8Y9fVXM4A8e6t750b6eM+ao41QoUGb6wonYzzMJMKTdyt9WbkYthADxAye+B
         SWI9YGBiBzF/l7yXjYl3cU5IYECDdI6ycddxEoaTxg/P+8NqV6N+mtodnxl78UEfO2fQ
         FLL2oRKYqkVzzznhoGdf0AMsreKx4dzO2/VpUK8qse8Co5tqGozzmK+WIk6jRXSqIaez
         dsO2P/7TZUI6XKLBAC+jbXNmmXKMuhuxtiSax/S6aPCyJm/0LJR8HB+VPehL4/vbrJMy
         RlAQ==
X-Gm-Message-State: AB4q+uGeMTklLh0kHJHVBR7C36L47Mw6slGXZQVd0c+nPYiGjhjzZTV3
	tUDrPapfiXGK31yM8cGZcGZvz3y/74myXfGH7SHum7UmMLLG2kIluxWmIyRmL1a/mQQuRjbgcDW
	ISeHEUMI6dTsHYh+KBocmMYuVGEFFQAJhRHa8nA/3CShaETTpLeEABFlITmjImWiSdPBc
X-Gm-Gg: AZFdTZdbTavG0lcA4KrbKKVu2uaGBKDS6PMWuQ2BNOPeLR9koC4b0sIHHOVaZcUESM2
	tmdy35SDxp84OsSzegIuMgMdjWTsxNziXBOAaOQIDbOqBRGpyc0kXn6Niuh8mJoK9O+xh8VAYk0
	p1J+Iwi8YzslKS7BRrYgfCMcoCeEYOF9rq9YIxCMwVX2TIBFwzRBNL/yH6jcEXDRurWGIvsjq2T
	ah+CpPo8GAxfdUn4HHU6G+hjqy2v3daH0Hyz+XVgD/v48HfY2OS5ZStKXMjg6ZGkLgOBPS1YhT5
	odIVU3faVWbyko3aIZwMxC/J0qpee3J5iwitt9qDzIuj6tOi9PgjmmAoYfN5AOV6pv5MJKIFkq4
	ZFRk2FavIuF0DaZ4qAgCwva8ZXsnkmYZfI2ZD03nSu2Qr9heF2xJ3LWR+0MOLaqkHgOdRhQ2IUP
	WSkGEMlA==
X-Received: by 2002:a05:620a:a88d:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94f123df56amr212524085a.4.1797506904101;
        Thu, 17 Dec 2026 03:28:24 -0800 (PST)
X-Received: by 2002:a05:620a:a88d:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94f123df56amr212521385a.4.1797506903634;
        Thu, 17 Dec 2026 03:28:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2748405a12.9.2026.12.17.03.28.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:28:22 -0800 (PST)
Message-ID: <1b37d1b1-58fa-4c76-907a-2bec4fd14c80@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:28:19 +0100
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
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: msm8998: wire up interconnect
 paths
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23c759 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=3wio-q1cJ1YwesTtRIkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX24R1oMKro8vM
 dyZfJQQ6d+H8MseYEjmZiTv9yskcmi7tFAmtxs04+0sdZt29S+HWIiIk4k0s6POBTxPUbE5sAz9
 bw0RyD/AYegkUOpN0JcA/T/5dGyTMbw=
X-Proofpoint-ORIG-GUID: 3fqCqpLvJFgni124HswFWzMcGlZNXD1t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX+zgUNqgmpjHa
 gBGgdxNQ0zhU8Bv+OBc0VB+xjpbOUB5ifTHiZW9G6hLVF4V2z8WkoPSySikz62/xwMAhvFkQ48I
 rWxRbj8bsmVcZ+w79cxWq4vmFqAKLTbgwpMBjG9eVWJ1gsyU/MHH0Gcvs72xEnFRhsvo0qdoqb7
 7XmQPvIrnvwPnTNi/C7zaqy1KkLEwPvje1iXoSSDo04bUxUmqIQSQ2442tUu350febKjtzzTKzm
 asLj7K9vZRexH2/W1b8dbN5ryuyLT1QJe5P9Ckh/uL+17AjjyFdCnpbfK0tJo2tYStoyZ5MVWGS
 FX7Wng/QGa3NwynFxfHDb8ivsf1lDIa6vXiaQA8H8mSXffZTCxcGMYelJ+yOR7paj2RXkF6C+8v
 Q5CNWd1+uM5e1YnedIFTN/NpcS0wlIorjlnz6k4bOzud5ZRWpGIeR728CL3yJgEPukal6qqcSqP
 2tq21oPGvFUEh/HcJjA==
X-Proofpoint-GUID: 3fqCqpLvJFgni124HswFWzMcGlZNXD1t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> With the NoC providers described but no consumer referencing them, the
> NoC bus clocks stay at their boot rates: nothing votes for DDR or
> config bandwidth, so masters such as MDSS or UFS run on whatever the
> bootloader left behind.
> 
> Add the interconnect paths for the GPU, MDSS, Venus, PCIe, UFS, USB and
> SDHC2.
> 
> The GPU and SDHC2 drivers get their paths through the OPP core, which
> ignores them unless the OPP table carries bandwidth. Add the peak
> bandwidth the vendor kernel votes for each GPU level, and give SDHC2 an
> OPP table with the vendor votes of its data path and the CX level the
> vendor GCC requires for each rate. Like the vendor kernel, SDHC2 votes
> no CPU to SDHC config path.
> 
> The data paths are voted in both RPM sets, as the masters keep running
> while the CPUs sleep; the CPU paths to the configuration slaves only
> while the CPUs are active.
> 
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This should be squashed with p5

QUPs need a vote
Venus is missing a MASTER_VENUS_VMEM -> SLAVE_VMEM path (vs downstream)
(but we don't have ocimem hooked up?)

Konrad
