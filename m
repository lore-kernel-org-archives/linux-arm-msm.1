Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998608;
	b=y+QdiOLU9nvJKa8XhkKcmKtsvvqaKXbPlTLlK1JQ8iaU5yVF3CictNwBBls2Xt8KThzp
	 nYhXSlgr0yM7526u8mL1KTzebt0AyQ9JBLsQfU8r8gImKB6l73FQhpJU5s23O5CbApUIC
	 LO1ZuvGdzasd2Yi3BNxuKXUKmTEJiYFVPhKvVRa5l3a53P20x8k+rMcEDmKSMXzSxHh9i
	 56Fgr/CZBF50eKx/EWmNtNWnNkfi0H2WnH1+Uw5baLDYD7khPUIQCPRp7ofKTxu/uxc9g
	 OU+iYjs3RsvvamLzAWMVVCkrzpX8GUybAC0qcKQhm2zqJj5Mvb7wZQtxF3E+wBy8Y5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
	b=Dlrul8Dcshy5Kj8vYS2k14qAbIgeSpnoj9RGhjKIXsO4Y3FNrmUjv6JphCh4xt/Mqt16
	 vd+IJtNTGT/rIGwrrxx5yxkdwWrXeOi22LLcrxBb/5GJh9JY8TAKwwri2mIvE+5ptlMAf
	 2QOhCYkMKU4okWtMoElZjbVZFqngamoXE2/kc+RY5kbqjFn7AD09mZCdcjiYBEWVhDV/R
	 8+NUNU9CUeF3WMJehVl9RBY2x0W/ND1X7o/eju9mmiN0YY/ZICP8l9ceShan4/g5lqSYA
	 xAOjlt5qHqIkx3Ne/lD8Tm5sJgHsW863V6+IjADp0XF4WWgDbbOYvcdKJXqvfer/b9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDLjWuJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/OWfCKZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147D1606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 147D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDLjWuJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/OWfCKZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p333130684
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=; b=mDLjWuJUXcKk8dNI
	r542B2b+r4I9Xdmv2QgDU7MuTx0FDJ/H1ZrLFEooBna/H0RD4M25QVGj6qlFVWTE
	O9z2N+tLVjxy+kxEgzNzEJxlO8ZvxGzys7EB6rp37IMi1G49LQhC6BvoMAg8Jdd7
	D8hKgMsLJM9A5YsDjmPzZ2NlwF7eQhh4K/VijGRgw8drOMJ0Phtl8y4PGXtiFzkj
	DEuXOe/+Fp3gc5/zTjazG4+6LaLzMqJ5/CwhgN7gWjmAbWNcREqSDNZZBdU21Occ
	gmKHjRnfejCZTgzLypEtudJAe8m7HkJxc/qoE0nu3ZNkN7VPe5R77aBkqF6TJS7O
	u+U5Fw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hk7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:47 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so27872137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998606; x=1797603406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
        b=Y/OWfCKZjNg4yWVlH/LBuDkk6KSn2zAANxB4i2zMU/IYpZZGI3HAwsmCR9ke3YUXfh
         Zfje4mg1J3XeSprGbs6tb1UwZiDhw6uoNbMTQXlHgJIM49644HoYvbGSXcw0KPkuAbFJ
         kX628AZMwCzuosQCVAsKCVNWwFCMkLeKg5dh4rssSIOjiZqKT8XgIMo5GaGu/T5lmDJY
         oQpLD0FWBgKZFyskrnUmlAWj8jBHG8hdtuI7wTFbwK6c9IqUiR+SwG9LZ0gOc3dvbyQZ
         rGAGjaw4cRp5OvdOGXNbchND7Fw9yyzZANT3ZcjkQyWFs5vD9XQQHgEnonVwKpO51Dat
         zV4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998606; x=1797603406;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
        b=yMrLmOQDMcR1fNx6INLH0Mz+96FOmehEYeWyk5wqFSIAJEfHPrNGCRGIEXXqjRVUBD
         s3LlT90MtfO0eOcSybqR2Ogon2TwpNzp/g2f/Ge7YkKZiwnOxd9mo2Y6fNBqnR85FXFm
         d783F7Z5xTH68Ub9RTuZ4mfkKSKxY0QSr/YmNdTkMAThhn49tEAGJj1Fna6OXediHHhi
         XYLR7d+Ej3Prx9OWFSwDtFJF6xjw5rk60hjmhhdh5S4d8LMp/2ayImX+FJeEWkd4c1wu
         EjUPhJ8ONplLJ3sTY/z4GKv0H0fR7wzV9vVC+ZG3U9cHXNmyfS3wMiLlWBKsutsTKf3p
         ZNiA==
X-Forwarded-Encrypted: i=1; AL+hErHd5E2Iy9M6IwFEcpNjslqJ5QIUjHNyi5UjSozXESayl21WFfR/39NEJPpeDoYTYiO6T0JOLFBbYd16tlad@vger.kernel.org
X-Gm-Message-State: AB4q+uFc0QPmX47dYeFf52UQlIpXQtIb+SbHPvzE/GzoEchIz18Jvk8m
	qEoSZZc14GNDb1Wv/9oSkioTXMa3T3TjpD6aJ5biczuzl7zrVfn7h+jbPJKC2/yHjAccAt5mod0
	qdPLe4Nlscte48saZArTLuEGFsS65rniDJGJwmMDTvxhB+qpKXbouoaKUmw3o7BvAByu6
X-Gm-Gg: AZFdTZdpyw+80LTgKmtaowT+zPtsxf2z0PMenMAEIDiUf0x40tusuozkhwpjmediHYF
	mkXC7EVaGIQqTA/tfnMkaRFEh8DGn8VSM3A2EOmZ7ubgMbnR++8COL4++kuHLjufadXbwcFekmV
	s54hzTnjeaG2inNyIiL632HV0MB8OEGQPhFQxZMJ+sG2Xooqtvsz52nkdSLA8gLS0VuGH28bdH/
	UycyB18xE9bfDKx2WQPRozxqrMV+5cRvZewgGJFv7eYBjtTFTU2aYJtPK2KJziTx88a20jXoaZP
	D/6v2NUDcS4DhJ2IqmTrH3gMpUIK0rTDwGhp86NAIYYJRB/ssT5GLlmZoP2OtluTqqR14mxaX04
	o4Rh7m/tP5IIAVhJtRRoxqFOgr6kym3Q4A5Z5FtJYD6bl/gj+NGW9xoWlgY3gw1YzrWt9V8A=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2143344e0c.0.1796998606367;
        Fri, 11 Dec 2026 06:16:46 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2143308e0c.0.1796998605822;
        Fri, 11 Dec 2026 06:16:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656629sm87032466b.7.2026.12.11.06.16.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:16:45 -0800 (PST)
Message-ID: <fabd106e-34d3-49ee-aff5-b4d3c4ff4460@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:42 +0100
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
Subject: Re: [PATCH] interconnect: qcom: sc8180x: Mark MM0 BCM keepalive
To: Val Packett <val@packett.cool>, Georgi Djakov <djakov@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116133610.990456-2-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116133610.990456-2-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4PS0w70eu/nB
 e9YFVgNP5H7ZFnKh1fIRrx8oEukyezLoI97VSxT0cj8SPVp8Ya9vClDR9hw471WjJx5IWQMRX/f
 5L62cOqule8FPDVFJBYyd9mLupTb2DbzAxFQWjiE6zWgzaY3XwHgZMSDnlU1WSEqQtUUsWk0d7y
 ffH5G32b5heHW8+RlXE8dhx7ORCrjH4TbMuIwthfL81gQ3nmPn0trv/GBUNVf1jyXovQee0fTcy
 mI61KPyZB65Tlq7LdrV4eab4LJKW8tHiqLOvjT1dh2eoRpMs/+eYqNpEnvgPjokL0OsvhdyPtRR
 0F02owtEURJTD4DzwkzrW70xvr4/+lEMPIgSf09+Is5rK2W8Vchs/nrSQgvnC5hDJXN8MHBfrmE
 ajkQV8dh7FxnW+FC6aJJiaQbX0FL59WKPx0cgH8ZatI2iO6gwCvA7OfCMoS5c8NHHivWTVErzw4
 TV6bw05kligzDEcKIpg==
X-Proofpoint-ORIG-GUID: rlyzW9ojl_XO_tg7cuEqKfGgJFRKTwD3
X-Proofpoint-GUID: rlyzW9ojl_XO_tg7cuEqKfGgJFRKTwD3
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c05cf cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_-rhhg58FMnexRTHFW4A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5V/InalIPJLH
 fK4sGfa88jw1tKrzXAmdQotQObDfkKBxpwJxzA1IsHcOE/2qQKQjEpVvZPxmaZAqqfd8X7eHxI4
 jqk7s8pEvFuY7/cCvAllg5lZ95l7+aU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

On 11/16/26 2:29 PM, Val Packett wrote:
> The MM0 BCM needs to be up at all times, otherwise (especially after
> enabling camss support) on some boot attempts AOSS can hang:
> 
> qcom_rpmh TCS=0 [ctrlr-sts:BUSY amc-mode:0x1010000 irq-sts:WAITING]
> qcom_rpmh         CMD=3 [addr=0x50084(BCM/MM0) data=0x600001df resp-required sts=triggered+sent-to-aoss] (..)
> qcom_rpmh HW IRQ 37 is NOT PENDING at GIC
> qcom_rpmh Completion is not done
> qcom_rpmh ERROR: Accelerator(s) at AOSS did not respond
> 
> SM8250, SM8350, SC7280, etc. all use keepalive on MM0 so this seems
> like the right solution.

8150 would probably be better to quote given the lineage, but
yeah lacking any other data I think it's right

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
