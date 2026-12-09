Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799578;
	b=RGK+701PXIkq4DxPFaXh+XXr1H8KL4BJjgGvQ9YRm/d0Mf/0NszyimD963x9KT2R7u/O
	 XV/b4qttivLlmIB2SXfILCIOSUKBjGSn51U8hs4RQUnUmWY7YysC8K/y2S7t/jCVp4C9C
	 dQ9hMV51t9yzDYlM0Ab8CsHRJusZLve1e+0T4qZAr75ynDBUX3h3BzBMpWyVdIilLbIMa
	 B//XfzPaRp8kwicoVr2TD/k7yzztfr0qq1voT6pP6UPKwy03RUyJKe2HyM+DltMgloFWS
	 3JgMhRklTM2UIYjRt1F4jsUB4ra80NotFiZj1Cjs5apyu069xVs9YzkbrDunSg9YiqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
	b=Nk0HbrGd9CFoHaz4h3kym+PYi310VgQmAwiYTHOxK8GcRqkS8UmdkeqZcs5/J6F3VELj
	 C4YCcWi/MWkAZ9aL8WU3wqIcZ37TefRE8H01QE86sgq4gKcv5LvDxFh1PmAtxaMsLw7DX
	 AKAm1IQtNX5y5OZeGb43m6JOmdN1JqTVJD+KB/Py0biw8kaXbopG0bdsaeHH5t3XFxJRK
	 agTgGM8CTk8TJMf1lYxtzN64rWXUb7kwHLOBAlfmHHpLPirU9iAIfks5G6INg9A/XMaiS
	 G97HB+AdnzCWPEfUyhIy5rDUzFhXcRdc1BENYtndt5bbS94+AdI2k7tIGHqfUBEWb5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jolvz4fP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBE4606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 06:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBE4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jolvz4fP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94Fhns3770063
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 06:59:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z+9fVhB51eyHI9BqN1m8f/z8
	TkS9wOGmOqDpTaISC9g=; b=ZpNFJOskouh6p3cLgSoS+PEP56ksc+ITUMh/dqBS
	sarx2dcr9hbKJLsAXDqWriQcwy2+qLtqCPACss81OHqDKASwQbXUc6Pz9iDv77lg
	GDgDquQ/ACTBMU31BoBMroJrC3FuLyfV0W5qS/PmF8VtrXUwfEbe7DF6BB5HaKDK
	tBaJXYbRpUWOMN7Glk6ZS/ptl+oUnbOYNh30+wX3W55Z1lMO0aZmu6ue2QaM3PXY
	kBdvx5T1jV7TtONmAVg5mqUK8nEAPdLx+IITUVpEVDyzdOQXKAFM25mY3q+8DbuA
	LPkh3oo9YAeUQJ+2ALPK3Z8ldaIEdESCfIl2xdq5xNIPgg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresa3xf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:59:37 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so6607755ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 22:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799577; x=1797404377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=Jolvz4fPQjXm5eSZUe5mwUbnuSNQB0+L5F+7s82zx/40tMKq0R/Jc0wi+MrO+PbiFa
         9et2/B9Vtgnf3GR8g8jm4aIgRv0foWICNKVtTXD0vXuRZGO7e/xyMjw3fD4gRvAp2i6v
         Q6ve0W4SW3zHUukAbMKInE2RFrC6RjFfwCgyCSLldskh387Luj2mQI3y7HgykahBWw4T
         FfAbWrjjrmSqXr5f6aK7SndDRGOur4KBEPbcNCtT+Pe3lBzjkV4ic+NUoI1qwgxtAn1N
         m6KKIsqPBUqGQxGmX/uy0xg32SCXQGAqQtbMQYBcBequQKR3kJMS7gchEnOtcgkhuXWH
         m8XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799577; x=1797404377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=xJ1eOCbFt7wwAYf2OYroSbeExJ8P7btP3n+zG7nJeygMjsLndkIJ1TdCf82OsAbGVw
         Ms/V2AMvlGTbjhKzPEAsiSdc9atsM1xYszDK2qLODrUAFn1fWt8sn/PsbhE+9aGEV3T+
         3cb81bNa+DaWPRj3hYF+yQHKk6mIceQGsYJ2FhswASWZMADM4+EV94G0aUGuaoa5k+lb
         2obV33CqZrWpRiNB6MdH4z7aJn3RayneA1/Vof6u4T+BDaXK1mF83roD2rK1ql+flEYB
         +NQs2khMRNrFypEr7SsDPVQ+hoKifMAxGBmIQe+Iw6HmPusSNxigrG/tTA6E5EJFw+ry
         eWWw==
X-Forwarded-Encrypted: i=1; AL+hErHz+zMB3eJPblvDW/ernKkW8S0QB2J/9aaJpv1JGpRZVnGYp0TjRGX1r5ZISkDF42bq2VjgQuVXFybRdt/a@vger.kernel.org
X-Gm-Message-State: AB4q+uHS7ISCRyyfjZODA5aDeKIfITZFjV9vtqhZfL/uvBrSCwyFNJ7+
	z7oTFlq/H8JURfejRaAssdqDtArWBsIS37LBkn6gIkl6S8Y8z+Rrm+O+5hhGY/MhW5Iu0kJscMc
	wMGWpYPjG+50CTf+GwPv+lIofRL45UKMrqE87WKtD8+KC+kiM4SpV8PQ3q9GDorvvSoe7
X-Gm-Gg: AZFdTZcKKkYttv5L3xgVF/ZhhBxRZG4/DRRR9onnKsAWIiN/4kd2FVfH/WM0zOfiEWW
	rfX9JrcP/yNUtBXoHJi8i2qn959MHsC/uC69mBribFdOnXkMtrYLE83yzf4+OcKrIQXzr8KjTgV
	OzLYf6i2+QnH58hkzVb+YJS6SHVvB3ssyU5DwZYLq/Cw97/484l5Gc5NfaRZKQjDvbycO0Xv2Ss
	phf9Opzdpe0i6alOQ0r944UXG25uikC3bqrEAdzFPuRR9JdA+EFAFz0Scvdm48iOyAlKgfv7Nau
	d0etuM0XlkKfHK81ZRLd4SF0/msssBkOOnwHY43dp0PsuS6XrinT69L0ZxLzDl47rpBzzMOdmMt
	rjrBzvwZNPY87PsrxE3NGpA/Q6ESinUpAjmmMFhTQoQpS29wXXKwKr/c2qCiB5MQdNenfwHgLyy
	XqAT0YrCx3yaoVhQ==
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685905ad.60.1796799576513;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685725ad.60.1796799576063;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm9287265ad.23.2026.12.08.22.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:59:35 -0800 (PST)
Date: Wed, 9 Dec 2026 14:59:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Message-ID: <axj8Tzw0zqHSzPX6@QCOM-aGQu4IUr3Y>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
 <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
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
In-Reply-To: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX/hIbEnoxJ4wD
 MtxsGrsdnkUBFXZhhiZAwBEAZspdfNLKG0oRbunM/0CF2vQg0X9Shc2B2epXMDYx+/2tznChCLT
 oPdhWrm7s/hcdlrWa5XNIcSjdiDK1BA=
X-Proofpoint-ORIG-GUID: QRuLhULVPbiniahklFZKTSwW36qFOq7H
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18fc59 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=_6UmqAuYYrxgAQ3xH3IA:9 a=CjuIK1q_8ugA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXza7yWoYFoazK
 lejwZ+GX5IaHwcEfUpDsoJhiSBliXIryzt4aKUaGrV2PtlcwNbb3n9q6b+yNksysnkDgnEFFqbr
 Q8weccHALbmxTCyHrB9jMTAhrLbyab0pL2eu6C6suP++Xl8GE1NMhfzdTuvzIUfqBSlo7RsVga2
 miBLbPn3NEUr6Iq5917B7OU57HEPE3Ds9nYGlqSWJCsoPF/KZxPac8mJvFGKFKODBNU2dvEgtvl
 BoD9jv4E7Njvlho3PE1L544bYC56Haeemqto4bgLIl04nsQum8aaJF3BReYoRc3j3nO+tcb1rsL
 jpAiIkbp162hDTEjf0GRvq2mwTgMsOvaFck0OfHo9VmMD95qfvWEG5IEDA5giwSY+sLxqbeDPlF
 6cWgsBuF29aUeylMbKh2PQ6bT8omjbZNhcWjOcsWBF1CJot0mIETGvd3KkvHjhV0WNTCMMpRQA+
 KuoDGieOgZH/XZOxeJQ==
X-Proofpoint-GUID: QRuLhULVPbiniahklFZKTSwW36qFOq7H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

On Wed, Dec 09, 2026 at 07:48:25AM +0100, Krzysztof Kozlowski wrote:
> On 09/12/2026 05:44, Taniya Das wrote:
> > Are you trying with the latest build combinations? The policy is
> > updated on the latest builds, so please give it a try.
> > 
> 
> 
> This was reported as of next, so it is latest build, unless you meant
> patches merged after that next release?

Taniya sent me a private message saying that I need to move to the latest
Meta build, and it helped. So there is firmware counterpart change
needed.

Shawn
