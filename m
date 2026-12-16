Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797423184;
	b=mDjJ4Gb8emSnsxubuAr8bhZfxsh1/iH3AfoP4JUJ+vJGe5YIfhGBZxuNwYUTEqg+LzRG
	 LY44kequX5Z226r+KPV/lkbO/0OHA4OsuDibnhZrIyAG3b55HCmjkZINVCUOtXyjJvruU
	 KSRclsFf/DNxEn/95cQXgLNx1Slq8MMIjPj77wnYX90QJVG3eExcn9sLSCC92B3QOwX9p
	 pFOnIkcjLFRuOs5qrS7lvJNFGa5h35u8eG8uc43Z9BJXcfxNrCPOcNxlu5PspQ0EilxY2
	 pbmzHvzZZJC6jWJKxjckU0xqlBIe8rZsfnMz84ePC9S4zUIuoI75bEcYVOUUUfl17Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JA8PUS+qeXHMTVBAWclHmq/1MA99875cPPc559WORYs=;
	b=Vsm6zlBHxZODsuBZwXSXpoz5F6dNRCMdQ0mMebiRrv3glC0ypZVhSk2qkCqibaolPQKk
	 l2DpcrnRuJY/IHSsO/n6FN8u4a8xgjl5sU/TvIx819f2Eg5YUiIB/jcI4dGVKOA6dvm11
	 0VtddaBMma7vbGs1OGbYiJKCGkj79bBV9SFRIqYAYsX8vU/J97+UEa6IO0X1TH6I5J1dj
	 ZdEp/D8+rqmofGG2A7VM1k4Dsm6GEwhlGZ5IzGfwaUS+8XaODN0jVfkBfogsCwxL6W4iV
	 6ecq0fORIkTcX1421SbWkSLeB/fo7oovEOcp1c6GcTSKGTRQsC5f7hdq3VTDdsPxqhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G8i/0XOL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rp70vYyq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1286606A329
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1286606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G8i/0XOL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rp70vYyq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDU8088757
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:13:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JA8PUS+qeXHMTVBAWclHmq/1
	MA99875cPPc559WORYs=; b=G8i/0XOLRM07yiRszVCoI7VIzZPWwiDilno/qXnr
	aSHX0PVLsArJ88f6tYMxc5urjVhQkBTJ12wIfaODENtx1NSFycge9AvenD8J9Guv
	BTgXPqe9OM/PaKJjOIbw4Uduo7Ld8Drts5WweQ/YxSaSTF1/vz07UHMKMlfhbbgE
	38km6v9KTyCs0BZAhJNZ4uk8rTrIF+uFwdtrWqu1nrUgDd27I4Hr1pwKK+4hlcmz
	2jsXegJtYLFdVxBUpUhWPt2R7YzKQ4fT0tbDKPqt/VKps49JHEOyFyIwYsS/cwGb
	/XhW+tBkWJn+LxrfojUM6pJLLnbkuM5ztHf5nBAMda88fA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2jck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:13:00 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso18673025ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:13:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797423180; cv=none;
        d=google.com; s=arc-20260327;
        b=YKJHcU4eblhRxiXWxGxPclGiHqceSOQ4Um24iURDCkaP7Js9oSxnIALBqWP7DkKpNT
         7lNvVMzrZWcAAqDfsg+azJ77QUakKC1uAqwUpt+nXQANmtJHfukD6haLnpAPjlEavXZj
         H9uBl1ie7fnjWWqxG/0wS/09+/Va2xGFx8FhfxX5eLpRLrRDsMQ8m6zQvWfGWHuxaoa8
         l6S8CjnJPTuY601tKlZ6c+zgKECUaEEPcmUQl01XMp+zDBFWBx0n35UH3FO7iKmPoKZi
         ZxCI6/B8gHwV7BuO4gepexMvJV+dgeK8xjxWp3pBlSDA4AEcwlNvVRyWxigNm3kEEXOe
         Ix/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JA8PUS+qeXHMTVBAWclHmq/1MA99875cPPc559WORYs=;
        fh=LqcrgJKjfBhHnl5r/XoTy5/loCDy5cd9JXBWTqMuvSc=;
        b=BWBuRlnyuNjq/V40ozXc5Tvk9Qix74A7RmBDNcJX0gefNSJ9r4Tn/nsIJcNvL8vqff
         /E11O+arfMMJAEK9eqbZCgfRBLDm8emWa0Vde7oDn+qiJklSkGP7omQ2sU6r0x3ZSr68
         hbwBW+CporTBMdMcC+SIIGyyOK4Mq1c7uMhC5OeIAYjzFBN3amy0FPRfiOuI8z+2RpMn
         Lx8M2TvUJXQKQxNmlR31fx2YnBZqW62+OGECVBfpRS1t7Egnn5c8ud1sLTQAgO2UFTv5
         No8F33KVxGNVtKbAYpFhtygEvnGQhiXR2Hju07arcObq8xIzYYhnnBLcgAkymOfYbq2g
         sjbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423180; x=1798027980; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JA8PUS+qeXHMTVBAWclHmq/1MA99875cPPc559WORYs=;
        b=Rp70vYyqHCGvyZDsDLajq6nC2H/LRf7Nt4pxzZI+9I36zzUlVXXy23Ko/IORFJfNPZ
         vX8POmuESs4jLi5xYOCM1kiTWwvZzcfhxu8S+A+YUxWjXJIp9Sfx74R2LraXjsiP/DHO
         8mUohy4lAW/KNOXV2jVxJk15Gc5q5+JGTMLY2agUJVk2lrqjgGY08vTb8rRjwI5e5HoN
         QN9coqFvutGZo1ftVZ83rlvTJROuCLV2sQchGy4bQERrPcv6yhsGZBGmNphkm9HN6f6e
         eoT42cxd9n4wy4GHYzBQL1pmSKt6eO5gBVvtBc1suKnvl40FI2gwrNtKziVeF72YJxUQ
         ROqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423180; x=1798027980;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JA8PUS+qeXHMTVBAWclHmq/1MA99875cPPc559WORYs=;
        b=mRTf8Nwr8l9uY3nNaiaOyi2sjpagblqrwfxko5weMEG/iq/U7SLRbtT3IajO8u+nFw
         B8Iiinq3TNU8EzybChdxue68TKE03ZonzQDkJRcT32PiwglQ8NyiErp5qB5mAojn+IVa
         o2yMpzHbjLP+8raHUcBK0ENzMmglV0SiXvTyyFPLihzQMiwIGRjbFBj0GeRzVzZFsAbF
         IbhNTf4s1+FwD/lrZL27ZdI7pOHd47OZWLnJ/9XFE4BaeVbPatM0CP7TPVv49pdVEEkW
         NKTqwHQ84oE7XCwz6av9XVwz6/jOm8DFriG8+2D4YZhrWqc5+DdMJv1I2j39QK11JAXn
         LlQA==
X-Forwarded-Encrypted: i=1; AL+hErFCoyzMwLrvhYgjT3Dh5orByFDBVIWBEng3E+zHqrvx0JOWpnyFBsQLx4hvsiQu2G5LVbLVEKQc1QA/iR0t@vger.kernel.org
X-Gm-Message-State: AB4q+uFaTkENfVpRngUuKpFwavc+3O1l1GynH6I6+Pm3KaMy6/12En4i
	Ldqgw/DuaBXFU+GmjvverQVRwuiGvsHqvD8gomc7yf0AlhnA7KSQB8wLXgz4WG6At2hYdbknrH8
	VfWwTn2cgbLx81jei5ouhJXyIFO47/AbDpm4kQxtP1Cy2PVGGMpXzEv9bPGBeJNWFRBQbNbvBAx
	Pwtc4CWArc8q/iM1pGkm746S+Go/mYVzhQG9RnGzJUACI=
X-Gm-Gg: AZFdTZe5/FNa3MsehkyD+rRJmjMs+XRrGYJhuyW0x7y/PHndAOp3RNzSmp6MQRUmJNY
	CrpwtgyBMI+f4F/5LpUkswr6qGhR7EDyAvlvBNxVKl064+NIlPqIpElB8o1saBykx5PJ3Pt76S5
	CXThTjEeXMeSAi0SqWZnWYB+0QDhJnEdxgQPMv/L2Hj4FUFqgJa0fcVHgdQZ1Vh4BzOsc4APUJi
	gIZB/6Jaw==
X-Received: by 2002:a17:902:dad0:b0:2f1:8c0b:891e with SMTP id d9443c01a7336-2f51f26ab66mr19928075ad.15.1797423179559;
        Wed, 16 Dec 2026 04:12:59 -0800 (PST)
X-Received: by 2002:a17:902:dad0:b0:2f1:8c0b:891e with SMTP id
 d9443c01a7336-2f51f26ab66mr19927805ad.15.1797423179015; Wed, 16 Dec 2026
 04:12:59 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
 <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com> <006c13f9-036d-4e9a-a22c-a57e39462658@oss.qualcomm.com>
In-Reply-To: <006c13f9-036d-4e9a-a22c-a57e39462658@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:12:46 +0200
X-Gm-Features: Aa3M54p20lsg-GqjIYe8FGqCmUbCS9sCk9_sliQzAFg6mHh8Up1iDHpiOnvoKVU
Message-ID: <CAO9ioeVZufjD+PYHMsDqybs4pUQWJL1-MRqTt4bm9TfHzxmBVA@mail.gmail.com>
Subject: Re: [PATCH 2/2] soundwire: qcom: decide on clock stop when suspending
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22804c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=r9WD1cbeCo_fMcuYT0gA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 9By18GoY64Z-Y7k3Rfg46Uf-NnPSez-P
X-Proofpoint-GUID: 9By18GoY64Z-Y7k3Rfg46Uf-NnPSez-P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXz5tTjc3Y7PCo
 8BGfS5Gj4dxzlim4vgMPt1S4XwEXUCa7rMBARdueSYVGqZ5Z5B2S8W/jqfShB/lNoDy2J6/f4aA
 ifaNE4eeyd3MQ9mIstsuA2n0fuXsMuw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX3QH+se0gaKmZ
 VJFoYPnWsAgrtnaanJmGTH6qxJBmSD/83Wje1NXCX006LEacZJcGr691DRwd0CMZHORVyWPqTa1
 UjCOcZQWMcQ5TFhsB35mY7gE/gBQ4AeDx/q/fQBU/7oD4cBZR17zPrMPlWKLtc6hCkrB7c7HcoJ
 N1HmzGulPdyiNxA2bmBT/2WQZdrm3aUpTq/qpLZnSvu9khKCLLCeg9bm+fMdafGVmsXAwChwk1q
 wNg3Vdy3qvGhv3D3VhkYDMyXvj/oYlYxc1gEbfFJI86Ua5EdgqqoTF8mOnSgVEfi0O1vg2P670A
 984LP4xFdAi82NpTsuK7Tkb4VnaGqtH+v9awzGT506CKLTMe6lizsf1IN4YQJ1Mjzs1paZjtXLL
 5GO/4zQP0JScjP2YzPQRkLYZ9sCXDAdvNiOq9M7ww8rIcIZzvMe/U+ciJLQryL5qLGsJCRo2hat
 gX93dQC4o1EBYkuFrWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On Wed, 16 Dec 2026 at 14:07, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/16/26 12:56 PM, Dmitry Baryshkov wrote:
> > On RB3 the WCD934x SoundWire link at times stays down after a runtime
> > resume, and the WSA881x amplifiers on it never attach again:
> >
> >   qcom-soundwire wcd934x-soundwire.4.auto: swrm_wait_for_frame_gen_enabled: link status not disconnected
> >   qcom-soundwire wcd934x-soundwire.4.auto: link failed to connect
> >
> > The WSA881x doesn't support clock stop, so the controller has to be reset
> > and initialised again on resume. qcom_swrm_enumerate() works this out
> > from the last device it enumerates: it clears clock_stop_not_supported
> > and sets it again only if that device declares clk_stop_mode1. A device
> > whose driver hasn't set its properties yet, or one that isn't on the bus
> > at all, leaves it cleared, and the controller then stops the clock on
> > suspend and resumes without the reset.
> >
> > Decide on suspend instead, from all the devices of the bus, so that one
> > that doesn't support clock stop always gets the reset.
> >
> > Fixes: 4830bfa2c812 ("soundwire: qcom: set clk stop need reset flag at runtime")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
>
> Same as
>
> https://lore.kernel.org/linux-arm-msm/20261213-qcom-swr-system-sleep-v4-1-1f94cd0d842d@oss.qualcomm.com/

Seems so.

>
> ?
>
> Konrad



-- 
With best wishes
Dmitry
