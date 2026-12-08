Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729133;
	b=nugHcIAsDyAGDRj0E/hWlTY2TnP4hZIhDlhd/n+oPMphJZtLEt4B/HqhwdgWoe5lKAt3
	 P2d/1ltH7I4eujDd987sVHEN7Y0pqEvlBlVxT7e/wizgHIbqxtfUdz+ef4VzAwxlgHEzl
	 J2A0AgQXfF/KH+OxYhIQXrCit0GoDNBkic5rzTfTcnEZ9B1lbTv96nIkORGqnP2XsXLXc
	 /laIhlz0IRlz56rnEhEK8J0qpVy6oA4g1gu26ZzlwnX5fwRZjxaR3wB67Y45luC0Ylg9m
	 HRGu18/XS9xTs+q5M8Mb/U02SzO+UOpZmzp55jexLhVXAs1bpsg1eGLGoH3yK7HQ4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nUH+GOVYcm043IZ95YFkuMceXdNGp15udzCyd4OO544=;
	b=QjMDbUeqCR9Pqeyg6Ie8WqjPcFbadAd233GWC6+SfPi4P4hBmJTwJvvC/exo6n0/jlzI
	 bnIfHuYdPQaYoNHBAv58hU9frzc7W9R7Qxfxn5FaqUZW+m3REcaj/hVRrApy9QH1vHcRW
	 oUZEC4qPrRBCmcIxaZSKhwjU660gJ/v8FzwF2ERkVF2LJV4rrzhb2lRJJ2xjSoOpTEsV3
	 znXKbBS1J0/wjR5nTwpQ499sKieq0G6ydzLNFdn40OPuuxy0Y2srcu/Yf4ZdgRDWcNhlF
	 nwx/cvY1eGdIjSdaACyP4GpHz8v9o8AFTLvK3UzZ3nMQV+jcIx+3reE63UxVfeygS4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OLFJyWjd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4qUYght;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76BC606A338
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76BC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OLFJyWjd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4qUYght
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87p2px2449526
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nUH+GOVYcm043IZ95YFkuMce
	XdNGp15udzCyd4OO544=; b=OLFJyWjdm8RwKcF32r1VVLOT3mXP4Dik7R9vpZSJ
	nSecwqQbbYPm6j4ol+9jUH7GITqI1f3gS2kizogt2cxdA2XnR0xp0IM2aWjlaW4M
	ZGSxa2NtncY6OOZ7CTwnOvADVc7v/9anFq8yTeTJP3foCHUA0DC9UrdjiUdvWrEx
	rNfsrj1+ACCtRd4wE3zGhNRjvxD0E/5e2+rLh04NDAZMzqG3Ty6GrnZbvmGlen6B
	55HMM29fc6GnnYus9CeeqxZ91niebeIxt81cu4oZ+fzRXJaDw+xsosoI8hSJExOm
	OPgXLPRlEifC90wV4vYaBK9lRR/i+YjU7N4x4sNejXGjsQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68rvn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:25:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so642345785a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729131; x=1797333931; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nUH+GOVYcm043IZ95YFkuMceXdNGp15udzCyd4OO544=;
        b=R4qUYghtr54v0ad1Z4yLi4YKwQvV7jcoD92Xs1FmNJ2cp4Vxvx+pnJHbSKHC+9OIvL
         1D57IjQn994Sh19MqwydpGG1yPru9mzmpc1Ly+L7NG7+SbKg4sMMfWYH213kDeI8q0yd
         HgnLQrhqTFhO5pv+/tZUpCV1t0OomR77eESyALyhDoqZHxyv1uDYMYXjGahYoTPHF6qc
         IR/7ix1kOXqPHNYVnDhW/Qi8wMrs0mhhdq1o1RNa3ovQUD6lUXuh1LwuwOqA6KHhXsQ2
         RHh2lDaFQ3mgXxY/PcmRsP+W5/bp3pyt2Hjx6iU5VjEGrF4VPjmnY+8ZFJCLobiPPp41
         wZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729131; x=1797333931;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUH+GOVYcm043IZ95YFkuMceXdNGp15udzCyd4OO544=;
        b=DqqgTHm0JClg+KHKVyxq6RLdD+c6tpDdWH1LEU1/IkQoZQ3TdSJrssFtjjxDh95Lq6
         uyrbjABJH6DmMd2mfDVyJlAM3iBtnZlNi8tSc1GXXyCp93kaSylrzzQfZm1yJCo6aiek
         z0/WseIn1Jb+6epE5e81mzWXm8oDbozV7kRipbyVzNxDG/p6IBY8DGGdPA4fwW+mYaOJ
         TFGJGNhsEd7/EJ0x2FhUFYVINhftQrC8Z49WagN/+IQMu2JJ6ArBKap83KEhC2vd7lTO
         jxd4V9xiiuZ1FEaOMzApuSeP6ixETH8KXtB5kkgoDfNZGRbPkjDcdlX1SWgxQrkkuMCI
         cxjg==
X-Forwarded-Encrypted: i=1; AL+hErHj/Tv8j5nrpk0/OTcmLR/pdkAz9XIlwacrviH/NHueWYyuf5KnD8V9/UPmjPikCN9+Rj3e789CctdwAzpm@vger.kernel.org
X-Gm-Message-State: APuU4Z9yZEIdCvt0t69+b2S5RfmniyTs+djnlaUkMXHHczMHsZL+mAKr
	v3qaN2Nez+TtzJP5Ll1EWHxjuNj4k08kD0Z+T7fKm1LBrR1Zdqv+fDDuMewQzA4Or6u5rvLTIG3
	e+7QfEUV0kiNEz+V6ua4bnRc4IYBIZ2F9IbYEEF+z4M2GeT3X5SrilK/pqySoONjjkxKp
X-Gm-Gg: AZFdTZcxkAWPPvSKeTu9X7LPtxiUDPAjbevmRYkqcazizL8Fnex5NhGaSGHOlnTKDQO
	8Y0OB+FytHfHphf2jZNjrO6bz6p2orR6m5d9UIAdbFLZ7+X0qs8esW42dcsKZhiEOmc6BYulW42
	9pxZIpQZeun0vtHXgBpmg0UYNomqFLBQInyo6IlSSX8aOIGdy/7WEJkIyaf9JxIMcMa5aNQaLn6
	+j5KkdkxkJbn66wbXF7t4Wfvz4QfF1vPGeU1MKKf7o3F3jT5Js6Rmomupi0/hIGm5lBRoQVZjVQ
	7M764UUcXqnBhI+aUoUv0epoeusMJUA8fHAX6UX/yzaVC9dBBj4OJBcGF+KI1qQmfynUA2CHuuw
	SD304M3Det8zqCSnCOBeI++3mVPPvWwwHVcEmfxU1zBcdU9rb1PglOwwbmDg6cA==
X-Received: by 2002:a05:620a:2586:b0:93c:6e1d:96af with SMTP id af79cd13be357-94a82e04ce2mr2119601685a.49.1796729130795;
        Tue, 08 Dec 2026 03:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:2586:b0:93c:6e1d:96af with SMTP id af79cd13be357-94a82e04ce2mr2119597785a.49.1796729130147;
        Tue, 08 Dec 2026 03:25:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm71461555e9.9.2026.12.08.03.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:25:29 -0800 (PST)
Date: Tue, 8 Dec 2026 13:25:28 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 2/2] pmdomain: qcom: rpmhpd: add RPMh power domains for
 Seca
Message-ID: <lms7q2blvqaunqm5bu4ery4h23czorv7ylk3jektthgdrogzmc@wfjiclysflr5>
References: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
 <20261127-seca-pm-domains-v1-2-013c28eafc5f@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-seca-pm-domains-v1-2-013c28eafc5f@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: n5gFYwY2VfiMyZWSW10l1mOvoDq3H78s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfXxtBXLVbPgCJC
 20equWIfneef4FCMweY8YaGia+HzrP+aoem5eGx5EjnwIsWP78DNGDLAh1YVNKh0dFAA+HAF9Vg
 5vb8EDhgQC3kpvk74eB414LQaTmhb6A=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e92c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=yASAv9kzjVthiatxTVsA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX3edpN8S2LYJ3
 RadeaMOFhvJALhgh9HKNAculV6PJ1sOLIAtNWtLLQ7vLsxe+kGmTKby664EQsnLXa5U2YY2JTbO
 9LVv+nP8TUaySmOOWrPek5ynnjpuPcCCjwBDGhoQcPOg1GEbxdXqXC+AQeDngmt6yC66/sbRJom
 kIZA7OSTRJvJYz0X8kOZuR4idoxiR4UpctEE5nDrBLXW8G7is/53jQgb6I3Qmir/tC1/6aUAhET
 4i3XEUNMJBetuc590EzFZ5R04zVvCUb6UVLic95PZVHmTNfIlX7eHOV8+ZIJqrPJluC7kBosIEW
 gGIaGUk9kbS0aph6DkkyhpIBZNBWvl1gW5vMXwG3UJ1d/AiMaXa31HPU/OPNdnw9NzARiN4doxk
 fI+egJwTq84Hw5DY11p6SdzLnE89bLHhAziNHWxUBjWc2SzI53QnJVcaOi8AUgvXgAr+ukQFyuH
 u7+IZJo1YlD+eRaE53Q==
X-Proofpoint-GUID: n5gFYwY2VfiMyZWSW10l1mOvoDq3H78s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080038

On 26-11-27 12:43:10, Bartosz Golaszewski wrote:
> Add the RPMh power domains for the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
