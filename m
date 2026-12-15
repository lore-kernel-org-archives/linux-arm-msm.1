Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342027;
	b=R+KoTDCdupxg1SFP/Ot0eTmErbiwQV7JzYIN6gREdh54aICGOMDxzGblPDinjYDDOlj/
	 x88+tP7JtLhiGTpMg7FAGbRaoxTHnUY/V+HgrspSlyn7lfOyUX2yd/nGgJi6ahvvr2WVl
	 I+I/pChAnsQxRbwFvKvMUPku206xSOdaaNpiM6nPd7fvmdeeVs6PP76Ggi1oM8JALg7MQ
	 pc/mYcHSNnsJhehtX3PVefSt+Tob8zhcwROAKr/T8Feqqdg3upjd20137pCpl6F2/P/qg
	 gnKh5/YIxqo91CXQL0PQytks7SAvczdjY0RGISU0fCYwYBle9yP+3Gm/lE1VJjMAyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
	b=F4D7VbRQ/hlPkJN8qiTbvGbHCJ36qWgPAdYigpWGqqojwFfQGL4653fiKATRgN0OvtA1
	 rclGqLtWQinA95oD/KjvGftsBjilsDMJXsvVP5o32xkVYOBcrvlqL4P41GmcoH2wYCUoS
	 W6IvjoFzS6uvZO6bQaCVbo4MjRjObsZXe0zGTeAwa+Bi0OFC+UMRgMGwCbNAFi0ca5NGD
	 X4Cu4tcqlfPz2JMXNp/2l2uwykflUOzunjzGjolo2ixKoFvsx63SJdJnBW40aFNIui/7S
	 w6C36JInT4GHtVa/zlhExnKILrklkmBxsciCsSQprjZOpfYsd9ElCR8+FqT4FXeD3Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fbey6cCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4wHosbZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9629A606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9629A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fbey6cCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4wHosbZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1AcX3191751
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:40:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=; b=Fbey6cCLgay/9M8w
	P2coFU2qrv7e0QegjTT7pxlheqZ6cVZ2A6lpYtomaRLyoAXtOputawplSVHkBiax
	106jNqaftvJgIv2xmY1KOtTlE0l83lEKdukXP/lN0sdV9uIKPGp+AOGKPy+X8Ya2
	pKJPAxeshd/Jn5ziiVzgfe22rUVCZazT7cwsaMkK5HsNXv7peNpvabVvHQEOOaK7
	xtlzBGvu7vm7b2ZFKhtAczeQvY0SRv3M+zkNKhSSy8CtiHcJhfJ9tF+VwyL9zcoq
	oQfEr27GCSZhWTZEGVSr4f1Y1Nxo5wGV8n45DRqI1U9stQIkTAJdBS/35xsp7oD1
	YhPSCw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1mjg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:40:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so1587091cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342025; x=1797946825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
        b=i4wHosbZgwdkjtHQdHLSQNn/gAQSpoxrzl3TbCLHETWh94sUNUOs+EkDAi/XganNlh
         hbclVXzDYs/FzFNpTSK33Y2lNwxXLGeT/EaZCH19ZlkL1gYk3ijStd56gnCWXxDLlZvg
         QvmmSqZQqqcUSVs7HKhjZIm9IGGr2ujzEIU0EJI5Kw2Nir6Lj+oyOQZAxR9Tc2a6lh1s
         ZYDGVNlZ0RdR4h+zBGx8GMRGVA2BqRKCsbVBspuVx49I+LKTLliQRi2+JMf7J8mMpUsr
         lAB5BQWH/zQIoijPbsyQj6BNykQd3320CabtyxGKu/PxwdqC435vQ+S0SaIHsdr8MMPj
         UThA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342025; x=1797946825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
        b=Bt9ufWdTBXd5mueJRdCS554zK+ea849xmKMA8+QhSX+QfbcFFHK+3BkV6ektWK+fij
         ibolY+XolyXMZGS2msTDg7wYoA0QhdTmi+MPD0QUte1zoI/6FiN+hjwnkohUIIl6toox
         QD3fwXE3g37nY9hCnJLBst3XJ5FXIwYtb2RJURhhamoVJvouYAOkz9z441B8b2AQiEpj
         KlBiXUcakFUMWMTJfi113/+Ld1rM3Ip2qYp0FZE2DhiQuNS92b2o9atL/TWf+YDP86rP
         55iTpt/8WoHekfRLzeKceuhA1W2Ozq7cjqy9NnLNbxu0Bz3HTAHxRbIXZbRxsW+1Ly77
         XJOw==
X-Forwarded-Encrypted: i=1; AL+hErH0XoYxdfq3CdGqDNK3GxesR2t1x0w9ef1iIg0nd7/9KwJ68nhj/kBw/Q/ugaM5gBGCXyEFEESX2q41NZ9/@vger.kernel.org
X-Gm-Message-State: AB4q+uFyJLhPxALh1D4SWxHz2UE+v2Jrb2viNq3wQmjZeaNFkTEtAATC
	kbfdP/AIRV+B1xZfxztKnGACV0D/SqxpgmCOxAgcDLt1Sz/QkwZr3beoVoM77ol37wk0r1WJmXd
	Xnc1z/ECdFUl1dzADmqGrjPgVlX/7X50ZIvn5ZNxnhMvk0MQ4KsG3QIRsNrPPY9KEiXA2
X-Gm-Gg: AZFdTZe/Q1KOLmNXd8W/E/u6U3OMmfUe8Kts3GueL7cD3reQ9FC0glMit2OoCdJN2b4
	v/nt23W7i+p4zdQ4XEf725mszJ8DIirXYpsgAk9w+sWmw3078RkRLCJ3/mYuNQC8D3JVIea5m5q
	ohduacf5dZaSsJ4aqxiVnjliOW6jpNNoo6mDMQ2UaRsSZjMbqmBqXXuflFYWGfrbdzKCnnh4odE
	7PO4QTsYH3lO6qJfDEurf+eiwIb7VwSAIHWi56gddL6JtS+WwJs5JOZEetdM9NKeOFC0ioRMrWq
	pIlJV4fUbXpTaxwPnkC//ml2HEig63rm16kQ8cjL1tdwYdQWuywr7LgR8JkWs16k0zfPerJN5q0
	ci8umGBOg57mna8zCnYeUxB8zJqetykScjfweKh5EFPWFHafsFh9Xfc8sFWDFA6z7bHK69dY=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr42429911cf.0.1797342024643;
        Tue, 15 Dec 2026 05:40:24 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr42429421cf.0.1797342024120;
        Tue, 15 Dec 2026 05:40:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f85d0sm61842266b.25.2026.12.15.05.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:40:23 -0800 (PST)
Message-ID: <311c2706-3e59-46cf-9e98-66bc26cef3eb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:21 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?Q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX4xxEfFUnOHyR
 I1fNDvex6hKPpDXwd0sZSPCQW4xuiQNZyKMQQlCTWRXOcWHN6gtSMiznePNFRaJKPLGCm6IHtzo
 VsoU1033QcuExYNT2tg20ya/C6sQD50=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214349 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=z8aoAG0Qn0cvlr5a_1AA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: XyUVpgHBNiQPCFmN01Q8VL14woHxWrHJ
X-Proofpoint-GUID: XyUVpgHBNiQPCFmN01Q8VL14woHxWrHJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXySnIzBLpcpGI
 BaLi60mjRmdGKmAwcl6hCXeESkGXTuOfokiiCtLU/qoH9E/xPu8xfSXdJ6d5RVPQAOfNzXJX+uo
 /oDYGmC8rPKY3C1L7T25QXzAVlOBMDCOiVDF5TB6y0//hWcp4kIWSXmWCjxgAHLPU5bhHvBveMh
 7UhMhPTozAOsfJGpa2NLGNlsa7CWgnYbmNnyaYu/le51ngGd9+YARp3QgFcuzuU1N+nB+oSNGfq
 ptfdHKkILTZq4hwXoCJtAYiO2fVD00por11rVtXcH6jwPD4KqKXgOY+SD86LczmZe/XN5XSW2Gw
 kculCk8YC6pjOzvStQZVSe9yP5Yp2K1v9DblY1Kl4zhjXMDixUi+iVa8uYO30VoocGDeBA63JNl
 H3SF4YktA6yIzfS4CIVJZNkO3qFqaHT78LClSjiQW+CSa1O8gQmx+1VCreI04tHTvIUQ6V2rT2q
 8uk4JE57ANKCnc5nMLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054

On 12/13/26 3:31 PM, Shawn Guo wrote:
> Until rpmhpd's sync_state every vote is clamped to the highest corner,
> for both the active and the sleep set, so that hardware the bootloader
> left running keeps the rail level it needs until its driver takes over.
> Nothing the bootloader leaves behind runs on the NSP rail. 

I hope this stays true :)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
