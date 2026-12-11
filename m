Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002013;
	b=pGN0PTk8wWDumNG5TpMPWM9OEvJpnH1fxiuD2aFX0y1i6Wyuih6mUa3HYSZ0wsxhFJw/
	 W0N0PxZvuvcsXAmPuxv5JUUNxGHf20/DcGMTEpGAQ6zf9d2Ro04SudlzTe8ZEcOi15hZq
	 fPF1mISLhYioT0c2Jqx3fHE3fDmNyUOsEPkRokiQwALSXHQXJ3LqxwGlQLtCy6eddMcYf
	 LMr5iQttl+d4/XZb7CslXb6Z4+Mbn/AzdPYz4CS//Nepk+q74fi5WPwYb4EFi2SqN9265
	 2KR9h8pYOornK8uMpM5EnVTvQ4hFYTksOwYlkPBSEpATf4Ad3IjstCoRuanwdMf1ogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dcsHcaLQG+8l/IiGugK+O15xAmMRGzzAMzg9cMmeW5o=;
	b=KzNWK5cBoLSSomKlDEugNzpxam+n/+3k55vumhWECDxMDvZgAeQQJVbBSFvHoi6j+q2+
	 bnwXW7facfB+bS87iy69ypR9h+MWwtHL72h9qtR4jcGego4JClfFG14l3tHnSyR0NAmQq
	 ceYYtjTxtKDniP+8CTlOONme9zk41odgKdJEB7Ji5QGFPwT/iHZ+0s/du03TWb6RY9cor
	 reSmqB9XVtt0qVDBv/tUdMBaTcEFAJyFtP+4Xsdf7fHBtny8qy+J9npwMF54vmWswiqpG
	 +ywhwVUtZABAMg2nNuAAXuzvinWdXJ+lPJebBbJD/ry28yK6EX8EwRmiH9MGTSgri3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEXORsXK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWe4My+O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E10606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEXORsXK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWe4My+O
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvM402303964
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:13:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dcsHcaLQG+8l/IiGugK+O15xAmMRGzzAMzg9cMmeW5o=; b=XEXORsXKt8af/Cfw
	zMfYQMmjUycpBKbVLib5947BfdQUJmthze/jU73CK8WhEdRkBX856wiIbbwFYfaB
	NrojuKCUCFp/+YoGCCV3R5ZYjas4wIP3hAysedLtMUnCP5+Q7cs8yWCrI7O/Esrf
	n2Fuu7oMjBGAtjA0yp1bTlYegqY0PdvCjwRK9E5YYOtZQs24O7H1A59b+VSKjkly
	w7LFTjxTtENPb52MEJFO4pB2xFmjcV9T5XOeOsSGKH/XC8G0WgLD3VULmMgFxFRP
	XxMFjaLZ5azG+kLo4yjJwKqYxFx34b+6giMbn0jDo2bbKJ7RnRBAsnDVts8Ghy2O
	bOg++A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukht3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:13:31 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e1ae1e150so25301241.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002011; x=1797606811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcsHcaLQG+8l/IiGugK+O15xAmMRGzzAMzg9cMmeW5o=;
        b=FWe4My+OF8DuC1AAD8RjJ720m04yUNQvSFraJZl69RCrGJHD42juGTMjzlyUgkAPlo
         VDvIrDmk6LGadn6XHUb+PaH2jVSd6Fp2PIieKjlIa641eYpQ5+kpPDGKMzKAIelTN++f
         S+jz6bxFaCm1mqga8U6hUP4d7SbZtzMJU/82icz3w2gJEl3O/EvzgXfBTbLvB83cY/vv
         i2+zPX//21Iesf5fd+/BVOztmCUjmJBcjkJ/eDxvIOr86UvrxThC9T9F+CMi/NsvFidM
         +Qup2JBzb41Ak67w9k2kwOj197oNX+YpFUlf+37dUwMhKoFpyOiQNfYQ3RJr1Fyp5LXl
         D15Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002011; x=1797606811;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcsHcaLQG+8l/IiGugK+O15xAmMRGzzAMzg9cMmeW5o=;
        b=chM5Kt3UY96DOxwjigLlULqHCYlPnJeDUgJMJxrEH4DOcxE6URlNmWlenty06zulF7
         5agzWOiawlXoW+LMQuyKDlELkBvRdAsq6T5TnwQnM4ifiSB9ZXTTIVcYry9Rvjt8h4j5
         7MG4rrJ/08Di2XnfCAA+N6LvLshMzDcxMnj/2kz70XY0/ZW3+xHmP1mcPojT/2sEJZQH
         xN4L5CZuZp2eGnAuJ45UkBay4kjhyHo6j52jXBQzMuJhDiM38szUor/xPbumdxo+rkr6
         vgd/6aZByNTgYMZc7qkHsgbeTT26gO+vXo2rlyrjim1nBr/k3BMWR7BoV32lkDzwHs2h
         Qp4A==
X-Gm-Message-State: AB4q+uGXBQG+uunfwc96m46Bov1fiH6csHNIwgRYaLFE7Pc2SoYqhBTX
	hqxiA0ritDQ3P5S887fRCQVSGVMqHlnzUE0mT9/1a5pxFKQCDpT9485nbZ4nJ+yHKvVH3cVpQLK
	Gj8t6WoOHBKZgWMuHwugc6Ioy17TL6zg6qZ+w67kTQgibjiScdhREaSs/8lrRyL10BGqegRe9iO
	c2
X-Gm-Gg: AZFdTZe4NcxnQWcNJUcNCVNGNjyO6aGSpfNpMTSc6pI6guQvvd+YDhZM6tO5gu1oqGf
	MsY0YtqznHGwFafdK0c8+hW2Rf2A/w625M9RBGz/HP+Tfrdsv2mCf96k82oydFgb29qcofgp6bi
	ZKKHJiWB38hVuYXf55l4IFJgMMs21xtLGHwMHOz3sxd/S59KBmOdmaV9DRz1dyObJTiQkL54aOp
	VFIiKLjewHvqAosufI27G2+ffMuamJTxYOTAx1Ua1S7Es0MGLZXLkI7Qu1KSP70LEU7MN1bxwL3
	NDctgPfTuVg2yJxPWuMSw+/JdaoG4HxZKaJuybsRQpPkM4FIw6Lw+czWraNDBgPtb2+EbLKsFDm
	WHACkFTcFCFhQS4bh+9EFflBhB9JE9n7e3WdlN4vE6f9gDovY3LMW+KGGQx0sQAB2QlM/wkg=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2313978e0c.0.1797002010695;
        Fri, 11 Dec 2026 07:13:30 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2313948e0c.0.1797002010184;
        Fri, 11 Dec 2026 07:13:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a69sm91164966b.6.2026.12.11.07.13.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:13:29 -0800 (PST)
Message-ID: <3de93398-02be-4e57-8855-f095153e8f33@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:26 +0100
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
Subject: Re: [PATCH v2] power: supply: qcom_battmgr: treat a start threshold
 of 0 as none
To: Brandon Williams <turbine.bmw@gmail.com>,
        Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, Val Packett <val@packett.cool>,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>
References: <20261202122952.592981-1-turbine.bmw@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202122952.592981-1-turbine.bmw@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OxP0ZN5GwbvmuMHDbkc25taZN5FHZcxD
X-Proofpoint-ORIG-GUID: OxP0ZN5GwbvmuMHDbkc25taZN5FHZcxD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX6JTkfuQPbsXI
 02Lu1l089wUX9Ubqf0+eAAG3tbyLcmwaP077zAewPC4vZRDZFlkOMOCPSWD8zNlJ6fDnP4oZqpk
 njvj0eUrd8/Z2bO8byripESG+5OlWO4wtUhdXOONXxSG64EzKSJU6tve2nvczI4TyilLMuIricT
 4LHKYQHovCsRD+CrpQVA/7IX2+NdM5hFFMrxokfataajGPmfPjRsFLZpP+5ti50R+1nPrmcAv4S
 UOOEX13veSKr7T3fmxEAxOGByhSJt9JXi6iSvqybr/wfOP0+Qip/wTLsLQD6oCU0UU+z35SrzZN
 1yDkATfk23fyXA8ZrM7KzS52yWe924qvw5kb8DGADB1qjU4M7xAz8OYojy7cAh9fI+SCsncWVcm
 FBEzO8/sASTLlSYoltiKhMOe83dZ5B4HYxlfGaaeELSIQhHpzKA7rYHZ/UjnUS83LySCBQamsMO
 ZsKowGt42bqGOByc6lA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX1jtmkm1hBfT6
 ni/YjRiP2sPsRSLITpDgL2DLQdBx7ySA3qjZzRTcA22Jjs0BeD3E3Pr1DUhnn3MRWq5Nq5XH5vG
 mcz5Sj4RbFVIFynugdaAN7M6o02kBFo=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c131b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=Sa6U8paltRs5JwPoaREA:9
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On 12/2/26 1:29 PM, Brandon Williams wrote:
> UPower turns a charge limit off by writing 0 to
> charge_control_start_threshold and 100 to charge_control_end_threshold.
> Since commit 8809980fdc8a ("power: supply: qcom_battmgr: clamp charge
> control thresholds") the driver raises the 0 to
> CHARGE_CTRL_START_THR_MIN, so the firmware is told to charge to 100%
> but resume only below 50%. A battery that the limit had stopped at its
> end threshold, say 80%, then stays at "Not charging" until it drains
> below 50%, and turning the limit off appears to do nothing.
> 
> Disabling charge control through the request's enable bit was tried
> and reverted, as the firmware did not behave as expected with it.
> Instead, take a start threshold of 0 to mean that there is none: keep
> the end threshold and use the smallest step, CHARGE_CTRL_DELTA_SOC, so
> that charging resumes as soon as the level drops below it. The start
> sent to the firmware stays within [50, 95], as the end threshold is at
> least 55. The start is remembered as 0, so a following end threshold
> write keeps the small step, whichever order userspace writes them in.
> 
> Tested on a Microsoft Surface Pro 11 (X1E80100) with UPower 1.91.5: with
> the battery held at 80% on a 75-80 window, turning the limit off set
> 95-100 and the battery charged at once; turning it back on restored
> 75-80.
> 
> Link: https://gitlab.freedesktop.org/upower/upower/-/issues/327
> Fixes: 8809980fdc8a ("power: supply: qcom_battmgr: clamp charge control thresholds")
> Cc: Val Packett <val@packett.cool>
> Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Brandon Williams <turbine.bmw@gmail.com>
> ---

I think this looks right, but I wouldn't mind some tested-bys

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
