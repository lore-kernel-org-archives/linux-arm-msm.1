Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617240;
	b=uhX4wqE82YWdD2hP254dlFijO1XNaRszvv4kq5w8AbKsyyF1GldQL4ERp1oQMxe7jjFv
	 My4E3/cfkqgxSCEy8ZU5IHbdLzOkTnQ+0tL2Bw2Ht3Y+yD7acmP2ug8MvGIt0wIhSn63m
	 FicwdOQA4UakPHgsxoWUbLymb43gfrvpxa6G7isvTJaaE3Ex9z7/cf1dj2TVHfZ4CcmJ2
	 EnZuASXdfL/EYP4fJmeKxkmQZm6RrpGLqZNJoCLTWW7z5TGhb9t0i3Ab1/MfsoFbyVnqa
	 vlasYGP9A8kNBNryUTr5XguYgc5bg2Mtapsy3eqLjCPwCaQB2itFfeC86ud+eAcGybg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
	b=Yl0i1PcLR1k/sNmPgyyCt1oA3RS08hCM0z/hGC9xG/t8moA1sDYTsEpMAWOYjD4e4Mdb
	 maVRDStka4taKSOff5AvH341zQe9/XWpdqWfLUibckfjFs993Fnwus8WLbV8Gzm2DS2RS
	 nfhBIt0B26uatX2Pa5pElp4GsQ5/ppiGuPIUEOZNqTgtNtCReLdkNs6i6ZY7h2rqjQQKY
	 R176ayQq/J40pomXohR8E3nFW78ZVARLIYybfv82FQK0zRdBJjEdjpWUB5X81D00PoXcE
	 5TsX8v/0pdLvHITMi/lvKIpvK6Y7X//CKko9yM8jNZ0poD6EneqJnKPGchPqlzU/0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMJobYin;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQw5nrQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E161B606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E161B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMJobYin;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQw5nrQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aGhV2475894
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=; b=IMJobYin4z6smkfC
	POFnpMGfGbV4FjIxUZBFsG8zh4FeGLcCu1NcolPMKCDKds+zHNKHb8srsaHJXHpk
	zevHDTkbxSpqbaxM4ARncJLDJo22BSwZLbbfk2uszxKrhwWOw8UvlfiGszVxN620
	SwqEocOdonaDIF9kt3m9wx4W2uvfZ5e6cOx13OV0FRXha6aBKSJvthoQrzwYKbkv
	Uiq1M4vUZbl9b/ne/cwoKUurboE9y+R7G41mKoocIK2u1+i2WAIerTVXH7g76Bt2
	v/i9dqPmHAIaq2rey7vaSx4aQ8J6mcTmLUDDSG1GN381DkaJG8kZqFxVb7RWVv1G
	+TRQvA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1x9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:53:58 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f77b3446ebso90528925ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 23:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798617238; x=1799222038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
        b=QQQw5nrQj4c+GlIX2TfsKvX7ir2/c2B9keaROLwuGSNbhV7ljDSbqvXtWJav4likuH
         Vv6xiIj5AfwcFbmc6Q/6Qf57pGPaeXC+cYFmnQqYEqq+Rnoo6yKqRb36bLagtz2EQvKH
         mZoSBj+FGAjHeDz1RccGgL+TvtfezWP0Nwmot260ddmqiWGqyyF5EQd0kU3L7yuySGL+
         NbJdHUjAuLtlKUoqQ7MHLboFD1h9EHMpPmmxHlxGelMZv0NH2WdD7P7Lvy9A4tNDHTVo
         7qpz6MfdIYQvIWtT7B10RU8GRL7MDJkPEzZhHsWq602yywSXQ8+UIi9BdG4cldKxPoF8
         +dvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617238; x=1799222038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
        b=rLp4RbJ7VNT1HaDtc6aOxi1rwXbmVISBi0gWt4DYpdM0SkoG+gY81tw/6KKWOhGRG5
         agVCDw8cb/R3lC0nhWFtYJICziy3/j9uRswRvvkUo7IcZZQkCEScCZbrdR0tai4QVI8N
         vwaoljhkoWmcMwe6IIJxwVMGAN8l/L8X1/am4qLb4636NFRYbsI5AbtTJYrIKImAz48g
         qjztJhJ3TtMcMRhL1xGAWGdtJVy7wHFIl/2yAstTpvbxzBqKAy49kSw8PVdY4bYmqrBi
         dDkXEDib3o3trF5DXYAo7U+P3EFIxL1vnVUTjkooSAJlolfjVDYKlrSrH41QQ+qYxwZ9
         aveA==
X-Forwarded-Encrypted: i=1; AL+hErFUrVk6jOzN9Vwcl8RwTb+tYzQFRocoPQAROdvRWF5kiUe+8YKpE9kh5TuMJRBqQV+VKYpOKyI1Ap79ZmYC@vger.kernel.org
X-Gm-Message-State: AB4q+uFuGSVuXlP70NdsXSNE7VRMENh43Zv2KeT3HS/NNtdABlUAR0KQ
	OQ3kwr6laRXbISoo3IHYREAobBa/uCr8UiRyzNNO9zxfCGDufSbVKh/uoUeanlal2RfZYsf55hY
	EuwSmkeAE6GOmc5oTpNxJJ6iHUGLmXxjRCqLhgn33Q/0FDxWCugoX8ZdWi7Dul0ppHUdl
X-Gm-Gg: AZFdTZf4ZpWpiijwrNEMr6thT7cQzim6lk1tvQ84mYk0QKmC0X8LoE47IhXb9YcG+U5
	M82Xe3K5O9GWiNLRcA0lf0TlH1cjQjmi5whg7VdVB0xdkyN6EaaGwKfo6ViQf8MoDxOK/tafgIP
	NTGs+uFFUhiLq71piVuCJzptjhU38s/cN2Z20ulgViMRfyVqqJAYbwGROw4e2HVvimu2kDaNc3B
	yFumOlB7jMV5N3FjN6Fy3HZJ7sVQsfxqg20Sy+raZUmLOXqL60oME/GaMyx1Y59vvYCBL2ESwVs
	027m3FyX02i/Wnqx9C+UBi0eA4Pv9GrsNrxuJ10DC+o0GneTXsK+DNM1oWethSA956fB+epePQC
	GbOIum40kSxZr4UbHYCdoNMap7x9RRRShHNw6L34505LGW0GFlLGlfl8ogea4gk/ZktRTmhjDTt
	PU3FfE5FNg1vaO/5Z3BfzLCWfF+xYdUpLnQ5+nnd0=
X-Received: by 2002:a17:903:46c8:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f7722f8c7amr218333145ad.21.1798617238084;
        Tue, 29 Dec 2026 23:53:58 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f7722f8c7amr218333055ad.21.1798617237588;
        Tue, 29 Dec 2026 23:53:57 -0800 (PST)
Received: from [10.133.33.92] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm188281315ad.20.2026.12.29.23.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 23:53:57 -0800 (PST)
Message-ID: <6ba496d8-d255-4f02-92d3-16f13f6dcd6b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 15:53:52 +0800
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
Subject: Re: [RFC PATCH] leds: rgb: qcom-lpg: Keep glitch removal on for
 active high-res PWMs
To: Jizhou Tong <fqwqf@fqwqf.xyz>, lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, andersson@kernel.org,
        abelvesa@kernel.org, ukleinek@kernel.org, linux-pwm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7ukEZVxhOe8OQV6hMDL2Ocq8-ljyNkPV
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34b896 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=LZVrzZBjqlptdMPy3MAA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX02HuAF3qlOKg
 BSOcrGGUtLUWAFWpbHmcO2KjN3uNm2VzcLPLd9mPJcamFJQiDBP4VeAqkuWFFua6yfIsTRMfUf/
 9pnBeVPLdKBLvFtLZfXWn+dFaDg1G98=
X-Proofpoint-ORIG-GUID: 7ukEZVxhOe8OQV6hMDL2Ocq8-ljyNkPV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX1ajMXJ2oiCke
 TKgW7r2Q+nsz0VI/3TeejnA3bLWlYl6iof1IyML7LH8fzuRfcRpa4ccYBZyvda8VVkZ69Lb6kn2
 khvnUC23PBAAUwoplh7RIwlqzjOsoPyxPlB+jAOTBIWa3QlTGCiJkcsqLIE5UMZM+ipzu7NIm0g
 a7w2jkUPy1LB7+mDWM4BmYrCwIc6nL/du4vygAH4tj9APR7YuK7h6xNMqsvJMNoKV6f9XJG3flH
 9ov9oRbeKM7SDjbRg5i+njqEbGfWxxSRNm8sJwhxI8obVT/2Ozv4cofWuTXSHipZncJ9P8ZJWMt
 biWBRug+t5+cbsuQklhilSDqXJldrPDhgNhwhFzWfSbovTLs7PzXMkcIlvNsiZkGdSeynX9jjxW
 LO4wVrCLPTd9wA6mKazA5r2PQv8CsJAFGIs8kfQBZTFxStgyNmNg4y1JCEilt6Hz++Se8C5ak7E
 erEBUfIPknHqZLDnYuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300029



On 12/29/2026 6:26 PM, Jizhou Tong wrote:
> @@ -796,7 +796,10 @@ static void lpg_apply(struct lpg_channel *chan)
>  		lpg_sdam_apply_lut_control(chan);
>  	else
>  		lpg_apply_lut_control(chan);
> -	lpg_enable_glitch(chan);
> +
> +	/* Keep glitch removal active between high-resolution PWM updates. */
> +	if (!chan->enabled || chan->in_use || chan->subtype != LPG_SUBTYPE_HI_RES_PWM)
> +		lpg_enable_glitch(chan);
>  }
>  
I guess the expectation is, always enable the glitch removal feature
when updating the settings for a PWM channel which was enabled, to
ensure that the output only changes to reflect the new settings at the
boundaries of the PWM period, regardless of what type of the PWM module
is. You don't have to check "in_use" flag either I think, it should also
apply for the channels which are used by the RGB LEDs.

Fenglin

